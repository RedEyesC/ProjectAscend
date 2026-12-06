using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace BlackRail.Retargeting
{
    // Split a Generic skeleton root into Animator motion and its residual skeleton pose.
    public static class RetargetRootMotionUtility
    {
        public static bool Convert(AnimationClip clip, string rootPath, bool preserveRootHeightAndTilt = false)
        {
            if (clip == null) throw new ArgumentNullException(nameof(clip));
            if (clip.hasRootCurves) return false;
            var positions = Read(clip, rootPath, "m_LocalPosition", 3);
            var rotations = Read(clip, rootPath, "m_LocalRotation", 4);
            if (positions == null || rotations == null)
                throw new InvalidOperationException("Root Motion requires position and quaternion curves at: " + rootPath);
            Vector3 origin = Position(positions, 0f);
            Quaternion reference = Rotation(rotations, 0f);
            var motionPosition = Curves(3);
            var motionRotation = Curves(4);
            Quaternion previous = Quaternion.identity, previousPose = reference;
            var posePosition = Curves(3);
            var poseRotation = Curves(4);
            // Splitting fast yaw from body tilt introduces nonlinear residual motion.
            // Bake those root tracks densely so interpolation also preserves foot placement.
            float sampleRate = preserveRootHeightAndTilt ? Mathf.Max(960f, clip.frameRate) : clip.frameRate;
            int frames = Mathf.Max(1, Mathf.CeilToInt(clip.length * sampleRate - .0001f));
            var times = new SortedSet<float>();
            for (int i = 0; i <= frames; i++) times.Add(i == frames ? clip.length : Mathf.Min(i / sampleRate, clip.length));
            if (preserveRootHeightAndTilt)
                foreach (var curves in new[] { positions, rotations })
                    foreach (var curve in curves)
                        foreach (var key in curve.keys) times.Add(Mathf.Clamp(key.time, 0f, clip.length));
            // FBX keys and frame-grid samples can differ by a float epsilon. Unity merges
            // near-duplicate times internally; merge them first to keep quaternion channels aligned.
            var sampleTimes = new List<float>();
            foreach (float time in times)
            {
                if (sampleTimes.Count == 0 || time - sampleTimes[sampleTimes.Count - 1] > .00001f)
                    sampleTimes.Add(time);
                else if (Mathf.Abs(time - clip.length) < .000001f)
                    sampleTimes[sampleTimes.Count - 1] = clip.length;
            }
            foreach (float time in sampleTimes)
            {
                Quaternion authoredRotation = Rotation(rotations, time);
                Quaternion rotation = (authoredRotation * Quaternion.Inverse(reference)).normalized;
                if (preserveRootHeightAndTilt)
                {
                    var forward = rotation * Vector3.forward; forward.y = 0f;
                    rotation = forward.sqrMagnitude > .000001f ? Quaternion.LookRotation(forward, Vector3.up) : previous;
                }
                if (Quaternion.Dot(previous, rotation) < 0f)
                    rotation = new Quaternion(-rotation.x, -rotation.y, -rotation.z, -rotation.w);
                previous = rotation;
                // motion * referencePose == original root pose, including rotation about its pivot.
                Vector3 authoredPosition = Position(positions, time);
                Vector3 position = authoredPosition - rotation * origin;
                if (preserveRootHeightAndTilt)
                {
                    // The capsule receives XZ/yaw. Crouch height, pitch and roll belong to the pose.
                    position.y = 0f;
                    Vector3 residualPosition = Quaternion.Inverse(rotation) * (authoredPosition - position);
                    Quaternion residualRotation = (Quaternion.Inverse(rotation) * authoredRotation).normalized;
                    if (Quaternion.Dot(previousPose, residualRotation) < 0f)
                        residualRotation = new Quaternion(-residualRotation.x, -residualRotation.y, -residualRotation.z, -residualRotation.w);
                    previousPose = residualRotation;
                    for (int n = 0; n < 3; n++) posePosition[n].AddKey(time, residualPosition[n]);
                    for (int n = 0; n < 4; n++) poseRotation[n].AddKey(time, residualRotation[n]);
                }
                for (int n = 0; n < 3; n++) motionPosition[n].AddKey(time, position[n]);
                for (int n = 0; n < 4; n++) motionRotation[n].AddKey(time, rotation[n]);
            }
            Write(clip, "", typeof(Animator), "RootT", motionPosition);
            Write(clip, "", typeof(Animator), "RootQ", motionRotation);
            for (int n = 0; n < 3; n++) positions[n] = AnimationCurve.Constant(0f, clip.length, origin[n]);
            for (int n = 0; n < 4; n++) rotations[n] = AnimationCurve.Constant(0f, clip.length, reference[n]);
            Write(clip, rootPath, typeof(Transform), "m_LocalPosition", preserveRootHeightAndTilt ? posePosition : positions);
            Write(clip, rootPath, typeof(Transform), "m_LocalRotation", preserveRootHeightAndTilt ? poseRotation : rotations);
            var settings = AnimationUtility.GetAnimationClipSettings(clip);
            settings.keepOriginalPositionXZ = settings.keepOriginalPositionY = settings.keepOriginalOrientation = true;
            // Do not redistribute the root trajectory over the pose or erase vertical motion.
            settings.loopBlendPositionXZ = settings.loopBlendPositionY = settings.loopBlendOrientation = false;
            AnimationUtility.SetAnimationClipSettings(clip, settings);
            EditorUtility.SetDirty(clip);
            return true;
        }

        static AnimationCurve[] Curves(int count)
        {
            var result = new AnimationCurve[count];
            for (int i = 0; i < count; i++) result[i] = new AnimationCurve();
            return result;
        }
        static AnimationCurve[] Read(AnimationClip clip, string path, string property, int count)
        {
            var result = new AnimationCurve[count];
            for (int i = 0; i < count; i++)
            {
                result[i] = AnimationUtility.GetEditorCurve(clip,
                    EditorCurveBinding.FloatCurve(path, typeof(Transform), property + "." + "xyzw"[i]));
                if (result[i] == null || result[i].length == 0) return null;
            }
            return result;
        }
        static Vector3 Position(AnimationCurve[] c, float t) => new Vector3(c[0].Evaluate(t), c[1].Evaluate(t), c[2].Evaluate(t));
        static Quaternion Rotation(AnimationCurve[] c, float t) => new Quaternion(c[0].Evaluate(t), c[1].Evaluate(t), c[2].Evaluate(t), c[3].Evaluate(t)).normalized;
        static void Write(AnimationClip clip, string path, Type type, string property, AnimationCurve[] curves)
        {
            var bindings = new EditorCurveBinding[curves.Length];
            for (int i = 0; i < curves.Length; i++)
            {
                for (int k = 0; k < curves[i].length; k++)
                {
                    AnimationUtility.SetKeyLeftTangentMode(curves[i], k, AnimationUtility.TangentMode.Linear);
                    AnimationUtility.SetKeyRightTangentMode(curves[i], k, AnimationUtility.TangentMode.Linear);
                }
                bindings[i] = EditorCurveBinding.FloatCurve(path, type, property + "." + "xyzw"[i]);
            }
            // Quaternion channels must change together when replacing an existing key layout.
            AnimationUtility.SetEditorCurves(clip, bindings, curves);
        }
    }
}

