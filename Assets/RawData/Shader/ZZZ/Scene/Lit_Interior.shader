Shader "ZZZ/Scene/Lit_Interior" {
Properties {
_BaseColor ("Base Color", Color) = (1,1,1,1)
_BaseColorIntensity ("颜色强度", Range(0.5,10)) = 1
_BaseMap ("Albedo", 2D) = "white" {}
_Smoothness ("Smoothness", Range(0,1)) = 0.5
_Cutoff ("Alpha Clipping", Range(0,1)) = 1
_MetallicGlossMap ("MaskMap (模糊强度, 粗糙度, 自发光)", 2D) = "black" {}
_SpecularColor ("Specular", Color) = (0.2,0.2,0.2,1)
_BumpMap ("Normal Map", 2D) = "bump" {}
_RoomTex ("白天假内景图", 2D) = "white" {}
_RoomTexBlurred ("模糊的白天假内景图 RGB", 2D) = "white" {}
_RoomNightTex ("黑夜假内景图", 2D) = "white" {}
_RoomNightTexBlurred ("模糊的黑夜假内景图", 2D) = "white" {}
_BlindsTex ("Blinds Texture", 2D) = "black" {}
_Rooms ("Room Atlas Rows & Cols (X,Y) Index (Z,W)", Vector) = (1,1,-1,-1)
_RoomDepth ("Room Depth", Range(0.001,0.999)) = 0.5
_FresnelScale ("Fresnel Scale", Range(0,10)) = 1
_BlurScale ("Blur Scale", Range(0,1)) = 0
_UVCenterCompress ("UV Center Compress", Range(0,2)) = 1
_WorldScale ("World Scale For Normal", Vector) = (1,1,1,1)
_LODFadeFromDistance ("LOD开始过渡距离", Range(0,100)) = 10
_LODFadeDistance ("LOD过渡长度", Range(0,100)) = 10
_CGLayerOutputSceneStencil ("CGLayerOutputSceneStencil", Float) = 64
_RTXGIEmissionScale ("RTX自发光强度", Range(0,3)) = 1
_RTXGIStylizedScale ("RTX风格化强度", Range(0,1)) = 1
_RTXSpecularIntensity ("RTX反射强度", Range(0.1,20)) = 1
_RTXFresnel ("RTX反射菲尼尔系数", Range(0.1,5)) = 2
_RTXMinReflectionIntensity ("RTX反射最小反射强度(忽略菲尼尔)", Range(0,1)) = 0
_MainTex ("BaseMap", 2D) = "white" {}
}
SubShader {
Tags { "IGNOREPROJECTOR"="true" "QUEUE"="Geometry" "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" }
LOD 0
Pass {
Name "RecoveredForward"
Tags { "LightMode"="UniversalForward" }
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
#pragma only_renderers d3d11
#pragma vertex RecoveredMain
#pragma fragment ForwardFragment
#pragma multi_compile_fog
#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
#pragma multi_compile_fragment _ _SHADOWS_SOFT

#if defined(SHADER_STAGE_VERTEX)
float3 _WorldSpaceCameraPos;
float4x4 unity_MatrixVP;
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
float4 _CascadeShadowSplitSpheres0;
float4 _CascadeShadowSplitSpheres1;
float4 _CascadeShadowSplitSpheres2;
float4 _CascadeShadowSplitSpheres3;
float4 _CascadeShadowSplitSphereRadii;
float4x4 _MainLightWorldToShadow[5];
float4 _BaseMap_ST;
float4 _RoomTex_ST;
float4 _Rooms;
float3 _WorldScale;
float4 RecoveredCB2(int index) { switch(index) { case 0: return float4(_MainLightWorldToShadow[0][0][0],_MainLightWorldToShadow[0][1][0],_MainLightWorldToShadow[0][2][0],_MainLightWorldToShadow[0][3][0]);
case 1: return float4(_MainLightWorldToShadow[0][0][1],_MainLightWorldToShadow[0][1][1],_MainLightWorldToShadow[0][2][1],_MainLightWorldToShadow[0][3][1]);
case 2: return float4(_MainLightWorldToShadow[0][0][2],_MainLightWorldToShadow[0][1][2],_MainLightWorldToShadow[0][2][2],_MainLightWorldToShadow[0][3][2]);
case 3: return float4(_MainLightWorldToShadow[0][0][3],_MainLightWorldToShadow[0][1][3],_MainLightWorldToShadow[0][2][3],_MainLightWorldToShadow[0][3][3]);
case 4: return float4(_MainLightWorldToShadow[1][0][0],_MainLightWorldToShadow[1][1][0],_MainLightWorldToShadow[1][2][0],_MainLightWorldToShadow[1][3][0]);
case 5: return float4(_MainLightWorldToShadow[1][0][1],_MainLightWorldToShadow[1][1][1],_MainLightWorldToShadow[1][2][1],_MainLightWorldToShadow[1][3][1]);
case 6: return float4(_MainLightWorldToShadow[1][0][2],_MainLightWorldToShadow[1][1][2],_MainLightWorldToShadow[1][2][2],_MainLightWorldToShadow[1][3][2]);
case 7: return float4(_MainLightWorldToShadow[1][0][3],_MainLightWorldToShadow[1][1][3],_MainLightWorldToShadow[1][2][3],_MainLightWorldToShadow[1][3][3]);
case 8: return float4(_MainLightWorldToShadow[2][0][0],_MainLightWorldToShadow[2][1][0],_MainLightWorldToShadow[2][2][0],_MainLightWorldToShadow[2][3][0]);
case 9: return float4(_MainLightWorldToShadow[2][0][1],_MainLightWorldToShadow[2][1][1],_MainLightWorldToShadow[2][2][1],_MainLightWorldToShadow[2][3][1]);
case 10: return float4(_MainLightWorldToShadow[2][0][2],_MainLightWorldToShadow[2][1][2],_MainLightWorldToShadow[2][2][2],_MainLightWorldToShadow[2][3][2]);
case 11: return float4(_MainLightWorldToShadow[2][0][3],_MainLightWorldToShadow[2][1][3],_MainLightWorldToShadow[2][2][3],_MainLightWorldToShadow[2][3][3]);
case 12: return float4(_MainLightWorldToShadow[3][0][0],_MainLightWorldToShadow[3][1][0],_MainLightWorldToShadow[3][2][0],_MainLightWorldToShadow[3][3][0]);
case 13: return float4(_MainLightWorldToShadow[3][0][1],_MainLightWorldToShadow[3][1][1],_MainLightWorldToShadow[3][2][1],_MainLightWorldToShadow[3][3][1]);
case 14: return float4(_MainLightWorldToShadow[3][0][2],_MainLightWorldToShadow[3][1][2],_MainLightWorldToShadow[3][2][2],_MainLightWorldToShadow[3][3][2]);
case 15: return float4(_MainLightWorldToShadow[3][0][3],_MainLightWorldToShadow[3][1][3],_MainLightWorldToShadow[3][2][3],_MainLightWorldToShadow[3][3][3]);
case 16: return float4(_MainLightWorldToShadow[4][0][0],_MainLightWorldToShadow[4][1][0],_MainLightWorldToShadow[4][2][0],_MainLightWorldToShadow[4][3][0]);
case 17: return float4(_MainLightWorldToShadow[4][0][1],_MainLightWorldToShadow[4][1][1],_MainLightWorldToShadow[4][2][1],_MainLightWorldToShadow[4][3][1]);
case 18: return float4(_MainLightWorldToShadow[4][0][2],_MainLightWorldToShadow[4][1][2],_MainLightWorldToShadow[4][2][2],_MainLightWorldToShadow[4][3][2]);
case 19: return float4(_MainLightWorldToShadow[4][0][3],_MainLightWorldToShadow[4][1][3],_MainLightWorldToShadow[4][2][3],_MainLightWorldToShadow[4][3][3]);
case 20: return float4(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z,_CascadeShadowSplitSpheres0.w);
case 21: return float4(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z,_CascadeShadowSplitSpheres1.w);
case 22: return float4(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z,_CascadeShadowSplitSpheres2.w);
case 23: return float4(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z,_CascadeShadowSplitSpheres3.w);
case 24: return float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w); } return 0; }
// Recovered with 3Dmigoto (timestamp omitted)











// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : TEXCOORD0,
  float4 v4 : TEXCOORD2,
  out float4 o0 : TEXCOORD0,
  out float4 o1 : TEXCOORD1,
  out float4 o2 : TEXCOORD2,
  out float4 o3 : TEXCOORD3,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float3 o6 : TEXCOORD6,
  out float4 o7 : SV_POSITION0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v3.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  o0.zw = (float2(_Rooms.x,_Rooms.y)) * v4.xy;
  r0.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r0.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r0.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx;
  r2.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r1.xyz = r2.xyz + r1.xyz;
  r2.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz;
  r1.xyz = r2.xyz + r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r1.xyz;
  o1.w = r1.z;
  r2.x = dot(v2.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r2.y = dot(v2.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r2.z = dot(v2.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  r3.xyz = r2.yzx * r0.zxy;
  r3.xyz = r0.yzx * r2.zxy + -r3.xyz;
  r3.xyz = v2.www * r3.xyz;
  r3.xyz = (float3(unity_WorldTransformParams.w,unity_WorldTransformParams.w,unity_WorldTransformParams.w)) * r3.xyz;
  o2.xyz = r3.xyz;
  o2.w = r1.x;
  o3.xyz = r2.xyz;
  o3.w = r1.y;
  r4.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + r1.xyz;
  r4.x = dot(r4.xyz, r4.xyz);
  r5.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + r1.xyz;
  r4.y = dot(r5.xyz, r5.xyz);
  r5.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + r1.xyz;
  r4.z = dot(r5.xyz, r5.xyz);
  r5.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + r1.xyz;
  r4.w = dot(r5.xyz, r5.xyz);
  r4.xyzw = cmp(r4.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
  r5.xyz = r4.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
  r4.xyzw = r4.xyzw ? float4(1,1,1,1) : 0;
  r5.xyz = r4.yzw + r5.xyz;
  r4.yzw = max(float3(0,0,0), r5.xyz);
  r1.w = dot(r4.xyzw, float4(4,3,2,1));
  r1.w = 4 + -r1.w;
  r2.w = (uint)r1.w;
  o4.w = r1.w;
  r1.w = (uint)r2.w << 2;
  r4.xyz = RecoveredCB2((int)(r1.w+1)).xyz * r1.yyy;
  r4.xyz = RecoveredCB2((int)(r1.w+0)).xyz * r1.xxx + r4.xyz;
  r4.xyz = RecoveredCB2((int)(r1.w+2)).xyz * r1.zzz + r4.xyz;
  o4.xyz = RecoveredCB2((int)(r1.w+3)).xyz + r4.xyz;
  r4.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r1.xyz;
  r2.x = dot(r2.xyz, r4.xyz);
  r2.y = dot(r3.xyz, r4.xyz);
  r2.z = dot(r0.xyz, r4.xyz);
  r1.w = dot(r4.xyz, r4.xyz);
  o5.w = sqrt(r1.w);
  r2.xyz = -r2.xyz / (float3(_WorldScale.x,_WorldScale.y,_WorldScale.z));
  o5.xyz = (float3(_RoomTex_ST.x,_RoomTex_ST.y,_RoomTex_ST.x)) * r2.xyz;
  r1.w = r0.y * r0.y;
  r1.w = r0.x * r0.x + -r1.w;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r2.xyzw);
  r2.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r1.www + r3.xyz;
  r0.w = 1;
  r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r0.xyzw);
  r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r0.xyzw);
  r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r0.xyzw);
  r0.xyz = r3.xyz + r2.xyz;
  o6.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r1.xxxx;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r1.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r1.zzzz;
  r0.xyzw = r2.xyzw + r0.xyzw;
  r0.xyzw = r0.xyzw + r1.xyzw;
  o7.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r0.xyzw;
  return;
}
#else

float4 _MainLightPosition;
float4 _MainLightColor;
float4 _GlobalSceneEffectParams;
float4 _GlobalLightParams;
float4 _GlobalLightParams2;
float3 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ZBufferParams;
int _EnvLightCount;
int g_iLog2NumClusters;
int _NumTileClusteredX;
int _NumTileClusteredY;
float g_fClustBase;
float4 _RoomParams[16];
float4 _Interior_DayAndNight;
float4 _SceneUserLut_Params;
float _SceneLutContribution;
float4 _ExposureParams;
float4x4 _FXCC_LutToneParams;
float4x4 _SceneWeatherParamsPart6;
float4x4 _SceneFogParamsPart1;
float4x4 _SceneFogParamsPart2;
float4x4 _SceneFogParamsPart3;
float4x4 _SceneFogParamsPart4;
float4 _BaseColor;
float4 _Rooms;
float _BaseColorIntensity;
float _Smoothness;
float _RoomDepth;
float _FresnelScale;
float _BlurScale;
float _UVCenterCompress;
float _LODFadeFromDistance;
float _LODFadeDistance;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _PreIntegratedFGD_GGXDisneyDiffuse;

TextureCubeArray<float4> _EnvCubemapTextures;

Texture2D<float4> _SceneUserLut;

Texture2D<float4> _BlindsTex;

Texture2D<float4> _RoomNightTexBlurred;

Texture2D<float4> _RoomNightTex;

Texture2D<float4> _RoomTexBlurred;

Texture2D<float4> _RoomTex;

Texture2D<float4> _MetallicGlossMap;

Texture2D<float4> _BumpMap;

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

SamplerState sampler_BlindsTex;

SamplerState sampler_RoomNightTexBlurred;

SamplerState sampler_RoomNightTex;

SamplerState sampler_RoomTexBlurred;

SamplerState sampler_RoomTex;

SamplerState sampler_MetallicGlossMap;

SamplerState sampler_BumpMap;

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
  float4 v5 : TEXCOORD5,
  float3 v6 : TEXCOORD6,
  float4 v7 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = floor((float4(_Rooms.x,_Rooms.y,_Rooms.z,_Rooms.w)));
  r1.x = dot(r0.zw, float2(1,1));
  r1.x = cmp(r1.x < 0);
  r1.yz = floor(v0.zw);
  r0.zw = r1.xx ? r1.yz : r0.zw;
  r0.zw = (uint2)r0.zw;
  r0.zw = (uint2)r0.zw;
  r1.x = r0.w * r0.x + r0.z;
  r1.x = (int)r1.x;
  r1.y = cmp(15 < (int)r1.x);
  r1.z = cmp((int)r1.x < 0);
  r1.y = (int)r1.z | (int)r1.y;
  if (r1.y != 0) {
    o0.xyzw = float4(100,0,0,1);
    return;
  }
  r1.yz = frac(v0.xy);
  r1.w = cmp(0 < _RoomParams[((int)(r1.x+172)-172)].w);
  r1.x = r1.w ? _RoomParams[((int)(r1.x+172)-172)].w : (_RoomDepth);
  r1.x = 1 / r1.x;
  r1.x = -1 + r1.x;
  r2.xy = r1.yz * float2(2,2) + float2(-1,-1);
  r3.z = v5.z * -r1.x;
  r4.xy = float2(1,1) / v5.xy;
  r4.z = 1 / r3.z;
  r2.z = -1;
  r4.xyz = -r2.xyz * r4.xyz + abs(r4.xyz);
  r1.w = min(r4.x, r4.y);
  r1.w = min(r1.w, r4.z);
  r3.xy = v5.xy;
  r2.xyz = r1.www * r3.xyz + r2.xyz;
  r1.w = r2.z * 0.5 + 0.5;
  r1.x = r1.w * r1.x;
  r1.x = r1.x * (_UVCenterCompress) + 1;
  r1.xw = r2.xy / r1.xx;
  r1.xw = r1.xw * float2(0.5,0.5) + float2(0.5,0.5);
  r1.xw = r1.xw + r0.zw;
  r1.xw = r1.xw / r0.xy;
  r0.zw = r1.yz + r0.zw;
  r0.xy = r0.zw / r0.xy;
  r2.x = v2.w;
  r2.y = v3.w;
  r2.z = v1.w;
  r3.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r2.xyz;
  r0.z = dot(r3.xyz, r3.xyz);
  r0.w = sqrt(r0.z);
  r0.w = -(_LODFadeFromDistance) + r0.w;
  r0.w = max(0, r0.w);
  r0.w = r0.w / (_LODFadeDistance);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r4.xyz = _RoomTex.Sample(sampler_RoomTex, r1.xw).xyz;
  r5.xyz = _RoomNightTex.Sample(sampler_RoomNightTex, r1.xw).xyz;
  r6.xyz = _RoomTexBlurred.Sample(sampler_RoomTexBlurred, r1.xw).xyz;
  r1.xyz = _RoomNightTexBlurred.Sample(sampler_RoomNightTexBlurred, r1.xw).xyz;
  r5.xyz = r5.xyz + -r4.xyz;
  r4.xyz = (float3(_Interior_DayAndNight.x,_Interior_DayAndNight.x,_Interior_DayAndNight.x)) * r5.xyz + r4.xyz;
  r1.xyz = r1.xyz + -r6.xyz;
  r1.xyz = (float3(_Interior_DayAndNight.x,_Interior_DayAndNight.x,_Interior_DayAndNight.x)) * r1.xyz + r6.xyz;
  r5.xyzw = _BlindsTex.Sample(sampler_BlindsTex, r0.xy).xyzw;
  r6.xy = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, r0.xy).xy;
  r1.w = (_Smoothness) * (_Interior_DayAndNight.y);
  r3.w = 1 + -r6.y;
  r6.yzw = _BumpMap.Sample(sampler_BumpMap, r0.xy).xyw;
  r6.y = r6.w * r6.y;
  r0.xy = r6.yz * float2(2,2) + float2(-1,-1);
  r4.w = dot(r0.xy, r0.xy);
  r4.w = min(1, r4.w);
  r4.w = 1 + -r4.w;
  r4.w = sqrt(r4.w);
  r6.yzw = v2.xyz * r0.yyy;
  r6.yzw = r0.xxx * v3.xyz + r6.yzw;
  r6.yzw = r4.www * v1.xyz + r6.yzw;
  r0.x = dot(r6.yzw, r6.yzw);
  r0.x = max(1.17549435e-38, r0.x);
  r0.x = rsqrt(r0.x);
  r6.yzw = r6.yzw * r0.xxx;
  r0.x = max(1.17549435e-38, r0.z);
  r0.x = rsqrt(r0.x);
  r0.xyz = r3.xyz * r0.xxx;
  r3.x = dot(r6.yzw, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.y = dot(r6.yzw, r0.xyz);
  r7.y = -r1.w * r3.w + 1;
  r7.x = 0.984375;
  r3.zw = float2(0,0.984375) * r7.xy + float2(0.0078125,0.0078125);
  r1.w = _PreIntegratedFGD_GGXDisneyDiffuse.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r3.zw, 0).x;
  r3.z = asuint((_GlobalLightParams.y));
  r3.z = cmp(0.5 < r3.z);
  if (r3.z != 0) {
    r3.zw = (uint2)v7.xy;
    r3.zw = (uint2)r3.zw >> int2(6,6);
    r4.w = (_ZBufferParams.z) * v7.z + (_ZBufferParams.w);
    r4.w = 1 / r4.w;
    r7.x = dot(-r0.xyz, r6.yzw);
    r7.x = r7.x + r7.x;
    r8.xyz = r6.yzw * -r7.xxx + -r0.xyz;
    r0.x = 5 * r7.y;
    r0.y = 2 + -r7.y;
    r0.x = r0.x * r0.y;
    r0.y = 1 << asint((asfloat(g_iLog2NumClusters)));
    r0.z = -(_ProjectionParams.y) + r4.w;
    r0.z = max(0, r0.z);
    r4.w = (_ProjectionParams.z) + -(_ProjectionParams.y);
    r0.z = r0.z / r4.w;
    r4.w = (uint)r0.y;
    r6.y = log2(abs((g_fClustBase)));
    r4.w = r6.y * r4.w;
    r4.w = exp2(r4.w);
    r4.w = -1 + r4.w;
    r0.z = r0.z * r4.w + 1;
    r0.z = log2(r0.z);
    r4.w = log2((g_fClustBase));
    r0.z = r0.z / r4.w;
    r4.w = (int)r0.y + -1;
    r4.w = (uint)r4.w;
    r0.z = max(0, r0.z);
    r0.z = min(r0.z, r4.w);
    r0.z = (int)r0.z;
    r0.y = (int)r0.z + (int)r0.y;
    r0.y = mad((int)r0.y, asint((asfloat(_NumTileClusteredY))), (int)r3.w);
    r0.y = mad((int)r0.y, asint((asfloat(_NumTileClusteredX))), (int)r3.z);
    r0.z = cmp((uint)r0.y < asuint((_GlobalLightParams2.x)));
    r0.y = g_vLayeredOffsetsBuffer[r0.y].val[0/4];
    r0.y = r0.z ? r0.y : 0;
    r0.z = (int)r0.y & 0x07ffffff;
    r0.y = (uint)r0.y >> 27;
    r0.y = min(asuint((_GlobalLightParams.y)), (uint)r0.y);
    r0.y = min(asuint((asfloat(_EnvLightCount))), (uint)r0.y);
    r3.z = asint((_GlobalLightParams.y)) + -1;
    r6.yzw = float3(0,0,0);
    r3.w = (_GlobalLightParams2.y);
    r4.w = (asfloat(_EnvLightCount));
    r7.xy = float2(0,0);
    [loop] while(true) {
      r7.z = cmp((uint)r7.y < (uint)r0.y);
      r7.w = cmp(r7.x < 1);
      r7.z = r7.w ? r7.z : 0;
      if (r7.z == 0) break;
      r7.z = (int)r0.z + (int)r7.y;
      r7.w = cmp((uint)r7.z < (uint)r3.w);
      r7.z = g_vLightListGlobal[r7.z].val[0/4];
      r7.z = r7.w ? r7.z : 0;
      r7.w = cmp((uint)r7.z < (uint)r4.w);
      r9.x = _EnvLightDatas[r7.z].val[0/4];
      r9.y = _EnvLightDatas[r7.z].val[0/4+1];
      r9.z = _EnvLightDatas[r7.z].val[0/4+2];
      r9.w = _EnvLightDatas[r7.z].val[0/4+3];
      r10.x = _EnvLightDatas[r7.z].val[16/4];
      r10.y = _EnvLightDatas[r7.z].val[16/4+1];
      r10.z = _EnvLightDatas[r7.z].val[16/4+2];
      r10.w = _EnvLightDatas[r7.z].val[16/4+3];
      r11.x = _EnvLightDatas[r7.z].val[44/4];
      r11.y = _EnvLightDatas[r7.z].val[44/4+1];
      r11.z = r9.w;
      r11.w = r10.w;
      r11.xyzw = r7.wwww ? r11.zwxy : 0;
      r9.xyz = r7.www ? r9.xyz : 0;
      r10.xyz = r7.www ? r10.xyz : 0;
      r7.z = min((uint)r11.w, (uint)r3.z);
      r9.xyz = -r9.xyz + r2.xyz;
      r7.w = 0.0174532924 * r11.z;
      sincos(r7.w, r12.x, r13.x);
      r11.zw = r12.xx * r9.zx;
      r9.x = r9.x * r13.x + -r11.z;
      r9.z = r9.z * r13.x + r11.w;
      r12.xyz = r11.yyy + -r10.xyz;
      r10.xyz = r10.xyz + -r11.yyy;
      r10.xyz = -r10.xyz + r9.xyz;
      r9.xyz = r12.xyz + -r9.xyz;
      r9.xyz = max(r10.xyz, r9.xyz);
      r9.xyz = max(float3(0,0,0), r9.xyz);
      r7.w = dot(r9.xyz, r9.xyz);
      r7.w = sqrt(r7.w);
      r9.x = max(9.99999975e-05, r11.y);
      r7.w = r7.w / r9.x;
      r7.w = 1 + -r7.w;
      r7.w = max(0, r7.w);
      r9.x = r7.w * r7.w;
      r9.x = r9.x * r7.w;
      r9.y = r7.w * 6 + -15;
      r7.w = r7.w * r9.y + 10;
      r7.w = r9.x * r7.w;
      r9.x = r7.w * r11.x + r7.x;
      r7.x = saturate(r9.x);
      r9.x = saturate(r9.x + -r7.x);
      r7.w = r7.w * r11.x + -r9.x;
      r8.w = (uint)r7.z;
      r9.xyz = _EnvCubemapTextures.SampleLevel(sampler_Recovered_Trilinear_ClampU_ClampV_ClampW, r8.xyzw, r0.x).xyz;
      r9.xyz = r9.xyz * r7.www;
      r10.x = (_SceneWeatherParamsPart6[0][0]) * r9.x;
      r10.y = (_SceneWeatherParamsPart6[0][1]) * r9.y;
      r10.z = (_SceneWeatherParamsPart6[0][2]) * r9.z;
      r6.yzw = r10.xyz + r6.yzw;
      r7.y = (int)r7.y + 1;
    }
  } else {
    r6.yzw = float3(0,0,0);
  }
  r0.xyz = (float3(_GlobalSceneEffectParams.x,_GlobalSceneEffectParams.x,_GlobalSceneEffectParams.x)) * r6.yzw;
  r0.xyz = r1.www * r0.xyz;
  r1.w = r3.y * r3.y;
  r1.w = r1.w * r1.w;
  r1.w = (_FresnelScale) * r1.w;
  r1.w = min(1, r1.w);
  r1.w = -r1.w * r0.w + 1;
  r2.y = max(r6.x, r1.w);
  r2.y = (_BlurScale) * r2.y;
  r0.w = 1 + -r0.w;
  r0.w = max(r2.y, r0.w);
  r1.xyz = r1.xyz + -r4.xyz;
  r1.xyz = r0.www * r1.xyz + r4.xyz;
  r1.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r1.xyz;
  r1.xyz = (float3(_BaseColorIntensity,_BaseColorIntensity,_BaseColorIntensity)) * r1.xyz;
  r3.yzw = float3(1,1,1) + v6.xyz;
  r0.w = max(0, r3.x);
  r3.xyz = r0.www * (float3(_MainLightColor.x,_MainLightColor.y,_MainLightColor.z)) + r3.yzw;
  r0.xyz = r1.www * r0.xyz;
  r0.xyz = r1.xyz * r3.xyz + r0.xyz;
  r1.xyz = r5.xyz + -r0.xyz;
  r0.xyz = r5.www * r1.xyz + r0.xyz;
  r0.w = cmp(0.5 < (_SceneFogParamsPart3[3][3]));
  r2.w = r0.w ? abs(v3.w) : v3.w;
  r1.xyz = -(float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + r2.xwz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = sqrt(r0.w);
  r1.w = max(0.00999999978, r0.w);
  r1.xyz = r1.xyz / r1.www;
  r1.x = dot(r1.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.xy = -(float2(_SceneFogParamsPart2[0][0],_SceneFogParamsPart2[1][0]));
  r3.z = -(_SceneFogParamsPart2[1][1]);
  r3.w = -(_SceneFogParamsPart2[1][2]);
  r1.z = r3.x + r0.w;
  r1.z = max(0, r1.z);
  r1.z = min((_SceneFogParamsPart2[0][1]), r1.z);
  r1.y = r1.y * r1.z;
  r1.w = cmp((_SceneFogParamsPart2[0][2]) >= (_SceneFogParamsPart2[0][3]));
  r2.y = cmp((_SceneFogParamsPart1[3][0]) < 9.99999975e-05);
  r1.w = (int)r1.w | (int)r2.y;
  r2.y = (_SceneFogParamsPart2[0][3]) + -(_SceneFogParamsPart2[0][2]);
  r2.y = max(9.99999975e-05, r2.y);
  r2.y = 5 / r2.y;
  r3.x = -(_SceneFogParamsPart2[0][2]) + (_WorldSpaceCameraPos.y);
  r3.x = r3.x * r2.y;
  r1.y = r2.y * r1.y;
  r2.y = cmp(abs(r1.y) < 0.00999999978);
  r3.x = -1.44269502 * r3.x;
  r3.x = exp2(r3.x);
  r4.x = -1.44269502 * r1.y;
  r4.x = exp2(r4.x);
  r4.x = 1 + -r4.x;
  r4.x = r4.x * r3.x;
  r1.y = r4.x / r1.y;
  r1.y = r2.y ? r3.x : r1.y;
  r1.y = -r1.z * r1.y;
  r1.y = (_SceneFogParamsPart1[3][0]) * r1.y;
  r1.y = 0.0500000007 * r1.y;
  r4.x = (_SceneFogParamsPart1[0][0]) * r1.y;
  r4.y = (_SceneFogParamsPart1[0][1]) * r1.y;
  r4.z = (_SceneFogParamsPart1[0][2]) * r1.y;
  r4.xyz = float3(1.44269502,1.44269502,1.44269502) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = min(float3(1,1,1), r4.xyz);
  r4.xyz = r1.www ? float3(1,1,1) : r4.xyz;
  r1.y = saturate(0.0078125 * r1.z);
  r5.x = 0.5 * (_SceneFogParamsPart1[2][0]);
  r5.y = 0.5 * (_SceneFogParamsPart1[2][1]);
  r5.z = 0.5 * (_SceneFogParamsPart1[2][2]);
  r1.z = -(_SceneFogParamsPart1[2][3]) * (_SceneFogParamsPart1[2][3]) + 1;
  r1.w = (_SceneFogParamsPart1[2][3]) * (_SceneFogParamsPart1[2][3]) + 1;
  r1.x = dot(r1.xx, (float2(_SceneFogParamsPart1[2][3],_SceneFogParamsPart1[2][3])));
  r1.x = r1.w + -r1.x;
  r1.x = max(6.10351562e-05, r1.x);
  r1.x = log2(r1.x);
  r1.x = 1.5 * r1.x;
  r1.x = exp2(r1.x);
  r1.x = 12.566371 * r1.x;
  r1.x = r1.z / r1.x;
  r1.xzw = r5.xyz * r1.xxx;
  r5.x = 0.198943675 * (_SceneFogParamsPart1[1][0]);
  r5.y = 0.198943675 * (_SceneFogParamsPart1[1][1]);
  r5.z = 0.198943675 * (_SceneFogParamsPart1[1][2]);
  r6.xyz = float3(1,1,1) + -r4.xyz;
  r6.xyz = (float3(_SceneFogParamsPart1[3][1],_SceneFogParamsPart1[3][1],_SceneFogParamsPart1[3][1])) * r6.xyz;
  r1.xyz = r1.xzw * r1.yyy + r5.xyz;
  r1.xyz = r6.xyz * r1.xyz;
  r1.xyz = (float3(_MainLightColor.w,_MainLightColor.w,_MainLightColor.w)) * r1.xyz;
  r1.xyz = float3(3.14159274,3.14159274,3.14159274) * r1.xyz;
  r1.w = (_SceneFogParamsPart3[0][3]) + (_SceneFogParamsPart3[1][3]);
  r1.w = cmp(0 < r1.w);
  r2.y = -(_SceneFogParamsPart3[2][2]) + r2.w;
  r3.x = (_SceneFogParamsPart3[2][3]) + -(_SceneFogParamsPart3[2][2]);
  r2.y = r2.y / r3.x;
  r3.x = -(_SceneFogParamsPart3[2][1]) * 0.5 + (_SceneFogParamsPart3[2][0]);
  r3.x = -r3.x + r2.w;
  r3.x = saturate(r3.x / (_SceneFogParamsPart3[2][1]));
  r4.w = (_SceneFogParamsPart3[0][3]) + -(_SceneFogParamsPart3[1][3]);
  r4.w = r3.x * r4.w + (_SceneFogParamsPart3[1][3]);
  r4.w = 0.0500000007 * r4.w;
  r5.x = -(_SceneFogParamsPart3[3][0]) + r0.w;
  r5.x = max(0, r5.x);
  r5.x = min((_SceneFogParamsPart3[3][1]), r5.x);
  r2.y = -1.44269502 * r2.y;
  r2.y = exp2(r2.y);
  r2.y = -r2.y * r4.w;
  r2.y = r2.y * r5.x;
  r2.y = 1.44269502 * r2.y;
  r2.y = exp2(r2.y);
  r2.y = min(1, r2.y);
  r4.w = -(_SceneFogParamsPart3[3][1]) + r0.w;
  r5.x = (_SceneFogParamsPart3[3][2]) + -(_SceneFogParamsPart3[3][1]);
  r4.w = saturate(r4.w / r5.x);
  r5.x = 1 + -r2.y;
  r2.y = r4.w * r5.x + r2.y;
  r5.x = (_SceneFogParamsPart3[0][0]) + -(_SceneFogParamsPart3[1][0]);
  r5.y = (_SceneFogParamsPart3[0][1]) + -(_SceneFogParamsPart3[1][1]);
  r5.z = (_SceneFogParamsPart3[0][2]) + -(_SceneFogParamsPart3[1][2]);
  r6.x = (_SceneFogParamsPart3[1][0]);
  r6.y = (_SceneFogParamsPart3[1][1]);
  r6.z = (_SceneFogParamsPart3[1][2]);
  r5.xyz = r3.xxx * r5.xyz + r6.xyz;
  r3.x = 1 + -r2.y;
  r5.xyz = r5.xyz * r3.xxx;
  r6.xyz = r4.xyz * r2.yyy;
  r5.xyz = r1.xyz * r2.yyy + r5.xyz;
  r4.xyz = r1.www ? r6.xyz : r4.xyz;
  r1.xyz = r1.www ? r5.xyz : r1.xyz;
  r1.w = cmp(0 < (_SceneFogParamsPart2[3][0]));
  r2.y = cmp(0 < (_SceneFogParamsPart2[1][3]));
  r1.w = r1.w ? r2.y : 0;
  r2.y = 1 + -(_SceneFogParamsPart2[3][1]);
  r3.x = (_SceneFogParamsPart2[1][3]) * r2.y;
  r4.w = (_SceneFogParamsPart2[1][3]) + (_SceneFogParamsPart2[1][3]);
  r3.yzw = r3.yzw + r2.xwz;
  r2.x = dot(r3.yzw, r3.yzw);
  r2.x = sqrt(r2.x);
  r2.z = r3.x * -2 + r4.w;
  r2.x = -(_SceneFogParamsPart2[1][3]) * r2.y + r2.x;
  r2.y = 1 / r2.z;
  r2.x = saturate(r2.x * r2.y);
  r2.y = r2.x * -2 + 3;
  r2.x = r2.x * r2.x;
  r2.x = -r2.y * r2.x + 1;
  r2.x = (_SceneFogParamsPart2[3][0]) * r2.x;
  r2.y = 1 + -(_SceneFogParamsPart2[2][3]);
  r3.xyz = r2.yyy + -r4.xyz;
  r3.xyz = r2.xxx * r3.xyz + r4.xyz;
  r5.x = (_SceneFogParamsPart2[2][0]) + -r1.x;
  r5.y = (_SceneFogParamsPart2[2][1]) + -r1.y;
  r5.z = (_SceneFogParamsPart2[2][2]) + -r1.z;
  r2.xyz = r2.xxx * r5.xyz + r1.xyz;
  r3.xyz = r1.www ? r3.xyz : r4.xyz;
  r1.xyz = r1.www ? r2.xyz : r1.xyz;
  r1.w = cmp((_SceneFogParamsPart4[0][0]) >= 0.5);
  if (r1.w != 0) {
    r1.w = saturate(dot(r3.xyz, float3(0.298999995,0.587000012,0.114)));
    r1.w = 1 + -r1.w;
    r2.x = saturate((_SceneFogParamsPart4[1][2]));
    r2.yz = max(float2(0.00999999978,9.99999975e-05), (float2(_SceneFogParamsPart4[0][3],_SceneFogParamsPart4[1][3])));
    r1.w = saturate((_SceneFogParamsPart4[0][1]) + -r1.w);
    r3.w = cmp(9.99999975e-05 < r1.w);
    r2.w = -(_SceneFogParamsPart4[1][0]) + r2.w;
    r4.x = (_SceneFogParamsPart4[1][1]) + -(_SceneFogParamsPart4[1][0]);
    r4.x = max(9.99999975e-05, r4.x);
    r2.w = saturate(r2.w / r4.x);
    r2.w = 1 + -r2.w;
    r2.w = log2(r2.w);
    r2.y = r2.y * r2.w;
    r2.y = exp2(r2.y);
    r2.x = min(r2.y, r2.x);
    r0.w = r2.z * -r0.w;
    r0.w = 1.44269502 * r0.w;
    r0.w = exp2(r0.w);
    r0.w = 1 + -r0.w;
    r0.w = r2.x * r0.w;
    r0.w = min((_SceneFogParamsPart4[0][2]), r0.w);
    r0.w = min(r0.w, r1.w);
    r1.w = 1 + -r0.w;
    r1.w = min(1, r1.w);
    r2.x = (_SceneFogParamsPart4[2][0]) * r0.w;
    r2.y = (_SceneFogParamsPart4[2][1]) * r0.w;
    r2.z = (_SceneFogParamsPart4[2][2]) * r0.w;
    r4.xyz = r3.xyz * r1.www;
    r2.xyz = r1.xyz * r1.www + r2.xyz;
    r3.xyz = r3.www ? r4.xyz : r3.xyz;
    r1.xyz = r3.www ? r2.xyz : r1.xyz;
  }
  r0.xyz = r0.xyz * r3.xyz + r1.xyz;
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
      r2.xy = float2(0.5,0.5) * (float2(_SceneUserLut_Params.x,_SceneUserLut_Params.y));
      r2.yz = r1.zw * (float2(_SceneUserLut_Params.x,_SceneUserLut_Params.y)) + r2.xy;
      r2.x = r0.w * (_SceneUserLut_Params.y) + r2.y;
      r1.yzw = _SceneUserLut.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r2.xz, 0).xyz;
      r3.x = (_SceneUserLut_Params.y);
      r3.y = 0;
      r2.xy = r3.xy + r2.xz;
      r2.xyz = _SceneUserLut.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r2.xy, 0).xyz;
      r0.w = r1.x * (_SceneUserLut_Params.z) + -r0.w;
      r2.xyz = r2.xyz + -r1.yzw;
      r1.xyz = r0.www * r2.xyz + r1.yzw;
      r2.xyz = saturate(r1.xyz);
      r2.xyz = float3(1,1,1) + -r2.xyz;
      r2.xyz = r2.xyz + -r1.xyz;
      r1.xyz = (float3(_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2])) * r2.xyz + r1.xyz;
      r0.w = saturate(dot(r1.xyz, float3(0.212672904,0.715152204,0.0721750036)));
      r0.w = -(_FXCC_LutToneParams[2][0]) + r0.w;
      r0.w = saturate((_FXCC_LutToneParams[2][1]) * r0.w);
      r2.x = (_FXCC_LutToneParams[1][0]) + -(_FXCC_LutToneParams[0][0]);
      r2.y = (_FXCC_LutToneParams[1][1]) + -(_FXCC_LutToneParams[0][1]);
      r2.z = (_FXCC_LutToneParams[1][2]) + -(_FXCC_LutToneParams[0][2]);
      r3.x = (_FXCC_LutToneParams[0][0]);
      r3.y = (_FXCC_LutToneParams[0][1]);
      r3.z = (_FXCC_LutToneParams[0][2]);
      r2.xyz = r0.www * r2.xyz + r3.xyz;
      r2.xyz = r2.xyz + -r1.xyz;
      r0.xyz = (float3(_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3])) * r2.xyz + r1.xyz;
    }
  }
  o0.xyz = r0.xyz;
  o0.w = 1;
  return;
}
float4 ForwardFragment(float4 v0 : TEXCOORD0,
float4 v1 : TEXCOORD1,
float4 v2 : TEXCOORD2,
float4 v3 : TEXCOORD3,
float4 v4 : TEXCOORD4,
float4 v5 : TEXCOORD5,
float3 v6 : TEXCOORD6,
float4 v7 : SV_POSITION0) : SV_Target0 {
float4 g0=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,v7,g0);
return g0;
}
#endif

ENDHLSL
}
}
Fallback Off
}