Shader "ZZZ/Scene/Lit" {
Properties {
_GroupEditorPrams ("Editor Parameters@编辑器参数", Float) = 0
_MaterialAudioType ("Material Audio Type@材质音效类型#材质音效类型影响角色踩到该材质上时的音效和特效#Concrete:  水泥地#Grass:         草地#Sand:          沙地#Water:         水面#Wood:         木地板#Metal:         钢筋#Carpet:       地毯", Float) = 0
_ForceDoubleSideGI ("Force Bake Double Sided GI@烘焙时开启双面GI#烘焙时因为只烘焙间接光，单面的模型背面不会产生光线反弹效果异常", Float) = 0
_EmissionContributeGI ("Emission Contribute GI@烘焙时自发光对GI有贡献#烘焙LightMap时，增加自发光的贡献", Float) = 0
_ProceduralDrawUsage ("Procedural Draw Usage@程序化绘制用途#Neither：普通Lit；CurvyTween：GPU Curvy或Tween；DrawIndirect：GPU Compute间接实例绘制，兼容CPU实例提交。选择后保存材质并重新收集Shader变体", Float) = 0
_StringMode ("String Mode@绳索模式#该模式下绳索的Y轴(绳索的方向)缩放时会自动调整Y轴方向上的UV,使纹理保持在一个合适的密度", Float) = 0
_GroupSurfaceOption ("Surface Option@表面选项", Float) = 0
_Cull ("Render Face@渲染面选项#Both:  绘制双面#Back: 绘制背面#Front: 绘制正面", Float) = 2
_AlphaClip ("Alpha Clipping@透明度裁剪#常用于树叶、篱笆、铁丝网等材质", Float) = 0
_Cutoff ("Cutoff Threshold@裁剪阈值#如果基础色纹理及基础色A通道相乘结果小于该值将被裁剪", Range(0,1)) = 0.5
_EnableSpecularAA ("Specular AA@高光抗锯齿#是否启用高光抗锯齿功能", Float) = 0
_EnableMountain ("Mountain@Mountain资产标记", Float) = 0
_EnableNormalDouble ("NORMAL_DOUBLE@双面材质法线修复", Float) = 0
_SpecularAAScreenSpaceVariance ("Variance@变化幅度#范围0-1，值越大，高光越平滑", Range(0,1)) = 1
_SpecularAAThreshold ("Threshold@阈值#范围0-1，从原始的Smoothness减去此值获得更低的光泽度以保证锐利边角无高光", Range(0,1)) = 1
_ContactShadowOff ("Contact Shadow Off@关闭接触阴影#是否关闭接触阴影功能", Float) = 0
_IsVegetation ("标记为植物叶片", Float) = 0
_Transmission ("植物透光率", Range(0,1)) = 0.5
_TransmissionColor ("植物透光颜色", Color) = (0.15,0.15,0,0)
_TransmissionMultiGreen ("植物透光率受绿色影响", Float) = 0
_TransmissionMultiGreenPow ("植物透光率受绿色影响系数", Range(0.1,2)) = 0.5
_TransmissionNormalPow ("植物透光率受法线影响系数", Range(0.1,3)) = 1.77
_VegetationParms ("VegetationParms", Vector) = (0,0.5,0,0.5)
_VegetationParms2 ("VegetationParms2", Vector) = (1.77,0,0,0)
_RTXDisableSpecTrace ("Disable RTX Specular Tracee@关闭RTX的间接高光（镜面反射），使用reflection probe", Float) = 0
_RTXMirrorReflection ("RTX纯镜面反射@修复RTX纯镜面中反射瑕疵", Float) = 0
_GroupSurfaceInput ("Surface Input@表面输入", Float) = 0
_RoughnessFromAlbedoAlpha ("Mask Mode@通道贴图模式#Default：使用基础和细节M图。Mountain：D图A存粗糙度，金属度为0，保留原Mountain行为。Roughness From Albedo Alpha：D图A存粗糙度，金属度使用材质常量，自发光遮罩为0。两种打包模式互斥，仅用于无需纹理透明度的材质", Float) = 0
_BaseMap ("Base Map@基础色纹理#纹理与右侧颜色相乘。 默认A通道控制透明度；开启颜色A通道存粗糙度时，A仅存粗糙度", 2D) = "white" {}
_UVAnimSpeed ("UV Anim Speed@UV动画速度(履带效果)", Vector) = (0,0,0,0)
_BaseColor ("Color", Color) = (1,1,1,1)
_MetallicGlossMap ("Mask Map@通道纹理#R: 金属性#G: 粗糙度#B: 自发光", 2D) = "red" {}
_BumpMap ("Normal Map@法线纹理#右侧参数控制法线强度", 2D) = "bump" {}
_BumpScale ("Scale", Float) = 1
_Metallic ("Metallic@金属性缩放", Range(0,1)) = 0
_Smoothness ("Smoothness@光泽度缩放", Range(0,1)) = 0.5
_EmissionColor ("Emission Color@自发光颜色#受Mask图的B通道影响", Color) = (0,0,0,1)
_DisableGlobalEmissionIntensity ("Disable Global Emission Intensity@不受全局自发光强度影响-EnvVolume【环境】--【自发光强度】", Float) = 0
_RTXGIEmissionScale ("RTXGIEmissionScale@RTX自发光强度", Range(0,3)) = 1
_RTXGIStylizedScale ("RTXGIStylizedScale@RTX风格化强度", Range(0,1)) = 1
_AffectByGlobalEmissionColor ("Affected by Global Emission Color@受全局自发光颜色影响#会叠加EnvVolume的【特效】--【场景特效参数】--【场景异化物自发光颜色】", Float) = 0
_ParallaxMap ("Height Map@高度图#水平位置为1，值越小，下凹幅度越大。右侧数值控制视差深度感", 2D) = "black" {}
_Parallax ("Scale", Range(0.005,0.08)) = 0.005
_RainPuddleIntensity ("Rain Puddle Intensity", Range(-1,6)) = 1
_POMRCSMap ("RCSM@灵活锥形步进图#Relaxed Cone Stepping Map 通过预烘焙的信息图实现一种渐进的采样方法来提高效率和渲染质量", 2D) = "white" {}
_CustomLightmap ("Custom Lightmap@自定义光照贴图#使用自定义光照贴图", 2D) = "black" {}
_CustomLyramap ("Custom LyraMap@自定义Lyra贴图#使用自定义Lyra贴图", 2D) = "black" {}
_SurfaceFlow ("Surface Flow@世界空间flow", Float) = 0
_SurfaceFlowTex ("Surface Flow@世界空间Flow效果", 2D) = "black" {}
_SurfaceFlowTexSpeed ("Surface Flow@速度,vertexColor最低强度,mask范围", Vector) = (0.8,0.36,6.69,1)
_SurfaceFlowEmissionColor ("世界空间Flow颜色", Color) = (1,1,1,1)
_SurfaceFlowDetailEmissionColor ("SurfaceFlow@细节纹理自发光#受DetailAlbedo图的R通道影响", Color) = (1,1,1,1)
_SurfaceNoise ("Surface Noise@表面噪声扰动效果", Float) = 0
_SurfaceNoiseTex ("Surface Noise@表面噪声扰动效果", 2D) = "black" {}
_SurfaceNoiseSpeed ("Surface Noise@Noise参数 x: 扰动速度, y:扰动缩放 z: 颗粒速度, w:颗粒缩放", Vector) = (0.02,0.1,2,4)
_SoftEdgeBlendOn ("Dither Soft Edge@启用边缘过渡（仅PC）#单次GBuffer绘制；开启后队列调整至2491，可在2491–2500内排序；关闭后软边队列设为2000；无需OpaqueSoftEdgeRenderer组件", Float) = 0
_SoftEdgeParams ("Soft Edge Params@边缘过渡参数#x：软边距离（世界单位）；y：仅旧软边方案使用", Vector) = (0.25,1,0,0)
_Flake ("Flake@自发光扰动", Float) = 0
_FlakeNoiseLineTex ("Noise Line Map", 2D) = "bump" {}
_FlakeSpeed ("Flake@Flake Speed", Range(0,1)) = 1
_Breathing ("Breathing@自发光呼吸", Float) = 0
_BreathingSpeed ("Breathing@呼吸速度", Range(0,50)) = 1
_BreathingMin ("Breathing@呼吸最低亮度", Range(0,1)) = 0
_MatCap ("MatCap", Float) = 0
_MatCapTex ("MatCap Tex", 2D) = "black" {}
_MatCapColorTint ("Color Tint", Color) = (1,1,1,1)
_MatCapMask ("使用MatCap Mask(A)", Float) = 0
_MatCapUVSpeed ("MatCap UV流速", Vector) = (0,0,0,0)
_MatCapRefract ("MapCap Refract:折射", Float) = 0
_RefractDepth ("Refract Depth: 缩放", Range(0,10)) = 0.5
_RefractParam ("Refract WrapOffset:XY:旋转, zw:偏移值", Vector) = (5,5,0,0)
_MatCapDiffuseIntensity ("MatCap Diffuse Intensity", Range(0,1)) = 0
_StainedGlassMatCap ("Stained Glass MatCap@彩色玻璃 MatCap", Float) = 0
_StainedGlassMatCapTex ("Stained Glass MatCap Tex@彩色玻璃 MatCap 贴图", 2D) = "black" {}
_StainedGlassMaskMap ("Stained Glass Mask Map@彩色玻璃遮罩贴图", 2D) = "black" {}
_StainedGlassColorTint ("Stained Glass Color Tint@彩色玻璃颜色染色", Color) = (1,1,1,1)
_MatCapOffset ("MatCap Offset@MatCap 偏移强度", Range(0,1)) = 0.5
_StainedGlassBlend ("Stained Glass Blend@彩色玻璃混合强度", Range(0,1)) = 0.5
_StainedGlassHighlightRange ("Iris Highlight Range@虹彩高光范围", Range(0,1)) = 0
_StainedGlassHighlightMin ("Stained Glass Highlight Min@高光起始阈值", Range(0,1)) = 0.25
_StainedGlassHighlightMax ("Stained Glass Highlight Max@高光完全阈值", Range(0,1)) = 0.75
_StainedGlassEmissionIntensity ("Stained Glass Emission Intensity@彩色玻璃自发光强度", Range(0,2)) = 0.5
_StainedGlassParam1 ("_StainedGlassParam1", Vector) = (0.5,0.25,0.75,0.5)
_WorldNoise ("世界空间噪声", Float) = 0
_WorldNoiseParam ("Noise Intensity@高度,过度大小,方向(0或1),偏离值", Vector) = (5,1,1,1)
_WorldNoiseParam2 ("Noise Intensity@Noise Intensity,Noise Pow, Tilling, Offset", Vector) = (1,1,1,1)
_WorldNoiseTex ("World Noise Tex", 2D) = "black" {}
_IceSurface ("Ice Surface@冰面效果(通道纹理A通道控制视差强度)", Float) = 0
_IceNoiseTex ("Jitter Noise@冰面扰动噪声", 2D) = "black" {}
_IceBottomColor ("Ice Bottom Color@冰下颜色", Color) = (0.5,0.8,1,1)
_IceParams0 ("Ice Depth Offset@x:冰面深度偏移 y:冰面噪声缩放 z:冰面噪声衰减", Vector) = (0.1,50,1,4)
_GroupDetailInput ("Detail Input@细节输入", Float) = 0
_DetailLayerType ("Layer Type@细节层类型#None：无细节层。#Ether：异化物模式，细节层遮罩信息来自于表面输入通道纹理的A通道，UV与基础色纹理相同#Common：常规模式，细节层遮罩信息来自于表面输入通道纹理的A通道，可以单独指定UV#CoverTop：覆盖顶部模式，细节层遮罩来自于表面输入通道纹理的A通道，细节只覆盖世界坐标下，法线朝上的区域#GlobalCoverTop：按照EnvVolume全局设置覆盖顶部", Float) = 0
_DetailUVType ("UV Type@细节UV类型#使用1U或3U采样通道图的A通道", Float) = 0
_DetailLayerMask ("Layer Mask@细节层蒙版", 2D) = "white" {}
_DetailAlbedoMap ("Base Map@基础色纹理#默认A通道控制细节混合权重；开启颜色A通道存粗糙度时，A仅存粗糙度，原Alpha混合权重为1", 2D) = "black" {}
_DetailIntensity ("Detail Intensity", Range(0,2)) = 1
_DetailMREMap ("Mask Map@通道纹理#异化物模式：仅使用B通道控制自发光#Common或Cover Top模式：RGB通道控制金属度、粗糙度、自发光", 2D) = "black" {}
_DetailNormalMap ("Normal Map@法线纹理", 2D) = "bump" {}
_DetailNormalMapScale ("Detail Normal Map Scale", Range(-1,1)) = 1
_DetailBlendMode ("Blend Mode@混合模式#Overlay：叠加#Blend：混合", Float) = 0
_DetailLerpMask ("Mask for Color Mask Normal Tilling@混合遮罩 Color Mask Normal,蒙版层tilling", Vector) = (1,1,1,1)
_DetailEmissionColor ("Emission Color@细节层自发光", Color) = (0,0,0,1)
_DetailEtherNoiseMap ("Ether Noise Map@异化物噪波纹理", 2D) = "black" {}
_DetailEtherNoiseSize ("Ether Noise Size@异化物噪波尺寸", Range(0.001,2)) = 1
_DetailEtherNoiseSpeed ("Ether Noise Speed@异化物噪波速度", Range(-1,1)) = 0
_DetailEtherNoiseColor ("Ether Noise Color@异化物噪波颜色", Color) = (1,1,1,1)
_DetailGlobalSettingIntensity ("Detail Global Intensity", Range(0,1)) = 0
_DetailNormalClipThreshold ("Detail Coverage", Range(0,1)) = 0.5
_DetailNormalClipFade ("Detail Edge Fade", Range(0,1)) = 0.5
_GroupThinFilm ("ThinFilm Input@薄膜干涉", Float) = 0
_EnableThinFilm ("Enable ThinFilm@启用薄膜干涉", Float) = 0
_ThinFilmRampTexture ("ThinFilmRampTexture@Ramp图", 2D) = "white" {}
_ThinFilmHueScale ("ThinFilm HueOffset@色带缩放", Range(0,10)) = 1
_ThinFilmHueOffset ("ThinFilm HueOffset@色相偏移", Range(-1,1)) = 0
_ThinFilmNormalIntensity ("ThinFilm NormalIntensity@薄膜法线强度", Range(0,1)) = 0.5
_ThinFilmPower ("ThinFilm Range@薄膜干涉范围", Range(0,16)) = 8
_ThinFilmColor ("Thin Film Color@颜色", Color) = (1,1,1,1)
_GroupEnvInput ("Environment Input@环境配置", Float) = 0
_RainTexIgnoreRTS ("Sample Rain Textures with Model Coordinates@使用模型坐标采样雨天纹理", Float) = 0
_WetnessNormalAffection ("Wetness Normal Affection@潮湿环境下法线受影响程度", Range(0,1)) = 1
_OceanWetnessAffection ("Ocean Wetness Affection@海洋潮湿受影响程度", Range(0,1)) = 1
_BaseColorContribution ("Base Color Contribution@基础色在烘焙时的贡献系数", Range(0,1)) = 1
_FlareId ("Flare ID@光晕ID", Range(0,63)) = 0
_LocalGIIntensity ("Local GI Intensity@局部的GI强度#对全局光照信息做亮度上的缩放", Float) = 1
_EnableBuildingBottomLight ("Enable Building Bottom Light@开启建筑底部灯光效果#配合EnvVolume中的建筑底部灯光模块模拟夜晚建筑表面的灯光效果", Float) = 0
_AllowGlare ("Allow Glare@支持炫光#配合Post Process Volume中的MK Glow的Glare模块产生高亮度炫光效果", Float) = 0
_UseWetnessMask ("Use Wetness Mask@启用潮湿Mask", Float) = 0
_Wind ("Enable Wind@开启风场", Float) = 0
_PivotCenter ("Pivot Center@风场中心", Vector) = (0,-1,1.4,1)
_RotateAroundPivot ("Rotate Around Pivot@围绕中心旋转", Float) = 0
_PivotOffsetByVertColor ("Pivot Offset By Vertex Color@顶点颜色锚点偏移", Float) = 1
_Frequency ("Frequency@频率", Range(0,100)) = 4
_WindDir ("Wind Direction@主风风向", Range(0,360)) = 90
_WindIntensity ("Wind Intensity@主风强度", Range(0,5)) = 3
_SwingAngle ("Chaotic Wind Intensity@混乱风强度", Range(0,0.2)) = 0.03
_SecondWaveAxis ("Chaotic Wind Pivot@混乱风旋转轴", Vector) = (1,0,1,1)
_AxisOffsetByVertColor ("Axis Offset By Vertex Color@顶点色旋转轴偏移", Range(0,1)) = 0
_RandomIntensity ("Random Intensity@随机强度", Range(0,1)) = 0
_RandomFrequency ("Random Frequency@随机频率", Range(0,0.5)) = 0
_WindParam1 ("WindParam1", Vector) = (90,0,-1,1.4)
_WindParam2 ("WindParam2", Vector) = (3,1,0,1)
_WindParam3 ("WindParam3", Vector) = (4,0.03,0,0)
_WindParam4 ("WindParam4", Vector) = (0,1,0,0)
_EnableTrackMap ("Enable Track@开启沙地雪地轨迹", Float) = 0
_TrackParams ("Track(Intensity、Range)、Sparkle(Smooth、Intensity)@轨迹(强度、范围)、闪光(光泽度、强度", Vector) = (1,0,1,1)
_SparkleParams ("Sparkle (size、density),noise(amt、dens)@闪光(大小 密度)、闪光噪声 (强度、密度）", Vector) = (1,1,1,1)
_SparkleMaskTex ("SparkleNoise@闪光噪声", 3D) = "" {}
_GroupEffect ("Effect@特效", Float) = 0
_Glitch ("Glitch@电子故障", Float) = 0
_BlockMaskTex ("Color Blocks Mask@色块遮罩", 2D) = "black" {}
_BlockColorA ("Color ABCD@色块ABCD", Color) = (1,0,0,1)
_BlockColorB ("Color B", Color) = (0.5,1,0,1)
_BlockColorC ("Color C", Color) = (0,1,1,1)
_BlockColorD ("Color D", Color) = (0.5,0,1,1)
_ScreenImage ("ScreenImage@屏幕贴图", Float) = 0
_MultiplySrcColor ("MultiplySrcColor@正片叠底", Float) = 0
_ScreenTex ("ScreenTex@屏幕贴图", 2D) = "_ScreenTex" {}
_ScreenColor ("Color", Color) = (1,1,1,1)
_ScreenMask ("ScreenMask@屏幕遮罩", 2D) = "white" {}
_ScreenImageSpeed ("ScreenImageSpeed@屏幕贴图和屏幕遮罩UV速度", Vector) = (0,0,0,0)
_SelectivePlantDither ("Selective Plant Dither", Float) = 0
_SpecialPPSMark ("Mark as Special PPS @标记为特殊后处理物件", Float) = 0
_Transition ("Transition@溶解转场", Float) = 0
_TransitionCompletion ("Transition Completion@转场值", Range(0,1)) = 0
_TransitionTex ("Transition Texture@转场纹理", 2D) = "white" {}
_TransitionUseUV3 ("Transition Use 3U@使用3U", Float) = 0
_TransitionWidth ("Transition Width@溶解宽度", Range(0,1)) = 0
_TransitionColor ("Transition Color", Color) = (1,1,1,1)
_VerticalTransitionParams ("(CG)Vertical Transition Params@(CG)垂直溶解:物件高度/起始高度/最小阈值/最大阈值", Vector) = (1,-9999,0,1)
_VerticalTransitionDitherClip ("Vertical Transition Dither Clip@(CG)垂直溶解Dither柔边", Float) = 0
_SecondaryEmission ("Secondary Emission@次级发光", Float) = 0
_SecondaryEmissionTex ("Secondary Emission Texture@次级发光纹理", 2D) = "white" {}
_SecondaryEmissionUseUV3 ("Secondary Emission Use 3U@次级发光使用3U", Float) = 0
_SecondaryEmissionTexSpeed ("Flow Speed@流动速度", Vector) = (0,0,0,0)
_SecondaryEmissionChannel ("Emission Channel@发光通道", Float) = 0
_MultiplyAlbedo ("Multiply Albedo@叠加基础色纹理", Float) = 1
_SecondaryEmissionMaskTex ("Mask Texture@遮罩贴图", 2D) = "white" {}
_SecondaryEmissionMaskChannel ("Mask Channel@遮罩通道", Float) = 0
_SecondaryEmissionMaskUseUV3 ("Mask Use 3U@Mask图使用3U", Float) = 0
_SecondaryEmissionMaskFlow ("Mask Flow@遮罩流动", Float) = 1
_NoSecondaryEmissionMobile ("No Secondary Emission Mobile@移动端不使用次级发光", Float) = 0
_SecondaryEmissionColor ("Emission Color", Color) = (1,1,1,1)
_RigidAnimation ("Rigid Animation@刚性动画", Float) = 0
_PositionTexture ("Position Texture@位置纹理", 2D) = "linearGray" {}
_RotationTexture ("Rotation Texture@旋转纹理", 2D) = "black" {}
_BoundaryMin ("Boundary Min@边界最小值", Vector) = (-1,-1,-1,1)
_BoundaryMax ("Boundary Max@边界最大值", Vector) = (1,1,1,1)
_Frame ("Frame@当前帧", Range(0,256)) = 0
_LastFrame ("Last Frame@前一帧", Range(0,256)) = 0
_WrapMode ("Wrap Mode@循环模式", Float) = 0
_MirrorPos ("镜像", Float) = 0
_IsMirrorUp ("镜像裁剪类型", Float) = 1
_VertexAnimation ("Vertex Animation@顶点动画", Float) = 0
_VertexPositionTex ("Vertex Position@顶点位置纹理", 2D) = "black" {}
_VertexNormalTex ("Vertex Normal@顶点法线纹理", 2D) = "bump" {}
_CurrentFrame ("Current Frame@当前帧", Range(0,255)) = 0
_VAT_LastFrame ("Last Frame@前一帧", Range(0,255)) = 0
_Frames ("Frames@帧数", Range(1,256)) = 24
_HeartBeatAnim ("HeartBeat@心跳顶点动画", Float) = 0
_HeartVertAnimCurveLut ("HeartVertAnimCurveLut@动画曲线Lut", 2D) = "black" {}
_HeartVertAnimSpeed ("HeartVertSpeed@心跳速度", Float) = 1
_HeartVertAnimHeightDelay ("HeartVertSpeed@心跳高度速度延迟", Float) = 0.1
_HeartVertAnimCenter ("HeartVertAnim Center@偏移中心", Vector) = (0,0,0,0)
_HeartVertAnimScale ("HeartVertAnim Intensity@强度(xyz-中心偏移强度；w-法线偏移强度)", Vector) = (0,0,0,0)
_TentacleVertexAnim ("Tentacle Vertex Animation@触手类型顶点动画", Float) = 0
_TentacleAnimNoiseTex ("Tentacle Noise Texture@触手噪声纹理", 2D) = "black" {}
_TentacleNoiseTiling ("Noise Tiling@噪声平铺", Vector) = (1,1,0,0)
_TentacleNoiseSpeed ("Noise Speed@噪声速度", Vector) = (0.1,0.1,0,0)
_TentacleAnimVerticalStrength ("Noise Vertical Strength@噪声垂直强度", Range(0,200)) = 5
_TentacleAnimHorizontalStrength ("Noise Horizontal Strength@噪声水平强度", Range(0,200)) = 2
_EnableNoise ("EnableNoise@启用噪声", Float) = 0
_NoiseMap ("NoiseMap@噪声图(offset为Speed)", 2D) = "white" {}
_NoiseEmissionIntensity ("NoiseEmission Intensity@自发光强度", Range(0,1)) = 0
_NoiseDistortIntensity ("NoiseDistort Intensity@扭曲强度", Range(0,1)) = 0
_DissolveMap ("NoiseMap@溶解噪声图(offset为Speed)", 2D) = "white" {}
_DissolveIntensity ("NoiseDissolve Intensity@溶解强度", Range(0,2)) = 0
_DissolveEdge ("NoiseDissolve Intensity@溶解边缘", Range(0,1)) = 0
_EnableDither ("Enable Dither@启用Dither半透", Float) = 0
_DitherAlpha ("DitherAlpha", Range(0,1)) = 1
_DitherAlpha2 ("DitherAlpha2", Range(0,1)) = 1
_SceneStencil ("Stencil", Float) = 32
_GroupScreenEffect ("Screen Effect@屏幕效果", Float) = 0
_ScreenMap ("Screen Base Map@屏幕颜色纹理", 2D) = "black" {}
_ScreenMaskTex ("Screen Mask Map@屏幕遮罩纹理", 2D) = "white" {}
_ScreenBumpMap ("Screen Bump Map@屏幕法线纹理", 2D) = "bump" {}
_KeepResourceColor ("Keep Resource Color@保持资源颜色", Float) = 0
_KeepIBLSpecular ("Keep IBL Specular @保留屏幕区域高光", Float) = 0
_ScreenBaseColor ("ScreenBaseColor", Color) = (1,1,1,1)
_GroupStencilMask ("StencilMask@遮罩效果", Float) = 0
_StencilWriteMask ("Stencil WriteMask", Range(0,255)) = 255
_StencilReadMask ("Stencil Read Mask", Range(0,255)) = 255
_StencilCompFunc ("Stencil Compare Func", Float) = 8
_StencilPassAction ("Stencil Pass Action", Float) = 2
_StencilPassBackAction ("Stencil Pass Back Action", Float) = 2
_Surface ("__surface", Float) = 0
_Blend ("__blend", Float) = 0
_SrcBlend ("__src", Float) = 1
_DstBlend ("__dst", Float) = 0
_ZWrite ("__zw", Float) = 1
_Stencil ("__Stencil", Float) = 8
_QueueOffset ("Queue offset", Float) = 0
_OcclusionStrength ("Strength", Range(0,1)) = 1
_OcclusionMap ("Occlusion", 2D) = "white" {}
_EmissionMap ("Emission", 2D) = "white" {}
_SpecGlossMap ("Specular", 2D) = "white" {}
_SpecularHighlights ("Specular Highlights", Float) = 1
_EnvironmentReflections ("Environment Reflections", Float) = 1
_SpecColor ("Specular", Color) = (0.2,0.2,0.2,1)
_WorkflowMode ("WorkflowMode", Float) = 1
_BaseColorArr ("BaseColorTexArr", 2DArray) = "" {}
_MRCArr ("MRCTexArr", 2DArray) = "" {}
_NormalArr ("NormalTexArr", 2DArray) = "" {}
_UseUV3ForEmission ("使用第三套UV采样Mask图的自发光通道", Float) = 0
_UseUV3ForDetail ("使用第三套UV", Float) = 0
_DiffuseTwo ("DetailAlbedo", 2D) = "black" {}
_LayerMask ("DetailMask", 2D) = "black" {}
_LayerNormalClipThreshold ("Detail Coverage", Range(0,1)) = 0.5
_LayerNormalClipFade ("Detail Edge Fade", Range(0,1)) = 0.5
_SmoothnessTextureChannel ("Smoothness texture channel", Float) = 0
_MainTex ("BaseMap", 2D) = "white" {}
_Color ("Base Color", Color) = (1,1,1,1)
_GlossMapScale ("Smoothness", Float) = 0
_Glossiness ("Smoothness", Float) = 0
_GlossyReflections ("EnvironmentReflections", Float) = 0
_BottomLightPosition ("_BottomLightPosition", Vector) = (0,0,0,1)
_BuildingBotLightSpecificParams1 ("_BuildingBotLightSpecificParams1", Vector) = (0,0,0,0)
_BuildingBotLightSpecificParams2 ("_BuildingBotLightSpecificParams2", Vector) = (0,0,0,0)
_BuildingBotLightSpecificParams3 ("_BuildingBotLightSpecificParams3", Vector) = (0,0,0,0)
_BuildingBotLightSpecificParams4 ("_BuildingBotLightSpecificParams4", Vector) = (0,0,0,0)
_WorldTwistSpecificIntensity ("WorldTwistSpecificIntensity", Range(0,1)) = 1
_WorldTwistNoiseWeight ("WorldTwistNoiseWeight", Range(0,1)) = 0
_LayerIDColor ("LayerIDColor", Color) = (0,0,0,1)
_TurnOffScreen ("息屏", Float) = 0
_DiffuseTwoScale ("DetailAlbedo Scale", Range(0,2)) = 1
_NormalMapTwo ("Detail Normal Map", 2D) = "bump" {}
_NormalMapTwoScale ("Detail Normal Map Scale", Range(0,2)) = 1
_LodLevel ("Lod level", Float) = 0
}
SubShader {
Tags { "IGNOREPROJECTOR"="true" "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" }
LOD 300
Pass {
Name "RecoveredForward"
Tags { "LightMode"="UniversalForward" }
Cull [_Cull]
ZTest LEqual
ZWrite On
ZClip On
Blend One Zero
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset 0, 0
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredMain
#pragma fragment ForwardFragment
#pragma multi_compile_fog
#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
#pragma multi_compile_fragment _ _SHADOWS_SOFT
#pragma shader_feature_local _ _ALPHATEST_ON
#pragma shader_feature_local _ _BUILDING_BOTTOM_LIGHT
#pragma shader_feature_local _ _PARALLAXMAP
#pragma shader_feature_local _ _SCREEN_MAP
#pragma shader_feature_local _ _WIND
#if !defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && !defined(_WIND)

#if defined(SHADER_STAGE_VERTEX)
float4x4 unity_MatrixVP;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _StringMode;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o4.xyz = r0.xyz;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r0.y = sqrt(r0.x);
  r0.x = 1;
  r0.zw = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r0.xy = r0.zw * r0.xy;
  r1.x = cmp(0.5 < (_StringMode));
  o1.xy = r1.xx ? r0.xy : r0.zw;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o3.xyz = r0.xyz * r0.www;
  o3.w = (unity_WorldTransformParams.w) * v2.w;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"


float4 _AvatarPosition0;
float4 _SceneSampleTextureBias;
float4x4 _GlobalTimeParamsB;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;







float _SelectivePlantDither;
float2 _UVAnimSpeed;
float4 _BaseColor;
float4 _EmissionColor;
float _ContactShadowOff;
float4 _VegetationParms;
float3 _TransmissionColor;
float4 _VegetationParms2;
float _Metallic;
float _Smoothness;
float _BumpScale;
float _SpecialPPSMark;
float _DisableGlobalEmissionIntensity;
float _LocalGIIntensity;
float _RTXDisableSpecTrace;
float _RTXMirrorReflection;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((_SelectivePlantDither) < 0.5);
  r0.y = cmp((_AvatarPosition0.w) < 0.5);
  r0.x = (int)r0.y | (int)r0.x;
  r0.y = ~(int)r0.x;
  r0.zw = -(float2(_AvatarPosition0.x,_AvatarPosition0.z)) + v4.xz;
  r0.z = dot(r0.zw, r0.zw);
  r0.z = sqrt(r0.z);
  r0.z = 0.5 * r0.z;
  r0.z = min(1, r0.z);
  r0.w = r0.z * -2 + 3;
  r0.z = r0.z * r0.z;
  r1.x = r0.w * r0.z;
  r1.x = cmp(r1.x < 0.999989986);
  r0.y = r0.y ? r1.x : 0;
  r1.yz = floor(v0.xy);
  r1.y = dot(r1.yz, float2(0.0671105608,0.00583714992));
  r1.y = frac(r1.y);
  r1.y = 52.9829178 * r1.y;
  r1.y = frac(r1.y);
  r1.y = max(9.99999975e-06, r1.y);
  r0.z = r0.w * r0.z + -r1.y;
  r0.z = cmp(r0.z < 0);
  r0.y = r0.y ? r0.z : 0;
  if (r0.y != 0) discard;
  r0.yz = (float2(_UVAnimSpeed.x,_UVAnimSpeed.y)) * (float2(_GlobalTimeParamsB[1][0],_GlobalTimeParamsB[1][0])) + v1.xy;
  r1.yzw = _BumpMap.SampleBias(sampler_BumpMap, r0.yz, (_SceneSampleTextureBias.z)).xyw;
  r1.y = r1.w * r1.y;
  r1.yz = r1.yz * float2(2,2) + float2(-1,-1);
  r1.yz = (float2(_BumpScale,_BumpScale)) * r1.yz;
  r0.w = dot(r1.yz, r1.yz);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r2.xyz = _BaseMap.SampleBias(sampler_BaseMap, r0.yz, (_SceneSampleTextureBias.y)).xyz;
  r3.xyz = _MetallicGlossMap.SampleBias(sampler_MetallicGlossMap, r0.yz, (_SceneSampleTextureBias.w)).xyz;
  r4.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r2.xyz;
  r0.y = (_Metallic) * r3.x;
  r0.z = saturate(1 + -r3.y);
  r0.z = min(0.99000001, r0.z);
  o2.y = (_Smoothness) * r0.z;
  r3.xyw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r4.xyz;
  r5.xyz = v3.yzx * v2.zxy;
  r5.xyz = v2.yzx * v3.zxy + -r5.xyz;
  r5.xyz = v3.www * r5.xyz;
  r5.xyz = r5.xyz * r1.zzz;
  r1.yzw = r1.yyy * v3.xyz + r5.xyz;
  r1.yzw = r0.www * v2.xyz + r1.yzw;
  r0.z = dot(r1.yzw, r1.yzw);
  r0.z = rsqrt(r0.z);
  r5.xyz = r1.yzw * r0.zzz;
  r0.z = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.z != 0) {
    r6.xy = float2(0,1000);
    r6.z = (_LocalGIIntensity);
  } else {
    r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r0.w != 0) {
      r7.xyz = v2.xyz;
      r7.w = 1;
      r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r7.xyzw);
      r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r7.xyzw);
      r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r7.xyzw);
      r7.xyzw = v2.xyzz * v2.yzzx;
      r9.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
      r9.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
      r9.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
      r0.w = v2.y * v2.y;
      r0.w = v2.x * v2.x + -r0.w;
      r1.yzw = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r9.xyz;
      r1.yzw = r8.xyz + r1.yzw;
      r1.yzw = max(float3(0,0,0), r1.yzw);
      r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r1.yzw;
    } else {
      r6.xyz = float3(0,0,0);
    }
  }
  r0.w = max(r3.x, r3.y);
  r0.w = max(r0.w, r3.w);
  r1.y = r3.z * r0.w;
  r1.z = cmp(0 < r0.w);
  r0.w = max(9.99999975e-05, r0.w);
  r3.xyz = r3.xyw / r0.www;
  r3.xyz = r1.zzz ? r3.xyz : 0;
  r0.w = cmp(0.5 >= (_DisableGlobalEmissionIntensity));
  r1.z = (_SceneWeatherParamsPart3[2][2]) * r1.y;
  r0.w = r0.w ? r1.z : r1.y;
  r1.y = saturate(r0.w);
  r2.xyz = -r2.xyz * (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) + r3.xyz;
  r1.yzw = r1.yyy * r2.xyz + r4.xyz;
  r2.x = cmp(0.5 < (_ContactShadowOff));
  r2.yz = cmp(float2(0.5,0.5) < (float2(_RTXMirrorReflection,_RTXDisableSpecTrace)));
  r2.w = cmp(0.5 < (_SpecialPPSMark));
  r3.xy = cmp(float2(0.5,0.5) < (float2(_VegetationParms.x,_VegetationParms.z)));
  r3.z = log2(r1.z);
  r3.z = (_VegetationParms.w) * r3.z;
  r3.z = exp2(r3.z);
  r3.z = (_VegetationParms.y) * r3.z;
  r3.y = r3.y ? r3.z : (_VegetationParms.y);
  r3.z = dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.z = log2(abs(r3.z));
  r3.z = (_VegetationParms2.x) * r3.z;
  r3.z = exp2(r3.z);
  r3.y = r3.y * r3.z;
  if (r3.x != 0) {
    if (r0.z != 0) {
      r6.xy = float2(0,1000);
      r6.z = (_LocalGIIntensity);
    } else {
      r0.z = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
      if (r0.z != 0) {
        r5.w = 1;
        r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
        r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
        r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
        r7.xyzw = r5.xyzz * r5.yzzx;
        r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
        r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
        r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
        r0.z = r5.y * r5.y;
        r0.z = r5.x * r5.x + -r0.z;
        r7.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.zzz + r8.xyz;
        r4.xyz = r7.xyz + r4.xyz;
        r4.xyz = max(float3(0,0,0), r4.xyz);
        r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r4.xyz;
      }
    }
  }
  r0.z = (int)r2.z | (int)r3.x;
  o0.w = r3.x ? 3 : 1;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r2.y = (((uint)r2.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  r0.z = (int)r2.y + (int)r0.z;
  bitmask.z = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.z = (((uint)r2.x << 0) & bitmask.z) | ((uint)r0.z & ~bitmask.z);
  r0.z = (uint)r0.z;
  o1.w = 0.00392156886 * r0.z;
  r0.z = sqrt(r0.w);
  r0.z = 0.0500000007 * r0.z;
  o2.x = min(1, r0.z);
  o2.w = r2.w ? 1.00999999 : 0.670000017;
  o0.xyz = r3.xxx ? (float3(_TransmissionColor.x,_TransmissionColor.y,_TransmissionColor.z)) : r6.xyz;
  o2.z = r3.x ? r3.y : r0.y;
  r0.y = r1.x ? 0.670000 : 0;
  o3.w = r0.x ? 0 : r0.y;
  o3.xyz = r5.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o1.xyz = r1.yzw;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float3 v4 : TEXCOORD4) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,g0,g1,g2,g3);

    InputData lighting=(InputData)0;
    lighting.positionWS=v4.xyz;
    lighting.normalWS=SafeNormalize(g3.xyz*2.0-1.0);
    lighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-lighting.positionWS);
    lighting.shadowCoord=TransformWorldToShadowCoord(lighting.positionWS);
    lighting.fogCoord=ComputeFogFactor(TransformWorldToHClip(lighting.positionWS).z);
    lighting.vertexLighting=VertexLighting(lighting.positionWS,lighting.normalWS);
    lighting.bakedGI=SampleSH(lighting.normalWS);
    lighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v0.xy);
    lighting.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;
    surface.albedo=max(g1.xyz,0);
    surface.metallic=saturate(g2.z);
    surface.smoothness=saturate(g2.y);
    surface.normalTS=half3(0,0,1);
    surface.emission=g1.xyz*(20.0*g2.x)*(20.0*g2.x);
    surface.occlusion=1;
    surface.alpha=1;
    half4 color=UniversalFragmentPBR(lighting,surface);
    color.rgb=MixFog(color.rgb,lighting.fogCoord);
    return color;

}
#endif

#elif defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && !defined(_WIND)

#if defined(SHADER_STAGE_VERTEX)
float4x4 unity_MatrixVP;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _StringMode;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o4.xyz = r0.xyz;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r0.y = sqrt(r0.x);
  r0.x = 1;
  r0.zw = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r0.xy = r0.zw * r0.xy;
  r1.x = cmp(0.5 < (_StringMode));
  o1.xy = r1.xx ? r0.xy : r0.zw;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o3.xyz = r0.xyz * r0.www;
  o3.w = (unity_WorldTransformParams.w) * v2.w;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"


float4 _AvatarPosition0;
float4 _SceneSampleTextureBias;
float4x4 _GlobalTimeParamsB;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;







float _SelectivePlantDither;
float2 _UVAnimSpeed;
float4 _BaseColor;
float4 _EmissionColor;
float _ContactShadowOff;
float4 _VegetationParms;
float3 _TransmissionColor;
float4 _VegetationParms2;
float _Metallic;
float _Smoothness;
float _BumpScale;
float _SpecialPPSMark;
float _DisableGlobalEmissionIntensity;
float _Cutoff;
float _LocalGIIntensity;
float _RTXDisableSpecTrace;
float _RTXMirrorReflection;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((_SelectivePlantDither) < 0.5);
  r0.y = cmp((_AvatarPosition0.w) < 0.5);
  r0.x = (int)r0.y | (int)r0.x;
  r0.y = ~(int)r0.x;
  r0.zw = -(float2(_AvatarPosition0.x,_AvatarPosition0.z)) + v4.xz;
  r0.z = dot(r0.zw, r0.zw);
  r0.z = sqrt(r0.z);
  r0.z = 0.5 * r0.z;
  r0.z = min(1, r0.z);
  r0.w = r0.z * -2 + 3;
  r0.z = r0.z * r0.z;
  r1.x = r0.w * r0.z;
  r1.x = cmp(r1.x < 0.999989986);
  r0.y = r0.y ? r1.x : 0;
  r1.yz = floor(v0.xy);
  r1.y = dot(r1.yz, float2(0.0671105608,0.00583714992));
  r1.y = frac(r1.y);
  r1.y = 52.9829178 * r1.y;
  r1.y = frac(r1.y);
  r1.y = max(9.99999975e-06, r1.y);
  r0.z = r0.w * r0.z + -r1.y;
  r0.z = cmp(r0.z < 0);
  r0.y = r0.y ? r0.z : 0;
  if (r0.y != 0) discard;
  r0.yz = (float2(_UVAnimSpeed.x,_UVAnimSpeed.y)) * (float2(_GlobalTimeParamsB[1][0],_GlobalTimeParamsB[1][0])) + v1.xy;
  r1.yzw = _BumpMap.SampleBias(sampler_BumpMap, r0.yz, (_SceneSampleTextureBias.z)).xyw;
  r1.y = r1.w * r1.y;
  r1.yz = r1.yz * float2(2,2) + float2(-1,-1);
  r1.yz = (float2(_BumpScale,_BumpScale)) * r1.yz;
  r0.w = dot(r1.yz, r1.yz);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r2.xyzw = _BaseMap.SampleBias(sampler_BaseMap, r0.yz, (_SceneSampleTextureBias.y)).xyzw;
  r3.xyz = _MetallicGlossMap.SampleBias(sampler_MetallicGlossMap, r0.yz, (_SceneSampleTextureBias.w)).xyz;
  r4.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r2.xyz;
  r0.y = r2.w * (_BaseColor.w) + -(_Cutoff);
  r0.y = cmp(r0.y < 0);
  if (r0.y != 0) discard;
  r0.y = (_Metallic) * r3.x;
  r0.z = saturate(1 + -r3.y);
  r0.z = min(0.99000001, r0.z);
  o2.y = (_Smoothness) * r0.z;
  r3.xyw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r4.xyz;
  r5.xyz = v3.yzx * v2.zxy;
  r5.xyz = v2.yzx * v3.zxy + -r5.xyz;
  r5.xyz = v3.www * r5.xyz;
  r5.xyz = r5.xyz * r1.zzz;
  r1.yzw = r1.yyy * v3.xyz + r5.xyz;
  r1.yzw = r0.www * v2.xyz + r1.yzw;
  r0.z = dot(r1.yzw, r1.yzw);
  r0.z = rsqrt(r0.z);
  r5.xyz = r1.yzw * r0.zzz;
  r0.z = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.z != 0) {
    r6.xy = float2(0,1000);
    r6.z = (_LocalGIIntensity);
  } else {
    r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r0.w != 0) {
      r7.xyz = v2.xyz;
      r7.w = 1;
      r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r7.xyzw);
      r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r7.xyzw);
      r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r7.xyzw);
      r7.xyzw = v2.xyzz * v2.yzzx;
      r9.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
      r9.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
      r9.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
      r0.w = v2.y * v2.y;
      r0.w = v2.x * v2.x + -r0.w;
      r1.yzw = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r9.xyz;
      r1.yzw = r8.xyz + r1.yzw;
      r1.yzw = max(float3(0,0,0), r1.yzw);
      r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r1.yzw;
    } else {
      r6.xyz = float3(0,0,0);
    }
  }
  r0.w = max(r3.x, r3.y);
  r0.w = max(r0.w, r3.w);
  r1.y = r3.z * r0.w;
  r1.z = cmp(0 < r0.w);
  r0.w = max(9.99999975e-05, r0.w);
  r3.xyz = r3.xyw / r0.www;
  r3.xyz = r1.zzz ? r3.xyz : 0;
  r0.w = cmp(0.5 >= (_DisableGlobalEmissionIntensity));
  r1.z = (_SceneWeatherParamsPart3[2][2]) * r1.y;
  r0.w = r0.w ? r1.z : r1.y;
  r1.y = saturate(r0.w);
  r2.xyz = -r2.xyz * (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) + r3.xyz;
  r1.yzw = r1.yyy * r2.xyz + r4.xyz;
  r2.x = cmp(0.5 < (_ContactShadowOff));
  r2.yz = cmp(float2(0.5,0.5) < (float2(_RTXMirrorReflection,_RTXDisableSpecTrace)));
  r2.w = cmp(0.5 < (_SpecialPPSMark));
  r3.xy = cmp(float2(0.5,0.5) < (float2(_VegetationParms.x,_VegetationParms.z)));
  r3.z = log2(r1.z);
  r3.z = (_VegetationParms.w) * r3.z;
  r3.z = exp2(r3.z);
  r3.z = (_VegetationParms.y) * r3.z;
  r3.y = r3.y ? r3.z : (_VegetationParms.y);
  r3.z = dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.z = log2(abs(r3.z));
  r3.z = (_VegetationParms2.x) * r3.z;
  r3.z = exp2(r3.z);
  r3.y = r3.y * r3.z;
  if (r3.x != 0) {
    if (r0.z != 0) {
      r6.xy = float2(0,1000);
      r6.z = (_LocalGIIntensity);
    } else {
      r0.z = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
      if (r0.z != 0) {
        r5.w = 1;
        r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
        r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
        r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
        r7.xyzw = r5.xyzz * r5.yzzx;
        r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
        r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
        r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
        r0.z = r5.y * r5.y;
        r0.z = r5.x * r5.x + -r0.z;
        r7.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.zzz + r8.xyz;
        r4.xyz = r7.xyz + r4.xyz;
        r4.xyz = max(float3(0,0,0), r4.xyz);
        r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r4.xyz;
      }
    }
  }
  r0.z = (int)r2.z | (int)r3.x;
  o0.w = r3.x ? 3 : 1;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r2.y = (((uint)r2.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  r0.z = (int)r2.y + (int)r0.z;
  bitmask.z = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.z = (((uint)r2.x << 0) & bitmask.z) | ((uint)r0.z & ~bitmask.z);
  r0.z = (uint)r0.z;
  o1.w = 0.00392156886 * r0.z;
  r0.z = sqrt(r0.w);
  r0.z = 0.0500000007 * r0.z;
  o2.x = min(1, r0.z);
  o2.w = r2.w ? 1.00999999 : 0.670000017;
  o0.xyz = r3.xxx ? (float3(_TransmissionColor.x,_TransmissionColor.y,_TransmissionColor.z)) : r6.xyz;
  o2.z = r3.x ? r3.y : r0.y;
  r0.y = r1.x ? 0.670000 : 0;
  o3.w = r0.x ? 0 : r0.y;
  o3.xyz = r5.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o1.xyz = r1.yzw;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float3 v4 : TEXCOORD4) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,g0,g1,g2,g3);

    InputData lighting=(InputData)0;
    lighting.positionWS=v4.xyz;
    lighting.normalWS=SafeNormalize(g3.xyz*2.0-1.0);
    lighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-lighting.positionWS);
    lighting.shadowCoord=TransformWorldToShadowCoord(lighting.positionWS);
    lighting.fogCoord=ComputeFogFactor(TransformWorldToHClip(lighting.positionWS).z);
    lighting.vertexLighting=VertexLighting(lighting.positionWS,lighting.normalWS);
    lighting.bakedGI=SampleSH(lighting.normalWS);
    lighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v0.xy);
    lighting.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;
    surface.albedo=max(g1.xyz,0);
    surface.metallic=saturate(g2.z);
    surface.smoothness=saturate(g2.y);
    surface.normalTS=half3(0,0,1);
    surface.emission=g1.xyz*(20.0*g2.x)*(20.0*g2.x);
    surface.occlusion=1;
    surface.alpha=1;
    half4 color=UniversalFragmentPBR(lighting,surface);
    color.rgb=MixFog(color.rgb,lighting.fogCoord);
    return color;

}
#endif

#elif !defined(_ALPHATEST_ON) && defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && !defined(_WIND)

#if defined(SHADER_STAGE_VERTEX)
float4x4 unity_MatrixVP;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _StringMode;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o4.xyz = r0.xyz;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r0.y = sqrt(r0.x);
  r0.x = 1;
  r0.zw = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r0.xy = r0.zw * r0.xy;
  r1.x = cmp(0.5 < (_StringMode));
  o1.xy = r1.xx ? r0.xy : r0.zw;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o3.xyz = r0.xyz * r0.www;
  o3.w = (unity_WorldTransformParams.w) * v2.w;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"


float4 _AvatarPosition0;
float4 _SceneSampleTextureBias;
float4 _BuildingBotLightParams1;
float4 _BuildingBotLightParams2;
float4x4 _GlobalTimeParamsB;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;








float _SelectivePlantDither;
float2 _UVAnimSpeed;
float4 _BaseColor;
float4 _EmissionColor;
float _ContactShadowOff;
float4 _VegetationParms;
float3 _TransmissionColor;
float4 _VegetationParms2;
float _Metallic;
float _Smoothness;
float _BumpScale;
float _SpecialPPSMark;
float _DisableGlobalEmissionIntensity;
float _LocalGIIntensity;
float3 _BottomLightPosition;
float4 _BuildingBotLightSpecificParams1;
float4 _BuildingBotLightSpecificParams2;
float4 _BuildingBotLightSpecificParams3;
float4 _BuildingBotLightSpecificParams4;
float _RTXDisableSpecTrace;
float _RTXMirrorReflection;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _BuildingBotLightNoise;

Texture2D<float4> _BuildingBotLightRamp;

Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_BuildingBotLightNoise;

SamplerState sampler_BuildingBotLightRamp;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((_SelectivePlantDither) < 0.5);
  r0.y = cmp((_AvatarPosition0.w) < 0.5);
  r0.x = (int)r0.y | (int)r0.x;
  r0.y = ~(int)r0.x;
  r0.zw = -(float2(_AvatarPosition0.x,_AvatarPosition0.z)) + v4.xz;
  r0.z = dot(r0.zw, r0.zw);
  r0.z = sqrt(r0.z);
  r0.z = 0.5 * r0.z;
  r0.z = min(1, r0.z);
  r0.w = r0.z * -2 + 3;
  r0.z = r0.z * r0.z;
  r1.x = r0.w * r0.z;
  r1.x = cmp(r1.x < 0.999989986);
  r0.y = r0.y ? r1.x : 0;
  r1.yz = floor(v0.xy);
  r1.y = dot(r1.yz, float2(0.0671105608,0.00583714992));
  r1.y = frac(r1.y);
  r1.y = 52.9829178 * r1.y;
  r1.y = frac(r1.y);
  r1.y = max(9.99999975e-06, r1.y);
  r0.z = r0.w * r0.z + -r1.y;
  r0.z = cmp(r0.z < 0);
  r0.y = r0.y ? r0.z : 0;
  if (r0.y != 0) discard;
  r0.yz = (float2(_UVAnimSpeed.x,_UVAnimSpeed.y)) * (float2(_GlobalTimeParamsB[1][0],_GlobalTimeParamsB[1][0])) + v1.xy;
  r1.yzw = _BumpMap.SampleBias(sampler_BumpMap, r0.yz, (_SceneSampleTextureBias.z)).xyw;
  r1.y = r1.w * r1.y;
  r1.yz = r1.yz * float2(2,2) + float2(-1,-1);
  r1.yz = (float2(_BumpScale,_BumpScale)) * r1.yz;
  r0.w = dot(r1.yz, r1.yz);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r2.xyz = _BaseMap.SampleBias(sampler_BaseMap, r0.yz, (_SceneSampleTextureBias.y)).xyz;
  r3.xyz = _MetallicGlossMap.SampleBias(sampler_MetallicGlossMap, r0.yz, (_SceneSampleTextureBias.w)).zxy;
  r4.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r2.xyz;
  r0.y = (_Metallic) * r3.y;
  r0.z = saturate(1 + -r3.z);
  r0.z = min(0.99000001, r0.z);
  o2.y = (_Smoothness) * r0.z;
  r3.yzw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r4.xyz;
  r5.xyz = v3.yzx * v2.zxy;
  r5.xyz = v2.yzx * v3.zxy + -r5.xyz;
  r5.xyz = v3.www * r5.xyz;
  r5.xyz = r5.xyz * r1.zzz;
  r1.yzw = r1.yyy * v3.xyz + r5.xyz;
  r1.yzw = r0.www * v2.xyz + r1.yzw;
  r0.z = dot(r1.yzw, r1.yzw);
  r0.z = rsqrt(r0.z);
  r5.xyz = r1.yzw * r0.zzz;
  r0.z = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.z != 0) {
    r6.xy = float2(0,1000);
    r6.z = (_LocalGIIntensity);
  } else {
    r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r0.w != 0) {
      r7.xyz = v2.xyz;
      r7.w = 1;
      r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r7.xyzw);
      r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r7.xyzw);
      r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r7.xyzw);
      r7.xyzw = v2.xyzz * v2.yzzx;
      r9.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
      r9.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
      r9.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
      r0.w = v2.y * v2.y;
      r0.w = v2.x * v2.x + -r0.w;
      r1.yzw = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r9.xyz;
      r1.yzw = r8.xyz + r1.yzw;
      r1.yzw = max(float3(0,0,0), r1.yzw);
      r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r1.yzw;
    } else {
      r6.xyz = float3(0,0,0);
    }
  }
  r0.w = max((_BuildingBotLightSpecificParams2.z), (_BuildingBotLightParams2.w));
  r0.w = cmp(0.00100000005 < r0.w);
  if (r0.w != 0) {
    r0.w = dot(v4.xz, v4.xz);
    r0.w = rsqrt(r0.w);
    r0.w = v4.x * r0.w;
    r1.y = 1 + -abs(r0.w);
    r1.y = sqrt(r1.y);
    r1.z = abs(r0.w) * -0.0187292993 + 0.0742610022;
    r1.z = r1.z * abs(r0.w) + -0.212114394;
    r1.z = r1.z * abs(r0.w) + 1.57072878;
    r1.w = r1.z * r1.y;
    r1.w = r1.w * -2 + 3.14159274;
    r0.w = cmp(r0.w < -r0.w);
    r0.w = r0.w ? r1.w : 0;
    r0.w = r1.z * r1.y + r0.w;
    r0.w = 0.159154937 * r0.w;
    r1.y = (_BuildingBotLightParams2.x) * r0.w;
    r1.y = frac(r1.y);
    r1.z = r1.y * (_BuildingBotLightSpecificParams1.z) + (_BuildingBotLightSpecificParams1.w);
    r1.z = r1.z + -r1.y;
    r7.x = (_BuildingBotLightSpecificParams2.w) * r1.z + r1.y;
    r7.yw = float2(0,0);
    r1.y = _BuildingBotLightNoise.Sample(sampler_BuildingBotLightNoise, r7.xy).x;
    r1.z = (_BuildingBotLightParams1.w) * r0.w;
    r1.z = frac(r1.z);
    r1.w = r1.z * (_BuildingBotLightSpecificParams2.x) + (_BuildingBotLightSpecificParams2.y);
    r1.w = r1.w + -r1.z;
    r7.z = (_BuildingBotLightSpecificParams2.w) * r1.w + r1.z;
    r7.xyz = _BuildingBotLightRamp.Sample(sampler_BuildingBotLightRamp, r7.zw).xyz;
    r8.xyz = (float3(_BottomLightPosition.y,_BottomLightPosition.y,_BottomLightPosition.y)) * (float3(unity_ObjectToWorld[1][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[2][1]));
    r8.xyz = (float3(unity_ObjectToWorld[1][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[2][0])) * (float3(_BottomLightPosition.x,_BottomLightPosition.x,_BottomLightPosition.x)) + r8.xyz;
    r8.xyz = (float3(unity_ObjectToWorld[1][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[2][2])) * (float3(_BottomLightPosition.z,_BottomLightPosition.z,_BottomLightPosition.z)) + r8.xyz;
    r8.xyz = (float3(unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])) + r8.xyz;
    r1.z = (_BuildingBotLightSpecificParams4.x) + -(_BuildingBotLightParams1.z);
    r1.z = (_BuildingBotLightSpecificParams2.w) * r1.z + (_BuildingBotLightParams1.z);
    r9.xy = (float2(_BuildingBotLightSpecificParams3.z,_BuildingBotLightSpecificParams3.w)) + -(float2(_BuildingBotLightParams2.y,_BuildingBotLightParams2.z));
    r9.xy = (float2(_BuildingBotLightSpecificParams2.w,_BuildingBotLightSpecificParams2.w)) * r9.xy + (float2(_BuildingBotLightParams2.y,_BuildingBotLightParams2.z));
    r1.w = r9.x * r1.y;
    r0.w = r0.w * r1.z + r1.w;
    r0.w = cos(r0.w);
    r1.z = abs(r0.w) * -2 + 3;
    r0.w = abs(r0.w) * abs(r0.w);
    r0.w = r1.z * r0.w;
    r0.w = 1.44269502 * r0.w;
    r0.w = exp2(r0.w);
    r8.xyz = v4.yxz + -r8.xyz;
    r1.zw = (float2(_BuildingBotLightSpecificParams1.x,_BuildingBotLightSpecificParams1.y)) + -(float2(_BuildingBotLightParams1.x,_BuildingBotLightParams1.y));
    r1.zw = (float2(_BuildingBotLightSpecificParams2.w,_BuildingBotLightSpecificParams2.w)) * r1.zw + (float2(_BuildingBotLightParams1.x,_BuildingBotLightParams1.y));
    r2.w = r1.w + -r1.z;
    r0.w = r8.x * r0.w + -r1.z;
    r2.w = 1 / r2.w;
    r0.w = saturate(r2.w * r0.w);
    r2.w = r0.w * -2 + 3;
    r0.w = r0.w * r0.w;
    r0.w = r2.w * r0.w;
    r1.y = r1.y * r9.y + r1.w;
    r1.y = r1.y + -r1.z;
    r1.z = r8.x + -r1.z;
    r1.y = 1 / r1.y;
    r1.y = saturate(r1.z * r1.y);
    r1.z = r1.y * -2 + 3;
    r1.y = r1.y * r1.y;
    r1.y = -r1.z * r1.y + 1;
    r1.z = saturate(v2.y);
    r1.z = 1 + -r1.z;
    r0.w = r1.y * r0.w;
    r0.w = saturate(r0.w * r1.z + -r3.x);
    r1.yzw = (float3(_BuildingBotLightParams2.w,_BuildingBotLightParams2.w,_BuildingBotLightParams2.w)) * r7.xyz;
    r1.yzw = r1.yzw * r4.xyz + -r3.yzw;
    r3.yzw = r0.www * r1.yzw + r3.yzw;
    r1.y = -1 + (_BuildingBotLightSpecificParams2.z);
    r1.y = (_BuildingBotLightSpecificParams2.w) * r1.y + 1;
    r1.z = 6.28318548 * (_BuildingBotLightSpecificParams3.x);
    r1.w = dot(r8.yz, r8.yz);
    r1.w = rsqrt(r1.w);
    r7.xy = r8.yz * r1.ww;
    sincos(r1.z, r8.x, r9.x);
    r9.y = r8.x;
    r1.z = dot(r7.xy, r9.xy);
    r1.z = 1 + r1.z;
    r1.z = saturate(0.5 * r1.z);
    r1.w = r1.z * -2 + 3;
    r1.z = r1.z * r1.z;
    r1.z = r1.w * r1.z;
    r1.y = r1.y * r1.z;
    r1.z = 1 + -(_BuildingBotLightSpecificParams3.y);
    r1.y = r1.y * r1.z + -r3.x;
    r3.x = r0.w * r1.y + r3.x;
  }
  r0.w = max(r3.y, r3.z);
  r0.w = max(r0.w, r3.w);
  r1.y = r3.x * r0.w;
  r1.z = cmp(0 < r0.w);
  r0.w = max(9.99999975e-05, r0.w);
  r3.xyz = r3.yzw / r0.www;
  r3.xyz = r1.zzz ? r3.xyz : 0;
  r0.w = cmp(0.5 >= (_DisableGlobalEmissionIntensity));
  r1.z = (_SceneWeatherParamsPart3[2][2]) * r1.y;
  r0.w = r0.w ? r1.z : r1.y;
  r1.y = saturate(r0.w);
  r2.xyz = -r2.xyz * (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) + r3.xyz;
  r1.yzw = r1.yyy * r2.xyz + r4.xyz;
  r2.x = cmp(0.5 < (_ContactShadowOff));
  r2.yz = cmp(float2(0.5,0.5) < (float2(_RTXMirrorReflection,_RTXDisableSpecTrace)));
  r2.w = cmp(0.5 < (_SpecialPPSMark));
  r3.xy = cmp(float2(0.5,0.5) < (float2(_VegetationParms.x,_VegetationParms.z)));
  r3.z = log2(r1.z);
  r3.z = (_VegetationParms.w) * r3.z;
  r3.z = exp2(r3.z);
  r3.z = (_VegetationParms.y) * r3.z;
  r3.y = r3.y ? r3.z : (_VegetationParms.y);
  r3.z = dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.z = log2(abs(r3.z));
  r3.z = (_VegetationParms2.x) * r3.z;
  r3.z = exp2(r3.z);
  r3.y = r3.y * r3.z;
  if (r3.x != 0) {
    if (r0.z != 0) {
      r6.xy = float2(0,1000);
      r6.z = (_LocalGIIntensity);
    } else {
      r0.z = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
      if (r0.z != 0) {
        r5.w = 1;
        r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
        r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
        r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
        r7.xyzw = r5.xyzz * r5.yzzx;
        r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
        r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
        r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
        r0.z = r5.y * r5.y;
        r0.z = r5.x * r5.x + -r0.z;
        r7.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.zzz + r8.xyz;
        r4.xyz = r7.xyz + r4.xyz;
        r4.xyz = max(float3(0,0,0), r4.xyz);
        r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r4.xyz;
      }
    }
  }
  r0.z = (int)r2.z | (int)r3.x;
  o0.w = r3.x ? 3 : 1;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r2.y = (((uint)r2.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  r0.z = (int)r2.y + (int)r0.z;
  bitmask.z = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.z = (((uint)r2.x << 0) & bitmask.z) | ((uint)r0.z & ~bitmask.z);
  r0.z = (uint)r0.z;
  o1.w = 0.00392156886 * r0.z;
  r0.z = sqrt(r0.w);
  r0.z = 0.0500000007 * r0.z;
  o2.x = min(1, r0.z);
  o2.w = r2.w ? 1.00999999 : 0.670000017;
  o0.xyz = r3.xxx ? (float3(_TransmissionColor.x,_TransmissionColor.y,_TransmissionColor.z)) : r6.xyz;
  o2.z = r3.x ? r3.y : r0.y;
  r0.y = r1.x ? 0.670000 : 0;
  o3.w = r0.x ? 0 : r0.y;
  o3.xyz = r5.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o1.xyz = r1.yzw;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float3 v4 : TEXCOORD4) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,g0,g1,g2,g3);

    InputData lighting=(InputData)0;
    lighting.positionWS=v4.xyz;
    lighting.normalWS=SafeNormalize(g3.xyz*2.0-1.0);
    lighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-lighting.positionWS);
    lighting.shadowCoord=TransformWorldToShadowCoord(lighting.positionWS);
    lighting.fogCoord=ComputeFogFactor(TransformWorldToHClip(lighting.positionWS).z);
    lighting.vertexLighting=VertexLighting(lighting.positionWS,lighting.normalWS);
    lighting.bakedGI=SampleSH(lighting.normalWS);
    lighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v0.xy);
    lighting.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;
    surface.albedo=max(g1.xyz,0);
    surface.metallic=saturate(g2.z);
    surface.smoothness=saturate(g2.y);
    surface.normalTS=half3(0,0,1);
    surface.emission=g1.xyz*(20.0*g2.x)*(20.0*g2.x);
    surface.occlusion=1;
    surface.alpha=1;
    half4 color=UniversalFragmentPBR(lighting,surface);
    color.rgb=MixFog(color.rgb,lighting.fogCoord);
    return color;

}
#endif

#elif !defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && !defined(_WIND)

#if defined(SHADER_STAGE_VERTEX)
float3 _WorldSpaceCameraPos;
float4x4 unity_MatrixVP;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _StringMode;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
  out float3 o5 : TEXCOORD5)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.w = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r1.y = sqrt(r0.w);
  r1.x = 1;
  r1.zw = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r1.xy = r1.zw * r1.xy;
  r0.w = cmp(0.5 < (_StringMode));
  o1.xy = r0.ww ? r1.xy : r1.zw;
  r1.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r1.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r1.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  o2.xyz = r1.xyz;
  r2.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r2.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r2.xyz;
  r2.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r2.xyz;
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  r2.w = (unity_WorldTransformParams.w) * v2.w;
  o3.xyzw = r2.xyzw;
  r0.w = cmp(0 < r2.w);
  r0.w = r0.w ? 1 : -1;
  o4.xyz = r0.xyz;
  r0.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r0.xyz;
  r3.xyz = r2.yzx * r1.zxy;
  r3.xyz = r1.yzx * r2.zxy + -r3.xyz;
  r3.xyz = r3.xyz * r0.www;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = sqrt(r0.w);
  r0.w = 1 / r0.w;
  r3.xyz = r0.www * r3.xyz;
  r1.w = dot(r0.xyz, r0.xyz);
  r1.w = rsqrt(r1.w);
  r0.xyz = r1.www * r0.xyz;
  o5.y = dot(r3.xyz, r0.xyz);
  r1.xyz = r0.www * r1.xyz;
  r2.xyz = r0.www * r2.xyz;
  o5.x = dot(r2.xyz, r0.xyz);
  o5.z = dot(r1.xyz, r0.xyz);
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"


float4 _GlobalSceneEffectParams;
float4 _AvatarPosition0;

float4 _SceneSampleTextureBias;
float4x4 _GlobalTimeParamsB;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;







float _SelectivePlantDither;
float2 _UVAnimSpeed;
float4 _BaseColor;
float4 _EmissionColor;
float _ContactShadowOff;
float4 _VegetationParms;
float3 _TransmissionColor;
float4 _VegetationParms2;
float _Metallic;
float _Smoothness;
float _BumpScale;
float _SpecialPPSMark;
float _DisableGlobalEmissionIntensity;
float _Parallax;
float _LocalGIIntensity;
float _RTXDisableSpecTrace;
float _RTXMirrorReflection;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _ParallaxMap;

Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_ParallaxMap;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float3 v5 : TEXCOORD5,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((_GlobalSceneEffectParams.z) < 0.5);
  if (r0.x != 0) {
    r0.xyz = -(float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + v4.xyz;
    r0.x = dot(r0.xyz, r0.xyz);
    r0.x = sqrt(r0.x);
    r0.x = -r0.x * 0.0500000007 + 1;
    r0.x = max(0, r0.x);
    r0.x = (_Parallax) * r0.x;
    r0.y = saturate(50 * r0.x);
    r0.y = r0.y * 90 + 10;
    r1.z = (uint)r0.y;
    r0.y = dot(v5.xy, v5.xy);
    r0.z = sqrt(r0.y);
    r0.z = -r0.z / v5.z;
    r0.x = r0.z * r0.x;
    r0.y = rsqrt(r0.y);
    r0.yz = v5.xy * r0.yy;
    r0.xy = r0.yz * r0.xx;
    r0.z = (uint)r1.z;
    r0.z = 1 / r0.z;
    r2.xyzw = float4(0,0,0,0);
    r3.xy = float2(1,1);
    r4.z = 0;
    [loop] while(true) {
      r0.w = cmp((uint)r4.z >= (uint)r1.z);
      if (r0.w != 0) break;
      r5.xy = v1.xy + r2.xy;
      r4.y = _ParallaxMap.Sample(sampler_ParallaxMap, r5.xy).x;
      r0.w = cmp(r4.y >= r3.x);
      r1.w = r4.y + -r3.x;
      r3.w = r3.x + r0.z;
      r3.w = r3.w + -r3.y;
      r3.w = r3.w + r1.w;
      r1.w = r1.w / r3.w;
      r3.w = 1 + -r1.w;
      r5.xy = r3.ww * r2.xy;
      r5.xy = r1.ww * r2.zw + r5.xy;
      r4.x = r3.x + -r0.z;
      r5.zw = r0.zz * r0.xy + r2.xy;
      r5.xy = r0.ww ? r5.xy : r5.zw;
      r2.zw = r0.ww ? r2.zw : r2.xy;
      r1.xy = r3.xy;
      r3.xyz = r0.www ? r1.xyz : r4.xyz;
      r4.z = (int)r3.z + 1;
      r2.xy = r5.xy;
    }
    r0.xy = v1.xy + r2.xy;
  } else {
    r0.xy = v1.xy;
  }
  r0.z = cmp((_SelectivePlantDither) < 0.5);
  r0.w = cmp((_AvatarPosition0.w) < 0.5);
  r0.z = (int)r0.w | (int)r0.z;
  r0.w = ~(int)r0.z;
  r1.xy = -(float2(_AvatarPosition0.x,_AvatarPosition0.z)) + v4.xz;
  r1.x = dot(r1.xy, r1.xy);
  r1.x = sqrt(r1.x);
  r1.x = 0.5 * r1.x;
  r1.x = min(1, r1.x);
  r1.y = r1.x * -2 + 3;
  r1.x = r1.x * r1.x;
  r1.z = r1.y * r1.x;
  r1.z = cmp(r1.z < 0.999989986);
  r0.w = r0.w ? r1.z : 0;
  r2.xy = floor(v0.xy);
  r1.w = dot(r2.xy, float2(0.0671105608,0.00583714992));
  r1.w = frac(r1.w);
  r1.w = 52.9829178 * r1.w;
  r1.w = frac(r1.w);
  r1.w = max(9.99999975e-06, r1.w);
  r1.x = r1.y * r1.x + -r1.w;
  r1.x = cmp(r1.x < 0);
  r0.w = r0.w ? r1.x : 0;
  if (r0.w != 0) discard;
  r0.xy = (float2(_UVAnimSpeed.x,_UVAnimSpeed.y)) * (float2(_GlobalTimeParamsB[1][0],_GlobalTimeParamsB[1][0])) + r0.xy;
  r1.xyw = _BumpMap.SampleBias(sampler_BumpMap, r0.xy, (_SceneSampleTextureBias.z)).xyw;
  r1.x = r1.w * r1.x;
  r1.xy = r1.xy * float2(2,2) + float2(-1,-1);
  r1.xy = (float2(_BumpScale,_BumpScale)) * r1.xy;
  r0.w = dot(r1.xy, r1.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r2.xyz = _BaseMap.SampleBias(sampler_BaseMap, r0.xy, (_SceneSampleTextureBias.y)).xyz;
  r3.xyz = _MetallicGlossMap.SampleBias(sampler_MetallicGlossMap, r0.xy, (_SceneSampleTextureBias.w)).xyz;
  r4.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r2.xyz;
  r0.x = (_Metallic) * r3.x;
  r0.y = saturate(1 + -r3.y);
  r0.y = min(0.99000001, r0.y);
  o2.y = (_Smoothness) * r0.y;
  r3.xyw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r4.xyz;
  r5.xyz = v3.yzx * v2.zxy;
  r5.xyz = v2.yzx * v3.zxy + -r5.xyz;
  r5.xyz = v3.www * r5.xyz;
  r5.xyz = r5.xyz * r1.yyy;
  r1.xyw = r1.xxx * v3.xyz + r5.xyz;
  r1.xyw = r0.www * v2.xyz + r1.xyw;
  r0.y = dot(r1.xyw, r1.xyw);
  r0.y = rsqrt(r0.y);
  r5.xyz = r1.xyw * r0.yyy;
  r0.y = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.y != 0) {
    r6.xy = float2(0,1000);
    r6.z = (_LocalGIIntensity);
  } else {
    r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r0.w != 0) {
      r7.xyz = v2.xyz;
      r7.w = 1;
      r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r7.xyzw);
      r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r7.xyzw);
      r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r7.xyzw);
      r7.xyzw = v2.xyzz * v2.yzzx;
      r9.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
      r9.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
      r9.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
      r0.w = v2.y * v2.y;
      r0.w = v2.x * v2.x + -r0.w;
      r1.xyw = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r9.xyz;
      r1.xyw = r8.xyz + r1.xyw;
      r1.xyw = max(float3(0,0,0), r1.xyw);
      r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r1.xyw;
    } else {
      r6.xyz = float3(0,0,0);
    }
  }
  r0.w = max(r3.x, r3.y);
  r0.w = max(r0.w, r3.w);
  r1.x = r3.z * r0.w;
  r1.y = cmp(0 < r0.w);
  r0.w = max(9.99999975e-05, r0.w);
  r3.xyz = r3.xyw / r0.www;
  r3.xyz = r1.yyy ? r3.xyz : 0;
  r0.w = cmp(0.5 >= (_DisableGlobalEmissionIntensity));
  r1.y = (_SceneWeatherParamsPart3[2][2]) * r1.x;
  r0.w = r0.w ? r1.y : r1.x;
  r1.x = saturate(r0.w);
  r2.xyz = -r2.xyz * (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) + r3.xyz;
  r1.xyw = r1.xxx * r2.xyz + r4.xyz;
  r2.x = cmp(0.5 < (_ContactShadowOff));
  r2.yz = cmp(float2(0.5,0.5) < (float2(_RTXMirrorReflection,_RTXDisableSpecTrace)));
  r2.w = cmp(0.5 < (_SpecialPPSMark));
  r3.xy = cmp(float2(0.5,0.5) < (float2(_VegetationParms.x,_VegetationParms.z)));
  r3.z = log2(r1.y);
  r3.z = (_VegetationParms.w) * r3.z;
  r3.z = exp2(r3.z);
  r3.z = (_VegetationParms.y) * r3.z;
  r3.y = r3.y ? r3.z : (_VegetationParms.y);
  r3.z = dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.z = log2(abs(r3.z));
  r3.z = (_VegetationParms2.x) * r3.z;
  r3.z = exp2(r3.z);
  r3.y = r3.y * r3.z;
  if (r3.x != 0) {
    if (r0.y != 0) {
      r6.xy = float2(0,1000);
      r6.z = (_LocalGIIntensity);
    } else {
      r0.y = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
      if (r0.y != 0) {
        r5.w = 1;
        r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
        r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
        r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
        r7.xyzw = r5.xyzz * r5.yzzx;
        r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
        r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
        r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
        r0.y = r5.y * r5.y;
        r0.y = r5.x * r5.x + -r0.y;
        r7.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.yyy + r8.xyz;
        r4.xyz = r7.xyz + r4.xyz;
        r4.xyz = max(float3(0,0,0), r4.xyz);
        r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r4.xyz;
      }
    }
  }
  r0.y = (int)r2.z | (int)r3.x;
  o0.w = r3.x ? 3 : 1;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r2.y = (((uint)r2.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.y = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.y = (((uint)r0.y << 1) & bitmask.y) | ((uint)0 & ~bitmask.y);
  r0.y = (int)r2.y + (int)r0.y;
  bitmask.y = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.y = (((uint)r2.x << 0) & bitmask.y) | ((uint)r0.y & ~bitmask.y);
  r0.y = (uint)r0.y;
  o1.w = 0.00392156886 * r0.y;
  r0.y = sqrt(r0.w);
  r0.y = 0.0500000007 * r0.y;
  o2.x = min(1, r0.y);
  o2.w = r2.w ? 1.00999999 : 0.670000017;
  o0.xyz = r3.xxx ? (float3(_TransmissionColor.x,_TransmissionColor.y,_TransmissionColor.z)) : r6.xyz;
  o2.z = r3.x ? r3.y : r0.x;
  r0.x = r1.z ? 0.670000 : 0;
  o3.w = r0.z ? 0 : r0.x;
  o3.xyz = r5.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o1.xyz = r1.xyw;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float4 v4 : TEXCOORD4,
float3 v5 : TEXCOORD5) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,v5,g0,g1,g2,g3);

    InputData lighting=(InputData)0;
    lighting.positionWS=v4.xyz;
    lighting.normalWS=SafeNormalize(g3.xyz*2.0-1.0);
    lighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-lighting.positionWS);
    lighting.shadowCoord=TransformWorldToShadowCoord(lighting.positionWS);
    lighting.fogCoord=ComputeFogFactor(TransformWorldToHClip(lighting.positionWS).z);
    lighting.vertexLighting=VertexLighting(lighting.positionWS,lighting.normalWS);
    lighting.bakedGI=SampleSH(lighting.normalWS);
    lighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v0.xy);
    lighting.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;
    surface.albedo=max(g1.xyz,0);
    surface.metallic=saturate(g2.z);
    surface.smoothness=saturate(g2.y);
    surface.normalTS=half3(0,0,1);
    surface.emission=g1.xyz*(20.0*g2.x)*(20.0*g2.x);
    surface.occlusion=1;
    surface.alpha=1;
    half4 color=UniversalFragmentPBR(lighting,surface);
    color.rgb=MixFog(color.rgb,lighting.fogCoord);
    return color;

}
#endif

#elif !defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && defined(_SCREEN_MAP) && !defined(_WIND)

#if defined(SHADER_STAGE_VERTEX)
float4x4 unity_MatrixVP;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _StringMode;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  float4 v5 : COLOR0,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o4.xyz = r0.xyz;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r0.y = sqrt(r0.x);
  r0.x = 1;
  r0.zw = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r0.xy = r0.zw * r0.xy;
  r1.x = cmp(0.5 < (_StringMode));
  o1.xy = r1.xx ? r0.xy : r0.zw;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  r0.x = cmp(0.5 < v5.x);
  o2.w = r0.x ? 1.000000 : 0;
  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o3.xyz = r0.xyz * r0.www;
  o3.w = (unity_WorldTransformParams.w) * v2.w;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"


float4 _AvatarPosition0;
float4 _SceneSampleTextureBias;
float4x4 _GlobalTimeParamsB;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;







float _SelectivePlantDither;
float2 _UVAnimSpeed;
float4 _BaseColor;
float4 _EmissionColor;
float _ContactShadowOff;
float4 _VegetationParms;
float3 _TransmissionColor;
float4 _VegetationParms2;
float _Metallic;
float _Smoothness;
float _BumpScale;
float _SpecialPPSMark;
float _DisableGlobalEmissionIntensity;
float4 _ScreenBaseColor;
float4 _ScreenMap_ST;
float _TurnOffScreen;
float _KeepResourceColor;
float _KeepIBLSpecular;
float _LocalGIIntensity;
float _RTXDisableSpecTrace;
float _RTXMirrorReflection;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _ScreenBumpMap;

Texture2D<float4> _ScreenMaskTex;

Texture2D<float4> _ScreenMap;

Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;

SamplerState sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp(0.5 < v2.w);
  r0.y = cmp((_SelectivePlantDither) < 0.5);
  r0.z = cmp((_AvatarPosition0.w) < 0.5);
  r0.y = (int)r0.z | (int)r0.y;
  r0.z = ~(int)r0.y;
  r1.xy = -(float2(_AvatarPosition0.x,_AvatarPosition0.z)) + v4.xz;
  r0.w = dot(r1.xy, r1.xy);
  r0.w = sqrt(r0.w);
  r0.w = 0.5 * r0.w;
  r0.w = min(1, r0.w);
  r1.x = r0.w * -2 + 3;
  r0.w = r0.w * r0.w;
  r1.y = r1.x * r0.w;
  r1.y = cmp(r1.y < 0.999989986);
  r0.z = r0.z ? r1.y : 0;
  r1.zw = floor(v0.xy);
  r1.z = dot(r1.zw, float2(0.0671105608,0.00583714992));
  r1.z = frac(r1.z);
  r1.z = 52.9829178 * r1.z;
  r1.z = frac(r1.z);
  r1.z = max(9.99999975e-06, r1.z);
  r0.w = r1.x * r0.w + -r1.z;
  r0.w = cmp(r0.w < 0);
  r0.z = r0.z ? r0.w : 0;
  if (r0.z != 0) discard;
  r0.zw = (float2(_UVAnimSpeed.x,_UVAnimSpeed.y)) * (float2(_GlobalTimeParamsB[1][0],_GlobalTimeParamsB[1][0])) + v1.xy;
  r1.xzw = _BumpMap.SampleBias(sampler_BumpMap, r0.zw, (_SceneSampleTextureBias.z)).xyw;
  r1.x = r1.w * r1.x;
  r1.xz = r1.xz * float2(2,2) + float2(-1,-1);
  r1.xz = (float2(_BumpScale,_BumpScale)) * r1.xz;
  r1.w = dot(r1.xz, r1.xz);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r2.x = sqrt(r1.w);
  r3.xyz = _BaseMap.SampleBias(sampler_BaseMap, r0.zw, (_SceneSampleTextureBias.y)).xyz;
  r4.xyz = _MetallicGlossMap.SampleBias(sampler_MetallicGlossMap, r0.zw, (_SceneSampleTextureBias.w)).xyz;
  r3.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r3.xyz;
  r1.w = cmp((_TurnOffScreen) < 0.5);
  if (r1.w != 0) {
    r5.xy = r0.zw * (float2(_ScreenMap_ST.x,_ScreenMap_ST.y)) + (float2(_ScreenMap_ST.z,_ScreenMap_ST.w));
    r5.xyz = _ScreenMap.Sample(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r5.xy).xyz;
    r5.xyz = saturate((float3(_ScreenBaseColor.x,_ScreenBaseColor.y,_ScreenBaseColor.z)) * r5.xyz);
    r6.yz = _ScreenMaskTex.Sample(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.zw).xy;
    r7.xyz = _ScreenBumpMap.Sample(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.zw).xyw;
    r7.x = r7.z * r7.x;
    r0.zw = r7.xy * float2(2,2) + float2(-1,-1);
    r3.w = dot(r0.zw, r0.zw);
    r3.w = min(1, r3.w);
    r3.w = 1 + -r3.w;
    r6.x = sqrt(r3.w);
    r3.xyz = r0.xxx ? r5.xyz : r3.xyz;
    r1.xz = r0.xx ? r0.zw : r1.xz;
    r6.w = 1;
    r2.yzw = r4.xyz;
    r4.xyzw = r0.xxxx ? r6.xywz : r2.xywz;
    r2.x = r4.x;
    r4.x = r4.y;
    r4.yz = r4.wz;
  }
  r0.z = (_Metallic) * r4.x;
  r0.w = saturate(1 + -r4.y);
  r0.w = min(0.99000001, r0.w);
  o2.y = (_Smoothness) * r0.w;
  r2.yzw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r3.xyz;
  r0.w = r0.x ? r1.w : 0;
  r2.yzw = r0.www ? r3.xyz : r2.yzw;
  r4.xyw = v3.yzx * v2.zxy;
  r4.xyw = v2.yzx * v3.zxy + -r4.xyw;
  r4.xyw = v3.www * r4.xyw;
  r4.xyw = r4.xyw * r1.zzz;
  r1.xzw = r1.xxx * v3.xyz + r4.xyw;
  r1.xzw = r2.xxx * v2.xyz + r1.xzw;
  r0.w = dot(r1.xzw, r1.xzw);
  r0.w = rsqrt(r0.w);
  r5.xyz = r1.xzw * r0.www;
  r0.w = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.w != 0) {
    r6.xy = float2(0,1000);
    r6.z = (_LocalGIIntensity);
  } else {
    r1.x = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r1.x != 0) {
      r7.xyz = v2.xyz;
      r7.w = 1;
      r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r7.xyzw);
      r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r7.xyzw);
      r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r7.xyzw);
      r7.xyzw = v2.xyzz * v2.yzzx;
      r9.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
      r9.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
      r9.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
      r1.x = v2.y * v2.y;
      r1.x = v2.x * v2.x + -r1.x;
      r1.xzw = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r1.xxx + r9.xyz;
      r1.xzw = r8.xyz + r1.xzw;
      r1.xzw = max(float3(0,0,0), r1.xzw);
      r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r1.xzw;
    } else {
      r6.xyz = float3(0,0,0);
    }
  }
  r1.x = max(r2.y, r2.z);
  r1.x = max(r1.x, r2.w);
  r1.z = r4.z * r1.x;
  r1.w = cmp(0 < r1.x);
  r1.x = max(9.99999975e-05, r1.x);
  r2.xyz = r2.yzw / r1.xxx;
  r2.xyz = r1.www ? r2.xyz : 0;
  r1.x = cmp(0 != (_KeepResourceColor));
  r1.x = r0.x ? r1.x : 0;
  r2.xyz = r1.xxx ? r3.xyz : r2.xyz;
  r1.x = r1.x ? 1 : r1.z;
  r1.z = cmp(0.5 >= (_DisableGlobalEmissionIntensity));
  r1.w = (_SceneWeatherParamsPart3[2][2]) * r1.x;
  r1.x = r1.z ? r1.w : r1.x;
  r1.z = saturate(r1.x);
  r2.xyz = r2.xyz + -r3.xyz;
  r2.xyz = r1.zzz * r2.xyz + r3.xyz;
  r1.z = cmp((_KeepIBLSpecular) < 0.5);
  r0.x = r0.x ? r1.z : 0;
  r1.z = cmp(0.5 < (_ContactShadowOff));
  r3.xy = cmp(float2(0.5,0.5) < (float2(_RTXMirrorReflection,_RTXDisableSpecTrace)));
  r1.w = cmp(0.5 < (_SpecialPPSMark));
  r3.zw = cmp(float2(0.5,0.5) < (float2(_VegetationParms.x,_VegetationParms.z)));
  r2.w = log2(r2.y);
  r2.w = (_VegetationParms.w) * r2.w;
  r2.w = exp2(r2.w);
  r2.w = (_VegetationParms.y) * r2.w;
  r2.w = r3.w ? r2.w : (_VegetationParms.y);
  r3.w = dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.w = log2(abs(r3.w));
  r3.w = (_VegetationParms2.x) * r3.w;
  r3.w = exp2(r3.w);
  r2.w = r3.w * r2.w;
  if (r3.z != 0) {
    if (r0.w != 0) {
      r6.xy = float2(0,1000);
      r6.z = (_LocalGIIntensity);
    } else {
      r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
      if (r0.w != 0) {
        r5.w = 1;
        r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
        r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
        r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
        r7.xyzw = r5.xyzz * r5.yzzx;
        r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
        r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
        r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
        r0.w = r5.y * r5.y;
        r0.w = r5.x * r5.x + -r0.w;
        r7.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r8.xyz;
        r4.xyz = r7.xyz + r4.xyz;
        r4.xyz = max(float3(0,0,0), r4.xyz);
        r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r4.xyz;
      }
    }
  }
  r0.w = (int)r3.y | (int)r3.z;
  o0.w = r3.z ? 3 : 1;
  bitmask.x = ((~(-1 << 1)) << 2) & 0xffffffff;  r3.x = (((uint)r3.x << 2) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.w = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.w = (((uint)r0.w << 1) & bitmask.w) | ((uint)0 & ~bitmask.w);
  r0.w = (int)r3.x + (int)r0.w;
  bitmask.w = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.w = (((uint)r1.z << 0) & bitmask.w) | ((uint)r0.w & ~bitmask.w);
  r0.w = (uint)r0.w;
  o1.w = 0.00392156886 * r0.w;
  r0.w = sqrt(r1.x);
  r0.w = 0.0500000007 * r0.w;
  o2.x = min(1, r0.w);
  r0.x = r0.x ? 0 : 0.670000017;
  r0.w = r1.w ? 0.340000 : 0;
  o2.w = r0.x + r0.w;
  o0.xyz = r3.zzz ? (float3(_TransmissionColor.x,_TransmissionColor.y,_TransmissionColor.z)) : r6.xyz;
  o2.z = r3.z ? r2.w : r0.z;
  r0.x = r1.y ? 0.670000 : 0;
  o3.w = r0.y ? 0 : r0.x;
  o3.xyz = r5.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o1.xyz = r2.xyz;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float3 v4 : TEXCOORD4) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,g0,g1,g2,g3);

    InputData lighting=(InputData)0;
    lighting.positionWS=v4.xyz;
    lighting.normalWS=SafeNormalize(g3.xyz*2.0-1.0);
    lighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-lighting.positionWS);
    lighting.shadowCoord=TransformWorldToShadowCoord(lighting.positionWS);
    lighting.fogCoord=ComputeFogFactor(TransformWorldToHClip(lighting.positionWS).z);
    lighting.vertexLighting=VertexLighting(lighting.positionWS,lighting.normalWS);
    lighting.bakedGI=SampleSH(lighting.normalWS);
    lighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v0.xy);
    lighting.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;
    surface.albedo=max(g1.xyz,0);
    surface.metallic=saturate(g2.z);
    surface.smoothness=saturate(g2.y);
    surface.normalTS=half3(0,0,1);
    surface.emission=g1.xyz*(20.0*g2.x)*(20.0*g2.x);
    surface.occlusion=1;
    surface.alpha=1;
    half4 color=UniversalFragmentPBR(lighting,surface);
    color.rgb=MixFog(color.rgb,lighting.fogCoord);
    return color;

}
#endif

#elif !defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && defined(_WIND)

#if defined(SHADER_STAGE_VERTEX)
float4x4 unity_MatrixVP;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _StringMode;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o4.xyz = r0.xyz;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r0.y = sqrt(r0.x);
  r0.x = 1;
  r0.zw = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r0.xy = r0.zw * r0.xy;
  r1.x = cmp(0.5 < (_StringMode));
  o1.xy = r1.xx ? r0.xy : r0.zw;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o3.xyz = r0.xyz * r0.www;
  o3.w = (unity_WorldTransformParams.w) * v2.w;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"


float4 _AvatarPosition0;
float4 _SceneSampleTextureBias;
float4x4 _GlobalTimeParamsB;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;







float _SelectivePlantDither;
float2 _UVAnimSpeed;
float4 _BaseColor;
float4 _EmissionColor;
float _ContactShadowOff;
float4 _VegetationParms;
float3 _TransmissionColor;
float4 _VegetationParms2;
float _Metallic;
float _Smoothness;
float _BumpScale;
float _SpecialPPSMark;
float _DisableGlobalEmissionIntensity;
float _LocalGIIntensity;
float _RTXDisableSpecTrace;
float _RTXMirrorReflection;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((_SelectivePlantDither) < 0.5);
  r0.y = cmp((_AvatarPosition0.w) < 0.5);
  r0.x = (int)r0.y | (int)r0.x;
  r0.y = ~(int)r0.x;
  r0.zw = -(float2(_AvatarPosition0.x,_AvatarPosition0.z)) + v4.xz;
  r0.z = dot(r0.zw, r0.zw);
  r0.z = sqrt(r0.z);
  r0.z = 0.5 * r0.z;
  r0.z = min(1, r0.z);
  r0.w = r0.z * -2 + 3;
  r0.z = r0.z * r0.z;
  r1.x = r0.w * r0.z;
  r1.x = cmp(r1.x < 0.999989986);
  r0.y = r0.y ? r1.x : 0;
  r1.yz = floor(v0.xy);
  r1.y = dot(r1.yz, float2(0.0671105608,0.00583714992));
  r1.y = frac(r1.y);
  r1.y = 52.9829178 * r1.y;
  r1.y = frac(r1.y);
  r1.y = max(9.99999975e-06, r1.y);
  r0.z = r0.w * r0.z + -r1.y;
  r0.z = cmp(r0.z < 0);
  r0.y = r0.y ? r0.z : 0;
  if (r0.y != 0) discard;
  r0.yz = (float2(_UVAnimSpeed.x,_UVAnimSpeed.y)) * (float2(_GlobalTimeParamsB[1][0],_GlobalTimeParamsB[1][0])) + v1.xy;
  r1.yzw = _BumpMap.SampleBias(sampler_BumpMap, r0.yz, (_SceneSampleTextureBias.z)).xyw;
  r1.y = r1.w * r1.y;
  r1.yz = r1.yz * float2(2,2) + float2(-1,-1);
  r1.yz = (float2(_BumpScale,_BumpScale)) * r1.yz;
  r0.w = dot(r1.yz, r1.yz);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r2.xyz = _BaseMap.SampleBias(sampler_BaseMap, r0.yz, (_SceneSampleTextureBias.y)).xyz;
  r3.xyz = _MetallicGlossMap.SampleBias(sampler_MetallicGlossMap, r0.yz, (_SceneSampleTextureBias.w)).xyz;
  r4.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r2.xyz;
  r0.y = (_Metallic) * r3.x;
  r0.z = saturate(1 + -r3.y);
  r0.z = min(0.99000001, r0.z);
  o2.y = (_Smoothness) * r0.z;
  r3.xyw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r4.xyz;
  r5.xyz = v3.yzx * v2.zxy;
  r5.xyz = v2.yzx * v3.zxy + -r5.xyz;
  r5.xyz = v3.www * r5.xyz;
  r5.xyz = r5.xyz * r1.zzz;
  r1.yzw = r1.yyy * v3.xyz + r5.xyz;
  r1.yzw = r0.www * v2.xyz + r1.yzw;
  r0.z = dot(r1.yzw, r1.yzw);
  r0.z = rsqrt(r0.z);
  r5.xyz = r1.yzw * r0.zzz;
  r0.z = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.z != 0) {
    r6.xy = float2(0,1000);
    r6.z = (_LocalGIIntensity);
  } else {
    r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r0.w != 0) {
      r7.xyz = v2.xyz;
      r7.w = 1;
      r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r7.xyzw);
      r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r7.xyzw);
      r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r7.xyzw);
      r7.xyzw = v2.xyzz * v2.yzzx;
      r9.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
      r9.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
      r9.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
      r0.w = v2.y * v2.y;
      r0.w = v2.x * v2.x + -r0.w;
      r1.yzw = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r9.xyz;
      r1.yzw = r8.xyz + r1.yzw;
      r1.yzw = max(float3(0,0,0), r1.yzw);
      r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r1.yzw;
    } else {
      r6.xyz = float3(0,0,0);
    }
  }
  r0.w = max(r3.x, r3.y);
  r0.w = max(r0.w, r3.w);
  r1.y = r3.z * r0.w;
  r1.z = cmp(0 < r0.w);
  r0.w = max(9.99999975e-05, r0.w);
  r3.xyz = r3.xyw / r0.www;
  r3.xyz = r1.zzz ? r3.xyz : 0;
  r0.w = cmp(0.5 >= (_DisableGlobalEmissionIntensity));
  r1.z = (_SceneWeatherParamsPart3[2][2]) * r1.y;
  r0.w = r0.w ? r1.z : r1.y;
  r1.y = saturate(r0.w);
  r2.xyz = -r2.xyz * (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) + r3.xyz;
  r1.yzw = r1.yyy * r2.xyz + r4.xyz;
  r2.x = cmp(0.5 < (_ContactShadowOff));
  r2.yz = cmp(float2(0.5,0.5) < (float2(_RTXMirrorReflection,_RTXDisableSpecTrace)));
  r2.w = cmp(0.5 < (_SpecialPPSMark));
  r3.xy = cmp(float2(0.5,0.5) < (float2(_VegetationParms.x,_VegetationParms.z)));
  r3.z = log2(r1.z);
  r3.z = (_VegetationParms.w) * r3.z;
  r3.z = exp2(r3.z);
  r3.z = (_VegetationParms.y) * r3.z;
  r3.y = r3.y ? r3.z : (_VegetationParms.y);
  r3.z = dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.z = log2(abs(r3.z));
  r3.z = (_VegetationParms2.x) * r3.z;
  r3.z = exp2(r3.z);
  r3.y = r3.y * r3.z;
  if (r3.x != 0) {
    if (r0.z != 0) {
      r6.xy = float2(0,1000);
      r6.z = (_LocalGIIntensity);
    } else {
      r0.z = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
      if (r0.z != 0) {
        r5.w = 1;
        r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
        r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
        r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
        r7.xyzw = r5.xyzz * r5.yzzx;
        r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
        r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
        r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
        r0.z = r5.y * r5.y;
        r0.z = r5.x * r5.x + -r0.z;
        r7.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.zzz + r8.xyz;
        r4.xyz = r7.xyz + r4.xyz;
        r4.xyz = max(float3(0,0,0), r4.xyz);
        r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r4.xyz;
      }
    }
  }
  r0.z = (int)r2.z | (int)r3.x;
  o0.w = r3.x ? 3 : 1;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r2.y = (((uint)r2.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  r0.z = (int)r2.y + (int)r0.z;
  bitmask.z = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.z = (((uint)r2.x << 0) & bitmask.z) | ((uint)r0.z & ~bitmask.z);
  r0.z = (uint)r0.z;
  o1.w = 0.00392156886 * r0.z;
  r0.z = sqrt(r0.w);
  r0.z = 0.0500000007 * r0.z;
  o2.x = min(1, r0.z);
  o2.w = r2.w ? 1.00999999 : 0.670000017;
  o0.xyz = r3.xxx ? (float3(_TransmissionColor.x,_TransmissionColor.y,_TransmissionColor.z)) : r6.xyz;
  o2.z = r3.x ? r3.y : r0.y;
  r0.y = r1.x ? 0.670000 : 0;
  o3.w = r0.x ? 0 : r0.y;
  o3.xyz = r5.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o1.xyz = r1.yzw;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float3 v4 : TEXCOORD4) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,g0,g1,g2,g3);

    InputData lighting=(InputData)0;
    lighting.positionWS=v4.xyz;
    lighting.normalWS=SafeNormalize(g3.xyz*2.0-1.0);
    lighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-lighting.positionWS);
    lighting.shadowCoord=TransformWorldToShadowCoord(lighting.positionWS);
    lighting.fogCoord=ComputeFogFactor(TransformWorldToHClip(lighting.positionWS).z);
    lighting.vertexLighting=VertexLighting(lighting.positionWS,lighting.normalWS);
    lighting.bakedGI=SampleSH(lighting.normalWS);
    lighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v0.xy);
    lighting.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;
    surface.albedo=max(g1.xyz,0);
    surface.metallic=saturate(g2.z);
    surface.smoothness=saturate(g2.y);
    surface.normalTS=half3(0,0,1);
    surface.emission=g1.xyz*(20.0*g2.x)*(20.0*g2.x);
    surface.occlusion=1;
    surface.alpha=1;
    half4 color=UniversalFragmentPBR(lighting,surface);
    color.rgb=MixFog(color.rgb,lighting.fogCoord);
    return color;

}
#endif

#elif defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && defined(_WIND)

#if defined(SHADER_STAGE_VERTEX)
float4x4 unity_MatrixVP;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _StringMode;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o4.xyz = r0.xyz;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r0.y = sqrt(r0.x);
  r0.x = 1;
  r0.zw = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r0.xy = r0.zw * r0.xy;
  r1.x = cmp(0.5 < (_StringMode));
  o1.xy = r1.xx ? r0.xy : r0.zw;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o3.xyz = r0.xyz * r0.www;
  o3.w = (unity_WorldTransformParams.w) * v2.w;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"


float4 _AvatarPosition0;
float4 _SceneSampleTextureBias;
float4x4 _GlobalTimeParamsB;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;







float _SelectivePlantDither;
float2 _UVAnimSpeed;
float4 _BaseColor;
float4 _EmissionColor;
float _ContactShadowOff;
float4 _VegetationParms;
float3 _TransmissionColor;
float4 _VegetationParms2;
float _Metallic;
float _Smoothness;
float _BumpScale;
float _SpecialPPSMark;
float _DisableGlobalEmissionIntensity;
float _Cutoff;
float _LocalGIIntensity;
float _RTXDisableSpecTrace;
float _RTXMirrorReflection;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((_SelectivePlantDither) < 0.5);
  r0.y = cmp((_AvatarPosition0.w) < 0.5);
  r0.x = (int)r0.y | (int)r0.x;
  r0.y = ~(int)r0.x;
  r0.zw = -(float2(_AvatarPosition0.x,_AvatarPosition0.z)) + v4.xz;
  r0.z = dot(r0.zw, r0.zw);
  r0.z = sqrt(r0.z);
  r0.z = 0.5 * r0.z;
  r0.z = min(1, r0.z);
  r0.w = r0.z * -2 + 3;
  r0.z = r0.z * r0.z;
  r1.x = r0.w * r0.z;
  r1.x = cmp(r1.x < 0.999989986);
  r0.y = r0.y ? r1.x : 0;
  r1.yz = floor(v0.xy);
  r1.y = dot(r1.yz, float2(0.0671105608,0.00583714992));
  r1.y = frac(r1.y);
  r1.y = 52.9829178 * r1.y;
  r1.y = frac(r1.y);
  r1.y = max(9.99999975e-06, r1.y);
  r0.z = r0.w * r0.z + -r1.y;
  r0.z = cmp(r0.z < 0);
  r0.y = r0.y ? r0.z : 0;
  if (r0.y != 0) discard;
  r0.yz = (float2(_UVAnimSpeed.x,_UVAnimSpeed.y)) * (float2(_GlobalTimeParamsB[1][0],_GlobalTimeParamsB[1][0])) + v1.xy;
  r1.yzw = _BumpMap.SampleBias(sampler_BumpMap, r0.yz, (_SceneSampleTextureBias.z)).xyw;
  r1.y = r1.w * r1.y;
  r1.yz = r1.yz * float2(2,2) + float2(-1,-1);
  r1.yz = (float2(_BumpScale,_BumpScale)) * r1.yz;
  r0.w = dot(r1.yz, r1.yz);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r2.xyzw = _BaseMap.SampleBias(sampler_BaseMap, r0.yz, (_SceneSampleTextureBias.y)).xyzw;
  r3.xyz = _MetallicGlossMap.SampleBias(sampler_MetallicGlossMap, r0.yz, (_SceneSampleTextureBias.w)).xyz;
  r4.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r2.xyz;
  r0.y = r2.w * (_BaseColor.w) + -(_Cutoff);
  r0.y = cmp(r0.y < 0);
  if (r0.y != 0) discard;
  r0.y = (_Metallic) * r3.x;
  r0.z = saturate(1 + -r3.y);
  r0.z = min(0.99000001, r0.z);
  o2.y = (_Smoothness) * r0.z;
  r3.xyw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r4.xyz;
  r5.xyz = v3.yzx * v2.zxy;
  r5.xyz = v2.yzx * v3.zxy + -r5.xyz;
  r5.xyz = v3.www * r5.xyz;
  r5.xyz = r5.xyz * r1.zzz;
  r1.yzw = r1.yyy * v3.xyz + r5.xyz;
  r1.yzw = r0.www * v2.xyz + r1.yzw;
  r0.z = dot(r1.yzw, r1.yzw);
  r0.z = rsqrt(r0.z);
  r5.xyz = r1.yzw * r0.zzz;
  r0.z = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.z != 0) {
    r6.xy = float2(0,1000);
    r6.z = (_LocalGIIntensity);
  } else {
    r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r0.w != 0) {
      r7.xyz = v2.xyz;
      r7.w = 1;
      r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r7.xyzw);
      r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r7.xyzw);
      r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r7.xyzw);
      r7.xyzw = v2.xyzz * v2.yzzx;
      r9.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
      r9.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
      r9.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
      r0.w = v2.y * v2.y;
      r0.w = v2.x * v2.x + -r0.w;
      r1.yzw = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r9.xyz;
      r1.yzw = r8.xyz + r1.yzw;
      r1.yzw = max(float3(0,0,0), r1.yzw);
      r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r1.yzw;
    } else {
      r6.xyz = float3(0,0,0);
    }
  }
  r0.w = max(r3.x, r3.y);
  r0.w = max(r0.w, r3.w);
  r1.y = r3.z * r0.w;
  r1.z = cmp(0 < r0.w);
  r0.w = max(9.99999975e-05, r0.w);
  r3.xyz = r3.xyw / r0.www;
  r3.xyz = r1.zzz ? r3.xyz : 0;
  r0.w = cmp(0.5 >= (_DisableGlobalEmissionIntensity));
  r1.z = (_SceneWeatherParamsPart3[2][2]) * r1.y;
  r0.w = r0.w ? r1.z : r1.y;
  r1.y = saturate(r0.w);
  r2.xyz = -r2.xyz * (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) + r3.xyz;
  r1.yzw = r1.yyy * r2.xyz + r4.xyz;
  r2.x = cmp(0.5 < (_ContactShadowOff));
  r2.yz = cmp(float2(0.5,0.5) < (float2(_RTXMirrorReflection,_RTXDisableSpecTrace)));
  r2.w = cmp(0.5 < (_SpecialPPSMark));
  r3.xy = cmp(float2(0.5,0.5) < (float2(_VegetationParms.x,_VegetationParms.z)));
  r3.z = log2(r1.z);
  r3.z = (_VegetationParms.w) * r3.z;
  r3.z = exp2(r3.z);
  r3.z = (_VegetationParms.y) * r3.z;
  r3.y = r3.y ? r3.z : (_VegetationParms.y);
  r3.z = dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.z = log2(abs(r3.z));
  r3.z = (_VegetationParms2.x) * r3.z;
  r3.z = exp2(r3.z);
  r3.y = r3.y * r3.z;
  if (r3.x != 0) {
    if (r0.z != 0) {
      r6.xy = float2(0,1000);
      r6.z = (_LocalGIIntensity);
    } else {
      r0.z = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
      if (r0.z != 0) {
        r5.w = 1;
        r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
        r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
        r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
        r7.xyzw = r5.xyzz * r5.yzzx;
        r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
        r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
        r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
        r0.z = r5.y * r5.y;
        r0.z = r5.x * r5.x + -r0.z;
        r7.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.zzz + r8.xyz;
        r4.xyz = r7.xyz + r4.xyz;
        r4.xyz = max(float3(0,0,0), r4.xyz);
        r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r4.xyz;
      }
    }
  }
  r0.z = (int)r2.z | (int)r3.x;
  o0.w = r3.x ? 3 : 1;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r2.y = (((uint)r2.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  r0.z = (int)r2.y + (int)r0.z;
  bitmask.z = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.z = (((uint)r2.x << 0) & bitmask.z) | ((uint)r0.z & ~bitmask.z);
  r0.z = (uint)r0.z;
  o1.w = 0.00392156886 * r0.z;
  r0.z = sqrt(r0.w);
  r0.z = 0.0500000007 * r0.z;
  o2.x = min(1, r0.z);
  o2.w = r2.w ? 1.00999999 : 0.670000017;
  o0.xyz = r3.xxx ? (float3(_TransmissionColor.x,_TransmissionColor.y,_TransmissionColor.z)) : r6.xyz;
  o2.z = r3.x ? r3.y : r0.y;
  r0.y = r1.x ? 0.670000 : 0;
  o3.w = r0.x ? 0 : r0.y;
  o3.xyz = r5.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o1.xyz = r1.yzw;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float3 v4 : TEXCOORD4) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,g0,g1,g2,g3);

    InputData lighting=(InputData)0;
    lighting.positionWS=v4.xyz;
    lighting.normalWS=SafeNormalize(g3.xyz*2.0-1.0);
    lighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-lighting.positionWS);
    lighting.shadowCoord=TransformWorldToShadowCoord(lighting.positionWS);
    lighting.fogCoord=ComputeFogFactor(TransformWorldToHClip(lighting.positionWS).z);
    lighting.vertexLighting=VertexLighting(lighting.positionWS,lighting.normalWS);
    lighting.bakedGI=SampleSH(lighting.normalWS);
    lighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v0.xy);
    lighting.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;
    surface.albedo=max(g1.xyz,0);
    surface.metallic=saturate(g2.z);
    surface.smoothness=saturate(g2.y);
    surface.normalTS=half3(0,0,1);
    surface.emission=g1.xyz*(20.0*g2.x)*(20.0*g2.x);
    surface.occlusion=1;
    surface.alpha=1;
    half4 color=UniversalFragmentPBR(lighting,surface);
    color.rgb=MixFog(color.rgb,lighting.fogCoord);
    return color;

}
#endif

#else
// Unrecovered combination: explicit base-program fallback.

#if defined(SHADER_STAGE_VERTEX)
float4x4 unity_MatrixVP;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _StringMode;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o4.xyz = r0.xyz;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r0.y = sqrt(r0.x);
  r0.x = 1;
  r0.zw = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r0.xy = r0.zw * r0.xy;
  r1.x = cmp(0.5 < (_StringMode));
  o1.xy = r1.xx ? r0.xy : r0.zw;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o3.xyz = r0.xyz * r0.www;
  o3.w = (unity_WorldTransformParams.w) * v2.w;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"


float4 _AvatarPosition0;
float4 _SceneSampleTextureBias;
float4x4 _GlobalTimeParamsB;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;







float _SelectivePlantDither;
float2 _UVAnimSpeed;
float4 _BaseColor;
float4 _EmissionColor;
float _ContactShadowOff;
float4 _VegetationParms;
float3 _TransmissionColor;
float4 _VegetationParms2;
float _Metallic;
float _Smoothness;
float _BumpScale;
float _SpecialPPSMark;
float _DisableGlobalEmissionIntensity;
float _LocalGIIntensity;
float _RTXDisableSpecTrace;
float _RTXMirrorReflection;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((_SelectivePlantDither) < 0.5);
  r0.y = cmp((_AvatarPosition0.w) < 0.5);
  r0.x = (int)r0.y | (int)r0.x;
  r0.y = ~(int)r0.x;
  r0.zw = -(float2(_AvatarPosition0.x,_AvatarPosition0.z)) + v4.xz;
  r0.z = dot(r0.zw, r0.zw);
  r0.z = sqrt(r0.z);
  r0.z = 0.5 * r0.z;
  r0.z = min(1, r0.z);
  r0.w = r0.z * -2 + 3;
  r0.z = r0.z * r0.z;
  r1.x = r0.w * r0.z;
  r1.x = cmp(r1.x < 0.999989986);
  r0.y = r0.y ? r1.x : 0;
  r1.yz = floor(v0.xy);
  r1.y = dot(r1.yz, float2(0.0671105608,0.00583714992));
  r1.y = frac(r1.y);
  r1.y = 52.9829178 * r1.y;
  r1.y = frac(r1.y);
  r1.y = max(9.99999975e-06, r1.y);
  r0.z = r0.w * r0.z + -r1.y;
  r0.z = cmp(r0.z < 0);
  r0.y = r0.y ? r0.z : 0;
  if (r0.y != 0) discard;
  r0.yz = (float2(_UVAnimSpeed.x,_UVAnimSpeed.y)) * (float2(_GlobalTimeParamsB[1][0],_GlobalTimeParamsB[1][0])) + v1.xy;
  r1.yzw = _BumpMap.SampleBias(sampler_BumpMap, r0.yz, (_SceneSampleTextureBias.z)).xyw;
  r1.y = r1.w * r1.y;
  r1.yz = r1.yz * float2(2,2) + float2(-1,-1);
  r1.yz = (float2(_BumpScale,_BumpScale)) * r1.yz;
  r0.w = dot(r1.yz, r1.yz);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r2.xyz = _BaseMap.SampleBias(sampler_BaseMap, r0.yz, (_SceneSampleTextureBias.y)).xyz;
  r3.xyz = _MetallicGlossMap.SampleBias(sampler_MetallicGlossMap, r0.yz, (_SceneSampleTextureBias.w)).xyz;
  r4.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r2.xyz;
  r0.y = (_Metallic) * r3.x;
  r0.z = saturate(1 + -r3.y);
  r0.z = min(0.99000001, r0.z);
  o2.y = (_Smoothness) * r0.z;
  r3.xyw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r4.xyz;
  r5.xyz = v3.yzx * v2.zxy;
  r5.xyz = v2.yzx * v3.zxy + -r5.xyz;
  r5.xyz = v3.www * r5.xyz;
  r5.xyz = r5.xyz * r1.zzz;
  r1.yzw = r1.yyy * v3.xyz + r5.xyz;
  r1.yzw = r0.www * v2.xyz + r1.yzw;
  r0.z = dot(r1.yzw, r1.yzw);
  r0.z = rsqrt(r0.z);
  r5.xyz = r1.yzw * r0.zzz;
  r0.z = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.z != 0) {
    r6.xy = float2(0,1000);
    r6.z = (_LocalGIIntensity);
  } else {
    r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r0.w != 0) {
      r7.xyz = v2.xyz;
      r7.w = 1;
      r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r7.xyzw);
      r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r7.xyzw);
      r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r7.xyzw);
      r7.xyzw = v2.xyzz * v2.yzzx;
      r9.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
      r9.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
      r9.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
      r0.w = v2.y * v2.y;
      r0.w = v2.x * v2.x + -r0.w;
      r1.yzw = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r9.xyz;
      r1.yzw = r8.xyz + r1.yzw;
      r1.yzw = max(float3(0,0,0), r1.yzw);
      r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r1.yzw;
    } else {
      r6.xyz = float3(0,0,0);
    }
  }
  r0.w = max(r3.x, r3.y);
  r0.w = max(r0.w, r3.w);
  r1.y = r3.z * r0.w;
  r1.z = cmp(0 < r0.w);
  r0.w = max(9.99999975e-05, r0.w);
  r3.xyz = r3.xyw / r0.www;
  r3.xyz = r1.zzz ? r3.xyz : 0;
  r0.w = cmp(0.5 >= (_DisableGlobalEmissionIntensity));
  r1.z = (_SceneWeatherParamsPart3[2][2]) * r1.y;
  r0.w = r0.w ? r1.z : r1.y;
  r1.y = saturate(r0.w);
  r2.xyz = -r2.xyz * (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) + r3.xyz;
  r1.yzw = r1.yyy * r2.xyz + r4.xyz;
  r2.x = cmp(0.5 < (_ContactShadowOff));
  r2.yz = cmp(float2(0.5,0.5) < (float2(_RTXMirrorReflection,_RTXDisableSpecTrace)));
  r2.w = cmp(0.5 < (_SpecialPPSMark));
  r3.xy = cmp(float2(0.5,0.5) < (float2(_VegetationParms.x,_VegetationParms.z)));
  r3.z = log2(r1.z);
  r3.z = (_VegetationParms.w) * r3.z;
  r3.z = exp2(r3.z);
  r3.z = (_VegetationParms.y) * r3.z;
  r3.y = r3.y ? r3.z : (_VegetationParms.y);
  r3.z = dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.z = log2(abs(r3.z));
  r3.z = (_VegetationParms2.x) * r3.z;
  r3.z = exp2(r3.z);
  r3.y = r3.y * r3.z;
  if (r3.x != 0) {
    if (r0.z != 0) {
      r6.xy = float2(0,1000);
      r6.z = (_LocalGIIntensity);
    } else {
      r0.z = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
      if (r0.z != 0) {
        r5.w = 1;
        r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
        r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
        r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
        r7.xyzw = r5.xyzz * r5.yzzx;
        r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r7.xyzw);
        r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r7.xyzw);
        r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r7.xyzw);
        r0.z = r5.y * r5.y;
        r0.z = r5.x * r5.x + -r0.z;
        r7.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.zzz + r8.xyz;
        r4.xyz = r7.xyz + r4.xyz;
        r4.xyz = max(float3(0,0,0), r4.xyz);
        r6.xyz = (float3(_LocalGIIntensity,_LocalGIIntensity,_LocalGIIntensity)) * r4.xyz;
      }
    }
  }
  r0.z = (int)r2.z | (int)r3.x;
  o0.w = r3.x ? 3 : 1;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r2.y = (((uint)r2.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  r0.z = (int)r2.y + (int)r0.z;
  bitmask.z = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.z = (((uint)r2.x << 0) & bitmask.z) | ((uint)r0.z & ~bitmask.z);
  r0.z = (uint)r0.z;
  o1.w = 0.00392156886 * r0.z;
  r0.z = sqrt(r0.w);
  r0.z = 0.0500000007 * r0.z;
  o2.x = min(1, r0.z);
  o2.w = r2.w ? 1.00999999 : 0.670000017;
  o0.xyz = r3.xxx ? (float3(_TransmissionColor.x,_TransmissionColor.y,_TransmissionColor.z)) : r6.xyz;
  o2.z = r3.x ? r3.y : r0.y;
  r0.y = r1.x ? 0.670000 : 0;
  o3.w = r0.x ? 0 : r0.y;
  o3.xyz = r5.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o1.xyz = r1.yzw;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float3 v4 : TEXCOORD4) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,g0,g1,g2,g3);

    InputData lighting=(InputData)0;
    lighting.positionWS=v4.xyz;
    lighting.normalWS=SafeNormalize(g3.xyz*2.0-1.0);
    lighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-lighting.positionWS);
    lighting.shadowCoord=TransformWorldToShadowCoord(lighting.positionWS);
    lighting.fogCoord=ComputeFogFactor(TransformWorldToHClip(lighting.positionWS).z);
    lighting.vertexLighting=VertexLighting(lighting.positionWS,lighting.normalWS);
    lighting.bakedGI=SampleSH(lighting.normalWS);
    lighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v0.xy);
    lighting.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;
    surface.albedo=max(g1.xyz,0);
    surface.metallic=saturate(g2.z);
    surface.smoothness=saturate(g2.y);
    surface.normalTS=half3(0,0,1);
    surface.emission=g1.xyz*(20.0*g2.x)*(20.0*g2.x);
    surface.occlusion=1;
    surface.alpha=1;
    half4 color=UniversalFragmentPBR(lighting,surface);
    color.rgb=MixFog(color.rgb,lighting.fogCoord);
    return color;

}
#endif

#endif
ENDHLSL
}
Pass {
Name "ShadowCaster"
Tags { "LightMode"="ShadowCaster" }
Cull [_Cull]
ZTest LEqual
ZWrite On
ZClip On
Blend One Zero, One Zero
BlendOp Add, Add
ColorMask 0
AlphaToMask Off
Offset 0, 0
HLSLPROGRAM
#pragma target 5.0
#pragma vertex RecoveredMain
#pragma fragment RecoveredMain
#pragma shader_feature_local _ _ALPHATEST_ON
#pragma shader_feature_local _ _BUILDING_BOTTOM_LIGHT
#pragma shader_feature_local _ _PARALLAXMAP
#pragma shader_feature_local _ _SCREEN_MAP
#pragma shader_feature_local _ _WIND
#if !defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && !defined(_WIND)
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 _BaseMap_ST;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float2 o1 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyz = (float3(_LightDirection.x,_LightDirection.y,_LightDirection.z)) * (float3(_ShadowBias.x,_ShadowBias.x,_ShadowBias.x)) + r0.xyz;
  r0.w = cmp((_ShadowPancaking) == 1.000000);
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = min(r1.z, r1.w);
  o0.z = r0.w ? r0.x : r1.z;
  o0.xyw = r1.xyw;
  o1.xy = v1.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  return;
}
#else

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

#elif defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && !defined(_WIND)
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 _BaseMap_ST;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float2 o1 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyz = (float3(_LightDirection.x,_LightDirection.y,_LightDirection.z)) * (float3(_ShadowBias.x,_ShadowBias.x,_ShadowBias.x)) + r0.xyz;
  r0.w = cmp((_ShadowPancaking) == 1.000000);
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = min(r1.z, r1.w);
  o0.z = r0.w ? r0.x : r1.z;
  o0.xyw = r1.xyw;
  o1.xy = v1.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  return;
}
#else
float4 _SceneSampleTextureBias;
float4 _BaseColor;
float _Cutoff;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _BaseMap;

SamplerState sampler_BaseMap;








// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = _BaseMap.SampleBias(sampler_BaseMap, v1.xy, (_SceneSampleTextureBias.y)).w;
  r0.x = r0.x * (_BaseColor.w) + -(_Cutoff);
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

#elif !defined(_ALPHATEST_ON) && defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && !defined(_WIND)
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 _BaseMap_ST;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float2 o1 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyz = (float3(_LightDirection.x,_LightDirection.y,_LightDirection.z)) * (float3(_ShadowBias.x,_ShadowBias.x,_ShadowBias.x)) + r0.xyz;
  r0.w = cmp((_ShadowPancaking) == 1.000000);
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = min(r1.z, r1.w);
  o0.z = r0.w ? r0.x : r1.z;
  o0.xyw = r1.xyw;
  o1.xy = v1.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  return;
}
#else

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

#elif !defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && !defined(_WIND)
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 _BaseMap_ST;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float2 o1 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyz = (float3(_LightDirection.x,_LightDirection.y,_LightDirection.z)) * (float3(_ShadowBias.x,_ShadowBias.x,_ShadowBias.x)) + r0.xyz;
  r0.w = cmp((_ShadowPancaking) == 1.000000);
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = min(r1.z, r1.w);
  o0.z = r0.w ? r0.x : r1.z;
  o0.xyw = r1.xyw;
  o1.xy = v1.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  return;
}
#else

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

#elif !defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && defined(_SCREEN_MAP) && !defined(_WIND)
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 _BaseMap_ST;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float2 o1 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyz = (float3(_LightDirection.x,_LightDirection.y,_LightDirection.z)) * (float3(_ShadowBias.x,_ShadowBias.x,_ShadowBias.x)) + r0.xyz;
  r0.w = cmp((_ShadowPancaking) == 1.000000);
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = min(r1.z, r1.w);
  o0.z = r0.w ? r0.x : r1.z;
  o0.xyw = r1.xyw;
  o1.xy = v1.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  return;
}
#else

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

#elif !defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && defined(_WIND)
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 _BaseMap_ST;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float2 o1 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyz = (float3(_LightDirection.x,_LightDirection.y,_LightDirection.z)) * (float3(_ShadowBias.x,_ShadowBias.x,_ShadowBias.x)) + r0.xyz;
  r0.w = cmp((_ShadowPancaking) == 1.000000);
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = min(r1.z, r1.w);
  o0.z = r0.w ? r0.x : r1.z;
  o0.xyw = r1.xyw;
  o1.xy = v1.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  return;
}
#else

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

#elif defined(_ALPHATEST_ON) && !defined(_BUILDING_BOTTOM_LIGHT) && !defined(_PARALLAXMAP) && !defined(_SCREEN_MAP) && defined(_WIND)
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 _BaseMap_ST;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float2 o1 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyz = (float3(_LightDirection.x,_LightDirection.y,_LightDirection.z)) * (float3(_ShadowBias.x,_ShadowBias.x,_ShadowBias.x)) + r0.xyz;
  r0.w = cmp((_ShadowPancaking) == 1.000000);
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = min(r1.z, r1.w);
  o0.z = r0.w ? r0.x : r1.z;
  o0.xyw = r1.xyw;
  o1.xy = v1.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  return;
}
#else
float4 _SceneSampleTextureBias;
float4 _BaseColor;
float _Cutoff;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _BaseMap;

SamplerState sampler_BaseMap;








// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = _BaseMap.SampleBias(sampler_BaseMap, v1.xy, (_SceneSampleTextureBias.y)).w;
  r0.x = r0.x * (_BaseColor.w) + -(_Cutoff);
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

#else
// Unrecovered combination: explicit base-program fallback.
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 _BaseMap_ST;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float2 o1 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyz = (float3(_LightDirection.x,_LightDirection.y,_LightDirection.z)) * (float3(_ShadowBias.x,_ShadowBias.x,_ShadowBias.x)) + r0.xyz;
  r0.w = cmp((_ShadowPancaking) == 1.000000);
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.x = min(r1.z, r1.w);
  o0.z = r0.w ? r0.x : r1.z;
  o0.xyw = r1.xyw;
  o1.xy = v1.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  return;
}
#else

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

#endif
ENDHLSL
}
}
Fallback Off
}