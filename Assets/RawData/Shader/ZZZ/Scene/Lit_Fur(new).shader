Shader "ZZZ/Scene/Lit_Fur(new)" {
Properties {
_MaterialAudioType ("Material Audio Type", Float) = 6
_BaseMap ("Base Map", 2D) = "white" {}
_BaseMaskMap ("Mask Map", 2D) = "green" {}
_BaseColor ("Color", Color) = (1,1,1,1)
_BumpMap ("Normal Map", 2D) = "bump" {}
_BumpScale ("Scale", Range(0,2)) = 1
_Smoothness ("Smoothness Scale", Range(0,1)) = 0.5
_RTXGIEmissionScale ("RTXGIEmissionScale@RTX自发光强度", Range(0,3)) = 1
_RTXGIStylizedScale ("RTXGIStylizedScale@RTX风格化强度", Range(0,1)) = 1
_DisableAO ("禁用SSAO、CapsuleAO、contact shadow", Float) = 0
_MaskMap ("Fur Mask Map", 2D) = "white" {}
_MaskBlendType ("Mask混合模式 (Mask Blend)", Float) = 0
_MaskIntensity ("Mask Intensity", Range(0,2)) = 1
_FurLength ("皮毛长度 (Length)", Range(0,1)) = 0.1
_FurDensity ("皮毛密度 (Density)", Range(0,8)) = 0.5
_FurOcclusion ("皮毛遮蔽 (Occlusion)", Range(0,1)) = 0
_FurScattering ("皮毛散射 (Scattering)", Range(0,1)) = 0
_CutOff ("Alpha Clip", Range(0,1)) = 0
_ScreenSpaceShadow ("ScreenSpcaeShadow", Float) = 1
_DitherAlpha ("DitherAlpha", Float) = 1
_DitherAlpha2 ("DitherAlpha2", Float) = 1
}
SubShader {
Tags { "IGNOREPROJECTOR"="true" "RenderPipeline"="UniversalPipeline" }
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
#pragma shader_feature_local _ _TRANSPRENT_USE_SCREEN_SPACE_SHADOW

#if defined(SHADER_STAGE_VERTEX)
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4x4 _MainLightWorldToShadow[5];
float _FurLength;
float _FurLayerCount;
float _FurStep;
// Recovered with 3Dmigoto (timestamp omitted)













// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : COLOR0,
  float4 v4 : TEXCOORD0,
  float2 v5 : TEXCOORD1,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD4,
  out float4 o6 : TEXCOORD5,
  out float4 o7 : TEXCOORD6)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp(1 >= (_FurLayerCount));
  r0.x = r0.x ? 0.00999999978 : (_FurStep);
  r0.yzw = (float3(_FurLength,_FurLength,_FurLength)) * v1.xyz;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r0.xyz * float3(0.100000001,0.100000001,0.100000001) + v0.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * r0.yyy;
  r0.xyw = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * r0.xxx + r1.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * r0.zzz + r0.xyw;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  o1.xyzw = float4(0,0,0,0);
  r1.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r1.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r1.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r1.xyz * r0.www;
  r1.z = (unity_ObjectToWorld[0][1]);
  r1.x = (unity_ObjectToWorld[0][2]);
  r1.y = (unity_ObjectToWorld[0][0]);
  r2.y = (unity_ObjectToWorld[1][2]);
  r2.z = (unity_ObjectToWorld[1][0]);
  r2.x = (unity_ObjectToWorld[1][1]);
  r3.xyz = r2.xyz * r1.xyz;
  r1.xyz = r1.zxy * r2.yzx + -r3.xyz;
  r2.x = (unity_ObjectToWorld[2][0]);
  r2.y = (unity_ObjectToWorld[2][1]);
  r2.z = (unity_ObjectToWorld[2][2]);
  r0.w = dot(r1.xyz, r2.xyz);
  r0.w = cmp(r0.w < 0);
  r0.w = r0.w ? -1 : 1;
  o3.w = v2.w * r0.w;
  r1.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r1.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r1.xyz;
  r1.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o3.xyz = r1.xyz * r0.www;
  o4.xyz = r0.xyz;
  o5.xyz = float3(0,0,0);
  o6.xy = v4.xy;
  r1.xyz = (float3(_MainLightWorldToShadow[0][0][1],_MainLightWorldToShadow[0][1][1],_MainLightWorldToShadow[0][2][1])) * r0.yyy;
  r0.xyw = (float3(_MainLightWorldToShadow[0][0][0],_MainLightWorldToShadow[0][1][0],_MainLightWorldToShadow[0][2][0])) * r0.xxx + r1.xyz;
  r0.xyz = (float3(_MainLightWorldToShadow[0][0][2],_MainLightWorldToShadow[0][1][2],_MainLightWorldToShadow[0][2][2])) * r0.zzz + r0.xyw;
  o7.xyz = (float3(_MainLightWorldToShadow[0][0][3],_MainLightWorldToShadow[0][1][3],_MainLightWorldToShadow[0][2][3])) + r0.xyz;
  o7.w = 0;
  return;
}
#else
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

float4 _SceneSampleTextureBias;
float4x4 _SceneWeatherParamsPart3;
float4x4 _SceneWeatherParamsPart6;







float4 _BaseColor;
float4 _BaseMap_ST;
float _DisableAO;
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _BaseMap;

Texture2D<float4> _BaseMaskMap;

SamplerState sampler_BaseMap;

SamplerState sampler_BaseMaskMap;










// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD6,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = v6.xy * (float2(_BaseMap_ST.x,_BaseMap_ST.y)) + (float2(_BaseMap_ST.z,_BaseMap_ST.w));
  r0.xyzw = _BaseMap.SampleBias(sampler_BaseMap, r0.xy, (_SceneSampleTextureBias.y)).xyzw;
  o1.xyz = (float3(_BaseColor.x,_BaseColor.y,_BaseColor.z)) * r0.xyz;
  r0.xyzw = _BaseMaskMap.SampleBias(sampler_BaseMaskMap, v6.xy, (_SceneSampleTextureBias.w)).xyzw;
  r0.x = saturate(1 + -r0.y);
  o2.y = min(0.99000001, r0.x);
  r0.x = cmp(0.5 < (_SceneWeatherParamsPart3[2][1]));
  if (r0.x != 0) {
    r0.xyz = float3(0,1000,1);
  } else {
    r0.w = cmp((_SceneWeatherParamsPart6[1][3]) < 0.5);
    if (r0.w != 0) {
      r1.xyz = v2.xyz;
      r1.w = 1;
      r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)), r1.xyzw);
      r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)), r1.xyzw);
      r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)), r1.xyzw);
      r1.xyzw = v2.xyzz * v2.yzzx;
      r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)), r1.xyzw);
      r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)), r1.xyzw);
      r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)), r1.xyzw);
      r0.w = v2.y * v2.y;
      r0.w = v2.x * v2.x + -r0.w;
      r1.xyz = (float3(unity_SHC.x,unity_SHC.y,unity_SHC.z)) * r0.www + r3.xyz;
      r1.xyz = r2.xyz + r1.xyz;
      r0.xyz = max(float3(0,0,0), r1.xyz);
    } else {
      r0.xyz = float3(0,0,0);
    }
  }
  r0.w = cmp(0.5 < (_DisableAO));
  o3.w = r0.w ? 0.666000 : 0;
  o3.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o0.xyz = r0.xyz;
  o0.w = 1;
  o1.w = 0;
  o2.xzw = float3(0,0,1);
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,
float4 v1 : TEXCOORD0,
float4 v2 : TEXCOORD1,
float4 v3 : TEXCOORD2,
float4 v4 : TEXCOORD3,
float4 v5 : TEXCOORD4,
float4 v6 : TEXCOORD5,
float4 v7 : TEXCOORD6) : SV_Target0 {
float4 g0=(float4)0;
float4 g1=(float4)0;
float4 g2=(float4)0;
float4 g3=(float4)0;
RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,v7,g0,g1,g2,g3);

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
#pragma shader_feature_local _ _TRANSPRENT_USE_SCREEN_SPACE_SHADOW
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

ENDHLSL
}
}
Fallback Off
}