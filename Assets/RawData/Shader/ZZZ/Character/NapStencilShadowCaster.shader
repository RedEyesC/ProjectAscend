Shader "ZZZ/Character/NapStencilShadowCaster" {
Properties {
_Length ("Stencil Shadow Length", Float) = 0.8
_XOffsetNew ("X Offset", Float) = 0
_YOffset ("Y Offset", Float) = 0
_XOffsetEnter ("Enter X Offset", Float) = -0.7
_YOffsetEnter ("Enter Y Offset", Float) = 0.75
_ZOffset ("Z Offset", Float) = 0.5
_UI ("UI", Float) = 0
_DitherAlpha ("DitherAlpha", Float) = 1
_DitherAlpha2 ("DitherAlpha2", Float) = 1
RecoveredAmbient ("Character indirect lighting", Vector) = (0.15,0.15,0.15,0)
RecoveredOverlayStrength ("Bound detail overlay strength", Range(0,1)) = 0
_CharacterOverlayTex ("Character detail overlay (linear)", 2D) = "gray" {}
}
SubShader {
Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry" }
LOD 0
Pass {
Name "RecoveredCharacterForward"
Tags { "LightMode"="UniversalForward" }
Cull Back
ZTest LEqual
ZWrite Off
ZClip On
Blend One Zero
BlendOp Add, Add
ColorMask 0
AlphaToMask Off
Offset 0, 0
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredMain
#pragma fragment ForwardFragment
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
#if defined(SHADER_STAGE_VERTEX)

float4 RecoveredAmbient;
float RecoveredOverlayStrength;
float RecoveredEntityValue(int lane) {
    float3 lightPosition = float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3]) + normalize(_MainLightPosition.xyz+float3(0,0.00001,0))*100000.0;
    if(lane<3) return _MainLightColor[lane];
    if(lane==3) return 1;
    if(lane>=4 && lane<7) return lightPosition[lane-4];
    if(lane==7 || lane==8) return 1;
    if(lane>=24 && lane<27) return RecoveredAmbient[lane-24];
    if(lane>=28 && lane<31) return RecoveredAmbient[lane-28];
    return 0;
}


float _StencilShadowBlendDebugMode;
float4 _ClipSpaceOffset;


float _Length;
float _XOffsetNew;
float _YOffset;
float _ZOffset;
float _XOffsetEnter;
float _YOffsetEnter;

// Recovered with 3Dmigoto (timestamp omitted)











// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : COLOR0,
  out float4 o0 : SV_POSITION0,
  out float o1 : TEXCOORD0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = dot((float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])), (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])));
  r0.x = max(1.17549435e-38, r0.x);
  r0.x = rsqrt(r0.x);
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * r0.xxx;
  r0.w = cmp(0 < ((float4(0,0,0,0)).w));
  r1.xyz = r0.www ? (float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)) : (float3((float4(normalize(_MainLightPosition.xyz+float3(0,0.00001,0)),0)).x,(float4(normalize(_MainLightPosition.xyz+float3(0,0.00001,0)),0)).y,(float4(normalize(_MainLightPosition.xyz+float3(0,0.00001,0)),0)).z));
  r0.w = dot(r1.xyz, r0.xyz);
  r0.x = dot(-r0.xyz, r1.xyz);
  r0.y = v2.x * r0.w;
  r0.yzw = r0.yyy * r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r1.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r1.xyz;
  r2.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r1.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  r2.xyz = (float3(_ZOffset,_ZOffset,_ZOffset)) * r2.xyz;
  r1.xyz = r2.xyz * v2.xxx + r1.xyz;
  r0.yzw = r0.yzw * float3(8,8,8) + r1.xyz;
  r2.xy = (float2(unity_MatrixVP[0][1],unity_MatrixVP[1][1])) * r0.zz;
  r0.yz = (float2(unity_MatrixVP[0][0],unity_MatrixVP[1][0])) * r0.yy + r2.xy;
  r0.yz = (float2(unity_MatrixVP[0][2],unity_MatrixVP[1][2])) * r0.ww + r0.yz;
  r0.yz = (float2(unity_MatrixVP[0][3],unity_MatrixVP[1][3])) + r0.yz;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r1.xxxx + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.yz = -r1.xy + r0.yz;
  r2.xy = cmp(float2(0,0) < r0.yz);
  r2.zw = cmp(r0.yz < float2(0,0));
  r0.yz = float2(0.100000001,0.100000001) * r0.yz;
  r0.yz = exp2(-abs(r0.yz));
  r0.yz = float2(1,1) + -r0.yz;
  r2.xy = (int2)-r2.xy + (int2)r2.zw;
  r2.xy = (int2)r2.xy;
  r0.yz = r2.xy * r0.yz;
  r0.yz = (float2(_Length,_Length)) * r0.yz;
  r0.w = cmp(0 < r0.x);
  r0.x = cmp(r0.x < 0);
  r0.x = (int)-r0.w + (int)r0.x;
  r0.x = (int)r0.x;
  r0.xy = r0.yz * r0.xx + r1.xy;
  r0.zw = (float2(_XOffsetEnter,_YOffsetEnter)) + -(float2(_XOffsetNew,_YOffset));
  r0.zw = (float2((float4(0,0,0,0)).w,(float4(0,0,0,0)).w)) * r0.zw + (float2(_XOffsetNew,_YOffset));
  r0.xy = v2.xx * r0.zw + r0.xy;
  r0.xy = (float2(_ClipSpaceOffset.x,_ClipSpaceOffset.y)) * r1.ww + r0.xy;
  r0.z = cmp((_StencilShadowBlendDebugMode) < 0.5);
  o0.xy = r0.zz ? r0.xy : r1.xy;
  o0.zw = r1.zw;
  o1.x = v2.x;
  return;
}
#else

float4 RecoveredAmbient;
float RecoveredOverlayStrength;
float RecoveredEntityValue(int lane) {
    float3 lightPosition = float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3]) + normalize(_MainLightPosition.xyz+float3(0,0.00001,0))*100000.0;
    if(lane<3) return _MainLightColor[lane];
    if(lane==3) return 1;
    if(lane>=4 && lane<7) return lightPosition[lane-4];
    if(lane==7 || lane==8) return 1;
    if(lane>=24 && lane<27) return RecoveredAmbient[lane-24];
    if(lane>=28 && lane<31) return RecoveredAmbient[lane-28];
    return 0;
}

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float v1 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  o0.xyz = v1.xxx;
  o0.w = 1;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float v1 : TEXCOORD0) : SV_Target0 {
float4 g0=0;
RecoveredSurface(v0,v1,g0);
return g0;
}
#endif

ENDHLSL
}
Pass {
Name "StencilShadowCaster"
Tags { "LightMode"="ZZZCharacterHairMask" }
Cull Back
ZTest LEqual
ZWrite Off
ColorMask 0
Stencil { Ref 132 ReadMask 128 WriteMask 4 Comp Equal Pass Replace }
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredMain
#pragma fragment ForwardFragment
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
#if defined(SHADER_STAGE_VERTEX)

float4 RecoveredAmbient;
float RecoveredOverlayStrength;
float RecoveredEntityValue(int lane) {
    float3 lightPosition = float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3]) + normalize(_MainLightPosition.xyz+float3(0,0.00001,0))*100000.0;
    if(lane<3) return _MainLightColor[lane];
    if(lane==3) return 1;
    if(lane>=4 && lane<7) return lightPosition[lane-4];
    if(lane==7 || lane==8) return 1;
    if(lane>=24 && lane<27) return RecoveredAmbient[lane-24];
    if(lane>=28 && lane<31) return RecoveredAmbient[lane-28];
    return 0;
}


float _StencilShadowBlendDebugMode;
float4 _ClipSpaceOffset;


float _Length;
float _XOffsetNew;
float _YOffset;
float _ZOffset;
float _XOffsetEnter;
float _YOffsetEnter;

// Recovered with 3Dmigoto (timestamp omitted)











// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : COLOR0,
  out float4 o0 : SV_POSITION0,
  out float o1 : TEXCOORD0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = dot((float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])), (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])));
  r0.x = max(1.17549435e-38, r0.x);
  r0.x = rsqrt(r0.x);
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * r0.xxx;
  r0.w = cmp(0 < ((float4(0,0,0,0)).w));
  r1.xyz = r0.www ? (float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)) : (float3((float4(normalize(_MainLightPosition.xyz+float3(0,0.00001,0)),0)).x,(float4(normalize(_MainLightPosition.xyz+float3(0,0.00001,0)),0)).y,(float4(normalize(_MainLightPosition.xyz+float3(0,0.00001,0)),0)).z));
  r0.w = dot(r1.xyz, r0.xyz);
  r0.x = dot(-r0.xyz, r1.xyz);
  r0.y = v2.x * r0.w;
  r0.yzw = r0.yyy * r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r1.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r1.xyz;
  r2.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r1.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  r2.xyz = (float3(_ZOffset,_ZOffset,_ZOffset)) * r2.xyz;
  r1.xyz = r2.xyz * v2.xxx + r1.xyz;
  r0.yzw = r0.yzw * float3(8,8,8) + r1.xyz;
  r2.xy = (float2(unity_MatrixVP[0][1],unity_MatrixVP[1][1])) * r0.zz;
  r0.yz = (float2(unity_MatrixVP[0][0],unity_MatrixVP[1][0])) * r0.yy + r2.xy;
  r0.yz = (float2(unity_MatrixVP[0][2],unity_MatrixVP[1][2])) * r0.ww + r0.yz;
  r0.yz = (float2(unity_MatrixVP[0][3],unity_MatrixVP[1][3])) + r0.yz;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r1.xxxx + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r0.yz = -r1.xy + r0.yz;
  r2.xy = cmp(float2(0,0) < r0.yz);
  r2.zw = cmp(r0.yz < float2(0,0));
  r0.yz = float2(0.100000001,0.100000001) * r0.yz;
  r0.yz = exp2(-abs(r0.yz));
  r0.yz = float2(1,1) + -r0.yz;
  r2.xy = (int2)-r2.xy + (int2)r2.zw;
  r2.xy = (int2)r2.xy;
  r0.yz = r2.xy * r0.yz;
  r0.yz = (float2(_Length,_Length)) * r0.yz;
  r0.w = cmp(0 < r0.x);
  r0.x = cmp(r0.x < 0);
  r0.x = (int)-r0.w + (int)r0.x;
  r0.x = (int)r0.x;
  r0.xy = r0.yz * r0.xx + r1.xy;
  r0.zw = (float2(_XOffsetEnter,_YOffsetEnter)) + -(float2(_XOffsetNew,_YOffset));
  r0.zw = (float2((float4(0,0,0,0)).w,(float4(0,0,0,0)).w)) * r0.zw + (float2(_XOffsetNew,_YOffset));
  r0.xy = v2.xx * r0.zw + r0.xy;
  r0.xy = (float2(_ClipSpaceOffset.x,_ClipSpaceOffset.y)) * r1.ww + r0.xy;
  r0.z = cmp((_StencilShadowBlendDebugMode) < 0.5);
  o0.xy = r0.zz ? r0.xy : r1.xy;
  o0.zw = r1.zw;
  o1.x = v2.x;
  return;
}
#else

float4 RecoveredAmbient;
float RecoveredOverlayStrength;
float RecoveredEntityValue(int lane) {
    float3 lightPosition = float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3]) + normalize(_MainLightPosition.xyz+float3(0,0.00001,0))*100000.0;
    if(lane<3) return _MainLightColor[lane];
    if(lane==3) return 1;
    if(lane>=4 && lane<7) return lightPosition[lane-4];
    if(lane==7 || lane==8) return 1;
    if(lane>=24 && lane<27) return RecoveredAmbient[lane-24];
    if(lane>=28 && lane<31) return RecoveredAmbient[lane-28];
    return 0;
}

// Recovered with 3Dmigoto (timestamp omitted)



// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float v1 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  o0.xyz = v1.xxx;
  o0.w = 1;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,float v1 : TEXCOORD0) : SV_Target0 {
float4 g0=0;
RecoveredSurface(v0,v1,g0);
return g0;
}
#endif

ENDHLSL
}
}
Fallback Off
}