Shader "ZZZ/Character/NapAvatarStandardEye" {
Properties {
_RenderType ("Render Type", Float) = 0
_Surface ("Surface Type", Float) = 0
_CharEnableAnyHit ("Enable RT Any-Hit", Float) = 1
_EnableAnyHit ("Enable RT Any-Hit", Float) = 1
_CharIgnoreHitThreshold ("IgnoreHit Threshold", Vector) = (1,1,0,0)
_SrcBlend ("Src Blend", Float) = 1
_DstBlend ("Dst Blend", Float) = 0
_AlphaSrcBlend ("Alpha Src Blend", Float) = 1
_AlphaDstBlend ("Alpha Dst Blend", Float) = 0
_Color ("Color", Color) = (1,1,1,1)
_MainTex ("Albedo", 2D) = "white" {}
_LightTex ("Light Tex", 2D) = "bump" {}
_LightMapUVFlip ("Material Number", Float) = 0
_FixedLightDirection ("Fixed Light Direction", Float) = 0
_UseOverlayTex ("Use Overlay Tex", Float) = 0
_OverlayTexScale ("OverlayTex Scale Offset", Float) = 1000
_AlphaClip ("Alpha Clipping", Float) = 0
_Cutoff ("Threshold", Range(0,1)) = 0.5
_EyeColorMap ("Eye Color Map", 2D) = "white" {}
_AmbientColorCG ("Ambient Color CG", Color) = (0,0,0,1)
_AmbientColorScale ("Ambient Color Scale", Range(0,1)) = 1
_VolumeLutScale ("Volume Lut Scale", Range(0,1)) = 1
_PowMin ("Min Brightness Pow", Range(1,4)) = 1.25
_PowMax ("Max Brightness Pow", Range(1,6)) = 1.5
_TransSpeed ("Trans Speed", Range(1,3)) = 1
_DarkAOScale ("Darkness AO Scale", Range(0,1)) = 0.5
_AOParameters ("AO Parameters", Vector) = (1.25,1.5,1,0.5)
_ShallowColor ("Shallow Color 1", Color) = (0.8,0.8,0.8,1)
_ShadowColor ("Shadow Color 1", Color) = (0.6,0.6,0.6,1)
_CharacterRampTex ("_CharacterRampTex", 2D) = "white" {}
_RampTexParams0 ("_RampTexParams0", Vector) = (0,0,0,0)
_RampTexParams1 ("_RampTexParams1", Vector) = (0,0,0,0)
_RampSource ("", Float) = 0
_AlbedoSmoothness ("Albedo Smoothness", Range(0,1)) = 0.05
_ShadowNormalBias ("ShadowMap Smoothness", Range(0,0.2)) = 0.01
_UseFaceShadowPoint ("Use Face Shadow Point", Float) = 1
_UseVertexMaterialID ("Use Veretx Material ID", Float) = 0
_ShadowColorFadeByZ ("Shadow Color Fade By Z", Float) = 1
_UseChannelMixer ("Use Channel Mixer", Float) = 0
_ChannelMixTex ("Channel Mix Tex", 2D) = "black" {}
_ChannelMixerUsingUV4 ("Use UV4", Float) = 0
_RChannelColor ("R Channel Color", Color) = (1,0,0,1)
_GChannelColor ("G Channel Color", Color) = (0,1,0,1)
_BChannelColor ("B Channel Color", Color) = (0,0,1,1)
_AChannelColor ("A Channel Color", Color) = (1,0,1,1)
_RChannelColorPrecomputed ("R Channel Color Precomputed", Color) = (1,0,0,1)
_GChannelColorPrecomputed ("G Channel Color Precomputed", Color) = (0,1,0,1)
_BChannelColorPrecomputed ("B Channel Color Precomputed", Color) = (0,0,1,1)
_AChannelColorPrecomputed ("A Channel Color Precomputed", Color) = (1,0,1,1)
_MatCapFX ("MatCap", Float) = 0
_MatCapTexFx ("MatCap Tex (FX)", 2D) = "white" {}
_MatCapBumpMapFx ("MatCap Normal Map (FX)", 2D) = "bump" {}
_MatCapBumpScaleFx ("MatCap Normal Scale (FX)", Range(-5,5)) = 1
_MatCapColorTintFx ("Color Tint (FX)", Color) = (1,1,1,1)
_MatCapColorBurstFx ("Color Burst (FX)", Range(0,10)) = 1
_MatCapAlphaBurstFx ("Alpha Burst (FX)", Range(0,10)) = 1
_MatCapUSpeedFx ("U Speed (FX)", Range(-1,1)) = 0
_MatCapVSpeedFx ("V Speed (FX)", Range(-1,1)) = 0
_MatCapNormalUSpeedFx ("Normal U Speed (FX)", Range(-1,1)) = 0
_MatCapNormalVSpeedFx ("Normal V Speed (FX)", Range(-1,1)) = 0
_VertexOffset ("Vertex Offset (FX)", Range(0,1)) = 0.5
_ColorOverrideAlbedo ("Color Override Albedo (FX)", Vector) = (1,1,1,0)
_MatCapBlendModeFx ("MatCap Blend Mode (FX)", Float) = 0
_SecondaryEmission ("Secondary Emission", Float) = 0
_SecondaryEmissionTex ("Emission Texture", 2D) = "white" {}
_SecondaryEmissionTexSpeed ("Speed", Vector) = (0,0,0,0)
_SecondaryEmissionTexRotation ("Rotation", Range(0,1)) = 0
_SecondaryEmissionColor ("Emission Color", Color) = (1,1,1,1)
_SecondaryEmissionUseUV2 ("Use UV2", Float) = 0
_SecondaryEmissionChannel ("Emission Channel", Float) = 0
_MultiplyAlbedo ("Multiply Albedo", Float) = 1
_SecondaryEmissionMaskTex ("Mask Tex", 2D) = "white" {}
_SecondaryEmissionMaskChannel ("Mask Channel", Float) = 0
_SpecialWeaponEmission ("SpecialWeapon Emission", Float) = 0
_SpecialWeaponEmissionTex ("SpecialWeapon Emission Texture", 2D) = "white" {}
_SpecialWeaponEmissionTexSpeed ("Speed", Vector) = (0,0,0,0)
_SpecialWeaponEmissionColor ("Emission Color", Color) = (1,1,1,1)
_SpecialWeaponEmissionMaskTex ("Mask Tex", 2D) = "white" {}
_SpecialWeaponEmissionColor2 ("Emission Color2", Color) = (1,1,1,1)
_SpecialWeaponMergeParam01 ("EmissionUseUV2, EmissionChannel, MultiplyAlbedo, MaskChannel", Vector) = (0,0,1,0)
_SpecialWeaponMergeParam02 ("MaskUseUV2, UseColorLerp, MaskUseSymmetryUV, BlendMode", Vector) = (0,0,0,0)
_SpecialWeaponMergeParam03 ("NormalDistortion, YZW_NoUse", Vector) = (0,0,0,1)
_ScreenImage ("Screen Image", Float) = 0
_ScreenScale ("Screen Scale", Float) = 1
_MultiplySrcColor ("Multiply Source Color", Float) = 0
_ScreenColor ("Screen Color", Color) = (1,1,1,1)
_ScreenTex ("Screen Texture", 2D) = "gray" {}
_ScreenTexRotation ("Rotation", Range(0,1)) = 0
_ScreenTexRotationAxis ("Rotation Axis", Vector) = (0.5,0.5,0,0)
_ScreenMask ("Screen Mask", 2D) = "white" {}
_ScreenMaskUV ("Screen Mask UV", Float) = 0
_UseInvSecondaryEmissionMask ("Use Inverted Secondary Emission Mask", Float) = 0
_ScreenImageUvMove ("UV Move", Vector) = (0,0,0,0)
_Blink ("Blink", Float) = 0
_BlinkFrequency ("Blink Frequency", Range(0,5)) = 1
_BlinkOpacity ("Blink Opacity", Vector) = (0,1,0,0)
_Override ("Override", Float) = 0
_OverrideColor ("Override Color", Color) = (1,1,1,1)
_OverrideRimGlow ("Override", Float) = 0
_OverrideRimGlowColor ("Override Color", Color) = (1,1,1,1)
_OverrideRimGlowTexFX ("RimGlow Tex (FX)", 2D) = "white" {}
_OverrideRimGlowSpeed ("OverrideRimGlow Speed", Vector) = (0,0,0,0)
_OverrideRimGlowUseUV2 ("Use UV2", Float) = 0
_OverrideRimGlowMode ("Override Rim Glow Mode", Float) = 0
_Override2Tone ("Override 2 Tone", Float) = 0
_LightSource ("Light Source", Float) = 0
_PointPosition ("Point Position", Vector) = (0,0,0,0)
_PointSpace ("Point Space", Float) = 0
_ShiftAngle ("Shift Angle", Range(0,360)) = 120
_ColorA ("Color A", Color) = (1,1,1,1)
_ColorB ("Color B", Color) = (0,0,0,1)
_LerpPosition ("Lerp Position", Range(0,1)) = 0.5
_Softness ("Softness", Range(0,1)) = 0
_Override2ToneMultiplyAlbedo ("Multiply Albedo", Float) = 0
_Override2ToneBlendMode ("Blend Mode", Float) = 0
_UseClipPlane ("Use Clip Plane", Float) = 0
_ClipPlane ("Clip Plane", Float) = 0
_HardLight ("Hard Light", Float) = 0
_HardLightWidth ("Hard Light Width", Range(0,10)) = 0.1
_HardLightColor ("Hard Light Color", Color) = (1,1,1,1)
_SoftLight ("Soft Light", Float) = 0
_SoftLightWidth ("Soft Light Width", Range(0,10)) = 0.1
_SoftLightColor ("Soft Light Color", Color) = (1,1,1,1)
_PlaneClipReverse ("Reverse (Enable when 2 Planes Upward Direction are Opposite)", Float) = 0
_ClipPlaneXZ ("Clip Plane XZ", Float) = 0
_ReversePlaneXZ ("Reverse Plane XZ", Float) = 0
_PlaneXZScale ("Plane XZ Scale", Vector) = (1,1,1,1)
_VertexStretch ("Vertex Stretch", Float) = 0
_StretchDirection ("Stretch Direction", Float) = 0
_StretchMask ("Stretch Mask", 2D) = "white" {}
_MaskRChannelUVSpeed ("Mask R Channel UV Speed", Vector) = (1,1,0,0)
_MaskTexFactor ("Mask Tex Factor", Range(0,1)) = 1
_NormalThreshold ("Normal Threshold", Range(-1,1)) = 0
_StretchDistance ("Stretch Distance", Range(0,1)) = 0
_StretchVector ("Stretch Vector", Vector) = (0,0,0,0)
_StretchToPoint ("Stretch To Point", Vector) = (0,0,0,1)
_StretchPercentage ("Stretch Percentage", Range(0,10)) = 0
_Glitch ("Glitch", Float) = 0
_BlockMaskTex ("Color Blocks Mask", 2D) = "black" {}
_BlockColorA ("Color A", Color) = (1,0,0,1)
_BlockColorB ("Color B", Color) = (0.5,1,0,1)
_BlockColorC ("Color C", Color) = (0,1,1,1)
_BlockColorD ("Color D", Color) = (0.5,0,1,1)
_BlockMoveSpeed ("Block Move Speed", Vector) = (66,88,0,0)
_Transition ("Transition", Float) = 0
_TransitionCompletion ("Transition Completion", Range(0,1)) = 0
_TransitionTex ("Transition Tex", 2D) = "white" {}
_TransitionWidth ("Transition Width", Range(0,1)) = 0
_TransitionColor ("Transition Color", Color) = (1,1,1,1)
_OverrideOutlineUseUV2 ("Outline Speed", Float) = 1
_AbnormalProperty ("Abnormal Property", Float) = 0
_AbnormalPropertyElectro ("Abnormal Property Electro", Float) = 0
_AbnormalPropertyBurn ("Abnormal Property Burn", Float) = 0
_AbnormalPropertyFreeze ("Abnormal Property Freeze", Float) = 0
_PropertyType ("Property Type", Float) = 0
_OverrideOutlineTex ("Outline Tex", 2D) = "white" {}
_PropertyColor ("Property Color", Color) = (2.635,3.388,23.968,1)
_FresnelColor ("Fresnel Color", Color) = (0,0.2,1.625,1)
_DetailColor ("Detail Color", Color) = (0.384,0.565,1.498,1)
_PropertyTexUseUV2 ("Tex UseUV2", Float) = 0
_PropertyMaskUseUV2 ("Mask UseUV2", Float) = 0
_PropertyMask2UseUV2 ("Mask2 UseUV2", Float) = 0
_PropertyNormalUseUV2 ("Normal UseUV2", Float) = 0
_PropertyMaskChannel ("Mask Channel", Float) = 0
_PropertyMask2Channel ("Mask2 Channel", Float) = 0
_PropertyTexUVSpeed ("Property Tex UV Speed/Flip", Vector) = (3,3,0,0)
_PropertyTexUVFlipSpeed ("Property Tex UV FlipSpeed", Range(0,50)) = 25
_PropertyMaskUVSpeed ("Property Mask UV Speed/Flip", Vector) = (8,2,0,0)
_PropertyMaskUVFlipSpeed ("Property Mask UV FlipSpeed", Range(0,50)) = 50
_PropertyMask2UVSpeed ("Property Mask2 UV Speed/Flip", Vector) = (0,0,0,0)
_PropertyNormalUVSpeed ("Property Normal UV Speed/Flip", Vector) = (0,0,0,0)
_FresnelWidth ("Fresnel Width", Range(0,10)) = 3.5
_FresnelMaskWidth ("Fresnel Mask Width", Range(0,10)) = 5
_FresnelFlashing ("Fresnel Flashing", Range(0,10)) = 4
_DitherAlpha ("Dither Alpha", Range(0,1)) = 1
_DitherAlpha2 ("Dither Alpha 2", Range(0,1)) = 1
_DecolorizationContrast ("Decolorization Contrast", Vector) = (1,1,0,0)
_ReceiveShadows ("Receive Shadows", Float) = 1
_ReceiveAddShadows ("Receive Add Shadows", Float) = 1
_ZWrite ("ZWrite", Float) = 0
_IgnoreTimeScale ("Ignore Time Scale", Float) = 0
_LightDirectionFromCamera ("Light Direction From Camera", Range(0,1)) = 0
_CameraToLightRadian ("Camera To Light Radian", Float) = 0
_MiddlePointPosition ("Middle Point Position", Vector) = (0,0,0,0)
_CharacterMainLightData ("Character Main Light Data", Vector) = (-1,0,0,0)
_HeadMatrixWS2OS0 ("HeadMatrixWS2OS0", Vector) = (1,0,0,0)
_HeadMatrixWS2OS1 ("HeadMatrixWS2OS1", Vector) = (0,1,0,0)
_HeadMatrixWS2OS2 ("HeadMatrixWS2OS2", Vector) = (0,0,1,0)
_HeadMatrixWS2OS3 ("HeadMatrixWS2OS3", Vector) = (1,1,1,0)
_OverrideMainLightParam ("覆盖主光源参数", Float) = 0
_OverrideMainLightColor ("MainLightColor", Color) = (1,1,1,1)
_BrightMultiplier ("Bright Multiplier (CG Only)", Range(0,100)) = 1
_LayerIDColor ("Layer ID Color", Color) = (1,1,1,1)
_CharacterSimplify ("Character Simplify", Float) = 0
_PerObjectShadowIntensity ("Per-Object Shadow Intensity 1", Range(0,1)) = 1
_ShadowZOffset ("Shadow Z Offset", Float) = 0
_ShadowZOffsetWholeMesh ("Shadow Z Offset Whole Mesh", Float) = 0
_AdditionalLightIntensity ("Additional Light Intensity", Float) = 1
_StencilReadMask ("StencilReadMask", Float) = 1
_StencilComFunc ("StencilCompareFunc", Float) = 0
_SpecSocketBindPoseMat0 ("Spec Socket Bind Pose Mat 0", Vector) = (1,0,0,0)
_SpecSocketBindPoseMat1 ("Spec Socket Bind Pose Mat 1", Vector) = (0,1,0,0)
_SpecSocketBindPoseMat2 ("Spec Socket Bind Pose Mat 2", Vector) = (0,0,1,0)
_SpecSocketBindPoseMat3 ("Spec Socket Bind Pose Mat 3", Vector) = (0,0,0,1)
_SpecSocketPosOffset ("Spec Socket Pos Offset", Vector) = (0,0,0,1)
_SpecSocketGPUAnimInstanceID ("Spec Socket GPUAnimInstanceID", Float) = 0
_SpecSocketTotalNumberOfBones ("Spec Socket TotalNumberOfBones", Float) = 0
_SpecSocketBoneIndex ("Spec Socket Bone Index", Float) = 0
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
#pragma shader_feature_local _ _CHAR_ENABLE_ANY_HIT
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



float4 _MiddlePointPosition;

float4 _AmbientLights[16];
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _EyeColorMap;

struct t0_t {
  float val[32];
};











// 3Dmigoto declarations
#define cmp -


void RecoveredMain(
  float3 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : COLOR0,
  float4 v4 : TEXCOORD0,
  float4 v5 : TEXCOORD1,
  float4 v6 : TEXCOORD2,
  float4 v7 : TEXCOORD3,
  float3 v8 : TEXCOORD4,
  out float4 o0 : TEXCOORD0,
  out float4 o1 : TEXCOORD1,
  out float3 o2 : TEXCOORD2,
  out float p2 : TEXCOORD5,
  out float4 o3 : TEXCOORD3,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8,
  out float4 o8 : SV_POSITION0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o8.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
  r1.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r1.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r1.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = max(1.17549435e-38, r0.w);
  r0.w = rsqrt(r0.w);
  o2.xyz = r1.xyz * r0.www;
  o3.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r0.xyz;
  r0.w = cmp(0 < 1);
  if (r0.w != 0) {
    r1.x = (int)((float4(0,0,0,0)).z);
    r1.y = 1 + -1;
    r1.x = min((int)r1.x, (int)r1.y);
    r1.x = max(0, (int)r1.x);
    r1.x = RecoveredEntityValue(16/4);
    r1.y = RecoveredEntityValue(16/4+1);
    r1.z = RecoveredEntityValue(16/4+2);
  } else {
    r1.xyz = float3(0,0,0);
  }
  r1.xyz = -(float3(_MiddlePointPosition.x,_MiddlePointPosition.y,_MiddlePointPosition.z)) + r1.xyz;
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r1.w = dot(-(float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])), -(float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])));
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r2.xyz = -(float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * r1.www;
  r1.w = dot((float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])), (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])));
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r3.xy = (float2(unity_ObjectToWorld[0][1],unity_ObjectToWorld[2][1])) * r1.ww;
  r1.w = dot(r2.xyz, r1.xyz);
  r1.w = 0.5 * abs(r1.w);
  r1.xz = r1.ww * r3.xy + r1.xz;
  r1.y = dot(r1.xyz, r1.xyz);
  r1.y = rsqrt(r1.y);
  r1.xz = r1.xz * r1.yy;
  r1.y = 9.99999975e-06;
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.xyz = (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])) * r1.yyy;
  r1.xyw = (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])) * r1.xxx + r2.xyz;
  r1.xyz = (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])) * r1.zzz + r1.xyw;
  r1.x = dot(r1.xyz, r1.xyz);
  r1.x = rsqrt(r1.x);
  r1.xy = r1.zy * r1.xx;
  r1.z = 255 * v3.x;
  r1.w = v3.z * 255 + 0.5;
  r1.w = (uint)r1.w;
  r2.xy = (int2)r1.ww & int2(16,3);
  r1.w = min(abs(r1.x), abs(r1.y));
  r2.z = max(abs(r1.x), abs(r1.y));
  r2.z = 1 / r2.z;
  r1.w = r2.z * r1.w;
  r2.z = r1.w * r1.w;
  r2.w = r2.z * 0.0208350997 + -0.0851330012;
  r2.w = r2.z * r2.w + 0.180141002;
  r2.w = r2.z * r2.w + -0.330299497;
  r2.z = r2.z * r2.w + 0.999866009;
  r2.w = r2.z * r1.w;
  r3.x = cmp(abs(r1.y) < abs(r1.x));
  r2.w = r2.w * -2 + 1.57079637;
  r2.w = r3.x ? r2.w : 0;
  r1.w = r1.w * r2.z + r2.w;
  r2.z = cmp(r1.y < -r1.y);
  r2.z = r2.z ? -3.141593 : 0;
  r1.w = r2.z + r1.w;
  r2.z = min(-r1.x, r1.y);
  r1.x = max(-r1.x, r1.y);
  r1.y = cmp(r2.z < -r2.z);
  r1.x = cmp(r1.x >= -r1.x);
  r1.x = r1.x ? r1.y : 0;
  r1.x = r1.x ? -r1.w : r1.w;
  o0.w = 0.318309873 * r1.x;
  r1.x = cmp(0 < r1.x);
  r3.x = 1 + -v4.x;
  r3.z = v4.x;
  r3.yw = v7.yx;
  r1.xy = r1.xx ? r3.xy : r3.zw;
  r2.xy = (uint2)r2.xy;
  p2.x = -r2.y * 0.200000003 + 0.899999976;
  if (r0.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r1.w = 1 + -1;
    r0.w = min((int)r1.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(52/4);
  } else {
    r0.w = 0;
  }
  o6.x = 1 + -r0.w;
  r0.w = min(4, ((float4(0,0,0,0)).x));
  r0.w = (int)r0.w;
  r1.w = cmp(0 < (int)r0.w);
  if (r1.w != 0) {
    r2.yzw = (float3(_AmbientLights[0].x,_AmbientLights[0].y,_AmbientLights[0].z)) + -r0.xyz;
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = max(1.17549435e-38, r1.w);
    r3.x = rsqrt(r1.w);
    r2.yzw = r3.xxx * r2.yzw;
    r3.y = (_AmbientLights[2].x) * r1.w;
    r3.z = cmp(-0.5 < (_AmbientLights[2].y));
    r4.x = 1 / r1.w;
    r4.y = r3.y * r3.y;
    r3.x = 1;
    r3.xy = r3.zz ? r4.xy : r3.xy;
    r1.w = cmp((_AmbientLights[2].y) < -1.5);
    r3.z = cmp(r3.y >= 1);
    r3.z = r3.z ? 1.000000 : 0;
    r1.w = r1.w ? r3.z : r3.y;
    r1.w = saturate(1 + -r1.w);
    r1.w = r1.w * r1.w;
    r1.w = r3.x * r1.w;
    r2.y = dot((float3(_AmbientLights[1].x,_AmbientLights[1].y,_AmbientLights[1].z)), r2.yzw);
    r2.y = saturate(r2.y * (_AmbientLights[2].z) + (_AmbientLights[2].w));
    r2.y = r2.y * r2.y;
    r1.w = r2.y * r1.w;
    r1.w = ((0.0)) * r1.w;
    r2.yzw = (float3(_AmbientLights[3].x,_AmbientLights[3].y,_AmbientLights[3].z)) * r1.www;
    r1.w = cmp(1 < (int)r0.w);
    if (r1.w != 0) {
      r3.xyz = (float3(_AmbientLights[4].x,_AmbientLights[4].y,_AmbientLights[4].z)) + -r0.xyz;
      r1.w = dot(r3.xyz, r3.xyz);
      r1.w = max(1.17549435e-38, r1.w);
      r3.w = rsqrt(r1.w);
      r3.xyz = r3.xyz * r3.www;
      r4.y = (_AmbientLights[6].x) * r1.w;
      r3.w = cmp(-0.5 < (_AmbientLights[6].y));
      r5.x = 1 / r1.w;
      r5.y = r4.y * r4.y;
      r4.x = 1;
      r4.xy = r3.ww ? r5.xy : r4.xy;
      r1.w = cmp((_AmbientLights[6].y) < -1.5);
      r3.w = cmp(r4.y >= 1);
      r3.w = r3.w ? 1.000000 : 0;
      r1.w = r1.w ? r3.w : r4.y;
      r1.w = saturate(1 + -r1.w);
      r1.w = r1.w * r1.w;
      r1.w = r4.x * r1.w;
      r3.x = dot((float3(_AmbientLights[5].x,_AmbientLights[5].y,_AmbientLights[5].z)), r3.xyz);
      r3.x = saturate(r3.x * (_AmbientLights[6].z) + (_AmbientLights[6].w));
      r3.x = r3.x * r3.x;
      r1.w = r3.x * r1.w;
      r1.w = ((0.0)) * r1.w;
      r3.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r1.www + r2.yzw;
      r1.w = cmp(2 < (int)r0.w);
      if (r1.w != 0) {
        r4.xyz = (float3(_AmbientLights[8].x,_AmbientLights[8].y,_AmbientLights[8].z)) + -r0.xyz;
        r1.w = dot(r4.xyz, r4.xyz);
        r1.w = max(1.17549435e-38, r1.w);
        r3.w = rsqrt(r1.w);
        r4.xyz = r4.xyz * r3.www;
        r5.y = (_AmbientLights[10].x) * r1.w;
        r3.w = cmp(-0.5 < (_AmbientLights[10].y));
        r6.x = 1 / r1.w;
        r6.y = r5.y * r5.y;
        r5.x = 1;
        r5.xy = r3.ww ? r6.xy : r5.xy;
        r1.w = cmp((_AmbientLights[10].y) < -1.5);
        r3.w = cmp(r5.y >= 1);
        r3.w = r3.w ? 1.000000 : 0;
        r1.w = r1.w ? r3.w : r5.y;
        r1.w = saturate(1 + -r1.w);
        r1.w = r1.w * r1.w;
        r1.w = r5.x * r1.w;
        r3.w = dot((float3(_AmbientLights[9].x,_AmbientLights[9].y,_AmbientLights[9].z)), r4.xyz);
        r3.w = saturate(r3.w * (_AmbientLights[10].z) + (_AmbientLights[10].w));
        r3.w = r3.w * r3.w;
        r1.w = r3.w * r1.w;
        r1.w = ((0.0)) * r1.w;
        r4.xyz = (float3(_AmbientLights[11].x,_AmbientLights[11].y,_AmbientLights[11].z)) * r1.www + r3.xyz;
        r0.w = cmp(3 < (int)r0.w);
        if (r0.w != 0) {
          r5.xyz = (float3(_AmbientLights[12].x,_AmbientLights[12].y,_AmbientLights[12].z)) + -r0.xyz;
          r0.w = dot(r5.xyz, r5.xyz);
          r0.w = max(1.17549435e-38, r0.w);
          r1.w = rsqrt(r0.w);
          r5.xyz = r5.xyz * r1.www;
          r6.y = (_AmbientLights[14].x) * r0.w;
          r1.w = cmp(-0.5 < (_AmbientLights[14].y));
          r7.x = 1 / r0.w;
          r7.y = r6.y * r6.y;
          r6.x = 1;
          r6.xy = r1.ww ? r7.xy : r6.xy;
          r0.w = cmp((_AmbientLights[14].y) < -1.5);
          r1.w = cmp(r6.y >= 1);
          r1.w = r1.w ? 1.000000 : 0;
          r0.w = r0.w ? r1.w : r6.y;
          r0.w = saturate(1 + -r0.w);
          r0.w = r0.w * r0.w;
          r0.w = r6.x * r0.w;
          r1.w = dot((float3(_AmbientLights[13].x,_AmbientLights[13].y,_AmbientLights[13].z)), r5.xyz);
          r1.w = saturate(r1.w * (_AmbientLights[14].z) + (_AmbientLights[14].w));
          r1.w = r1.w * r1.w;
          r0.w = r1.w * r0.w;
          r0.w = ((0.0)) * r0.w;
          o7.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r0.www + r4.xyz;
        } else {
          o7.xyz = r4.xyz;
        }
      } else {
        o7.xyz = r3.xyz;
      }
    } else {
      o7.xyz = r2.yzw;
    }
  } else {
    o7.xyz = float3(0,0,0);
  }
  r0.w = (uint)r1.z;
  r3.x = (int)r0.w & 15;
  r0.w = (uint)r0.w >> 4;
  r3.y = (int)-r0.w + 15;
  r3.zw = float2(0,0);
  r3.xyzw = _EyeColorMap.Load(r3.xyz).xyzw;
  o0.xy = v4.xy;
  o0.z = r1.x;
  o1.xy = v6.xy;
  o1.zw = v7.xy;
  o5.xyzw = float4(2,2,2,1) * r3.xyzw;
  o6.y = r2.x;
  o6.z = r1.y;
  o6.w = v3.w;
  o4.xyz = r0.xyz;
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







float4 _PerObjectShadowAtlas_TexelSize;
float4x4 _SceneWeatherParamsPart1;
float4x4 _SceneFogParamsPart1;
float4x4 _SceneFogParamsPart2;
float4x4 _SceneFogParamsPart3;
float4x4 _SceneFogParamsPart4;
float4 _CascadeShadowSplitSpheres0;
float4 _CascadeShadowSplitSpheres1;
float4 _CascadeShadowSplitSpheres2;
float4 _CascadeShadowSplitSpheres3;
float4 _CascadeShadowSplitSphereRadii;
float4 _MainLightShadowParamsNew;
float4 _MainLightShadowmapSize;
float4x4 _MainLightWorldToShadow[5];


float4 _PerObjectShadowData;
float4 _PerObjectShadowResolve_ST;
float4 _PerObjectShadowOffsetWS;
float4 _EntityInfo;
float4x4 _PerObjectShadowUvMatrix;
float4 _OverrideColor;

float4 _Color;
float4 _ShallowColor;
float4 _ShadowColor;
float _ShadowColorFadeByZ;
float _ReceiveShadows;
float _AlbedoSmoothness;
float _ShadowNormalBias;
float _UseOverlayTex;
float _OverlayTexScale;
float _Override;
float _PerObjectShadowIntensity;
float4 RecoveredCB1(int index) { switch(index) { case 0: return float4(_MainLightWorldToShadow[0][0][0],_MainLightWorldToShadow[0][1][0],_MainLightWorldToShadow[0][2][0],_MainLightWorldToShadow[0][3][0]);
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
case 24: return float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w);
case 25: return float4(_MainLightShadowParamsNew.x,_MainLightShadowParamsNew.y,_MainLightShadowParamsNew.z,_MainLightShadowParamsNew.w);
case 26: return float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.z,_MainLightShadowmapSize.w); } return 0; }
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _PerObjectShadowAtlas;

Texture2D<float4> _LightTex;

Texture2D<float4> _MainTex;

Texture2D<float4> _CharacterOverlayTex;

struct t1_t {
  float val[32];
};


Texture2DArray<float4> _MainLightShadowmapTexture;

SamplerComparisonState sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare;

SamplerState sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW;












// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : TEXCOORD0,
  float4 v1 : TEXCOORD1,
  float3 v2 : TEXCOORD2,
  float w2 : TEXCOORD5,
  float4 v3 : TEXCOORD3,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  float4 v8 : SV_POSITION0,
  uint v9 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.xy, ((0.0))).xyzw;
  r1.xyz = (float3(_Color.x,_Color.y,_Color.z)) * r0.xyz;
  r2.xyz = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.zy, ((0.0))).xyw;
  r2.xyz = saturate(r2.xyz);
  r1.w = cmp(0.5 < v6.y);
  r2.x = r1.w ? r2.x : v6.z;
  r2.w = cmp(0.400000006 < r2.y);
  r3.x = cmp(r2.y < 0.949999988);
  r2.w = r2.w ? r3.x : 0;
  r3.x = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.xy, ((0.0))).y;
  r3.x = saturate(r3.x);
  r2.y = r2.w ? r2.y : r3.x;
  r1.w = r1.w ? r2.z : 1;
  r2.z = dot(v2.xyz, v2.xyz);
  r2.z = rsqrt(r2.z);
  r3.xyz = v2.xyz * r2.zzz;
  r2.z = cmp(0.5 < (_UseOverlayTex));
  r4.xy = (float2(_OverlayTexScale,_OverlayTexScale)) * v0.xy;
  r4.xyz = lerp(float3(0.5,0.5,0.5),_CharacterOverlayTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r4.xy, ((0.0))).xyz,RecoveredOverlayStrength);
  r0.xyz = r0.xyz * (float3(_Color.x,_Color.y,_Color.z)) + r4.xyz;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = r2.zzz ? r0.xyz : r1.xyz;
  r1.xyz = v5.xyz * r0.xyz;
  r0.w = v5.w * r0.w;
  r4.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -v4.xyz;
  r2.z = dot(r4.xyz, r4.xyz);
  r2.w = sqrt(r2.z);
  r3.w = cmp(0 < 1);
  if (r3.w != 0) {
    r4.w = (int)((float4(0,0,0,0)).z);
    r5.x = 1 + -1;
    r4.w = min((int)r5.x, (int)r4.w);
    r4.w = max(0, (int)r4.w);
    r5.x = RecoveredEntityValue(0/4);
    r5.y = RecoveredEntityValue(0/4+1);
    r5.z = RecoveredEntityValue(0/4+2);
    r5.w = RecoveredEntityValue(0/4+3);
    r6.x = RecoveredEntityValue(16/4);
    r6.y = RecoveredEntityValue(16/4+1);
    r6.z = RecoveredEntityValue(16/4+2);
    r6.w = RecoveredEntityValue(16/4+3);
    r7.y = RecoveredEntityValue(32/4);
    r7.x = r6.w;
  } else {
    r7.xy = float2(0,0);
    r5.xyzw = float4(0,0,0,0);
    r6.xyz = float3(0,0,0);
  }
  r6.xyz = -v4.xyz + r6.xyz;
  r4.w = dot(r6.xyz, r6.xyz);
  r4.w = max(1.17549435e-38, r4.w);
  r6.w = rsqrt(r4.w);
  r5.w = r5.w * r5.w;
  r4.w = r4.w / r5.w;
  r4.w = 1 + -r4.w;
  r4.w = max(0, r4.w);
  r5.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r5.xyz;
  r5.xyz = r4.www * r5.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r5.w = -1 + r4.w;
  r4.w = r4.w * r5.w + 1;
  r5.w = cmp(0.5 < ((0.0)));
  if (r5.w != 0) {
    r5.w = cmp(0.99000001 < r1.w);
    r7.z = cmp(((0.0)) < 0.5);
    r5.w = r5.w ? r7.z : 0;
    if (r5.w == 0) {
      r8.xyz = r3.xyz * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + v4.xyz;
      r8.xyz = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r8.xyz;
      r9.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r8.yyy;
      r8.xyw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r8.xxx + r9.xyz;
      r8.xyz = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r8.zzz + r8.xyw;
      r8.xyz = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r8.xyz;
      r7.zw = r8.xy * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
      r8.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r7.zw;
      r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xy, r8.z).x;
      r9.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r7.zwzw;
      r8.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r9.xy, r8.z).x;
      r5.w = r8.x + r5.w;
      r8.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r9.zw, r8.z).x;
      r5.w = r8.x + r5.w;
      r8.xy = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r7.zw;
      r8.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xy, r8.z).x;
      r5.w = r8.x + r5.w;
      r9.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r7.zwzw;
      r8.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r9.xy, r8.z).x;
      r5.w = r8.x + r5.w;
      r8.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r9.zw, r8.z).x;
      r5.w = r8.x + r5.w;
      r9.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r7.zwzw;
      r8.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r9.xy, r8.z).x;
      r5.w = r8.x + r5.w;
      r8.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r9.zw, r8.z).x;
      r5.w = r8.x + r5.w;
      r7.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.zw, r8.z).x;
      r5.w = r7.z + r5.w;
      r7.z = (_PerObjectShadowIntensity) + -r1.w;
      r7.z = max(((0.0)), r7.z);
      r5.w = r5.w * 0.111100003 + -1;
      r5.w = r7.z * r5.w + 1;
    } else {
      r5.w = 1;
    }
    r5.w = -1 + r5.w;
    r5.w = (_PerObjectShadowData.x) * r5.w;
    r8.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + v4.xyz;
    r9.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + v4.xyz;
    r10.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + v4.xyz;
    r11.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + v4.xyz;
    r8.x = dot(r8.xyz, r8.xyz);
    r8.y = dot(r9.xyz, r9.xyz);
    r8.z = dot(r10.xyz, r10.xyz);
    r8.w = dot(r11.xyz, r11.xyz);
    r8.xyzw = cmp(r8.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r9.xyzw = r8.xyzw ? float4(1,1,1,1) : 0;
    r8.xyz = r8.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r8.xyz = r9.yzw + r8.xyz;
    r9.yzw = max(float3(0,0,0), r8.xyz);
    r7.z = dot(r9.xyzw, float4(4,3,2,1));
    r8.z = 4 + -r7.z;
    r7.z = (uint)r8.z;
    r7.z = (uint)r7.z << 2;
    r9.xyz = RecoveredCB1((int)(r7.z+1)).xyz * v4.yyy;
    r9.xyz = RecoveredCB1((int)(r7.z+0)).xyz * v4.xxx + r9.xyz;
    r9.xyz = RecoveredCB1((int)(r7.z+2)).xyz * v4.zzz + r9.xyz;
    r9.xyz = RecoveredCB1((int)(r7.z+3)).xyz + r9.xyz;
    r7.zw = float2(1024,1024) * r9.xy;
    r7.zw = frac(r7.zw);
    r7.z = dot(r7.zw, float2(12.9898005,78.2330017));
    r7.z = sin(r7.z);
    r7.z = 43758.5469 * r7.z;
    r7.z = frac(r7.z);
    sincos(r7.z, r10.x, r11.x);
    r12.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r10.xz = r10.xx;
    r10.yw = r11.xx;
    r10.xyzw = r10.xyzw * r12.xyzw;
    r11.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r10.xyzw;
    r7.zw = r11.xz + r11.yw;
    r8.xy = r7.zw + r9.xy;
    r7.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r11.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r11.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r11.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r11.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r11.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r11.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r11.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r11.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r11.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r10.xyzw;
    r11.xy = r11.xz + r11.yw;
    r8.xy = r11.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r10.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r10.xyzw;
    r10.xy = r10.xz + r10.yw;
    r8.xy = r10.xy + r9.xy;
    r7.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r9.z).x;
    r7.z = r7.z + r7.w;
    r7.z = (_MainLightShadowParamsNew.x) * r7.z;
    r7.w = 1 + -(_MainLightShadowParamsNew.x);
    r7.z = r7.z * 0.0908999965 + r7.w;
    r7.w = cmp(0 >= r9.z);
    r8.x = cmp(r9.z >= 1);
    r7.w = (int)r7.w | (int)r8.x;
    r7.z = r7.w ? 1 : r7.z;
    r7.w = 1 + -r7.x;
    r7.x = (_EntityInfo.y) * r7.w + r7.x;
    r7.x = r7.z * r7.x;
    r7.y = saturate(r7.y * 2 + -1);
    r7.z = ((float4(_MainLightColor.rgb,1)).w) * r7.y;
    r7.w = cmp(0.5 < (_PerObjectShadowData.x));
    r5.w = r7.y * r5.w + 1;
    r5.w = min(1, r5.w);
    r5.w = r7.w ? r5.w : 1;
    r5.w = r5.w * r7.x;
    r7.x = 1 + -(_ReceiveShadows);
    r7.x = r5.w * (_ReceiveShadows) + r7.x;
    r7.y = (_ReceiveShadows) * r7.z;
    r7.z = -r7.z * (_ReceiveShadows) + 1;
    r5.w = r5.w * r7.y + r7.z;
  } else {
    r7.x = 1;
    r5.w = 1;
  }
  r7.y = saturate(2.5 * ((float4(0,0,0,0)).w));
  r7.z = 1 + -r7.y;
  r5.w = r7.z * r5.w + r7.y;
  r5.xyz = float3(-0.800000012,-0.800000012,-0.800000012) + r5.xyz;
  r5.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r5.xyz + float3(0.800000012,0.800000012,0.800000012);
  r2.z = rsqrt(r2.z);
  r4.xyz = r4.xyz * r2.zzz;
  r6.xyz = r6.xyz * r6.www + -r4.xyz;
  r4.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r6.xyz + r4.xyz;
  r2.z = cmp(((float4(0,0,0,0)).w) != 0.000000);
  r6.x = dot((float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)), v4.xyz);
  r6.x = saturate(-((float4(0,0,0,0)).w) + r6.x);
  r6.yzw = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) * r5.xyz;
  r7.yzw = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r5.xyz;
  r7.yzw = -r5.xyz * (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r7.yzw;
  r6.yzw = (float3((float4(1,1,1,0)).w,(float4(1,1,1,0)).w,(float4(1,1,1,0)).w)) * r7.yzw + r6.yzw;
  r6.yzw = r6.yzw + -r5.xyz;
  r6.xyz = r6.xxx * r6.yzw + r5.xyz;
  r5.xyz = r2.zzz ? r6.xyz : r5.xyz;
  r2.z = -0.5 + r2.y;
  r2.z = saturate(2.5 * r2.z);
  r6.x = 0.0250000004 + -(_AlbedoSmoothness);
  r2.z = r2.z * r6.x + (_AlbedoSmoothness);
  r6.x = cmp(0.949999988 >= r2.y);
  r6.x = r6.x ? 1.000000 : 0;
  r2.z = r6.x * r2.z;
  r2.y = cmp(r2.y >= 0.400000006);
  r2.y = r2.y ? 1.000000 : 0;
  r2.y = r2.z * r2.y;
  r2.y = max(9.99999975e-06, r2.y);
  r6.yw = rcp(r2.yy);
  r2.x = r2.x * 1.20000005 + -0.600000024;
  r2.z = r2.y * 4 + 1;
  r2.x = r2.x / r2.z;
  r8.x = 0.600000024 + r2.x;
  r8.y = r8.x + -r2.y;
  r8.z = -r2.y * 2 + r8.x;
  r9.xyzw = abs(v0.wwww) + -r8.xyyz;
  r6.xz = -r6.ww;
  r6.xyzw = saturate(r9.xyzw * r6.xyzw);
  r8.w = -0.125 + r8.z;
  r2.xy = abs(v0.ww) + -r8.zw;
  r8.zw = saturate(float2(-8,8) * r2.xy);
  r2.x = r7.x + -r5.w;
  r2.x = (_EntityInfo.y) * r2.x + r5.w;
  r2.y = saturate(r2.x * -2 + 1);
  if (r3.w != 0) {
    r2.z = (int)((float4(0,0,0,0)).z);
    r5.w = 1 + -1;
    r2.z = min((int)r5.w, (int)r2.z);
    r2.z = max(0, (int)r2.z);
    r2.z = RecoveredEntityValue(32/4);
  } else {
    r2.z = 0;
  }
  r2.y = r2.y * r2.z;
  r8.x = min(r6.x, r6.w);
  r8.y = min(r8.w, r6.z);
  if (r3.w != 0) {
    r2.z = (int)((float4(0,0,0,0)).z);
    r5.w = 1 + -1;
    r2.z = min((int)r5.w, (int)r2.z);
    r2.z = max(0, (int)r2.z);
    r2.z = RecoveredEntityValue(52/4);
  } else {
    r2.z = 0;
  }
  r5.w = r2.y * r2.z;
  r6.x = -r6.y * r5.w + r6.y;
  if (r3.w != 0) {
    r6.z = (int)((float4(0,0,0,0)).z);
    r6.w = 1 + -1;
    r6.z = min((int)r6.z, (int)r6.w);
    r6.z = max(0, (int)r6.z);
    r6.z = RecoveredEntityValue(52/4);
  } else {
    r6.z = 0;
  }
  r2.y = -r2.y * r2.z + r6.z;
  r2.z = cmp(0.5 < (_EntityInfo.y));
  r6.z = -1 + r2.y;
  r6.z = ((float4(_MainLightColor.rgb,1)).w) * r6.z + 1;
  r2.y = r2.z ? r6.z : r2.y;
  r7.xyz = r8.xyz * r2.yyy;
  if (r3.w != 0) {
    r2.y = (int)((float4(0,0,0,0)).z);
    r6.z = 1 + -1;
    r2.y = min((int)r6.z, (int)r2.y);
    r2.y = max(0, (int)r2.y);
    r2.y = RecoveredEntityValue(28/4);
  } else {
    r2.y = 0;
  }
  r8.xyz = -r7.xyz * r2.yyy + r8.xyz;
  r6.z = r8.x + r8.y;
  r6.z = r6.z + r8.z;
  r5.w = r6.y * r5.w + r6.z;
  r6.y = -r6.x * v6.x + r6.x;
  r6.z = max(9.99999975e-06, (_AlbedoSmoothness));
  r6.w = rcp(r6.z);
  r3.x = dot(r3.xyz, r4.xyz);
  r3.z = 1 + r3.x;
  r7.w = 3 * r4.y;
  r7.w = min(1, r7.w);
  r3.y = -r7.w * 0.5 + r3.y;
  r3.y = saturate(1.5 + r3.y);
  r8.xyz = r3.zzz * r3.yyy + float3(-1,-0.666700006,-1.33329999);
  r9.x = 3 * r8.x;
  r3.yz = float2(1.5,4.5) * r6.zz;
  r9.yz = r8.xx * float2(3,3) + -r3.yz;
  r9.xyz = float3(3,1,-1) + r9.xyz;
  r3.y = -r6.z * 3 + 2;
  r9.xyw = r9.xyz / r3.yyy;
  r10.xyz = float3(1,1,1) + -r9.xyw;
  r8.xyz = r6.www * r8.yzz + float3(0.5,0.5,-0.5);
  r11.xyz = float3(1,1,1) + -r8.xyz;
  r12.yw = min(r11.xy, r9.xy);
  r9.xz = min(r10.yz, r8.xz);
  r12.x = r10.x;
  r12.z = r9.x;
  r12.xyz = saturate(r12.xyz);
  r9.y = saturate(min(r11.z, r8.y));
  r9.x = saturate(r12.w);
  r9.zw = saturate(r9.zw);
  r8.xyzw = r2.xxxx * float4(2,2,-2,-2) + float4(0,-1,1,2);
  r8.x = saturate(min(r8.x, r8.w));
  r8.yz = saturate(r8.yz);
  if (r2.z != 0) {
    if (r3.w != 0) {
      r2.x = (int)((float4(0,0,0,0)).z);
      r2.z = 1 + -1;
      r2.x = min((int)r2.x, (int)r2.z);
      r2.x = max(0, (int)r2.x);
      r2.x = RecoveredEntityValue(32/4);
    } else {
      r2.x = 0;
    }
    r2.x = ((float4(_MainLightColor.rgb,1)).w) * r2.x;
    r3.y = r8.x * r2.x;
    r6.zw = -r8.zx * r2.xx + r8.zx;
    r2.z = r6.z + r6.w;
    r3.z = r8.y + r2.z;
    if (r3.w != 0) {
      r2.z = (int)((float4(0,0,0,0)).z);
      r6.z = 1 + -1;
      r2.z = min((int)r6.z, (int)r2.z);
      r2.z = max(0, (int)r2.z);
      r2.z = RecoveredEntityValue(28/4);
    } else {
      r2.z = 0;
    }
    r8.xy = r3.yz * r2.zz;
    r3.yz = -r3.yz * r2.zz + r3.yz;
    r2.z = r3.y + r3.z;
    r8.z = r8.z * r2.x + r2.z;
  } else {
    if (r3.w != 0) {
      r2.x = (int)((float4(0,0,0,0)).z);
      r2.z = 1 + -1;
      r2.x = min((int)r2.x, (int)r2.z);
      r2.x = max(0, (int)r2.x);
      r2.x = RecoveredEntityValue(32/4);
    } else {
      r2.x = 0;
    }
    r8.xz = r8.xz * r2.xx;
  }
  r2.x = 1 + -r12.x;
  r2.x = r2.x + -r12.y;
  r2.x = r2.x + -r12.z;
  r2.x = r8.z * r2.x + r12.z;
  r2.z = r8.x + r8.y;
  r3.yz = r9.xy * r2.zz;
  r2.z = r9.z + r9.w;
  r2.z = r2.z * r8.x + r3.z;
  r6.zw = r9.zw * r8.yy;
  r3.z = v6.x * r12.x;
  r7.w = -r12.x * v6.x + r12.x;
  r7.w = r12.y + r7.w;
  r7.x = r7.x * r2.y + -r2.z;
  r2.z = r1.w * r7.x + r2.z;
  r7.xy = r7.yz * r2.yy + -r6.zw;
  r6.zw = r1.ww * r7.xy + r6.zw;
  r2.y = r6.x * v6.x + -r3.z;
  r2.y = r1.w * r2.y + r3.z;
  r3.z = -r7.w + r6.y;
  r3.z = r1.w * r3.z + r7.w;
  r5.w = r5.w + -r2.x;
  r2.x = r1.w * r5.w + r2.x;
  r1.w = r1.w * -r3.y + r3.y;
  r2.w = 0.437249988 * r2.w;
  r2.w = min(1, r2.w);
  r6.x = r2.w * ((float4(0,0,0,0)).w) + -r2.w;
  r6.y = -r2.w * ((float4(0,0,0,0)).w) + r2.w;
  r6.xy = float2(1,-1) + r6.xy;
  r6.xy = (float2(_ShadowColorFadeByZ,_ShadowColorFadeByZ)) * r6.xy + float2(0,1);
  r7.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z));
  r2.w = r7.x + r7.y;
  r2.w = r2.w + r7.z;
  r2.w = 0.333330005 * r2.w;
  r8.xyz = saturate(r7.xyz / r2.www);
  r7.xyz = r7.xyz * r6.yyy;
  r7.xyz = r8.xyz * r6.xxx + r7.xyz;
  r8.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + (float3(_ShadowColor.x,_ShadowColor.y,_ShadowColor.z));
  r2.w = r8.x + r8.y;
  r2.w = r2.w + r8.z;
  r2.w = 0.333330005 * r2.w;
  r9.xyz = saturate(r8.xyz / r2.www);
  r8.xyz = r8.xyz * r6.yyy;
  r8.xyz = r9.xyz * r6.xxx + r8.xyz;
  r9.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r7.xyz;
  r7.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r7.xyz;
  r10.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r8.xyz;
  r8.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r8.xyz;
  r2.w = max(r5.x, r5.y);
  r2.w = max(r2.w, r5.z);
  r3.y = cmp(r2.w == 0.000000);
  r5.w = max(0.00999999978, r2.w);
  r5.w = rcp(r5.w);
  r3.y = r3.y ? 0 : r5.w;
  if (r3.w != 0) {
    r5.w = (int)((float4(0,0,0,0)).z);
    r6.x = 1 + -1;
    r5.w = min((int)r6.x, (int)r5.w);
    r5.w = max(0, (int)r5.w);
    r5.w = RecoveredEntityValue(32/4);
  } else {
    r5.w = 0;
  }
  r6.x = 1 + -r4.w;
  r4.w = r5.w * r6.x + r4.w;
  r11.xyz = r5.xyz * r4.www;
  r2.w = cmp(1 < r2.w);
  r2.w = r2.w ? r3.y : 1;
  r12.xyz = r11.xyz * r2.www;
  r10.xyz = r10.xyz * r3.zzz;
  r8.xyz = r8.xyz * r2.yyy + r10.xyz;
  r2.xyw = r7.xyz * r2.xxx + r8.xyz;
  r2.xyw = r9.xyz * r1.www + r2.xyw;
  r6.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r6.zzz;
  r6.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r2.zzz + r6.xyz;
  r6.xyz = r6.xyz + r6.www;
  r6.xyz = r11.xyz * r6.xyz;
  r2.xyz = r12.xyz * r2.xyw + r6.xyz;
  r2.xyz = r2.xyz + -r5.xyz;
  r2.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r2.xyz + r5.xyz;
  r1.w = dot(r1.xyz, float3(0.289999992,0.600000024,0.109999999));
  r1.w = r1.w * 0.287499994 + 1.4375;
  r2.w = dot(r4.xyz, v2.xyz);
  r3.y = r2.w + -r3.x;
  r3.y = saturate(-r3.y * 3 + 1);
  r3.z = r3.y + r3.y;
  r3.y = sqrt(r3.y);
  r3.y = r3.z * r3.y;
  r3.y = min(1, r3.y);
  r3.z = r3.x * 0.5 + 0.5;
  r3.x = saturate(r3.x);
  r3.y = r3.z * r3.y + -r3.x;
  r3.x = r3.y * 0.5 + r3.x;
  r2.w = saturate(r2.w);
  r3.y = max(r1.y, r1.z);
  r3.y = max(r3.y, r1.x);
  r3.z = cmp(1 < r3.y);
  r4.xyz = r1.xyz / r3.yyy;
  r4.xyz = r3.zzz ? r4.xyz : r1.xyz;
  r3.y = 1 + -r1.w;
  r1.w = r3.x * r3.y + r1.w;
  r3.xyz = log2(r4.xyz);
  r3.xyz = r3.xyz * r1.www;
  r3.xyz = exp2(r3.xyz);
  r0.xyz = -r0.xyz * v5.xyz + r3.xyz;
  r0.xyz = r0.xyz * float3(0.5,0.5,0.5) + r1.xyz;
  r1.xyz = r3.xyz + -r0.xyz;
  r0.xyz = r2.www * r1.xyz + r0.xyz;
  r1.xyz = float3(0.959999979,0.959999979,0.959999979) * r0.xyz;
  r3.xyz = (float3((float4(RecoveredAmbient.rgb,0)).x,(float4(RecoveredAmbient.rgb,0)).y,(float4(RecoveredAmbient.rgb,0)).z)) + r2.xyz;
  r3.xyz = v7.xyz + r3.xyz;
  r1.w = dot(r3.xyz, float3(0.212672904,0.715152204,0.0721750036));
  r2.w = ((float4(1,10,0,0)).y) + -((float4(1,10,0,0)).x);
  r3.x = 1 / r2.w;
  r3.y = -((float4(1,10,0,0)).x) * r3.x + 1;
  r3.x = r1.w * r3.x + r3.y;
  r3.x = rcp(r3.x);
  r2.w = -r2.w * r3.x + ((float4(1,10,0,0)).y);
  r3.x = cmp(r1.w < ((float4(1,10,0,0)).x));
  r2.w = r3.x ? r1.w : r2.w;
  r1.w = 9.99999975e-05 + r1.w;
  r1.w = r2.w / r1.w;
  r2.xyz = r2.xyz * r1.www;
  r3.xyz = v7.xyz * r1.www;
  r3.xyz = r3.xyz * r1.xyz;
  r1.xyz = r1.xyz * r2.xyz + r3.xyz;
  if (r3.w != 0) {
    r2.x = (int)((float4(0,0,0,0)).z);
    r2.y = 1 + -1;
    r2.x = min((int)r2.x, (int)r2.y);
    r2.x = max(0, (int)r2.x);
    r2.x = RecoveredEntityValue(112/4);
    r2.y = RecoveredEntityValue(112/4+1);
    r2.z = RecoveredEntityValue(112/4+2);
  } else {
    r2.xyz = float3(0,0,0);
  }
  r2.w = cmp(0.5 < ((0.0)));
  r2.xyz = r2.www ? float3(0.0500000007,0.0500000007,0.0500000007) : r2.xyz;
  r0.xyz = r1.www * r0.xyz;
  r0.xyz = r2.xyz * r0.xyz + r1.xyz;
  r1.x = dot(r0.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xyz = -r1.xxx + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xyz + r1.xxx;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyz + float3(0.5,0.5,0.5);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r1.x = (_Override) * (_OverrideColor.w);
  r1.yzw = (float3(_OverrideColor.x,_OverrideColor.y,_OverrideColor.z)) + -r0.xyz;
  r0.xyz = r1.xxx * r1.yzw + r0.xyz;

  o0=float4(r0.xyz*r0.w,r0.w);o1=0;o2=0;o3=0;return;
}

float4 ForwardFragment(float4 v0 : TEXCOORD0,
float4 v1 : TEXCOORD1,
float3 v2 : TEXCOORD2,
float w2 : TEXCOORD5,
float4 v3 : TEXCOORD3,
float4 v4 : TEXCOORD4,
float4 v5 : TEXCOORD6,
float4 v6 : TEXCOORD7,
float3 v7 : TEXCOORD8,
float4 v8 : SV_POSITION0,
uint v9 : SV_IsFrontFace0) : SV_Target0 {
float4 g0=0;
float4 g1=0;
float4 g2=0;
float4 g3=0;
RecoveredSurface(v0,v1,v2,w2,v3,v4,v5,v6,v7,v8,v9,g0,g1,g2,g3);
return g0;
}
#endif

ENDHLSL
}
}
Fallback Off
}