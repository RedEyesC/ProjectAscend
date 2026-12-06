Shader "ZZZ/Character/NapAvatarStandardFace" {
Properties {
_MaterialNum ("Material Number", Float) = 0
_RenderType ("Render Type", Float) = 0
_Surface ("Surface Type", Float) = 0
_Color ("Color", Color) = (1,1,1,1)
_MainTex ("Albedo", 2D) = "white" {}
_LightTex ("Light Tex", 2D) = "bump" {}
_LightMapUVFlip ("Material Number", Float) = 0
_FixedLightDirection ("Fixed Light Direction", Float) = 0
_UseOverlayTex ("Use Overlay Tex", Float) = 0
_OverlayTexScale ("OverlayTex Scale Offset", Float) = 1000
_NoseLineHoriDisp ("Hori Disappear Value", Range(0.85,0.98)) = 0.92
_NoseLineLkDnDisp ("LookDown Disappear Value", Range(0.5,0.7)) = 0.62
_NoseSpecularScale ("Nose Specular Scale", Range(0,1)) = 1
_NoseLineScale ("Nose Line Scale", Range(0,1)) = 1
_HeadMatrixWS2OS0 ("HeadMatrixWS2OS0", Vector) = (1,0,0,0)
_HeadMatrixWS2OS1 ("HeadMatrixWS2OS1", Vector) = (0,1,0,0)
_HeadMatrixWS2OS2 ("HeadMatrixWS2OS2", Vector) = (0,0,1,0)
_HeadMatrixWS2OS3 ("HeadMatrixWS2OS3", Vector) = (1,1,1,0)
_CGEyeEmissionColor ("CG Eye Emission Color", Color) = (0,0,0,0.73)
_AmbientColorCG ("Ambient Color CG", Color) = (0,0,0,1)
_AmbientColorScale ("Ambient Color Scale", Range(0,1)) = 1
_VolumeLutScale ("Volume Lut Scale", Range(0,1)) = 1
_VolumeLutScale2 ("Volume Lut Scale", Range(0,1)) = 1
_VolumeLutScale3 ("Volume Lut Scale", Range(0,1)) = 1
_PowMin ("Min Brightness Pow", Range(1,4)) = 1.25
_PowMax ("Max Brightness Pow", Range(1,6)) = 1.5
_TransSpeed ("Trans Speed", Range(1,3)) = 1
_DarkAOScale ("Darkness AO Scale", Range(0,1)) = 0.5
_AOParameters ("AO Parameters", Vector) = (1.25,1.5,1,0.5)
_TabSelection ("", Float) = 0
_ShallowColor ("Shallow Color 1", Color) = (0.8,0.8,0.8,1)
_ShallowColor2 ("Shallow Color 2", Color) = (0.95,0.95,0.95,1)
_ShallowColor3 ("Shallow Color 3", Color) = (0.8,0.8,0.8,1)
_ShadowColor ("Shadow Color 1", Color) = (0.6,0.6,0.6,1)
_ShadowColor2 ("Shadow Color 2", Color) = (0.9,0.9,0.9,1)
_ShadowColor3 ("Shadow Color 3", Color) = (0.6,0.6,0.6,1)
_CharacterRampTex ("_CharacterRampTex", 2D) = "white" {}
_RampTexParams0 ("_RampTexParams0", Vector) = (0,0,0,0)
_RampTexParams1 ("_RampTexParams1", Vector) = (0,0,0,0)
_RampTexParams2 ("_RampTexParams2", Vector) = (0,0,0,0)
_RampSource ("", Float) = 0
_AlbedoSmoothness ("Albedo Smoothness 1", Range(0,1)) = 0.05
_AlbedoSmoothness2 ("Albedo Smoothness 2", Range(0,1)) = 0.05
_AlbedoSmoothness3 ("Albedo Smoothness 3", Range(0,1)) = 0.05
_ShadowNormalBias ("ShadowMap Smoothness", Range(0,0.2)) = 0.01
_UseFaceShadowPoint ("Use Face Shadow Point", Float) = 1
_ShadowColorFadeByZ ("Shadow Color Fade By Z", Float) = 1
_RimGlow ("Rim Glow", Float) = 1
_RimGlowLightColor ("Light Color 1", Color) = (0.55,0.55,0.55,1)
_RimGlowLightColor2 ("Light Color 2", Color) = (0.55,0.55,0.55,1)
_RimGlowLightColor3 ("Light Color 3", Color) = (0.55,0.55,0.55,1)
_Outline ("Outline", Float) = 1
_UseAlpha ("Use Alpha", Float) = 0
_OutlineColor ("Outline Color 1", Color) = (1,0.5,0.5,1)
_OutlineColor2 ("Outline Color 2", Color) = (1,1,1,1)
_OutlineColor3 ("Outline Color 3", Color) = (1,0.5,0.5,1)
_OutlineWidth ("Outline Width", Range(0,10)) = 1
_MaxOutlineZOffset ("Max Outline Z Offset", Range(0,1)) = 0.01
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
_SecondaryEmissionForCGLighting ("Secondary Emission", Float) = 0
_SecondaryEmissionTexForCGLighting ("Emission Texture", 2D) = "white" {}
_SecondaryEmissionTexRotationForCGLighting ("Rotation", Range(0,1)) = 0
_SecondaryEmissionColorForCGLighting ("Emission Color", Color) = (1,1,1,1)
_SecondaryEmissionUseUV2ForCGLighting ("Use UV2", Float) = 0
_SecondaryEmissionChannelForCGLighting ("Emission Channel", Float) = 0
_MultiplyAlbedoForCGLighting ("Multiply Albedo", Float) = 1
_SecondaryEmissionMaskTexForCGLighting ("Mask Tex", 2D) = "white" {}
_SecondaryEmissionMaskChannelForCGLighting ("Mask Channel", Float) = 0
_Override2ToneForCGLighting ("Override 2 Tone", Float) = 0
_LightSourceForCGLighting ("Light Source", Float) = 0
_PointPositionForCGLighting ("Point Position", Vector) = (0,0,0,0)
_PointSpaceForCGLighting ("Point Space", Float) = 0
_ShiftAngleForCGLighting ("Shift Angle", Range(0,360)) = 120
_ColorAForCGLighting ("Color A", Color) = (1,1,1,1)
_ColorBForCGLighting ("Color B", Color) = (0,0,0,1)
_LerpPositionForCGLighting ("Lerp Position", Range(0,1)) = 0.5
_SoftnessForCGLighting ("Softness", Range(0,1)) = 0
_Override2ToneMultiplyAlbedoForCGLighting ("Multiply Albedo", Float) = 0
_Override2ToneBlendModeForCGLighting ("Blend Mode", Float) = 0
_MatCapFX ("MatCapFX", Float) = 0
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
_ScreenImageUvMove ("UV Move", Vector) = (0,0,0,0)
_Blink ("Blink", Float) = 0
_BlinkFrequency ("Blink Frequency", Range(0,5)) = 1
_BlinkOpacity ("Blink Opacity", Vector) = (0,1,0,0)
_Override ("Override", Float) = 0
_OverrideColor ("Override Color", Color) = (1,1,1,1)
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
_OverrideRimGlow ("Override", Float) = 0
_OverrideRimGlowColor ("Override Color", Color) = (1,1,1,1)
_OverrideRimGlowTexFX ("RimGlow Tex (FX)", 2D) = "white" {}
_OverrideRimGlowSpeed ("OverrideRimGlow Speed", Vector) = (0,0,0,0)
_OverrideRimGlowUseUV2 ("Use UV2", Float) = 0
_OverrideRimGlowMode ("Override Rim Glow Mode", Float) = 0
_OverrideOutline ("Override Outline", Float) = 0
_OverrideOutlineColor ("Outline Color", Color) = (0,0,0,0)
_OverrideOutlineTex ("Outline Tex", 2D) = "white" {}
_OverrideOutlineSpeed ("Outline Speed", Vector) = (0,0,0,0)
_OverrideOutlineUseUV2 ("Outline Speed", Float) = 1
_OutlineFX ("Outline FX", Float) = 0
_OutlineColorFX ("Outline Color FX", Color) = (0,0,0,1)
_OutlineWidthFX ("Outline Width FX", Range(0,100)) = 1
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
_AbnormalProperty ("Abnormal Property", Float) = 0
_AbnormalPropertyElectro ("Abnormal Property Electro", Float) = 0
_AbnormalPropertyBurn ("Abnormal Property Burn", Float) = 0
_AbnormalPropertyFreeze ("Abnormal Property Freeze", Float) = 0
_PropertyType ("Property Type", Float) = 0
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
_ZWrite ("ZWrite", Float) = 1
_ZTest ("ZTest", Float) = 4
_Cull ("Render Face", Float) = 2
_DoubleSided ("Double Sided", Float) = 0
_IgnoreTimeScale ("Ignore Time Scale", Float) = 0
_LightDirectionFromCamera ("Light Direction From Camera", Range(0,1)) = 0
_CameraToLightRadian ("Camera To Light Radian", Float) = 0
_MiddlePointPosition ("Middle Point Position", Vector) = (0,0,0,0)
_CharacterMainLightData ("Character Main Light Data", Vector) = (-1,0,0,0)
_CharacterMainLightData1 ("Character Main Light Data1", Vector) = (0,0,0,0)
_OverrideMainLightParam ("覆盖主光源参数 1", Float) = 0
_OverrideMainLightParam2 ("覆盖主光源参数 2", Float) = 0
_OverrideMainLightParam3 ("覆盖主光源参数 3", Float) = 0
_OverrideMainLightColor ("MainLightColor 1", Color) = (1,1,1,1)
_OverrideMainLightColor2 ("MainLightColor 2", Color) = (1,1,1,1)
_OverrideMainLightColor3 ("MainLightColor 3", Color) = (1,1,1,1)
_BrightMultiplier ("Bright Multiplier 1 (CG Only)", Range(0,100)) = 1
_BrightMultiplier2 ("Bright Multiplier 2 (CG Only)", Range(0,100)) = 1
_BrightMultiplier3 ("Bright Multiplier 3 (CG Only)", Range(0,100)) = 1
_UseInvSecondaryEmissionMask ("UseInvSecondaryEmissionMask", Float) = 0
_CharacterSimplify ("Character Simplify", Float) = 0
_PerObjectShadowIntensity ("Per-Object Shadow Intensity 1", Range(0,1)) = 1
_PerObjectShadowIntensity2 ("Per-Object Shadow Intensity 2", Range(0,1)) = 1
_PerObjectShadowIntensity3 ("Per-Object Shadow Intensity 3", Range(0,1)) = 1
_ShadowZOffset ("Shadow Z Offset", Float) = 0
_ShadowZOffsetWholeMesh ("Shadow Z Offset Whole Mesh", Float) = 0
_AdditionalLightIntensity ("Additional Light Intensity", Float) = 1
_MarkAsIgnisFatuusMask ("Mark As Glitch Mask", Float) = 0
_MarkAsGhostMask ("Mark As Ghost Mask", Float) = 0
_MarkAsVfxMask ("Mark As VFX Mask", Float) = 0
_ShadowDitherOff ("Dither状态下阴影硬切", Float) = 0
_StencilReadMask ("StencilReadMask", Float) = 1
_StencilComFunc ("StencilCompareFunc", Float) = 0
_LayerIDColor ("Layer ID Color", Color) = (1,1,1,1)
_StencilRef ("Stencil Ref", Float) = 128
_StencilWriteMask ("Stencil Write Mask", Float) = 255
_StencilRefShadow ("Stencil Ref Shadow", Float) = 132
_StencilWriteMaskShadow ("Stencil Write Mask Shadow", Float) = 128
_ZWritePreZ ("ZWrite", Float) = 1
_ZTestPreZ ("ZTest", Float) = 4
_CharacterHalfResSrcBlend ("_CharacterHalfResSrcBlend", Float) = 1
_CharacterHalfResDstBlend ("_CharacterHalfResDstBlend", Float) = 0
_CharacterHalfResAlphaSrcBlend ("_CharacterHalfResAlphaSrcBlend", Float) = 1
_CharacterHalfResAlphaDstBlend ("_CharacterHalfResAlphaDstBlend", Float) = 0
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
Stencil { Ref 128 ReadMask 132 WriteMask 132 Comp Always Pass Replace }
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




float4 _MiddlePointPosition;

float4 _AmbientLights[16];
// Recovered with 3Dmigoto (timestamp omitted)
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
  out float4 o2 : TEXCOORD2,
  out float4 o3 : TEXCOORD3,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8,
  out float4 o9 : SV_POSITION0)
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
  o9.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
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
  r1.z = v3.z * 255 + 0.5;
  r1.z = (uint)r1.z;
  r1.zw = (int2)r1.zz & int2(16,3);
  r2.x = min(abs(r1.x), abs(r1.y));
  r2.y = max(abs(r1.x), abs(r1.y));
  r2.y = 1 / r2.y;
  r2.x = r2.x * r2.y;
  r2.y = r2.x * r2.x;
  r2.z = r2.y * 0.0208350997 + -0.0851330012;
  r2.z = r2.y * r2.z + 0.180141002;
  r2.z = r2.y * r2.z + -0.330299497;
  r2.y = r2.y * r2.z + 0.999866009;
  r2.z = r2.x * r2.y;
  r2.w = cmp(abs(r1.y) < abs(r1.x));
  r2.z = r2.z * -2 + 1.57079637;
  r2.z = r2.w ? r2.z : 0;
  r2.x = r2.x * r2.y + r2.z;
  r2.y = cmp(r1.y < -r1.y);
  r2.y = r2.y ? -3.141593 : 0;
  r2.x = r2.x + r2.y;
  r2.y = min(-r1.x, r1.y);
  r1.x = max(-r1.x, r1.y);
  r1.y = cmp(r2.y < -r2.y);
  r1.x = cmp(r1.x >= -r1.x);
  r1.x = r1.x ? r1.y : 0;
  r1.x = r1.x ? -r2.x : r2.x;
  o0.w = 0.318309873 * r1.x;
  r1.x = cmp(0 < r1.x);
  r2.x = 1 + -v4.x;
  r2.z = v4.x;
  r2.yw = v7.yx;
  r1.xy = r1.xx ? r2.xy : r2.zw;
  r2.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])) * v0.yyyy;
  r2.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])) * v0.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])) * v0.zzzz + r2.xyzw;
  r2.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])) + r2.xyzw;
  r3.xyzw = (float4((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[2][1],(unity_MatrixVP)[3][1])) * r2.yyyy;
  r3.xyzw = (float4((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[2][0],(unity_MatrixVP)[3][0])) * r2.xxxx + r3.xyzw;
  r3.xyzw = (float4((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[2][2],(unity_MatrixVP)[3][2])) * r2.zzzz + r3.xyzw;
  o5.xyzw = (float4((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[2][3],(unity_MatrixVP)[3][3])) * r2.wwww + r3.xyzw;
  r2.x = cmp(0 < (unity_MotionVectorsParams.x));
  r2.xyz = r2.xxx ? v8.xyz : v0.xyz;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][1],unity_MatrixPreviousM[1][1],unity_MatrixPreviousM[2][1],unity_MatrixPreviousM[3][1])) * r2.yyyy;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][0],unity_MatrixPreviousM[1][0],unity_MatrixPreviousM[2][0],unity_MatrixPreviousM[3][0])) * r2.xxxx + r3.xyzw;
  r2.xyzw = (float4(unity_MatrixPreviousM[0][2],unity_MatrixPreviousM[1][2],unity_MatrixPreviousM[2][2],unity_MatrixPreviousM[3][2])) * r2.zzzz + r3.xyzw;
  r2.xyzw = (float4(unity_MatrixPreviousM[0][3],unity_MatrixPreviousM[1][3],unity_MatrixPreviousM[2][3],unity_MatrixPreviousM[3][3])) + r2.xyzw;
  r3.xyz = (float3((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[3][1])) * r2.yyy;
  r3.xyz = (float3((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[3][0])) * r2.xxx + r3.xyz;
  r2.xyz = (float3((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[3][2])) * r2.zzz + r3.xyz;
  o6.xyw = (float3((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[3][3])) * r2.www + r2.xyz;
  r1.zw = (uint2)r1.zw;
  o6.z = -r1.w * 0.200000003 + 0.899999976;
  if (r0.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r1.w = 1 + -1;
    r0.w = min((int)r1.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(52/4);
  } else {
    r0.w = 0;
  }
  o7.x = 1 + -r0.w;
  r0.w = min(4, ((float4(0,0,0,0)).x));
  r0.w = (int)r0.w;
  r1.w = cmp(0 < (int)r0.w);
  if (r1.w != 0) {
    r2.xyz = (float3(_AmbientLights[0].x,_AmbientLights[0].y,_AmbientLights[0].z)) + -r0.xyz;
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = max(1.17549435e-38, r1.w);
    r2.w = rsqrt(r1.w);
    r2.xyz = r2.xyz * r2.www;
    r3.y = (_AmbientLights[2].x) * r1.w;
    r2.w = cmp(-0.5 < (_AmbientLights[2].y));
    r4.x = 1 / r1.w;
    r4.y = r3.y * r3.y;
    r3.x = 1;
    r3.xy = r2.ww ? r4.xy : r3.xy;
    r1.w = cmp((_AmbientLights[2].y) < -1.5);
    r2.w = cmp(r3.y >= 1);
    r2.w = r2.w ? 1.000000 : 0;
    r1.w = r1.w ? r2.w : r3.y;
    r1.w = saturate(1 + -r1.w);
    r1.w = r1.w * r1.w;
    r1.w = r3.x * r1.w;
    r2.x = dot((float3(_AmbientLights[1].x,_AmbientLights[1].y,_AmbientLights[1].z)), r2.xyz);
    r2.x = saturate(r2.x * (_AmbientLights[2].z) + (_AmbientLights[2].w));
    r2.x = r2.x * r2.x;
    r1.w = r2.x * r1.w;
    r1.w = ((0.0)) * r1.w;
    r2.xyz = (float3(_AmbientLights[3].x,_AmbientLights[3].y,_AmbientLights[3].z)) * r1.www;
    r1.w = cmp(1 < (int)r0.w);
    if (r1.w != 0) {
      r3.xyz = (float3(_AmbientLights[4].x,_AmbientLights[4].y,_AmbientLights[4].z)) + -r0.xyz;
      r1.w = dot(r3.xyz, r3.xyz);
      r1.w = max(1.17549435e-38, r1.w);
      r2.w = rsqrt(r1.w);
      r3.xyz = r3.xyz * r2.www;
      r4.y = (_AmbientLights[6].x) * r1.w;
      r2.w = cmp(-0.5 < (_AmbientLights[6].y));
      r5.x = 1 / r1.w;
      r5.y = r4.y * r4.y;
      r4.x = 1;
      r4.xy = r2.ww ? r5.xy : r4.xy;
      r1.w = cmp((_AmbientLights[6].y) < -1.5);
      r2.w = cmp(r4.y >= 1);
      r2.w = r2.w ? 1.000000 : 0;
      r1.w = r1.w ? r2.w : r4.y;
      r1.w = saturate(1 + -r1.w);
      r1.w = r1.w * r1.w;
      r1.w = r4.x * r1.w;
      r2.w = dot((float3(_AmbientLights[5].x,_AmbientLights[5].y,_AmbientLights[5].z)), r3.xyz);
      r2.w = saturate(r2.w * (_AmbientLights[6].z) + (_AmbientLights[6].w));
      r2.w = r2.w * r2.w;
      r1.w = r2.w * r1.w;
      r1.w = ((0.0)) * r1.w;
      r3.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r1.www + r2.xyz;
      r1.w = cmp(2 < (int)r0.w);
      if (r1.w != 0) {
        r4.xyz = (float3(_AmbientLights[8].x,_AmbientLights[8].y,_AmbientLights[8].z)) + -r0.xyz;
        r1.w = dot(r4.xyz, r4.xyz);
        r1.w = max(1.17549435e-38, r1.w);
        r2.w = rsqrt(r1.w);
        r4.xyz = r4.xyz * r2.www;
        r5.y = (_AmbientLights[10].x) * r1.w;
        r2.w = cmp(-0.5 < (_AmbientLights[10].y));
        r6.x = 1 / r1.w;
        r6.y = r5.y * r5.y;
        r5.x = 1;
        r5.xy = r2.ww ? r6.xy : r5.xy;
        r1.w = cmp((_AmbientLights[10].y) < -1.5);
        r2.w = cmp(r5.y >= 1);
        r2.w = r2.w ? 1.000000 : 0;
        r1.w = r1.w ? r2.w : r5.y;
        r1.w = saturate(1 + -r1.w);
        r1.w = r1.w * r1.w;
        r1.w = r5.x * r1.w;
        r2.w = dot((float3(_AmbientLights[9].x,_AmbientLights[9].y,_AmbientLights[9].z)), r4.xyz);
        r2.w = saturate(r2.w * (_AmbientLights[10].z) + (_AmbientLights[10].w));
        r2.w = r2.w * r2.w;
        r1.w = r2.w * r1.w;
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
          o8.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r0.www + r4.xyz;
        } else {
          o8.xyz = r4.xyz;
        }
      } else {
        o8.xyz = r3.xyz;
      }
    } else {
      o8.xyz = r2.xyz;
    }
  } else {
    o8.xyz = float3(0,0,0);
  }
  o0.xy = v4.xy;
  o0.z = r1.x;
  o1.xy = v6.xy;
  o1.zw = v7.xy;
  o7.yz = r1.zy;
  o7.w = v3.w;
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

float4 _CascadeShadowSplitSpheres0;
float4 _CascadeShadowSplitSpheres1;
float4 _CascadeShadowSplitSpheres2;
float4 _CascadeShadowSplitSpheres3;
float4 _CascadeShadowSplitSphereRadii;
float4 _MainLightShadowParamsNew;
float4 _MainLightShadowmapSize;
float4x4 _MainLightWorldToShadow[5];


float4 _HeadMatrixWS2OS0;
float4 _HeadMatrixWS2OS1;
float4 _HeadMatrixWS2OS2;
float4 _PerObjectShadowData;
float4 _PerObjectShadowResolve_ST;
float4 _PerObjectShadowOffsetWS;
float4 _EntityInfo;
float4x4 _PerObjectShadowUvMatrix;
float4 _OverrideColor;

float4 _Color;
float4 _ShallowColor;
float4 _ShallowColor2;
float4 _ShallowColor3;
float4 _ShadowColor;
float4 _ShadowColor2;
float4 _ShadowColor3;
float4 _OutlineColor;
float4 _OutlineColor2;
float4 _OutlineColor3;
float _ShadowColorFadeByZ;
float _ReceiveShadows;
float _AlbedoSmoothness;
float _AlbedoSmoothness2;
float _AlbedoSmoothness3;
float _ShadowNormalBias;
float _UseOverlayTex;
float _OverlayTexScale;
float _NoseLineHoriDisp;
float _NoseLineLkDnDisp;
float _MarkAsIgnisFatuusMask;
float _MarkAsGhostMask;
float _MarkAsVfxMask;
float _Override;
float _PerObjectShadowIntensity;
float _PerObjectShadowIntensity2;
float _PerObjectShadowIntensity3;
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
  float4 v2 : TEXCOORD2,
  float4 v3 : TEXCOORD3,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  float4 v9 : SV_POSITION0,
  uint v10 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp(0.5 < (unity_MotionVectorsParams.y));
  r0.yz = v5.xy / v5.ww;
  r1.xy = v6.xy / v6.ww;
  r1.xy = -r1.xy + r0.yz;
  r0.yz = float2(0.5,-0.5) * r1.xy;
  r0.yz = sqrt(abs(r0.yz));
  r1.z = -r1.y;
  r1.yw = cmp(float2(0,0) < r1.xz);
  r1.xz = cmp(r1.xz < float2(0,0));
  r1.xy = (int2)-r1.yw + (int2)r1.xz;
  r1.xy = (int2)r1.xy;
  r0.yz = r1.xy * r0.yz;
  r0.yz = r0.yz * float2(0.5,0.5) + float2(0.498039216,0.498039216);
  o2.xy = r0.xx ? r0.yz : float2(0.497999996,0.497999996);
  r0.x = cmp((_EntityInfo.x) == 1.000000);
  r0.yz = cmp(float2(0,0) != (float2(_MarkAsGhostMask,_MarkAsIgnisFatuusMask)));
  r0.w = cmp(0 != (_MarkAsVfxMask));
  bitmask.x = ((~(-1 << 1)) << 2) & 0xffffffff;  r0.x = (((uint)r0.x << 2) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  bitmask.w = ((~(-1 << 1)) << 3) & 0xffffffff;  r0.w = (((uint)r0.w << 3) & bitmask.w) | ((uint)0 & ~bitmask.w);
  r0.x = (int)r0.w + (int)r0.x;
  r0.x = (int)r0.x + (int)r0.z;
  bitmask.x = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.x = (((uint)r0.y << 0) & bitmask.x) | ((uint)r0.x & ~bitmask.x);
  r0.x = (uint)r0.x;
  o2.z = 0.00392156886 * r0.x;
  r0.y = abs(v0.w);
  r1.xyzw = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.xy, ((0.0))).xyzw;
  r2.xyz = (float3(_Color.x,_Color.y,_Color.z)) * r1.xyz;
  r3.xyz = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.zy, ((0.0))).xyw;
  r3.xyz = saturate(r3.xyz);
  r0.z = cmp(0.5 < v7.y);
  r0.x = r0.z ? r3.x : v7.z;
  r0.w = cmp(0.400000006 < r3.y);
  r2.w = cmp(r3.y < 0.949999988);
  r0.w = r0.w ? r2.w : 0;
  r3.xw = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.xy, ((0.0))).yz;
  r3.xw = saturate(r3.xw);
  r0.w = r0.w ? r3.y : r3.x;
  r0.z = r0.z ? r3.z : 1;
  r2.w = dot(v2.xyz, v2.xyz);
  r2.w = rsqrt(r2.w);
  r3.xyz = v2.xyz * r2.www;
  r2.w = cmp(0.850000024 < v6.z);
  r4.x = cmp(v7.w < 0.5);
  r2.w = r2.w ? r4.x : 0;
  r4.x = r2.w ? 0.000000 : 0;
  r4.y = cmp(0.5 < (_UseOverlayTex));
  r4.zw = (float2(_OverlayTexScale,_OverlayTexScale)) * v0.xy;
  r5.xyz = lerp(float3(0.5,0.5,0.5),_CharacterOverlayTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r4.zw, ((0.0))).xyz,RecoveredOverlayStrength);
  r1.xyz = r1.xyz * (float3(_Color.x,_Color.y,_Color.z)) + r5.xyz;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = r4.yyy ? r1.xyz : r2.xyz;
  r2.xy = cmp(v6.zz < float2(0.600000024,0.800000012));
  r2.z = r2.y ? (_AlbedoSmoothness2) : (_AlbedoSmoothness);
  r2.z = r2.x ? (_AlbedoSmoothness3) : r2.z;
  r4.y = dot(v3.xyz, v3.xyz);
  r4.y = max(1.17549435e-38, r4.y);
  r4.y = rsqrt(r4.y);
  r4.yzw = v3.xyz * r4.yyy;
  r5.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -v4.xyz;
  r5.w = dot(r5.xyz, r5.xyz);
  r6.x = sqrt(r5.w);
  r6.y = trunc(v6.z);
  r6.yz = cmp(r6.yy < float2(0.600000024,0.800000012));
  r7.xyz = r6.zzz ? (float3(_OutlineColor2.x,_OutlineColor2.y,_OutlineColor2.z)) : (float3(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z));
  r6.yzw = r6.yyy ? (float3(_OutlineColor3.x,_OutlineColor3.y,_OutlineColor3.z)) : r7.xyz;
  r7.x = cmp(r1.y >= r1.z);
  r7.x = r7.x ? 1.000000 : 0;
  r8.xy = r1.zy;
  r8.zw = float2(-1,0.666666687);
  r9.xy = -r8.xy + r1.yz;
  r9.zw = float2(1,-1);
  r7.xyzw = r7.xxxx * r9.xyzw + r8.xyzw;
  r8.x = cmp(r1.x >= r7.x);
  r8.x = r8.x ? 1.000000 : 0;
  r9.xyz = r7.xyw;
  r9.w = r1.x;
  r7.xyw = r9.wyx;
  r7.xyzw = r7.xyzw + -r9.xyzw;
  r7.xyzw = r8.xxxx * r7.xyzw + r9.xyzw;
  r8.x = min(r7.w, r7.y);
  r8.x = -r8.x + r7.x;
  r7.y = r7.w + -r7.y;
  r7.w = r8.x * 6 + 9.99999975e-05;
  r7.y = r7.y / r7.w;
  r7.y = r7.z + r7.y;
  r7.z = 9.99999975e-05 + r7.x;
  r7.z = r8.x / r7.z;
  r7.w = r7.x + -r7.z;
  r7.w = 1 + r7.w;
  r7.w = r7.w * -0.200000003 + 0.800000012;
  r7.x = r7.w * r7.x;
  r8.xyz = float3(1,0.666666687,0.333333343) + abs(r7.yyy);
  r8.xyz = frac(r8.xyz);
  r8.xyz = r8.xyz * float3(6,6,6) + float3(-3,-3,-3);
  r8.xyz = saturate(float3(-1,-1,-1) + abs(r8.xyz));
  r8.xyz = float3(-1,-1,-1) + r8.xyz;
  r7.yzw = r7.zzz * r8.xyz + float3(1,1,1);
  r7.xyz = r7.xxx * r7.yzw;
  r8.xyz = r7.xyz * r6.yzw;
  r6.yzw = -r6.yzw * r7.xyz + float3(1,1,1);
  r6.yzw = r1.www * r6.yzw + r8.xyz;
  r7.x = dot((float3(_HeadMatrixWS2OS0.x,_HeadMatrixWS2OS0.y,_HeadMatrixWS2OS0.z)), r4.yzw);
  r7.y = dot((float3(_HeadMatrixWS2OS1.x,_HeadMatrixWS2OS1.y,_HeadMatrixWS2OS1.z)), r4.yzw);
  r7.x = 0.850000024 + r7.x;
  r7.x = saturate(1.33333337 * r7.x);
  r7.z = (_NoseLineHoriDisp) + -(_NoseLineLkDnDisp);
  r7.x = r7.x * r7.z + (_NoseLineLkDnDisp);
  r7.x = r7.y + -r7.x;
  r7.x = saturate(50 * r7.x);
  r1.w = r7.x + -r1.w;
  r1.w = cmp(r1.w >= 0);
  r1.w = r1.w ? 1.000000 : 0;
  r6.yzw = float3(-1,-1,-1) + r6.yzw;
  r6.yzw = r1.www * r6.yzw + float3(1,1,1);
  r7.xyz = r6.yzw * r1.xyz;
  r1.w = cmp(0 < 1);
  if (r1.w != 0) {
    r7.w = (int)((float4(0,0,0,0)).z);
    r8.x = 1 + -1;
    r7.w = min((int)r8.x, (int)r7.w);
    r7.w = max(0, (int)r7.w);
    r8.x = RecoveredEntityValue(0/4);
    r8.y = RecoveredEntityValue(0/4+1);
    r8.z = RecoveredEntityValue(0/4+2);
    r8.w = RecoveredEntityValue(0/4+3);
    r9.x = RecoveredEntityValue(16/4);
    r9.y = RecoveredEntityValue(16/4+1);
    r9.z = RecoveredEntityValue(16/4+2);
    r9.w = RecoveredEntityValue(16/4+3);
    r10.y = RecoveredEntityValue(32/4);
    r10.x = r9.w;
  } else {
    r10.xy = float2(0,0);
    r8.xyzw = float4(0,0,0,0);
    r9.xyz = float3(0,0,0);
  }
  r9.xyz = -v4.xyz + r9.xyz;
  r7.w = dot(r9.xyz, r9.xyz);
  r7.w = max(1.17549435e-38, r7.w);
  r9.w = rsqrt(r7.w);
  r8.w = r8.w * r8.w;
  r7.w = r7.w / r8.w;
  r7.w = 1 + -r7.w;
  r7.w = max(0, r7.w);
  r8.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r8.xyz;
  r8.xyz = r7.www * r8.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r8.w = -1 + r7.w;
  r7.w = r7.w * r8.w + 1;
  r8.w = cmp(0.5 < ((0.0)));
  if (r8.w != 0) {
    r8.w = cmp(0.99000001 < r0.z);
    r10.z = cmp(((0.0)) < 0.5);
    r8.w = r8.w ? r10.z : 0;
    if (r8.w == 0) {
      r8.w = r2.y ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
      r8.w = r2.x ? (_PerObjectShadowIntensity3) : r8.w;
      r11.xyz = r3.xyz * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + v4.xyz;
      r11.xyz = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r11.xyz;
      r12.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r11.yyy;
      r11.xyw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r11.xxx + r12.xyz;
      r11.xyz = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r11.zzz + r11.xyw;
      r11.xyz = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r11.xyz;
      r10.zw = r11.xy * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
      r11.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r10.zw;
      r11.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xy, r11.z).x;
      r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r10.zwzw;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
      r11.x = r11.x + r11.y;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
      r11.x = r11.x + r11.y;
      r11.yw = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r10.zw;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.yw, r11.z).x;
      r11.x = r11.x + r11.y;
      r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r10.zwzw;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
      r11.x = r11.x + r11.y;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
      r11.x = r11.x + r11.y;
      r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r10.zwzw;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
      r11.x = r11.x + r11.y;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
      r11.x = r11.x + r11.y;
      r10.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r10.zw, r11.z).x;
      r10.z = r11.x + r10.z;
      r8.w = r8.w + -r0.z;
      r8.w = max(((0.0)), r8.w);
      r10.z = r10.z * 0.111100003 + -1;
      r8.w = r8.w * r10.z + 1;
    } else {
      r8.w = 1;
    }
    r8.w = -1 + r8.w;
    r8.w = (_PerObjectShadowData.x) * r8.w;
    r11.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + v4.xyz;
    r12.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + v4.xyz;
    r13.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + v4.xyz;
    r14.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + v4.xyz;
    r11.x = dot(r11.xyz, r11.xyz);
    r11.y = dot(r12.xyz, r12.xyz);
    r11.z = dot(r13.xyz, r13.xyz);
    r11.w = dot(r14.xyz, r14.xyz);
    r11.xyzw = cmp(r11.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r12.xyzw = r11.xyzw ? float4(1,1,1,1) : 0;
    r11.xyz = r11.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r11.xyz = r12.yzw + r11.xyz;
    r12.yzw = max(float3(0,0,0), r11.xyz);
    r10.z = dot(r12.xyzw, float4(4,3,2,1));
    r11.z = 4 + -r10.z;
    r10.z = (uint)r11.z;
    r10.z = (uint)r10.z << 2;
    r12.xyz = RecoveredCB2((int)(r10.z+1)).xyz * v4.yyy;
    r12.xyz = RecoveredCB2((int)(r10.z+0)).xyz * v4.xxx + r12.xyz;
    r12.xyz = RecoveredCB2((int)(r10.z+2)).xyz * v4.zzz + r12.xyz;
    r12.xyz = RecoveredCB2((int)(r10.z+3)).xyz + r12.xyz;
    r10.zw = float2(1024,1024) * r12.xy;
    r10.zw = frac(r10.zw);
    r10.z = dot(r10.zw, float2(12.9898005,78.2330017));
    r10.z = sin(r10.z);
    r10.z = 43758.5469 * r10.z;
    r10.z = frac(r10.z);
    sincos(r10.z, r13.x, r14.x);
    r15.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r13.xz = r13.xx;
    r13.yw = r14.xx;
    r13.xyzw = r13.xyzw * r15.xyzw;
    r14.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r13.xyzw;
    r10.zw = r14.xz + r14.yw;
    r11.xy = r10.zw + r12.xy;
    r10.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r14.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r13.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r13.xyzw;
    r13.xy = r13.xz + r13.yw;
    r11.xy = r13.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r10.z = (_MainLightShadowParamsNew.x) * r10.z;
    r10.w = 1 + -(_MainLightShadowParamsNew.x);
    r10.z = r10.z * 0.0908999965 + r10.w;
    r10.w = cmp(0 >= r12.z);
    r11.x = cmp(r12.z >= 1);
    r10.w = (int)r10.w | (int)r11.x;
    r10.z = r10.w ? 1 : r10.z;
    r10.w = 1 + -r10.x;
    r10.x = (_EntityInfo.y) * r10.w + r10.x;
    r10.x = r10.z * r10.x;
    r10.y = saturate(r10.y * 2 + -1);
    r10.z = ((float4(_MainLightColor.rgb,1)).w) * r10.y;
    r10.w = cmp(0.5 < (_PerObjectShadowData.x));
    r8.w = r10.y * r8.w + 1;
    r8.w = min(1, r8.w);
    r8.w = r10.w ? r8.w : 1;
    r8.w = r8.w * r10.x;
    r10.x = 1 + -(_ReceiveShadows);
    r10.x = r8.w * (_ReceiveShadows) + r10.x;
    r10.y = (_ReceiveShadows) * r10.z;
    r10.z = -r10.z * (_ReceiveShadows) + 1;
    r8.w = r8.w * r10.y + r10.z;
  } else {
    r10.x = 1;
    r8.w = 1;
  }
  r10.y = saturate(2.5 * ((float4(0,0,0,0)).w));
  r10.z = 1 + -r10.y;
  r8.w = r10.z * r8.w + r10.y;
  r8.xyz = float3(-0.800000012,-0.800000012,-0.800000012) + r8.xyz;
  r8.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r8.xyz + float3(0.800000012,0.800000012,0.800000012);
  r5.w = rsqrt(r5.w);
  r5.xyz = r5.xyz * r5.www;
  r9.xyz = r9.xyz * r9.www + -r5.xyz;
  r5.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r9.xyz + r5.xyz;
  r5.w = cmp(((float4(0,0,0,0)).w) != 0.000000);
  r9.x = dot((float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)), v4.xyz);
  r9.x = saturate(-((float4(0,0,0,0)).w) + r9.x);
  r9.yzw = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) * r8.xyz;
  r10.yzw = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r8.xyz;
  r10.yzw = -r8.xyz * (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r10.yzw;
  r9.yzw = (float3((float4(1,1,1,0)).w,(float4(1,1,1,0)).w,(float4(1,1,1,0)).w)) * r10.yzw + r9.yzw;
  r9.yzw = r9.yzw + -r8.xyz;
  r9.xyz = r9.xxx * r9.yzw + r8.xyz;
  r8.xyz = r5.www ? r9.xyz : r8.xyz;
  r5.w = -0.5 + r0.w;
  r5.w = saturate(2.5 * r5.w);
  r9.x = 0.0250000004 + -r2.z;
  r5.w = r5.w * r9.x + r2.z;
  r9.x = cmp(0.949999988 >= r0.w);
  r9.x = r9.x ? 1.000000 : 0;
  r5.w = r9.x * r5.w;
  r0.w = cmp(r0.w >= 0.400000006);
  r0.w = r0.w ? 1.000000 : 0;
  r0.w = r5.w * r0.w;
  r0.w = max(9.99999975e-06, r0.w);
  r9.yw = rcp(r0.ww);
  r5.w = cmp(0.5 < ((0.0)));
  r0.xy = r5.ww ? float2(0,1) : r0.xy;
  r0.x = r0.x * 1.20000005 + -0.600000024;
  r5.w = r0.w * 4 + 1;
  r0.x = r0.x / r5.w;
  r11.x = 0.600000024 + r0.x;
  r11.y = r11.x + -r0.w;
  r11.z = -r0.w * 2 + r11.x;
  r12.xyzw = -r11.xyyz + r0.yyyy;
  r9.xz = -r9.ww;
  r9.xyzw = saturate(r12.xyzw * r9.xyzw);
  r11.w = -0.125 + r11.z;
  r0.xy = -r11.zw + r0.yy;
  r11.zw = saturate(float2(-8,8) * r0.xy);
  r0.x = r10.x + -r8.w;
  r0.x = (_EntityInfo.y) * r0.x + r8.w;
  r0.y = saturate(r0.x * -2 + 1);
  if (r1.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r5.w = 1 + -1;
    r0.w = min((int)r5.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(32/4);
  } else {
    r0.w = 0;
  }
  r0.y = r0.y * r0.w;
  r11.x = min(r9.x, r9.w);
  r11.y = min(r11.w, r9.z);
  if (r1.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r5.w = 1 + -1;
    r0.w = min((int)r5.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(52/4);
  } else {
    r0.w = 0;
  }
  r5.w = r0.y * r0.w;
  r9.x = -r9.y * r5.w + r9.y;
  if (r1.w != 0) {
    r9.z = (int)((float4(0,0,0,0)).z);
    r9.w = 1 + -1;
    r9.z = min((int)r9.z, (int)r9.w);
    r9.z = max(0, (int)r9.z);
    r9.z = RecoveredEntityValue(52/4);
  } else {
    r9.z = 0;
  }
  r0.y = -r0.y * r0.w + r9.z;
  r0.w = cmp(0.5 < (_EntityInfo.y));
  r9.z = -1 + r0.y;
  r9.z = ((float4(_MainLightColor.rgb,1)).w) * r9.z + 1;
  r0.y = r0.w ? r9.z : r0.y;
  r10.xyz = r11.xyz * r0.yyy;
  if (r1.w != 0) {
    r0.y = (int)((float4(0,0,0,0)).z);
    r9.z = 1 + -1;
    r0.y = min((int)r9.z, (int)r0.y);
    r0.y = max(0, (int)r0.y);
    r0.y = RecoveredEntityValue(28/4);
  } else {
    r0.y = 0;
  }
  r11.xyz = -r10.xyz * r0.yyy + r11.xyz;
  r9.z = r11.x + r11.y;
  r9.z = r9.z + r11.z;
  r5.w = r9.y * r5.w + r9.z;
  r9.y = -r9.x * v7.x + r9.x;
  r2.z = max(9.99999975e-06, r2.z);
  r9.z = rcp(r2.z);
  r9.w = dot(r3.xyz, r5.xyz);
  r10.w = 1 + r9.w;
  r11.x = 3 * r5.y;
  r11.x = min(1, r11.x);
  r11.x = -r11.x * 0.5 + r3.y;
  r11.x = saturate(1.5 + r11.x);
  r11.xyz = r10.www * r11.xxx + float3(-1,-0.666700006,-1.33329999);
  r12.x = 3 * r11.x;
  r13.xy = float2(1.5,4.5) * r2.zz;
  r12.yz = r11.xx * float2(3,3) + -r13.xy;
  r12.xyz = float3(3,1,-1) + r12.xyz;
  r2.z = -r2.z * 3 + 2;
  r12.xyw = r12.xyz / r2.zzz;
  r13.xyz = float3(1,1,1) + -r12.xyw;
  r11.xyz = r9.zzz * r11.yzz + float3(0.5,0.5,-0.5);
  r14.xyz = float3(1,1,1) + -r11.xyz;
  r15.yw = min(r14.xy, r12.xy);
  r12.xz = min(r13.yz, r11.xz);
  r15.x = r13.x;
  r15.z = r12.x;
  r15.xyz = saturate(r15.xyz);
  r12.y = saturate(min(r14.z, r11.y));
  r12.x = saturate(r15.w);
  r12.zw = saturate(r12.zw);
  r11.xyzw = r0.xxxx * float4(2,2,-2,-2) + float4(0,-1,1,2);
  r11.x = saturate(min(r11.x, r11.w));
  r11.yz = saturate(r11.yz);
  if (r0.w != 0) {
    if (r1.w != 0) {
      r0.x = (int)((float4(0,0,0,0)).z);
      r0.w = 1 + -1;
      r0.x = min((int)r0.x, (int)r0.w);
      r0.x = max(0, (int)r0.x);
      r0.x = RecoveredEntityValue(32/4);
    } else {
      r0.x = 0;
    }
    r0.x = ((float4(_MainLightColor.rgb,1)).w) * r0.x;
    r13.y = r11.x * r0.x;
    r13.xw = -r11.zx * r0.xx + r11.zx;
    r0.w = r13.x + r13.w;
    r13.z = r11.y + r0.w;
    if (r1.w != 0) {
      r0.w = (int)((float4(0,0,0,0)).z);
      r2.z = 1 + -1;
      r0.w = min((int)r2.z, (int)r0.w);
      r0.w = max(0, (int)r0.w);
      r0.w = RecoveredEntityValue(28/4);
    } else {
      r0.w = 0;
    }
    r11.xy = r13.yz * r0.ww;
    r13.xy = -r13.yz * r0.ww + r13.yz;
    r0.w = r13.x + r13.y;
    r11.z = r11.z * r0.x + r0.w;
  } else {
    if (r1.w != 0) {
      r0.x = (int)((float4(0,0,0,0)).z);
      r0.w = 1 + -1;
      r0.x = min((int)r0.x, (int)r0.w);
      r0.x = max(0, (int)r0.x);
      r0.x = RecoveredEntityValue(32/4);
    } else {
      r0.x = 0;
    }
    r11.xz = r11.xz * r0.xx;
  }
  r0.x = 1 + -r15.x;
  r0.x = r0.x + -r15.y;
  r0.x = r0.x + -r15.z;
  r0.x = r11.z * r0.x + r15.z;
  r0.w = r11.x + r11.y;
  r11.zw = r12.xy * r0.ww;
  r0.w = r12.z + r12.w;
  r0.w = r0.w * r11.x + r11.w;
  r11.xy = r12.zw * r11.yy;
  r2.z = v7.x * r15.x;
  r9.z = -r15.x * v7.x + r15.x;
  r9.z = r15.y + r9.z;
  r10.x = r10.x * r0.y + -r0.w;
  r0.w = r0.z * r10.x + r0.w;
  r10.xy = r10.yz * r0.yy + -r11.xy;
  r10.xy = r0.zz * r10.xy + r11.xy;
  r0.y = r9.x * v7.x + -r2.z;
  r0.y = r0.z * r0.y + r2.z;
  r2.z = r9.y + -r9.z;
  r2.z = r0.z * r2.z + r9.z;
  r5.w = r5.w + -r0.x;
  r0.x = r0.z * r5.w + r0.x;
  r0.z = r0.z * -r11.z + r11.z;
  r9.xyz = r2.yyy ? (float3(_ShallowColor2.x,_ShallowColor2.y,_ShallowColor2.z)) : (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z));
  r9.xyz = r2.xxx ? (float3(_ShallowColor3.x,_ShallowColor3.y,_ShallowColor3.z)) : r9.xyz;
  r11.xyz = r2.yyy ? (float3(_ShadowColor2.x,_ShadowColor2.y,_ShadowColor2.z)) : (float3(_ShadowColor.x,_ShadowColor.y,_ShadowColor.z));
  r11.xyz = r2.xxx ? (float3(_ShadowColor3.x,_ShadowColor3.y,_ShadowColor3.z)) : r11.xyz;
  r12.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r13.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r14.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r15.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r16.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r17.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r2.x = 0.437249988 * r6.x;
  r2.x = min(1, r2.x);
  r18.x = r2.x * ((float4(0,0,0,0)).w) + -r2.x;
  r18.y = -r2.x * ((float4(0,0,0,0)).w) + r2.x;
  r2.xy = float2(1,-1) + r18.xy;
  r2.xy = (float2(_ShadowColorFadeByZ,_ShadowColorFadeByZ)) * r2.xy + float2(0,1);
  r9.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r9.xyz;
  r5.w = r9.x + r9.y;
  r5.w = r5.w + r9.z;
  r5.w = 0.333330005 * r5.w;
  r18.xyz = saturate(r9.xyz / r5.www);
  r9.xyz = r9.xyz * r2.yyy;
  r9.xyz = r18.xyz * r2.xxx + r9.xyz;
  r11.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r11.xyz;
  r5.w = r11.x + r11.y;
  r5.w = r5.w + r11.z;
  r5.w = 0.333330005 * r5.w;
  r18.xyz = saturate(r11.xyz / r5.www);
  r11.xyz = r11.xyz * r2.yyy;
  r11.xyz = r18.xyz * r2.xxx + r11.xyz;
  r12.xyz = r9.xyz * r12.xyz;
  r9.xyz = r9.xyz * r13.xyz;
  r13.xyz = r11.xyz * r14.xyz;
  r11.xyz = r11.xyz * r17.xyz;
  r2.x = max(r8.x, r8.y);
  r2.x = max(r2.x, r8.z);
  r2.y = cmp(r2.x == 0.000000);
  r5.w = max(0.00999999978, r2.x);
  r5.w = rcp(r5.w);
  r2.y = r2.y ? 0 : r5.w;
  if (r1.w != 0) {
    r5.w = (int)((float4(0,0,0,0)).z);
    r6.x = 1 + -1;
    r5.w = min((int)r6.x, (int)r5.w);
    r5.w = max(0, (int)r5.w);
    r5.w = RecoveredEntityValue(32/4);
  } else {
    r5.w = 0;
  }
  r6.x = 1 + -r7.w;
  r5.w = r5.w * r6.x + r7.w;
  r14.xyz = r8.xyz * r5.www;
  r2.x = cmp(1 < r2.x);
  r2.x = r2.x ? r2.y : 1;
  r17.xyz = r14.xyz * r2.xxx;
  r2.xyz = r13.xyz * r2.zzz;
  r2.xyz = r11.xyz * r0.yyy + r2.xyz;
  r2.xyz = r9.xyz * r0.xxx + r2.xyz;
  r0.xyz = r12.xyz * r0.zzz + r2.xyz;
  r2.xyz = r15.xyz * r10.xxx;
  r2.xyz = r16.xyz * r0.www + r2.xyz;
  r2.xyz = r2.xyz + r10.yyy;
  r2.xyz = r14.xyz * r2.xyz;
  r0.xyz = r17.xyz * r0.xyz + r2.xyz;
  r0.xyz = r0.xyz + -r8.xyz;
  r0.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r0.xyz + r8.xyz;
  r2.x = dot((float3(_HeadMatrixWS2OS1.x,_HeadMatrixWS2OS1.y,_HeadMatrixWS2OS1.z)), r5.xyz);
  r2.y = dot((float3(_HeadMatrixWS2OS2.x,_HeadMatrixWS2OS2.y,_HeadMatrixWS2OS2.z)), r5.xyz);
  r0.w = dot(r2.xy, r2.xy);
  r0.w = rsqrt(r0.w);
  r2.x = r2.x * r0.w;
  r2.yz = r2.yy * r0.ww + float2(0.800000012,-0.800000012);
  r2.yz = saturate(float2(3.33333325,-5.00000048) * r2.yz);
  r0.w = cmp(0 < r2.x);
  r2.x = min(r2.y, r2.z);
  r0.w = r0.w ? r2.x : 0;
  r2.x = max(r0.x, r0.y);
  r2.x = max(r2.x, r0.z);
  r2.x = r8.w * r2.x;
  r2.x = saturate(r2.x * 0.399999976 + 0.600000024);
  r8.xyz = (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z)) * r3.www;
  r2.y = dot((float3(_HeadMatrixWS2OS2.x,_HeadMatrixWS2OS2.y,_HeadMatrixWS2OS2.z)), r4.yzw);
  r2.y = -1.20000005 + abs(r2.y);
  r2.y = saturate(-0.909090877 * r2.y);
  r0.w = r2.y * r0.w;
  r2.xyz = r8.xyz * r2.xxx;
  r0.xyz = r0.www * r2.xyz + r0.xyz;
  r0.w = dot(r7.xyz, float3(0.289999992,0.600000024,0.109999999));
  r0.w = r0.w * 0.287499994 + 1.4375;
  r2.x = dot(r5.xyz, v2.xyz);
  r2.y = r2.x + -r9.w;
  r2.y = saturate(-r2.y * 3 + 1);
  r2.z = r2.y + r2.y;
  r2.y = sqrt(r2.y);
  r2.y = r2.z * r2.y;
  r2.y = min(1, r2.y);
  r2.z = r9.w * 0.5 + 0.5;
  r9.w = saturate(r9.w);
  r2.y = r2.z * r2.y + -r9.w;
  r2.y = r2.y * 0.5 + r9.w;
  r2.x = saturate(r2.x);
  r2.z = max(r7.y, r7.z);
  r2.z = max(r7.x, r2.z);
  r3.w = cmp(1 < r2.z);
  r4.yzw = r7.xyz / r2.zzz;
  r4.yzw = r3.www ? r4.yzw : r7.xyz;
  r2.z = 1 + -r0.w;
  r0.w = r2.y * r2.z + r0.w;
  r4.yzw = log2(r4.yzw);
  r4.yzw = r4.yzw * r0.www;
  r4.yzw = exp2(r4.yzw);
  r1.xyz = -r1.xyz * r6.yzw + r4.yzw;
  r1.xyz = r1.xyz * float3(0.5,0.5,0.5) + r7.xyz;
  r4.yzw = r4.yzw + -r1.xyz;
  r1.xyz = r2.xxx * r4.yzw + r1.xyz;
  r1.xyz = r2.www ? r7.xyz : r1.xyz;
  r2.xyz = float3(0.959999979,0.959999979,0.959999979) * r1.xyz;
  r4.yzw = (float3((float4(RecoveredAmbient.rgb,0)).x,(float4(RecoveredAmbient.rgb,0)).y,(float4(RecoveredAmbient.rgb,0)).z)) + r0.xyz;
  r4.yzw = v8.xyz + r4.yzw;
  r0.w = dot(r4.yzw, float3(0.212672904,0.715152204,0.0721750036));
  r2.w = ((float4(1,10,0,0)).y) + -((float4(1,10,0,0)).x);
  r3.w = 1 / r2.w;
  r4.y = -((float4(1,10,0,0)).x) * r3.w + 1;
  r3.w = r0.w * r3.w + r4.y;
  r3.w = rcp(r3.w);
  r2.w = -r2.w * r3.w + ((float4(1,10,0,0)).y);
  r3.w = cmp(r0.w < ((float4(1,10,0,0)).x));
  r2.w = r3.w ? r0.w : r2.w;
  r0.w = 9.99999975e-05 + r0.w;
  r0.w = r2.w / r0.w;
  r0.xyz = r0.xyz * r0.www;
  r4.yzw = v8.xyz * r0.www;
  r4.yzw = r4.yzw * r2.xyz;
  r0.xyz = r2.xyz * r0.xyz + r4.yzw;
  if (r1.w != 0) {
    r1.w = (int)((float4(0,0,0,0)).z);
    r2.x = 1 + -1;
    r1.w = min((int)r2.x, (int)r1.w);
    r1.w = max(0, (int)r1.w);
    r2.x = RecoveredEntityValue(96/4);
    r2.y = RecoveredEntityValue(96/4+1);
    r2.z = RecoveredEntityValue(96/4+2);
    r4.y = RecoveredEntityValue(112/4);
    r4.z = RecoveredEntityValue(112/4+1);
    r4.w = RecoveredEntityValue(112/4+2);
  } else {
    r2.xyz = float3(0,0,0);
    r4.yzw = float3(0,0,0);
  }
  r1.w = cmp(0.5 < ((0.0)));
  r2.xyz = r4.xxx ? r2.xyz : r4.yzw;
  r2.xyz = r1.www ? float3(0.0500000007,0.0500000007,0.0500000007) : r2.xyz;
  r1.xyz = r1.xyz * r0.www;
  r0.xyz = r2.xyz * r1.xyz + r0.xyz;
  r0.w = ((float4(1,1,0,0)).y) * -0.5 + 0.5;
  r0.w = max(0, r0.w);
  r0.w = ((float4(1,1,0,0)).y) * r0.w;
  r1.x = dot(r0.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xyz = -r1.xxx + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xyz + r1.xxx;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyz + float3(0.5,0.5,0.5);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r1.x = (_Override) * (_OverrideColor.w);
  r1.yzw = (float3(_OverrideColor.x,_OverrideColor.y,_OverrideColor.z)) + -r0.xyz;
  o0.xyz = r1.xxx * r1.yzw + r0.xyz;
  r0.x = -(_OverrideColor.w) * (_Override) + 1;
  r0.x = r0.w * r0.x;
  r0.x = max(0, r0.x);
  r0.x = sqrt(r0.x);
  r0.x = 0.200000003 * r0.x;
  o1.xyz = min(float3(1,1,1), r0.xxx);
  o2.w = r4.x ? 0.340000004 : 0;
  o3.xyz = r3.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o0.w = 1;
  o1.w = 0;
  o3.w = 1;
  return;
}
float4 ForwardFragment(float4 v0 : TEXCOORD0,
float4 v1 : TEXCOORD1,
float4 v2 : TEXCOORD2,
float4 v3 : TEXCOORD3,
float4 v4 : TEXCOORD4,
float4 v5 : TEXCOORD5,
float4 v6 : TEXCOORD6,
float4 v7 : TEXCOORD7,
float3 v8 : TEXCOORD8,
float4 v9 : SV_POSITION0,
uint v10 : SV_IsFrontFace0) : SV_Target0 {
float4 g0=0;
float4 g1=0;
float4 g2=0;
float4 g3=0;
RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,g0,g1,g2,g3);
return float4(max(g0.rgb,0),g0.a);
}
#endif

ENDHLSL
}
Pass {
Name "FaceOutlineDeferred"
Tags { "LightMode"="ZZZCharacterOutline" }
Cull Front
ZTest LEqual
ZWrite On
Blend One Zero
ColorMask RGBA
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




float4 _CascadeShadowSplitSpheres0;
float4 _CascadeShadowSplitSpheres1;
float4 _CascadeShadowSplitSpheres2;
float4 _CascadeShadowSplitSpheres3;
float4 _CascadeShadowSplitSphereRadii;
float4x4 _MainLightWorldToShadow[5];

float4 _AmbientLights[16];
float4 _MainTex_ST;
float _MaxOutlineZOffset;
float _OutlineWidth;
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
  float3 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TANGENT0,
  float4 v3 : COLOR0,
  float4 v4 : TEXCOORD0,
  float4 v5 : TEXCOORD1,
  float4 v6 : TEXCOORD2,
  float4 v7 : TEXCOORD3,
  float3 v8 : TEXCOORD4,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD5,
  out float4 o4 : TEXCOORD6,
  out float4 o5 : TEXCOORD4,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r0.w = dot(v5.xy, v5.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r1.xyz = v2.yzx * v1.zxy;
  r1.xyz = v1.yzx * v2.zxy + -r1.xyz;
  r1.xyz = v2.www * r1.xyz;
  r1.xyz = v5.yyy * r1.xyz;
  r1.xyz = v5.xxx * v2.xyz + r1.xyz;
  r1.xyz = r0.www * v1.xyz + r1.xyz;
  r0.w = -0.501999974 + v3.y;
  r2.xyz = (float3(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1])) * r0.yyy;
  r2.xyz = (float3(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0])) * r0.xxx + r2.xyz;
  r2.xyz = (float3(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2])) * r0.zzz + r2.xyz;
  r2.xyz = (float3(unity_MatrixV[0][3],unity_MatrixV[1][3],unity_MatrixV[2][3])) + r2.xyz;
  r3.x = dot(r1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r3.y = dot(r1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r3.z = dot(r1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r1.w = dot(r3.xyz, r3.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r3.xyz = r3.xyz * r1.www;
  r4.xy = (float2(unity_MatrixV[0][1],unity_MatrixV[1][1])) * r3.yy;
  r4.xy = (float2(unity_MatrixV[0][0],unity_MatrixV[1][0])) * r3.xx + r4.xy;
  r4.xy = (float2(unity_MatrixV[0][2],unity_MatrixV[1][2])) * r3.zz + r4.xy;
  r4.z = 9.99999975e-06;
  r1.w = dot(r4.xyz, r4.xyz);
  r1.w = rsqrt(r1.w);
  r4.xy = r4.xy * r1.ww;
  r1.w = rcp((unity_CameraProjection[1][1]));
  r2.w = -r2.z * r1.w;
  r5.xyz = saturate(r2.www * float3(10,1,0.5) + float3(0,-0.100000001,-1.04999995));
  r2.w = 0.00104999996 * r5.x;
  r3.w = -r5.x * 0.00104999996 + 0.00499999989;
  r2.w = r5.y * r3.w + r2.w;
  r3.w = 0.00350000011 + -r2.w;
  r2.w = r5.z * r3.w + r2.w;
  r3.w = (unity_OrthoParams.y) * 0.00499999989 + -r2.w;
  r2.w = (unity_OrthoParams.w) * r3.w + r2.w;
  r3.w = (_OutlineWidth) * v3.x;
  r2.w = r3.w * r2.w;
  r4.xy = r4.xy * r2.ww;
  r2.w = cmp(0.5 < ((float4(1,1,1,1)).w));
  r4.z = r2.z * r1.w + ((float4(1,1,1,1)).x);
  r4.z = r4.z / ((float4(1,1,1,1)).y);
  r4.z = min(1, abs(r4.z));
  r4.w = 1 + -((float4(1,1,1,1)).z);
  r4.z = r4.z * r4.w + ((float4(1,1,1,1)).z);
  r4.z = r2.w ? r4.z : 1;
  r2.xy = r4.xy * r4.zz + r2.xy;
  r4.x = dot(r2.xyz, r2.xyz);
  r4.x = rsqrt(r4.x);
  r4.xyz = r4.xxx * r2.xyz;
  r4.xyz = r4.xyz * r0.www;
  r5.xyz = r4.xyz * (float3(_MaxOutlineZOffset,_MaxOutlineZOffset,_MaxOutlineZOffset)) + r2.xyz;
  r2.x = (glstate_matrix_projection[0][0]);
  r2.y = (glstate_matrix_projection[0][2]);
  r2.z = (glstate_matrix_projection[0][3]);
  r5.w = 1;
  o0.x = dot(r2.xyz, r5.xzw);
  r2.x = (glstate_matrix_projection[1][1]);
  r2.y = (glstate_matrix_projection[1][2]);
  r2.z = (glstate_matrix_projection[1][3]);
  o0.y = dot(r2.xyz, r5.yzw);
  r6.x = (glstate_matrix_projection[2][0]);
  r6.y = (glstate_matrix_projection[2][1]);
  r6.z = (glstate_matrix_projection[2][2]);
  r6.w = (glstate_matrix_projection[2][3]);
  o0.z = dot(r6.xyzw, r5.xyzw);
  r2.x = (glstate_matrix_projection[3][2]);
  r2.y = (glstate_matrix_projection[3][3]);
  o0.w = dot(r2.xy, r5.zw);
  o1.xy = v4.xy * (float2(_MainTex_ST.x,_MainTex_ST.y)) + (float2(_MainTex_ST.z,_MainTex_ST.w));
  r2.xyz = (float3((glstate_matrix_projection)[0][1],(glstate_matrix_projection)[1][1],(glstate_matrix_projection)[3][1])) * r5.yyy;
  r2.xyz = (float3((glstate_matrix_projection)[0][0],(glstate_matrix_projection)[1][0],(glstate_matrix_projection)[3][0])) * r5.xxx + r2.xyz;
  r2.xyz = (float3((glstate_matrix_projection)[0][2],(glstate_matrix_projection)[1][2],(glstate_matrix_projection)[3][2])) * r5.zzz + r2.xyz;
  r2.xyz = (float3((glstate_matrix_projection)[0][3],(glstate_matrix_projection)[1][3],(glstate_matrix_projection)[3][3])) + r2.xyz;
  r4.x = cmp(0 < (unity_MotionVectorsParams.x));
  r4.xyz = r4.xxx ? v8.xyz : v0.xyz;
  r5.xyz = (float3(unity_MatrixPreviousM[0][1],unity_MatrixPreviousM[1][1],unity_MatrixPreviousM[2][1])) * r4.yyy;
  r5.xyz = (float3(unity_MatrixPreviousM[0][0],unity_MatrixPreviousM[1][0],unity_MatrixPreviousM[2][0])) * r4.xxx + r5.xyz;
  r4.xyz = (float3(unity_MatrixPreviousM[0][2],unity_MatrixPreviousM[1][2],unity_MatrixPreviousM[2][2])) * r4.zzz + r5.xyz;
  r4.xyz = (float3(unity_MatrixPreviousM[0][3],unity_MatrixPreviousM[1][3],unity_MatrixPreviousM[2][3])) + r4.xyz;
  r5.xyz = (float3((unity_MatrixV)[0][1],(unity_MatrixV)[1][1],(unity_MatrixV)[2][1])) * r4.yyy;
  r5.xyz = (float3((unity_MatrixV)[0][0],(unity_MatrixV)[1][0],(unity_MatrixV)[2][0])) * r4.xxx + r5.xyz;
  r4.xyz = (float3((unity_MatrixV)[0][2],(unity_MatrixV)[1][2],(unity_MatrixV)[2][2])) * r4.zzz + r5.xyz;
  r4.xyz = (float3((unity_MatrixV)[0][3],(unity_MatrixV)[1][3],(unity_MatrixV)[2][3])) + r4.xyz;
  r5.x = dot(r1.xyz, (float3(unity_MatrixPreviousMI[0][0],unity_MatrixPreviousMI[1][0],unity_MatrixPreviousMI[2][0])));
  r5.y = dot(r1.xyz, (float3(unity_MatrixPreviousMI[0][1],unity_MatrixPreviousMI[1][1],unity_MatrixPreviousMI[2][1])));
  r5.z = dot(r1.xyz, (float3(unity_MatrixPreviousMI[0][2],unity_MatrixPreviousMI[1][2],unity_MatrixPreviousMI[2][2])));
  r1.x = dot(r5.xyz, r5.xyz);
  r1.x = max(1.17549435e-38, r1.x);
  r1.x = rsqrt(r1.x);
  r1.xyz = r5.xyz * r1.xxx;
  r5.xy = (float2((unity_MatrixV)[0][1],(unity_MatrixV)[1][1])) * r1.yy;
  r1.xy = (float2((unity_MatrixV)[0][0],(unity_MatrixV)[1][0])) * r1.xx + r5.xy;
  r1.xy = (float2((unity_MatrixV)[0][2],(unity_MatrixV)[1][2])) * r1.zz + r1.xy;
  r1.z = 9.99999975e-06;
  r1.z = dot(r1.xyz, r1.xyz);
  r1.z = rsqrt(r1.z);
  r1.xy = r1.xy * r1.zz;
  r1.z = -r4.z * r1.w;
  r5.xyz = saturate(r1.zzz * float3(10,1,0.5) + float3(0,-0.100000001,-1.04999995));
  r1.z = 0.00104999996 * r5.x;
  r5.x = -r5.x * 0.00104999996 + 0.00499999989;
  r1.z = r5.y * r5.x + r1.z;
  r5.x = 0.00350000011 + -r1.z;
  r1.z = r5.z * r5.x + r1.z;
  r5.x = (unity_OrthoParams.y) * 0.00499999989 + -r1.z;
  r1.z = (unity_OrthoParams.w) * r5.x + r1.z;
  r1.z = r3.w * r1.z;
  r1.xy = r1.xy * r1.zz;
  r1.z = r4.z * r1.w + ((float4(1,1,1,1)).x);
  r1.z = r1.z / ((float4(1,1,1,1)).y);
  r1.z = min(1, abs(r1.z));
  r1.z = r1.z * r4.w + ((float4(1,1,1,1)).z);
  r1.z = r2.w ? r1.z : 1;
  r4.xy = r1.xy * r1.zz + r4.xy;
  r1.x = dot(r4.xyz, r4.xyz);
  r1.x = rsqrt(r1.x);
  r1.xyz = r4.xyz * r1.xxx;
  r1.xyz = r1.xyz * r0.www;
  r1.xyz = r1.xyz * (float3(_MaxOutlineZOffset,_MaxOutlineZOffset,_MaxOutlineZOffset)) + r4.xyz;
  r4.xyz = (float3((glstate_matrix_projection)[0][1],(glstate_matrix_projection)[1][1],(glstate_matrix_projection)[3][1])) * r1.yyy;
  r1.xyw = (float3((glstate_matrix_projection)[0][0],(glstate_matrix_projection)[1][0],(glstate_matrix_projection)[3][0])) * r1.xxx + r4.xyz;
  r1.xyz = (float3((glstate_matrix_projection)[0][2],(glstate_matrix_projection)[1][2],(glstate_matrix_projection)[3][2])) * r1.zzz + r1.xyw;
  o2.yzw = (float3((glstate_matrix_projection)[0][3],(glstate_matrix_projection)[1][3],(glstate_matrix_projection)[3][3])) + r1.xyz;
  r0.w = 255 * v3.z;
  r0.w = (int)r0.w;
  r0.w = (int)r0.w & 3;
  r0.w = (int)r0.w;
  o6.w = -r0.w * 0.200000003 + 0.899999976;
  o5.xyzw = v7.xyxy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.y)) + (float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.w));
  r1.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + r0.xyz;
  r4.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + r0.xyz;
  r5.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + r0.xyz;
  r6.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + r0.xyz;
  r1.x = dot(r1.xyz, r1.xyz);
  r1.y = dot(r4.xyz, r4.xyz);
  r1.z = dot(r5.xyz, r5.xyz);
  r1.w = dot(r6.xyz, r6.xyz);
  r1.xyzw = cmp(r1.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
  r4.xyzw = r1.xyzw ? float4(1,1,1,1) : 0;
  r1.xyz = r1.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
  r1.xyz = r4.yzw + r1.xyz;
  r4.yzw = max(float3(0,0,0), r1.xyz);
  r0.w = dot(r4.xyzw, float4(4,3,2,1));
  r0.w = 4 + -r0.w;
  r1.x = (uint)r0.w;
  r1.x = (uint)r1.x << 2;
  r1.yzw = RecoveredCB2((int)(r1.x+1)).xyz * r0.yyy;
  r1.yzw = RecoveredCB2((int)(r1.x+0)).xyz * r0.xxx + r1.yzw;
  r1.yzw = RecoveredCB2((int)(r1.x+2)).xyz * r0.zzz + r1.yzw;
  o4.xyz = RecoveredCB2((int)(r1.x+3)).xyz + r1.yzw;
  r1.x = min(4, ((float4(0,0,0,0)).x));
  r1.x = (int)r1.x;
  r1.y = cmp(0 < (int)r1.x);
  if (r1.y != 0) {
    r1.yzw = (float3(_AmbientLights[0].x,_AmbientLights[0].y,_AmbientLights[0].z)) + -r0.xyz;
    r2.w = dot(r1.yzw, r1.yzw);
    r2.w = max(1.17549435e-38, r2.w);
    r3.w = rsqrt(r2.w);
    r1.yzw = r3.www * r1.yzw;
    r4.y = (_AmbientLights[2].x) * r2.w;
    r3.w = cmp(-0.5 < (_AmbientLights[2].y));
    r5.x = 1 / r2.w;
    r5.y = r4.y * r4.y;
    r4.x = 1;
    r4.xy = r3.ww ? r5.xy : r4.xy;
    r2.w = cmp((_AmbientLights[2].y) < -1.5);
    r3.w = cmp(r4.y >= 1);
    r3.w = r3.w ? 1.000000 : 0;
    r2.w = r2.w ? r3.w : r4.y;
    r2.w = saturate(1 + -r2.w);
    r2.w = r2.w * r2.w;
    r2.w = r4.x * r2.w;
    r1.y = dot((float3(_AmbientLights[1].x,_AmbientLights[1].y,_AmbientLights[1].z)), r1.yzw);
    r1.y = saturate(r1.y * (_AmbientLights[2].z) + (_AmbientLights[2].w));
    r1.y = r1.y * r1.y;
    r1.y = r2.w * r1.y;
    r1.y = ((0.0)) * r1.y;
    r1.yzw = (float3(_AmbientLights[3].x,_AmbientLights[3].y,_AmbientLights[3].z)) * r1.yyy;
    r2.w = cmp(1 < (int)r1.x);
    if (r2.w != 0) {
      r4.xyz = (float3(_AmbientLights[4].x,_AmbientLights[4].y,_AmbientLights[4].z)) + -r0.xyz;
      r2.w = dot(r4.xyz, r4.xyz);
      r2.w = max(1.17549435e-38, r2.w);
      r3.w = rsqrt(r2.w);
      r4.xyz = r4.xyz * r3.www;
      r5.y = (_AmbientLights[6].x) * r2.w;
      r3.w = cmp(-0.5 < (_AmbientLights[6].y));
      r6.x = 1 / r2.w;
      r6.y = r5.y * r5.y;
      r5.x = 1;
      r5.xy = r3.ww ? r6.xy : r5.xy;
      r2.w = cmp((_AmbientLights[6].y) < -1.5);
      r3.w = cmp(r5.y >= 1);
      r3.w = r3.w ? 1.000000 : 0;
      r2.w = r2.w ? r3.w : r5.y;
      r2.w = saturate(1 + -r2.w);
      r2.w = r2.w * r2.w;
      r2.w = r5.x * r2.w;
      r3.w = dot((float3(_AmbientLights[5].x,_AmbientLights[5].y,_AmbientLights[5].z)), r4.xyz);
      r3.w = saturate(r3.w * (_AmbientLights[6].z) + (_AmbientLights[6].w));
      r3.w = r3.w * r3.w;
      r2.w = r3.w * r2.w;
      r2.w = ((0.0)) * r2.w;
      r4.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r2.www + r1.yzw;
      r2.w = cmp(2 < (int)r1.x);
      if (r2.w != 0) {
        r5.xyz = (float3(_AmbientLights[8].x,_AmbientLights[8].y,_AmbientLights[8].z)) + -r0.xyz;
        r2.w = dot(r5.xyz, r5.xyz);
        r2.w = max(1.17549435e-38, r2.w);
        r3.w = rsqrt(r2.w);
        r5.xyz = r5.xyz * r3.www;
        r6.y = (_AmbientLights[10].x) * r2.w;
        r3.w = cmp(-0.5 < (_AmbientLights[10].y));
        r7.x = 1 / r2.w;
        r7.y = r6.y * r6.y;
        r6.x = 1;
        r6.xy = r3.ww ? r7.xy : r6.xy;
        r2.w = cmp((_AmbientLights[10].y) < -1.5);
        r3.w = cmp(r6.y >= 1);
        r3.w = r3.w ? 1.000000 : 0;
        r2.w = r2.w ? r3.w : r6.y;
        r2.w = saturate(1 + -r2.w);
        r2.w = r2.w * r2.w;
        r2.w = r6.x * r2.w;
        r3.w = dot((float3(_AmbientLights[9].x,_AmbientLights[9].y,_AmbientLights[9].z)), r5.xyz);
        r3.w = saturate(r3.w * (_AmbientLights[10].z) + (_AmbientLights[10].w));
        r3.w = r3.w * r3.w;
        r2.w = r3.w * r2.w;
        r2.w = ((0.0)) * r2.w;
        r5.xyz = (float3(_AmbientLights[11].x,_AmbientLights[11].y,_AmbientLights[11].z)) * r2.www + r4.xyz;
        r1.x = cmp(3 < (int)r1.x);
        if (r1.x != 0) {
          r6.xyz = (float3(_AmbientLights[12].x,_AmbientLights[12].y,_AmbientLights[12].z)) + -r0.xyz;
          r1.x = dot(r6.xyz, r6.xyz);
          r1.x = max(1.17549435e-38, r1.x);
          r2.w = rsqrt(r1.x);
          r6.xyz = r6.xyz * r2.www;
          r7.y = (_AmbientLights[14].x) * r1.x;
          r2.w = cmp(-0.5 < (_AmbientLights[14].y));
          r8.x = 1 / r1.x;
          r8.y = r7.y * r7.y;
          r7.x = 1;
          r7.xy = r2.ww ? r8.xy : r7.xy;
          r1.x = cmp((_AmbientLights[14].y) < -1.5);
          r2.w = cmp(r7.y >= 1);
          r2.w = r2.w ? 1.000000 : 0;
          r1.x = r1.x ? r2.w : r7.y;
          r1.x = saturate(1 + -r1.x);
          r1.x = r1.x * r1.x;
          r1.x = r7.x * r1.x;
          r2.w = dot((float3(_AmbientLights[13].x,_AmbientLights[13].y,_AmbientLights[13].z)), r6.xyz);
          r2.w = saturate(r2.w * (_AmbientLights[14].z) + (_AmbientLights[14].w));
          r2.w = r2.w * r2.w;
          r1.x = r2.w * r1.x;
          r1.x = ((0.0)) * r1.x;
          o7.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r1.xxx + r5.xyz;
        } else {
          o7.xyz = r5.xyz;
        }
      } else {
        o7.xyz = r4.xyz;
      }
    } else {
      o7.xyz = r1.yzw;
    }
  } else {
    o7.xyz = float3(0,0,0);
  }
  o1.zw = r2.xy;
  o2.x = r2.z;
  o4.w = r0.w;
  o6.xyz = r3.xyz;
  o3.xyz = r0.xyz;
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
float _Outline;
float4 _Lut_Params_Char;

float4 _BloomThreshold;

float _is_apply_lut_character_on;


float4 _AlphaBlendAlphaParams;


float4 _PerObjectShadowAtlas_TexelSize;
float4x4 _FXCC_LutToneParams;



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

float4 _Color;
float4 _OutlineColor;
float4 _OutlineColor2;
float4 _OutlineColor3;
float _ReceiveShadows;
float _Surface;
float _ShadowNormalBias;
float _UseAlpha;
float _MarkAsIgnisFatuusMask;
float _MarkAsGhostMask;
float _MarkAsVfxMask;
float _PerObjectShadowIntensity;
float _PerObjectShadowIntensity2;
float _PerObjectShadowIntensity3;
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
case 24: return float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w);
case 25: return float4(_MainLightShadowParamsNew.x,_MainLightShadowParamsNew.y,_MainLightShadowParamsNew.z,_MainLightShadowParamsNew.w);
case 26: return float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.z,_MainLightShadowmapSize.w); } return 0; }
// Recovered with 3Dmigoto (timestamp omitted)
Texture2D<float4> _PerObjectShadowAtlas;

Texture2D<float4> _InternalLut_Char;

Texture2D<float4> _MainTex;

struct t1_t {
  float val[32];
};


Texture2DArray<float4> _MainLightShadowmapTexture;

SamplerComparisonState sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare;

SamplerState sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW;

SamplerState sampler_Recovered_Linear_ClampU_ClampV_ClampW;














// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD5,
  float4 v4 : TEXCOORD6,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp(0.5 < (unity_MotionVectorsParams.y));
  r0.yz = v1.zw / v2.xx;
  r1.xy = v2.yz / v2.ww;
  r0.yz = -r1.xy + r0.yz;
  r0.yz = float2(0.5,-0.5) * r0.yz;
  r0.xy = r0.xx ? r0.yz : 0;
  r0.zw = sqrt(abs(r0.xy));
  r1.xy = cmp(float2(0,0) < r0.xy);
  r0.xy = cmp(r0.xy < float2(0,0));
  r0.xy = (int2)-r1.xy + (int2)r0.xy;
  r0.xy = (int2)r0.xy;
  r0.xy = r0.zw * r0.xy;
  o2.xy = r0.xy * float2(0.5,0.5) + float2(0.498039216,0.498039216);
  r0.x = cmp((_EntityInfo.x) == 1.000000);
  r0.yz = cmp(float2(0,0) != (float2(_MarkAsGhostMask,_MarkAsIgnisFatuusMask)));
  r0.w = cmp(0 != (_MarkAsVfxMask));
  bitmask.x = ((~(-1 << 1)) << 2) & 0xffffffff;  r0.x = (((uint)r0.x << 2) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  bitmask.w = ((~(-1 << 1)) << 3) & 0xffffffff;  r0.w = (((uint)r0.w << 3) & bitmask.w) | ((uint)0 & ~bitmask.w);
  r0.x = (int)r0.w + (int)r0.x;
  r0.x = (int)r0.x + (int)r0.z;
  bitmask.x = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.x = (((uint)r0.y << 0) & bitmask.x) | ((uint)r0.x & ~bitmask.x);
  r0.x = (uint)r0.x;
  o2.z = 0.00392156886 * r0.x;
  r0.xyzw = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v1.xy, ((0.0))).xyzw;
  r1.xy = cmp(v6.ww < float2(0.600000024,0.800000012));
  r2.xyzw = r1.yyyy ? (float4(_OutlineColor2.x,_OutlineColor2.y,_OutlineColor2.z,_OutlineColor2.w)) : (float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.w));
  r2.xyzw = r1.xxxx ? (float4(_OutlineColor3.x,_OutlineColor3.y,_OutlineColor3.z,_OutlineColor3.w)) : r2.xyzw;
  r1.z = dot(v6.xyz, v6.xyz);
  r1.z = rsqrt(r1.z);
  r3.xyz = v6.xyz * r1.zzz;
  r4.xyz = (float3(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1])) * r3.yyy;
  r3.xyw = (float3(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0])) * r3.xxx + r4.xyz;
  r3.xyz = (float3(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2])) * r3.zzz + r3.xyw;
  r3.xyz = float3(1,1,-1) * r3.xyz;
  r4.xyz = (float3(unity_MatrixInvV[0][1],unity_MatrixInvV[1][1],unity_MatrixInvV[2][1])) * r3.yyy;
  r3.xyw = (float3(unity_MatrixInvV[0][0],unity_MatrixInvV[1][0],unity_MatrixInvV[2][0])) * r3.xxx + r4.xyz;
  r3.xyz = (float3(unity_MatrixInvV[0][2],unity_MatrixInvV[1][2],unity_MatrixInvV[2][2])) * r3.zzz + r3.xyw;
  r1.z = dot(r3.xyz, r3.xyz);
  r1.z = rsqrt(r1.z);
  r3.xyz = r3.xyz * r1.zzz;
  r1.z = cmp(0 < 1);
  if (r1.z != 0) {
    r1.w = (int)((float4(0,0,0,0)).z);
    r3.w = 1 + -1;
    r1.w = min((int)r3.w, (int)r1.w);
    r1.w = max(0, (int)r1.w);
    r4.x = RecoveredEntityValue(0/4);
    r4.y = RecoveredEntityValue(0/4+1);
    r4.z = RecoveredEntityValue(0/4+2);
    r4.w = RecoveredEntityValue(0/4+3);
    r5.x = RecoveredEntityValue(16/4);
    r5.y = RecoveredEntityValue(16/4+1);
    r5.z = RecoveredEntityValue(16/4+2);
    r5.w = RecoveredEntityValue(16/4+3);
    r6.y = RecoveredEntityValue(32/4);
    r6.x = r5.w;
  } else {
    r6.xy = float2(0,0);
    r4.xyzw = float4(0,0,0,0);
    r5.xyz = float3(0,0,0);
  }
  r5.xyz = -v3.xyz + r5.xyz;
  r1.w = dot(r5.xyz, r5.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r3.w = rsqrt(r1.w);
  r4.w = r4.w * r4.w;
  r1.w = r1.w / r4.w;
  r1.w = 1 + -r1.w;
  r1.w = max(0, r1.w);
  r4.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r4.xyz;
  r4.xyz = r1.www * r4.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r6.zw = cmp(float2(0.5,0.5) < (float2((0.0),_is_apply_lut_character_on)));
  if (r6.z != 0) {
    r1.y = r1.y ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
    r1.x = r1.x ? (_PerObjectShadowIntensity3) : r1.y;
    r7.xyz = r3.xyz * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + v3.xyz;
    r7.xyz = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r7.xyz;
    r8.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r7.yyy;
    r7.xyw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r7.xxx + r8.xyz;
    r7.xyz = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r7.zzz + r7.xyw;
    r7.xyz = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r7.xyz;
    r1.yw = r7.xy * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
    r7.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r1.yw;
    r4.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xy, r7.z).x;
    r8.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r1.ywyw;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xy, r7.z).x;
    r4.w = r5.w + r4.w;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.zw, r7.z).x;
    r4.w = r5.w + r4.w;
    r7.xy = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r1.yw;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xy, r7.z).x;
    r4.w = r5.w + r4.w;
    r8.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r1.ywyw;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xy, r7.z).x;
    r4.w = r5.w + r4.w;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.zw, r7.z).x;
    r4.w = r5.w + r4.w;
    r8.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r1.ywyw;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xy, r7.z).x;
    r4.w = r5.w + r4.w;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.zw, r7.z).x;
    r4.w = r5.w + r4.w;
    r1.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r1.yw, r7.z).x;
    r1.y = r4.w + r1.y;
    r1.x = max(((0.0)), r1.x);
    r1.y = r1.y * 0.111100003 + -1;
    r1.x = r1.x * r1.y;
    r1.x = (_PerObjectShadowData.x) * r1.x;
    r7.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + v3.xyz;
    r8.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + v3.xyz;
    r9.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + v3.xyz;
    r10.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + v3.xyz;
    r7.x = dot(r7.xyz, r7.xyz);
    r7.y = dot(r8.xyz, r8.xyz);
    r7.z = dot(r9.xyz, r9.xyz);
    r7.w = dot(r10.xyz, r10.xyz);
    r7.xyzw = cmp(r7.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r8.xyzw = r7.xyzw ? float4(1,1,1,1) : 0;
    r7.xyz = r7.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r7.xyz = r8.yzw + r7.xyz;
    r8.yzw = max(float3(0,0,0), r7.xyz);
    r1.y = dot(r8.xyzw, float4(4,3,2,1));
    r7.z = 4 + -r1.y;
    r1.y = (uint)r7.z;
    r1.y = (uint)r1.y << 2;
    r8.xyz = RecoveredCB2((int)(r1.y+1)).xyz * v3.yyy;
    r8.xyz = RecoveredCB2((int)(r1.y+0)).xyz * v3.xxx + r8.xyz;
    r8.xyz = RecoveredCB2((int)(r1.y+2)).xyz * v3.zzz + r8.xyz;
    r8.xyz = RecoveredCB2((int)(r1.y+3)).xyz + r8.xyz;
    r1.yw = float2(1024,1024) * r8.xy;
    r1.yw = frac(r1.yw);
    r1.y = dot(r1.yw, float2(12.9898005,78.2330017));
    r1.y = sin(r1.y);
    r1.y = 43758.5469 * r1.y;
    r1.y = frac(r1.y);
    sincos(r1.y, r9.x, r10.x);
    r11.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r9.xz = r9.xx;
    r9.yw = r10.xx;
    r9.xyzw = r9.xyzw * r11.xyzw;
    r10.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r9.xyzw;
    r1.yw = r10.xz + r10.yw;
    r7.xy = r1.yw + r8.xy;
    r1.y = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r10.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r10.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r10.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r10.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r10.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r10.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r10.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r10.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r10.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r9.xyzw;
    r10.xy = r10.xz + r10.yw;
    r7.xy = r10.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r9.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r9.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r8.xy;
    r1.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r8.z).x;
    r1.y = r1.y + r1.w;
    r1.y = (_MainLightShadowParamsNew.x) * r1.y;
    r1.w = 1 + -(_MainLightShadowParamsNew.x);
    r1.y = r1.y * 0.0908999965 + r1.w;
    r1.w = cmp(0 >= r8.z);
    r4.w = cmp(r8.z >= 1);
    r1.w = (int)r1.w | (int)r4.w;
    r1.y = r1.w ? 1 : r1.y;
    r1.w = 1 + -r6.x;
    r1.w = (_EntityInfo.y) * r1.w + r6.x;
    r1.y = r1.y * r1.w;
    r1.w = saturate(r6.y * 2 + -1);
    r4.w = ((float4(_MainLightColor.rgb,1)).w) * r1.w;
    r5.w = cmp(0.5 < (_PerObjectShadowData.x));
    r1.x = r1.w * r1.x + 1;
    r1.x = min(1, r1.x);
    r1.x = r5.w ? r1.x : 1;
    r1.x = r1.x * r1.y;
    r1.y = 1 + -(_ReceiveShadows);
    r6.x = r1.x * (_ReceiveShadows) + r1.y;
    r1.y = (_ReceiveShadows) * r4.w;
    r1.w = -r4.w * (_ReceiveShadows) + 1;
    r6.y = r1.x * r1.y + r1.w;
  } else {
    r6.xy = float2(1,1);
  }
  r1.x = saturate(2.5 * ((float4(0,0,0,0)).w));
  r1.y = 1 + -r1.x;
  r1.x = r1.y * r6.y + r1.x;
  r4.xyz = float3(-0.800000012,-0.800000012,-0.800000012) + r4.xyz;
  r4.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r4.xyz + float3(0.800000012,0.800000012,0.800000012);
  r5.xyz = r5.xyz * r3.www + -r3.xyz;
  r5.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r5.xyz + r3.xyz;
  r1.x = -1 + r1.x;
  r1.x = (_Color.w) * r1.x + 1;
  r0.xyz = r0.xyz * (float3(_Color.x,_Color.y,_Color.z)) + float3(-1,-1,-1);
  r7.xyw = saturate(r2.www * r0.yzx + float3(1,1,1));
  r0.x = cmp(r7.x >= r7.y);
  r0.x = r0.x ? 1.000000 : 0;
  r8.xy = r7.yx;
  r8.zw = float2(-1,0.666666687);
  r9.xy = -r8.xy + r7.xy;
  r9.zw = float2(1,-1);
  r8.xyzw = r0.xxxx * r9.xyzw + r8.xyzw;
  r0.x = cmp(r7.w >= r8.x);
  r0.x = r0.x ? 1.000000 : 0;
  r7.xyz = r8.xyw;
  r8.xyw = r7.wyx;
  r8.xyzw = r8.xyzw + -r7.xyzw;
  r7.xyzw = r0.xxxx * r8.xyzw + r7.xyzw;
  r0.x = min(r7.w, r7.y);
  r0.x = r7.x + -r0.x;
  r0.y = r7.w + -r7.y;
  r0.z = r0.x * 6 + 9.99999975e-05;
  r0.y = r0.y / r0.z;
  r0.y = r7.z + r0.y;
  r0.z = 9.99999975e-05 + r7.x;
  r0.x = r0.x / r0.z;
  r0.z = r7.x + -r0.x;
  r0.z = 1 + r0.z;
  r0.z = r0.z * -0.200000003 + 0.800000012;
  r1.y = dot(r5.xyz, r3.xyz);
  r1.y = -0.280000001 + r1.y;
  r1.y = saturate(10.000001 * r1.y);
  r1.x = r1.y * r1.x;
  r1.x = r1.x * r6.x;
  r1.x = r1.x * 0.300000012 + 0.699999988;
  r0.z = r1.x * r0.z;
  r0.z = r0.z * r7.x;
  r1.xyw = float3(1,0.666666687,0.333333343) + abs(r0.yyy);
  r1.xyw = frac(r1.xyw);
  r1.xyw = r1.xyw * float3(6,6,6) + float3(-3,-3,-3);
  r1.xyw = saturate(float3(-1,-1,-1) + abs(r1.xyw));
  r1.xyw = float3(-1,-1,-1) + r1.xyw;
  r1.xyw = r0.xxx * r1.xyw + float3(1,1,1);
  r0.xyz = r1.xyw * r0.zzz;
  r2.xyz = r2.xyz * r0.xyz;
  r2.xyzw = (float4(_Color.w,_Color.x,_Color.y,_Color.z)) * r2.wxyz;
  r0.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r2.yzw;
  r1.x = max(r4.x, r4.y);
  r1.x = max(r1.x, r4.z);
  r1.y = cmp(1 < r1.x);
  r3.xyz = r4.xyz / r1.xxx;
  r1.xyw = r1.yyy ? r3.xyz : r4.xyz;
  r1.xyw = v7.xyz + r1.xyw;
  if (r1.z != 0) {
    r1.z = (int)((float4(0,0,0,0)).z);
    r3.x = 1 + -1;
    r1.z = min((int)r3.x, (int)r1.z);
    r1.z = max(0, (int)r1.z);
    r3.x = RecoveredEntityValue(112/4);
    r3.y = RecoveredEntityValue(112/4+1);
    r3.z = RecoveredEntityValue(112/4+2);
  } else {
    r3.xyz = float3(0,0,0);
  }
  r1.z = cmp(0.5 < ((0.0)));
  r3.xyz = r1.zzz ? float3(0.0500000007,0.0500000007,0.0500000007) : r3.xyz;
  r2.yzw = r3.xyz * r2.yzw;
  r0.xyz = r0.xyz * r1.xyw + r2.yzw;
  if (r6.w != 0) {
    r1.xyz = (float3(_Lut_Params_Char.w,_Lut_Params_Char.w,_Lut_Params_Char.w)) * r0.zxy;
    r1.xyz = r1.xyz * float3(5.55555582,5.55555582,5.55555582) + float3(0.0479959995,0.0479959995,0.0479959995);
    r1.xyz = log2(r1.xyz);
    r1.xyz = saturate(r1.xyz * float3(0.0734997839,0.0734997839,0.0734997839) + float3(0.386036009,0.386036009,0.386036009));
    r1.yzw = (float3(_Lut_Params_Char.z,_Lut_Params_Char.z,_Lut_Params_Char.z)) * r1.xyz;
    r1.y = floor(r1.y);
    r2.yz = float2(0.5,0.5) * (float2(_Lut_Params_Char.x,_Lut_Params_Char.y));
    r3.yz = r1.zw * (float2(_Lut_Params_Char.x,_Lut_Params_Char.y)) + r2.yz;
    r3.x = r1.y * (_Lut_Params_Char.y) + r3.y;
    r2.yzw = _InternalLut_Char.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r3.xz, 0).xyz;
    r4.x = (_Lut_Params_Char.y);
    r4.y = 0;
    r1.zw = r4.xy + r3.xz;
    r3.xyz = _InternalLut_Char.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r1.zw, 0).xyz;
    r1.x = r1.x * (_Lut_Params_Char.z) + -r1.y;
    r1.yzw = r3.xyz + -r2.yzw;
    r1.xyz = r1.xxx * r1.yzw + r2.yzw;
    r2.yzw = saturate(r1.xyz);
    r2.yzw = float3(1,1,1) + -r2.yzw;
    r2.yzw = r2.yzw + -r1.xyz;
    r1.xyz = (float3(_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2])) * r2.yzw + r1.xyz;
    r1.w = saturate(dot(r1.xyz, float3(0.212672904,0.715152204,0.0721750036)));
    r1.w = -(_FXCC_LutToneParams[2][0]) + r1.w;
    r1.w = saturate((_FXCC_LutToneParams[2][1]) * r1.w);
    r3.x = (_FXCC_LutToneParams[1][0]) + -(_FXCC_LutToneParams[0][0]);
    r3.y = (_FXCC_LutToneParams[1][1]) + -(_FXCC_LutToneParams[0][1]);
    r3.z = (_FXCC_LutToneParams[1][2]) + -(_FXCC_LutToneParams[0][2]);
    r4.x = (_FXCC_LutToneParams[0][0]);
    r4.y = (_FXCC_LutToneParams[0][1]);
    r4.z = (_FXCC_LutToneParams[0][2]);
    r2.yzw = r1.www * r3.xyz + r4.xyz;
    r2.yzw = r2.yzw + -r1.xyz;
    r0.xyz = (float3(_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3])) * r2.yzw + r1.xyz;
  }
  r1.x = dot(r0.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xyz = -r1.xxx + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xyz + r1.xxx;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyz + float3(0.5,0.5,0.5);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.w = r2.x * r0.w;
  r1.x = cmp((_UseAlpha) < 0.5);
  r0.w = r1.x ? 1 : r0.w;
  r1.xyz = r0.xyz * r0.www;
  r1.w = cmp((_AlphaBlendAlphaParams.x) < 0);
  r2.x = -1 + (_Surface);
  r2.x = r0.w * r2.x + 1;
  o0.w = r1.w ? r0.w : r2.x;
  r0.xyz = saturate(r0.xyz * r0.www + -(float3(_BloomThreshold.z,_BloomThreshold.z,_BloomThreshold.z)));
  r0.x = dot(r0.xyz, float3(0.212672904,0.715152204,0.0721750036));
  r0.x = cmp(0 < r0.x);
  o1.w = r0.x ? 1.000000 : 0;
  o0.xyz = r1.xyz;
  o1.xyz = float3(0,0,0);
  o2.w = 0;
  o3.xyzw = float4(0.5,0.5,0.5,1);
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,float4 v1 : TEXCOORD0,float4 v2 : TEXCOORD1,float4 v3 : TEXCOORD5,float4 v4 : TEXCOORD6,float4 v5 : TEXCOORD4,float4 v6 : TEXCOORD7,float3 v7 : TEXCOORD8) : SV_Target0 {
float4 g0=0;
float4 g1=0;
float4 g2=0;
float4 g3=0;
clip(_Outline-0.5);RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,v7,g0,g1,g2,g3);
return g0;
}
#endif

ENDHLSL
}
Pass {
Name "FaceToonDeferredWithStencilShadow"
Tags { "LightMode"="ZZZCharacterFaceShadow" }
Cull Back
ZTest Equal
ZWrite Off
Blend One Zero
ColorMask RGBA
Stencil { Ref 132 ReadMask 132 WriteMask 0 Comp Equal Pass Keep }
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




float4 _MiddlePointPosition;

float4 _AmbientLights[16];
// Recovered with 3Dmigoto (timestamp omitted)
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
  out float4 o2 : TEXCOORD2,
  out float4 o3 : TEXCOORD3,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8,
  out float4 o9 : SV_POSITION0)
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
  o9.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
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
  r1.z = v3.z * 255 + 0.5;
  r1.z = (uint)r1.z;
  r1.zw = (int2)r1.zz & int2(16,3);
  r2.x = min(abs(r1.x), abs(r1.y));
  r2.y = max(abs(r1.x), abs(r1.y));
  r2.y = 1 / r2.y;
  r2.x = r2.x * r2.y;
  r2.y = r2.x * r2.x;
  r2.z = r2.y * 0.0208350997 + -0.0851330012;
  r2.z = r2.y * r2.z + 0.180141002;
  r2.z = r2.y * r2.z + -0.330299497;
  r2.y = r2.y * r2.z + 0.999866009;
  r2.z = r2.x * r2.y;
  r2.w = cmp(abs(r1.y) < abs(r1.x));
  r2.z = r2.z * -2 + 1.57079637;
  r2.z = r2.w ? r2.z : 0;
  r2.x = r2.x * r2.y + r2.z;
  r2.y = cmp(r1.y < -r1.y);
  r2.y = r2.y ? -3.141593 : 0;
  r2.x = r2.x + r2.y;
  r2.y = min(-r1.x, r1.y);
  r1.x = max(-r1.x, r1.y);
  r1.y = cmp(r2.y < -r2.y);
  r1.x = cmp(r1.x >= -r1.x);
  r1.x = r1.x ? r1.y : 0;
  r1.x = r1.x ? -r2.x : r2.x;
  o0.w = 0.318309873 * r1.x;
  r1.x = cmp(0 < r1.x);
  r2.x = 1 + -v4.x;
  r2.z = v4.x;
  r2.yw = v7.yx;
  r1.xy = r1.xx ? r2.xy : r2.zw;
  r2.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])) * v0.yyyy;
  r2.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])) * v0.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])) * v0.zzzz + r2.xyzw;
  r2.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])) + r2.xyzw;
  r3.xyzw = (float4((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[2][1],(unity_MatrixVP)[3][1])) * r2.yyyy;
  r3.xyzw = (float4((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[2][0],(unity_MatrixVP)[3][0])) * r2.xxxx + r3.xyzw;
  r3.xyzw = (float4((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[2][2],(unity_MatrixVP)[3][2])) * r2.zzzz + r3.xyzw;
  o5.xyzw = (float4((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[2][3],(unity_MatrixVP)[3][3])) * r2.wwww + r3.xyzw;
  r2.x = cmp(0 < (unity_MotionVectorsParams.x));
  r2.xyz = r2.xxx ? v8.xyz : v0.xyz;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][1],unity_MatrixPreviousM[1][1],unity_MatrixPreviousM[2][1],unity_MatrixPreviousM[3][1])) * r2.yyyy;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][0],unity_MatrixPreviousM[1][0],unity_MatrixPreviousM[2][0],unity_MatrixPreviousM[3][0])) * r2.xxxx + r3.xyzw;
  r2.xyzw = (float4(unity_MatrixPreviousM[0][2],unity_MatrixPreviousM[1][2],unity_MatrixPreviousM[2][2],unity_MatrixPreviousM[3][2])) * r2.zzzz + r3.xyzw;
  r2.xyzw = (float4(unity_MatrixPreviousM[0][3],unity_MatrixPreviousM[1][3],unity_MatrixPreviousM[2][3],unity_MatrixPreviousM[3][3])) + r2.xyzw;
  r3.xyz = (float3((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[3][1])) * r2.yyy;
  r3.xyz = (float3((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[3][0])) * r2.xxx + r3.xyz;
  r2.xyz = (float3((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[3][2])) * r2.zzz + r3.xyz;
  o6.xyw = (float3((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[3][3])) * r2.www + r2.xyz;
  r1.zw = (uint2)r1.zw;
  o6.z = -r1.w * 0.200000003 + 0.899999976;
  if (r0.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r1.w = 1 + -1;
    r0.w = min((int)r1.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(52/4);
  } else {
    r0.w = 0;
  }
  o7.x = 1 + -r0.w;
  r0.w = min(4, ((float4(0,0,0,0)).x));
  r0.w = (int)r0.w;
  r1.w = cmp(0 < (int)r0.w);
  if (r1.w != 0) {
    r2.xyz = (float3(_AmbientLights[0].x,_AmbientLights[0].y,_AmbientLights[0].z)) + -r0.xyz;
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = max(1.17549435e-38, r1.w);
    r2.w = rsqrt(r1.w);
    r2.xyz = r2.xyz * r2.www;
    r3.y = (_AmbientLights[2].x) * r1.w;
    r2.w = cmp(-0.5 < (_AmbientLights[2].y));
    r4.x = 1 / r1.w;
    r4.y = r3.y * r3.y;
    r3.x = 1;
    r3.xy = r2.ww ? r4.xy : r3.xy;
    r1.w = cmp((_AmbientLights[2].y) < -1.5);
    r2.w = cmp(r3.y >= 1);
    r2.w = r2.w ? 1.000000 : 0;
    r1.w = r1.w ? r2.w : r3.y;
    r1.w = saturate(1 + -r1.w);
    r1.w = r1.w * r1.w;
    r1.w = r3.x * r1.w;
    r2.x = dot((float3(_AmbientLights[1].x,_AmbientLights[1].y,_AmbientLights[1].z)), r2.xyz);
    r2.x = saturate(r2.x * (_AmbientLights[2].z) + (_AmbientLights[2].w));
    r2.x = r2.x * r2.x;
    r1.w = r2.x * r1.w;
    r1.w = ((0.0)) * r1.w;
    r2.xyz = (float3(_AmbientLights[3].x,_AmbientLights[3].y,_AmbientLights[3].z)) * r1.www;
    r1.w = cmp(1 < (int)r0.w);
    if (r1.w != 0) {
      r3.xyz = (float3(_AmbientLights[4].x,_AmbientLights[4].y,_AmbientLights[4].z)) + -r0.xyz;
      r1.w = dot(r3.xyz, r3.xyz);
      r1.w = max(1.17549435e-38, r1.w);
      r2.w = rsqrt(r1.w);
      r3.xyz = r3.xyz * r2.www;
      r4.y = (_AmbientLights[6].x) * r1.w;
      r2.w = cmp(-0.5 < (_AmbientLights[6].y));
      r5.x = 1 / r1.w;
      r5.y = r4.y * r4.y;
      r4.x = 1;
      r4.xy = r2.ww ? r5.xy : r4.xy;
      r1.w = cmp((_AmbientLights[6].y) < -1.5);
      r2.w = cmp(r4.y >= 1);
      r2.w = r2.w ? 1.000000 : 0;
      r1.w = r1.w ? r2.w : r4.y;
      r1.w = saturate(1 + -r1.w);
      r1.w = r1.w * r1.w;
      r1.w = r4.x * r1.w;
      r2.w = dot((float3(_AmbientLights[5].x,_AmbientLights[5].y,_AmbientLights[5].z)), r3.xyz);
      r2.w = saturate(r2.w * (_AmbientLights[6].z) + (_AmbientLights[6].w));
      r2.w = r2.w * r2.w;
      r1.w = r2.w * r1.w;
      r1.w = ((0.0)) * r1.w;
      r3.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r1.www + r2.xyz;
      r1.w = cmp(2 < (int)r0.w);
      if (r1.w != 0) {
        r4.xyz = (float3(_AmbientLights[8].x,_AmbientLights[8].y,_AmbientLights[8].z)) + -r0.xyz;
        r1.w = dot(r4.xyz, r4.xyz);
        r1.w = max(1.17549435e-38, r1.w);
        r2.w = rsqrt(r1.w);
        r4.xyz = r4.xyz * r2.www;
        r5.y = (_AmbientLights[10].x) * r1.w;
        r2.w = cmp(-0.5 < (_AmbientLights[10].y));
        r6.x = 1 / r1.w;
        r6.y = r5.y * r5.y;
        r5.x = 1;
        r5.xy = r2.ww ? r6.xy : r5.xy;
        r1.w = cmp((_AmbientLights[10].y) < -1.5);
        r2.w = cmp(r5.y >= 1);
        r2.w = r2.w ? 1.000000 : 0;
        r1.w = r1.w ? r2.w : r5.y;
        r1.w = saturate(1 + -r1.w);
        r1.w = r1.w * r1.w;
        r1.w = r5.x * r1.w;
        r2.w = dot((float3(_AmbientLights[9].x,_AmbientLights[9].y,_AmbientLights[9].z)), r4.xyz);
        r2.w = saturate(r2.w * (_AmbientLights[10].z) + (_AmbientLights[10].w));
        r2.w = r2.w * r2.w;
        r1.w = r2.w * r1.w;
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
          o8.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r0.www + r4.xyz;
        } else {
          o8.xyz = r4.xyz;
        }
      } else {
        o8.xyz = r3.xyz;
      }
    } else {
      o8.xyz = r2.xyz;
    }
  } else {
    o8.xyz = float3(0,0,0);
  }
  o0.xy = v4.xy;
  o0.z = r1.x;
  o1.xy = v6.xy;
  o1.zw = v7.xy;
  o7.yz = r1.zy;
  o7.w = v3.w;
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

float4 _CascadeShadowSplitSpheres0;
float4 _CascadeShadowSplitSpheres1;
float4 _CascadeShadowSplitSpheres2;
float4 _CascadeShadowSplitSpheres3;
float4 _CascadeShadowSplitSphereRadii;
float4 _MainLightShadowParamsNew;
float4 _MainLightShadowmapSize;
float4x4 _MainLightWorldToShadow[5];


float4 _HeadMatrixWS2OS0;
float4 _HeadMatrixWS2OS1;
float4 _HeadMatrixWS2OS2;
float4 _PerObjectShadowData;
float4 _PerObjectShadowResolve_ST;
float4 _PerObjectShadowOffsetWS;
float4 _EntityInfo;
float4x4 _PerObjectShadowUvMatrix;
float4 _OverrideColor;

float4 _Color;
float4 _ShallowColor;
float4 _ShallowColor2;
float4 _ShallowColor3;
float4 _ShadowColor;
float4 _ShadowColor2;
float4 _ShadowColor3;
float4 _OutlineColor;
float4 _OutlineColor2;
float4 _OutlineColor3;
float _ShadowColorFadeByZ;
float _ReceiveShadows;
float _AlbedoSmoothness;
float _AlbedoSmoothness2;
float _AlbedoSmoothness3;
float _ShadowNormalBias;
float _UseOverlayTex;
float _OverlayTexScale;
float _NoseLineHoriDisp;
float _NoseLineLkDnDisp;
float _MarkAsIgnisFatuusMask;
float _MarkAsGhostMask;
float _MarkAsVfxMask;
float _Override;
float _PerObjectShadowIntensity;
float _PerObjectShadowIntensity2;
float _PerObjectShadowIntensity3;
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
  float4 v2 : TEXCOORD2,
  float4 v3 : TEXCOORD3,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  float4 v9 : SV_POSITION0,
  uint v10 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp(0.5 < (unity_MotionVectorsParams.y));
  r0.yz = v5.xy / v5.ww;
  r1.xy = v6.xy / v6.ww;
  r1.xy = -r1.xy + r0.yz;
  r0.yz = float2(0.5,-0.5) * r1.xy;
  r0.yz = sqrt(abs(r0.yz));
  r1.z = -r1.y;
  r1.yw = cmp(float2(0,0) < r1.xz);
  r1.xz = cmp(r1.xz < float2(0,0));
  r1.xy = (int2)-r1.yw + (int2)r1.xz;
  r1.xy = (int2)r1.xy;
  r0.yz = r1.xy * r0.yz;
  r0.yz = r0.yz * float2(0.5,0.5) + float2(0.498039216,0.498039216);
  o2.xy = r0.xx ? r0.yz : float2(0.497999996,0.497999996);
  r0.x = cmp((_EntityInfo.x) == 1.000000);
  r0.yz = cmp(float2(0,0) != (float2(_MarkAsGhostMask,_MarkAsIgnisFatuusMask)));
  r0.w = cmp(0 != (_MarkAsVfxMask));
  bitmask.x = ((~(-1 << 1)) << 2) & 0xffffffff;  r0.x = (((uint)r0.x << 2) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  bitmask.w = ((~(-1 << 1)) << 3) & 0xffffffff;  r0.w = (((uint)r0.w << 3) & bitmask.w) | ((uint)0 & ~bitmask.w);
  r0.x = (int)r0.w + (int)r0.x;
  r0.x = (int)r0.x + (int)r0.z;
  bitmask.x = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.x = (((uint)r0.y << 0) & bitmask.x) | ((uint)r0.x & ~bitmask.x);
  r0.x = (uint)r0.x;
  o2.z = 0.00392156886 * r0.x;
  r0.y = abs(v0.w);
  r1.xyzw = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.xy, ((0.0))).xyzw;
  r2.xyz = (float3(_Color.x,_Color.y,_Color.z)) * r1.xyz;
  r3.xyz = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.zy, ((0.0))).xyw;
  r3.xyz = saturate(r3.xyz);
  r0.z = cmp(0.5 < v7.y);
  r0.x = r0.z ? r3.x : v7.z;
  r0.w = cmp(0.400000006 < r3.y);
  r2.w = cmp(r3.y < 0.949999988);
  r0.w = r0.w ? r2.w : 0;
  r3.xw = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v0.xy, ((0.0))).yz;
  r3.xw = saturate(r3.xw);
  r0.w = r0.w ? r3.y : r3.x;
  r0.z = r0.z ? r3.z : 1;
  r2.w = dot(v2.xyz, v2.xyz);
  r2.w = rsqrt(r2.w);
  r3.xyz = v2.xyz * r2.www;
  r2.w = cmp(0.850000024 < v6.z);
  r4.x = cmp(v7.w < 0.5);
  r2.w = r2.w ? r4.x : 0;
  r4.x = r2.w ? 0.000000 : 0;
  r4.y = cmp(0.5 < (_UseOverlayTex));
  r4.zw = (float2(_OverlayTexScale,_OverlayTexScale)) * v0.xy;
  r5.xyz = lerp(float3(0.5,0.5,0.5),_CharacterOverlayTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r4.zw, ((0.0))).xyz,RecoveredOverlayStrength);
  r1.xyz = r1.xyz * (float3(_Color.x,_Color.y,_Color.z)) + r5.xyz;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = r4.yyy ? r1.xyz : r2.xyz;
  r2.xy = cmp(v6.zz < float2(0.600000024,0.800000012));
  r2.z = r2.y ? (_AlbedoSmoothness2) : (_AlbedoSmoothness);
  r2.z = r2.x ? (_AlbedoSmoothness3) : r2.z;
  r4.y = dot(v3.xyz, v3.xyz);
  r4.y = max(1.17549435e-38, r4.y);
  r4.y = rsqrt(r4.y);
  r4.yzw = v3.xyz * r4.yyy;
  r5.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -v4.xyz;
  r5.w = dot(r5.xyz, r5.xyz);
  r6.x = sqrt(r5.w);
  r6.y = trunc(v6.z);
  r6.yz = cmp(r6.yy < float2(0.600000024,0.800000012));
  r7.xyz = r6.zzz ? (float3(_OutlineColor2.x,_OutlineColor2.y,_OutlineColor2.z)) : (float3(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z));
  r6.yzw = r6.yyy ? (float3(_OutlineColor3.x,_OutlineColor3.y,_OutlineColor3.z)) : r7.xyz;
  r7.x = cmp(r1.y >= r1.z);
  r7.x = r7.x ? 1.000000 : 0;
  r8.xy = r1.zy;
  r8.zw = float2(-1,0.666666687);
  r9.xy = -r8.xy + r1.yz;
  r9.zw = float2(1,-1);
  r7.xyzw = r7.xxxx * r9.xyzw + r8.xyzw;
  r8.x = cmp(r1.x >= r7.x);
  r8.x = r8.x ? 1.000000 : 0;
  r9.xyz = r7.xyw;
  r9.w = r1.x;
  r7.xyw = r9.wyx;
  r7.xyzw = r7.xyzw + -r9.xyzw;
  r7.xyzw = r8.xxxx * r7.xyzw + r9.xyzw;
  r8.x = min(r7.w, r7.y);
  r8.x = -r8.x + r7.x;
  r7.y = r7.w + -r7.y;
  r7.w = r8.x * 6 + 9.99999975e-05;
  r7.y = r7.y / r7.w;
  r7.y = r7.z + r7.y;
  r7.z = 9.99999975e-05 + r7.x;
  r7.z = r8.x / r7.z;
  r7.w = r7.x + -r7.z;
  r7.w = 1 + r7.w;
  r7.w = r7.w * -0.200000003 + 0.800000012;
  r7.x = r7.w * r7.x;
  r8.xyz = float3(1,0.666666687,0.333333343) + abs(r7.yyy);
  r8.xyz = frac(r8.xyz);
  r8.xyz = r8.xyz * float3(6,6,6) + float3(-3,-3,-3);
  r8.xyz = saturate(float3(-1,-1,-1) + abs(r8.xyz));
  r8.xyz = float3(-1,-1,-1) + r8.xyz;
  r7.yzw = r7.zzz * r8.xyz + float3(1,1,1);
  r7.xyz = r7.xxx * r7.yzw;
  r8.xyz = r7.xyz * r6.yzw;
  r6.yzw = -r6.yzw * r7.xyz + float3(1,1,1);
  r6.yzw = r1.www * r6.yzw + r8.xyz;
  r7.x = dot((float3(_HeadMatrixWS2OS0.x,_HeadMatrixWS2OS0.y,_HeadMatrixWS2OS0.z)), r4.yzw);
  r7.y = dot((float3(_HeadMatrixWS2OS1.x,_HeadMatrixWS2OS1.y,_HeadMatrixWS2OS1.z)), r4.yzw);
  r7.x = 0.850000024 + r7.x;
  r7.x = saturate(1.33333337 * r7.x);
  r7.z = (_NoseLineHoriDisp) + -(_NoseLineLkDnDisp);
  r7.x = r7.x * r7.z + (_NoseLineLkDnDisp);
  r7.x = r7.y + -r7.x;
  r7.x = saturate(50 * r7.x);
  r1.w = r7.x + -r1.w;
  r1.w = cmp(r1.w >= 0);
  r1.w = r1.w ? 1.000000 : 0;
  r6.yzw = float3(-1,-1,-1) + r6.yzw;
  r6.yzw = r1.www * r6.yzw + float3(1,1,1);
  r7.xyz = r6.yzw * r1.xyz;
  r1.w = cmp(0 < 1);
  if (r1.w != 0) {
    r7.w = (int)((float4(0,0,0,0)).z);
    r8.x = 1 + -1;
    r7.w = min((int)r8.x, (int)r7.w);
    r7.w = max(0, (int)r7.w);
    r8.x = RecoveredEntityValue(0/4);
    r8.y = RecoveredEntityValue(0/4+1);
    r8.z = RecoveredEntityValue(0/4+2);
    r8.w = RecoveredEntityValue(0/4+3);
    r9.x = RecoveredEntityValue(16/4);
    r9.y = RecoveredEntityValue(16/4+1);
    r9.z = RecoveredEntityValue(16/4+2);
    r9.w = RecoveredEntityValue(16/4+3);
    r10.y = RecoveredEntityValue(32/4);
    r10.x = r9.w;
  } else {
    r10.xy = float2(0,0);
    r8.xyzw = float4(0,0,0,0);
    r9.xyz = float3(0,0,0);
  }
  r9.xyz = -v4.xyz + r9.xyz;
  r7.w = dot(r9.xyz, r9.xyz);
  r7.w = max(1.17549435e-38, r7.w);
  r9.w = rsqrt(r7.w);
  r8.w = r8.w * r8.w;
  r7.w = r7.w / r8.w;
  r7.w = 1 + -r7.w;
  r7.w = max(0, r7.w);
  r8.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r8.xyz;
  r8.xyz = r7.www * r8.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r8.w = -1 + r7.w;
  r7.w = r7.w * r8.w + 1;
  r8.w = cmp(0.5 < ((0.0)));
  if (r8.w != 0) {
    r8.w = cmp(0.99000001 < r0.z);
    r10.z = cmp(((0.0)) < 0.5);
    r8.w = r8.w ? r10.z : 0;
    if (r8.w == 0) {
      r8.w = r2.y ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
      r8.w = r2.x ? (_PerObjectShadowIntensity3) : r8.w;
      r11.xyz = r3.xyz * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + v4.xyz;
      r11.xyz = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r11.xyz;
      r12.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r11.yyy;
      r11.xyw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r11.xxx + r12.xyz;
      r11.xyz = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r11.zzz + r11.xyw;
      r11.xyz = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r11.xyz;
      r10.zw = r11.xy * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
      r11.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r10.zw;
      r11.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xy, r11.z).x;
      r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r10.zwzw;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
      r11.x = r11.x + r11.y;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
      r11.x = r11.x + r11.y;
      r11.yw = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r10.zw;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.yw, r11.z).x;
      r11.x = r11.x + r11.y;
      r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r10.zwzw;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
      r11.x = r11.x + r11.y;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
      r11.x = r11.x + r11.y;
      r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r10.zwzw;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
      r11.x = r11.x + r11.y;
      r11.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
      r11.x = r11.x + r11.y;
      r10.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r10.zw, r11.z).x;
      r10.z = r11.x + r10.z;
      r8.w = r8.w + -r0.z;
      r8.w = max(((0.0)), r8.w);
      r10.z = r10.z * 0.111100003 + -1;
      r8.w = r8.w * r10.z + 1;
    } else {
      r8.w = 1;
    }
    r8.w = -1 + r8.w;
    r8.w = (_PerObjectShadowData.x) * r8.w;
    r11.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + v4.xyz;
    r12.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + v4.xyz;
    r13.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + v4.xyz;
    r14.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + v4.xyz;
    r11.x = dot(r11.xyz, r11.xyz);
    r11.y = dot(r12.xyz, r12.xyz);
    r11.z = dot(r13.xyz, r13.xyz);
    r11.w = dot(r14.xyz, r14.xyz);
    r11.xyzw = cmp(r11.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r12.xyzw = r11.xyzw ? float4(1,1,1,1) : 0;
    r11.xyz = r11.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r11.xyz = r12.yzw + r11.xyz;
    r12.yzw = max(float3(0,0,0), r11.xyz);
    r10.z = dot(r12.xyzw, float4(4,3,2,1));
    r11.z = 4 + -r10.z;
    r10.z = (uint)r11.z;
    r10.z = (uint)r10.z << 2;
    r12.xyz = RecoveredCB2((int)(r10.z+1)).xyz * v4.yyy;
    r12.xyz = RecoveredCB2((int)(r10.z+0)).xyz * v4.xxx + r12.xyz;
    r12.xyz = RecoveredCB2((int)(r10.z+2)).xyz * v4.zzz + r12.xyz;
    r12.xyz = RecoveredCB2((int)(r10.z+3)).xyz + r12.xyz;
    r10.zw = float2(1024,1024) * r12.xy;
    r10.zw = frac(r10.zw);
    r10.z = dot(r10.zw, float2(12.9898005,78.2330017));
    r10.z = sin(r10.z);
    r10.z = 43758.5469 * r10.z;
    r10.z = frac(r10.z);
    sincos(r10.z, r13.x, r14.x);
    r15.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r13.xz = r13.xx;
    r13.yw = r14.xx;
    r13.xyzw = r13.xyzw * r15.xyzw;
    r14.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r13.xyzw;
    r10.zw = r14.xz + r14.yw;
    r11.xy = r10.zw + r12.xy;
    r10.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r14.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r14.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r13.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r13.xyzw;
    r13.xy = r13.xz + r13.yw;
    r11.xy = r13.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.z = r10.z + r10.w;
    r10.z = (_MainLightShadowParamsNew.x) * r10.z;
    r10.w = 1 + -(_MainLightShadowParamsNew.x);
    r10.z = r10.z * 0.0908999965 + r10.w;
    r10.w = cmp(0 >= r12.z);
    r11.x = cmp(r12.z >= 1);
    r10.w = (int)r10.w | (int)r11.x;
    r10.z = r10.w ? 1 : r10.z;
    r10.w = 1 + -r10.x;
    r10.x = (_EntityInfo.y) * r10.w + r10.x;
    r10.x = r10.z * r10.x;
    r10.y = saturate(r10.y * 2 + -1);
    r10.z = ((float4(_MainLightColor.rgb,1)).w) * r10.y;
    r10.w = cmp(0.5 < (_PerObjectShadowData.x));
    r8.w = r10.y * r8.w + 1;
    r8.w = min(1, r8.w);
    r8.w = r10.w ? r8.w : 1;
    r8.w = r8.w * r10.x;
    r10.x = 1 + -(_ReceiveShadows);
    r10.x = r8.w * (_ReceiveShadows) + r10.x;
    r10.y = (_ReceiveShadows) * r10.z;
    r10.z = -r10.z * (_ReceiveShadows) + 1;
    r8.w = r8.w * r10.y + r10.z;
  } else {
    r10.x = 1;
    r8.w = 1;
  }
  r10.y = saturate(2.5 * ((float4(0,0,0,0)).w));
  r10.z = 1 + -r10.y;
  r8.w = r10.z * r8.w + r10.y;
  r8.xyz = float3(-0.800000012,-0.800000012,-0.800000012) + r8.xyz;
  r8.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r8.xyz + float3(0.800000012,0.800000012,0.800000012);
  r5.w = rsqrt(r5.w);
  r5.xyz = r5.xyz * r5.www;
  r9.xyz = r9.xyz * r9.www + -r5.xyz;
  r5.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r9.xyz + r5.xyz;
  r5.w = cmp(((float4(0,0,0,0)).w) != 0.000000);
  r9.x = dot((float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)), v4.xyz);
  r9.x = saturate(-((float4(0,0,0,0)).w) + r9.x);
  r9.yzw = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) * r8.xyz;
  r10.yzw = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r8.xyz;
  r10.yzw = -r8.xyz * (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r10.yzw;
  r9.yzw = (float3((float4(1,1,1,0)).w,(float4(1,1,1,0)).w,(float4(1,1,1,0)).w)) * r10.yzw + r9.yzw;
  r9.yzw = r9.yzw + -r8.xyz;
  r9.xyz = r9.xxx * r9.yzw + r8.xyz;
  r8.xyz = r5.www ? r9.xyz : r8.xyz;
  r5.w = -0.5 + r0.w;
  r5.w = saturate(2.5 * r5.w);
  r9.x = 0.0250000004 + -r2.z;
  r5.w = r5.w * r9.x + r2.z;
  r9.x = cmp(0.949999988 >= r0.w);
  r9.x = r9.x ? 1.000000 : 0;
  r5.w = r9.x * r5.w;
  r0.w = cmp(r0.w >= 0.400000006);
  r0.w = r0.w ? 1.000000 : 0;
  r0.w = r5.w * r0.w;
  r0.w = max(9.99999975e-06, r0.w);
  r9.yw = rcp(r0.ww);
  r5.w = cmp(0.5 < ((1.0)));
  r0.xy = r5.ww ? float2(0,1) : r0.xy;
  r0.x = r0.x * 1.20000005 + -0.600000024;
  r5.w = r0.w * 4 + 1;
  r0.x = r0.x / r5.w;
  r11.x = 0.600000024 + r0.x;
  r11.y = r11.x + -r0.w;
  r11.z = -r0.w * 2 + r11.x;
  r12.xyzw = -r11.xyyz + r0.yyyy;
  r9.xz = -r9.ww;
  r9.xyzw = saturate(r12.xyzw * r9.xyzw);
  r11.w = -0.125 + r11.z;
  r0.xy = -r11.zw + r0.yy;
  r11.zw = saturate(float2(-8,8) * r0.xy);
  r0.x = r10.x + -r8.w;
  r0.x = (_EntityInfo.y) * r0.x + r8.w;
  r0.y = saturate(r0.x * -2 + 1);
  if (r1.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r5.w = 1 + -1;
    r0.w = min((int)r5.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(32/4);
  } else {
    r0.w = 0;
  }
  r0.y = r0.y * r0.w;
  r11.x = min(r9.x, r9.w);
  r11.y = min(r11.w, r9.z);
  if (r1.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r5.w = 1 + -1;
    r0.w = min((int)r5.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(52/4);
  } else {
    r0.w = 0;
  }
  r5.w = r0.y * r0.w;
  r9.x = -r9.y * r5.w + r9.y;
  if (r1.w != 0) {
    r9.z = (int)((float4(0,0,0,0)).z);
    r9.w = 1 + -1;
    r9.z = min((int)r9.z, (int)r9.w);
    r9.z = max(0, (int)r9.z);
    r9.z = RecoveredEntityValue(52/4);
  } else {
    r9.z = 0;
  }
  r0.y = -r0.y * r0.w + r9.z;
  r0.w = cmp(0.5 < (_EntityInfo.y));
  r9.z = -1 + r0.y;
  r9.z = ((float4(_MainLightColor.rgb,1)).w) * r9.z + 1;
  r0.y = r0.w ? r9.z : r0.y;
  r10.xyz = r11.xyz * r0.yyy;
  if (r1.w != 0) {
    r0.y = (int)((float4(0,0,0,0)).z);
    r9.z = 1 + -1;
    r0.y = min((int)r9.z, (int)r0.y);
    r0.y = max(0, (int)r0.y);
    r0.y = RecoveredEntityValue(28/4);
  } else {
    r0.y = 0;
  }
  r11.xyz = -r10.xyz * r0.yyy + r11.xyz;
  r9.z = r11.x + r11.y;
  r9.z = r9.z + r11.z;
  r5.w = r9.y * r5.w + r9.z;
  r9.y = -r9.x * v7.x + r9.x;
  r2.z = max(9.99999975e-06, r2.z);
  r9.z = rcp(r2.z);
  r9.w = dot(r3.xyz, r5.xyz);
  r10.w = 1 + r9.w;
  r11.x = 3 * r5.y;
  r11.x = min(1, r11.x);
  r11.x = -r11.x * 0.5 + r3.y;
  r11.x = saturate(1.5 + r11.x);
  r11.xyz = r10.www * r11.xxx + float3(-1,-0.666700006,-1.33329999);
  r12.x = 3 * r11.x;
  r13.xy = float2(1.5,4.5) * r2.zz;
  r12.yz = r11.xx * float2(3,3) + -r13.xy;
  r12.xyz = float3(3,1,-1) + r12.xyz;
  r2.z = -r2.z * 3 + 2;
  r12.xyw = r12.xyz / r2.zzz;
  r13.xyz = float3(1,1,1) + -r12.xyw;
  r11.xyz = r9.zzz * r11.yzz + float3(0.5,0.5,-0.5);
  r14.xyz = float3(1,1,1) + -r11.xyz;
  r15.yw = min(r14.xy, r12.xy);
  r12.xz = min(r13.yz, r11.xz);
  r15.x = r13.x;
  r15.z = r12.x;
  r15.xyz = saturate(r15.xyz);
  r12.y = saturate(min(r14.z, r11.y));
  r12.x = saturate(r15.w);
  r12.zw = saturate(r12.zw);
  r11.xyzw = r0.xxxx * float4(2,2,-2,-2) + float4(0,-1,1,2);
  r11.x = saturate(min(r11.x, r11.w));
  r11.yz = saturate(r11.yz);
  if (r0.w != 0) {
    if (r1.w != 0) {
      r0.x = (int)((float4(0,0,0,0)).z);
      r0.w = 1 + -1;
      r0.x = min((int)r0.x, (int)r0.w);
      r0.x = max(0, (int)r0.x);
      r0.x = RecoveredEntityValue(32/4);
    } else {
      r0.x = 0;
    }
    r0.x = ((float4(_MainLightColor.rgb,1)).w) * r0.x;
    r13.y = r11.x * r0.x;
    r13.xw = -r11.zx * r0.xx + r11.zx;
    r0.w = r13.x + r13.w;
    r13.z = r11.y + r0.w;
    if (r1.w != 0) {
      r0.w = (int)((float4(0,0,0,0)).z);
      r2.z = 1 + -1;
      r0.w = min((int)r2.z, (int)r0.w);
      r0.w = max(0, (int)r0.w);
      r0.w = RecoveredEntityValue(28/4);
    } else {
      r0.w = 0;
    }
    r11.xy = r13.yz * r0.ww;
    r13.xy = -r13.yz * r0.ww + r13.yz;
    r0.w = r13.x + r13.y;
    r11.z = r11.z * r0.x + r0.w;
  } else {
    if (r1.w != 0) {
      r0.x = (int)((float4(0,0,0,0)).z);
      r0.w = 1 + -1;
      r0.x = min((int)r0.x, (int)r0.w);
      r0.x = max(0, (int)r0.x);
      r0.x = RecoveredEntityValue(32/4);
    } else {
      r0.x = 0;
    }
    r11.xz = r11.xz * r0.xx;
  }
  r0.x = 1 + -r15.x;
  r0.x = r0.x + -r15.y;
  r0.x = r0.x + -r15.z;
  r0.x = r11.z * r0.x + r15.z;
  r0.w = r11.x + r11.y;
  r11.zw = r12.xy * r0.ww;
  r0.w = r12.z + r12.w;
  r0.w = r0.w * r11.x + r11.w;
  r11.xy = r12.zw * r11.yy;
  r2.z = v7.x * r15.x;
  r9.z = -r15.x * v7.x + r15.x;
  r9.z = r15.y + r9.z;
  r10.x = r10.x * r0.y + -r0.w;
  r0.w = r0.z * r10.x + r0.w;
  r10.xy = r10.yz * r0.yy + -r11.xy;
  r10.xy = r0.zz * r10.xy + r11.xy;
  r0.y = r9.x * v7.x + -r2.z;
  r0.y = r0.z * r0.y + r2.z;
  r2.z = r9.y + -r9.z;
  r2.z = r0.z * r2.z + r9.z;
  r5.w = r5.w + -r0.x;
  r0.x = r0.z * r5.w + r0.x;
  r0.z = r0.z * -r11.z + r11.z;
  r9.xyz = r2.yyy ? (float3(_ShallowColor2.x,_ShallowColor2.y,_ShallowColor2.z)) : (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z));
  r9.xyz = r2.xxx ? (float3(_ShallowColor3.x,_ShallowColor3.y,_ShallowColor3.z)) : r9.xyz;
  r11.xyz = r2.yyy ? (float3(_ShadowColor2.x,_ShadowColor2.y,_ShadowColor2.z)) : (float3(_ShadowColor.x,_ShadowColor.y,_ShadowColor.z));
  r11.xyz = r2.xxx ? (float3(_ShadowColor3.x,_ShadowColor3.y,_ShadowColor3.z)) : r11.xyz;
  r12.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r13.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r14.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r15.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r16.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r17.xyz = r2.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r2.x = 0.437249988 * r6.x;
  r2.x = min(1, r2.x);
  r18.x = r2.x * ((float4(0,0,0,0)).w) + -r2.x;
  r18.y = -r2.x * ((float4(0,0,0,0)).w) + r2.x;
  r2.xy = float2(1,-1) + r18.xy;
  r2.xy = (float2(_ShadowColorFadeByZ,_ShadowColorFadeByZ)) * r2.xy + float2(0,1);
  r9.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r9.xyz;
  r5.w = r9.x + r9.y;
  r5.w = r5.w + r9.z;
  r5.w = 0.333330005 * r5.w;
  r18.xyz = saturate(r9.xyz / r5.www);
  r9.xyz = r9.xyz * r2.yyy;
  r9.xyz = r18.xyz * r2.xxx + r9.xyz;
  r11.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r11.xyz;
  r5.w = r11.x + r11.y;
  r5.w = r5.w + r11.z;
  r5.w = 0.333330005 * r5.w;
  r18.xyz = saturate(r11.xyz / r5.www);
  r11.xyz = r11.xyz * r2.yyy;
  r11.xyz = r18.xyz * r2.xxx + r11.xyz;
  r12.xyz = r9.xyz * r12.xyz;
  r9.xyz = r9.xyz * r13.xyz;
  r13.xyz = r11.xyz * r14.xyz;
  r11.xyz = r11.xyz * r17.xyz;
  r2.x = max(r8.x, r8.y);
  r2.x = max(r2.x, r8.z);
  r2.y = cmp(r2.x == 0.000000);
  r5.w = max(0.00999999978, r2.x);
  r5.w = rcp(r5.w);
  r2.y = r2.y ? 0 : r5.w;
  if (r1.w != 0) {
    r5.w = (int)((float4(0,0,0,0)).z);
    r6.x = 1 + -1;
    r5.w = min((int)r6.x, (int)r5.w);
    r5.w = max(0, (int)r5.w);
    r5.w = RecoveredEntityValue(32/4);
  } else {
    r5.w = 0;
  }
  r6.x = 1 + -r7.w;
  r5.w = r5.w * r6.x + r7.w;
  r14.xyz = r8.xyz * r5.www;
  r2.x = cmp(1 < r2.x);
  r2.x = r2.x ? r2.y : 1;
  r17.xyz = r14.xyz * r2.xxx;
  r2.xyz = r13.xyz * r2.zzz;
  r2.xyz = r11.xyz * r0.yyy + r2.xyz;
  r2.xyz = r9.xyz * r0.xxx + r2.xyz;
  r0.xyz = r12.xyz * r0.zzz + r2.xyz;
  r2.xyz = r15.xyz * r10.xxx;
  r2.xyz = r16.xyz * r0.www + r2.xyz;
  r2.xyz = r2.xyz + r10.yyy;
  r2.xyz = r14.xyz * r2.xyz;
  r0.xyz = r17.xyz * r0.xyz + r2.xyz;
  r0.xyz = r0.xyz + -r8.xyz;
  r0.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r0.xyz + r8.xyz;
  r2.x = dot((float3(_HeadMatrixWS2OS1.x,_HeadMatrixWS2OS1.y,_HeadMatrixWS2OS1.z)), r5.xyz);
  r2.y = dot((float3(_HeadMatrixWS2OS2.x,_HeadMatrixWS2OS2.y,_HeadMatrixWS2OS2.z)), r5.xyz);
  r0.w = dot(r2.xy, r2.xy);
  r0.w = rsqrt(r0.w);
  r2.x = r2.x * r0.w;
  r2.yz = r2.yy * r0.ww + float2(0.800000012,-0.800000012);
  r2.yz = saturate(float2(3.33333325,-5.00000048) * r2.yz);
  r0.w = cmp(0 < r2.x);
  r2.x = min(r2.y, r2.z);
  r0.w = r0.w ? r2.x : 0;
  r2.x = max(r0.x, r0.y);
  r2.x = max(r2.x, r0.z);
  r2.x = r8.w * r2.x;
  r2.x = saturate(r2.x * 0.399999976 + 0.600000024);
  r8.xyz = (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z)) * r3.www;
  r2.y = dot((float3(_HeadMatrixWS2OS2.x,_HeadMatrixWS2OS2.y,_HeadMatrixWS2OS2.z)), r4.yzw);
  r2.y = -1.20000005 + abs(r2.y);
  r2.y = saturate(-0.909090877 * r2.y);
  r0.w = r2.y * r0.w;
  r2.xyz = r8.xyz * r2.xxx;
  r0.xyz = r0.www * r2.xyz + r0.xyz;
  r0.w = dot(r7.xyz, float3(0.289999992,0.600000024,0.109999999));
  r0.w = r0.w * 0.287499994 + 1.4375;
  r2.x = dot(r5.xyz, v2.xyz);
  r2.y = r2.x + -r9.w;
  r2.y = saturate(-r2.y * 3 + 1);
  r2.z = r2.y + r2.y;
  r2.y = sqrt(r2.y);
  r2.y = r2.z * r2.y;
  r2.y = min(1, r2.y);
  r2.z = r9.w * 0.5 + 0.5;
  r9.w = saturate(r9.w);
  r2.y = r2.z * r2.y + -r9.w;
  r2.y = r2.y * 0.5 + r9.w;
  r2.x = saturate(r2.x);
  r2.z = max(r7.y, r7.z);
  r2.z = max(r7.x, r2.z);
  r3.w = cmp(1 < r2.z);
  r4.yzw = r7.xyz / r2.zzz;
  r4.yzw = r3.www ? r4.yzw : r7.xyz;
  r2.z = 1 + -r0.w;
  r0.w = r2.y * r2.z + r0.w;
  r4.yzw = log2(r4.yzw);
  r4.yzw = r4.yzw * r0.www;
  r4.yzw = exp2(r4.yzw);
  r1.xyz = -r1.xyz * r6.yzw + r4.yzw;
  r1.xyz = r1.xyz * float3(0.5,0.5,0.5) + r7.xyz;
  r4.yzw = r4.yzw + -r1.xyz;
  r1.xyz = r2.xxx * r4.yzw + r1.xyz;
  r1.xyz = r2.www ? r7.xyz : r1.xyz;
  r2.xyz = float3(0.959999979,0.959999979,0.959999979) * r1.xyz;
  r4.yzw = (float3((float4(RecoveredAmbient.rgb,0)).x,(float4(RecoveredAmbient.rgb,0)).y,(float4(RecoveredAmbient.rgb,0)).z)) + r0.xyz;
  r4.yzw = v8.xyz + r4.yzw;
  r0.w = dot(r4.yzw, float3(0.212672904,0.715152204,0.0721750036));
  r2.w = ((float4(1,10,0,0)).y) + -((float4(1,10,0,0)).x);
  r3.w = 1 / r2.w;
  r4.y = -((float4(1,10,0,0)).x) * r3.w + 1;
  r3.w = r0.w * r3.w + r4.y;
  r3.w = rcp(r3.w);
  r2.w = -r2.w * r3.w + ((float4(1,10,0,0)).y);
  r3.w = cmp(r0.w < ((float4(1,10,0,0)).x));
  r2.w = r3.w ? r0.w : r2.w;
  r0.w = 9.99999975e-05 + r0.w;
  r0.w = r2.w / r0.w;
  r0.xyz = r0.xyz * r0.www;
  r4.yzw = v8.xyz * r0.www;
  r4.yzw = r4.yzw * r2.xyz;
  r0.xyz = r2.xyz * r0.xyz + r4.yzw;
  if (r1.w != 0) {
    r1.w = (int)((float4(0,0,0,0)).z);
    r2.x = 1 + -1;
    r1.w = min((int)r2.x, (int)r1.w);
    r1.w = max(0, (int)r1.w);
    r2.x = RecoveredEntityValue(96/4);
    r2.y = RecoveredEntityValue(96/4+1);
    r2.z = RecoveredEntityValue(96/4+2);
    r4.y = RecoveredEntityValue(112/4);
    r4.z = RecoveredEntityValue(112/4+1);
    r4.w = RecoveredEntityValue(112/4+2);
  } else {
    r2.xyz = float3(0,0,0);
    r4.yzw = float3(0,0,0);
  }
  r1.w = cmp(0.5 < ((0.0)));
  r2.xyz = r4.xxx ? r2.xyz : r4.yzw;
  r2.xyz = r1.www ? float3(0.0500000007,0.0500000007,0.0500000007) : r2.xyz;
  r1.xyz = r1.xyz * r0.www;
  r0.xyz = r2.xyz * r1.xyz + r0.xyz;
  r0.w = ((float4(1,1,0,0)).y) * -0.5 + 0.5;
  r0.w = max(0, r0.w);
  r0.w = ((float4(1,1,0,0)).y) * r0.w;
  r1.x = dot(r0.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xyz = -r1.xxx + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xyz + r1.xxx;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyz + float3(0.5,0.5,0.5);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r1.x = (_Override) * (_OverrideColor.w);
  r1.yzw = (float3(_OverrideColor.x,_OverrideColor.y,_OverrideColor.z)) + -r0.xyz;
  o0.xyz = r1.xxx * r1.yzw + r0.xyz;
  r0.x = -(_OverrideColor.w) * (_Override) + 1;
  r0.x = r0.w * r0.x;
  r0.x = max(0, r0.x);
  r0.x = sqrt(r0.x);
  r0.x = 0.200000003 * r0.x;
  o1.xyz = min(float3(1,1,1), r0.xxx);
  o2.w = r4.x ? 0.340000004 : 0;
  o3.xyz = r3.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o0.w = 1;
  o1.w = 0;
  o3.w = 1;
  return;
}
float4 ForwardFragment(float4 v0 : TEXCOORD0,float4 v1 : TEXCOORD1,float4 v2 : TEXCOORD2,float4 v3 : TEXCOORD3,float4 v4 : TEXCOORD4,float4 v5 : TEXCOORD5,float4 v6 : TEXCOORD6,float4 v7 : TEXCOORD7,float3 v8 : TEXCOORD8,float4 v9 : SV_POSITION0,uint v10 : SV_IsFrontFace0) : SV_Target0 {
float4 g0=0;
float4 g1=0;
float4 g2=0;
float4 g3=0;
RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,g0,g1,g2,g3);
return g0;
}
#endif

ENDHLSL
}
}
Fallback Off
}