Shader "ZZZ/Scene/TransparentLit_V2" {
Properties {
_GroupSurfaceInput ("Surface Input@表面属性", Float) = 0
_BaseMap ("Albedo@基础颜色贴图", 2D) = "white" {}
_BaseColor ("Base Color", Color) = (1,1,1,1)
_MetallicGlossMap ("Mask Map@遮罩贴图#G：粗糙度", 2D) = "red" {}
_Smoothness ("Smoothness@光滑度", Range(0,1)) = 0.5
_BumpMap ("Normal Map@法线贴图", 2D) = "bump" {}
_SpecularColor ("Specular Color@高光颜色", Color) = (0.2,0.2,0.2,1)
_TransparentAffectAllColor ("透明度额外影响反射#用于透明度淡出", Float) = 0
_FalloffOpacityIntensity ("Falloff Opacity Intensity@视角不透明度衰减强度", Range(-1,2)) = 0.5
_PowerFalloffOpacity ("Falloff Opacity Power@视角不透明度衰减系数", Range(0,2)) = 1
_Intensity ("Intensity@不透明度强度", Range(0,1)) = 0.5
_Invert ("Invert@反转不透明度", Float) = 0
_EnableTransparentMask ("使用透明遮罩（CG Only）", Float) = 0
_TransparentMask ("透明遮罩贴图", 2D) = "black" {}
_GroupReflection ("Reflection@反射", Float) = 0
_UseCustomReflection ("使用自定义的反射球", Float) = 0
_ReflectionCube ("反射球", Cube) = "white" {}
_Rotation ("反射球角度Y", Range(0,6.28)) = 0
_RotationX ("反射球角度X", Range(0,6.28)) = 0
_ReflectionIntensity ("环境反射强度", Range(0.2,3)) = 1
_MaterialIOR ("材质折射系数", Range(1,3)) = 1.5
_FresnelStrength ("菲涅尔反射强度", Range(0,16)) = 0.2
_UseCubemap ("菲涅尔反射使用反射球的颜色", Float) = 1
_ColorFresnel ("菲涅尔反射颜色", Color) = (1,1,1,1)
_PowerFresnel ("菲涅尔反射系数Power", Range(0.5,20)) = 1
_RTXFresnelPowerScale ("RTX 额外菲涅尔反射power缩放", Range(0,4)) = 1
_RTXFresnelStrengthScale ("RTX 额外菲涅尔反射强度缩放", Range(0,1)) = 0
_GroupRefraction ("Refraction@折射与毛玻璃", Float) = 0
_RefractionColor ("折射颜色:rgb 亮度:a", Color) = (1,1,1,0.5)
_RefractionIntensity ("折射系数", Range(-0.2,0.2)) = 0
_BlurIntensity ("毛玻璃强度", Range(0,1)) = 0
_BlurAfterChar ("毛玻璃模糊剔除角色", Float) = 0
_BlurAffectBySmoothness ("毛玻璃强度受材质的光滑度影响", Range(0,1)) = 1
_BlurSpecialDisable ("Blur Special Disable@毛玻璃特殊禁用参数", Vector) = (0,0,0,0)
_EnableStylishSpecular ("Stylish Specular@风格化高光", Float) = 0
_StylishSpecularRamp ("风格化高光贴图", 2D) = "black" {}
_StylishSpecularColor ("风格化高光颜色", Color) = (1,1,1,1)
_StylishSpecularRange ("风格化高光范围#xy：范围；z：分布", Vector) = (0.6,1,1,0)
_StylishSpecularDir ("风格化高光方向（模型空间）", Vector) = (1,1,0,0)
_GroupEffect ("Effect@粒子、溶解与遮罩", Float) = 0
_UsedByParticle ("用于粒子特效", Float) = 0
_IgnoreSceneLut ("忽略场景调色后处理", Float) = 0
_UseDissolveTex ("溶解效果开关", Float) = 0
_DissolveTex ("溶解贴图", 2D) = "white" {}
_DissolveChannel ("溶解贴图通道", Float) = 0
_SoftEdge ("Soft Edge@溶解软边", Float) = 0
_SoftRange ("Soft Range@软边范围", Range(0,1)) = 0
_SoftEdgeUsingOldFunction ("使用旧版溶解方法", Float) = 0
_UsingNonPSR ("用于非粒子系统Renderer#粒子系统使用CustomData1.z控制溶解进度", Float) = 0
_DissolveProgress ("Dissolve Progress@溶解进度", Range(0,1)) = 0
_CustomDataColor ("Custom Data Color@自定义数据颜色", Color) = (1,1,1,1)
_UseMaskTex ("Use Mask@使用遮罩", Float) = 0
_MaskTex ("Mask Texture@遮罩贴图", 2D) = "white" {}
_MaskChannelMapping ("Mask Channel@遮罩通道", Float) = 0
_MaskTexUVSpeed ("Mask Tex UV Speed@遮罩UV速度", Vector) = (0,0,0,0)
_SecondaryEmission ("(CG Only)次级发光", Float) = 0
_SecondaryEmissionTex ("(CG Only)次级发光纹理", 2D) = "white" {}
_SecondaryEmissionColor ("(CG Only)Emission Color", Color) = (1,1,1,1)
_SecondaryEmissionUseUV3 ("(CG Only)次级发光使用3U", Float) = 0
_SecondaryEmissionTexSpeed ("(CG Only)流动速度", Vector) = (0,0,0,0)
_SecondaryEmissionChannel ("(CG Only)发光通道", Float) = 0
_MultiplyAlbedo ("(CG Only)叠加基础色纹理", Float) = 1
_SecondaryEmissionMaskTex ("(CG Only)遮罩贴图", 2D) = "white" {}
_SecondaryEmissionMaskChannel ("(CG Only)遮罩通道", Float) = 0
_SecondaryEmissionMaskUseUV3 ("(CG Only)Mask图使用3U", Float) = 0
_SecondaryEmissionMaskFlow ("(CG Only)遮罩流动", Float) = 1
_VertexAnimation ("Vertex Animation@顶点动画", Float) = 0
_VertexPositionTex ("Vertex Position@顶点位置贴图", 2D) = "black" {}
_VertexNormalTex ("Vertex Normal@顶点法线贴图", 2D) = "bump" {}
_CurrentFrame ("Current Frame@当前帧", Range(0,255)) = 0
_Frames ("Frames@总帧数", Range(1,256)) = 24
_RigidAnimation ("Rigid Animation@刚体动画", Float) = 0
_PositionTexture ("Position Texture@位置贴图", 2D) = "linearGray" {}
_RotationTexture ("Rotation Texture@旋转贴图", 2D) = "black" {}
_BoundaryMin ("Boundary Min@边界最小值", Vector) = (-1,-1,-1,1)
_BoundaryMax ("Boundary Max@边界最大值", Vector) = (1,1,1,1)
_Frame ("Frame@当前帧", Range(0,256)) = 0
_WrapMode ("Wrap Mode@循环模式", Float) = 0
_TentacleVertexAnim ("(CG Only)触手类型顶点动画", Float) = 0
_TentacleAnimNoiseTex ("(CG Only)触手噪声纹理", 2D) = "black" {}
_TentacleNoiseTiling ("(CG Only)噪声平铺", Vector) = (1,1,0,0)
_TentacleNoiseSpeed ("(CG Only)噪声速度", Vector) = (0.1,0.1,0,0)
_TentacleAnimVerticalStrength ("(CG Only)噪声垂直强度", Range(0,200)) = 5
_TentacleAnimHorizontalStrength ("(CG Only)噪声水平强度", Range(0,200)) = 2
_GroupRenderState ("Render State@渲染状态", Float) = 0
_TransZWrite ("ZWrite@深度写入", Float) = 0
_TransZTest ("ZTest@深度测试", Float) = 4
_GlassZOffsetFactor ("Glass Z Offset Factor@深度偏移", Range(-100,100)) = 0
_HighShadingRate ("全分辨率渲染", Float) = 0
_UsedByUIPage ("用于3DUI界面", Float) = 0
_KeepBackgroundAlpha ("不写入Alpha值", Float) = 0
_UseCustomLighting ("使用CustomLighting（程序设置）", Float) = 0
_UseMirrorReflection ("开启镜面反射", Float) = 0
_MirrorPos ("镜像", Float) = 0
_IsMirrorUp ("镜像裁剪类型", Float) = 1
_Dither ("Dither", Float) = 0
_DitherAlpha ("Dither Alpha", Range(0,1)) = 1
_DitherAlpha2 ("Dither Alpha 2", Range(0,1)) = 1
_DitherFromCameraOn ("按照离相机距离进行局部dither", Float) = 0
_DitherFromCamera ("Dither消失距离（离相机）", Range(0,3)) = 1
_RcpDitherFadeLength ("Dither过渡距离软硬参数", Range(0.0001,100)) = 1
_AlphaFade ("Alpha Fade", Range(0,10)) = 1
_OpaquenessFadeByScript ("Opaqueness Fade By Script", Range(0,1)) = 1
_DisableDirectionalLight ("Disable Directional Light@ 禁用平行光计算(室内物体可用)", Float) = 0
_ForceDoubleSideGI ("烘焙时开启双面GI", Float) = 0
_GroupRTX ("RTX", Float) = 0
_DisableForwardGeometryPass ("禁用ForwardGeometryPass", Float) = 0
_ForceRTXTransparent ("整块模型标记为透明物体", Float) = 0
_InteriorIntensityForRTX ("内部亮度系数（RTX）", Range(0,1)) = 1
_RTXReflectionParams ("RTX系数", Vector) = (0.04,0,1,1)
_GroupScreenMap ("Screen Map@屏幕效果", Float) = 0
_ScreenMap ("屏幕纹理", 2D) = "black" {}
_ScreenColor ("屏幕颜色", Color) = (1,1,1,1)
_TransSrcBlend ("Src Blend", Float) = 1
_TransDstBlend ("Dst Blend", Float) = 5
_TransAlphaSrcBlend ("Alpha Src Blend", Float) = 1
_TransAlphaDstBlend ("Alpha Dst Blend", Float) = 5
_MainTex ("BaseMap", 2D) = "white" {}
_DepthFog ("Depth Fog@深度雾效", Float) = 0
_DepthFogColor ("Depth Fog Color@深度雾颜色", Color) = (0,0.5,0.7,1)
_DepthFogDistance ("Depth Fog Distance@深度雾距离", Range(0.01,100)) = 10
_GroupShadow ("Shadow@阴影与投影", Float) = 0
_ReceiveShadowOff ("不接受阴影", Float) = 0
_DitherShadowIntensity ("阴影透明度（Dither）#大于0.01时启用ShadowCaster", Range(0,1)) = 0
_ShadowAlphaClip ("投影启用AlphaTest", Float) = 0
_Cutoff ("Alpha Clipping", Range(0,1)) = 1
_InteriorIntensityOn ("内部亮度（移动端表现不一致）", Float) = 0
_InteriorIntensity ("内部亮度", Range(0.1,10)) = 1
_InteriorIntensityForMobileUI ("移动端UI界面内部亮度", Range(0.1,10)) = 0
}
SubShader {
Tags { "IGNOREPROJECTOR"="true" "QUEUE"="Transparent" "RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" }
LOD 300
Pass {
Name "RecoveredForward"
Tags { "LightMode"="UniversalForward" }
Cull Back
ZTest LEqual
ZWrite [_TransZWrite]
ZClip On
Blend [_TransSrcBlend] [_TransDstBlend], [_TransAlphaSrcBlend] [_TransAlphaDstBlend]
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
#pragma shader_feature_local _ BLUR_BACKGROUND_COLOR
#pragma shader_feature_local _ INTERIOR_INTENSITY_ON

#if defined(SHADER_STAGE_VERTEX)
float4x4 glstate_matrix_projection;
float4x4 unity_MatrixV;
float4 unity_WorldTransformParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _BaseMap_ST;
float _TransZOffset;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float2 v4 : TEXCOORD1,
  out float4 o0 : TEXCOORD0,
  out float4 o1 : TEXCOORD1,
  out float4 o2 : TEXCOORD2,
  out float4 o3 : TEXCOORD3,
  out float4 o4 : TEXCOORD4,
  out float3 o5 : TEXCOORD5,
  out float4 o6 : SV_POSITION0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  o0.zw = v3.xy;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r1.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.yzx * r0.zxy;
  r0.xyz = r0.yzx * r1.zxy + -r2.xyz;
  o3.xyz = r1.xyz;
  r0.w = (unity_WorldTransformParams.w) * v2.w;
  o2.xyz = r0.xyz * r0.www;
  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  o4.xyz = r0.xyz;
  o5.xyz = float3(0,0,0);
  r1.xyz = (float3(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1])) * r0.yyy;
  r0.xyw = (float3(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0])) * r0.xxx + r1.xyz;
  r0.xyz = (float3(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2])) * r0.zzz + r0.xyw;
  r0.xyz = (float3(unity_MatrixV[0][3],unity_MatrixV[1][3],unity_MatrixV[2][3])) + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r0.xyz = r1.xyz * (float3(_TransZOffset,_TransZOffset,_TransZOffset)) + r0.xyz;
  r1.x = (glstate_matrix_projection[2][0]);
  r1.y = (glstate_matrix_projection[2][1]);
  r1.z = (glstate_matrix_projection[2][2]);
  r1.w = (glstate_matrix_projection[2][3]);
  r0.w = 1;
  o6.z = dot(r1.xyzw, r0.xyzw);
  r1.x = (glstate_matrix_projection[0][0]);
  r1.y = (glstate_matrix_projection[0][2]);
  r1.z = (glstate_matrix_projection[0][3]);
  o6.x = dot(r1.xyz, r0.xzw);
  r1.x = (glstate_matrix_projection[1][1]);
  r1.y = (glstate_matrix_projection[1][2]);
  r1.z = (glstate_matrix_projection[1][3]);
  o6.y = dot(r1.xyz, r0.yzw);
  r0.x = (glstate_matrix_projection[3][2]);
  r0.y = (glstate_matrix_projection[3][3]);
  o6.w = dot(r0.xy, r0.zw);
  return;
}
#else

float4 _GlobalSceneEffectParams;
float4 _GlobalLightParams;
float4 _GlobalLightParams2;
float3 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ZBufferParams;
float4 _MainLightPosition;
float4 _MainLightColor;
float4 _ParticleLightParams;
int _PunctualLightCount;
int _EnvLightCount;
int g_iLog2NumClusters;
int _NumTileClusteredX;
int _NumTileClusteredY;
float g_fClustBase;
float4 _SceneUserLut_Params;
float _SceneLutContribution;
float4 _ExposureParams;
float4x4 _FXCC_LutToneParams;
float4x4 _SceneWeatherParamsPart1;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart4;
float4x4 _SceneWeatherParamsPart5;
float4x4 _SceneWeatherParamsPart6;
float4x4 _SceneWeatherParamsPart7;
float4x4 _SceneFogParamsPart1;
float4x4 _SceneFogParamsPart2;
float4x4 _SceneFogParamsPart3;
float4x4 _SceneFogParamsPart4;
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float4 _BaseColor;
float4 _SpecularColor;
float _Smoothness;
float _ReflectionIntensity;
float _MaterialIOR;
float _PowerFresnel;
float3 _ColorFresnel;
float _UseCubemap;
float _FresnelStrength;
float _FalloffOpacityIntensity;
float _TransparentAffectAllColor;
float _PowerFalloffOpacity;
float _Invert;
float _Intensity;
float _OpaquenessFadeByScript;
float _AlphaFade;
float4 _CascadeShadowSplitSpheres0;
float4 _CascadeShadowSplitSpheres1;
float4 _CascadeShadowSplitSpheres2;
float4 _CascadeShadowSplitSpheres3;
float4 _CascadeShadowSplitSphereRadii;
float4 _MainLightShadowParamsNew;
float4 _MainLightShadowmapSize;
float4 _MainLightShadowNormalBias[4];
float4x4 _MainLightWorldToShadow[5];
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _BumpMap;

Texture2D<float4> _BaseMap;

Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _PreIntegratedFGD_GGXDisneyDiffuse;

TextureCubeArray<float4> _EnvCubemapTextures;

Texture2D<float4> _SceneUserLut;

struct t4_t {
  float val[13];
};
StructuredBuffer<t4_t> _EnvLightDatas;

struct t3_t {
  float val[90];
};
StructuredBuffer<t3_t> _LightDatas;

struct t2_t {
  float val[1];
};
StructuredBuffer<t2_t> g_vLayeredOffsetsBuffer;

struct t1_t {
  float val[1];
};
StructuredBuffer<t1_t> g_vLightListGlobal;

Texture2DArray<float4> _MainLightShadowmapTexture;

SamplerState sampler_BumpMap;

SamplerState sampler_BaseMap;

SamplerState sampler_MetallicGlossMap;

SamplerComparisonState sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare;

SamplerState sampler_Recovered_Trilinear_ClampU_ClampV_ClampW;

SamplerState sampler_Recovered_Linear_ClampU_ClampV_ClampW;












// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : TEXCOORD0,
  float4 v1 : TEXCOORD1,
  float4 v2 : TEXCOORD2,
  float4 v3 : TEXCOORD3,
  float4 v4 : TEXCOORD4,
  float3 v5 : TEXCOORD5,
  float4 v6 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  const float4 icb[] = { { 1.000000, 0, 0, 0},
                              { 0, 1.000000, 0, 0},
                              { 0, 0, 1.000000, 0},
                              { 0, 0, 0, 1.000000} };
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (uint2)v6.xy;
  r0.xy = (uint2)r0.xy >> int2(6,6);
  r0.z = (_ZBufferParams.z) * v6.z + (_ZBufferParams.w);
  r0.z = 1 / r0.z;
  r1.xyzw = _BaseMap.Sample(sampler_BaseMap, v0.xy).xyzw;
  r2.xyzw = (float4(_BaseColor.w,_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r1.wxyz;
  r0.w = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v0.xy).y;
  r0.w = saturate(r0.w);
  r0.w = 1.00010002 + -r0.w;
  r0.w = min(1, r0.w);
  r3.xyz = _BumpMap.Sample(sampler_BumpMap, v0.xy).xyw;
  r3.x = r3.z * r3.x;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r1.w = dot(r3.xy, r3.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r1.w = sqrt(r1.w);
  r4.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -v4.xyz;
  r3.z = dot(r4.xyz, r4.xyz);
  r3.z = sqrt(r3.z);
  r3.z = max(5.96046448e-08, r3.z);
  r4.xyz = r4.xyz / r3.zzz;
  r3.yzw = v2.xyz * r3.yyy;
  r3.xyz = r3.xxx * v3.xyz + r3.yzw;
  r3.xyz = r1.www * v1.xyz + r3.xyz;
  r1.w = dot(r3.xyz, r3.xyz);
  r1.w = rsqrt(r1.w);
  r5.xyz = r3.xyz * r1.www;
  r6.y = -(_Smoothness) * r0.w + 1;
  r0.w = r6.y * r6.y;
  r3.w = max(6.10351562e-05, r0.w);
  r4.w = r3.w * r3.w;
  r6.z = r3.w * 4 + 2;
  r3.w = r3.w * r3.w + -1;
  r7.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + v4.xyz;
  r8.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + v4.xyz;
  r9.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + v4.xyz;
  r10.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + v4.xyz;
  r7.x = dot(r7.xyz, r7.xyz);
  r7.y = dot(r8.xyz, r8.xyz);
  r7.z = dot(r9.xyz, r9.xyz);
  r7.w = dot(r10.xyz, r10.xyz);
  r7.xyzw = cmp(r7.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
  r8.xyzw = r7.xyzw ? float4(1,1,1,1) : 0;
  r7.xyz = r7.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
  r7.xyz = r8.yzw + r7.xyz;
  r8.yzw = max(float3(0,0,0), r7.xyz);
  r6.w = dot(r8.xyzw, float4(4,3,2,1));
  r7.z = 4 + -r6.w;
  r6.w = (uint)r7.z;
  r7.w = (uint)r6.w << 2;
  r8.xyz = _MainLightShadowNormalBias[((int)(r6.w+28)-28)].xxx * v1.xyz + v4.xyz;
  r9.xyz = (float4(_MainLightWorldToShadow[((int)(r7.w+1)-0)/4][0][((int)(r7.w+1)-0)%4],_MainLightWorldToShadow[((int)(r7.w+1)-0)/4][1][((int)(r7.w+1)-0)%4],_MainLightWorldToShadow[((int)(r7.w+1)-0)/4][2][((int)(r7.w+1)-0)%4],_MainLightWorldToShadow[((int)(r7.w+1)-0)/4][3][((int)(r7.w+1)-0)%4])).xyz * r8.yyy;
  r8.xyw = (float4(_MainLightWorldToShadow[((int)(r7.w+0)-0)/4][0][((int)(r7.w+0)-0)%4],_MainLightWorldToShadow[((int)(r7.w+0)-0)/4][1][((int)(r7.w+0)-0)%4],_MainLightWorldToShadow[((int)(r7.w+0)-0)/4][2][((int)(r7.w+0)-0)%4],_MainLightWorldToShadow[((int)(r7.w+0)-0)/4][3][((int)(r7.w+0)-0)%4])).xyz * r8.xxx + r9.xyz;
  r8.xyz = (float4(_MainLightWorldToShadow[((int)(r7.w+2)-0)/4][0][((int)(r7.w+2)-0)%4],_MainLightWorldToShadow[((int)(r7.w+2)-0)/4][1][((int)(r7.w+2)-0)%4],_MainLightWorldToShadow[((int)(r7.w+2)-0)/4][2][((int)(r7.w+2)-0)%4],_MainLightWorldToShadow[((int)(r7.w+2)-0)/4][3][((int)(r7.w+2)-0)%4])).xyz * r8.zzz + r8.xyw;
  r8.xyz = (float4(_MainLightWorldToShadow[((int)(r7.w+3)-0)/4][0][((int)(r7.w+3)-0)%4],_MainLightWorldToShadow[((int)(r7.w+3)-0)/4][1][((int)(r7.w+3)-0)%4],_MainLightWorldToShadow[((int)(r7.w+3)-0)/4][2][((int)(r7.w+3)-0)%4],_MainLightWorldToShadow[((int)(r7.w+3)-0)/4][3][((int)(r7.w+3)-0)%4])).xyz + r8.xyz;
  r9.xy = r8.xy * (float2(_MainLightShadowmapSize.z,_MainLightShadowmapSize.w)) + float2(0.5,0.5);
  r9.xy = floor(r9.xy);
  r8.xy = r8.xy * (float2(_MainLightShadowmapSize.z,_MainLightShadowmapSize.w)) + -r9.xy;
  r10.xyzw = float4(0.5,1,0.5,1) + r8.xxyy;
  r11.xw = r10.xz * r10.xz;
  r9.zw = r11.xw * float2(0.5,0.5) + -r8.xy;
  r10.xz = float2(1,1) + -r8.xy;
  r12.xy = min(float2(0,0), r8.xy);
  r10.xz = -r12.xy * r12.xy + r10.xz;
  r8.xy = max(float2(0,0), r8.xy);
  r8.xy = -r8.xy * r8.xy + r10.yw;
  r12.x = r9.z;
  r12.y = r10.x;
  r12.z = r8.x;
  r12.w = r11.x;
  r12.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r12.xyzw;
  r11.x = r9.w;
  r11.y = r10.z;
  r11.z = r8.y;
  r10.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r11.xyzw;
  r11.xyzw = r12.xzxz + r12.ywyw;
  r13.xyzw = r10.xxzz + r10.yyww;
  r8.xy = r12.yw / r11.zw;
  r8.xy = float2(-1.5,0.5) + r8.xy;
  r9.zw = r10.yw / r13.yw;
  r9.zw = float2(-1.5,0.5) + r9.zw;
  r10.xy = (float2(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x)) * r8.xy;
  r10.zw = (float2(_MainLightShadowmapSize.y,_MainLightShadowmapSize.y)) * r9.zw;
  r7.xy = r9.xy * (float2(_MainLightShadowmapSize.x,_MainLightShadowmapSize.y)) + r10.xz;
  r12.xy = r9.xy * (float2(_MainLightShadowmapSize.x,_MainLightShadowmapSize.y)) + r10.yz;
  r14.xy = r9.xy * (float2(_MainLightShadowmapSize.x,_MainLightShadowmapSize.y)) + r10.xw;
  r9.xy = r9.xy * (float2(_MainLightShadowmapSize.x,_MainLightShadowmapSize.y)) + r10.yw;
  r10.xyzw = r13.xyzw * r11.xyzw;
  r6.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
  r12.z = r7.z;
  r7.x = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r8.z).x;
  r7.x = r10.y * r7.x;
  r6.w = r10.x * r6.w + r7.x;
  r14.z = r12.z;
  r7.x = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r14.xyz, r8.z).x;
  r6.w = r10.z * r7.x + r6.w;
  r9.z = r14.z;
  r7.x = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r9.xyz, r8.z).x;
  r6.w = r10.w * r7.x + r6.w;
  r7.x = 1 + -(_MainLightShadowParamsNew.x);
  r6.w = r6.w * (_MainLightShadowParamsNew.x) + r7.x;
  r7.x = cmp(0 >= r8.z);
  r7.y = cmp(r8.z >= 1);
  r7.x = (int)r7.y | (int)r7.x;
  r6.w = r7.x ? 1 : r6.w;
  r7.x = (int)r6.w & 0x7fffffff;
  r7.x = cmp(0x7f800000 < (uint)r7.x);
  r7.y = saturate(dot(r5.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z))));
  r7.z = dot(r5.xyz, r4.xyz);
  r7.z = max(9.99999975e-05, r7.z);
  r7.w = max(1, (_MaterialIOR));
  r8.xy = float2(-1,1) + r7.ww;
  r7.w = r8.x / r8.y;
  r7.w = r7.w * r7.w;
  r1.xyz = r1.xyz * (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) + -r7.www;
  r1.xyz = r1.xyz * float3(0.00999999978,0.00999999978,0.00999999978) + r7.www;
  r6.x = sqrt(r7.z);
  r8.xy = r6.xy * float2(0.984375,0.984375) + float2(0.0078125,0.0078125);
  r8.xy = _PreIntegratedFGD_GGXDisneyDiffuse.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r8.xy, 0).xy;
  r6.x = cmp(0.5 < (_SceneWeatherParamsPart6[1][3]));
  if (r6.x != 0) {
    r9.x = (_SceneWeatherParamsPart4[1][0]);
    r9.y = (_SceneWeatherParamsPart4[1][1]);
    r9.z = (_SceneWeatherParamsPart4[1][2]);
    r9.w = (_SceneWeatherParamsPart4[1][3]);
    r5.w = 1;
    r9.x = dot(r9.xyzw, r5.xyzw);
    r10.x = (_SceneWeatherParamsPart4[2][0]);
    r10.y = (_SceneWeatherParamsPart4[2][1]);
    r10.z = (_SceneWeatherParamsPart4[2][2]);
    r10.w = (_SceneWeatherParamsPart4[2][3]);
    r9.y = dot(r10.xyzw, r5.xyzw);
    r10.x = (_SceneWeatherParamsPart4[3][0]);
    r10.y = (_SceneWeatherParamsPart4[3][1]);
    r10.z = (_SceneWeatherParamsPart4[3][2]);
    r10.w = (_SceneWeatherParamsPart4[3][3]);
    r9.z = dot(r10.xyzw, r5.xyzw);
    r10.xyzw = r5.xyzz * r5.yzzx;
    r11.x = (_SceneWeatherParamsPart5[0][0]);
    r11.y = (_SceneWeatherParamsPart5[0][1]);
    r11.z = (_SceneWeatherParamsPart5[0][2]);
    r11.w = (_SceneWeatherParamsPart5[0][3]);
    r11.x = dot(r11.xyzw, r10.xyzw);
    r12.x = (_SceneWeatherParamsPart5[1][0]);
    r12.y = (_SceneWeatherParamsPart5[1][1]);
    r12.z = (_SceneWeatherParamsPart5[1][2]);
    r12.w = (_SceneWeatherParamsPart5[1][3]);
    r11.y = dot(r12.xyzw, r10.xyzw);
    r12.x = (_SceneWeatherParamsPart5[2][0]);
    r12.y = (_SceneWeatherParamsPart5[2][1]);
    r12.z = (_SceneWeatherParamsPart5[2][2]);
    r12.w = (_SceneWeatherParamsPart5[2][3]);
    r11.z = dot(r12.xyzw, r10.xyzw);
    r6.x = r5.y * r5.y;
    r6.x = r5.x * r5.x + -r6.x;
    r10.x = (_SceneWeatherParamsPart5[3][0]) * r6.x;
    r10.y = (_SceneWeatherParamsPart5[3][1]) * r6.x;
    r10.z = (_SceneWeatherParamsPart5[3][2]) * r6.x;
    r10.xyz = r11.xyz + r10.xyz;
    r9.xyz = r10.xyz + r9.xyz;
    r9.xyz = max(float3(0,0,0), r9.xyz);
    r10.x = (_SceneWeatherParamsPart4[0][0]) * r9.x;
    r10.y = (_SceneWeatherParamsPart4[0][1]) * r9.y;
    r10.z = (_SceneWeatherParamsPart4[0][2]) * r9.z;
  } else {
    r5.w = 1;
    r9.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r5.xyzw);
    r9.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r5.xyzw);
    r9.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r5.xyzw);
    r11.xyzw = r5.xyzz * r5.yzzx;
    r12.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r11.xyzw);
    r12.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r11.xyzw);
    r12.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r11.xyzw);
    r5.w = r5.y * r5.y;
    r5.w = r5.x * r5.x + -r5.w;
    r11.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r5.www + r12.xyz;
    r9.xyz = r11.xyz + r9.xyz;
    r10.xyz = max(float3(0,0,0), r9.xyz);
  }
  r9.xyz = (float3(_SceneWeatherParamsPart3[3][3],_SceneWeatherParamsPart3[3][3],_SceneWeatherParamsPart3[3][3])) * r10.xyz;
  r10.x = (_SceneWeatherParamsPart3[3][0]) * r9.x;
  r10.y = (_SceneWeatherParamsPart3[3][1]) * r9.y;
  r10.z = (_SceneWeatherParamsPart3[3][2]) * r9.z;
  r5.w = 1 << asint((asfloat(g_iLog2NumClusters)));
  r0.z = -(_ProjectionParams.y) + r0.z;
  r0.z = max(0, r0.z);
  r6.x = (_ProjectionParams.z) + -(_ProjectionParams.y);
  r0.z = r0.z / r6.x;
  r6.x = (uint)r5.w;
  r7.w = log2(abs((g_fClustBase)));
  r6.x = r7.w * r6.x;
  r6.x = exp2(r6.x);
  r6.x = -1 + r6.x;
  r0.z = r0.z * r6.x + 1;
  r0.z = log2(r0.z);
  r6.x = log2((g_fClustBase));
  r0.z = r0.z / r6.x;
  r6.x = (int)r5.w + -1;
  r6.x = (uint)r6.x;
  r0.z = max(0, r0.z);
  r0.z = min(r0.z, r6.x);
  r0.z = (int)r0.z;
  r6.x = mad((int)r0.z, asint((asfloat(_NumTileClusteredY))), (int)r0.y);
  r6.x = mad((int)r6.x, asint((asfloat(_NumTileClusteredX))), (int)r0.x);
  r7.w = cmp((uint)r6.x < asuint((_GlobalLightParams2.x)));
  r6.x = g_vLayeredOffsetsBuffer[r6.x].val[0/4];
  r6.x = r7.w ? r6.x : 0;
  r7.w = (int)r6.x & 0x07ffffff;
  r6.x = (uint)r6.x >> 27;
  r6.x = min(asuint((asfloat(_PunctualLightCount))), (uint)r6.x);
  r9.x = 1;
  r11.xyz = float3(0,0,0);
  r8.z = (asfloat(_PunctualLightCount));
  r8.w = 0;
  [loop] while(true) {
    r9.z = cmp((uint)r8.w >= (uint)r6.x);
    if (r9.z != 0) break;
    r9.z = (int)r7.w + (int)r8.w;
    r9.z = g_vLightListGlobal[r9.z].val[0/4];
    r9.w = cmp((uint)r9.z < (uint)r8.z);
    if (r9.w != 0) {
      r12.x = _LightDatas[r9.z].val[0/4];
      r12.y = _LightDatas[r9.z].val[0/4+1];
      r12.z = _LightDatas[r9.z].val[0/4+2];
      r13.x = _LightDatas[r9.z].val[16/4];
      r13.y = _LightDatas[r9.z].val[16/4+1];
      r13.z = _LightDatas[r9.z].val[16/4+2];
      r13.w = _LightDatas[r9.z].val[16/4+3];
      r14.x = _LightDatas[r9.z].val[32/4+3];
      r14.y = _LightDatas[r9.z].val[32/4];
      r14.z = _LightDatas[r9.z].val[32/4+1];
      r14.w = _LightDatas[r9.z].val[32/4+2];
      r15.x = _LightDatas[r9.z].val[128/4];
      r15.y = _LightDatas[r9.z].val[128/4+1];
      r15.z = _LightDatas[r9.z].val[128/4+2];
      r15.w = _LightDatas[r9.z].val[128/4+3];
      r16.x = _LightDatas[r9.z].val[308/4];
      r16.y = _LightDatas[r9.z].val[308/4+1];
      r16.z = _LightDatas[r9.z].val[308/4+2];
      r17.x = _LightDatas[r9.z].val[260/4];
      r17.y = _LightDatas[r9.z].val[260/4+1];
      r17.z = _LightDatas[r9.z].val[260/4+2];
      r17.w = _LightDatas[r9.z].val[260/4+3];
      r18.x = _LightDatas[r9.z].val[276/4];
      r18.y = _LightDatas[r9.z].val[276/4+2];
      r18.z = _LightDatas[r9.z].val[276/4+1];
      r18.w = _LightDatas[r9.z].val[276/4+3];
      r19.x = _LightDatas[r9.z].val[292/4];
      r19.y = _LightDatas[r9.z].val[292/4+1];
      r19.z = _LightDatas[r9.z].val[292/4+3];
      r19.w = _LightDatas[r9.z].val[292/4+2];
      r20.x = r17.x;
      r20.y = r18.x;
      r20.z = r19.x;
      r21.x = r17.y;
      r21.y = r18.z;
      r21.z = r19.y;
      r18.x = r17.z;
      r18.z = r19.w;
      r19.x = r17.w;
      r19.y = r18.w;
    } else {
      r12.xyz = float3(0,0,0);
      r14.xyzw = float4(0,0,0,0);
      r15.xyzw = float4(0,0,0,0);
      r20.xyz = float3(0,0,0);
      r21.xyz = float3(0,0,0);
      r18.xyz = float3(0,0,0);
      r19.xyz = float3(0,0,0);
      r13.xyzw = float4(0,0,0,0);
      r16.xyz = float3(0,0,0);
    }
    r9.z = (int)r16.x;
    r9.z = min(4, (int)r9.z);
    r9.w = cmp(0 < (int)r9.z);
    if (r9.w != 0) {
      r9.w = 1 / r16.z;
      r10.w = 1;
      r11.w = 0;
      [loop] while(true) {
        r12.w = cmp((int)r11.w >= (int)r9.z);
        if (r12.w != 0) break;
        r16.xzw = icb[r11.w+0].xxx * r20.xyz;
        r16.xzw = icb[r11.w+0].yyy * r21.xyz + r16.xzw;
        r16.xzw = icb[r11.w+0].zzz * r18.xyz + r16.xzw;
        r16.xzw = icb[r11.w+0].www * r19.xyz + r16.xzw;
        r17.xyz = -r16.xzw + r12.xyz;
        r12.w = dot(r17.xyz, r17.xyz);
        r12.w = rsqrt(r12.w);
        r17.xyz = r17.xyz * r12.www;
        r16.xzw = v4.xyz + -r16.xzw;
        r12.w = dot(r16.xzw, r16.xzw);
        r12.w = rsqrt(r12.w);
        r16.xzw = r16.xzw * r12.www;
        r12.w = saturate(dot(r16.xzw, r17.xyz));
        r12.w = saturate(r12.w * r9.w);
        r16.x = r12.w * -2 + 3;
        r12.w = r12.w * r12.w;
        r12.w = r16.x * r12.w;
        r10.w = min(r12.w, r10.w);
        r11.w = (int)r11.w + 1;
      }
    } else {
      r10.w = 1;
    }
    r12.xyz = -v4.xyz + r12.xyz;
    r9.z = dot(r12.xyz, r12.xyz);
    r9.z = max(9.99999975e-05, r9.z);
    r9.w = rsqrt(r9.z);
    r12.xyz = r12.xyz * r9.www;
    r9.w = dot(r5.xyz, r12.xyz);
    r11.w = 1 + -r9.w;
    r9.w = r16.y * r11.w + r9.w;
    r11.w = cmp(r9.w < 0);
    if (r11.w != 0) {
      r11.w = (int)r8.w + 1;
      r8.w = r11.w;
      continue;
    }
    r11.w = cmp(0.5 < r13.w);
    r12.w = max(r14.y, r14.z);
    r12.w = max(r12.w, r14.w);
    r12.w = cmp((_ParticleLightParams.w) < r12.w);
    r16.xyz = (float3(_ParticleLightParams.z,_ParticleLightParams.z,_ParticleLightParams.z)) * r14.yzw;
    r16.xyz = r12.www ? r16.xyz : r14.yzw;
    r14.yzw = r11.www ? r16.xyz : r14.yzw;
    r9.w = saturate(r9.w);
    r9.y = r9.z * r15.x;
    r11.w = cmp(-0.5 < r15.y);
    r16.x = 1 / r9.z;
    r16.y = r9.y * r9.y;
    r9.yz = r11.ww ? r16.xy : r9.xy;
    r11.w = cmp(r15.y < -1.5);
    r12.w = cmp(r9.z >= 1);
    r12.w = r12.w ? 1.000000 : 0;
    r9.z = r11.w ? r12.w : r9.z;
    r9.z = saturate(1 + -r9.z);
    r9.z = r9.z * r9.z;
    r9.y = r9.y * r9.z;
    r9.z = dot(r13.xyz, r12.xyz);
    r9.z = saturate(r9.z * r15.z + r15.w);
    r9.z = r9.z * r9.z;
    r9.y = r9.y * r9.z;
    r9.y = r9.y * r10.w;
    r12.xyz = r14.xxx * r2.yzw;
    r9.y = r9.y * r9.w;
    r9.yzw = r14.yzw * r9.yyy;
    r9.yzw = r12.xyz * r9.yzw;
    r9.yzw = max(float3(0,0,0), r9.yzw);
    r11.xyz = r11.xyz + r9.yzw;
    r8.w = (int)r8.w + 1;
  }
  r6.x = r8.y + -r8.x;
  r1.xyz = r1.xyz * r6.xxx + r8.xxx;
  r6.x = asuint((_GlobalLightParams.y));
  r6.x = cmp(0.5 < r6.x);
  if (r6.x != 0) {
    r6.x = dot(-r4.xyz, r5.xyz);
    r6.x = r6.x + r6.x;
    r8.xyz = r5.xyz * -r6.xxx + -r4.xyz;
    r0.w = r0.w * r0.w;
    r3.xyz = r3.xyz * r1.www + -r8.xyz;
    r8.xyz = r0.www * r3.xyz + r8.xyz;
    r0.w = 5 * r6.y;
    r1.w = 2 + -r6.y;
    r0.w = r1.w * r0.w;
    r0.z = (int)r0.z + (int)r5.w;
    r0.y = mad((int)r0.z, asint((asfloat(_NumTileClusteredY))), (int)r0.y);
    r0.x = mad((int)r0.y, asint((asfloat(_NumTileClusteredX))), (int)r0.x);
    r0.y = cmp((uint)r0.x < asuint((_GlobalLightParams2.x)));
    r0.x = g_vLayeredOffsetsBuffer[r0.x].val[0/4];
    r0.x = r0.y ? r0.x : 0;
    r0.y = (int)r0.x & 0x07ffffff;
    r0.x = (uint)r0.x >> 27;
    r0.x = min(asuint((_GlobalLightParams.y)), (uint)r0.x);
    r0.x = min(asuint((asfloat(_EnvLightCount))), (uint)r0.x);
    r0.z = asint((_GlobalLightParams.y)) + -1;
    r3.xyz = float3(0,0,0);
    r1.w = (_GlobalLightParams2.y);
    r5.w = (asfloat(_EnvLightCount));
    r6.xy = float2(0,0);
    [loop] while(true) {
      r7.w = cmp((uint)r6.y < (uint)r0.x);
      r9.x = cmp(r6.x < 1);
      r7.w = r7.w ? r9.x : 0;
      if (r7.w == 0) break;
      r7.w = (int)r0.y + (int)r6.y;
      r9.x = cmp((uint)r7.w < (uint)r1.w);
      r7.w = g_vLightListGlobal[r7.w].val[0/4];
      r7.w = r9.x ? r7.w : 0;
      r9.x = cmp((uint)r7.w < (uint)r5.w);
      r12.x = _EnvLightDatas[r7.w].val[0/4];
      r12.y = _EnvLightDatas[r7.w].val[0/4+1];
      r12.z = _EnvLightDatas[r7.w].val[0/4+2];
      r12.w = _EnvLightDatas[r7.w].val[0/4+3];
      r13.x = _EnvLightDatas[r7.w].val[16/4];
      r13.y = _EnvLightDatas[r7.w].val[16/4+1];
      r13.z = _EnvLightDatas[r7.w].val[16/4+2];
      r13.w = _EnvLightDatas[r7.w].val[16/4+3];
      r14.x = _EnvLightDatas[r7.w].val[44/4];
      r14.y = _EnvLightDatas[r7.w].val[44/4+1];
      r14.z = r12.w;
      r14.w = r13.w;
      r14.xyzw = r9.xxxx ? r14.zwxy : 0;
      r9.yzw = r9.xxx ? r12.xyz : 0;
      r12.xyz = r9.xxx ? r13.xyz : 0;
      r7.w = min((uint)r14.w, (uint)r0.z);
      r9.xyz = v4.xyz + -r9.yzw;
      r9.w = 0.0174532924 * r14.z;
      sincos(r9.w, r13.x, r15.x);
      r13.xy = r13.xx * r9.zx;
      r9.x = r9.x * r15.x + -r13.x;
      r9.z = r9.z * r15.x + r13.y;
      r13.xyz = r14.yyy + -r12.xyz;
      r12.xyz = r12.xyz + -r14.yyy;
      r12.xyz = -r12.xyz + r9.xyz;
      r9.xyz = r13.xyz + -r9.xyz;
      r9.xyz = max(r12.xyz, r9.xyz);
      r9.xyz = max(float3(0,0,0), r9.xyz);
      r9.x = dot(r9.xyz, r9.xyz);
      r9.x = sqrt(r9.x);
      r9.y = max(9.99999975e-05, r14.y);
      r9.x = r9.x / r9.y;
      r9.x = 1 + -r9.x;
      r9.x = max(0, r9.x);
      r9.y = r9.x * r9.x;
      r9.y = r9.y * r9.x;
      r9.z = r9.x * 6 + -15;
      r9.x = r9.x * r9.z + 10;
      r9.x = r9.y * r9.x;
      r9.y = r9.x * r14.x + r6.x;
      r6.x = saturate(r9.y);
      r9.y = saturate(r9.y + -r6.x);
      r9.x = r9.x * r14.x + -r9.y;
      r8.w = (uint)r7.w;
      r9.yzw = _EnvCubemapTextures.SampleLevel(sampler_Recovered_Trilinear_ClampU_ClampV_ClampW, r8.xyzw, r0.w).xyz;
      r9.xyz = r9.xxx * r9.yzw;
      r12.x = (_SceneWeatherParamsPart6[0][0]) * r9.x;
      r12.y = (_SceneWeatherParamsPart6[0][1]) * r9.y;
      r12.z = (_SceneWeatherParamsPart6[0][2]) * r9.z;
      r3.xyz = r12.xyz + r3.xyz;
      r6.y = (int)r6.y + 1;
    }
  } else {
    r3.xyz = float3(0,0,0);
  }
  r0.xyz = (float3(_GlobalSceneEffectParams.x,_GlobalSceneEffectParams.x,_GlobalSceneEffectParams.x)) * r3.xyz;
  r0.xyz = r1.xyz * r0.xyz;
  r3.xyz = r10.xyz * r2.yzw;
  r1.xyz = float3(1,1,1) + -r1.xyz;
  r1.xyz = r3.xyz * r1.xyz + r11.xyz;
  r0.w = r7.y * r6.w;
  r3.xyz = (float3(_MainLightColor.x,_MainLightColor.y,_MainLightColor.z)) * r0.www;
  r3.xyz = r7.xxx ? float3(0,0,0) : r3.xyz;
  r4.xyz = (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)) + r4.xyz;
  r0.w = dot(r4.xyz, r4.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  r4.xyz = r4.xyz * r0.www;
  r0.w = saturate(dot(r5.xyz, r4.xyz));
  r1.w = saturate(dot((float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)), r4.xyz));
  r0.w = r0.w * r0.w;
  r0.w = r0.w * r3.w + 1.00001001;
  r1.w = r1.w * r1.w;
  r0.w = r0.w * r0.w;
  r1.w = max(0.100000001, r1.w);
  r0.w = r1.w * r0.w;
  r0.w = r0.w * r6.z;
  r0.w = r4.w / r0.w;
  r0.w = -6.10351562e-05 + r0.w;
  r0.w = max(0, r0.w);
  r0.w = min(100, r0.w);
  r4.xyz = r0.www * (float3(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z)) + r2.yzw;
  r1.xyz = r4.xyz * r3.xyz + r1.xyz;
  r0.w = 1 + -r7.z;
  r0.w = max(6.10351562e-05, r0.w);
  r0.w = log2(r0.w);
  r1.w = (_PowerFresnel) * r0.w;
  r1.w = exp2(r1.w);
  r1.w = -0.0500000007 + r1.w;
  r3.xyz = saturate((float3(_ColorFresnel.x,_ColorFresnel.y,_ColorFresnel.z)) * r1.www);
  r3.xyz = (float3(_FresnelStrength,_FresnelStrength,_FresnelStrength)) * r3.xyz;
  r4.xy = cmp(float2(0.5,0.5) < (float2(_UseCubemap,_TransparentAffectAllColor)));
  r4.xzw = r4.xxx ? r0.xyz : float3(1,1,1);
  r3.xyz = r4.xzw * r3.xyz;
  r4.xzw = r3.xyz * r2.xxx;
  r3.xyz = r4.yyy ? r4.xzw : r3.xyz;
  r0.xyz = r0.xyz * (float3(_ReflectionIntensity,_ReflectionIntensity,_ReflectionIntensity)) + r3.xyz;
  r0.w = (_Intensity) * r0.w;
  r0.w = exp2(r0.w);
  r0.w = min(1, r0.w);
  r0.w = (_PowerFalloffOpacity) * r0.w + (_FalloffOpacityIntensity);
  r1.w = cmp(0.5 < (_Invert));
  r2.w = 1 + -r0.w;
  r2.y = saturate(r1.w ? r2.w : r0.w);
  r0.w = (_OpaquenessFadeByScript) * (_AlphaFade);
  r2.z = 1;
  r2.zw = r2.xz * r0.ww;
  r2.xy = -r2.yx * r0.ww + float2(1,1);
  r3.w = r2.x * r2.y;
  r0.xyz = r2.www * r0.xyz;
  r0.xyz = r1.xyz * r2.zzz + r0.xyz;
  r0.w = cmp((_GlobalSceneEffectParams.y) < 0.5);
  r1.xyz = (float3(_ExposureParams.x,_ExposureParams.x,_ExposureParams.x)) * r0.xyz;
  r0.xyz = r0.www ? r1.xyz : r0.xyz;
  if (r0.w == 0) {
    r0.w = cmp(0.5 < (_SceneLutContribution));
    if (r0.w != 0) {
      r0.w = (_ExposureParams.y) * (_SceneUserLut_Params.w);
      r1.xyz = r0.zxy * r0.www;
      r1.xyz = r1.xyz * float3(5.55555582,5.55555582,5.55555582) + float3(0.0479959995,0.0479959995,0.0479959995);
      r1.xyz = log2(r1.xyz);
      r1.xyz = saturate(r1.xyz * float3(0.0734997839,0.0734997839,0.0734997839) + float3(0.386036009,0.386036009,0.386036009));
      r1.yzw = (float3(_SceneUserLut_Params.z,_SceneUserLut_Params.z,_SceneUserLut_Params.z)) * r1.xyz;
      r0.w = floor(r1.y);
      r2.zw = float2(0.5,0.5) * (float2(_SceneUserLut_Params.x,_SceneUserLut_Params.y));
      r4.yz = r1.zw * (float2(_SceneUserLut_Params.x,_SceneUserLut_Params.y)) + r2.zw;
      r4.x = r0.w * (_SceneUserLut_Params.y) + r4.y;
      r1.yzw = _SceneUserLut.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r4.xz, 0).xyz;
      r5.x = (_SceneUserLut_Params.y);
      r5.y = 0;
      r2.zw = r5.xy + r4.xz;
      r4.xyz = _SceneUserLut.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r2.zw, 0).xyz;
      r0.w = r1.x * (_SceneUserLut_Params.z) + -r0.w;
      r4.xyz = r4.xyz + -r1.yzw;
      r1.xyz = r0.www * r4.xyz + r1.yzw;
      r4.xyz = saturate(r1.xyz);
      r4.xyz = float3(1,1,1) + -r4.xyz;
      r4.xyz = r4.xyz + -r1.xyz;
      r1.xyz = (float3(_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2])) * r4.xyz + r1.xyz;
      r0.w = saturate(dot(r1.xyz, float3(0.212672904,0.715152204,0.0721750036)));
      r0.w = -(_FXCC_LutToneParams[2][0]) + r0.w;
      r0.w = saturate((_FXCC_LutToneParams[2][1]) * r0.w);
      r4.x = (_FXCC_LutToneParams[1][0]) + -(_FXCC_LutToneParams[0][0]);
      r4.y = (_FXCC_LutToneParams[1][1]) + -(_FXCC_LutToneParams[0][1]);
      r4.z = (_FXCC_LutToneParams[1][2]) + -(_FXCC_LutToneParams[0][2]);
      r5.x = (_FXCC_LutToneParams[0][0]);
      r5.y = (_FXCC_LutToneParams[0][1]);
      r5.z = (_FXCC_LutToneParams[0][2]);
      r4.xyz = r0.www * r4.xyz + r5.xyz;
      r4.xyz = r4.xyz + -r1.xyz;
      r0.xyz = (float3(_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3])) * r4.xyz + r1.xyz;
    }
  }
  r0.w = cmp(0.5 < (_SceneFogParamsPart3[3][3]));
  r1.y = r0.w ? abs(v4.y) : v4.y;
  r1.xz = v4.xz;
  r4.xyz = -(float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + r1.xyz;
  r0.w = dot(r4.xyz, r4.xyz);
  r0.w = sqrt(r0.w);
  r1.w = max(0.00999999978, r0.w);
  r4.xyz = r4.xyz / r1.www;
  r1.w = dot(r4.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r5.xy = -(float2(_SceneFogParamsPart2[0][0],_SceneFogParamsPart2[1][0]));
  r5.z = -(_SceneFogParamsPart2[1][1]);
  r5.w = -(_SceneFogParamsPart2[1][2]);
  r2.z = r5.x + r0.w;
  r2.z = max(0, r2.z);
  r2.z = min((_SceneFogParamsPart2[0][1]), r2.z);
  r2.w = r4.y * r2.z;
  r4.x = cmp((_SceneFogParamsPart2[0][2]) >= (_SceneFogParamsPart2[0][3]));
  r4.y = cmp((_SceneFogParamsPart1[3][0]) < 9.99999975e-05);
  r4.x = (int)r4.y | (int)r4.x;
  r4.y = (_SceneFogParamsPart2[0][3]) + -(_SceneFogParamsPart2[0][2]);
  r4.y = max(9.99999975e-05, r4.y);
  r4.y = 5 / r4.y;
  r4.z = -(_SceneFogParamsPart2[0][2]) + (_WorldSpaceCameraPos.y);
  r4.z = r4.z * r4.y;
  r2.w = r4.y * r2.w;
  r4.y = cmp(abs(r2.w) < 0.00999999978);
  r4.z = -1.44269502 * r4.z;
  r4.z = exp2(r4.z);
  r4.w = -1.44269502 * r2.w;
  r4.w = exp2(r4.w);
  r4.w = 1 + -r4.w;
  r4.w = r4.z * r4.w;
  r2.w = r4.w / r2.w;
  r2.w = r4.y ? r4.z : r2.w;
  r2.w = -r2.z * r2.w;
  r2.w = (_SceneFogParamsPart1[3][0]) * r2.w;
  r2.w = 0.0500000007 * r2.w;
  r6.x = (_SceneFogParamsPart1[0][0]) * r2.w;
  r6.y = (_SceneFogParamsPart1[0][1]) * r2.w;
  r6.z = (_SceneFogParamsPart1[0][2]) * r2.w;
  r4.yzw = float3(1.44269502,1.44269502,1.44269502) * r6.xyz;
  r4.yzw = exp2(r4.yzw);
  r4.yzw = min(float3(1,1,1), r4.yzw);
  r4.xyz = r4.xxx ? float3(1,1,1) : r4.yzw;
  r2.z = saturate(0.0078125 * r2.z);
  r6.x = 0.5 * (_SceneFogParamsPart1[2][0]);
  r6.y = 0.5 * (_SceneFogParamsPart1[2][1]);
  r6.z = 0.5 * (_SceneFogParamsPart1[2][2]);
  r2.w = -(_SceneFogParamsPart1[2][3]) * (_SceneFogParamsPart1[2][3]) + 1;
  r4.w = (_SceneFogParamsPart1[2][3]) * (_SceneFogParamsPart1[2][3]) + 1;
  r1.w = dot(r1.ww, (float2(_SceneFogParamsPart1[2][3],_SceneFogParamsPart1[2][3])));
  r1.w = r4.w + -r1.w;
  r1.w = max(6.10351562e-05, r1.w);
  r1.w = log2(r1.w);
  r1.w = 1.5 * r1.w;
  r1.w = exp2(r1.w);
  r1.w = 12.566371 * r1.w;
  r1.w = r2.w / r1.w;
  r6.xyz = r6.xyz * r1.www;
  r7.x = 0.198943675 * (_SceneFogParamsPart1[1][0]);
  r7.y = 0.198943675 * (_SceneFogParamsPart1[1][1]);
  r7.z = 0.198943675 * (_SceneFogParamsPart1[1][2]);
  r8.xyz = float3(1,1,1) + -r4.xyz;
  r8.xyz = (float3(_SceneFogParamsPart1[3][1],_SceneFogParamsPart1[3][1],_SceneFogParamsPart1[3][1])) * r8.xyz;
  r6.xyz = r6.xyz * r2.zzz + r7.xyz;
  r6.xyz = r8.xyz * r6.xyz;
  r6.xyz = (float3(_MainLightColor.w,_MainLightColor.w,_MainLightColor.w)) * r6.xyz;
  r6.xyz = float3(3.14159274,3.14159274,3.14159274) * r6.xyz;
  r1.w = (_SceneFogParamsPart3[0][3]) + (_SceneFogParamsPart3[1][3]);
  r1.w = cmp(0 < r1.w);
  r2.z = -(_SceneFogParamsPart3[2][2]) + r1.y;
  r2.w = (_SceneFogParamsPart3[2][3]) + -(_SceneFogParamsPart3[2][2]);
  r2.z = r2.z / r2.w;
  r2.w = -(_SceneFogParamsPart3[2][1]) * 0.5 + (_SceneFogParamsPart3[2][0]);
  r2.w = -r2.w + r1.y;
  r2.w = saturate(r2.w / (_SceneFogParamsPart3[2][1]));
  r4.w = (_SceneFogParamsPart3[0][3]) + -(_SceneFogParamsPart3[1][3]);
  r4.w = r2.w * r4.w + (_SceneFogParamsPart3[1][3]);
  r4.w = 0.0500000007 * r4.w;
  r5.x = -(_SceneFogParamsPart3[3][0]) + r0.w;
  r5.x = max(0, r5.x);
  r5.x = min((_SceneFogParamsPart3[3][1]), r5.x);
  r2.z = -1.44269502 * r2.z;
  r2.z = exp2(r2.z);
  r2.z = -r2.z * r4.w;
  r2.z = r2.z * r5.x;
  r2.z = 1.44269502 * r2.z;
  r2.z = exp2(r2.z);
  r2.z = min(1, r2.z);
  r4.w = -(_SceneFogParamsPart3[3][1]) + r0.w;
  r5.x = (_SceneFogParamsPart3[3][2]) + -(_SceneFogParamsPart3[3][1]);
  r4.w = saturate(r4.w / r5.x);
  r5.x = 1 + -r2.z;
  r2.z = r4.w * r5.x + r2.z;
  r7.x = (_SceneFogParamsPart3[0][0]) + -(_SceneFogParamsPart3[1][0]);
  r7.y = (_SceneFogParamsPart3[0][1]) + -(_SceneFogParamsPart3[1][1]);
  r7.z = (_SceneFogParamsPart3[0][2]) + -(_SceneFogParamsPart3[1][2]);
  r8.x = (_SceneFogParamsPart3[1][0]);
  r8.y = (_SceneFogParamsPart3[1][1]);
  r8.z = (_SceneFogParamsPart3[1][2]);
  r7.xyz = r2.www * r7.xyz + r8.xyz;
  r2.w = 1 + -r2.z;
  r7.xyz = r7.xyz * r2.www;
  r8.xyz = r4.xyz * r2.zzz;
  r7.xyz = r6.xyz * r2.zzz + r7.xyz;
  r4.xyz = r1.www ? r8.xyz : r4.xyz;
  r6.xyz = r1.www ? r7.xyz : r6.xyz;
  r1.w = cmp(0 < (_SceneFogParamsPart2[3][0]));
  r2.z = cmp(0 < (_SceneFogParamsPart2[1][3]));
  r1.w = r1.w ? r2.z : 0;
  r2.z = 1 + -(_SceneFogParamsPart2[3][1]);
  r2.w = (_SceneFogParamsPart2[1][3]) * r2.z;
  r4.w = (_SceneFogParamsPart2[1][3]) + (_SceneFogParamsPart2[1][3]);
  r5.xyz = r5.yzw + r1.xyz;
  r1.x = dot(r5.xyz, r5.xyz);
  r1.x = sqrt(r1.x);
  r1.z = r2.w * -2 + r4.w;
  r1.x = -(_SceneFogParamsPart2[1][3]) * r2.z + r1.x;
  r1.z = 1 / r1.z;
  r1.x = saturate(r1.x * r1.z);
  r1.z = r1.x * -2 + 3;
  r1.x = r1.x * r1.x;
  r1.x = -r1.z * r1.x + 1;
  r1.x = (_SceneFogParamsPart2[3][0]) * r1.x;
  r1.z = 1 + -(_SceneFogParamsPart2[2][3]);
  r5.xyz = r1.zzz + -r4.xyz;
  r5.xyz = r1.xxx * r5.xyz + r4.xyz;
  r7.x = (_SceneFogParamsPart2[2][0]) + -r6.x;
  r7.y = (_SceneFogParamsPart2[2][1]) + -r6.y;
  r7.z = (_SceneFogParamsPart2[2][2]) + -r6.z;
  r7.xyz = r1.xxx * r7.xyz + r6.xyz;
  r4.xyz = r1.www ? r5.xyz : r4.xyz;
  r1.xzw = r1.www ? r7.xyz : r6.xyz;
  r2.z = cmp((_SceneFogParamsPart4[0][0]) >= 0.5);
  if (r2.z != 0) {
    r2.z = saturate(dot(r4.xyz, float3(0.298999995,0.587000012,0.114)));
    r2.z = 1 + -r2.z;
    r2.w = saturate((_SceneFogParamsPart4[1][2]));
    r5.xy = max(float2(0.00999999978,9.99999975e-05), (float2(_SceneFogParamsPart4[0][3],_SceneFogParamsPart4[1][3])));
    r2.z = saturate((_SceneFogParamsPart4[0][1]) + -r2.z);
    r4.w = cmp(9.99999975e-05 < r2.z);
    r1.y = -(_SceneFogParamsPart4[1][0]) + r1.y;
    r5.z = (_SceneFogParamsPart4[1][1]) + -(_SceneFogParamsPart4[1][0]);
    r5.z = max(9.99999975e-05, r5.z);
    r1.y = saturate(r1.y / r5.z);
    r1.y = 1 + -r1.y;
    r1.y = log2(r1.y);
    r1.y = r5.x * r1.y;
    r1.y = exp2(r1.y);
    r1.y = min(r1.y, r2.w);
    r0.w = r5.y * -r0.w;
    r0.w = 1.44269502 * r0.w;
    r0.w = exp2(r0.w);
    r0.w = 1 + -r0.w;
    r0.w = r1.y * r0.w;
    r0.w = min((_SceneFogParamsPart4[0][2]), r0.w);
    r0.w = min(r0.w, r2.z);
    r1.y = 1 + -r0.w;
    r1.y = min(1, r1.y);
    r5.x = (_SceneFogParamsPart4[2][0]) * r0.w;
    r5.y = (_SceneFogParamsPart4[2][1]) * r0.w;
    r5.z = (_SceneFogParamsPart4[2][2]) * r0.w;
    r6.xyz = r4.xyz * r1.yyy;
    r5.xyz = r1.xzw * r1.yyy + r5.xyz;
    r4.xyz = r4.www ? r6.xyz : r4.xyz;
    r1.xzw = r4.www ? r5.xyz : r1.xzw;
  }
  r0.xyz = r0.xyz * r4.xyz + r1.xzw;
  r0.w = -1 + (_SceneWeatherParamsPart1[2][2]);
  r0.w = cmp(0.00100000005 < abs(r0.w));
  r1.x = dot(r0.xyz, float3(0.212672904,0.715152204,0.0721750036));
  r1.yzw = -r1.xxx + r0.xyz;
  r1.xyz = (float3(_SceneWeatherParamsPart1[2][2],_SceneWeatherParamsPart1[2][2],_SceneWeatherParamsPart1[2][2])) * r1.yzw + r1.xxx;
  r3.xyz = r0.www ? r1.xyz : r0.xyz;
  r0.x = cmp(0.00999999978 < (_SceneWeatherParamsPart7[1][3]));
  r1.x = -(_SceneWeatherParamsPart7[1][0]);
  r1.y = -(_SceneWeatherParamsPart7[1][2]);
  r0.yz = v4.xz + r1.xy;
  r0.y = cmp((_SceneWeatherParamsPart7[2][0]) < abs(r0.y));
  r0.z = cmp((_SceneWeatherParamsPart7[2][2]) < abs(r0.z));
  r0.y = (int)r0.z | (int)r0.y;
  r0.z = r2.x * r2.y + -1;
  r1.w = (_SceneWeatherParamsPart7[0][3]) * r0.z + 1;
  r1.xyz = (float3(_SceneWeatherParamsPart7[0][3],_SceneWeatherParamsPart7[0][3],_SceneWeatherParamsPart7[0][3])) * r3.xyz;
  r1.xyzw = r0.yyyy ? r1.xyzw : r3.xyzw;
  o0.xyzw = r0.xxxx ? r1.xyzw : r3.xyzw;
  return;
}
float4 ForwardFragment(float4 v0 : TEXCOORD0,
float4 v1 : TEXCOORD1,
float4 v2 : TEXCOORD2,
float4 v3 : TEXCOORD3,
float4 v4 : TEXCOORD4,
float3 v5 : TEXCOORD5,
float4 v6 : SV_POSITION0) : SV_Target0 {
float4 g0=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,g0);
return g0;
}
#endif

ENDHLSL
}
Pass {
Name "ShadowCaster"
Tags { "LightMode"="ShadowCaster" }
Cull Back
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
#pragma shader_feature_local _ BLUR_BACKGROUND_COLOR
#pragma shader_feature_local _ INTERIOR_INTENSITY_ON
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
float _DitherShadowIntensity;
// Recovered with 3Dmigoto (timestamp omitted)





// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_TARGET0)
{
  const float4 icb[] = { { 0.058824, 0, 0, 0},
                              { 0.529412, 0, 0, 0},
                              { 0.176471, 0, 0, 0},
                              { 0.647059, 0, 0, 0},
                              { 0.764706, 0, 0, 0},
                              { 0.294118, 0, 0, 0},
                              { 0.882353, 0, 0, 0},
                              { 0.411765, 0, 0, 0},
                              { 0.235294, 0, 0, 0},
                              { 0.705882, 0, 0, 0},
                              { 0.117647, 0, 0, 0},
                              { 0.588235, 0, 0, 0},
                              { 0.941176, 0, 0, 0},
                              { 0.470588, 0, 0, 0},
                              { 0.823529, 0, 0, 0},
                              { 0.352941, 0, 0, 0} };
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = max(0, (_DitherShadowIntensity));
  r0.y = cmp(r0.x < 0.941176474);
  if (r0.y != 0) {
    r0.yz = (uint2)v0.xy;
    r0.yz = (int2)r0.yz & int2(3,3);
    r0.y = (uint)r0.y << 2;
    r0.y = (int)r0.z + (int)r0.y;
    r0.x = -icb[r0.y+0].x + r0.x;
    r0.x = cmp(r0.x < 0);
    if (r0.x != 0) discard;
  }
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

ENDHLSL
}
}
Fallback Off
}