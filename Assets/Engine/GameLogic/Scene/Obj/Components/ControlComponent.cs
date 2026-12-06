using System;
using System.Collections.Generic;
using GameFramework.Action;
using GameFramework.Asset;
using GameFramework.Input;
using UnityEngine;

namespace GameLogic
{
    // c0000-style flow in one component:
    // input -> *_onUpdate / *CommonFunction -> Exec* / MoveStart -> behavior event -> Action + TAE.
    // Scope: Run / Light / a000, full-body playback. Upper-body masks remain deferred.
    internal sealed class ControlComponent : ObjComponent
    {
        internal enum MoveDirection { Front, Back, Left, Right }
        private enum LowerState { Idle, Move, Stop, QuickTurn, Suspended }
        private enum BehaviorEvent
        {
            W_Idle, Event_Move,
            W_RunStopFront, W_RunStopBack, W_RunStopLeft, W_RunStopRight,
            W_QuickTurnLeft180, W_QuickTurnRight180
        }

        private const string ActionBundle = "Action/1000";
        private const float StopSpeedLevelThreshold = .35f;
        private static readonly string[] RunActions = { "20100", "20101", "20102", "20103" };
        private static readonly string[] StopActions = { "22100", "22101", "22102", "22103" };
        private static readonly string[] ActionNames = {
            "00000", "20100", "20101", "20102", "20103", "22100", "22101", "22102", "22103", "26020", "26030"
        };

        #region Inputs and behavior variables
        public float inputDeadZone = .05f;
        public bool rotateToMoveDirection = true;
        public float rotationSpeed = 720f;
        // Project tuning for normalized SpeedUpdate; never scales animation or world displacement.
        public float moveLevelRiseTime = .12f;
        public LayerMask groundLayers = Physics.DefaultRaycastLayers;
        public float spawnProbeHeight = 100f, spawnProbeDistance = 200f, maxFallSpeed = 45f;
        public bool UseExternalInput { get; set; }
        public Vector3 FacingDirectionOverride { get; set; }
        public bool GestureBlocksMovement { get; set; } // Reference effect 100200's movement gate.
        public bool QuickTurnDisabled { get; set; } // Reference effect 19946's turn gate.
        // Bridge for a future TAE/engine IsMoveCancelPossible writer. Null uses the documented fallbacks below.
        public bool? MoveCancelPossibleOverride { get; set; }
        public Vector3 MoveInput { get; private set; }
        public bool HasMoveInput => MoveInput.sqrMagnitude > inputDeadZone * inputDeadZone;
        public float MoveSpeedLevel => HasMoveInput ? 1f : 0f;
        public float MoveSpeedLevelReal { get; private set; }
        public float LastStopSpeedLevel { get; private set; }
        public int MoveSpeedIndex => 1;
        public int MoveWeightIndex => 0;
        public string HoldingGroup => "a000";
        public Vector3 PlanarVelocity { get; private set; }
        public bool IsAwaitingGround { get; private set; }
        public string CurrentStateName => lowerState.ToString();
        public string CurrentMovementAction { get; private set; }
        public string CurrentBehaviorEvent { get; private set; }
        public string CurrentUpperStateName => lowerState == LowerState.Suspended ? "Suspended" : "Move_Upper";
        public bool IsReadyForInput => display != null && display.IsModelLoaded && !IsAwaitingGround && AreActionsReady;
        public event Action<ActionTimelineData.Event, bool> LocomotionEvent;

        private DisplayComponent display;
        private ActionComponent actions;
        private LowerState lowerState;
        private MoveDirection moveDirection;
        private ActionComponent.RoleActionTimeline active;
        private float frameDelta;
        private int moveCancelWindowDepth;
        private Quaternion turnFrom, turnTo;
        // A free-movement facing request survives release until reached or superseded.
        private Vector3 pendingMoveFacing;
        private bool IsAnimationEnd => active == null || active.Time >= active.Length;
        private bool IsLockon => Planar(FacingDirectionOverride) != Vector3.zero;
        private bool IndependentFacing => !rotateToMoveDirection || IsLockon;
        private float TurnAngle => IsLockon ? Vector3.SignedAngle(facingForward, Planar(FacingDirectionOverride), Vector3.up) : 0f;
        private bool CanRequestMove => MoveSpeedLevel > 0f && !GestureBlocksMovement;
        private bool IsMoveCancelPossible => MoveCancelPossibleOverride ??
            (actions.CurrentAction != RoleActionId.None ? actions.IsMoveCancelPossible :
                lowerState != LowerState.QuickTurn || moveCancelWindowDepth > 0 || IsAnimationEnd);
        #endregion

        #region Lifecycle and input
        protected override void OnInitialize()
        {
            display = Owner.GetComponent<DisplayComponent>();
            actions = Owner.GetComponent<ActionComponent>();
            display.ModelChanged += OnModelChanged;
            if (display.IsModelLoaded) OnModelChanged();
        }
        public void SetMoveInput(Vector3 worldInput)
        {
            worldInput.y = 0f; MoveInput = Vector3.ClampMagnitude(worldInput, 1f);
            if (!HasMoveInput) MoveInput = Vector3.zero;
        }
        public override void BeforeUpdate()
        {
            if (UseExternalInput || !display.IsModelLoaded) return;
            var input = new Vector2(InputManager.GetAxis("Action", "Horizontal"), InputManager.GetAxis("Action", "Vertical"));
            SetMoveInput(GetCameraRelativeMoveInput(input));
            if (InputManager.GetButtonDown("Action", "LightAttack")) actions.RequestAction(RoleActionId.LightAttack);
        }
        public override void Update(float nowTime, float deltaTime)
        {
            if (!display.IsModelLoaded || deltaTime <= 0f) return;
            PollActions();
            if (!TryPlaceOnGround() || !IsReadyForInput) return;
            frameDelta = deltaTime;
            if (actions.CurrentAction != RoleActionId.None)
            {
                if (!FullBodyCommonFunction()) { SuspendLocomotion(); return; }
            }
            else
            {
                if (active != null && active.AnimationInterrupted) SuspendLocomotion();
                if (lowerState == LowerState.Suspended) lowerState = LowerState.Idle;
                Lower_SM_onUpdate();
            }
            UpdateFacing(deltaTime);
            AdvanceAction(deltaTime);
        }
        private void OnModelChanged()
        {
            ReleaseActions();
            PlanarVelocity = Vector3.zero; verticalSpeed = 0f; IsAwaitingGround = false;
            MoveSpeedLevelReal = LastStopSpeedLevel = 0f;
            SetMoveInput(Vector3.zero); FacingDirectionOverride = Vector3.zero;
            MoveCancelPossibleOverride = null; moveCancelWindowDepth = 0;
            lowerState = LowerState.Idle; moveDirection = MoveDirection.Front;
            if (!display.IsModelLoaded) return;
            BindRootMotion();
            foreach (string name in ActionNames)
                loadedActions.Add(name, new LoadedAction { Request = AssetManager.LoadAssetAsync(ActionBundle, name) });
        }
        public override void Dispose()
        {
            display.ModelChanged -= OnModelChanged;
            ReleaseActions(); display.UseAnimationRootMotion(null);
            if (ownsController && controller != null)
            {
                if (Application.isPlaying) UnityEngine.Object.Destroy(controller);
                else UnityEngine.Object.DestroyImmediate(controller);
            }
            controller = null; LocomotionEvent = null;
        }
        #endregion

        #region Lower_SM callbacks and transition priority
        private void Lower_SM_onUpdate()
        {
            switch (lowerState)
            {
                case LowerState.Idle: IdleCommonFunction(); break;
                case LowerState.Move: Move_onUpdate(); MoveCommonFunction(); break;
                case LowerState.Stop: StopCommonFunction(); break;
                case LowerState.QuickTurn: QuickTurnCommonFunction(); break;
            }
        }
        private void IdleCommonFunction()
        {
            if (ExecQuickTurn()) return;
            if (ExecAttack()) return;
            if (MoveStart()) return;
            ExecEvent(BehaviorEvent.W_Idle);
        }
        private void Move_onUpdate()
        {
            // Reference Move_onUpdate updates selection speed; MoveCommonFunction then checks requests/stop.
            SpeedUpdate();
        }
        private void MoveCommonFunction()
        {
            if (ExecAttack()) return;
            if (ExecStop()) return;
            UpdateMoveDirection();
            ExecEvent(BehaviorEvent.Event_Move);
        }
        private void StopCommonFunction()
        {
            if (ExecQuickTurn()) return;
            if (ExecAttack()) return;
            if (MoveStart()) return;
            // Native graph owns clip-end exit. Here the Action timeline supplies that completion event.
            if (IsAnimationEnd) ExecEvent(BehaviorEvent.W_Idle);
        }
        private void QuickTurnCommonFunction()
        {
            if (ExecAttack()) return;
            if (MoveStartonCancelTiming()) return;
            // QuickTurn_Upper callbacks return to Idle on unlock or animation end.
            if (!IsLockon || IsAnimationEnd) ExecEvent(BehaviorEvent.W_Idle);
        }
        private bool FullBodyCommonFunction()
        {
            // Supported subset of the reference attack cancellation order.
            if (ExecQuickTurnOnCancelTiming()) return true;
            return MoveStartonCancelTiming();
        }
        #endregion

        #region c0000-style guarded transitions
        private bool MoveStart()
        {
            if (!CanRequestMove || !AreActionsReady) return false;
            if (lowerState != LowerState.Move)
            {
                MoveSpeedLevelReal = 0f;
                SpeedUpdate();
            }
            UpdateMoveDirection();
            return ExecEvent(BehaviorEvent.Event_Move);
        }
        private bool MoveStartonCancelTiming()
        {
            if (!IsMoveCancelPossible || !CanRequestMove || !AreActionsReady) return false;
            if (actions.CurrentAction != RoleActionId.None) actions.CancelToLocomotion();
            return MoveStart();
        }
        private bool ExecStop()
        {
            if (MoveSpeedLevel > 0f && !GestureBlocksMovement) return false;
            LastStopSpeedLevel = MoveSpeedLevelReal;
            return ExecEvent(LastStopSpeedLevel <= StopSpeedLevelThreshold ? BehaviorEvent.W_Idle :
                (BehaviorEvent)((int)BehaviorEvent.W_RunStopFront + (int)moveDirection));
        }
        private bool CanQuickTurn => IsLockon && !QuickTurnDisabled && Mathf.Abs(TurnAngle) >= 45f &&
            lowerState != LowerState.QuickTurn && AreActionsReady;
        private bool ExecQuickTurn()
        {
            if (!CanQuickTurn) return false;
            var target = Quaternion.LookRotation(Planar(FacingDirectionOverride));
            if (!ExecEvent(TurnAngle < 0f ? BehaviorEvent.W_QuickTurnLeft180 : BehaviorEvent.W_QuickTurnRight180)) return false;
            turnFrom = Quaternion.LookRotation(facingForward); turnTo = target;
            return true;
        }
        private bool ExecQuickTurnOnCancelTiming()
        {
            if (!IsMoveCancelPossible || !CanQuickTurn) return false;
            if (actions.CurrentAction != RoleActionId.None) actions.CancelToLocomotion();
            return ExecQuickTurn();
        }
        private bool ExecAttack()
        {
            if (!actions.TryStartRequestedAction()) return false;
            SuspendLocomotion();
            return true;
        }
        private void SpeedUpdate()
        {
            MoveSpeedLevelReal = Mathf.MoveTowards(MoveSpeedLevelReal, MoveSpeedLevel,
                frameDelta / Mathf.Max(.001f, moveLevelRiseTime));
        }
        #endregion

        #region Behavior graph selectors and event dispatch
        private void UpdateMoveDirection()
        {
            moveDirection = IndependentFacing ? SelectDirection(MoveInput, facingForward, moveDirection) : MoveDirection.Front;
        }
        internal static MoveDirection SelectDirection(Vector3 movement, Vector3 facing, MoveDirection previous)
        {
            float angle = Vector3.SignedAngle(Planar(facing), Planar(movement), Vector3.up);
            float center = previous == MoveDirection.Front ? 0f : previous == MoveDirection.Back ? 180f : previous == MoveDirection.Left ? -90f : 90f;
            // Project hysteresis; native Set4DirectionMovementThreshold implementation is not recovered.
            if (Mathf.Abs(Mathf.DeltaAngle(center, angle)) <= 50f) return previous;
            if (Mathf.Abs(angle) <= 45f) return MoveDirection.Front;
            if (Mathf.Abs(angle) >= 135f) return MoveDirection.Back;
            return angle < 0f ? MoveDirection.Left : MoveDirection.Right;
        }
        private bool ExecEvent(BehaviorEvent behaviorEvent)
        {
            LowerState next;
            string action;
            switch (behaviorEvent)
            {
                case BehaviorEvent.Event_Move:
                    next = LowerState.Move; action = RunActions[(int)moveDirection]; break;
                case BehaviorEvent.W_QuickTurnLeft180:
                case BehaviorEvent.W_QuickTurnRight180:
                    next = LowerState.QuickTurn; action = behaviorEvent == BehaviorEvent.W_QuickTurnLeft180 ? "26020" : "26030"; break;
                case BehaviorEvent.W_Idle:
                    next = LowerState.Idle; action = "00000"; break;
                default:
                    next = LowerState.Stop; action = StopActions[(int)behaviorEvent - (int)BehaviorEvent.W_RunStopFront]; break;
            }
            if (CurrentMovementAction == action && active != null &&
                (next == LowerState.Idle || next == LowerState.Move || !IsAnimationEnd)) return true;
            if (!loadedActions.TryGetValue(action, out var entry) || !entry.Ready) return false;
            float phase = lowerState == LowerState.Move && next == LowerState.Move && active != null
                ? Mathf.Repeat(active.Time / active.Length, 1f) : 0f;
            active?.Stop(); moveCancelWindowDepth = 0;
            lowerState = next; active = entry.Timeline;
            CurrentMovementAction = action; CurrentBehaviorEvent = behaviorEvent.ToString();
            if (next == LowerState.Idle) MoveSpeedLevelReal = 0f; // Idle_onActivate.
            active.Start(phase * active.Length);
            return true;
        }
        private void AdvanceAction(float deltaTime)
        {
            if (active == null) return;
            if (lowerState == LowerState.Idle || lowerState == LowerState.Move) active.AdvanceLoop(deltaTime);
            else active.AdvanceTo(Mathf.Min(active.Time + deltaTime, active.Length));
            // Current 26020/26030 exports contain no native root yaw; this is the project's facing bridge.
            if (lowerState == LowerState.QuickTurn)
                SetFacing(Quaternion.Slerp(turnFrom, turnTo, Mathf.SmoothStep(0f, 1f, active.Time / active.Length)));
        }
        private void SuspendLocomotion()
        {
            active?.Stop(); active = null; CurrentMovementAction = CurrentBehaviorEvent = null;
            moveCancelWindowDepth = 0; pendingMoveFacing = Vector3.zero;
            MoveSpeedLevelReal = 0f; lowerState = LowerState.Suspended;
        }
        private void DispatchLocomotionEvent(ActionTimelineData.Event clip, bool entering)
        {
            // Optional authored Action range, not a guessed mapping from raw TAE event numbers.
            if (clip.Type == "MoveCancel") moveCancelWindowDepth = Mathf.Max(0, moveCancelWindowDepth + (entering ? 1 : -1));
            LocomotionEvent?.Invoke(clip, entering);
        }
        #endregion

        #region Root Motion, facing, capsule and ground
        private CharacterController controller;
        private bool ownsController;
        private Vector3 spawnPosition, facingForward = Vector3.forward;
        private RaycastHit[] groundHits = new RaycastHit[16];
        private float verticalSpeed;
        private void UpdateFacing(float deltaTime)
        {
            if (lowerState == LowerState.QuickTurn || lowerState == LowerState.Suspended)
            {
                pendingMoveFacing = Vector3.zero;
                return;
            }
            var facing = Planar(FacingDirectionOverride);
            if (facing != Vector3.zero)
            {
                // Lock-on owns facing; never finish an obsolete free-movement turn afterwards.
                pendingMoveFacing = Vector3.zero;
                if (lowerState == LowerState.Stop) return;
            }
            else
            {
                if (!rotateToMoveDirection || GestureBlocksMovement)
                {
                    pendingMoveFacing = Vector3.zero;
                    return;
                }
                // Latch an accepted movement request in world space. Release changes the Action,
                // but Idle/RunStop can still finish its facing without generating extra translation.
                if (lowerState == LowerState.Move && CanRequestMove) pendingMoveFacing = Planar(MoveInput);
                facing = pendingMoveFacing;
            }
            if (facing == Vector3.zero) return;
            var target = Quaternion.LookRotation(facing);
            var rotation = Quaternion.RotateTowards(Quaternion.LookRotation(facingForward), target, rotationSpeed * deltaTime);
            if (Quaternion.Angle(rotation, target) <= .01f)
            {
                SetFacing(target);
                pendingMoveFacing = Vector3.zero;
            }
            else SetFacing(rotation);
        }
        private void BindRootMotion()
        {
            facingForward = Planar(display.Root.forward);
            if (facingForward == Vector3.zero) facingForward = Vector3.forward;
            display.UseAnimationRootMotion(ApplyRootMotion);
            controller = display.Root.GetComponent<CharacterController>();
            if (controller == null)
            {
                controller = display.Root.gameObject.AddComponent<CharacterController>();
                controller.height = 1.65f; controller.radius = .23f;
                controller.center = Vector3.up * (controller.height * .5f);
                controller.skinWidth = .02f; controller.stepOffset = .25f;
                ownsController = true;
            }
            spawnPosition = display.Root.position;
            IsAwaitingGround = true;
            TryPlaceOnGround();
        }

        private bool TryPlaceOnGround()
        {
            if (!IsAwaitingGround) return true;
            if (controller == null || display.Root == null) return false;
            Physics.SyncTransforms();
            float height = Mathf.Max(1f, spawnProbeHeight);
            var scene = PhysicsSceneExtensions.GetPhysicsScene(display.Root.gameObject.scene);
            if (!scene.IsValid()) return false;
            int count;
            while (true)
            {
                count = scene.Raycast(spawnPosition + Vector3.up * height, Vector3.down, groundHits,
                    Mathf.Max(height + 1f, spawnProbeDistance), groundLayers, QueryTriggerInteraction.Ignore);
                if (count < groundHits.Length) break;
                Array.Resize(ref groundHits, groundHits.Length * 2);
            }
            float nearest = float.PositiveInfinity;
            RaycastHit ground = default;
            for (int i = 0; i < count; i++)
            {
                var hit = groundHits[i];
                if (hit.collider.transform.IsChildOf(display.Root) || hit.distance >= nearest ||
                    hit.normal.y < Mathf.Cos(controller.slopeLimit * Mathf.Deg2Rad)) continue;
                nearest = hit.distance; ground = hit;
            }
            if (float.IsPositiveInfinity(nearest)) return false;
            bool enabled = controller.enabled; controller.enabled = false;
            display.Root.position = new Vector3(spawnPosition.x, ground.point.y + controller.skinWidth + .005f, spawnPosition.z);
            controller.enabled = enabled;
            PlanarVelocity = Vector3.zero; verticalSpeed = -2f; IsAwaitingGround = false;
            Physics.SyncTransforms();
            return true;
        }

        private void SetFacing(Quaternion rotation)
        {
            display.Root.rotation = rotation;
            facingForward = Planar(display.Root.forward);
        }

        private void ApplyRootMotion(Vector3 deltaPosition, Quaternion deltaRotation, float deltaTime)
        {
            if (IsAwaitingGround || controller == null || !controller.enabled || deltaTime <= 0f) return;
            // Idle may still blend an outgoing run pose. Its residual horizontal root delta
            // must not keep translating a released tap while the facing request finishes.
            // RunStop and full-body actions retain their authored Root Motion.
            if (lowerState == LowerState.Idle && actions.CurrentAction == RoleActionId.None)
            {
                deltaPosition.x = 0f;
                deltaPosition.z = 0f;
            }
            if (controller.isGrounded && verticalSpeed < 0f) verticalSpeed = -2f;
            verticalSpeed = Mathf.Max(verticalSpeed + Physics.gravity.y * deltaTime, -Mathf.Max(1f, maxFallSpeed));
            var before = display.Root.position;
            var collisions = controller.Move(deltaPosition + Vector3.up * (verticalSpeed * deltaTime));
            if ((collisions & CollisionFlags.Below) != 0) verticalSpeed = -2f;
            var delta = display.Root.position - before; delta.y = 0f;
            PlanarVelocity = delta / deltaTime;
            SetFacing(display.Root.rotation * deltaRotation);
        }

        #endregion

        #region Action resource lifetime
        private sealed class LoadedAction : IDisposable
        {
            public AssetRequest Request;
            public ActionComponent.RoleActionTimeline Timeline;
            public bool Ready, Failed;
            public void Dispose()
            {
                if (Request != null) AssetManager.UnLoadAssetAsync(Request);
                Request = null; Timeline?.Dispose(); Timeline = null;
            }
        }
        private readonly Dictionary<string, LoadedAction> loadedActions = new Dictionary<string, LoadedAction>();
        private bool AreActionsReady
        {
            get { foreach (var entry in loadedActions.Values) if (!entry.Ready) return false; return loadedActions.Count > 0; }
        }
        private void PollActions()
        {
            foreach (var pair in loadedActions)
            {
                var entry = pair.Value;
                if (entry.Ready || entry.Failed) continue;
                if (entry.Request != null && entry.Request.isDone)
                {
                    try
                    {
                        if (entry.Request.result != Request.Result.Success || !(entry.Request.asset is TextAsset json))
                            throw new InvalidOperationException(entry.Request.error ?? "Action JSON is missing.");
                        entry.Timeline = new ActionComponent.RoleActionTimeline(display, ActionTimelineJson.Read(json.text), DispatchLocomotionEvent);
                    }
                    catch (Exception error)
                    {
                        entry.Failed = true;
                        Debug.LogError($"Unable to load Action '{ActionBundle}/{pair.Key}': {error.Message}");
                    }
                    finally { AssetManager.UnLoadAssetAsync(entry.Request); entry.Request = null; }
                }
                if (entry.Timeline == null || !entry.Timeline.IsLoaded) continue;
                if (entry.Timeline.FailedAnimation != null)
                {
                    Debug.LogError($"Unable to load animation '{entry.Timeline.FailedAnimation}'.");
                    entry.Timeline.Dispose(); entry.Timeline = null; entry.Failed = true;
                }
                else entry.Ready = true;
            }
        }
        private void ReleaseActions()
        {
            SuspendLocomotion();
            foreach (var entry in loadedActions.Values) entry.Dispose();
            loadedActions.Clear();
        }
        #endregion

        private static Vector3 Planar(Vector3 value)
        {
            value.y = 0f;
            return value.sqrMagnitude > .0001f ? value.normalized : Vector3.zero;
        }
        private static Vector3 GetCameraRelativeMoveInput(Vector2 input)
        {
            if (input == Vector2.zero) return Vector3.zero;
            var camera = CameraCtrl.GetMainCamera();
            var forward = camera != null ? Planar(camera.transform.forward) : Vector3.forward;
            if (forward == Vector3.zero) forward = Vector3.forward;
            return Vector3.Cross(forward, Vector3.up).normalized * input.x + forward * input.y;
        }
    }
}
