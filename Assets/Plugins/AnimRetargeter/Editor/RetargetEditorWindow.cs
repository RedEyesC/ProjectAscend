using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace BlackRail.Retargeting
{
    public class RetargetEditorWindow : EditorWindow
    {
        [SerializeField] RetargetProfile profile;
        SerializedObject serialized;
        Vector2 scroll, sourceScroll, targetScroll;
        string sourceSearch="",targetSearch="",sourceSelection,targetSelection,status="";
        bool animatedOnly=true,details,rootOpen=true,ikOpen,bakeOpen=true,referenceOpen;
        bool bodyOpen,attachmentOpen;
        string attachmentFilter="Weapon";
        RetargetContext context;
        NativeAnimationPreview nativePreview;
        NativeAnimationPreview sourcePreview;
        AnimationClip bakedPreviewClip;
        int previewSide;
        AnimationClip previewClip;
        float previewTime;
        bool comparisonPlaying;
        float comparisonSpeed=1;
        double lastPreviewTick;
        [MenuItem("Tools/AnimRetargeter")]
        public static void Open() {GetWindow<RetargetEditorWindow>("骨骼重定向").minSize=new Vector2(720,650);}
        public static void CreateProfileAsset()
        {
            string path=EditorUtility.SaveFilePanelInProject("新建重定向配置","RetargetProfile","asset","");
            if(string.IsNullOrEmpty(path)) return;
            var p=CreateInstance<RetargetProfile>();AssetDatabase.CreateAsset(p,path);
            var window=GetWindow<RetargetEditorWindow>("骨骼重定向");window.ChangeProfile(p);
            Selection.activeObject=p;
        }
        void OnEnable() {SceneView.duringSceneGui+=DrawScene;EditorApplication.update+=Tick;AssemblyReloadEvents.beforeAssemblyReload+=ClearPreview;}
        void OnDisable() {SceneView.duringSceneGui-=DrawScene;EditorApplication.update-=Tick;AssemblyReloadEvents.beforeAssemblyReload-=ClearPreview;ClearPreview();}
        void Tick()
        {
            double now=EditorApplication.timeSinceStartup;
            if(nativePreview!=null && previewSide==2 && comparisonPlaying && previewClip)
            {
                previewTime=Mathf.Repeat(previewTime+(float)(now-lastPreviewTick)*comparisonSpeed,Mathf.Max(.0001f,previewClip.length));
                SamplePreview();Repaint();
            }
            else if(nativePreview!=null && nativePreview.IsPlaying) Repaint();
            lastPreviewTick=now;
        }
        void ChangeProfile(RetargetProfile p) {ClearPreview();profile=p;serialized=p?new SerializedObject(p):null;sourceSelection=targetSelection=null;}
        void OnGUI()
        {
            EditorGUILayout.BeginHorizontal(EditorStyles.toolbar);
            var selected=(RetargetProfile)EditorGUILayout.ObjectField(profile,typeof(RetargetProfile),false);
            if(selected!=profile) ChangeProfile(selected);
            if(GUILayout.Button("Create",EditorStyles.toolbarButton,GUILayout.Width(65)))
            {
                string path=EditorUtility.SaveFilePanelInProject("新建重定向配置","RetargetProfile","asset","");
                if(path!="") {var p=CreateInstance<RetargetProfile>();AssetDatabase.CreateAsset(p,path);ChangeProfile(p);}
            }
            if(GUILayout.Button("保存",EditorStyles.toolbarButton,GUILayout.Width(50))) AssetDatabase.SaveAssets();
            EditorGUILayout.EndHorizontal();
            if(!profile) {EditorGUILayout.HelpBox("创建或选择 RetargetProfile，然后设置源模型、目标模型和源动画。",MessageType.Info);if(GUILayout.Button("创建 common → Anbi 示例配置")) Run(()=>ChangeProfile(RetargetExample.Create()));return;}
            if(serialized==null || serialized.targetObject!=profile) serialized=new SerializedObject(profile);
            serialized.Update();scroll=EditorGUILayout.BeginScrollView(scroll);
            EditorGUI.BeginChangeCheck();
            Field("sourceModel","Source Model");Field("targetModel","Target Model");Field("clips","Source Clips",true);
            if(GUILayout.Button("从源 FBX 添加全部动画（过滤 __preview__）")) Run(()=>{
                Undo.RecordObject(profile,"Add clips");profile.clips=AssetDatabase.LoadAllAssetsAtPath(AssetDatabase.GetAssetPath(profile.sourceModel)).OfType<AnimationClip>().Where(c=>!c.name.StartsWith("__preview__")).ToList();EditorUtility.SetDirty(profile);serialized.Update();});
            referenceOpen=EditorGUILayout.Foldout(referenceOpen,"参考姿态 / 朝向",true);
            if(referenceOpen) {Field("alignArmAndHandReference","自动校准手臂与掌心参考姿态");Field("sourceReferencePose","源参考姿态 Clip");Field("sourceReferenceTime","源参考时间");Field("targetReferencePose","目标参考姿态 Clip");Field("targetReferenceTime","目标参考时间");Field("sourceFacingCorrection","源朝向校正 (Euler)");EditorGUILayout.HelpBox("手臂按骨段方向、手掌按食指/中指/小指构成的掌心平面校准，消除源/目标静止姿态差异。",MessageType.Info);}
            if(EditorGUI.EndChangeCheck()) {serialized.ApplyModifiedProperties();ClearPreview();}
            EditorGUILayout.BeginHorizontal();
            if(GUILayout.Button("Auto Match Animated Bones")) Mutate(()=>status="当前映射 "+RetargetSkeletonUtility.AutoMatch(profile)+" 条；未匹配骨骼需人工确认。");
            if(GUILayout.Button("验证配置")) Run(()=>{var e=profile.clips.Where(c=>c).SelectMany(c=>RetargetSkeletonUtility.Validate(profile,c)).Distinct().ToArray();status=e.Length==0?"配置检查通过。":string.Join("\n",e);});
            EditorGUILayout.EndHorizontal();
            DrawMapping();
            EditorGUI.BeginChangeCheck();
            details=EditorGUILayout.Foldout(details,"Mapping Details / Rotation Offsets",true);if(details) Field("mappings","骨骼映射",true);
            rootOpen=EditorGUILayout.Foldout(rootOpen,"Root Motion",true);
            if(rootOpen)
            {
                Field("rootMotion","模式");Field("exportUnityRootMotion","导出 Unity Animator Root Motion");Field("preserveRootHeightAndTilt","根高度与倾斜保留为骨骼姿态");Field("sourceRoot","Source Root 路径");Field("targetRoot","Target Root 路径");
                if(GUILayout.Button("Guess Root From Bone Mappings")) Mutate(()=>RetargetSkeletonUtility.GuessRoot(profile));
                Field("autoScaleTranslation","按映射骨架高度缩放");Field("translationScale","额外位移比例");Field("horizontal","Horizontal X/Z");Field("vertical","Vertical Y");Field("transferRootRotation","迁移根旋转");
            }
            ikOpen=EditorGUILayout.Foldout(ikOpen,"IK 后处理 / 足底锁定",true);
            if(ikOpen) {if(GUILayout.Button("Auto Detect Hand/Foot Chains")) Mutate(()=>RetargetSkeletonUtility.AutoDetectIK(profile));Field("ikChains","IK Chains",true);EditorGUILayout.HelpBox("距离与速度使用 Unity 世界单位。Pole 为目标骨架相对路径。足锁预览会从 0 按采样率重放以保持与烘焙一致。",MessageType.Info);}
            bodyOpen=EditorGUILayout.Foldout(bodyOpen,"体型补偿 / 手部避让",true);
            if(bodyOpen)
            {
                if(GUILayout.Button("添加手部体型补偿预设")) Mutate(()=>RetargetCorrections.AddBodyCompensation(profile));
                Field("bodyCapsules","身体代理胶囊",true);
                EditorGUILayout.HelpBox("在 IK Chains 中调整 Goal Offset（模型空间位移）、Pole Offset（肘部方向）与 Clearance。TargetFK 保留目标角色自身肢体比例；Anchor 可将手部目标固定到指定骨骼。避让仅约束末端目标，复杂衣物穿插仍需人工检查。",MessageType.Info);
            }
            attachmentOpen=EditorGUILayout.Foldout(attachmentOpen,"特殊骨骼 / 武器与收纳姿态",true);
            if(attachmentOpen)
            {
                Field("attachmentReferenceClip","目标专用参考动画");Field("attachmentReferenceTime","参考帧时间（秒）");
                attachmentFilter=EditorGUILayout.TextField("路径过滤",attachmentFilter);
                if(GUILayout.Button("从参考帧捕获过滤后的未映射骨骼")) Mutate(()=>status="已捕获 "+RetargetCorrections.CaptureAttachments(profile,attachmentFilter)+" 个特殊骨骼。");
                Field("attachments","固定姿态约束",true);
                EditorGUILayout.HelpBox("每项 Position / Rotation 相对 Anchor Path，Scale 为目标骨骼局部缩放。先改锚点再重新捕获可保留参考动画中的挂载位置；改数值可手动调整。约束在 IK 后执行，父级运动继续跟随，位置/旋转/缩放均写入最终动画。",MessageType.Info);
            }
            bakeOpen=EditorGUILayout.Foldout(bakeOpen,"批量烘焙",true);
            if(bakeOpen) {Field("frameRate","Frame Rate");Field("interpolation","插值");Field("outputFolder","Output Folder");Field("clipExports","逐片段导出名称 / 循环",true);Field("overwriteExistingClips","更新同名动画（保留 GUID）");
                EditorGUILayout.HelpBox("逐片段设置用于固定文件名和循环方式。更新同名动画会保留已有资源引用；参考姿态、IK 和特殊骨骼修正同时用于预览与导出。",MessageType.Info);}
            if(EditorGUI.EndChangeCheck()) {serialized.ApplyModifiedProperties();ClearPreview();}
            if(bakeOpen && GUILayout.Button("Bake All Clips",GUILayout.Height(30))) Run(BakeAll);
            EditorGUILayout.Space();DrawPreview();
            if(!string.IsNullOrEmpty(status)) EditorGUILayout.HelpBox(status,MessageType.Info);
            EditorGUILayout.EndScrollView();serialized.ApplyModifiedProperties();
        }
        void Field(string property,string label,bool children=false) {EditorGUILayout.PropertyField(serialized.FindProperty(property),new GUIContent(label),children);}
        void Mutate(Action action) {serialized.ApplyModifiedProperties();Run(()=>{Undo.RecordObject(profile,"Retarget configuration");action();EditorUtility.SetDirty(profile);ClearPreview();serialized.Update();});}
        void Run(Action action) {try {action();} catch(OperationCanceledException e) {status=e.Message;} catch(Exception e) {status=e.Message;Debug.LogException(e);}}
        void DrawMapping()
        {
            if(!profile.sourceModel || !profile.targetModel) return;
            animatedOnly=EditorGUILayout.ToggleLeft("Only show animated（仅源动画骨骼）",animatedOnly);
            var source=RetargetSkeletonUtility.BuildPathMap(profile.sourceModel);var target=RetargetSkeletonUtility.BuildPathMap(profile.targetModel);
            var animated=RetargetSkeletonUtility.AnimatedPaths(profile.clips);
            EditorGUILayout.BeginHorizontal();
            DrawTree(source,true,animated);DrawTree(target,false,animated);
            EditorGUILayout.EndHorizontal();
            EditorGUILayout.BeginHorizontal();
            using(new EditorGUI.DisabledScope(sourceSelection==null || targetSelection==null))
            if(GUILayout.Button("Map Selected")) Mutate(()=>{
                if(profile.mappings.Any(m=>m.targetPath==targetSelection && m.sourcePath!=sourceSelection)) throw new InvalidOperationException("目标骨骼已占用，请先清除原映射。");
                var m=profile.mappings.Find(x=>x.sourcePath==sourceSelection);
                if(m==null) profile.mappings.Add(new BoneMapping {sourcePath=sourceSelection,targetPath=targetSelection});else m.targetPath=targetSelection;
            });
            using(new EditorGUI.DisabledScope(sourceSelection==null)) if(GUILayout.Button("Clear Mapping")) Mutate(()=>profile.mappings.RemoveAll(m=>m.sourcePath==sourceSelection));
            EditorGUILayout.EndHorizontal();
            EditorGUILayout.LabelField("映射数: "+profile.mappings.Count+"    源: "+(sourceSelection??"未选")+" → 目标: "+(targetSelection??"未选"),EditorStyles.wordWrappedMiniLabel);
        }
        void DrawTree(Dictionary<string,Transform> bones,bool source,HashSet<string> animated)
        {
            EditorGUILayout.BeginVertical(GUILayout.Width(Mathf.Max(280,(position.width-38)*.5f)));EditorGUILayout.LabelField(source?"Source Skeleton":"Target Skeleton",EditorStyles.boldLabel);
            string search=EditorGUILayout.TextField(source?sourceSearch:targetSearch);if(source) sourceSearch=search;else targetSearch=search;
            var pos=EditorGUILayout.BeginScrollView(source?sourceScroll:targetScroll,GUILayout.Height(220));if(source) sourceScroll=pos;else targetScroll=pos;
            foreach(var b in bones)
            {
                if(source && animatedOnly && animated.Count>0 && !animated.Contains(b.Key)) continue;
                if(search.Length>0 && b.Key.IndexOf(search,StringComparison.OrdinalIgnoreCase)<0) continue;
                bool mapped=profile.mappings.Any(m=>source?m.sourcePath==b.Key:m.targetPath==b.Key),chosen=(source?sourceSelection:targetSelection)==b.Key;
                var color=GUI.color;GUI.color=chosen?Color.yellow:mapped?(source?new Color(.5f,1,.6f):new Color(1,.7f,.4f)):Color.white;
                string label=new string(' ',Math.Min(12,b.Key.Count(c=>c=='/'))*2)+(b.Key==""?"<Model Root>":b.Value.name);
                if(GUILayout.Button(new GUIContent(label,b.Key),chosen?EditorStyles.toolbarButton:EditorStyles.label)) {if(source) sourceSelection=b.Key;else targetSelection=b.Key;SceneView.RepaintAll();}
                GUI.color=color;
            }
            EditorGUILayout.EndScrollView();EditorGUILayout.EndVertical();
        }
        void DrawPreview()
        {
            EditorGUILayout.LabelField("Unity 原生动画预览",EditorStyles.boldLabel);
            EditorGUILayout.BeginHorizontal();
            var next=(AnimationClip)EditorGUILayout.ObjectField(previewClip,typeof(AnimationClip),false);
            if(next!=previewClip) {previewClip=next;if(context!=null) EditorApplication.delayCall+=()=>Run(CreatePreview);}
            if(GUILayout.Button(context==null?"Create Preview":"Refresh Preview",GUILayout.Width(120))) Run(CreatePreview);
            if(GUILayout.Button("Clear",GUILayout.Width(55))) ClearPreview();EditorGUILayout.EndHorizontal();
            if(nativePreview==null || !previewClip) return;
            EditorGUILayout.BeginHorizontal(EditorStyles.toolbar);
            int side=GUILayout.Toolbar(previewSide,new[]{"目标重定向动画","源动画对照","双栏同步对照"},EditorStyles.toolbarButton);
            if(side!=previewSide) Run(()=>SetPreviewMode(side));
            GUILayout.FlexibleSpace();EditorGUILayout.EndHorizontal();
            if(previewSide==2) DrawComparisonControls();
            Rect rect=GUILayoutUtility.GetRect(300,Mathf.Max(360,position.height*.58f),GUILayout.ExpandWidth(true));
            if(previewSide==2 && sourcePreview!=null)
            {
                const float gap=6,header=22;
                float width=(rect.width-gap)*.5f;
                var left=new Rect(rect.x,rect.y,width,rect.height);
                var right=new Rect(rect.x+width+gap,rect.y,width,rect.height);
                GUI.Label(new Rect(left.x,left.y,left.width,header),"重定向后 · "+profile.targetModel.name,EditorStyles.toolbar);
                GUI.Label(new Rect(right.x,right.y,right.width,header),"原动画 · "+profile.sourceModel.name,EditorStyles.toolbar);
                left.yMin+=header;right.yMin+=header;
                nativePreview.DrawSynchronized(left,previewTime);
                sourcePreview.DrawSynchronized(right,previewTime);
            }
            else nativePreview.Draw(rect);
            if(previewSide!=2 && Event.current.type==EventType.Repaint)
            {
                float time=nativePreview.Time;
                if(Mathf.Abs(time-previewTime)>.0001f) {previewTime=time;SamplePreview();}
            }
            EditorGUILayout.LabelField("左键/中键拖动平移人物，右键或 Alt+左键旋转，滚轮缩放，F 重新居中；原生时间轴支持播放、拖帧与调速。",EditorStyles.wordWrappedMiniLabel);
        }
        void DrawComparisonControls()
        {
            EditorGUILayout.BeginHorizontal(EditorStyles.toolbar);
            bool nextPlaying=GUILayout.Toggle(comparisonPlaying,comparisonPlaying?"暂停":"播放",EditorStyles.toolbarButton,GUILayout.Width(44));
            if(nextPlaying!=comparisonPlaying) {comparisonPlaying=nextPlaying;lastPreviewTick=EditorApplication.timeSinceStartup;}
            EditorGUI.BeginChangeCheck();
            float next=GUILayout.HorizontalSlider(previewTime,0,previewClip.length,GUILayout.MinWidth(100));
            if(EditorGUI.EndChangeCheck()) {previewTime=next;SamplePreview();Repaint();}
            GUILayout.Label(previewTime.ToString("F2")+" / "+previewClip.length.ToString("F2")+" s",GUILayout.Width(112));
            GUILayout.Label("速度",GUILayout.Width(28));
            comparisonSpeed=EditorGUILayout.Slider(comparisonSpeed,.1f,2,GUILayout.Width(130));
            EditorGUILayout.EndHorizontal();
        }
        void SetPreviewMode(int mode)
        {
            float seconds=previewSide==2?previewTime:nativePreview.Time;
            comparisonPlaying=false;
            nativePreview.Load(mode==1?previewClip:bakedPreviewClip,mode==1?profile.sourceModel:profile.targetModel);
            if(mode==2)
            {
                if(sourcePreview==null) sourcePreview=new NativeAnimationPreview();
                sourcePreview.Load(previewClip,profile.sourceModel);sourcePreview.SetTime(seconds);
            }
            else if(sourcePreview!=null) {sourcePreview.Dispose();sourcePreview=null;}
            previewSide=mode;previewTime=seconds;nativePreview.SetTime(seconds);lastPreviewTick=EditorApplication.timeSinceStartup;
        }
        void CreatePreview()
        {
            ClearPreview();if(!previewClip) previewClip=profile.clips.FirstOrDefault(c=>c);
            if(!previewClip) throw new InvalidOperationException("请选择一个源动画。");
            var errors=RetargetSkeletonUtility.Validate(profile,previewClip);if(errors.Count>0) throw new InvalidOperationException(string.Join("\n",errors));
            try
            {
                bakedPreviewClip=RetargetBaker.Bake(profile,previewClip);
                bakedPreviewClip.hideFlags=HideFlags.HideAndDontSave;
                context=new RetargetContext(profile);nativePreview=new NativeAnimationPreview();
                nativePreview.Load(previewSide==1?previewClip:bakedPreviewClip,previewSide==1?profile.sourceModel:profile.targetModel);
                if(previewSide==2) {sourcePreview=new NativeAnimationPreview();sourcePreview.Load(previewClip,profile.sourceModel);}
                lastPreviewTick=EditorApplication.timeSinceStartup;
                previewTime=0;SamplePreview();
            }
            catch {ClearPreview();throw;}
        }
        void SamplePreview()
        {
            if(context==null || !previewClip || !bakedPreviewClip) return;
            previewClip.SampleAnimation(context.Source,previewTime);
            bakedPreviewClip.SampleAnimation(context.Target,previewTime);
            SceneView.RepaintAll();
        }
        void ClearPreview()
        {
            comparisonPlaying=false;
            if(sourcePreview!=null) {sourcePreview.Dispose();sourcePreview=null;}
            if(nativePreview!=null) {nativePreview.Dispose();nativePreview=null;}
            if(context!=null) {context.Dispose();context=null;}
            if(bakedPreviewClip) {DestroyImmediate(bakedPreviewClip);bakedPreviewClip=null;}
            SceneView.RepaintAll();
        }
        void DrawScene(SceneView view)
        {
            if(context==null) return;
            foreach(var pair in context.SourceBones) {Handles.color=pair.Key==sourceSelection?Color.yellow:Color.cyan;if(pair.Value.parent) Handles.DrawLine(pair.Value.position,pair.Value.parent.position);}
            foreach(var pair in context.TargetBones) {Handles.color=pair.Key==targetSelection?Color.yellow:Color.green;if(pair.Value.parent) Handles.DrawLine(pair.Value.position,pair.Value.parent.position);}
            foreach(var c in profile.ikChains.Where(c=>c.enabled)) {Handles.color=Color.magenta;Handles.DrawAAPolyLine(3,context.TargetBones[c.upper].position,context.TargetBones[c.lower].position,context.TargetBones[c.end].position);}
            if(bodyOpen) foreach(var v in profile.bodyCapsules.Where(v=>v.enabled))
            {
                var a=context.TargetBones[v.startBone].position;var b=context.TargetBones[v.endBone].position;
                float r=v.radius*context.Target.transform.TransformVector(Vector3.right).magnitude;Handles.color=new Color(1,.5f,0,.7f);
                foreach(var axis in new[]{Vector3.up,Vector3.right,Vector3.forward}) {Handles.DrawWireDisc(a,axis,r);Handles.DrawWireDisc(b,axis,r);}Handles.DrawLine(a,b);
            }
            if(attachmentOpen) foreach(var a in profile.attachments.Where(a=>a.enabled))
            {Handles.color=Color.yellow;Handles.DrawDottedLine(context.TargetBones[a.targetPath].position,context.TargetBones[a.anchorPath??""].position,4);Handles.Label(context.TargetBones[a.targetPath].position,a.targetPath.Split('/').Last());}
        }
        void BakeAll()
        {
            serialized.ApplyModifiedProperties();ClearPreview();var paths=new List<string>();
            var clips=profile.clips.Where(c=>c).Distinct().ToArray();if(clips.Length==0) throw new InvalidOperationException("请添加源动画。");
            foreach(var c in clips) {var errors=RetargetSkeletonUtility.Validate(profile,c);if(errors.Count>0) throw new InvalidOperationException(string.Join("\n",errors));}
            if(profile.overwriteExistingClips && clips.GroupBy(c=>RetargetBaker.GetOutputName(profile,c),StringComparer.OrdinalIgnoreCase).Any(g=>g.Count()>1))
                throw new InvalidOperationException("多个源片段使用同一导出名称，请检查逐片段导出设置。");
            try {foreach(var c in clips) {var output=RetargetBaker.Bake(profile,c);try {paths.Add(RetargetBaker.Save(output,profile.outputFolder,profile.overwriteExistingClips));}finally {if(output && !AssetDatabase.Contains(output)) DestroyImmediate(output);}}}
            finally {AssetDatabase.SaveAssets();status="已生成 "+paths.Count+" 个动画。\n"+string.Join("\n",paths.Take(12));}
            if(paths.Count>0) EditorGUIUtility.PingObject(AssetDatabase.LoadAssetAtPath<AnimationClip>(paths.Last()));
        }
    }
}
