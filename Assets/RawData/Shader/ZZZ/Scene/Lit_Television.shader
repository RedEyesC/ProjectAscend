Shader "ZZZ/Scene/Lit_Television" {
Properties {
_Color ("Color", Color) = (1,1,1,1)
_BaseMap ("Base Map", 2D) = "white" {}
_MaskTex ("Mask Tex", 2D) = "red" {}
_BumpMap ("Normal Map", 2D) = "bump" {}
_Smoothness ("Smoothness", Range(0,1)) = 0.5
_Metallic ("Metallic", Range(0,1)) = 0
_ScreenBaseColor ("Screen Base Color", Color) = (1,1,1,1)
_ScreenBaseMap ("Screen Base Map", 2D) = "white" {}
_ScreenMaskTex ("Screen Mask Tex", 2D) = "red" {}
_ScreenBumpMap ("Screen Normal Map", 2D) = "bump" {}
_ScreenSmoothness ("Screen Smoothness", Range(0,1)) = 1
_ScreenMetallic ("Screen Metallic", Range(0,1)) = 1
_Emission ("Emission", Float) = 0
_EmissionColor ("Emission Color", Color) = (1,1,1,1)
_EmissionApplyLUT ("Apply LUT for Emission", Float) = 0
_UseIndicatorLights ("Use Indicator Lights", Float) = 0
_IndicatorLightTex ("Indicator Light Tex", 2D) = "white" {}
_IndLightColor0 ("Indicator Light Color 0", Color) = (1,0,0,1)
_IndLightColor1 ("Indicator Light Color 1", Color) = (1,0.5,0,1)
_IndLightColor2 ("Indicator Light Color 2", Color) = (1,0,0.5,1)
_IndLightColor3 ("Indicator Light Color 3", Color) = (0,1,0,1)
_IndLightColor4 ("Indicator Light Color 4", Color) = (0,1,0.5,1)
_IndLightColor5 ("Indicator Light Color 5", Color) = (0,0,1,1)
_IndLightColor6 ("Indicator Light Color 6", Color) = (0,0.5,1,1)
_IndLightColor7 ("Indicator Light Color 7", Color) = (0.5,0,1,1)
_SeparateEmission ("_SeparateEmission", Float) = 1
_FrameReflection ("Frame Reflection", Float) = 0
_FrameReflectionLodBias ("Frame Reflection Lod Bias", Range(-2,2)) = -1
_FrameReflectionIntensity ("Frame Reflection Intensity", Range(0,20)) = 1
_FrameReflectionRangePower ("Frame Reflection Range Power", Range(1,3)) = 1
_FrameReflectionUVScale ("Frame Reflection UV Scale", Range(0,1)) = 1
_FrameIsVideo ("Frame Is Video", Float) = 0
_TabSelection ("", Float) = 0
_ScreenColor ("Screen Color 1", Color) = (1,1,1,1)
_ScreenMap ("Screen Map 1", 2D) = "black" {}
_MipScreenMap ("Mip Screen Map 1", 2D) = "black" {}
_CustomScreenMap_ST ("Tiling Offset 1", Vector) = (1,1,0,0)
_CustomScreenMap_ST_For_Mip ("Tiling Offset 1 For Mip", Vector) = (1,1,0,0)
_ForceWrapRepeat ("Force Wrap Repeat 1", Float) = 0
_SCC_Hue ("Hue 1", Range(-1,1)) = 0
_SCC_Saturation ("Saturation 1", Range(-1,1)) = 0
_SCC_Value ("Value 1", Range(-1,1)) = 0
_SCC_ContrastMidPoint ("Contrast Mid Point 1", Range(0,1)) = 0.5
_SCC_Contrast ("Contrast 1", Range(0,10)) = 1
_ScreenColor2 ("Screen Color 2", Color) = (1,1,1,1)
_ScreenMap2 ("Screen Map 2", 2D) = "black" {}
_CustomScreenMap2_ST ("Tiling Offset 2", Vector) = (1,1,0,0)
_ForceWrapRepeat2 ("Force Wrap Repeat 2", Float) = 0
_CustomScreenMapSeq_ST ("Tiling Offset 2", Vector) = (1,1,0,0)
_CustomScreenMapSeq2_ST ("Tiling Offset 2", Vector) = (1,1,0,0)
_UVAnimationForSequence2 ("Tiling Offset 2", Float) = 0
_UVAnimationForSequence ("Tiling Offset 2", Float) = 0
_SCC_Hue2 ("Hue 2", Range(-1,1)) = 0
_SCC_Saturation2 ("Saturation 2", Range(-1,1)) = 0
_SCC_Value2 ("Value 2", Range(-1,1)) = 0
_SCC_ContrastMidPoint2 ("Contrast Mid Point 2", Range(0,1)) = 0.5
_SCC_Contrast2 ("Contrast 2", Range(0,10)) = 1
_TurnOffScreen ("息屏", Float) = 0
_ScreenBlendMode2 ("Screen Blend Mode 2", Float) = 0
_LayerIDColor ("LayerIDColor", Color) = (0,0,0,1)
_ShadowAffectsScreen ("Shadow Affects Screen", Range(0,1)) = 0
_CRTPattern ("CRT Pattern", 2D) = "white" {}
_ScreenAspect ("Screen Aspect (这个属性根据模型而定，需要调整像素比例可以调整 Pixel Aspect)", Float) = 1.6667
_PixelAspect ("Pixel Aspect", Float) = 1
_ScanlineBrightness ("Scanline Brightness", Range(0,100)) = 1
_OldCRTPixelsInY ("Y Pixels", Range(1,4096)) = 72
_OldCRTFade ("Fade", Range(0,1)) = 0.5
_TVNoise ("TV Noise", Float) = 0
_TVNoiseColor ("TV Noise Color", Color) = (1,1,1,1)
_TVNoiseTex ("TV Noise Tex", 2D) = "black" {}
_RollSpeed ("Roll Speed", Vector) = (25,25,0,0)
_RandomNoise ("Random Noise", Float) = 1
_Support2DLight ("支持棋盘2D灯光", Float) = 0
_IntensityFor2DLight ("2D灯光贡献度", Range(0,1)) = 0
_IntensityLimitFor2DLight ("2D灯光亮度上限", Range(0,10)) = 3
_DitherAlpha ("Dither Alpha", Range(0,1)) = 1
_DitherAlpha2 ("Dither Alpha 2", Range(0,1)) = 1
_TurnOn_TAA ("打开TAA", Float) = 0
_IgnoreTimeScale ("Ignore Time Scale", Float) = 0
_SpecSocketBindPoseMat0 ("Spec Socket Bind Pose Mat 0", Vector) = (1,0,0,0)
_SpecSocketBindPoseMat1 ("Spec Socket Bind Pose Mat 1", Vector) = (0,1,0,0)
_SpecSocketBindPoseMat2 ("Spec Socket Bind Pose Mat 2", Vector) = (0,0,1,0)
_SpecSocketBindPoseMat3 ("Spec Socket Bind Pose Mat 3", Vector) = (0,0,0,1)
_SpecSocketPosOffset ("Spec Socket Pos Offset", Vector) = (0,0,0,1)
_SpecSocketGPUAnimInstanceID ("Spec Socket GPUAnimInstanceID", Float) = 0
_SpecSocketTotalNumberOfBones ("Spec Socket TotalNumberOfBones", Float) = 0
_SpecSocketBoneIndex ("Spec Socket Bone Index", Float) = 0
_MainTex ("BaseMap", 2D) = "white" {}
_RTXGIEmissionScale ("RTXGIEmissionScale@RTX自发光强度", Range(0,3)) = 1
_RTXGIStylizedScale ("RTXGIStylizedScale@RTX风格化强度", Range(0,1)) = 1
}
SubShader {
Tags { "IGNOREPROJECTOR"="true" "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" }
LOD 0
Pass {
Name "RecoveredForward"
Tags { "LightMode"="UniversalForward" }
Cull Back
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
#pragma shader_feature_local _ _FRAME_REFLECTION

#if defined(SHADER_STAGE_VERTEX)
float4x4 _GlobalTimeParamsA;
float4x4 unity_MatrixVP;
float4x4 _PrevViewProjMatrix;
float4x4 _NonJitteredViewProjMatrix;
float4 unity_WorldTransformParams;
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4x4 unity_MatrixPreviousM;
float4 _TVNoiseTex_ST;
float2 _RollSpeed;
float _RandomNoise;
// Recovered with 3Dmigoto (timestamp omitted)









// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float3 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : COLOR0,
  float4 v4 : TEXCOORD0,
  float4 v5 : TEXCOORD1,
  float2 v6 : TEXCOORD2,
  out float4 o0 : TEXCOORD0,
  out float4 o1 : TEXCOORD1,
  out float4 o2 : TEXCOORD2,
  out float4 o3 : TEXCOORD3,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD8,
  out float4 o7 : TEXCOORD6,
  out float4 o8 : TEXCOORD7,
  out float4 o9 : SV_POSITION0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v4.xy;
  o0.zw = v5.xy;
  o1.xy = v6.xy;
  o1.z = v3.z;
  o1.w = 0;
  r0.x = (unity_WorldTransformParams.w) * v2.w;
  r0.yzw = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r0.yzw = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r0.yzw;
  r0.yzw = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r0.yzw;
  r1.x = dot(r0.yzw, r0.yzw);
  r1.x = max(1.17549435e-38, r1.x);
  r1.x = rsqrt(r1.x);
  r0.yzw = r1.xxx * r0.yzw;
  r1.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r1.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r1.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.xyz = r1.zxy * r0.zwy;
  r2.xyz = r1.yzx * r0.wyz + -r2.xyz;
  o5.xyz = r0.yzw;
  o2.xyz = r2.xyz * r0.xxx;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx;
  r2.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = r2.xyz + r0.xyz;
  r2.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz;
  r0.xyz = r2.xyz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  o2.w = r0.z;
  r2.xy = frac((float2(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3])));
  r2.zw = r2.xy * (float2(_RandomNoise,_RandomNoise)) + (float2(_RollSpeed.x,_RollSpeed.y));
  r2.zw = (float2(_GlobalTimeParamsA[0][1],_GlobalTimeParamsA[0][1])) * r2.zw;
  r2.zw = frac(r2.zw);
  r3.xy = v4.xy * (float2(_TVNoiseTex_ST.x,_TVNoiseTex_ST.y)) + (float2(_TVNoiseTex_ST.z,_TVNoiseTex_ST.w));
  r2.xy = r2.xy * (float2(_RandomNoise,_RandomNoise)) + r3.xy;
  o3.zw = r2.xy + r2.zw;
  r0.w = cmp(0.5 < v3.x);
  o3.x = r0.w ? 1.000000 : 0;
  r2.x = cmp(v3.y < 0.5);
  r0.w = r0.w ? r2.x : 0;
  r2.x = r0.w ? 1.000000 : 0;
  o3.y = r2.x;
  o7.z = r2.x;
  o4.xyz = r1.xyz;
  o4.w = r0.x;
  o5.w = r0.y;
  r2.x = r1.y * r1.y;
  r2.x = r1.x * r1.x + -r2.x;
  r3.xyzw = r1.xyzz * r1.yzzx;
  r4.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r3.xyzw);
  r4.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r3.xyzw);
  r4.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r3.xyzw);
  r2.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r2.xxx + r4.xyz;
  r1.w = 1;
  r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r1.xyzw);
  r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r1.xyzw);
  r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r1.xyzw);
  r1.xyz = r3.xyz + r2.xyz;
  o6.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyzw = (float4(_NonJitteredViewProjMatrix[0][0],_NonJitteredViewProjMatrix[1][0],_NonJitteredViewProjMatrix[2][0],_NonJitteredViewProjMatrix[3][0])) * r0.xxxx;
  r2.xyzw = (float4(_NonJitteredViewProjMatrix[0][1],_NonJitteredViewProjMatrix[1][1],_NonJitteredViewProjMatrix[2][1],_NonJitteredViewProjMatrix[3][1])) * r0.yyyy;
  r1.xyzw = r2.xyzw + r1.xyzw;
  r2.xyzw = (float4(_NonJitteredViewProjMatrix[0][2],_NonJitteredViewProjMatrix[1][2],_NonJitteredViewProjMatrix[2][2],_NonJitteredViewProjMatrix[3][2])) * r0.zzzz;
  r1.xyzw = r2.xyzw + r1.xyzw;
  r1.xyzw = (float4(_NonJitteredViewProjMatrix[0][3],_NonJitteredViewProjMatrix[1][3],_NonJitteredViewProjMatrix[2][3],_NonJitteredViewProjMatrix[3][3])) + r1.xyzw;
  o7.xyw = r1.xyw;
  r2.xyzw = (float4(unity_MatrixPreviousM[0][1],unity_MatrixPreviousM[1][1],unity_MatrixPreviousM[2][1],unity_MatrixPreviousM[3][1])) * v0.yyyy;
  r2.xyzw = (float4(unity_MatrixPreviousM[0][0],unity_MatrixPreviousM[1][0],unity_MatrixPreviousM[2][0],unity_MatrixPreviousM[3][0])) * v0.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixPreviousM[0][2],unity_MatrixPreviousM[1][2],unity_MatrixPreviousM[2][2],unity_MatrixPreviousM[3][2])) * v0.zzzz + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixPreviousM[0][3],unity_MatrixPreviousM[1][3],unity_MatrixPreviousM[2][3],unity_MatrixPreviousM[3][3])) + r2.xyzw;
  r3.xyz = (float3(_PrevViewProjMatrix[0][1],_PrevViewProjMatrix[1][1],_PrevViewProjMatrix[3][1])) * r2.yyy;
  r3.xyz = (float3(_PrevViewProjMatrix[0][0],_PrevViewProjMatrix[1][0],_PrevViewProjMatrix[3][0])) * r2.xxx + r3.xyz;
  r2.xyz = (float3(_PrevViewProjMatrix[0][2],_PrevViewProjMatrix[1][2],_PrevViewProjMatrix[3][2])) * r2.zzz + r3.xyz;
  o8.xyw = (float3(_PrevViewProjMatrix[0][3],_PrevViewProjMatrix[1][3],_PrevViewProjMatrix[3][3])) * r2.www + r2.xyz;
  o8.z = 0;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx;
  r3.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r4.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz;
  r2.xyzw = r3.xyzw + r2.xyzw;
  r2.xyzw = r2.xyzw + r4.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r2.xyzw;
  o9.xyzw = r2.xyzw;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"



float4 _GlobalSceneEffectParams;
float4 _GlobalLightParams;
float4 _GlobalLightParams2;




int _EnvLightCount;
int g_iLog2NumClusters;
int _NumTileClusteredX;
int _NumTileClusteredY;
float g_fClustBase;
float4 _SceneUserLut_Params;
float _SceneLutContribution;
float4 _ExposureParams;
float4x4 _FXCC_LutToneParams;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart4;
float4x4 _SceneWeatherParamsPart5;
float4x4 _SceneWeatherParamsPart6;
float4x4 _SceneFogParamsPart1;
float4x4 _SceneFogParamsPart2;
float4x4 _SceneFogParamsPart3;
float4x4 _SceneFogParamsPart4;







float4 _BaseMap_ST;
float4 _CustomScreenMap_ST;
float4 _CustomScreenMapSeq_ST;
float4 _CustomScreenMap2_ST;
float4 _CustomScreenMapSeq2_ST;
float4 _IndicatorLightTex_ST;
float _TurnOn_TAA;
float4 _EmissionColor;
float4 _IndLightColor0;
float4 _IndLightColor1;
float4 _IndLightColor2;
float4 _IndLightColor3;
float4 _IndLightColor4;
float4 _IndLightColor5;
float4 _IndLightColor6;
float4 _IndLightColor7;
float4 _TVNoiseColor;
float4 _Color;
float4 _ScreenBaseColor;
float4 _ScreenColor;
float4 _ScreenColor2;
float _TurnOffScreen;
float _ScreenBlendMode2;
float _Smoothness;
float _Metallic;
float _ScreenSmoothness;
float _ScreenMetallic;
float _SCC_Hue;
float _SCC_Saturation;
float _SCC_Value;
float _SCC_ContrastMidPoint;
float _SCC_Contrast;
float _UVAnimationForSequence;
float _SCC_Hue2;
float _SCC_Saturation2;
float _SCC_Value2;
float _SCC_ContrastMidPoint2;
float _SCC_Contrast2;
float _UVAnimationForSequence2;
float _Emission;
float _UseIndicatorLights;
float _ShadowAffectsScreen;
float _ForceWrapRepeat;
float _ForceWrapRepeat2;
float _TVNoise;
float _SeparateEmission;
float _EmissionApplyLUT;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _PreIntegratedFGD_GGXDisneyDiffuse;

TextureCubeArray<float4> _EnvCubemapTextures;

Texture2D<float4> _SceneUserLut;

Texture2D<float4> _TVNoiseTex;

Texture2D<float4> _IndicatorLightTex;

Texture2D<float4> _ScreenMaskTex;

Texture2D<float4> _MaskTex;

Texture2D<float4> _ScreenBumpMap;

Texture2D<float4> _BumpMap;

Texture2D<float4> _ScreenBaseMap;

Texture2D<float4> _ScreenMap2;

Texture2D<float4> _ScreenMap;

Texture2D<float4> _BaseMap;

Texture2D<float4> _ScreenSpaceShadowTexture;

struct t2_t {
  float val[13];
};
StructuredBuffer<t2_t> _EnvLightDatas;

struct t1_t {
  float val[1];
};
StructuredBuffer<t1_t> g_vLayeredOffsetsBuffer;

struct t0_t {
  float val[1];
};
StructuredBuffer<t0_t> g_vLightListGlobal;

SamplerState sampler_ScreenMaskTex;

SamplerState sampler_MaskTex;

SamplerState sampler_ScreenBumpMap;

SamplerState sampler_BumpMap;

SamplerState sampler_ScreenBaseMap;

SamplerState sampler_ScreenMap;

SamplerState sampler_BaseMap;

SamplerState sampler_Recovered_Trilinear_ClampU_ClampV_ClampW;

SamplerState sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW;

SamplerState sampler_Recovered_Linear_ClampU_ClampV_ClampW;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : TEXCOORD0,
  float4 v1 : TEXCOORD1,
  float4 v2 : TEXCOORD2,
  float4 v3 : TEXCOORD3,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD8,
  float4 v7 : TEXCOORD6,
  float4 v8 : TEXCOORD7,
  float4 v9 : SV_POSITION0,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp(0.5 < v3.x);
  r0.y = r0.x ? 1 : 0;
  r0.zw = v0.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r1.xyz = _MaskTex.Sample(sampler_MaskTex, r0.zw).xyz;
  r2.xyz = _ScreenMaskTex.Sample(sampler_ScreenMaskTex, r0.zw).xyz;
  r2.xyz = r2.xyz + -r1.xyz;
  r1.xyz = r0.yyy * r2.xyz + r1.xyz;
  r2.xy = (float2(_ScreenMetallic,_ScreenSmoothness)) + -(float2(_Metallic,_Smoothness));
  r2.xy = r0.yy * r2.xy + (float2(_Metallic,_Smoothness));
  r1.w = r2.x * r1.x;
  r1.y = 1 + -r1.y;
  r1.y = -r1.y * r2.y + 1;
  r1.y = max(0.00999999978, r1.y);
  r2.yzw = _BaseMap.Sample(sampler_BaseMap, r0.zw).xyz;
  r2.yzw = (float3(_Color.x,_Color.y,_Color.z)) * r2.yzw;
  r3.xyz = _ScreenBaseMap.Sample(sampler_ScreenBaseMap, r0.zw).xyz;
  r3.xyz = r3.xyz * (float3(_ScreenBaseColor.x,_ScreenBaseColor.y,_ScreenBaseColor.z)) + -r2.yzw;
  r2.yzw = r0.yyy * r3.xyz + r2.yzw;
  r3.xyz = _BumpMap.Sample(sampler_BumpMap, r0.zw).xyw;
  r4.xyz = _ScreenBumpMap.Sample(sampler_ScreenBumpMap, r0.zw).xyw;
  r4.xyz = r4.xyz + -r3.xyz;
  r3.yzw = r0.yyy * r4.xyz + r3.xyz;
  r3.x = r3.w * r3.y;
  r0.yz = r3.xz * float2(2,2) + float2(-1,-1);
  r0.w = dot(r0.yz, r0.yz);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r3.xyz = v2.xyz * r0.zzz;
  r3.xyz = r0.yyy * v5.xyz + r3.xyz;
  r0.yzw = r0.www * v4.xyz + r3.xyz;
  r3.x = dot(r0.yzw, r0.yzw);
  r3.x = rsqrt(r3.x);
  r4.xyz = r3.xxx * r0.yzw;
  r6.x = v4.w;
  r6.y = v5.w;
  r6.z = v2.w;
  r3.yzw = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r6.xyz;
  r4.w = dot(r3.yzw, r3.yzw);
  r4.w = sqrt(r4.w);
  r4.w = max(1.17549435e-38, r4.w);
  r3.yzw = r3.yzw / r4.www;
  r7.xy = (float2(_ScreenSize.z,_ScreenSize.w)) * v9.xy;
  r4.w = GetMainLight(TransformWorldToShadowCoord(r6.xyz)).shadowAttenuation;
  if (r0.x != 0) {
    r0.x = cmp((_TurnOffScreen) < 0.5);
    if (r0.x != 0) {
      r0.x = cmp(0.5 < (_UVAnimationForSequence));
      r7.xy = v0.xy * (float2(_CustomScreenMapSeq_ST.x,_CustomScreenMapSeq_ST.y)) + (float2(_CustomScreenMapSeq_ST.z,_CustomScreenMapSeq_ST.w));
      r7.xy = r0.xx ? r7.xy : v0.xy;
      r7.xy = r7.xy * (float2(_CustomScreenMap_ST.x,_CustomScreenMap_ST.y)) + (float2(_CustomScreenMap_ST.z,_CustomScreenMap_ST.w));
      r5.w = ~(int)r0.x;
      r7.zw = cmp(float2(0.5,0.5) < (float2(_ForceWrapRepeat,_ForceWrapRepeat2)));
      r5.w = r7.z ? r5.w : 0;
      r8.xy = frac(r7.xy);
      r7.xy = r5.ww ? r8.xy : r7.xy;
      r8.xy = cmp(r7.xy < (float2(_CustomScreenMap_ST.z,_CustomScreenMap_ST.w)));
      r5.w = (int)r8.y | (int)r8.x;
      r8.xy = (float2(_CustomScreenMap_ST.x,_CustomScreenMap_ST.y)) + (float2(_CustomScreenMap_ST.z,_CustomScreenMap_ST.w));
      r8.xy = cmp(r8.xy < r7.xy);
      r7.z = (int)r8.y | (int)r8.x;
      r5.w = (int)r5.w | (int)r7.z;
      r0.x = r0.x ? r5.w : 0;
      if (r0.x == 0) {
        r8.xyzw = _ScreenMap.Sample(sampler_ScreenMap, r7.xy).xyzw;
        r9.xyzw = (float4(_ScreenColor.w,_ScreenColor.x,_ScreenColor.y,_ScreenColor.z)) * r8.wxyz;
        r0.x = 0.5 * (_SCC_Hue);
        r7.x = abs(r0.x);
        r7.yz = abs((float2(_SCC_Saturation,_SCC_Value)));
        r0.x = dot(float3(1,1,1), r7.xyz);
        r0.x = cmp(0.00999999978 < r0.x);
        r5.w = cmp(r9.z >= r9.w);
        r5.w = r5.w ? 1.000000 : 0;
        r10.xy = r9.wz;
        r10.zw = float2(-1,0.666666687);
        r8.xy = r8.yz * (float2(_ScreenColor.y,_ScreenColor.z)) + -r10.xy;
        r8.zw = float2(1,-1);
        r8.xyzw = r5.wwww * r8.xyzw + r10.xyzw;
        r5.w = cmp(r9.y >= r8.x);
        r5.w = r5.w ? 1.000000 : 0;
        r10.xyz = r8.xyw;
        r10.w = r9.y;
        r8.xyw = r10.wyx;
        r8.xyzw = r8.xyzw + -r10.xyzw;
        r8.xyzw = r5.wwww * r8.yzxw + r10.yzxw;
        r5.w = min(r8.w, r8.x);
        r5.w = r8.z + -r5.w;
        r7.x = r8.w + -r8.x;
        r7.y = r5.w * 6 + 9.99999975e-05;
        r7.x = r7.x / r7.y;
        r7.x = r8.y + r7.x;
        r7.y = 9.99999975e-05 + r8.z;
        r8.y = r5.w / r7.y;
        r7.x = (_SCC_Hue) * 0.5 + abs(r7.x);
        r7.yz = (float2(_SCC_Saturation,_SCC_Value)) + r8.yz;
        r7.xyz = max(float3(0.00999999978,0.00999999978,0.00999999978), r7.xyz);
        r8.xyz = float3(1,0.666666687,0.333333343) + r7.xxx;
        r8.xyz = frac(r8.xyz);
        r8.xyz = r8.xyz * float3(6,6,6) + float3(-3,-3,-3);
        r8.xyz = saturate(float3(-1,-1,-1) + abs(r8.xyz));
        r8.xyz = float3(-1,-1,-1) + r8.xyz;
        r8.xyz = r7.yyy * r8.xyz + float3(1,1,1);
        r7.xyz = r8.xyz * r7.zzz;
        r7.xyz = r0.xxx ? r7.xyz : r9.yzw;
        r7.xyz = -(float3(_SCC_ContrastMidPoint,_SCC_ContrastMidPoint,_SCC_ContrastMidPoint)) + r7.xyz;
        r7.xyz = r7.xyz * (float3(_SCC_Contrast,_SCC_Contrast,_SCC_Contrast)) + (float3(_SCC_ContrastMidPoint,_SCC_ContrastMidPoint,_SCC_ContrastMidPoint));
        r7.xyz = max(float3(0,0,0), r7.xyz);
      } else {
        r7.xyz = float3(0,0,0);
        r9.x = 0;
      }
      r8.xyz = r9.xxx * r7.xyz;
      r0.x = cmp(0.5 < (_UVAnimationForSequence2));
      r9.yz = v0.xy * (float2(_CustomScreenMapSeq2_ST.x,_CustomScreenMapSeq2_ST.y)) + (float2(_CustomScreenMapSeq2_ST.z,_CustomScreenMapSeq2_ST.w));
      r9.yz = r0.xx ? r9.yz : v0.xy;
      r9.yz = r9.yz * (float2(_CustomScreenMap2_ST.x,_CustomScreenMap2_ST.y)) + (float2(_CustomScreenMap2_ST.z,_CustomScreenMap2_ST.w));
      r5.w = ~(int)r0.x;
      r5.w = r7.w ? r5.w : 0;
      r10.xy = frac(r9.yz);
      r9.yz = r5.ww ? r10.xy : r9.yz;
      r10.xy = cmp(r9.yz < (float2(_CustomScreenMap2_ST.z,_CustomScreenMap2_ST.w)));
      r5.w = (int)r10.y | (int)r10.x;
      r10.xy = (float2(_CustomScreenMap2_ST.x,_CustomScreenMap2_ST.y)) + (float2(_CustomScreenMap2_ST.z,_CustomScreenMap2_ST.w));
      r10.xy = cmp(r10.xy < r9.yz);
      r7.w = (int)r10.y | (int)r10.x;
      r5.w = (int)r5.w | (int)r7.w;
      r0.x = r0.x ? r5.w : 0;
      if (r0.x == 0) {
        r10.xyzw = _ScreenMap2.Sample(sampler_ScreenMap, r9.yz).xyzw;
        r11.xyzw = (float4(_ScreenColor2.w,_ScreenColor2.x,_ScreenColor2.y,_ScreenColor2.z)) * r10.wxyz;
        r0.x = 0.5 * (_SCC_Hue2);
        r12.x = abs(r0.x);
        r12.yz = abs((float2(_SCC_Saturation2,_SCC_Value2)));
        r0.x = dot(float3(1,1,1), r12.xyz);
        r0.x = cmp(0.00999999978 < r0.x);
        r5.w = cmp(r11.z >= r11.w);
        r5.w = r5.w ? 1.000000 : 0;
        r12.xy = r11.wz;
        r12.zw = float2(-1,0.666666687);
        r10.xy = r10.yz * (float2(_ScreenColor2.y,_ScreenColor2.z)) + -r12.xy;
        r10.zw = float2(1,-1);
        r10.xyzw = r5.wwww * r10.xyzw + r12.xyzw;
        r5.w = cmp(r11.y >= r10.x);
        r5.w = r5.w ? 1.000000 : 0;
        r12.xyz = r10.xyw;
        r12.w = r11.y;
        r10.xyw = r12.wyx;
        r10.xyzw = r10.xyzw + -r12.xyzw;
        r10.xyzw = r5.wwww * r10.yzxw + r12.yzxw;
        r5.w = min(r10.w, r10.x);
        r5.w = r10.z + -r5.w;
        r7.w = r10.w + -r10.x;
        r8.w = r5.w * 6 + 9.99999975e-05;
        r7.w = r7.w / r8.w;
        r7.w = r10.y + r7.w;
        r8.w = 9.99999975e-05 + r10.z;
        r10.y = r5.w / r8.w;
        r12.x = (_SCC_Hue2) * 0.5 + abs(r7.w);
        r12.yz = (float2(_SCC_Saturation2,_SCC_Value2)) + r10.yz;
        r9.yzw = max(float3(0.00999999978,0.00999999978,0.00999999978), r12.xyz);
        r10.xyz = float3(1,0.666666687,0.333333343) + r9.yyy;
        r10.xyz = frac(r10.xyz);
        r10.xyz = r10.xyz * float3(6,6,6) + float3(-3,-3,-3);
        r10.xyz = saturate(float3(-1,-1,-1) + abs(r10.xyz));
        r10.xyz = float3(-1,-1,-1) + r10.xyz;
        r10.xyz = r9.zzz * r10.xyz + float3(1,1,1);
        r9.yzw = r10.xyz * r9.www;
        r9.yzw = r0.xxx ? r9.yzw : r11.yzw;
        r9.yzw = -(float3(_SCC_ContrastMidPoint2,_SCC_ContrastMidPoint2,_SCC_ContrastMidPoint2)) + r9.yzw;
        r9.yzw = r9.yzw * (float3(_SCC_Contrast2,_SCC_Contrast2,_SCC_Contrast2)) + (float3(_SCC_ContrastMidPoint2,_SCC_ContrastMidPoint2,_SCC_ContrastMidPoint2));
        r9.yzw = max(float3(0,0,0), r9.yzw);
      } else {
        r9.yzw = float3(0,0,0);
        r11.x = 0;
      }
      r0.x = saturate(1 + -r11.x);
      r10.xy = cmp((float2(_ScreenBlendMode2,_ScreenBlendMode2)) < float2(2.5,1.5));
      r5.w = cmp(0.5 < (_ScreenBlendMode2));
      r5.w = r5.w ? 1 : r0.x;
      r11.yzw = saturate(r11.xxx * r8.xyz);
      r0.x = r10.y ? r5.w : r0.x;
      r10.yzw = r10.yyy ? r11.xxx : r11.yzw;
      r10.yzw = r10.yzw * r9.yzw;
      r10.yzw = saturate(r8.xyz * r0.xxx + r10.yzw);
      r9.yzw = float3(-0.5,-0.5,-0.5) + r9.yzw;
      r9.yzw = r11.xxx * r9.yzw + float3(0.5,0.5,0.5);
      r11.xyz = r9.yzw * r8.xyz;
      r12.xyz = r11.xyz + r11.xyz;
      r7.xyz = -r7.xyz * r9.xxx + float3(1,1,1);
      r7.xyz = r7.xyz + r7.xyz;
      r9.xyz = float3(1,1,1) + -r9.yzw;
      r7.xyz = -r7.xyz * r9.xyz + float3(1,1,1);
      r8.xyz = cmp(r8.xyz >= float3(0.5,0.5,0.5));
      r8.xyz = r8.xyz ? float3(1,1,1) : 0;
      r7.xyz = -r11.xyz * float3(2,2,2) + r7.xyz;
      r7.xyz = r8.xyz * r7.xyz + r12.xyz;
      r7.xyz = r10.xxx ? r10.yzw : r7.xyz;
    } else {
      r7.xyz = float3(0,0,0);
    }
    r0.x = cmp(0.5 < (_TVNoise));
    if (r0.x != 0) {
      r8.xyz = _TVNoiseTex.Sample(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v3.zw).xyz;
      r7.xyz = r8.xyz * (float3(_TVNoiseColor.x,_TVNoiseColor.y,_TVNoiseColor.z)) + r7.xyz;
    }
    r0.x = 1 + -(_ShadowAffectsScreen);
    r0.x = r4.w * (_ShadowAffectsScreen) + r0.x;
    r7.xyz = r7.xyz * r0.xxx;
  } else {
    r8.xy = cmp(float2(0.5,0.5) < (float2(_Emission,_UseIndicatorLights)));
    if (r8.x != 0) {
      r8.xzw = (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z)) * r1.zzz;
      r7.xyz = r8.xzw * r2.yzw;
    } else {
      r7.xyz = float3(0,0,0);
    }
    if (r8.y != 0) {
      r8.xy = v0.xy * (float2(_IndicatorLightTex_ST.x,_IndicatorLightTex_ST.y)) + (float2(_IndicatorLightTex_ST.z,_IndicatorLightTex_ST.w));
      r8.xy = _IndicatorLightTex.Sample(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r8.xy).xy;
      r9.xyzw = cmp(float4(0.111111112,0.222222224,0.333333343,0.444444448) < r8.xxxx);
      r10.xyz = r9.xxx ? (float3(_IndLightColor0.x,_IndLightColor0.y,_IndLightColor0.z)) : 0;
      r10.xyz = r9.yyy ? (float3(_IndLightColor1.x,_IndLightColor1.y,_IndLightColor1.z)) : r10.xyz;
      r9.xyz = r9.zzz ? (float3(_IndLightColor2.x,_IndLightColor2.y,_IndLightColor2.z)) : r10.xyz;
      r9.xyz = r9.www ? (float3(_IndLightColor3.x,_IndLightColor3.y,_IndLightColor3.z)) : r9.xyz;
      r10.xyzw = cmp(float4(0.555555582,0.666666687,0.777777791,0.888888896) < r8.xxxx);
      r8.xzw = r10.xxx ? (float3(_IndLightColor4.x,_IndLightColor4.y,_IndLightColor4.z)) : r9.xyz;
      r8.xzw = r10.yyy ? (float3(_IndLightColor5.x,_IndLightColor5.y,_IndLightColor5.z)) : r8.xzw;
      r8.xzw = r10.zzz ? (float3(_IndLightColor6.x,_IndLightColor6.y,_IndLightColor6.z)) : r8.xzw;
      r8.xzw = r10.www ? (float3(_IndLightColor7.x,_IndLightColor7.y,_IndLightColor7.z)) : r8.xzw;
      r7.xyz = r8.xzw * r8.yyy + r7.xyz;
    }
  }

  InputData tvLighting=(InputData)0;
  tvLighting.positionWS=float3(v4.w,v5.w,v2.w);
  tvLighting.normalWS=SafeNormalize(r4.xyz);
  tvLighting.viewDirectionWS=SafeNormalize(_WorldSpaceCameraPos-tvLighting.positionWS);
  tvLighting.shadowCoord=TransformWorldToShadowCoord(tvLighting.positionWS);
  tvLighting.vertexLighting=VertexLighting(tvLighting.positionWS,tvLighting.normalWS);
  tvLighting.bakedGI=SampleSH(tvLighting.normalWS);
  tvLighting.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(v9.xy);
  tvLighting.shadowMask=half4(1,1,1,1);
  SurfaceData tvSurface=(SurfaceData)0;
  tvSurface.albedo=max(r2.yzw,0);
  tvSurface.metallic=saturate(r1.w);
  tvSurface.smoothness=saturate(1-r1.y);
  tvSurface.normalTS=half3(0,0,1);
  tvSurface.occlusion=1;
  tvSurface.emission=max(r7.xyz,0);
  tvSurface.alpha=1;
  o0=UniversalFragmentPBR(tvLighting,tvSurface);
  o0.rgb=MixFog(o0.rgb,ComputeFogFactor(TransformWorldToHClip(tvLighting.positionWS).z));
  o1=0;
  return;
}

float4 ForwardFragment(float4 v0 : TEXCOORD0,
float4 v1 : TEXCOORD1,
float4 v2 : TEXCOORD2,
float4 v3 : TEXCOORD3,
float4 v4 : TEXCOORD4,
float4 v5 : TEXCOORD5,
float4 v6 : TEXCOORD8,
float4 v7 : TEXCOORD6,
float4 v8 : TEXCOORD7,
float4 v9 : SV_POSITION0) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,v7,v8,v9,g0,g1);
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
ColorMask RGBA
AlphaToMask Off
Offset 0, 0
HLSLPROGRAM
#pragma target 5.0
#pragma vertex RecoveredMain
#pragma fragment RecoveredMain
#pragma shader_feature_local _ _FRAME_REFLECTION
#if defined(SHADER_STAGE_VERTEX)
float _ShadowPancaking;
float4 _ShadowBias;
float3 _LightDirection;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
// Recovered with 3Dmigoto (timestamp omitted)







// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  out float4 o0 : SV_POSITION0)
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
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r0.xyzw;
  o0.z = min(r0.z, r0.w);
  o0.xyw = r0.xyw;
  return;
}
#else

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : SV_POSITION0,
  out float4 o0 : SV_TARGET0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif

ENDHLSL
}
}
Fallback Off
}