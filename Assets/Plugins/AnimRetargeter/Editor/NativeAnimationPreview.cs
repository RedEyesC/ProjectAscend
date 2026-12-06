using System;
using System.Reflection;
using UnityEditor;
using UnityEngine;

namespace BlackRail.Retargeting
{
    // Public Editor preview entry points; the version-checked bridge selects the model for
    // Unity's internal AvatarPreview, which has no public model-selection API in 2021.3.
    public sealed class NativeAnimationPreview : IDisposable
    {
        const BindingFlags Flags=BindingFlags.Instance|BindingFlags.Public|BindingFlags.NonPublic;
        Editor editor;
        object avatar,time;
        Mesh emptyFloor;
        Material floorMaterial;
        FieldInfo currentTime;
        PropertyInfo nextTime,playing;
        public float Time {get {return time!=null?(float)currentTime.GetValue(time):0;}}
        public bool IsPlaying {get {return time!=null && (bool)playing.GetValue(time,null);}}
        public GameObject PreviewObject {get {return avatar==null?null:(GameObject)avatar.GetType().GetProperty("PreviewObject",Flags).GetValue(avatar,null);}}
        public void Load(AnimationClip clip,GameObject model)
        {
            Dispose();
            try
            {
                editor=Editor.CreateEditor(clip);
                var type=editor.GetType();var init=type.GetMethod("Init",Flags);var field=type.GetField("m_AvatarPreview",Flags);
                if(init==null || field==null) throw new NotSupportedException("此 Unity 版本未提供兼容的 AnimationClip 预览接口。");
                init.Invoke(editor,null);avatar=field.GetValue(editor);
                var set=avatar.GetType().GetMethod("SetPreview",Flags);
                if(set==null) throw new NotSupportedException("此 Unity 版本无法指定预览模型。");
                set.Invoke(avatar,new object[]{model});
                avatar.GetType().GetMethod("ResetPreviewFocus",Flags).Invoke(avatar,null);
                time=avatar.GetType().GetField("timeControl",Flags).GetValue(avatar);
                currentTime=time.GetType().GetField("currentTime",Flags);nextTime=time.GetType().GetProperty("nextCurrentTime",Flags);playing=time.GetType().GetProperty("playing",Flags);
                if(currentTime==null || nextTime==null || playing==null) throw new NotSupportedException("此 Unity 版本的原生时间轴接口不兼容。");
                currentTime.SetValue(time,0f);
                time.GetType().GetField("startTime",Flags).SetValue(time,0f);
                time.GetType().GetField("stopTime",Flags).SetValue(time,Mathf.Max(.0001f,clip.length));
                // Front three-quarter view; the native mouse controls retain all further camera changes.
                var direction=avatar.GetType().GetField("m_PreviewDir",Flags);
                if(direction!=null) direction.SetValue(avatar,new Vector2(160,-10));
                var reference=avatar.GetType().GetField("m_ShowReference",Flags);
                if(reference!=null) reference.SetValue(avatar,false);
                ConfigureSrpFloor();
            }
            catch {Dispose();throw;}
        }
        public void Draw(Rect rect)
        {
            if(!editor) return;
            // AvatarPreview's scroll handler does not hit-test its rectangle. Without
            // this guard the first pane consumes wheel input intended for the other.
            // Keep the normal IMGUI control sequence, but hide that event from views
            // outside the pointer, then restore it so the hovered pane can handle it.
            var evt=Event.current;
            bool ignoreWheel=evt.type==EventType.ScrollWheel && !rect.Contains(evt.mousePosition);
            if(ignoreWheel) evt.type=EventType.Ignore;
            try {editor.OnInteractivePreviewGUI(rect,EditorStyles.helpBox);}
            finally {if(ignoreWheel) evt.type=EventType.ScrollWheel;}
        }
        public void DrawSynchronized(Rect rect,float seconds)
        {
            if(time==null) return;
            playing.SetValue(time,false,null);
            if(Event.current.type==EventType.Repaint) SetTime(seconds);
            // Clip the native per-view timeline. Both views use the host's shared clock;
            // AvatarPreview still handles the model, floor, camera gestures and frame label.
            GUI.BeginGroup(rect);
            try {Draw(new Rect(0,-20,rect.width,rect.height+20));}
            finally {GUI.EndGroup();}
        }
        void ConfigureSrpFloor()
        {
            // In Unity 2021 URP, AvatarPreview's second (built-in) camera pass loses the
            // SRP character depth and draws its grid over the body. Render the floor
            // with the character in the first SRP pass instead. It inherits native
            // character visibility, so the second pass sees neither mesh nor floor.
            if(UnityEngine.Rendering.GraphicsSettings.currentRenderPipeline==null) return;
            var shader=Shader.Find("Universal Render Pipeline/Unlit");if(!shader) return;
            avatar.GetType().GetMethod("Init",Flags).Invoke(avatar,null);
            emptyFloor=new Mesh {name="Empty native floor (SRP compatibility)",hideFlags=HideFlags.HideAndDontSave};
            avatar.GetType().GetField("m_FloorPlane",Flags).SetValue(avatar,emptyFloor);
            var go=new GameObject("__RetargetPreviewFloor",typeof(MeshFilter),typeof(MeshRenderer));
            go.hideFlags=HideFlags.HideAndDontSave;go.transform.SetParent(PreviewObject.transform,false);
            go.transform.localPosition=new Vector3(0,-.015f,0);go.transform.localScale=Vector3.one*10;
            go.GetComponent<MeshFilter>().sharedMesh=Resources.GetBuiltinResource<Mesh>("New-Plane.fbx");
            floorMaterial=new Material(shader) {name="Preview grid",hideFlags=HideFlags.HideAndDontSave};
            floorMaterial.SetTexture("_BaseMap",EditorGUIUtility.Load("Avatar/Textures/AvatarFloor.png") as Texture2D);
            floorMaterial.SetTextureScale("_BaseMap",Vector2.one*80);
            floorMaterial.SetColor("_BaseColor",new Color(.38f,.38f,.38f,1));
            // Unity's grid texture stores its lines in alpha, not RGB.
            floorMaterial.SetFloat("_AlphaClip",1);floorMaterial.SetFloat("_Cutoff",.05f);
            floorMaterial.EnableKeyword("_ALPHATEST_ON");
            var renderer=go.GetComponent<MeshRenderer>();renderer.sharedMaterial=floorMaterial;
            renderer.shadowCastingMode=UnityEngine.Rendering.ShadowCastingMode.Off;
            renderer.enabled=false;
        }
        public void SetTime(float seconds) {if(time!=null)nextTime.SetValue(time,seconds,null);}
        public void Dispose()
        {
            if(editor) UnityEngine.Object.DestroyImmediate(editor);
            if(emptyFloor) UnityEngine.Object.DestroyImmediate(emptyFloor);
            if(floorMaterial) UnityEngine.Object.DestroyImmediate(floorMaterial);
            emptyFloor=null;floorMaterial=null;
            editor=null;avatar=null;time=null;currentTime=null;nextTime=null;playing=null;
        }
    }
}
