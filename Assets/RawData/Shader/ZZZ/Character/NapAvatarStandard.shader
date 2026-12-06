Shader "ZZZ/Character/NapAvatarStandard" {
Properties {
_MaterialNum ("Material Number", Float) = 0
_RenderType ("Render Type", Float) = 0
_Color ("Color", Color) = (1,1,1,1)
_MainTex ("Albedo (RGB)", 2D) = "white" {}
_LightTex ("Light Tex", 2D) = "linearGray" {}
_OtherDataTex ("Other Data Tex", 2D) = "white" {}
_OtherDataTex2 ("Other Data Tex", 2D) = "white" {}
_TransmissionTexture ("Transmission Tex", 2D) = "gray" {}
_UseOverlayTex ("Use Overlay Tex", Float) = 0
_OverlayTexScale ("OverlayTex Scale Offset", Float) = 1000
_ThreadMap ("Thread Map", 2D) = "white" {}
_SilkPackedParams0 ("Silk Packed Params (X:ThreadNormalScale,Y:ThreadSmoothnessScale,Z:ThreadAOScale,W:FresnelStrength)", Vector) = (0.2,0.2,0.5,1)
_AlphaClip ("Alpha Clipping", Float) = 0
_Cutoff ("Threshold", Range(0,1)) = 0.5
_BumpScale ("Normal Scale", Range(-5,5)) = 1
_Glossiness ("Smoothness", Range(0,1)) = 0.5
_Metallic ("Metallic", Range(0,1)) = 0
_Anisotropy ("Anisotropy", Range(-1,1)) = 0.5
_AmbientColorCG ("Ambient Color CG", Color) = (0,0,0,1)
_AmbientColorScale ("Ambient Color Scale", Range(0,1)) = 1
_VolumeLutScale ("Volume Lut Scale", Range(0,1)) = 1
_VolumeLutScale2 ("Volume Lut Scale", Range(0,1)) = 1
_VolumeLutScale3 ("Volume Lut Scale", Range(0,1)) = 1
_VolumeLutScale4 ("Volume Lut Scale", Range(0,1)) = 1
_VolumeLutScale5 ("Volume Lut Scale", Range(0,1)) = 1
_PowMin ("Min Brightness Pow", Range(1,4)) = 1.25
_PowMax ("Max Brightness Pow", Range(1,6)) = 1.5
_TransSpeed ("Trans Speed", Range(1,3)) = 1
_DarkAOScale ("Darkness AO Scale", Range(0,1)) = 0.5
_AOParameters ("AO Parameters", Vector) = (1.25,1.5,1,0.5)
_TabSelection ("", Float) = 0
_SkinMatId ("SkinMatId", Float) = 0
_ModelSize ("Model Size 1", Range(0,100)) = 1
_ModelSize2 ("Model Size 2", Range(0,100)) = 1
_ModelSize3 ("Model Size 3", Range(0,100)) = 1
_ModelSize4 ("Model Size 4", Range(0,100)) = 1
_ModelSize5 ("Model Size 5", Range(0,100)) = 1
_LocalIndirectColor ("Local Indirect Color", Color) = (1,0.3,0.2,1)
_LocalIndirectColor2 ("Local Indirect Color 2", Color) = (1,0.3,0.2,1)
_LocalIndirectColor3 ("Local Indirect Color 3", Color) = (1,0.3,0.2,1)
_LocalIndirectColor4 ("Local Indirect Color 4", Color) = (1,0.3,0.2,1)
_LocalIndirectColor5 ("Local Indirect Color 5", Color) = (1,0.3,0.2,1)
_ShallowColor ("Shallow Color 1", Color) = (0.8,0.8,0.8,1)
_ShallowColor2 ("Shallow Color 2", Color) = (0.8,0.8,0.8,1)
_ShallowColor3 ("Shallow Color 3", Color) = (0.8,0.8,0.8,1)
_ShallowColor4 ("Shallow Color 4", Color) = (0.8,0.8,0.8,1)
_ShallowColor5 ("Shallow Color 5", Color) = (0.8,0.8,0.8,1)
_ShadowColor ("Shadow Color 1", Color) = (0.6,0.6,0.6,1)
_ShadowColor2 ("Shadow Color 2", Color) = (0.6,0.6,0.6,1)
_ShadowColor3 ("Shadow Color 3", Color) = (0.6,0.6,0.6,1)
_ShadowColor4 ("Shadow Color 4", Color) = (0.6,0.6,0.6,1)
_ShadowColor5 ("Shadow Color 5", Color) = (0.6,0.6,0.6,1)
_CharacterRampTex ("_CharacterRampTex", 2D) = "white" {}
_RampTexParams0 ("_RampTexParams0", Vector) = (0,0,0,0)
_RampTexParams1 ("_RampTexParams1", Vector) = (0,0,0,0)
_SilkFresnelColorFront ("Fresnel Color Front", Color) = (1,1,1,1)
_SilkFresnelColorEdge ("Fresnel Color Edge", Color) = (1,1,1,1)
_RampSource ("", Float) = 0
_AlbedoSmoothness ("Albedo Smoothness 1", Range(0,1)) = 0.05
_AlbedoSmoothness2 ("Albedo Smoothness 2", Range(0,1)) = 0.05
_AlbedoSmoothness3 ("Albedo Smoothness 3", Range(0,1)) = 0.05
_AlbedoSmoothness4 ("Albedo Smoothness 4", Range(0,1)) = 0.05
_AlbedoSmoothness5 ("Albedo Smoothness 5", Range(0,1)) = 0.05
_ShadowNormalBias ("ShadowMap Smoothness", Range(0,0.2)) = 0.01
_ShadowColorFadeByZ ("Shadow Color Fade By Z", Float) = 1
_HighlightShape ("Highlight Shape 1", Float) = 0
_HighlightShape2 ("Highlight Shape 2", Float) = 0
_HighlightShape3 ("Highlight Shape 3", Float) = 0
_HighlightShape4 ("Highlight Shape 4", Float) = 0
_HighlightShape5 ("Highlight Shape 5", Float) = 0
_ToonSpecular ("Toon Specular 1", Range(0,1)) = 0.01
_ToonSpecular2 ("Toon Specular 2", Range(0,1)) = 0.01
_ToonSpecular3 ("Toon Specular 3", Range(0,1)) = 0.01
_ToonSpecular4 ("Toon Specular 4", Range(0,1)) = 0.01
_ToonSpecular5 ("Toon Specular 5", Range(0,1)) = 0.01
_SpecularRange ("Specular Range 0", Range(0,2)) = 1
_SpecularRange2 ("Specular Range 1", Range(0,2)) = 1
_SpecularRange3 ("Specular Range 2", Range(0,2)) = 1
_SpecularRange4 ("Specular Range 3", Range(0,2)) = 1
_SpecularRange5 ("Specular Range 4", Range(0,2)) = 1
_ShapeSoftness ("Shape Softness 1", Range(0,1)) = 0.1
_ShapeSoftness2 ("Shape Softness 2", Range(0,1)) = 0.1
_ShapeSoftness3 ("Shape Softness 3", Range(0,1)) = 0.1
_ShapeSoftness4 ("Shape Softness 4", Range(0,1)) = 0.1
_ShapeSoftness5 ("Shape Softness 5", Range(0,1)) = 0.1
_SpecIntensity ("Specular Intensity", Range(0,1)) = 0.1
_SpecularColor ("Specular Color 1", Color) = (1,1,1,1)
_SpecularColor2 ("Specular Color 2", Color) = (1,1,1,1)
_SpecularColor3 ("Specular Color 3", Color) = (1,1,1,1)
_SpecularColor4 ("Specular Color 4", Color) = (1,1,1,1)
_SpecularColor5 ("Specular Color 5", Color) = (1,1,1,1)
_RimGlow ("Rim Glow", Float) = 1
_RimGlowLightColor ("Light Color 1", Color) = (0.55,0.55,0.55,1)
_RimGlowLightColor2 ("Light Color 2", Color) = (0.55,0.55,0.55,1)
_RimGlowLightColor3 ("Light Color 3", Color) = (0.55,0.55,0.55,1)
_RimGlowLightColor4 ("Light Color 4", Color) = (0.55,0.55,0.55,1)
_RimGlowLightColor5 ("Light Color 5", Color) = (0.55,0.55,0.55,1)
_RimGlowShadowColor ("Shadow Color 1", Color) = (0.5,0.5,0.5,1)
_Emission ("Emission", Float) = 0
_EmissionColor ("Emission Color 1", Color) = (1,1,1,1)
_EmissionColor2 ("Emission Color 2", Color) = (1,1,1,1)
_EmissionColor3 ("Emission Color 3", Color) = (1,1,1,1)
_EmissionColor4 ("Emission Color 4", Color) = (1,1,1,1)
_EmissionColor5 ("Emission Color 5", Color) = (1,1,1,1)
_Outline ("Outline", Float) = 1
_OutlineColor ("Outline Color 1", Color) = (1,1,1,1)
_OutlineColor2 ("Outline Color 2", Color) = (1,1,1,1)
_OutlineColor3 ("Outline Color 3", Color) = (1,1,1,1)
_OutlineColor4 ("Outline Color 4", Color) = (1,1,1,1)
_OutlineColor5 ("Outline Color 5", Color) = (1,1,1,1)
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
_MatCap ("MatCap", Float) = 0
_MatCapTex ("MatCap Tex 1", 2D) = "white" {}
_MatCapTex2 ("MatCap Tex 2", 2D) = "white" {}
_MatCapTex3 ("MatCap Tex 3", 2D) = "white" {}
_MatCapTex4 ("MatCap Tex 4", 2D) = "white" {}
_MatCapTex5 ("MatCap Tex 5", 2D) = "white" {}
_MatCapTexFallback ("MatCap Tex Fallback", 2D) = "white" {}
_UseMatCapMask ("Use MatCap Mask (OtherDataTex.a)", Float) = 0
_MultiplyGI ("Multiply GI", Float) = 0
_MatCapColorTint ("Color Tint 1", Color) = (1,1,1,1)
_MatCapColorTint2 ("Color Tint 2", Color) = (1,1,1,1)
_MatCapColorTint3 ("Color Tint 3", Color) = (1,1,1,1)
_MatCapColorTint4 ("Color Tint 4", Color) = (1,1,1,1)
_MatCapColorTint5 ("Color Tint 5", Color) = (1,1,1,1)
_MatCapColorTintFallback ("Color Tint Fallback", Color) = (1,1,1,1)
_MatCapColorBurst ("Color Burst 1", Range(0,10)) = 1
_MatCapColorBurst2 ("Color Burst 2", Range(0,10)) = 1
_MatCapColorBurst3 ("Color Burst 3", Range(0,10)) = 1
_MatCapColorBurst4 ("Color Burst 4", Range(0,10)) = 1
_MatCapColorBurst5 ("Color Burst 5", Range(0,10)) = 1
_MatCapColorBurstFallback ("Color Burst Fallback", Range(0,10)) = 1
_MatCapAlphaBurst ("Alpha Burst 1", Range(0,10)) = 1
_MatCapAlphaBurst2 ("Alpha Burst 2", Range(0,10)) = 1
_MatCapAlphaBurst3 ("Alpha Burst 3", Range(0,10)) = 1
_MatCapAlphaBurst4 ("Alpha Burst 4", Range(0,10)) = 1
_MatCapAlphaBurst5 ("Alpha Burst 5", Range(0,10)) = 1
_MatCapAlphaBurstFallback ("Alpha Burst Fallback", Range(0,10)) = 1
_MatCapUSpeed ("U Speed 1", Range(-1,1)) = 0
_MatCapUSpeed2 ("U Speed 2", Range(-1,1)) = 0
_MatCapUSpeed3 ("U Speed 3", Range(-1,1)) = 0
_MatCapUSpeed4 ("U Speed 4", Range(-1,1)) = 0
_MatCapUSpeed5 ("U Speed 5", Range(-1,1)) = 0
_MatCapUSpeedFallback ("U Speed Fallback", Range(-1,1)) = 0
_MatCapVSpeed ("V Speed 1", Range(-1,1)) = 0
_MatCapVSpeed2 ("V Speed 2", Range(-1,1)) = 0
_MatCapVSpeed3 ("V Speed 3", Range(-1,1)) = 0
_MatCapVSpeed4 ("V Speed 4", Range(-1,1)) = 0
_MatCapVSpeed5 ("V Speed 5", Range(-1,1)) = 0
_MatCapVSpeedFallback ("V Speed Fallback", Range(-1,1)) = 0
_MatCapRefract ("MapCap Refract 1", Float) = 0
_MatCapRefract2 ("MapCap Refract 2", Float) = 0
_MatCapRefract3 ("MapCap Refract 3", Float) = 0
_MatCapRefract4 ("MapCap Refract 4", Float) = 0
_MatCapRefract5 ("MapCap Refract 5", Float) = 0
_MatCapRefractFallback ("MapCap Refract Fallback", Float) = 0
_RefractDepth ("Refract Depth 1", Range(0,2)) = 0.5
_RefractDepth2 ("Refract Depth 2", Range(0,2)) = 0.5
_RefractDepth3 ("Refract Depth 3", Range(0,2)) = 0.5
_RefractDepth4 ("Refract Depth 4", Range(0,2)) = 0.5
_RefractDepth5 ("Refract Depth 5", Range(0,2)) = 0.5
_RefractDepthFallback ("Refract Depth Fallback", Range(0,2)) = 0.5
_RefractParam ("Refract WrapOffset 1", Vector) = (5,5,0,0)
_RefractParam2 ("Refract WrapOffset 2", Vector) = (5,5,0,0)
_RefractParam3 ("Refract WrapOffset 3", Vector) = (5,5,0,0)
_RefractParam4 ("Refract WrapOffset 4", Vector) = (5,5,0,0)
_RefractParam5 ("Refract WrapOffset 5", Vector) = (5,5,0,0)
_RefractParamFallback ("Refract WrapOffset Fallback", Vector) = (5,5,0,0)
_MatCapBlendMode ("MatCap Blend Mode 1", Float) = 0
_MatCapBlendMode2 ("MatCap Blend Mode 2", Float) = 0
_MatCapBlendMode3 ("MatCap Blend Mode 3", Float) = 0
_MatCapBlendMode4 ("MatCap Blend Mode 4", Float) = 0
_MatCapBlendMode5 ("MatCap Blend Mode 5", Float) = 0
_MatCapBlendModeFallback ("MatCap Blend Mode Fallback", Float) = 0
_MatCap2DArray ("MatCap Textue Array", 2DArray) = "" {}
_MatCapTexID ("MatCap Textue ID 1", Float) = 100
_MatCapTexID2 ("MatCap Textue ID 2", Float) = 100
_MatCapTexID3 ("MatCap Textue ID 3", Float) = 100
_MatCapTexID4 ("MatCap Textue ID 4", Float) = 100
_MatCapTexID5 ("MatCap Textue ID 5", Float) = 100
_MatCapParams ("ColorBurst, AlphaBurst, USpeed, VSpeed", Vector) = (1,1,0,0)
_MatCapParams2 ("ColorBurst, AlphaBurst, USpeed, VSpeed 2", Vector) = (1,1,0,0)
_MatCapParams3 ("ColorBurst, AlphaBurst, USpeed, VSpeed 3", Vector) = (1,1,0,0)
_MatCapParams4 ("ColorBurst, AlphaBurst, USpeed, VSpeed 4", Vector) = (1,1,0,0)
_MatCapParams5 ("ColorBurst, AlphaBurst, USpeed, VSpeed 5", Vector) = (1,1,0,0)
_MatCapReractParams ("TexID, Refract, Depth, BlendMode", Vector) = (100,0,0.5,0)
_MatCapReractParams2 ("TexID, Refract, Depth, BlendMode 2", Vector) = (100,0,0.5,0)
_MatCapReractParams3 ("TexID, Refract, Depth, BlendMode 3", Vector) = (100,0,0.5,0)
_MatCapReractParams4 ("TexID, Refract, Depth, BlendMode 4", Vector) = (100,0,0.5,0)
_MatCapReractParams5 ("TexID, Refract, Depth, BlendMode 5", Vector) = (100,0,0.5,0)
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
_UseInvSecondaryEmissionMask ("Use Inverted Secondary Emission Mask", Float) = 0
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
_DecolorizationContrast ("Decolorization Contrast", Vector) = (1,1,0,0)
_DitherAlpha ("Dither Alpha", Range(0,1)) = 1
_DitherAlpha2 ("Dither Alpha 2", Range(0,1)) = 1
_UseDitherCenter ("Use Dither Center", Float) = 0
_DitherCenter ("Dither Center", Vector) = (0,0,0,0)
_CenterMinAlpha ("Center Dither Alpha", Range(0,1)) = 0
_FxUVDitherValue ("Fx Transparent Value", Vector) = (1,1,0,0)
_LightDirectionFromCamera ("Light Direction From Camera", Range(0,1)) = 0
_CameraToLightRadian ("Camera To Light Radian", Float) = 0
_Cull ("Render Face", Float) = 2
_DoubleSided ("Double Sided", Float) = 0
_SymmetryUV ("Symmetry UV", Float) = 0
_ReceiveShadows ("Receive Shadows", Float) = 1
_ReceiveAddShadows ("Receive Add Shadows", Float) = 1
_ZWrite ("ZWrite", Float) = 1
_ZTest ("ZTest", Float) = 4
_IgnoreTimeScale ("Ignore Time Scale", Float) = 0
_MiddlePointPosition ("Middle Point Position", Vector) = (0,0,0,0)
_CharacterMainLightData ("Character Main Light Data", Vector) = (-1,0,0,0)
_HeadMatrixWS2OS0 ("HeadMatrixWS2OS0", Vector) = (1,0,0,0)
_HeadMatrixWS2OS1 ("HeadMatrixWS2OS1", Vector) = (0,1,0,0)
_HeadMatrixWS2OS2 ("HeadMatrixWS2OS2", Vector) = (0,0,1,0)
_HeadMatrixWS2OS3 ("HeadMatrixWS2OS3", Vector) = (1,1,1,0)
_OverrideMainLightParam ("覆盖主光源参�??? 1", Float) = 0
_OverrideMainLightParam2 ("覆盖主光源参�??? 2", Float) = 0
_OverrideMainLightParam3 ("覆盖主光源参�??? 3", Float) = 0
_OverrideMainLightParam4 ("覆盖主光源参�??? 4", Float) = 0
_OverrideMainLightParam5 ("覆盖主光源参�??? 5", Float) = 0
_OverrideMainLightColor ("MainLightColor 1", Color) = (1,1,1,1)
_OverrideMainLightColor2 ("MainLightColor 2", Color) = (1,1,1,1)
_OverrideMainLightColor3 ("MainLightColor 3", Color) = (1,1,1,1)
_OverrideMainLightColor4 ("MainLightColor 4", Color) = (1,1,1,1)
_OverrideMainLightColor5 ("MainLightColor 5", Color) = (1,1,1,1)
_BrightMultiplier ("Bright Multiplier 1 (CG Only)", Range(0,100)) = 1
_BrightMultiplier2 ("Bright Multiplier 2 (CG Only)", Range(0,100)) = 1
_BrightMultiplier3 ("Bright Multiplier 3 (CG Only)", Range(0,100)) = 1
_BrightMultiplier4 ("Bright Multiplier 4 (CG Only)", Range(0,100)) = 1
_BrightMultiplier5 ("Bright Multiplier 5 (CG Only)", Range(0,100)) = 1
_PerObjectShadowData ("PerObjectShadowData", Float) = 0
_PerObjectShadowIntensity ("Per-Object Shadow Intensity 1", Range(0,1)) = 1
_PerObjectShadowIntensity2 ("Per-Object Shadow Intensity 2", Range(0,1)) = 1
_PerObjectShadowIntensity3 ("Per-Object Shadow Intensity 3", Range(0,1)) = 1
_PerObjectShadowIntensity4 ("Per-Object Shadow Intensity 4", Range(0,1)) = 1
_PerObjectShadowIntensity5 ("Per-Object Shadow Intensity 5", Range(0,1)) = 1
_ShadowZOffset ("Shadow Z Offset", Float) = 0
_ShadowZOffsetWholeMesh ("Shadow Z Offset Whole Mesh", Float) = 0
_AdditionalLightIntensity ("Additional Light Intensity", Float) = 1
_ShadowCull ("Shadow Cull Mode", Float) = 2
_MarkAsIgnisFatuusMask ("Mark As Glitch Mask", Float) = 0
_MarkAsGhostMask ("Mark As Ghost Mask", Float) = 0
_MarkAsVfxMask ("Mark As VFX Mask", Float) = 0
_ShadowDitherOff ("Dither阴影开�???", Float) = 0
_CharacterSimplify ("Character Simplify", Float) = 0
_StencilReadMask ("StencilReadMask", Float) = 1
_StencilComFunc ("StencilCompareFunc", Float) = 0
_LayerIDColor ("Layer ID Color", Color) = (1,1,1,1)
_ZWritePreZ ("ZWrite", Float) = 1
_ZTestPreZ ("ZTest", Float) = 4
_SpecSocketBindPoseMat0 ("Spec Socket Bind Pose Mat 0", Vector) = (1,0,0,0)
_SpecSocketBindPoseMat1 ("Spec Socket Bind Pose Mat 1", Vector) = (0,1,0,0)
_SpecSocketBindPoseMat2 ("Spec Socket Bind Pose Mat 2", Vector) = (0,0,1,0)
_SpecSocketBindPoseMat3 ("Spec Socket Bind Pose Mat 3", Vector) = (0,0,0,1)
_SpecSocketPosOffset ("Spec Socket Pos Offset", Vector) = (0,0,0,1)
_SpecSocketGPUAnimInstanceID ("Spec Socket GPUAnimInstanceID", Float) = 0
_SpecSocketTotalNumberOfBones ("Spec Socket TotalNumberOfBones", Float) = 0
_SpecSocketBoneIndex ("Spec Socket Bone Index", Float) = 0
_SunbringerCreationColorLerp ("Sunbringer Creation Color Lerp", Float) = 0
_MobileDiffuseFixed ("Mobile Diffuse Fixed", Float) = 0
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
#pragma shader_feature_local _ _MATCAP_ON
#if !defined(_MATCAP_ON)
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
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8;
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
  r0.w = (unity_WorldTransformParams.w) * v2.w;
  r1.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r1.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r1.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r2.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r2.xyz;
  r2.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  r3.xyz = r2.yzx * r1.zxy;
  r3.xyz = r1.yzx * r2.zxy + -r3.xyz;
  o4.xyz = r3.xyz * r0.www;
  r0.w = v3.z * 255 + 0.5;
  r0.w = (int)r0.w;
  r0.w = (uint)r0.w >> 5;
  r0.w = (int)r0.w & 1;
  r0.w = (int)r0.w;
  r0.w = cmp(0 != r0.w);
  o7.y = r0.w ? 0 : v3.w;
  o7.z = r0.w ? 1.000000 : 0;
  r3.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])) * v0.yyyy;
  r3.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])) * v0.xxxx + r3.xyzw;
  r3.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])) * v0.zzzz + r3.xyzw;
  r3.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])) + r3.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[2][1],(unity_MatrixVP)[3][1])) * r3.yyyy;
  r4.xyzw = (float4((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[2][0],(unity_MatrixVP)[3][0])) * r3.xxxx + r4.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[2][2],(unity_MatrixVP)[3][2])) * r3.zzzz + r4.xyzw;
  o5.xyzw = (float4((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[2][3],(unity_MatrixVP)[3][3])) * r3.wwww + r4.xyzw;
  r0.w = cmp(0 < (unity_MotionVectorsParams.x));
  r3.xyz = r0.www ? v8.xyz : v0.xyz;
  r4.xyzw = (float4(unity_MatrixPreviousM[0][1],unity_MatrixPreviousM[1][1],unity_MatrixPreviousM[2][1],unity_MatrixPreviousM[3][1])) * r3.yyyy;
  r4.xyzw = (float4(unity_MatrixPreviousM[0][0],unity_MatrixPreviousM[1][0],unity_MatrixPreviousM[2][0],unity_MatrixPreviousM[3][0])) * r3.xxxx + r4.xyzw;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][2],unity_MatrixPreviousM[1][2],unity_MatrixPreviousM[2][2],unity_MatrixPreviousM[3][2])) * r3.zzzz + r4.xyzw;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][3],unity_MatrixPreviousM[1][3],unity_MatrixPreviousM[2][3],unity_MatrixPreviousM[3][3])) + r3.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[2][1],(unity_MatrixVP)[3][1])) * r3.yyyy;
  r4.xyzw = (float4((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[2][0],(unity_MatrixVP)[3][0])) * r3.xxxx + r4.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[2][2],(unity_MatrixVP)[3][2])) * r3.zzzz + r4.xyzw;
  o6.xyzw = (float4((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[2][3],(unity_MatrixVP)[3][3])) * r3.wwww + r4.xyzw;
  r0.w = cmp(0 < 1);
  if (r0.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r1.w = 1 + -1;
    r0.w = min((int)r1.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(52/4);
  } else {
    r0.w = 0;
  }
  o7.x = r0.w * -v3.w + 1;
  r0.w = min(4, ((float4(0,0,0,0)).x));
  r0.w = (int)r0.w;
  r1.w = cmp(0 < (int)r0.w);
  if (r1.w != 0) {
    r3.xyz = (float3(_AmbientLights[0].x,_AmbientLights[0].y,_AmbientLights[0].z)) + -r0.xyz;
    r1.w = dot(r3.xyz, r3.xyz);
    r1.w = max(1.17549435e-38, r1.w);
    r2.w = rsqrt(r1.w);
    r3.xyz = r3.xyz * r2.www;
    r4.y = (_AmbientLights[2].x) * r1.w;
    r2.w = cmp(-0.5 < (_AmbientLights[2].y));
    r5.x = 1 / r1.w;
    r5.y = r4.y * r4.y;
    r4.x = 1;
    r4.xy = r2.ww ? r5.xy : r4.xy;
    r1.w = cmp((_AmbientLights[2].y) < -1.5);
    r2.w = cmp(r4.y >= 1);
    r2.w = r2.w ? 1.000000 : 0;
    r1.w = r1.w ? r2.w : r4.y;
    r1.w = saturate(1 + -r1.w);
    r1.w = r1.w * r1.w;
    r1.w = r4.x * r1.w;
    r2.w = dot((float3(_AmbientLights[1].x,_AmbientLights[1].y,_AmbientLights[1].z)), r3.xyz);
    r2.w = saturate(r2.w * (_AmbientLights[2].z) + (_AmbientLights[2].w));
    r2.w = r2.w * r2.w;
    r1.w = r2.w * r1.w;
    r1.w = ((0.0)) * r1.w;
    r3.xyz = (float3(_AmbientLights[3].x,_AmbientLights[3].y,_AmbientLights[3].z)) * r1.www;
    r1.w = cmp(1 < (int)r0.w);
    if (r1.w != 0) {
      r4.xyz = (float3(_AmbientLights[4].x,_AmbientLights[4].y,_AmbientLights[4].z)) + -r0.xyz;
      r1.w = dot(r4.xyz, r4.xyz);
      r1.w = max(1.17549435e-38, r1.w);
      r2.w = rsqrt(r1.w);
      r4.xyz = r4.xyz * r2.www;
      r5.y = (_AmbientLights[6].x) * r1.w;
      r2.w = cmp(-0.5 < (_AmbientLights[6].y));
      r6.x = 1 / r1.w;
      r6.y = r5.y * r5.y;
      r5.x = 1;
      r5.xy = r2.ww ? r6.xy : r5.xy;
      r1.w = cmp((_AmbientLights[6].y) < -1.5);
      r2.w = cmp(r5.y >= 1);
      r2.w = r2.w ? 1.000000 : 0;
      r1.w = r1.w ? r2.w : r5.y;
      r1.w = saturate(1 + -r1.w);
      r1.w = r1.w * r1.w;
      r1.w = r5.x * r1.w;
      r2.w = dot((float3(_AmbientLights[5].x,_AmbientLights[5].y,_AmbientLights[5].z)), r4.xyz);
      r2.w = saturate(r2.w * (_AmbientLights[6].z) + (_AmbientLights[6].w));
      r2.w = r2.w * r2.w;
      r1.w = r2.w * r1.w;
      r1.w = ((0.0)) * r1.w;
      r4.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r1.www + r3.xyz;
      r1.w = cmp(2 < (int)r0.w);
      if (r1.w != 0) {
        r5.xyz = (float3(_AmbientLights[8].x,_AmbientLights[8].y,_AmbientLights[8].z)) + -r0.xyz;
        r1.w = dot(r5.xyz, r5.xyz);
        r1.w = max(1.17549435e-38, r1.w);
        r2.w = rsqrt(r1.w);
        r5.xyz = r5.xyz * r2.www;
        r6.y = (_AmbientLights[10].x) * r1.w;
        r2.w = cmp(-0.5 < (_AmbientLights[10].y));
        r7.x = 1 / r1.w;
        r7.y = r6.y * r6.y;
        r6.x = 1;
        r6.xy = r2.ww ? r7.xy : r6.xy;
        r1.w = cmp((_AmbientLights[10].y) < -1.5);
        r2.w = cmp(r6.y >= 1);
        r2.w = r2.w ? 1.000000 : 0;
        r1.w = r1.w ? r2.w : r6.y;
        r1.w = saturate(1 + -r1.w);
        r1.w = r1.w * r1.w;
        r1.w = r6.x * r1.w;
        r2.w = dot((float3(_AmbientLights[9].x,_AmbientLights[9].y,_AmbientLights[9].z)), r5.xyz);
        r2.w = saturate(r2.w * (_AmbientLights[10].z) + (_AmbientLights[10].w));
        r2.w = r2.w * r2.w;
        r1.w = r2.w * r1.w;
        r1.w = ((0.0)) * r1.w;
        r5.xyz = (float3(_AmbientLights[11].x,_AmbientLights[11].y,_AmbientLights[11].z)) * r1.www + r4.xyz;
        r0.w = cmp(3 < (int)r0.w);
        if (r0.w != 0) {
          r6.xyz = (float3(_AmbientLights[12].x,_AmbientLights[12].y,_AmbientLights[12].z)) + -r0.xyz;
          r0.w = dot(r6.xyz, r6.xyz);
          r0.w = max(1.17549435e-38, r0.w);
          r1.w = rsqrt(r0.w);
          r6.xyz = r6.xyz * r1.www;
          r7.y = (_AmbientLights[14].x) * r0.w;
          r1.w = cmp(-0.5 < (_AmbientLights[14].y));
          r8.x = 1 / r0.w;
          r8.y = r7.y * r7.y;
          r7.x = 1;
          r7.xy = r1.ww ? r8.xy : r7.xy;
          r0.w = cmp((_AmbientLights[14].y) < -1.5);
          r1.w = cmp(r7.y >= 1);
          r1.w = r1.w ? 1.000000 : 0;
          r0.w = r0.w ? r1.w : r7.y;
          r0.w = saturate(1 + -r0.w);
          r0.w = r0.w * r0.w;
          r0.w = r7.x * r0.w;
          r1.w = dot((float3(_AmbientLights[13].x,_AmbientLights[13].y,_AmbientLights[13].z)), r6.xyz);
          r1.w = saturate(r1.w * (_AmbientLights[14].z) + (_AmbientLights[14].w));
          r1.w = r1.w * r1.w;
          r0.w = r1.w * r0.w;
          r0.w = ((0.0)) * r0.w;
          o8.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r0.www + r5.xyz;
        } else {
          o8.xyz = r5.xyz;
        }
      } else {
        o8.xyz = r4.xyz;
      }
    } else {
      o8.xyz = r3.xyz;
    }
  } else {
    o8.xyz = float3(0,0,0);
  }
  o0.xy = v4.xy;
  o0.zw = v7.xy;
  o1.xy = v6.xy;
  o1.zw = float2(0,0);
  o2.w = r0.x;
  o2.xyz = r1.xyz;
  o3.w = r0.y;
  o3.xyz = r2.xyz;
  o4.w = r0.z;
  o7.w = 0;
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













float3 _RimGlowColorForChara;
float _RimGlowIntensityForChara;
float4 _RimGlowStyleForChara;
float4 _PerObjectShadowAtlas_TexelSize;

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
float4 _ShallowColor2;
float4 _ShallowColor3;
float4 _ShallowColor4;
float4 _ShallowColor5;
float4 _ShadowColor;
float4 _ShadowColor2;
float4 _ShadowColor3;
float4 _ShadowColor4;
float4 _ShadowColor5;
float4 _SpecularColor;
float4 _SpecularColor2;
float4 _SpecularColor3;
float4 _SpecularColor4;
float4 _SpecularColor5;
float4 _EmissionColor;
float4 _EmissionColor2;
float4 _EmissionColor3;
float4 _EmissionColor4;
float4 _EmissionColor5;
float4 _RimGlowLightColor;
float4 _RimGlowLightColor2;
float4 _RimGlowLightColor3;
float4 _RimGlowLightColor4;
float4 _RimGlowLightColor5;
int _SkinMatId;
float _ShadowColorFadeByZ;
float _ReceiveShadows;
float _AlbedoSmoothness;
float _AlbedoSmoothness2;
float _AlbedoSmoothness3;
float _AlbedoSmoothness4;
float _AlbedoSmoothness5;
float _ShadowNormalBias;
float _MatCap;
float _UseOverlayTex;
float _OverlayTexScale;
float _BumpScale;
float _Metallic;
float _Glossiness;
float _ToonSpecular;
float _ToonSpecular2;
float _ToonSpecular3;
float _ToonSpecular4;
float _ToonSpecular5;
float _SpecularRange;
float _SpecularRange2;
float _SpecularRange3;
float _SpecularRange4;
float _SpecularRange5;
float _HighlightShape;
float _HighlightShape2;
float _HighlightShape3;
float _HighlightShape4;
float _HighlightShape5;
float _ShapeSoftness;
float _ShapeSoftness2;
float _ShapeSoftness3;
float _ShapeSoftness4;
float _ShapeSoftness5;
float _SpecIntensity;
float _Emission;
float _UseMatCapMask;
float _DoubleSided;
float _SymmetryUV;
float _MarkAsIgnisFatuusMask;
float _MarkAsGhostMask;
float _MarkAsVfxMask;
float _Override;
float _PerObjectShadowIntensity;
float _PerObjectShadowIntensity2;
float _PerObjectShadowIntensity3;
float _PerObjectShadowIntensity4;
float _PerObjectShadowIntensity5;
float _ModelSize;
float _ModelSize2;
float _ModelSize3;
float _ModelSize4;
float _ModelSize5;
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

Texture2D<float4> _OtherDataTex2;

Texture2D<float4> _OtherDataTex;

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
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v10.x ? 1 : -1;
  r0.y = cmp(0.5 < (unity_MotionVectorsParams.y));
  r0.zw = v5.xy / v5.ww;
  r1.xy = v6.xy / v6.ww;
  r1.xy = -r1.xy + r0.zw;
  r0.zw = float2(0.5,-0.5) * r1.xy;
  r0.zw = sqrt(abs(r0.zw));
  r1.z = -r1.y;
  r1.yw = cmp(float2(0,0) < r1.xz);
  r1.xz = cmp(r1.xz < float2(0,0));
  r1.xy = (int2)-r1.yw + (int2)r1.xz;
  r1.xy = (int2)r1.xy;
  r0.zw = r1.xy * r0.zw;
  r0.zw = r0.zw * float2(0.5,0.5) + float2(0.498039216,0.498039216);
  o2.xy = r0.yy ? r0.zw : float2(0.497999996,0.497999996);
  r0.y = cmp((_EntityInfo.x) == 1.000000);
  r0.zw = cmp(float2(0,0) != (float2(_MarkAsGhostMask,_MarkAsIgnisFatuusMask)));
  r1.x = cmp(0 != (_MarkAsVfxMask));
  r1.y = cmp(0 != ((float4(1,1,0,0)).w));
  bitmask.x = ((~(-1 << 1)) << 3) & 0xffffffff;  r1.x = (((uint)r1.x << 3) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.y = ((~(-1 << 1)) << 4) & 0xffffffff;  r1.y = (((uint)r1.y << 4) & bitmask.y) | ((uint)0 & ~bitmask.y);
  r1.x = (int)r1.y + (int)r1.x;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r0.y = (((uint)r0.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.w = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.w = (((uint)r0.w << 1) & bitmask.w) | ((uint)0 & ~bitmask.w);
  r0.y = (int)r1.x + (int)r0.y;
  r0.y = (int)r0.y + (int)r0.w;
  bitmask.y = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.y = (((uint)r0.z << 0) & bitmask.y) | ((uint)r0.y & ~bitmask.y);
  r0.y = (uint)r0.y;
  o2.z = 0.00392156886 * r0.y;
  r0.yz = cmp(float2(0.5,0.5) < (float2(_DoubleSided,_SymmetryUV)));
  r0.w = cmp((int)v10.x == 0);
  r0.y = r0.w ? r0.y : 0;
  r0.w = cmp(1 < v0.z);
  r0.z = r0.w ? r0.z : 0;
  r0.z = (int)r0.z | (int)r0.y;
  r0.zw = r0.zz ? v0.zw : v0.xy;
  r1.xyz = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.zw, ((0.0))).xyz;
  r2.xyz = (float3(_Color.x,_Color.y,_Color.z)) * r1.xyz;
  r0.yz = r0.yy ? v0.zw : v0.xy;
  r3.xyz = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).xyz;
  r3.xyz = saturate(r3.xyz);
  r3.xyz = r3.xyz * float3(2,2,2) + float3(-1.00399995,-1.00399995,-1);
  r3.xy = (float2(_BumpScale,_BumpScale)) * r3.xy;
  r0.w = dot(r3.xy, r3.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r0.x = r0.w * r0.x;
  r4.xyz = v4.xyz * r3.yyy;
  r3.xyw = r3.xxx * v3.xyz + r4.xyz;
  r3.xyw = r0.xxx * v2.xyz + r3.xyw;
  r0.x = dot(r3.xyw, r3.xyw);
  r0.x = rsqrt(r0.x);
  r3.xyw = r3.xyw * r0.xxx;
  r4.xyz = _OtherDataTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).zxy;
  r4.xyz = saturate(r4.xyz);
  r0.x = (_Metallic) * r4.z;
  r0.yz = _OtherDataTex2.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).zy;
  r0.yz = saturate(r0.yz);
  r0.w = cmp(0.5 < (_MatCap));
  if (r0.w != 0) {
    r5.xy = cmp(float2(0.5,0.5) < (float2(_Emission,_UseMatCapMask)));
    r0.w = r5.y ? r5.x : 0;
    r1.w = -0.200000003 + r0.y;
    r1.w = 1.25 * r1.w;
    r1.w = max(0, r1.w);
    r0.w = r0.w ? r1.w : r0.y;
    r0.y = r5.x ? r0.w : 0;
  }
  r0.w = 5 * r4.y;
  r0.w = floor(r0.w);
  r0.w = 4 + -r0.w;
  r0.w = max(0, r0.w);
  r0.w = (int)r0.w;
  r0.w = cmp((int)r0.w == asint((asfloat(_SkinMatId))));
  r1.w = r0.w ? 0.000000 : 0;
  r2.w = cmp(0.5 < (_UseOverlayTex));
  r5.xy = (float2(_OverlayTexScale,_OverlayTexScale)) * v0.xy;
  r5.xyz = lerp(float3(0.5,0.5,0.5),_CharacterOverlayTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r5.xy, ((0.0))).xyz,RecoveredOverlayStrength);
  r1.xyz = r1.xyz * (float3(_Color.x,_Color.y,_Color.z)) + r5.xyz;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = r2.www ? r1.xyz : r2.xyz;
  r2.xyzw = cmp(r4.yyyy < float4(0.200000003,0.400000006,0.600000024,0.800000012));
  r4.y = r2.w ? (_AlbedoSmoothness2) : (_AlbedoSmoothness);
  r4.y = r2.z ? (_AlbedoSmoothness3) : r4.y;
  r4.y = r2.y ? (_AlbedoSmoothness4) : r4.y;
  r4.y = r2.x ? (_AlbedoSmoothness5) : r4.y;
  r5.x = v2.w;
  r5.y = v3.w;
  r5.z = v4.w;
  r6.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r5.xyz;
  r4.w = dot(r6.xyz, r6.xyz);
  r5.w = max(1.17549435e-38, r4.w);
  r5.w = rsqrt(r5.w);
  r7.xyz = r6.xyz * r5.www;
  r6.w = sqrt(r4.w);
  r7.w = cmp(0 < 1);
  if (r7.w != 0) {
    r8.x = (int)((float4(0,0,0,0)).z);
    r8.y = 1 + -1;
    r8.x = min((int)r8.x, (int)r8.y);
    r8.x = max(0, (int)r8.x);
    r9.x = RecoveredEntityValue(0/4);
    r9.y = RecoveredEntityValue(0/4+1);
    r9.z = RecoveredEntityValue(0/4+2);
    r9.w = RecoveredEntityValue(0/4+3);
    r10.x = RecoveredEntityValue(16/4);
    r10.y = RecoveredEntityValue(16/4+1);
    r10.z = RecoveredEntityValue(16/4+2);
    r10.w = RecoveredEntityValue(16/4+3);
    r8.y = RecoveredEntityValue(32/4);
    r8.x = r10.w;
  } else {
    r8.xy = float2(0,0);
    r9.xyzw = float4(0,0,0,0);
    r10.xyz = float3(0,0,0);
  }
  r10.xyz = r10.xyz + -r5.xyz;
  r8.z = dot(r10.xyz, r10.xyz);
  r8.z = max(1.17549435e-38, r8.z);
  r8.w = rsqrt(r8.z);
  r9.w = r9.w * r9.w;
  r8.z = r8.z / r9.w;
  r8.z = 1 + -r8.z;
  r8.z = max(0, r8.z);
  r9.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r9.xyz;
  r9.xyz = r8.zzz * r9.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r9.w = -1 + r8.z;
  r8.z = r8.z * r9.w + 1;
  r9.w = cmp(0.5 < ((0.0)));
  if (r9.w != 0) {
    r9.w = r2.w ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
    r9.w = r2.z ? (_PerObjectShadowIntensity3) : r9.w;
    r9.w = r2.y ? (_PerObjectShadowIntensity4) : r9.w;
    r9.w = r2.x ? (_PerObjectShadowIntensity5) : r9.w;
    r11.xyz = r3.xyw * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + r5.xyz;
    r11.xyz = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r11.xyz;
    r12.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r11.yyy;
    r11.xyw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r11.xxx + r12.xyz;
    r11.xyz = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r11.zzz + r11.xyw;
    r11.xyz = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r11.xyz;
    r11.xy = r11.xy * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
    r12.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r11.xy;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r11.xyxy;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r10.w = r11.w + r10.w;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
    r10.w = r11.w + r10.w;
    r12.xy = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r11.xy;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r10.w = r11.w + r10.w;
    r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r11.xyxy;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r10.w = r11.w + r10.w;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
    r10.w = r11.w + r10.w;
    r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r11.xyxy;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r10.w = r11.w + r10.w;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
    r10.w = r11.w + r10.w;
    r11.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xy, r11.z).x;
    r10.w = r11.x + r10.w;
    r10.w = r10.w * 0.111100003 + -1;
    r9.w = r10.w * r9.w;
    r9.w = (_PerObjectShadowData.x) * r9.w;
    r11.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + r5.xyz;
    r12.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + r5.xyz;
    r13.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + r5.xyz;
    r14.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + r5.xyz;
    r11.x = dot(r11.xyz, r11.xyz);
    r11.y = dot(r12.xyz, r12.xyz);
    r11.z = dot(r13.xyz, r13.xyz);
    r11.w = dot(r14.xyz, r14.xyz);
    r11.xyzw = cmp(r11.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r12.xyzw = r11.xyzw ? float4(1,1,1,1) : 0;
    r11.xyz = r11.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r11.xyz = r12.yzw + r11.xyz;
    r12.yzw = max(float3(0,0,0), r11.xyz);
    r10.w = dot(r12.xyzw, float4(4,3,2,1));
    r11.z = 4 + -r10.w;
    r10.w = (uint)r11.z;
    r10.w = (uint)r10.w << 2;
    r12.xyz = RecoveredCB2((int)(r10.w+1)).xyz * v3.www;
    r12.xyz = RecoveredCB2((int)(r10.w+0)).xyz * v2.www + r12.xyz;
    r12.xyz = RecoveredCB2((int)(r10.w+2)).xyz * v4.www + r12.xyz;
    r12.xyz = RecoveredCB2((int)(r10.w+3)).xyz + r12.xyz;
    r13.xy = float2(1024,1024) * r12.xy;
    r13.xy = frac(r13.xy);
    r10.w = dot(r13.xy, float2(12.9898005,78.2330017));
    r10.w = sin(r10.w);
    r10.w = 43758.5469 * r10.w;
    r10.w = frac(r10.w);
    sincos(r10.w, r13.x, r14.x);
    r15.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r13.xz = r13.xx;
    r13.yw = r14.xx;
    r13.xyzw = r13.xyzw * r15.xyzw;
    r14.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r14.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r13.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r13.xyzw;
    r13.xy = r13.xz + r13.yw;
    r11.xy = r13.xy + r12.xy;
    r11.x = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.x + r10.w;
    r10.w = (_MainLightShadowParamsNew.x) * r10.w;
    r11.x = 1 + -(_MainLightShadowParamsNew.x);
    r10.w = r10.w * 0.0908999965 + r11.x;
    r11.x = cmp(0 >= r12.z);
    r11.y = cmp(r12.z >= 1);
    r11.x = (int)r11.y | (int)r11.x;
    r10.w = r11.x ? 1 : r10.w;
    r11.x = 1 + -r8.x;
    r8.x = (_EntityInfo.y) * r11.x + r8.x;
    r8.x = r10.w * r8.x;
    r8.y = saturate(r8.y * 2 + -1);
    r10.w = ((float4(_MainLightColor.rgb,1)).w) * r8.y;
    r11.x = cmp(0.5 < (_PerObjectShadowData.x));
    r8.y = r8.y * r9.w + 1;
    r8.y = min(1, r8.y);
    r8.y = r11.x ? r8.y : 1;
    r8.x = r8.y * r8.x;
    r8.y = 1 + -(_ReceiveShadows);
    r8.y = r8.x * (_ReceiveShadows) + r8.y;
    r9.w = (_ReceiveShadows) * r10.w;
    r10.w = -r10.w * (_ReceiveShadows) + 1;
    r8.x = r8.x * r9.w + r10.w;
  } else {
    r8.xy = float2(1,1);
  }
  r9.w = saturate(2.5 * ((float4(0,0,0,0)).w));
  r10.w = 1 + -r9.w;
  r8.x = r10.w * r8.x + r9.w;
  r9.xyz = float3(-0.800000012,-0.800000012,-0.800000012) + r9.xyz;
  r9.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r9.xyz + float3(0.800000012,0.800000012,0.800000012);
  r4.w = rsqrt(r4.w);
  r11.xyz = r6.xyz * r4.www;
  r10.xyz = r10.xyz * r8.www + -r11.xyz;
  r10.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r10.xyz + r11.xyz;
  r4.w = cmp(((float4(0,0,0,0)).w) != 0.000000);
  r5.x = dot((float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)), r5.xyz);
  r5.x = saturate(-((float4(0,0,0,0)).w) + r5.x);
  r11.xyz = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) * r9.xyz;
  r12.xyz = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r9.xyz;
  r12.xyz = -r9.xyz * (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r12.xyz;
  r11.xyz = (float3((float4(1,1,1,0)).w,(float4(1,1,1,0)).w,(float4(1,1,1,0)).w)) * r12.xyz + r11.xyz;
  r11.xyz = r11.xyz + -r9.xyz;
  r5.xyz = r5.xxx * r11.xyz + r9.xyz;
  r5.xyz = r4.www ? r5.xyz : r9.xyz;
  r4.y = max(9.99999975e-06, r4.y);
  r4.w = rcp(r4.y);
  r8.w = dot(r3.xyw, r10.xyz);
  r9.x = 1 + r8.w;
  r9.y = 3 * r10.y;
  r9.y = min(1, r9.y);
  r9.y = -r9.y * 0.5 + r3.y;
  r9.y = saturate(1.5 + r9.y);
  r9.x = r9.x * r9.y + -1;
  r9.x = r9.x + -r8.w;
  r9.x = v7.y * r9.x + r8.w;
  r3.z = r3.z * 2 + r9.x;
  r9.x = 3 * r3.z;
  r11.xy = float2(1.5,4.5) * r4.yy;
  r9.yz = r3.zz * float2(3,3) + -r11.xy;
  r9.xyz = float3(3,1,-1) + r9.xyz;
  r4.y = -r4.y * 3 + 2;
  r9.xyw = r9.xyz / r4.yyy;
  r11.xyz = float3(1,1,1) + -r9.xyw;
  r12.xyz = float3(0.333299994,-0.333299994,-0.333299994) + r3.zzz;
  r12.xyz = r4.www * r12.xyz + float3(0.5,0.5,-0.5);
  r13.xyz = float3(1,1,1) + -r12.xyz;
  r14.xy = min(r13.yx, r9.yx);
  r9.xz = min(r12.xz, r11.yz);
  r14.z = r11.x;
  r14.w = r9.x;
  r11.xyz = saturate(r14.zyw);
  r14.y = saturate(min(r13.z, r12.y));
  r14.x = saturate(r14.x);
  r9.zw = saturate(r9.zw);
  r4.y = r8.y + -r8.x;
  r4.y = (_EntityInfo.y) * r4.y + r8.x;
  r12.xyzw = r4.yyyy * float4(2,2,-2,-2) + float4(0,-1,1,2);
  r12.x = saturate(min(r12.x, r12.w));
  r12.yz = saturate(r12.yz);
  r4.y = cmp(0.5 < (_EntityInfo.y));
  if (r4.y != 0) {
    if (r7.w != 0) {
      r4.y = (int)((float4(0,0,0,0)).z);
      r4.w = 1 + -1;
      r4.y = min((int)r4.y, (int)r4.w);
      r4.y = max(0, (int)r4.y);
      r4.y = RecoveredEntityValue(32/4);
    } else {
      r4.y = 0;
    }
    r4.y = ((float4(_MainLightColor.rgb,1)).w) * r4.y;
    r13.y = r12.x * r4.y;
    r9.xy = -r12.zx * r4.yy + r12.zx;
    r4.w = r9.x + r9.y;
    r13.z = r12.y + r4.w;
    if (r7.w != 0) {
      r4.w = (int)((float4(0,0,0,0)).z);
      r9.x = 1 + -1;
      r4.w = min((int)r9.x, (int)r4.w);
      r4.w = max(0, (int)r4.w);
      r4.w = RecoveredEntityValue(28/4);
    } else {
      r4.w = 0;
    }
    r12.xy = r13.yz * r4.ww;
    r9.xy = -r13.yz * r4.ww + r13.yz;
    r4.w = r9.x + r9.y;
    r12.z = r12.z * r4.y + r4.w;
  } else {
    if (r7.w != 0) {
      r4.y = (int)((float4(0,0,0,0)).z);
      r4.w = 1 + -1;
      r4.y = min((int)r4.y, (int)r4.w);
      r4.y = max(0, (int)r4.y);
      r4.y = RecoveredEntityValue(32/4);
    } else {
      r4.y = 0;
    }
    r12.xz = r12.xz * r4.yy;
  }
  r4.y = 1 + -r11.x;
  r4.y = r4.y + -r11.y;
  r4.y = r4.y + -r11.z;
  r4.y = r12.z * r4.y + r11.z;
  r4.w = r12.x + r12.y;
  r9.xy = r14.xy * r4.ww;
  r4.w = r9.z + r9.w;
  r4.w = r4.w * r12.x + r9.y;
  r9.y = r12.y * r9.z;
  r9.z = v7.x * r11.x;
  r10.w = -r11.x * v7.x + r11.x;
  r10.w = r11.y + r10.w;
  r11.xyz = r2.www ? (float3(_ShallowColor2.x,_ShallowColor2.y,_ShallowColor2.z)) : (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z));
  r11.xyz = r2.zzz ? (float3(_ShallowColor3.x,_ShallowColor3.y,_ShallowColor3.z)) : r11.xyz;
  r11.xyz = r2.yyy ? (float3(_ShallowColor4.x,_ShallowColor4.y,_ShallowColor4.z)) : r11.xyz;
  r11.xyz = r2.xxx ? (float3(_ShallowColor5.x,_ShallowColor5.y,_ShallowColor5.z)) : r11.xyz;
  r12.xzw = r2.www ? (float3(_ShadowColor2.x,_ShadowColor2.y,_ShadowColor2.z)) : (float3(_ShadowColor.x,_ShadowColor.y,_ShadowColor.z));
  r12.xzw = r2.zzz ? (float3(_ShadowColor3.x,_ShadowColor3.y,_ShadowColor3.z)) : r12.xzw;
  r12.xzw = r2.yyy ? (float3(_ShadowColor4.x,_ShadowColor4.y,_ShadowColor4.z)) : r12.xzw;
  r12.xzw = r2.xxx ? (float3(_ShadowColor5.x,_ShadowColor5.y,_ShadowColor5.z)) : r12.xzw;
  r13.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r14.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r15.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r16.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r17.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r18.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r11.w = 0.437249988 * r6.w;
  r11.w = min(1, r11.w);
  r19.x = r11.w * ((float4(0,0,0,0)).w) + -r11.w;
  r19.y = -r11.w * ((float4(0,0,0,0)).w) + r11.w;
  r19.xy = float2(1,-1) + r19.xy;
  r19.xy = (float2(_ShadowColorFadeByZ,_ShadowColorFadeByZ)) * r19.xy + float2(0,1);
  r11.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r11.xyz;
  r11.w = r11.x + r11.y;
  r11.w = r11.w + r11.z;
  r11.w = 0.333330005 * r11.w;
  r20.xyz = saturate(r11.xyz / r11.www);
  r11.xyz = r11.xyz * r19.yyy;
  r11.xyz = r20.xyz * r19.xxx + r11.xyz;
  r12.xzw = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r12.xzw;
  r11.w = r12.x + r12.z;
  r11.w = r11.w + r12.w;
  r11.w = 0.333330005 * r11.w;
  r20.xyz = saturate(r12.xzw / r11.www);
  r12.xzw = r12.xzw * r19.yyy;
  r12.xzw = r20.xyz * r19.xxx + r12.xzw;
  r13.xyz = r11.xyz * r13.xyz;
  r11.xyz = r11.xyz * r14.xyz;
  r14.xyz = r12.xzw * r15.xyz;
  r12.xzw = r12.xzw * r18.xyz;
  r15.xyz = float3(1.17549435e-38,1.17549435e-38,1.17549435e-38) + r5.xyz;
  r11.w = max(r15.x, r15.y);
  r11.w = max(r11.w, r15.z);
  r11.w = rcp(r11.w);
  if (r7.w != 0) {
    r13.w = (int)((float4(0,0,0,0)).z);
    r14.w = 1 + -1;
    r13.w = min((int)r14.w, (int)r13.w);
    r13.w = max(0, (int)r13.w);
    r13.w = RecoveredEntityValue(32/4);
  } else {
    r13.w = 0;
  }
  r14.w = 1 + -r8.z;
  r8.z = r13.w * r14.w + r8.z;
  r15.xyz = r8.zzz * r5.xyz;
  r8.z = min(1, r11.w);
  r18.xyz = r15.xyz * r8.zzz;
  r16.xyz = r16.xyz * r9.yyy;
  r16.xyz = r17.xyz * r4.www + r16.xyz;
  r16.xyz = r9.www * r12.yyy + r16.xyz;
  r14.xyz = r14.xyz * r10.www;
  r9.yzw = r12.xzw * r9.zzz + r14.xyz;
  r9.yzw = r11.xyz * r4.yyy + r9.yzw;
  r9.xyz = r13.xyz * r9.xxx + r9.yzw;
  r9.xyz = r9.xyz * r18.xyz;
  r9.xyz = r15.xyz * r16.xyz + r9.xyz;
  r9.xyz = r9.xyz + -r5.xyz;
  r5.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r9.xyz + r5.xyz;
  r4.y = cmp(0.5 < v7.z);
  if (r0.w == 0) {
    r9.xyz = r4.yyy ? r3.xyw : v2.xyz;
    r0.w = dot(r1.xyz, float3(0.289999992,0.600000024,0.109999999));
    r4.w = cmp(v7.z < 0.5);
    r11.xy = r0.ww * float2(0.287499994,0.400000006) + float2(1.4375,1);
    r8.z = dot(r10.xyz, r9.xyz);
    r9.x = r8.z + -r8.w;
    r9.x = saturate(-r9.x * 3 + 1);
    r9.y = r9.x + r9.x;
    r9.x = sqrt(r9.x);
    r9.x = r9.y * r9.x;
    r9.x = min(1, r9.x);
    r9.y = r8.w * 0.5 + 0.5;
    r9.z = saturate(r8.w);
    r9.x = r9.y * r9.x + -r9.z;
    r9.x = r9.x * 0.5 + r9.z;
    r8.z = saturate(r8.z);
    r9.y = max(r1.y, r1.z);
    r9.y = max(r9.y, r1.x);
    r9.z = cmp(1 < r9.y);
    r12.xyz = r1.xyz / r9.yyy;
    r9.yzw = r9.zzz ? r12.xyz : r1.xyz;
    r10.w = 1 + -r11.x;
    r9.x = r9.x * r10.w + r11.x;
    r9.yzw = log2(r9.yzw);
    r9.xyz = r9.xxx * r9.yzw;
    r9.xyz = exp2(r9.xyz);
    r11.xzw = r9.xyz + -r1.xyz;
    r11.xzw = r11.xzw * float3(0.5,0.5,0.5) + r1.xyz;
    r9.xyz = -r11.xzw + r9.xyz;
    r9.xyz = r8.zzz * r9.xyz + r11.xzw;
    r0.w = -r0.w * 0.0500000007 + 1.04999995;
    r11.xzw = log2(r1.xyz);
    r11.xyz = r11.yyy * r11.xzw;
    r11.xyz = exp2(r11.xyz);
    r11.xyz = r11.xyz * r0.www;
    r1.xyz = r4.www ? r9.xyz : r11.xyz;
  }
  r0.w = -r0.x * 0.959999979 + 0.959999979;
  r9.xyz = r1.xyz * r0.www;
  r11.xyz = float3(-0.0399999991,-0.0399999991,-0.0399999991) + r1.xyz;
  r11.xyz = r0.xxx * r11.xyz + float3(0.0399999991,0.0399999991,0.0399999991);
  r4.w = -r0.z * (_Glossiness) + 1;
  r4.w = r4.w * r4.w;
  r8.z = r4.w * 4 + 2;
  r9.w = r4.w * r4.w;
  r10.w = r4.w * r4.w + -1;
  r12.xyz = (float3((float4(RecoveredAmbient.rgb,0)).x,(float4(RecoveredAmbient.rgb,0)).y,(float4(RecoveredAmbient.rgb,0)).z)) + r5.xyz;
  r12.xyz = v8.xyz + r12.xyz;
  r11.w = dot(r12.xyz, float3(0.212672904,0.715152204,0.0721750036));
  r12.x = ((float4(1,10,0,0)).y) + -((float4(1,10,0,0)).x);
  r12.y = 1 / r12.x;
  r12.z = -((float4(1,10,0,0)).x) * r12.y + 1;
  r12.y = r11.w * r12.y + r12.z;
  r12.y = rcp(r12.y);
  r12.x = -r12.x * r12.y + ((float4(1,10,0,0)).y);
  r12.y = cmp(r11.w < ((float4(1,10,0,0)).x));
  r12.x = r12.y ? r11.w : r12.x;
  r11.w = 9.99999975e-05 + r11.w;
  r11.w = r12.x / r11.w;
  r12.xyz = r11.www * r5.xyz;
  r13.xyz = r2.www ? (float3(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z)) : (float3(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z));
  r13.xyz = r2.zzz ? (float3(_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z)) : r13.xyz;
  r13.xyz = r2.yyy ? (float3(_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z)) : r13.xyz;
  r13.xyz = r2.xxx ? (float3(_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z)) : r13.xyz;
  r12.w = r2.w ? (_HighlightShape2) : (_HighlightShape);
  r12.w = r2.z ? (_HighlightShape3) : r12.w;
  r12.w = r2.y ? (_HighlightShape4) : r12.w;
  r12.w = r2.x ? (_HighlightShape5) : r12.w;
  r13.w = cmp(0.5 < r12.w);
  if (r13.w != 0) {
    r3.z = saturate(r3.z * 1.5 + -0.5);
    r13.w = r2.w ? (_ShapeSoftness2) : (_ShapeSoftness);
    r13.w = r2.z ? (_ShapeSoftness3) : r13.w;
    r13.w = r2.y ? (_ShapeSoftness4) : r13.w;
    r13.w = r2.x ? (_ShapeSoftness5) : r13.w;
    r14.xyz = r6.xyz * r5.www + r10.xyz;
    r14.w = dot(r14.xyz, r14.xyz);
    r14.w = rsqrt(r14.w);
    r14.xyz = r14.xyz * r14.www;
    r14.x = saturate(dot(r3.xyw, r14.xyz));
    r3.z = r3.z * r3.z;
    r3.z = -r3.z * r14.x + 1;
    r3.z = r4.x + -r3.z;
    r13.w = max(9.99999975e-06, r13.w);
    r4.x = saturate(r3.z / r13.w);
  }
  r3.z = (_SpecIntensity) * r4.x;
  r13.xyz = r3.zzz * r13.xyz;
  r13.xyz = r13.xyz * r11.xyz;
  r3.z = cmp(r12.w < 0.5);
  r6.xyz = r6.xyz * r5.www + r10.xyz;
  r4.x = dot(r6.xyz, r6.xyz);
  r4.x = rsqrt(r4.x);
  r6.xyz = r6.xyz * r4.xxx;
  r4.x = r2.w ? (_SpecularRange2) : (_SpecularRange);
  r4.x = r2.z ? (_SpecularRange3) : r4.x;
  r4.x = r2.y ? (_SpecularRange4) : r4.x;
  r4.x = r2.x ? (_SpecularRange5) : r4.x;
  r5.w = r4.x * r8.w;
  r5.w = saturate(r5.w * 0.75 + 0.25);
  r12.w = dot(r3.xyw, r6.xyz);
  r12.w = r12.w * r4.x;
  r12.w = saturate(r12.w * 0.75 + 0.25);
  r6.x = dot(r10.xyz, r6.xyz);
  r4.x = r6.x * r4.x;
  r4.x = saturate(r4.x * 0.75 + 0.25);
  r6.x = r12.w * r12.w;
  r6.x = r6.x * r10.w + 1.00001001;
  r4.x = r4.x * r4.x;
  r6.x = r6.x * r6.x;
  r4.x = max(0.100000001, r4.x);
  r6.x = r6.x * r4.x;
  r6.x = r6.x * r8.z;
  r6.x = r9.w / r6.x;
  r0.z = saturate(-r0.z * (_Glossiness) + r6.x);
  r0.z = r0.z * r5.w;
  r4.w = max(9.99999975e-06, r4.w);
  r0.z = r0.z / r4.w;
  r4.w = r2.w ? (_ToonSpecular2) : (_ToonSpecular);
  r4.w = r2.z ? (_ToonSpecular3) : r4.w;
  r4.w = r2.y ? (_ToonSpecular4) : r4.w;
  r4.w = r2.x ? (_ToonSpecular5) : r4.w;
  r6.x = r2.w ? (_ModelSize2) : (_ModelSize);
  r6.x = r2.z ? (_ModelSize3) : r6.x;
  r6.x = r2.y ? (_ModelSize4) : r6.x;
  r6.x = r2.x ? (_ModelSize5) : r6.x;
  r4.w = r6.x * r4.w;
  r0.z = r4.w * r0.z;
  r0.z = saturate(10 * r0.z);
  r0.z = 100 * r0.z;
  r4.x = 0.166663334 / r4.x;
  r4.x = min(1, r4.x);
  r4.x = r4.x * r5.w;
  r4.x = 100 * r4.x;
  r0.z = r3.z ? r0.z : r4.x;
  r6.xyz = r0.zzz * r13.xyz;
  r13.xyz = r6.xyz * r12.xyz;
  r6.xyz = r6.xyz * r12.xyz + float3(-1,-1,-1);
  r6.xyz = max(float3(0,0,0), r6.xyz);
  r13.xyz = r9.xyz * r12.xyz + r13.xyz;
  r0.z = cmp((_Emission) >= 0.5);
  r14.xyz = r2.www ? (float3(_EmissionColor2.x,_EmissionColor2.y,_EmissionColor2.z)) : (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z));
  r14.xyz = r2.zzz ? (float3(_EmissionColor3.x,_EmissionColor3.y,_EmissionColor3.z)) : r14.xyz;
  r14.xyz = r2.yyy ? (float3(_EmissionColor4.x,_EmissionColor4.y,_EmissionColor4.z)) : r14.xyz;
  r14.xyz = r2.xxx ? (float3(_EmissionColor5.x,_EmissionColor5.y,_EmissionColor5.z)) : r14.xyz;
  r14.xyz = r14.xyz * r0.yyy;
  r14.xyz = r14.xyz * r1.xyz;
  r14.xyz = r0.zzz ? r14.xyz : 0;
  r0.y = r14.x + r14.y;
  r0.y = r0.y + r14.z;
  r15.xyz = v8.xyz * r11.www;
  r13.xyz = r15.xyz * r9.xyz + r13.xyz;
  if (r7.w != 0) {
    r0.z = (int)((float4(0,0,0,0)).z);
    r3.z = 1 + -1;
    r0.z = min((int)r3.z, (int)r0.z);
    r0.z = max(0, (int)r0.z);
    r16.x = RecoveredEntityValue(96/4);
    r16.y = RecoveredEntityValue(96/4+1);
    r16.z = RecoveredEntityValue(96/4+2);
    r17.x = RecoveredEntityValue(112/4);
    r17.y = RecoveredEntityValue(112/4+1);
    r17.z = RecoveredEntityValue(112/4+2);
  } else {
    r16.xyz = float3(0,0,0);
    r17.xyz = float3(0,0,0);
  }
  r0.z = cmp(0.5 < ((0.0)));
  r16.xyz = r1.www ? r16.xyz : r17.xyz;
  r16.xyz = r0.zzz ? float3(0.0500000007,0.0500000007,0.0500000007) : r16.xyz;
  r17.xyz = r11.www * r1.xyz;
  r13.xyz = r16.xyz * r17.xyz + r13.xyz;
  r6.xyz = r13.xyz + r6.xyz;
  r0.z = cmp(0.5 >= ((0.0)));
  if (r0.z != 0) {
    r0.z = dot(r7.xyz, r10.xyz);
    r0.z = saturate(-r0.z * 0.5 + 0.5);
    r1.x = r0.z * 0.800000012 + 0.200000003;
    r1.y = r3.y * 0.5 + 0.5;
    r3.z = r1.y * r1.y;
    r1.y = r1.w ? r1.y : r3.z;
    r1.y = -0.200000003 + r1.y;
    r1.y = saturate(1.25 * r1.y);
    r3.z = r1.y * -2 + 3;
    r1.y = r1.y * r1.y;
    r1.y = r3.z * r1.y;
    r3.z = r1.y * r1.y;
    r3.z = r3.z * r3.z;
    r3.z = r3.z * r1.y;
    r10.xyz = r1.www ? float3(1,0.300000012,-1) : float3(0.5,1,-0.5);
    r4.x = r10.y + r10.z;
    r3.z = r3.z * r4.x + r10.x;
    r1.y = r1.y * r3.z + -0.100000001;
    r1.y = (_RimGlowStyleForChara.x) * r1.y + 0.100000001;
    r3.z = r8.w * 0.5 + 0.5;
    r3.z = r3.z * r8.x;
    r3.z = r3.z * 1.39999998 + 0.100000001;
    if (r7.w != 0) {
      r4.x = (int)((float4(0,0,0,0)).z);
      r4.w = 1 + -1;
      r4.x = min((int)r4.x, (int)r4.w);
      r4.x = max(0, (int)r4.x);
      r4.x = RecoveredEntityValue(32/4);
    } else {
      r4.x = 0;
    }
    r4.x = r4.x * 0.399999976 + r8.y;
    r4.x = saturate(0.600000024 + r4.x);
    r1.x = r1.x * r1.y;
    r1.x = r1.x * r3.z;
    r1.x = r1.x * r4.x;
    r1.y = cmp(0 != v7.z);
    r3.z = saturate(-r7.y);
    r4.x = r4.z * (_Metallic) + 2.5;
    r1.y = r1.y ? 4.5 : r4.x;
    r1.y = r3.z * r1.y + -0.5;
    r1.y = (_RimGlowStyleForChara.y) * r1.y + 1;
    r1.x = r1.x * r1.y;
    r1.y = 0.0833333358 * r6.w;
    r1.y = min(1, r1.y);
    r4.xz = r1.yy * float2(-0.300000012,-0.300000012) + float2(0.5,0.600000024);
    r1.y = dot(r7.xyz, r3.xyw);
    r1.y = 1 + -r1.y;
    r4.xz = r1.yy + -r4.xz;
    r4.xz = saturate(float2(3.33333325,5.00000048) * r4.xz);
    r7.xy = r4.xz * float2(-2,-2) + float2(3,3);
    r4.xz = r4.xz * r4.xz;
    r4.xz = r7.xy * r4.xz;
    r1.y = r1.w ? r4.x : r4.z;
    r3.z = dot((float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)), float3(0.330000013,0.330000013,0.330000013));
    r4.xzw = (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) * (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
    r4.xzw = r4.xzw * r4.xzw;
    r4.xzw = r4.xzw * r4.xzw;
    r5.w = dot(r4.xzw, float3(0.699999988,0.699999988,0.699999988));
    r5.w = max(0.00999999978, r5.w);
    r5.w = rcp(r5.w);
    r3.z = r5.w * r3.z;
    r4.xzw = r3.zzz * r4.xzw + -r12.xyz;
    r4.xzw = r8.yyy * r4.xzw + r12.xyz;
    r0.z = r0.z * r0.z;
    r0.z = log2(r0.z);
    r0.z = 20 * r0.z;
    r0.z = exp2(r0.z);
    r7.xyz = r5.xyz * r11.www + -r4.xzw;
    r4.xzw = r0.zzz * r7.xyz + r4.xzw;
    r4.xzw = -r5.xyz * r11.www + r4.xzw;
    r4.xzw = (float3(_RimGlowStyleForChara.z,_RimGlowStyleForChara.z,_RimGlowStyleForChara.z)) * r4.xzw + r12.xyz;
    r0.z = r9.x + r9.y;
    r0.z = r1.z * r0.w + r0.z;
    r0.z = 0.330000013 * r0.z;
    r0.z = r0.z * r0.z;
    r0.z = (_RimGlowStyleForChara.w) * r0.z;
    r0.z = r0.z * -0.199999988 + 1;
    r9.xyz = saturate(r9.xyz);
    r5.xyz = log2(r9.xyz);
    r5.xyz = float3(0.200000003,0.200000003,0.200000003) * r5.xyz;
    r5.xyz = exp2(r5.xyz);
    r0.w = dot(r5.xyz, r5.xyz);
    r0.w = max(6.10351562e-05, r0.w);
    r0.w = rsqrt(r0.w);
    r5.xyz = r5.xyz * r0.www;
    r0.w = 48 * (_RimGlowIntensityForChara);
    r0.z = 0.100000001 * r0.z;
    r7.xyz = r0.zzz * r5.xyz;
    r5.xyz = -r0.zzz * r5.xyz + r11.xyz;
    r5.xyz = r0.xxx * r5.xyz + r7.xyz;
    r0.xzw = r5.xyz * r0.www;
    r1.x = r1.x * r1.y;
    r1.xyz = r1.xxx * r4.xzw;
    r0.xzw = r1.xyz * r0.xzw;
    r1.xyz = r2.www ? (float3(_RimGlowLightColor2.x,_RimGlowLightColor2.y,_RimGlowLightColor2.z)) : (float3(_RimGlowLightColor.x,_RimGlowLightColor.y,_RimGlowLightColor.z));
    r1.xyz = r2.zzz ? (float3(_RimGlowLightColor3.x,_RimGlowLightColor3.y,_RimGlowLightColor3.z)) : r1.xyz;
    r1.xyz = r2.yyy ? (float3(_RimGlowLightColor4.x,_RimGlowLightColor4.y,_RimGlowLightColor4.z)) : r1.xyz;
    r1.xyz = r2.xxx ? (float3(_RimGlowLightColor5.x,_RimGlowLightColor5.y,_RimGlowLightColor5.z)) : r1.xyz;
    r0.xzw = r1.xyz * r0.xzw;
    r1.x = saturate(r6.w * 0.200000003 + -1);
    r1.x = r1.x * -0.699999988 + 1;
    r2.xyz = r1.xxx * r0.xzw;
    r0.x = r2.x + r2.y;
    r0.x = r0.w * r1.x + r0.x;
    r0.x = r0.x * r0.x;
    r0.x = r0.x * 0.0500000007 + 1;
    r0.xzw = r2.xyz * r0.xxx;
    r1.x = r4.y ? 0.5 : 1;
    r0.xzw = r1.xxx * r0.xzw;
    r1.x = cmp(0.5 < ((float4(0,0,0,0)).w));
    r2.xyz = min(float3(0.699999988,0.699999988,0.699999988), r0.xzw);
    r0.xzw = r1.xxx ? r2.xyz : r0.xzw;
    r0.xzw = (float3(_RimGlowColorForChara.x,_RimGlowColorForChara.y,_RimGlowColorForChara.z)) * r0.xzw;
  } else {
    r0.xzw = float3(0,0,0);
  }
  r0.xzw = (float3(_Color.w,_Color.w,_Color.w)) * r0.xzw;
  r1.xyz = r15.xyz * float3(2,2,2) + float3(1,1,1);
  r2.xyz = r1.xyz * r0.xzw;
  r4.xyz = r6.xyz + r14.xyz;
  r2.x = dot(r2.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xzw = r0.xzw * r1.xyz + -r2.xxx;
  r0.xzw = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xzw + r2.xxx;
  r0.xzw = float3(-0.5,-0.5,-0.5) + r0.xzw;
  r0.xzw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xzw + float3(0.5,0.5,0.5);
  r0.xzw = max(float3(0,0,0), r0.xzw);
  r0.xzw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xzw;
  r1.x = dot(r4.xyz, float3(0.298999995,0.587000012,0.114));
  r2.xyz = r4.xyz + -r1.xxx;
  r1.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r2.xyz + r1.xxx;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r1.xyz + float3(0.5,0.5,0.5);
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r2.x = (_Override) * (_OverrideColor.w);
  r2.yzw = (float3(_OverrideColor.x,_OverrideColor.y,_OverrideColor.z)) + -r1.xyz;
  o0.xyz = r2.xxx * r2.yzw + r1.xyz;
  r1.x = -(_OverrideColor.w) * (_Override) + 1;
  r0.xzw = r1.xxx * r0.xzw;
  r0.xzw = max(float3(0,0,0), r0.xzw);
  r0.xzw = sqrt(r0.xzw);
  r0.xzw = float3(0.200000003,0.200000003,0.200000003) * r0.xzw;
  o1.xyz = min(float3(1,1,1), r0.xzw);
  o1.w = 0.333299994 * r0.y;
  o2.w = r1.w ? 0.340000004 : 0;
  o3.xyz = r3.xyw * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o0.w = 1;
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

#elif defined(_MATCAP_ON)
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
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8;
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
  r0.w = (unity_WorldTransformParams.w) * v2.w;
  r1.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r1.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r1.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r2.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r2.xyz;
  r2.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  r3.xyz = r2.yzx * r1.zxy;
  r3.xyz = r1.yzx * r2.zxy + -r3.xyz;
  o4.xyz = r3.xyz * r0.www;
  r0.w = v3.z * 255 + 0.5;
  r0.w = (int)r0.w;
  r0.w = (uint)r0.w >> 5;
  r0.w = (int)r0.w & 1;
  r0.w = (int)r0.w;
  r0.w = cmp(0 != r0.w);
  o7.y = r0.w ? 0 : v3.w;
  o7.z = r0.w ? 1.000000 : 0;
  r3.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])) * v0.yyyy;
  r3.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])) * v0.xxxx + r3.xyzw;
  r3.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])) * v0.zzzz + r3.xyzw;
  r3.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])) + r3.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[2][1],(unity_MatrixVP)[3][1])) * r3.yyyy;
  r4.xyzw = (float4((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[2][0],(unity_MatrixVP)[3][0])) * r3.xxxx + r4.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[2][2],(unity_MatrixVP)[3][2])) * r3.zzzz + r4.xyzw;
  o5.xyzw = (float4((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[2][3],(unity_MatrixVP)[3][3])) * r3.wwww + r4.xyzw;
  r0.w = cmp(0 < (unity_MotionVectorsParams.x));
  r3.xyz = r0.www ? v8.xyz : v0.xyz;
  r4.xyzw = (float4(unity_MatrixPreviousM[0][1],unity_MatrixPreviousM[1][1],unity_MatrixPreviousM[2][1],unity_MatrixPreviousM[3][1])) * r3.yyyy;
  r4.xyzw = (float4(unity_MatrixPreviousM[0][0],unity_MatrixPreviousM[1][0],unity_MatrixPreviousM[2][0],unity_MatrixPreviousM[3][0])) * r3.xxxx + r4.xyzw;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][2],unity_MatrixPreviousM[1][2],unity_MatrixPreviousM[2][2],unity_MatrixPreviousM[3][2])) * r3.zzzz + r4.xyzw;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][3],unity_MatrixPreviousM[1][3],unity_MatrixPreviousM[2][3],unity_MatrixPreviousM[3][3])) + r3.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[2][1],(unity_MatrixVP)[3][1])) * r3.yyyy;
  r4.xyzw = (float4((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[2][0],(unity_MatrixVP)[3][0])) * r3.xxxx + r4.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[2][2],(unity_MatrixVP)[3][2])) * r3.zzzz + r4.xyzw;
  o6.xyzw = (float4((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[2][3],(unity_MatrixVP)[3][3])) * r3.wwww + r4.xyzw;
  r0.w = cmp(0 < 1);
  if (r0.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r1.w = 1 + -1;
    r0.w = min((int)r1.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(52/4);
  } else {
    r0.w = 0;
  }
  o7.x = r0.w * -v3.w + 1;
  r0.w = min(4, ((float4(0,0,0,0)).x));
  r0.w = (int)r0.w;
  r1.w = cmp(0 < (int)r0.w);
  if (r1.w != 0) {
    r3.xyz = (float3(_AmbientLights[0].x,_AmbientLights[0].y,_AmbientLights[0].z)) + -r0.xyz;
    r1.w = dot(r3.xyz, r3.xyz);
    r1.w = max(1.17549435e-38, r1.w);
    r2.w = rsqrt(r1.w);
    r3.xyz = r3.xyz * r2.www;
    r4.y = (_AmbientLights[2].x) * r1.w;
    r2.w = cmp(-0.5 < (_AmbientLights[2].y));
    r5.x = 1 / r1.w;
    r5.y = r4.y * r4.y;
    r4.x = 1;
    r4.xy = r2.ww ? r5.xy : r4.xy;
    r1.w = cmp((_AmbientLights[2].y) < -1.5);
    r2.w = cmp(r4.y >= 1);
    r2.w = r2.w ? 1.000000 : 0;
    r1.w = r1.w ? r2.w : r4.y;
    r1.w = saturate(1 + -r1.w);
    r1.w = r1.w * r1.w;
    r1.w = r4.x * r1.w;
    r2.w = dot((float3(_AmbientLights[1].x,_AmbientLights[1].y,_AmbientLights[1].z)), r3.xyz);
    r2.w = saturate(r2.w * (_AmbientLights[2].z) + (_AmbientLights[2].w));
    r2.w = r2.w * r2.w;
    r1.w = r2.w * r1.w;
    r1.w = ((0.0)) * r1.w;
    r3.xyz = (float3(_AmbientLights[3].x,_AmbientLights[3].y,_AmbientLights[3].z)) * r1.www;
    r1.w = cmp(1 < (int)r0.w);
    if (r1.w != 0) {
      r4.xyz = (float3(_AmbientLights[4].x,_AmbientLights[4].y,_AmbientLights[4].z)) + -r0.xyz;
      r1.w = dot(r4.xyz, r4.xyz);
      r1.w = max(1.17549435e-38, r1.w);
      r2.w = rsqrt(r1.w);
      r4.xyz = r4.xyz * r2.www;
      r5.y = (_AmbientLights[6].x) * r1.w;
      r2.w = cmp(-0.5 < (_AmbientLights[6].y));
      r6.x = 1 / r1.w;
      r6.y = r5.y * r5.y;
      r5.x = 1;
      r5.xy = r2.ww ? r6.xy : r5.xy;
      r1.w = cmp((_AmbientLights[6].y) < -1.5);
      r2.w = cmp(r5.y >= 1);
      r2.w = r2.w ? 1.000000 : 0;
      r1.w = r1.w ? r2.w : r5.y;
      r1.w = saturate(1 + -r1.w);
      r1.w = r1.w * r1.w;
      r1.w = r5.x * r1.w;
      r2.w = dot((float3(_AmbientLights[5].x,_AmbientLights[5].y,_AmbientLights[5].z)), r4.xyz);
      r2.w = saturate(r2.w * (_AmbientLights[6].z) + (_AmbientLights[6].w));
      r2.w = r2.w * r2.w;
      r1.w = r2.w * r1.w;
      r1.w = ((0.0)) * r1.w;
      r4.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r1.www + r3.xyz;
      r1.w = cmp(2 < (int)r0.w);
      if (r1.w != 0) {
        r5.xyz = (float3(_AmbientLights[8].x,_AmbientLights[8].y,_AmbientLights[8].z)) + -r0.xyz;
        r1.w = dot(r5.xyz, r5.xyz);
        r1.w = max(1.17549435e-38, r1.w);
        r2.w = rsqrt(r1.w);
        r5.xyz = r5.xyz * r2.www;
        r6.y = (_AmbientLights[10].x) * r1.w;
        r2.w = cmp(-0.5 < (_AmbientLights[10].y));
        r7.x = 1 / r1.w;
        r7.y = r6.y * r6.y;
        r6.x = 1;
        r6.xy = r2.ww ? r7.xy : r6.xy;
        r1.w = cmp((_AmbientLights[10].y) < -1.5);
        r2.w = cmp(r6.y >= 1);
        r2.w = r2.w ? 1.000000 : 0;
        r1.w = r1.w ? r2.w : r6.y;
        r1.w = saturate(1 + -r1.w);
        r1.w = r1.w * r1.w;
        r1.w = r6.x * r1.w;
        r2.w = dot((float3(_AmbientLights[9].x,_AmbientLights[9].y,_AmbientLights[9].z)), r5.xyz);
        r2.w = saturate(r2.w * (_AmbientLights[10].z) + (_AmbientLights[10].w));
        r2.w = r2.w * r2.w;
        r1.w = r2.w * r1.w;
        r1.w = ((0.0)) * r1.w;
        r5.xyz = (float3(_AmbientLights[11].x,_AmbientLights[11].y,_AmbientLights[11].z)) * r1.www + r4.xyz;
        r0.w = cmp(3 < (int)r0.w);
        if (r0.w != 0) {
          r6.xyz = (float3(_AmbientLights[12].x,_AmbientLights[12].y,_AmbientLights[12].z)) + -r0.xyz;
          r0.w = dot(r6.xyz, r6.xyz);
          r0.w = max(1.17549435e-38, r0.w);
          r1.w = rsqrt(r0.w);
          r6.xyz = r6.xyz * r1.www;
          r7.y = (_AmbientLights[14].x) * r0.w;
          r1.w = cmp(-0.5 < (_AmbientLights[14].y));
          r8.x = 1 / r0.w;
          r8.y = r7.y * r7.y;
          r7.x = 1;
          r7.xy = r1.ww ? r8.xy : r7.xy;
          r0.w = cmp((_AmbientLights[14].y) < -1.5);
          r1.w = cmp(r7.y >= 1);
          r1.w = r1.w ? 1.000000 : 0;
          r0.w = r0.w ? r1.w : r7.y;
          r0.w = saturate(1 + -r0.w);
          r0.w = r0.w * r0.w;
          r0.w = r7.x * r0.w;
          r1.w = dot((float3(_AmbientLights[13].x,_AmbientLights[13].y,_AmbientLights[13].z)), r6.xyz);
          r1.w = saturate(r1.w * (_AmbientLights[14].z) + (_AmbientLights[14].w));
          r1.w = r1.w * r1.w;
          r0.w = r1.w * r0.w;
          r0.w = ((0.0)) * r0.w;
          o8.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r0.www + r5.xyz;
        } else {
          o8.xyz = r5.xyz;
        }
      } else {
        o8.xyz = r4.xyz;
      }
    } else {
      o8.xyz = r3.xyz;
    }
  } else {
    o8.xyz = float3(0,0,0);
  }
  o0.xy = v4.xy;
  o0.zw = v7.xy;
  o1.xy = v6.xy;
  o1.zw = float2(0,0);
  o2.w = r0.x;
  o2.xyz = r1.xyz;
  o3.w = r0.y;
  o3.xyz = r2.xyz;
  o4.w = r0.z;
  o7.w = 0;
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
Texture2D<float4> _MatCapTex5;
float4 _MatCapReractParams5;
float4 _MatCapParams5;
float4 _MatCapColorTint5;
Texture2D<float4> _MatCapTex4;
float4 _MatCapReractParams4;
float4 _MatCapParams4;
float4 _MatCapColorTint4;
Texture2D<float4> _MatCapTex3;
float4 _MatCapReractParams3;
float4 _MatCapParams3;
float4 _MatCapColorTint3;
Texture2D<float4> _MatCapTex2;
float4 _MatCapReractParams2;
float4 _MatCapParams2;
float4 _MatCapColorTint2;
Texture2D<float4> _MatCapTex;
float4 _MatCapReractParams;
float4 _MatCapParams;
float4 _MatCapColorTint;
float4 RecoveredMatCapTint(int i) { if(i==0) return _MatCapColorTint; if(i==1) return _MatCapColorTint2; if(i==2) return _MatCapColorTint3; if(i==3) return _MatCapColorTint4; if(i==4) return _MatCapColorTint5; return 0; }
float4 RecoveredMatCapParams(int i) { if(i==0) return float4(0,_MatCapParams.xyz); if(i==1) return float4(1,_MatCapParams2.xyz); if(i==2) return float4(2,_MatCapParams3.xyz); if(i==3) return float4(3,_MatCapParams4.xyz); if(i==4) return float4(4,_MatCapParams5.xyz); return 0; }
float4 RecoveredMatCapBlend(int i) { if(i==0) return float4(_MatCapParams.w,_MatCapReractParams.w,_MatCapReractParams.yz); if(i==1) return float4(_MatCapParams2.w,_MatCapReractParams2.w,_MatCapReractParams2.yz); if(i==2) return float4(_MatCapParams3.w,_MatCapReractParams3.w,_MatCapReractParams3.yz); if(i==3) return float4(_MatCapParams4.w,_MatCapReractParams4.w,_MatCapReractParams4.yz); if(i==4) return float4(_MatCapParams5.w,_MatCapReractParams5.w,_MatCapReractParams5.yz); return 0; }
float4 RecoveredMatCapRefract(int i) { if(i==0) return float4(1,1,0,0); if(i==1) return float4(1,1,0,0); if(i==2) return float4(1,1,0,0); if(i==3) return float4(1,1,0,0); if(i==4) return float4(1,1,0,0); return 0; }
SamplerState sampler_RecoveredMatCap_Linear_Clamp;
float4 RecoveredMatCapSample(float3 uv) { if(uv.z<0.5) return _MatCapTex.Sample(sampler_RecoveredMatCap_Linear_Clamp,uv.xy); if(uv.z<1.5) return _MatCapTex2.Sample(sampler_RecoveredMatCap_Linear_Clamp,uv.xy); if(uv.z<2.5) return _MatCapTex3.Sample(sampler_RecoveredMatCap_Linear_Clamp,uv.xy); if(uv.z<3.5) return _MatCapTex4.Sample(sampler_RecoveredMatCap_Linear_Clamp,uv.xy); if(uv.z<4.5) return _MatCapTex5.Sample(sampler_RecoveredMatCap_Linear_Clamp,uv.xy); return 0; }













float3 _RimGlowColorForChara;
float _RimGlowIntensityForChara;
float4 _RimGlowStyleForChara;
float4 _PerObjectShadowAtlas_TexelSize;
float4x4 _GlobalTimeParamsA;
float4x4 _GlobalTimeParamsB;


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
float4 _ShallowColor2;
float4 _ShallowColor3;
float4 _ShallowColor4;
float4 _ShallowColor5;
float4 _ShadowColor;
float4 _ShadowColor2;
float4 _ShadowColor3;
float4 _ShadowColor4;
float4 _ShadowColor5;
float4 _SpecularColor;
float4 _SpecularColor2;
float4 _SpecularColor3;
float4 _SpecularColor4;
float4 _SpecularColor5;
float4 _EmissionColor;
float4 _EmissionColor2;
float4 _EmissionColor3;
float4 _EmissionColor4;
float4 _EmissionColor5;
float4 _RimGlowLightColor;
float4 _RimGlowLightColor2;
float4 _RimGlowLightColor3;
float4 _RimGlowLightColor4;
float4 _RimGlowLightColor5;
int _SkinMatId;
float _ShadowColorFadeByZ;
float _ReceiveShadows;
float _AlbedoSmoothness;
float _AlbedoSmoothness2;
float _AlbedoSmoothness3;
float _AlbedoSmoothness4;
float _AlbedoSmoothness5;
float _ShadowNormalBias;
float _IgnoreTimeScale;
float _UseOverlayTex;
float _OverlayTexScale;
float _BumpScale;
float _Metallic;
float _Glossiness;
float _ToonSpecular;
float _ToonSpecular2;
float _ToonSpecular3;
float _ToonSpecular4;
float _ToonSpecular5;
float _SpecularRange;
float _SpecularRange2;
float _SpecularRange3;
float _SpecularRange4;
float _SpecularRange5;
float _HighlightShape;
float _HighlightShape2;
float _HighlightShape3;
float _HighlightShape4;
float _HighlightShape5;
float _ShapeSoftness;
float _ShapeSoftness2;
float _ShapeSoftness3;
float _ShapeSoftness4;
float _ShapeSoftness5;
float _SpecIntensity;
float _Emission;
float _UseMatCapMask;
float _DoubleSided;
float _SymmetryUV;
float _MarkAsIgnisFatuusMask;
float _MarkAsGhostMask;
float _MarkAsVfxMask;
float _Override;
float _PerObjectShadowIntensity;
float _PerObjectShadowIntensity2;
float _PerObjectShadowIntensity3;
float _PerObjectShadowIntensity4;
float _PerObjectShadowIntensity5;
float _ModelSize;
float _ModelSize2;
float _ModelSize3;
float _ModelSize4;
float _ModelSize5;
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

Texture2DArray<float4> _MatCap2DArray;

Texture2D<float4> _OtherDataTex2;

Texture2D<float4> _OtherDataTex;

Texture2D<float4> _LightTex;

Texture2D<float4> _MainTex;

Texture2D<float4> _CharacterOverlayTex;

struct t1_t {
  float val[32];
};


Texture2DArray<float4> _MainLightShadowmapTexture;

SamplerState sampler_MatCap2DArray;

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
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v10.x ? 1 : -1;
  r0.y = cmp(0.5 < (unity_MotionVectorsParams.y));
  r0.zw = v5.xy / v5.ww;
  r1.xy = v6.xy / v6.ww;
  r1.xy = -r1.xy + r0.zw;
  r0.zw = float2(0.5,-0.5) * r1.xy;
  r0.zw = sqrt(abs(r0.zw));
  r1.z = -r1.y;
  r1.yw = cmp(float2(0,0) < r1.xz);
  r1.xz = cmp(r1.xz < float2(0,0));
  r1.xy = (int2)-r1.yw + (int2)r1.xz;
  r1.xy = (int2)r1.xy;
  r0.zw = r1.xy * r0.zw;
  r0.zw = r0.zw * float2(0.5,0.5) + float2(0.498039216,0.498039216);
  o2.xy = r0.yy ? r0.zw : float2(0.497999996,0.497999996);
  r0.y = cmp((_EntityInfo.x) == 1.000000);
  r0.zw = cmp(float2(0,0) != (float2(_MarkAsGhostMask,_MarkAsIgnisFatuusMask)));
  r1.x = cmp(0 != (_MarkAsVfxMask));
  r1.y = cmp(0 != ((float4(1,1,0,0)).w));
  bitmask.x = ((~(-1 << 1)) << 3) & 0xffffffff;  r1.x = (((uint)r1.x << 3) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.y = ((~(-1 << 1)) << 4) & 0xffffffff;  r1.y = (((uint)r1.y << 4) & bitmask.y) | ((uint)0 & ~bitmask.y);
  r1.x = (int)r1.y + (int)r1.x;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r0.y = (((uint)r0.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.w = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.w = (((uint)r0.w << 1) & bitmask.w) | ((uint)0 & ~bitmask.w);
  r0.y = (int)r1.x + (int)r0.y;
  r0.y = (int)r0.y + (int)r0.w;
  bitmask.y = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.y = (((uint)r0.z << 0) & bitmask.y) | ((uint)r0.y & ~bitmask.y);
  r0.y = (uint)r0.y;
  o2.z = 0.00392156886 * r0.y;
  r0.yz = cmp(float2(0.5,0.5) < (float2(_DoubleSided,_SymmetryUV)));
  r0.w = cmp((int)v10.x == 0);
  r0.y = r0.w ? r0.y : 0;
  r0.w = cmp(1 < v0.z);
  r0.z = r0.w ? r0.z : 0;
  r0.z = (int)r0.z | (int)r0.y;
  r0.zw = r0.zz ? v0.zw : v0.xy;
  r1.xyz = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.zw, ((0.0))).xyz;
  r2.xyz = (float3(_Color.x,_Color.y,_Color.z)) * r1.xyz;
  r0.yz = r0.yy ? v0.zw : v0.xy;
  r3.xyz = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).xyz;
  r3.xyz = saturate(r3.xyz);
  r3.xyz = r3.xyz * float3(2,2,2) + float3(-1.00399995,-1.00399995,-1);
  r3.xy = (float2(_BumpScale,_BumpScale)) * r3.xy;
  r0.w = dot(r3.xy, r3.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r0.x = r0.w * r0.x;
  r4.xyz = v4.xyz * r3.yyy;
  r3.xyw = r3.xxx * v3.xyz + r4.xyz;
  r3.xyw = r0.xxx * v2.xyz + r3.xyw;
  r0.x = dot(r3.xyw, r3.xyw);
  r0.x = rsqrt(r0.x);
  r3.xyw = r3.xyw * r0.xxx;
  r4.xyz = _OtherDataTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).zxy;
  r4.xyz = saturate(r4.xyz);
  r0.x = (_Metallic) * r4.z;
  r0.yzw = _OtherDataTex2.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).xyz;
  r0.yzw = saturate(r0.yzw);
  r5.xy = cmp(float2(0.5,0.5) < (float2(_Emission,_UseMatCapMask)));
  r1.w = r5.y ? r5.x : 0;
  r2.w = -0.200000003 + r0.w;
  r2.w = 1.25 * r2.w;
  r2.w = max(0, r2.w);
  r2.w = r1.w ? r2.w : r0.w;
  r2.w = r5.x ? r2.w : 0;
  r4.w = 5 * r4.y;
  r4.w = floor(r4.w);
  r4.w = 4 + -r4.w;
  r4.w = max(0, r4.w);
  r4.w = (int)r4.w;
  r5.x = cmp((int)r4.w == asint((asfloat(_SkinMatId))));
  r5.y = r5.x ? 0.000000 : 0;
  r5.z = cmp(0.5 < (_UseOverlayTex));
  r6.xy = (float2(_OverlayTexScale,_OverlayTexScale)) * v0.xy;
  r6.xyz = lerp(float3(0.5,0.5,0.5),_CharacterOverlayTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r6.xy, ((0.0))).xyz,RecoveredOverlayStrength);
  r1.xyz = r1.xyz * (float3(_Color.x,_Color.y,_Color.z)) + r6.xyz;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = r5.zzz ? r1.xyz : r2.xyz;
  r6.xyzw = cmp(r4.yyyy < float4(0.200000003,0.400000006,0.600000024,0.800000012));
  r2.x = r6.w ? (_AlbedoSmoothness2) : (_AlbedoSmoothness);
  r2.x = r6.z ? (_AlbedoSmoothness3) : r2.x;
  r2.x = r6.y ? (_AlbedoSmoothness4) : r2.x;
  r2.x = r6.x ? (_AlbedoSmoothness5) : r2.x;
  r7.x = v2.w;
  r7.y = v3.w;
  r7.z = v4.w;
  r8.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r7.xyz;
  r2.y = dot(r8.xyz, r8.xyz);
  r2.z = max(1.17549435e-38, r2.y);
  r2.z = rsqrt(r2.z);
  r9.xyz = r8.xyz * r2.zzz;
  r4.y = sqrt(r2.y);
  r5.z = cmp(0 < 1);
  if (r5.z != 0) {
    r5.w = (int)((float4(0,0,0,0)).z);
    r7.w = 1 + -1;
    r5.w = min((int)r7.w, (int)r5.w);
    r5.w = max(0, (int)r5.w);
    r10.x = RecoveredEntityValue(0/4);
    r10.y = RecoveredEntityValue(0/4+1);
    r10.z = RecoveredEntityValue(0/4+2);
    r10.w = RecoveredEntityValue(0/4+3);
    r11.x = RecoveredEntityValue(16/4);
    r11.y = RecoveredEntityValue(16/4+1);
    r11.z = RecoveredEntityValue(16/4+2);
    r11.w = RecoveredEntityValue(16/4+3);
    r12.y = RecoveredEntityValue(32/4);
    r12.x = r11.w;
  } else {
    r12.xy = float2(0,0);
    r10.xyzw = float4(0,0,0,0);
    r11.xyz = float3(0,0,0);
  }
  r11.xyz = r11.xyz + -r7.xyz;
  r5.w = dot(r11.xyz, r11.xyz);
  r5.w = max(1.17549435e-38, r5.w);
  r7.w = rsqrt(r5.w);
  r8.w = r10.w * r10.w;
  r5.w = r5.w / r8.w;
  r5.w = 1 + -r5.w;
  r5.w = max(0, r5.w);
  r10.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r10.xyz;
  r10.xyz = r5.www * r10.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r8.w = -1 + r5.w;
  r5.w = r5.w * r8.w + 1;
  r8.w = cmp(0.5 < ((0.0)));
  if (r8.w != 0) {
    r8.w = r6.w ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
    r8.w = r6.z ? (_PerObjectShadowIntensity3) : r8.w;
    r8.w = r6.y ? (_PerObjectShadowIntensity4) : r8.w;
    r8.w = r6.x ? (_PerObjectShadowIntensity5) : r8.w;
    r13.xyz = r3.xyw * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + r7.xyz;
    r13.xyz = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r13.xyz;
    r14.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r13.yyy;
    r13.xyw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r13.xxx + r14.xyz;
    r13.xyz = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r13.zzz + r13.xyw;
    r13.xyz = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r13.xyz;
    r12.zw = r13.xy * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
    r13.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r12.zw;
    r9.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xy, r13.z).x;
    r14.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r12.zwzw;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r14.xy, r13.z).x;
    r9.w = r10.w + r9.w;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r14.zw, r13.z).x;
    r9.w = r10.w + r9.w;
    r13.xy = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r12.zw;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xy, r13.z).x;
    r9.w = r10.w + r9.w;
    r14.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r12.zwzw;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r14.xy, r13.z).x;
    r9.w = r10.w + r9.w;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r14.zw, r13.z).x;
    r9.w = r10.w + r9.w;
    r14.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r12.zwzw;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r14.xy, r13.z).x;
    r9.w = r10.w + r9.w;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r14.zw, r13.z).x;
    r9.w = r10.w + r9.w;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r13.z).x;
    r9.w = r10.w + r9.w;
    r9.w = r9.w * 0.111100003 + -1;
    r8.w = r9.w * r8.w;
    r8.w = (_PerObjectShadowData.x) * r8.w;
    r13.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + r7.xyz;
    r14.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + r7.xyz;
    r15.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + r7.xyz;
    r16.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + r7.xyz;
    r13.x = dot(r13.xyz, r13.xyz);
    r13.y = dot(r14.xyz, r14.xyz);
    r13.z = dot(r15.xyz, r15.xyz);
    r13.w = dot(r16.xyz, r16.xyz);
    r13.xyzw = cmp(r13.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r14.xyzw = r13.xyzw ? float4(1,1,1,1) : 0;
    r13.xyz = r13.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r13.xyz = r14.yzw + r13.xyz;
    r14.yzw = max(float3(0,0,0), r13.xyz);
    r9.w = dot(r14.xyzw, float4(4,3,2,1));
    r13.z = 4 + -r9.w;
    r9.w = (uint)r13.z;
    r9.w = (uint)r9.w << 2;
    r14.xyz = RecoveredCB2((int)(r9.w+1)).xyz * v3.www;
    r14.xyz = RecoveredCB2((int)(r9.w+0)).xyz * v2.www + r14.xyz;
    r14.xyz = RecoveredCB2((int)(r9.w+2)).xyz * v4.www + r14.xyz;
    r14.xyz = RecoveredCB2((int)(r9.w+3)).xyz + r14.xyz;
    r12.zw = float2(1024,1024) * r14.xy;
    r12.zw = frac(r12.zw);
    r9.w = dot(r12.zw, float2(12.9898005,78.2330017));
    r9.w = sin(r9.w);
    r9.w = 43758.5469 * r9.w;
    r9.w = frac(r9.w);
    sincos(r9.w, r15.x, r16.x);
    r17.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r15.xz = r15.xx;
    r15.yw = r16.xx;
    r15.xyzw = r15.xyzw * r17.xyzw;
    r16.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r9.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r16.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r16.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r16.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r16.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r16.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r16.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r16.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r16.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r16.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r15.xyzw;
    r12.zw = r16.xz + r16.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r15.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r15.xyzw;
    r12.zw = r15.xz + r15.yw;
    r13.xy = r12.zw + r14.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xyz, r14.z).x;
    r9.w = r10.w + r9.w;
    r9.w = (_MainLightShadowParamsNew.x) * r9.w;
    r10.w = 1 + -(_MainLightShadowParamsNew.x);
    r9.w = r9.w * 0.0908999965 + r10.w;
    r10.w = cmp(0 >= r14.z);
    r11.w = cmp(r14.z >= 1);
    r10.w = (int)r10.w | (int)r11.w;
    r9.w = r10.w ? 1 : r9.w;
    r10.w = 1 + -r12.x;
    r10.w = (_EntityInfo.y) * r10.w + r12.x;
    r9.w = r10.w * r9.w;
    r10.w = saturate(r12.y * 2 + -1);
    r11.w = ((float4(_MainLightColor.rgb,1)).w) * r10.w;
    r12.x = cmp(0.5 < (_PerObjectShadowData.x));
    r8.w = r10.w * r8.w + 1;
    r8.w = min(1, r8.w);
    r8.w = r12.x ? r8.w : 1;
    r8.w = r8.w * r9.w;
    r9.w = 1 + -(_ReceiveShadows);
    r9.w = r8.w * (_ReceiveShadows) + r9.w;
    r10.w = (_ReceiveShadows) * r11.w;
    r11.w = -r11.w * (_ReceiveShadows) + 1;
    r8.w = r8.w * r10.w + r11.w;
  } else {
    r9.w = 1;
    r8.w = 1;
  }
  r10.w = saturate(2.5 * ((float4(0,0,0,0)).w));
  r11.w = 1 + -r10.w;
  r8.w = r11.w * r8.w + r10.w;
  r10.xyz = float3(-0.800000012,-0.800000012,-0.800000012) + r10.xyz;
  r10.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r10.xyz + float3(0.800000012,0.800000012,0.800000012);
  r2.y = rsqrt(r2.y);
  r12.xyz = r8.xyz * r2.yyy;
  r11.xyz = r11.xyz * r7.www + -r12.xyz;
  r11.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r11.xyz + r12.xyz;
  r2.y = cmp(((float4(0,0,0,0)).w) != 0.000000);
  r7.x = dot((float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)), r7.xyz);
  r7.x = saturate(-((float4(0,0,0,0)).w) + r7.x);
  r7.yzw = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) * r10.xyz;
  r12.xyz = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r10.xyz;
  r12.xyz = -r10.xyz * (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r12.xyz;
  r7.yzw = (float3((float4(1,1,1,0)).w,(float4(1,1,1,0)).w,(float4(1,1,1,0)).w)) * r12.xyz + r7.yzw;
  r7.yzw = r7.yzw + -r10.xyz;
  r7.xyz = r7.xxx * r7.yzw + r10.xyz;
  r7.xyz = r2.yyy ? r7.xyz : r10.xyz;
  r2.x = max(9.99999975e-06, r2.x);
  r2.y = rcp(r2.x);
  r7.w = dot(r3.xyw, r11.xyz);
  r10.x = 1 + r7.w;
  r10.y = 3 * r11.y;
  r10.y = min(1, r10.y);
  r10.y = -r10.y * 0.5 + r3.y;
  r10.y = saturate(1.5 + r10.y);
  r10.x = r10.x * r10.y + -1;
  r10.x = r10.x + -r7.w;
  r10.x = v7.y * r10.x + r7.w;
  r3.z = r3.z * 2 + r10.x;
  r10.x = 3 * r3.z;
  r12.xy = float2(1.5,4.5) * r2.xx;
  r10.yz = r3.zz * float2(3,3) + -r12.xy;
  r10.xyz = float3(3,1,-1) + r10.xyz;
  r2.x = -r2.x * 3 + 2;
  r10.xyw = r10.xyz / r2.xxx;
  r12.xyz = float3(1,1,1) + -r10.xyw;
  r13.xyz = float3(0.333299994,-0.333299994,-0.333299994) + r3.zzz;
  r13.xyz = r2.yyy * r13.xyz + float3(0.5,0.5,-0.5);
  r14.xyz = float3(1,1,1) + -r13.xyz;
  r15.xy = min(r14.yx, r10.yx);
  r10.xz = min(r13.xz, r12.yz);
  r15.z = r12.x;
  r15.w = r10.x;
  r12.xyz = saturate(r15.zyw);
  r15.y = saturate(min(r14.z, r13.y));
  r15.x = saturate(r15.x);
  r10.zw = saturate(r10.zw);
  r2.x = r9.w + -r8.w;
  r2.x = (_EntityInfo.y) * r2.x + r8.w;
  r13.xyzw = r2.xxxx * float4(2,2,-2,-2) + float4(0,-1,1,2);
  r13.x = saturate(min(r13.x, r13.w));
  r13.yz = saturate(r13.yz);
  r2.x = cmp(0.5 < (_EntityInfo.y));
  if (r2.x != 0) {
    if (r5.z != 0) {
      r2.x = (int)((float4(0,0,0,0)).z);
      r2.y = 1 + -1;
      r2.x = min((int)r2.x, (int)r2.y);
      r2.x = max(0, (int)r2.x);
      r2.x = RecoveredEntityValue(32/4);
    } else {
      r2.x = 0;
    }
    r2.x = ((float4(_MainLightColor.rgb,1)).w) * r2.x;
    r14.y = r13.x * r2.x;
    r10.xy = -r13.zx * r2.xx + r13.zx;
    r2.y = r10.x + r10.y;
    r14.z = r13.y + r2.y;
    if (r5.z != 0) {
      r2.y = (int)((float4(0,0,0,0)).z);
      r10.x = 1 + -1;
      r2.y = min((int)r10.x, (int)r2.y);
      r2.y = max(0, (int)r2.y);
      r2.y = RecoveredEntityValue(28/4);
    } else {
      r2.y = 0;
    }
    r13.xy = r14.yz * r2.yy;
    r10.xy = -r14.yz * r2.yy + r14.yz;
    r2.y = r10.x + r10.y;
    r13.z = r13.z * r2.x + r2.y;
  } else {
    if (r5.z != 0) {
      r2.x = (int)((float4(0,0,0,0)).z);
      r2.y = 1 + -1;
      r2.x = min((int)r2.x, (int)r2.y);
      r2.x = max(0, (int)r2.x);
      r2.x = RecoveredEntityValue(32/4);
    } else {
      r2.x = 0;
    }
    r13.xz = r13.xz * r2.xx;
  }
  r2.x = 1 + -r12.x;
  r2.x = r2.x + -r12.y;
  r2.x = r2.x + -r12.z;
  r2.x = r13.z * r2.x + r12.z;
  r2.y = r13.x + r13.y;
  r10.xy = r15.xy * r2.yy;
  r2.y = r10.z + r10.w;
  r2.y = r2.y * r13.x + r10.y;
  r10.y = r13.y * r10.z;
  r10.z = v7.x * r12.x;
  r11.w = -r12.x * v7.x + r12.x;
  r11.w = r12.y + r11.w;
  r12.xyz = r6.www ? (float3(_ShallowColor2.x,_ShallowColor2.y,_ShallowColor2.z)) : (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z));
  r12.xyz = r6.zzz ? (float3(_ShallowColor3.x,_ShallowColor3.y,_ShallowColor3.z)) : r12.xyz;
  r12.xyz = r6.yyy ? (float3(_ShallowColor4.x,_ShallowColor4.y,_ShallowColor4.z)) : r12.xyz;
  r12.xyz = r6.xxx ? (float3(_ShallowColor5.x,_ShallowColor5.y,_ShallowColor5.z)) : r12.xyz;
  r13.xzw = r6.www ? (float3(_ShadowColor2.x,_ShadowColor2.y,_ShadowColor2.z)) : (float3(_ShadowColor.x,_ShadowColor.y,_ShadowColor.z));
  r13.xzw = r6.zzz ? (float3(_ShadowColor3.x,_ShadowColor3.y,_ShadowColor3.z)) : r13.xzw;
  r13.xzw = r6.yyy ? (float3(_ShadowColor4.x,_ShadowColor4.y,_ShadowColor4.z)) : r13.xzw;
  r13.xzw = r6.xxx ? (float3(_ShadowColor5.x,_ShadowColor5.y,_ShadowColor5.z)) : r13.xzw;
  r14.xyz = r5.xxx ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r15.xyz = r5.xxx ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r16.xyz = r5.xxx ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r17.xyz = r5.xxx ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r18.xyz = r5.xxx ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r19.xyz = r5.xxx ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r12.w = 0.437249988 * r4.y;
  r12.w = min(1, r12.w);
  r20.x = r12.w * ((float4(0,0,0,0)).w) + -r12.w;
  r20.y = -r12.w * ((float4(0,0,0,0)).w) + r12.w;
  r20.xy = float2(1,-1) + r20.xy;
  r20.xy = (float2(_ShadowColorFadeByZ,_ShadowColorFadeByZ)) * r20.xy + float2(0,1);
  r12.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r12.xyz;
  r12.w = r12.x + r12.y;
  r12.w = r12.w + r12.z;
  r12.w = 0.333330005 * r12.w;
  r21.xyz = saturate(r12.xyz / r12.www);
  r12.xyz = r12.xyz * r20.yyy;
  r12.xyz = r21.xyz * r20.xxx + r12.xyz;
  r13.xzw = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r13.xzw;
  r12.w = r13.x + r13.z;
  r12.w = r12.w + r13.w;
  r12.w = 0.333330005 * r12.w;
  r21.xyz = saturate(r13.xzw / r12.www);
  r13.xzw = r13.xzw * r20.yyy;
  r13.xzw = r21.xyz * r20.xxx + r13.xzw;
  r14.xyz = r12.xyz * r14.xyz;
  r12.xyz = r12.xyz * r15.xyz;
  r15.xyz = r13.xzw * r16.xyz;
  r13.xzw = r13.xzw * r19.xyz;
  r16.xyz = float3(1.17549435e-38,1.17549435e-38,1.17549435e-38) + r7.xyz;
  r12.w = max(r16.x, r16.y);
  r12.w = max(r12.w, r16.z);
  r12.w = rcp(r12.w);
  if (r5.z != 0) {
    r14.w = (int)((float4(0,0,0,0)).z);
    r15.w = 1 + -1;
    r14.w = min((int)r15.w, (int)r14.w);
    r14.w = max(0, (int)r14.w);
    r14.w = RecoveredEntityValue(32/4);
  } else {
    r14.w = 0;
  }
  r15.w = 1 + -r5.w;
  r5.w = r14.w * r15.w + r5.w;
  r16.xyz = r7.xyz * r5.www;
  r5.w = min(1, r12.w);
  r19.xyz = r16.xyz * r5.www;
  r17.xyz = r17.xyz * r10.yyy;
  r17.xyz = r18.xyz * r2.yyy + r17.xyz;
  r17.xyz = r10.www * r13.yyy + r17.xyz;
  r15.xyz = r15.xyz * r11.www;
  r10.yzw = r13.xzw * r10.zzz + r15.xyz;
  r10.yzw = r12.xyz * r2.xxx + r10.yzw;
  r10.xyz = r14.xyz * r10.xxx + r10.yzw;
  r10.xyz = r10.xyz * r19.xyz;
  r10.xyz = r16.xyz * r17.xyz + r10.xyz;
  r10.xyz = r10.xyz + -r7.xyz;
  r7.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r10.xyz + r7.xyz;
  r2.x = cmp(((1.0)) >= 0.5);
  if (r2.x != 0) {
    r2.x = cmp(RecoveredMatCapParams(((int)(r4.w+10)-10)).x < 50);
    if (r2.x != 0) {
      r2.x = 5.0999999 * r0.w;
      r2.x = min(1, r2.x);
      r2.y = cmp(0.200000003 >= r0.w);
      r2.y = r2.y ? 1.000000 : 0;
      r2.x = r2.x * r2.y;
      r0.w = r1.w ? r2.x : r0.w;
      r1.w = cmp((_UseMatCapMask) >= 0.5);
      r1.w = r1.w ? 1.000000 : 0;
      r0.w = -1 + r0.w;
      r0.w = r1.w * r0.w + 1;
      r2.xy = (float2(unity_MatrixV[0][1],unity_MatrixV[1][1])) * r3.yy;
      r2.xy = (float2(unity_MatrixV[0][0],unity_MatrixV[1][0])) * r3.xx + r2.xy;
      r2.xy = (float2(unity_MatrixV[0][2],unity_MatrixV[1][2])) * r3.ww + r2.xy;
      r2.xy = r2.xy * float2(0.5,0.5) + float2(0.5,0.5);
      r1.w = cmp(0.5 < RecoveredMatCapBlend(((int)(r4.w+15)-15)).z);
      if (r1.w != 0) {
        r0.y = RecoveredMatCapBlend(((int)(r4.w+15)-15)).w * r0.y;
        r10.xy = RecoveredMatCapRefract(((int)(r4.w+0)-0)).xy * v0.xy + RecoveredMatCapRefract(((int)(r4.w+0)-0)).zw;
        r2.xy = r0.yy * r2.xy + r10.xy;
      }
      r0.y = cmp(0.5 < (_IgnoreTimeScale));
      r0.y = r0.y ? (_GlobalTimeParamsA[0][1]) : (_GlobalTimeParamsB[1][0]);
      r10.x = RecoveredMatCapParams(((int)(r4.w+10)-10)).w * r0.y;
      r10.y = RecoveredMatCapBlend(((int)(r4.w+15)-15)).x * r0.y;
      r10.xy = r10.xy + r2.xy;
      r10.z = RecoveredMatCapParams(((int)(r4.w+10)-10)).x;
      r10.xyzw = RecoveredMatCapSample(r10.xyz).xyzw;
      r12.xyz = RecoveredMatCapTint(((int)(r4.w+5)-5)).xyz * r10.xyz;
      r0.y = r10.w * r0.w;
      r0.w = cmp(RecoveredMatCapBlend(((int)(r4.w+15)-15)).y < 0.5);
      if (r0.w != 0) {
        r0.w = saturate(RecoveredMatCapParams(((int)(r4.w+10)-10)).z * r0.y);
        r13.xyz = r12.xyz * RecoveredMatCapParams(((int)(r4.w+10)-10)).yyy + -r1.xyz;
        r1.xyz = r0.www * r13.xyz + r1.xyz;
      } else {
        r0.w = cmp(RecoveredMatCapBlend(((int)(r4.w+15)-15)).y < 1.5);
        if (r0.w != 0) {
          r0.w = saturate(RecoveredMatCapParams(((int)(r4.w+10)-10)).z * r0.y);
          r13.xyz = r12.xyz * r0.www;
          r1.xyz = r13.xyz * RecoveredMatCapParams(((int)(r4.w+10)-10)).yyy + r1.xyz;
        } else {
          r10.xyz = r10.xyz * RecoveredMatCapTint(((int)(r4.w+5)-5)).xyz + float3(-0.5,-0.5,-0.5);
          r10.xyz = saturate(r10.xyz * RecoveredMatCapParams(((int)(r4.w+10)-10)).yyy + r12.xyz);
          r0.y = saturate(RecoveredMatCapParams(((int)(r4.w+10)-10)).z * r0.y);
          r10.xyz = float3(-0.5,-0.5,-0.5) + r10.xyz;
          r10.xyz = r0.yyy * r10.xyz + float3(0.5,0.5,0.5);
          r12.xyz = r10.xyz * r1.xyz;
          r13.xyz = r12.xyz + r12.xyz;
          r14.xyz = float3(1,1,1) + -r1.xyz;
          r14.xyz = r14.xyz + r14.xyz;
          r10.xyz = float3(1,1,1) + -r10.xyz;
          r10.xyz = -r14.xyz * r10.xyz + float3(1,1,1);
          r14.xyz = cmp(r1.xyz >= float3(0.5,0.5,0.5));
          r14.xyz = r14.xyz ? float3(1,1,1) : 0;
          r10.xyz = -r12.xyz * float3(2,2,2) + r10.xyz;
          r1.xyz = r14.xyz * r10.xyz + r13.xyz;
        }
      }
    }
  }
  r0.y = cmp(0.5 < v7.z);
  if (r5.x == 0) {
    r10.xyz = r0.yyy ? r3.xyw : v2.xyz;
    r0.w = dot(r1.xyz, float3(0.289999992,0.600000024,0.109999999));
    r1.w = cmp(v7.z < 0.5);
    r2.xy = r0.ww * float2(0.287499994,0.400000006) + float2(1.4375,1);
    r4.w = dot(r11.xyz, r10.xyz);
    r5.x = r4.w + -r7.w;
    r5.x = saturate(-r5.x * 3 + 1);
    r5.w = r5.x + r5.x;
    r5.x = sqrt(r5.x);
    r5.x = r5.w * r5.x;
    r5.x = min(1, r5.x);
    r5.w = r7.w * 0.5 + 0.5;
    r10.x = saturate(r7.w);
    r5.x = r5.w * r5.x + -r10.x;
    r5.x = r5.x * 0.5 + r10.x;
    r4.w = saturate(r4.w);
    r5.w = max(r1.y, r1.z);
    r5.w = max(r5.w, r1.x);
    r10.x = cmp(1 < r5.w);
    r10.yzw = r1.xyz / r5.www;
    r10.xyz = r10.xxx ? r10.yzw : r1.xyz;
    r5.w = 1 + -r2.x;
    r2.x = r5.x * r5.w + r2.x;
    r10.xyz = log2(r10.xyz);
    r10.xyz = r10.xyz * r2.xxx;
    r10.xyz = exp2(r10.xyz);
    r12.xyz = r10.xyz + -r1.xyz;
    r12.xyz = r12.xyz * float3(0.5,0.5,0.5) + r1.xyz;
    r10.xyz = -r12.xyz + r10.xyz;
    r10.xyz = r4.www * r10.xyz + r12.xyz;
    r0.w = -r0.w * 0.0500000007 + 1.04999995;
    r12.xyz = log2(r1.xyz);
    r12.xyz = r12.xyz * r2.yyy;
    r12.xyz = exp2(r12.xyz);
    r12.xyz = r12.xyz * r0.www;
    r1.xyz = r1.www ? r10.xyz : r12.xyz;
  }
  r0.w = -r0.x * 0.959999979 + 0.959999979;
  r10.xyz = r1.xyz * r0.www;
  r12.xyz = float3(-0.0399999991,-0.0399999991,-0.0399999991) + r1.xyz;
  r12.xyz = r0.xxx * r12.xyz + float3(0.0399999991,0.0399999991,0.0399999991);
  r1.w = -r0.z * (_Glossiness) + 1;
  r1.w = r1.w * r1.w;
  r2.x = r1.w * 4 + 2;
  r2.y = r1.w * r1.w;
  r4.w = r1.w * r1.w + -1;
  r13.xyz = (float3((float4(RecoveredAmbient.rgb,0)).x,(float4(RecoveredAmbient.rgb,0)).y,(float4(RecoveredAmbient.rgb,0)).z)) + r7.xyz;
  r13.xyz = v8.xyz + r13.xyz;
  r5.x = dot(r13.xyz, float3(0.212672904,0.715152204,0.0721750036));
  r5.w = ((float4(1,10,0,0)).y) + -((float4(1,10,0,0)).x);
  r10.w = 1 / r5.w;
  r11.w = -((float4(1,10,0,0)).x) * r10.w + 1;
  r10.w = r5.x * r10.w + r11.w;
  r10.w = rcp(r10.w);
  r5.w = -r5.w * r10.w + ((float4(1,10,0,0)).y);
  r10.w = cmp(r5.x < ((float4(1,10,0,0)).x));
  r5.w = r10.w ? r5.x : r5.w;
  r5.x = 9.99999975e-05 + r5.x;
  r5.x = r5.w / r5.x;
  r13.xyz = r7.xyz * r5.xxx;
  r14.xyz = r6.www ? (float3(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z)) : (float3(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z));
  r14.xyz = r6.zzz ? (float3(_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z)) : r14.xyz;
  r14.xyz = r6.yyy ? (float3(_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z)) : r14.xyz;
  r14.xyz = r6.xxx ? (float3(_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z)) : r14.xyz;
  r5.w = r6.w ? (_HighlightShape2) : (_HighlightShape);
  r5.w = r6.z ? (_HighlightShape3) : r5.w;
  r5.w = r6.y ? (_HighlightShape4) : r5.w;
  r5.w = r6.x ? (_HighlightShape5) : r5.w;
  r10.w = cmp(0.5 < r5.w);
  if (r10.w != 0) {
    r3.z = saturate(r3.z * 1.5 + -0.5);
    r10.w = r6.w ? (_ShapeSoftness2) : (_ShapeSoftness);
    r10.w = r6.z ? (_ShapeSoftness3) : r10.w;
    r10.w = r6.y ? (_ShapeSoftness4) : r10.w;
    r10.w = r6.x ? (_ShapeSoftness5) : r10.w;
    r15.xyz = r8.xyz * r2.zzz + r11.xyz;
    r11.w = dot(r15.xyz, r15.xyz);
    r11.w = rsqrt(r11.w);
    r15.xyz = r15.xyz * r11.www;
    r11.w = saturate(dot(r3.xyw, r15.xyz));
    r3.z = r3.z * r3.z;
    r3.z = -r3.z * r11.w + 1;
    r3.z = r4.x + -r3.z;
    r10.w = max(9.99999975e-06, r10.w);
    r4.x = saturate(r3.z / r10.w);
  }
  r3.z = (_SpecIntensity) * r4.x;
  r14.xyz = r3.zzz * r14.xyz;
  r14.xyz = r14.xyz * r12.xyz;
  r3.z = cmp(r5.w < 0.5);
  r8.xyz = r8.xyz * r2.zzz + r11.xyz;
  r2.z = dot(r8.xyz, r8.xyz);
  r2.z = rsqrt(r2.z);
  r8.xyz = r8.xyz * r2.zzz;
  r2.z = r6.w ? (_SpecularRange2) : (_SpecularRange);
  r2.z = r6.z ? (_SpecularRange3) : r2.z;
  r2.z = r6.y ? (_SpecularRange4) : r2.z;
  r2.z = r6.x ? (_SpecularRange5) : r2.z;
  r4.x = r2.z * r7.w;
  r4.x = saturate(r4.x * 0.75 + 0.25);
  r5.w = dot(r3.xyw, r8.xyz);
  r5.w = r5.w * r2.z;
  r5.w = saturate(r5.w * 0.75 + 0.25);
  r8.x = dot(r11.xyz, r8.xyz);
  r2.z = r8.x * r2.z;
  r2.z = saturate(r2.z * 0.75 + 0.25);
  r5.w = r5.w * r5.w;
  r4.w = r5.w * r4.w + 1.00001001;
  r2.z = r2.z * r2.z;
  r4.w = r4.w * r4.w;
  r2.z = max(0.100000001, r2.z);
  r4.w = r4.w * r2.z;
  r2.x = r4.w * r2.x;
  r2.x = r2.y / r2.x;
  r0.z = saturate(-r0.z * (_Glossiness) + r2.x);
  r0.z = r0.z * r4.x;
  r1.w = max(9.99999975e-06, r1.w);
  r0.z = r0.z / r1.w;
  r1.w = r6.w ? (_ToonSpecular2) : (_ToonSpecular);
  r1.w = r6.z ? (_ToonSpecular3) : r1.w;
  r1.w = r6.y ? (_ToonSpecular4) : r1.w;
  r1.w = r6.x ? (_ToonSpecular5) : r1.w;
  r2.x = r6.w ? (_ModelSize2) : (_ModelSize);
  r2.x = r6.z ? (_ModelSize3) : r2.x;
  r2.x = r6.y ? (_ModelSize4) : r2.x;
  r2.x = r6.x ? (_ModelSize5) : r2.x;
  r1.w = r2.x * r1.w;
  r0.z = r1.w * r0.z;
  r0.z = saturate(10 * r0.z);
  r0.z = 100 * r0.z;
  r1.w = 0.166663334 / r2.z;
  r1.w = min(1, r1.w);
  r1.w = r1.w * r4.x;
  r1.w = 100 * r1.w;
  r0.z = r3.z ? r0.z : r1.w;
  r2.xyz = r0.zzz * r14.xyz;
  r8.xyz = r2.xyz * r13.xyz;
  r2.xyz = r2.xyz * r13.xyz + float3(-1,-1,-1);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r8.xyz = r10.xyz * r13.xyz + r8.xyz;
  r0.z = cmp((_Emission) >= 0.5);
  r14.xyz = r6.www ? (float3(_EmissionColor2.x,_EmissionColor2.y,_EmissionColor2.z)) : (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z));
  r14.xyz = r6.zzz ? (float3(_EmissionColor3.x,_EmissionColor3.y,_EmissionColor3.z)) : r14.xyz;
  r14.xyz = r6.yyy ? (float3(_EmissionColor4.x,_EmissionColor4.y,_EmissionColor4.z)) : r14.xyz;
  r14.xyz = r6.xxx ? (float3(_EmissionColor5.x,_EmissionColor5.y,_EmissionColor5.z)) : r14.xyz;
  r14.xyz = r14.xyz * r2.www;
  r14.xyz = r14.xyz * r1.xyz;
  r14.xyz = r0.zzz ? r14.xyz : 0;
  r0.z = r14.x + r14.y;
  r0.z = r0.z + r14.z;
  r15.xyz = v8.xyz * r5.xxx;
  r8.xyz = r15.xyz * r10.xyz + r8.xyz;
  if (r5.z != 0) {
    r1.w = (int)((float4(0,0,0,0)).z);
    r2.w = 1 + -1;
    r1.w = min((int)r2.w, (int)r1.w);
    r1.w = max(0, (int)r1.w);
    r16.x = RecoveredEntityValue(96/4);
    r16.y = RecoveredEntityValue(96/4+1);
    r16.z = RecoveredEntityValue(96/4+2);
    r17.x = RecoveredEntityValue(112/4);
    r17.y = RecoveredEntityValue(112/4+1);
    r17.z = RecoveredEntityValue(112/4+2);
  } else {
    r16.xyz = float3(0,0,0);
    r17.xyz = float3(0,0,0);
  }
  r1.w = cmp(0.5 < ((0.0)));
  r16.xyz = r5.yyy ? r16.xyz : r17.xyz;
  r16.xyz = r1.www ? float3(0.0500000007,0.0500000007,0.0500000007) : r16.xyz;
  r1.xyw = r5.xxx * r1.xyz;
  r1.xyw = r16.xyz * r1.xyw + r8.xyz;
  r1.xyw = r1.xyw + r2.xyz;
  r2.x = cmp(0.5 >= ((0.0)));
  if (r2.x != 0) {
    r2.x = dot(r9.xyz, r11.xyz);
    r2.x = saturate(-r2.x * 0.5 + 0.5);
    r2.y = r2.x * 0.800000012 + 0.200000003;
    r2.z = r3.y * 0.5 + 0.5;
    r2.w = r2.z * r2.z;
    r2.z = r5.y ? r2.z : r2.w;
    r2.z = -0.200000003 + r2.z;
    r2.z = saturate(1.25 * r2.z);
    r2.w = r2.z * -2 + 3;
    r2.xz = r2.xz * r2.xz;
    r2.z = r2.w * r2.z;
    r2.w = r2.z * r2.z;
    r2.w = r2.w * r2.w;
    r2.w = r2.z * r2.w;
    r8.xyz = r5.yyy ? float3(1,0.300000012,-1) : float3(0.5,1,-0.5);
    r3.z = r8.y + r8.z;
    r2.w = r2.w * r3.z + r8.x;
    r2.z = r2.z * r2.w + -0.100000001;
    r2.z = (_RimGlowStyleForChara.x) * r2.z + 0.100000001;
    r2.w = r7.w * 0.5 + 0.5;
    r2.w = r2.w * r8.w;
    r2.w = r2.w * 1.39999998 + 0.100000001;
    if (r5.z != 0) {
      r3.z = (int)((float4(0,0,0,0)).z);
      r4.x = 1 + -1;
      r3.z = min((int)r4.x, (int)r3.z);
      r3.z = max(0, (int)r3.z);
      r3.z = RecoveredEntityValue(32/4);
    } else {
      r3.z = 0;
    }
    r3.z = r3.z * 0.399999976 + r9.w;
    r3.z = saturate(0.600000024 + r3.z);
    r2.y = r2.y * r2.z;
    r2.y = r2.y * r2.w;
    r2.y = r2.y * r3.z;
    r2.z = cmp(0 != v7.z);
    r2.w = saturate(-r9.y);
    r3.z = r4.z * (_Metallic) + 2.5;
    r2.z = r2.z ? 4.5 : r3.z;
    r2.z = r2.w * r2.z + -0.5;
    r2.z = (_RimGlowStyleForChara.y) * r2.z + 1;
    r2.y = r2.y * r2.z;
    r2.z = 0.0833333358 * r4.y;
    r2.z = min(1, r2.z);
    r2.zw = r2.zz * float2(-0.300000012,-0.300000012) + float2(0.5,0.600000024);
    r3.z = dot(r9.xyz, r3.xyw);
    r3.z = 1 + -r3.z;
    r2.zw = r3.zz + -r2.zw;
    r2.zw = saturate(float2(3.33333325,5.00000048) * r2.zw);
    r4.xz = r2.zw * float2(-2,-2) + float2(3,3);
    r2.zw = r2.zw * r2.zw;
    r2.zw = r4.xz * r2.zw;
    r2.z = r5.y ? r2.z : r2.w;
    r2.w = dot((float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)), float3(0.330000013,0.330000013,0.330000013));
    r4.xzw = (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) * (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
    r4.xzw = r4.xzw * r4.xzw;
    r4.xzw = r4.xzw * r4.xzw;
    r3.z = dot(r4.xzw, float3(0.699999988,0.699999988,0.699999988));
    r3.z = max(0.00999999978, r3.z);
    r3.z = rcp(r3.z);
    r2.w = r3.z * r2.w;
    r4.xzw = r2.www * r4.xzw + -r13.xyz;
    r4.xzw = r9.www * r4.xzw + r13.xyz;
    r2.x = log2(r2.x);
    r2.x = 20 * r2.x;
    r2.x = exp2(r2.x);
    r8.xyz = r7.xyz * r5.xxx + -r4.xzw;
    r4.xzw = r2.xxx * r8.xyz + r4.xzw;
    r4.xzw = -r7.xyz * r5.xxx + r4.xzw;
    r4.xzw = (float3(_RimGlowStyleForChara.z,_RimGlowStyleForChara.z,_RimGlowStyleForChara.z)) * r4.xzw + r13.xyz;
    r2.x = r10.x + r10.y;
    r0.w = r1.z * r0.w + r2.x;
    r0.w = 0.330000013 * r0.w;
    r0.w = r0.w * r0.w;
    r0.w = (_RimGlowStyleForChara.w) * r0.w;
    r0.w = r0.w * -0.199999988 + 1;
    r10.xyz = saturate(r10.xyz);
    r5.xzw = log2(r10.xyz);
    r5.xzw = float3(0.200000003,0.200000003,0.200000003) * r5.xzw;
    r5.xzw = exp2(r5.xzw);
    r1.z = dot(r5.xzw, r5.xzw);
    r1.z = max(6.10351562e-05, r1.z);
    r1.z = rsqrt(r1.z);
    r5.xzw = r5.xzw * r1.zzz;
    r1.z = 48 * (_RimGlowIntensityForChara);
    r0.w = 0.100000001 * r0.w;
    r7.xyz = r0.www * r5.xzw;
    r5.xzw = -r0.www * r5.xzw + r12.xyz;
    r5.xzw = r0.xxx * r5.xzw + r7.xyz;
    r5.xzw = r5.xzw * r1.zzz;
    r0.x = r2.y * r2.z;
    r2.xyz = r0.xxx * r4.xzw;
    r2.xyz = r2.xyz * r5.xzw;
    r4.xzw = r6.www ? (float3(_RimGlowLightColor2.x,_RimGlowLightColor2.y,_RimGlowLightColor2.z)) : (float3(_RimGlowLightColor.x,_RimGlowLightColor.y,_RimGlowLightColor.z));
    r4.xzw = r6.zzz ? (float3(_RimGlowLightColor3.x,_RimGlowLightColor3.y,_RimGlowLightColor3.z)) : r4.xzw;
    r4.xzw = r6.yyy ? (float3(_RimGlowLightColor4.x,_RimGlowLightColor4.y,_RimGlowLightColor4.z)) : r4.xzw;
    r4.xzw = r6.xxx ? (float3(_RimGlowLightColor5.x,_RimGlowLightColor5.y,_RimGlowLightColor5.z)) : r4.xzw;
    r2.xyz = r4.xzw * r2.xyz;
    r0.x = saturate(r4.y * 0.200000003 + -1);
    r0.x = r0.x * -0.699999988 + 1;
    r2.xyw = r2.xyz * r0.xxx;
    r0.w = r2.x + r2.y;
    r0.x = r2.z * r0.x + r0.w;
    r0.x = r0.x * r0.x;
    r0.x = r0.x * 0.0500000007 + 1;
    r2.xyz = r2.xyw * r0.xxx;
    r0.x = r0.y ? 0.5 : 1;
    r0.xyw = r2.xyz * r0.xxx;
    r1.z = cmp(0.5 < ((float4(0,0,0,0)).w));
    r2.xyz = min(float3(0.699999988,0.699999988,0.699999988), r0.xyw);
    r0.xyw = r1.zzz ? r2.xyz : r0.xyw;
    r0.xyw = (float3(_RimGlowColorForChara.x,_RimGlowColorForChara.y,_RimGlowColorForChara.z)) * r0.xyw;
  } else {
    r0.xyw = float3(0,0,0);
  }
  r0.xyw = (float3(_Color.w,_Color.w,_Color.w)) * r0.xyw;
  r2.xyz = r15.xyz * float3(2,2,2) + float3(1,1,1);
  r4.xyz = r2.xyz * r0.xyw;
  r1.xyz = r1.xyw + r14.xyz;
  r1.w = dot(r4.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xyw = r0.xyw * r2.xyz + -r1.www;
  r0.xyw = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xyw + r1.www;
  r0.xyw = float3(-0.5,-0.5,-0.5) + r0.xyw;
  r0.xyw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyw + float3(0.5,0.5,0.5);
  r0.xyw = max(float3(0,0,0), r0.xyw);
  r0.xyw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyw;
  r1.w = dot(r1.xyz, float3(0.298999995,0.587000012,0.114));
  r1.xyz = r1.xyz + -r1.www;
  r1.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r1.xyz + r1.www;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r1.xyz + float3(0.5,0.5,0.5);
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.w = (_Override) * (_OverrideColor.w);
  r2.xyz = (float3(_OverrideColor.x,_OverrideColor.y,_OverrideColor.z)) + -r1.xyz;
  o0.xyz = r1.www * r2.xyz + r1.xyz;
  r1.x = -(_OverrideColor.w) * (_Override) + 1;
  r0.xyw = r1.xxx * r0.xyw;
  r0.xyw = max(float3(0,0,0), r0.xyw);
  r0.xyw = sqrt(r0.xyw);
  r0.xyw = float3(0.200000003,0.200000003,0.200000003) * r0.xyw;
  o1.xyz = min(float3(1,1,1), r0.xyw);
  o1.w = 0.333299994 * r0.z;
  o2.w = r5.y ? 0.340000004 : 0;
  o3.xyz = r3.xyw * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o0.w = 1;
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

#else
// Unrecovered combination: explicit base-program fallback.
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
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8;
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
  r0.w = (unity_WorldTransformParams.w) * v2.w;
  r1.x = dot(v1.xyz, (float3(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0])));
  r1.y = dot(v1.xyz, (float3(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])));
  r1.z = dot(v1.xyz, (float3(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2])));
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v2.yyy;
  r2.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v2.xxx + r2.xyz;
  r2.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v2.zzz + r2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = max(1.17549435e-38, r1.w);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  r3.xyz = r2.yzx * r1.zxy;
  r3.xyz = r1.yzx * r2.zxy + -r3.xyz;
  o4.xyz = r3.xyz * r0.www;
  r0.w = v3.z * 255 + 0.5;
  r0.w = (int)r0.w;
  r0.w = (uint)r0.w >> 5;
  r0.w = (int)r0.w & 1;
  r0.w = (int)r0.w;
  r0.w = cmp(0 != r0.w);
  o7.y = r0.w ? 0 : v3.w;
  o7.z = r0.w ? 1.000000 : 0;
  r3.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])) * v0.yyyy;
  r3.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])) * v0.xxxx + r3.xyzw;
  r3.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])) * v0.zzzz + r3.xyzw;
  r3.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])) + r3.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[2][1],(unity_MatrixVP)[3][1])) * r3.yyyy;
  r4.xyzw = (float4((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[2][0],(unity_MatrixVP)[3][0])) * r3.xxxx + r4.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[2][2],(unity_MatrixVP)[3][2])) * r3.zzzz + r4.xyzw;
  o5.xyzw = (float4((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[2][3],(unity_MatrixVP)[3][3])) * r3.wwww + r4.xyzw;
  r0.w = cmp(0 < (unity_MotionVectorsParams.x));
  r3.xyz = r0.www ? v8.xyz : v0.xyz;
  r4.xyzw = (float4(unity_MatrixPreviousM[0][1],unity_MatrixPreviousM[1][1],unity_MatrixPreviousM[2][1],unity_MatrixPreviousM[3][1])) * r3.yyyy;
  r4.xyzw = (float4(unity_MatrixPreviousM[0][0],unity_MatrixPreviousM[1][0],unity_MatrixPreviousM[2][0],unity_MatrixPreviousM[3][0])) * r3.xxxx + r4.xyzw;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][2],unity_MatrixPreviousM[1][2],unity_MatrixPreviousM[2][2],unity_MatrixPreviousM[3][2])) * r3.zzzz + r4.xyzw;
  r3.xyzw = (float4(unity_MatrixPreviousM[0][3],unity_MatrixPreviousM[1][3],unity_MatrixPreviousM[2][3],unity_MatrixPreviousM[3][3])) + r3.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][1],(unity_MatrixVP)[1][1],(unity_MatrixVP)[2][1],(unity_MatrixVP)[3][1])) * r3.yyyy;
  r4.xyzw = (float4((unity_MatrixVP)[0][0],(unity_MatrixVP)[1][0],(unity_MatrixVP)[2][0],(unity_MatrixVP)[3][0])) * r3.xxxx + r4.xyzw;
  r4.xyzw = (float4((unity_MatrixVP)[0][2],(unity_MatrixVP)[1][2],(unity_MatrixVP)[2][2],(unity_MatrixVP)[3][2])) * r3.zzzz + r4.xyzw;
  o6.xyzw = (float4((unity_MatrixVP)[0][3],(unity_MatrixVP)[1][3],(unity_MatrixVP)[2][3],(unity_MatrixVP)[3][3])) * r3.wwww + r4.xyzw;
  r0.w = cmp(0 < 1);
  if (r0.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r1.w = 1 + -1;
    r0.w = min((int)r1.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r0.w = RecoveredEntityValue(52/4);
  } else {
    r0.w = 0;
  }
  o7.x = r0.w * -v3.w + 1;
  r0.w = min(4, ((float4(0,0,0,0)).x));
  r0.w = (int)r0.w;
  r1.w = cmp(0 < (int)r0.w);
  if (r1.w != 0) {
    r3.xyz = (float3(_AmbientLights[0].x,_AmbientLights[0].y,_AmbientLights[0].z)) + -r0.xyz;
    r1.w = dot(r3.xyz, r3.xyz);
    r1.w = max(1.17549435e-38, r1.w);
    r2.w = rsqrt(r1.w);
    r3.xyz = r3.xyz * r2.www;
    r4.y = (_AmbientLights[2].x) * r1.w;
    r2.w = cmp(-0.5 < (_AmbientLights[2].y));
    r5.x = 1 / r1.w;
    r5.y = r4.y * r4.y;
    r4.x = 1;
    r4.xy = r2.ww ? r5.xy : r4.xy;
    r1.w = cmp((_AmbientLights[2].y) < -1.5);
    r2.w = cmp(r4.y >= 1);
    r2.w = r2.w ? 1.000000 : 0;
    r1.w = r1.w ? r2.w : r4.y;
    r1.w = saturate(1 + -r1.w);
    r1.w = r1.w * r1.w;
    r1.w = r4.x * r1.w;
    r2.w = dot((float3(_AmbientLights[1].x,_AmbientLights[1].y,_AmbientLights[1].z)), r3.xyz);
    r2.w = saturate(r2.w * (_AmbientLights[2].z) + (_AmbientLights[2].w));
    r2.w = r2.w * r2.w;
    r1.w = r2.w * r1.w;
    r1.w = ((0.0)) * r1.w;
    r3.xyz = (float3(_AmbientLights[3].x,_AmbientLights[3].y,_AmbientLights[3].z)) * r1.www;
    r1.w = cmp(1 < (int)r0.w);
    if (r1.w != 0) {
      r4.xyz = (float3(_AmbientLights[4].x,_AmbientLights[4].y,_AmbientLights[4].z)) + -r0.xyz;
      r1.w = dot(r4.xyz, r4.xyz);
      r1.w = max(1.17549435e-38, r1.w);
      r2.w = rsqrt(r1.w);
      r4.xyz = r4.xyz * r2.www;
      r5.y = (_AmbientLights[6].x) * r1.w;
      r2.w = cmp(-0.5 < (_AmbientLights[6].y));
      r6.x = 1 / r1.w;
      r6.y = r5.y * r5.y;
      r5.x = 1;
      r5.xy = r2.ww ? r6.xy : r5.xy;
      r1.w = cmp((_AmbientLights[6].y) < -1.5);
      r2.w = cmp(r5.y >= 1);
      r2.w = r2.w ? 1.000000 : 0;
      r1.w = r1.w ? r2.w : r5.y;
      r1.w = saturate(1 + -r1.w);
      r1.w = r1.w * r1.w;
      r1.w = r5.x * r1.w;
      r2.w = dot((float3(_AmbientLights[5].x,_AmbientLights[5].y,_AmbientLights[5].z)), r4.xyz);
      r2.w = saturate(r2.w * (_AmbientLights[6].z) + (_AmbientLights[6].w));
      r2.w = r2.w * r2.w;
      r1.w = r2.w * r1.w;
      r1.w = ((0.0)) * r1.w;
      r4.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r1.www + r3.xyz;
      r1.w = cmp(2 < (int)r0.w);
      if (r1.w != 0) {
        r5.xyz = (float3(_AmbientLights[8].x,_AmbientLights[8].y,_AmbientLights[8].z)) + -r0.xyz;
        r1.w = dot(r5.xyz, r5.xyz);
        r1.w = max(1.17549435e-38, r1.w);
        r2.w = rsqrt(r1.w);
        r5.xyz = r5.xyz * r2.www;
        r6.y = (_AmbientLights[10].x) * r1.w;
        r2.w = cmp(-0.5 < (_AmbientLights[10].y));
        r7.x = 1 / r1.w;
        r7.y = r6.y * r6.y;
        r6.x = 1;
        r6.xy = r2.ww ? r7.xy : r6.xy;
        r1.w = cmp((_AmbientLights[10].y) < -1.5);
        r2.w = cmp(r6.y >= 1);
        r2.w = r2.w ? 1.000000 : 0;
        r1.w = r1.w ? r2.w : r6.y;
        r1.w = saturate(1 + -r1.w);
        r1.w = r1.w * r1.w;
        r1.w = r6.x * r1.w;
        r2.w = dot((float3(_AmbientLights[9].x,_AmbientLights[9].y,_AmbientLights[9].z)), r5.xyz);
        r2.w = saturate(r2.w * (_AmbientLights[10].z) + (_AmbientLights[10].w));
        r2.w = r2.w * r2.w;
        r1.w = r2.w * r1.w;
        r1.w = ((0.0)) * r1.w;
        r5.xyz = (float3(_AmbientLights[11].x,_AmbientLights[11].y,_AmbientLights[11].z)) * r1.www + r4.xyz;
        r0.w = cmp(3 < (int)r0.w);
        if (r0.w != 0) {
          r6.xyz = (float3(_AmbientLights[12].x,_AmbientLights[12].y,_AmbientLights[12].z)) + -r0.xyz;
          r0.w = dot(r6.xyz, r6.xyz);
          r0.w = max(1.17549435e-38, r0.w);
          r1.w = rsqrt(r0.w);
          r6.xyz = r6.xyz * r1.www;
          r7.y = (_AmbientLights[14].x) * r0.w;
          r1.w = cmp(-0.5 < (_AmbientLights[14].y));
          r8.x = 1 / r0.w;
          r8.y = r7.y * r7.y;
          r7.x = 1;
          r7.xy = r1.ww ? r8.xy : r7.xy;
          r0.w = cmp((_AmbientLights[14].y) < -1.5);
          r1.w = cmp(r7.y >= 1);
          r1.w = r1.w ? 1.000000 : 0;
          r0.w = r0.w ? r1.w : r7.y;
          r0.w = saturate(1 + -r0.w);
          r0.w = r0.w * r0.w;
          r0.w = r7.x * r0.w;
          r1.w = dot((float3(_AmbientLights[13].x,_AmbientLights[13].y,_AmbientLights[13].z)), r6.xyz);
          r1.w = saturate(r1.w * (_AmbientLights[14].z) + (_AmbientLights[14].w));
          r1.w = r1.w * r1.w;
          r0.w = r1.w * r0.w;
          r0.w = ((0.0)) * r0.w;
          o8.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r0.www + r5.xyz;
        } else {
          o8.xyz = r5.xyz;
        }
      } else {
        o8.xyz = r4.xyz;
      }
    } else {
      o8.xyz = r3.xyz;
    }
  } else {
    o8.xyz = float3(0,0,0);
  }
  o0.xy = v4.xy;
  o0.zw = v7.xy;
  o1.xy = v6.xy;
  o1.zw = float2(0,0);
  o2.w = r0.x;
  o2.xyz = r1.xyz;
  o3.w = r0.y;
  o3.xyz = r2.xyz;
  o4.w = r0.z;
  o7.w = 0;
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













float3 _RimGlowColorForChara;
float _RimGlowIntensityForChara;
float4 _RimGlowStyleForChara;
float4 _PerObjectShadowAtlas_TexelSize;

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
float4 _ShallowColor2;
float4 _ShallowColor3;
float4 _ShallowColor4;
float4 _ShallowColor5;
float4 _ShadowColor;
float4 _ShadowColor2;
float4 _ShadowColor3;
float4 _ShadowColor4;
float4 _ShadowColor5;
float4 _SpecularColor;
float4 _SpecularColor2;
float4 _SpecularColor3;
float4 _SpecularColor4;
float4 _SpecularColor5;
float4 _EmissionColor;
float4 _EmissionColor2;
float4 _EmissionColor3;
float4 _EmissionColor4;
float4 _EmissionColor5;
float4 _RimGlowLightColor;
float4 _RimGlowLightColor2;
float4 _RimGlowLightColor3;
float4 _RimGlowLightColor4;
float4 _RimGlowLightColor5;
int _SkinMatId;
float _ShadowColorFadeByZ;
float _ReceiveShadows;
float _AlbedoSmoothness;
float _AlbedoSmoothness2;
float _AlbedoSmoothness3;
float _AlbedoSmoothness4;
float _AlbedoSmoothness5;
float _ShadowNormalBias;
float _MatCap;
float _UseOverlayTex;
float _OverlayTexScale;
float _BumpScale;
float _Metallic;
float _Glossiness;
float _ToonSpecular;
float _ToonSpecular2;
float _ToonSpecular3;
float _ToonSpecular4;
float _ToonSpecular5;
float _SpecularRange;
float _SpecularRange2;
float _SpecularRange3;
float _SpecularRange4;
float _SpecularRange5;
float _HighlightShape;
float _HighlightShape2;
float _HighlightShape3;
float _HighlightShape4;
float _HighlightShape5;
float _ShapeSoftness;
float _ShapeSoftness2;
float _ShapeSoftness3;
float _ShapeSoftness4;
float _ShapeSoftness5;
float _SpecIntensity;
float _Emission;
float _UseMatCapMask;
float _DoubleSided;
float _SymmetryUV;
float _MarkAsIgnisFatuusMask;
float _MarkAsGhostMask;
float _MarkAsVfxMask;
float _Override;
float _PerObjectShadowIntensity;
float _PerObjectShadowIntensity2;
float _PerObjectShadowIntensity3;
float _PerObjectShadowIntensity4;
float _PerObjectShadowIntensity5;
float _ModelSize;
float _ModelSize2;
float _ModelSize3;
float _ModelSize4;
float _ModelSize5;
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

Texture2D<float4> _OtherDataTex2;

Texture2D<float4> _OtherDataTex;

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
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v10.x ? 1 : -1;
  r0.y = cmp(0.5 < (unity_MotionVectorsParams.y));
  r0.zw = v5.xy / v5.ww;
  r1.xy = v6.xy / v6.ww;
  r1.xy = -r1.xy + r0.zw;
  r0.zw = float2(0.5,-0.5) * r1.xy;
  r0.zw = sqrt(abs(r0.zw));
  r1.z = -r1.y;
  r1.yw = cmp(float2(0,0) < r1.xz);
  r1.xz = cmp(r1.xz < float2(0,0));
  r1.xy = (int2)-r1.yw + (int2)r1.xz;
  r1.xy = (int2)r1.xy;
  r0.zw = r1.xy * r0.zw;
  r0.zw = r0.zw * float2(0.5,0.5) + float2(0.498039216,0.498039216);
  o2.xy = r0.yy ? r0.zw : float2(0.497999996,0.497999996);
  r0.y = cmp((_EntityInfo.x) == 1.000000);
  r0.zw = cmp(float2(0,0) != (float2(_MarkAsGhostMask,_MarkAsIgnisFatuusMask)));
  r1.x = cmp(0 != (_MarkAsVfxMask));
  r1.y = cmp(0 != ((float4(1,1,0,0)).w));
  bitmask.x = ((~(-1 << 1)) << 3) & 0xffffffff;  r1.x = (((uint)r1.x << 3) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.y = ((~(-1 << 1)) << 4) & 0xffffffff;  r1.y = (((uint)r1.y << 4) & bitmask.y) | ((uint)0 & ~bitmask.y);
  r1.x = (int)r1.y + (int)r1.x;
  bitmask.y = ((~(-1 << 1)) << 2) & 0xffffffff;  r0.y = (((uint)r0.y << 2) & bitmask.y) | ((uint)0 & ~bitmask.y);
  bitmask.w = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.w = (((uint)r0.w << 1) & bitmask.w) | ((uint)0 & ~bitmask.w);
  r0.y = (int)r1.x + (int)r0.y;
  r0.y = (int)r0.y + (int)r0.w;
  bitmask.y = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.y = (((uint)r0.z << 0) & bitmask.y) | ((uint)r0.y & ~bitmask.y);
  r0.y = (uint)r0.y;
  o2.z = 0.00392156886 * r0.y;
  r0.yz = cmp(float2(0.5,0.5) < (float2(_DoubleSided,_SymmetryUV)));
  r0.w = cmp((int)v10.x == 0);
  r0.y = r0.w ? r0.y : 0;
  r0.w = cmp(1 < v0.z);
  r0.z = r0.w ? r0.z : 0;
  r0.z = (int)r0.z | (int)r0.y;
  r0.zw = r0.zz ? v0.zw : v0.xy;
  r1.xyz = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.zw, ((0.0))).xyz;
  r2.xyz = (float3(_Color.x,_Color.y,_Color.z)) * r1.xyz;
  r0.yz = r0.yy ? v0.zw : v0.xy;
  r3.xyz = _LightTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).xyz;
  r3.xyz = saturate(r3.xyz);
  r3.xyz = r3.xyz * float3(2,2,2) + float3(-1.00399995,-1.00399995,-1);
  r3.xy = (float2(_BumpScale,_BumpScale)) * r3.xy;
  r0.w = dot(r3.xy, r3.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r0.x = r0.w * r0.x;
  r4.xyz = v4.xyz * r3.yyy;
  r3.xyw = r3.xxx * v3.xyz + r4.xyz;
  r3.xyw = r0.xxx * v2.xyz + r3.xyw;
  r0.x = dot(r3.xyw, r3.xyw);
  r0.x = rsqrt(r0.x);
  r3.xyw = r3.xyw * r0.xxx;
  r4.xyz = _OtherDataTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).zxy;
  r4.xyz = saturate(r4.xyz);
  r0.x = (_Metallic) * r4.z;
  r0.yz = _OtherDataTex2.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).zy;
  r0.yz = saturate(r0.yz);
  r0.w = cmp(0.5 < (_MatCap));
  if (r0.w != 0) {
    r5.xy = cmp(float2(0.5,0.5) < (float2(_Emission,_UseMatCapMask)));
    r0.w = r5.y ? r5.x : 0;
    r1.w = -0.200000003 + r0.y;
    r1.w = 1.25 * r1.w;
    r1.w = max(0, r1.w);
    r0.w = r0.w ? r1.w : r0.y;
    r0.y = r5.x ? r0.w : 0;
  }
  r0.w = 5 * r4.y;
  r0.w = floor(r0.w);
  r0.w = 4 + -r0.w;
  r0.w = max(0, r0.w);
  r0.w = (int)r0.w;
  r0.w = cmp((int)r0.w == asint((asfloat(_SkinMatId))));
  r1.w = r0.w ? 0.000000 : 0;
  r2.w = cmp(0.5 < (_UseOverlayTex));
  r5.xy = (float2(_OverlayTexScale,_OverlayTexScale)) * v0.xy;
  r5.xyz = lerp(float3(0.5,0.5,0.5),_CharacterOverlayTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r5.xy, ((0.0))).xyz,RecoveredOverlayStrength);
  r1.xyz = r1.xyz * (float3(_Color.x,_Color.y,_Color.z)) + r5.xyz;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = r2.www ? r1.xyz : r2.xyz;
  r2.xyzw = cmp(r4.yyyy < float4(0.200000003,0.400000006,0.600000024,0.800000012));
  r4.y = r2.w ? (_AlbedoSmoothness2) : (_AlbedoSmoothness);
  r4.y = r2.z ? (_AlbedoSmoothness3) : r4.y;
  r4.y = r2.y ? (_AlbedoSmoothness4) : r4.y;
  r4.y = r2.x ? (_AlbedoSmoothness5) : r4.y;
  r5.x = v2.w;
  r5.y = v3.w;
  r5.z = v4.w;
  r6.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r5.xyz;
  r4.w = dot(r6.xyz, r6.xyz);
  r5.w = max(1.17549435e-38, r4.w);
  r5.w = rsqrt(r5.w);
  r7.xyz = r6.xyz * r5.www;
  r6.w = sqrt(r4.w);
  r7.w = cmp(0 < 1);
  if (r7.w != 0) {
    r8.x = (int)((float4(0,0,0,0)).z);
    r8.y = 1 + -1;
    r8.x = min((int)r8.x, (int)r8.y);
    r8.x = max(0, (int)r8.x);
    r9.x = RecoveredEntityValue(0/4);
    r9.y = RecoveredEntityValue(0/4+1);
    r9.z = RecoveredEntityValue(0/4+2);
    r9.w = RecoveredEntityValue(0/4+3);
    r10.x = RecoveredEntityValue(16/4);
    r10.y = RecoveredEntityValue(16/4+1);
    r10.z = RecoveredEntityValue(16/4+2);
    r10.w = RecoveredEntityValue(16/4+3);
    r8.y = RecoveredEntityValue(32/4);
    r8.x = r10.w;
  } else {
    r8.xy = float2(0,0);
    r9.xyzw = float4(0,0,0,0);
    r10.xyz = float3(0,0,0);
  }
  r10.xyz = r10.xyz + -r5.xyz;
  r8.z = dot(r10.xyz, r10.xyz);
  r8.z = max(1.17549435e-38, r8.z);
  r8.w = rsqrt(r8.z);
  r9.w = r9.w * r9.w;
  r8.z = r8.z / r9.w;
  r8.z = 1 + -r8.z;
  r8.z = max(0, r8.z);
  r9.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r9.xyz;
  r9.xyz = r8.zzz * r9.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r9.w = -1 + r8.z;
  r8.z = r8.z * r9.w + 1;
  r9.w = cmp(0.5 < ((0.0)));
  if (r9.w != 0) {
    r9.w = r2.w ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
    r9.w = r2.z ? (_PerObjectShadowIntensity3) : r9.w;
    r9.w = r2.y ? (_PerObjectShadowIntensity4) : r9.w;
    r9.w = r2.x ? (_PerObjectShadowIntensity5) : r9.w;
    r11.xyz = r3.xyw * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + r5.xyz;
    r11.xyz = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r11.xyz;
    r12.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r11.yyy;
    r11.xyw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r11.xxx + r12.xyz;
    r11.xyz = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r11.zzz + r11.xyw;
    r11.xyz = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r11.xyz;
    r11.xy = r11.xy * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
    r12.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r11.xy;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r11.xyxy;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r10.w = r11.w + r10.w;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
    r10.w = r11.w + r10.w;
    r12.xy = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r11.xy;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r10.w = r11.w + r10.w;
    r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r11.xyxy;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r10.w = r11.w + r10.w;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
    r10.w = r11.w + r10.w;
    r12.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r11.xyxy;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r11.z).x;
    r10.w = r11.w + r10.w;
    r11.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.zw, r11.z).x;
    r10.w = r11.w + r10.w;
    r11.x = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xy, r11.z).x;
    r10.w = r11.x + r10.w;
    r10.w = r10.w * 0.111100003 + -1;
    r9.w = r10.w * r9.w;
    r9.w = (_PerObjectShadowData.x) * r9.w;
    r11.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + r5.xyz;
    r12.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + r5.xyz;
    r13.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + r5.xyz;
    r14.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + r5.xyz;
    r11.x = dot(r11.xyz, r11.xyz);
    r11.y = dot(r12.xyz, r12.xyz);
    r11.z = dot(r13.xyz, r13.xyz);
    r11.w = dot(r14.xyz, r14.xyz);
    r11.xyzw = cmp(r11.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r12.xyzw = r11.xyzw ? float4(1,1,1,1) : 0;
    r11.xyz = r11.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r11.xyz = r12.yzw + r11.xyz;
    r12.yzw = max(float3(0,0,0), r11.xyz);
    r10.w = dot(r12.xyzw, float4(4,3,2,1));
    r11.z = 4 + -r10.w;
    r10.w = (uint)r11.z;
    r10.w = (uint)r10.w << 2;
    r12.xyz = RecoveredCB2((int)(r10.w+1)).xyz * v3.www;
    r12.xyz = RecoveredCB2((int)(r10.w+0)).xyz * v2.www + r12.xyz;
    r12.xyz = RecoveredCB2((int)(r10.w+2)).xyz * v4.www + r12.xyz;
    r12.xyz = RecoveredCB2((int)(r10.w+3)).xyz + r12.xyz;
    r13.xy = float2(1024,1024) * r12.xy;
    r13.xy = frac(r13.xy);
    r10.w = dot(r13.xy, float2(12.9898005,78.2330017));
    r10.w = sin(r10.w);
    r10.w = 43758.5469 * r10.w;
    r10.w = frac(r10.w);
    sincos(r10.w, r13.x, r14.x);
    r15.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r13.xz = r13.xx;
    r13.yw = r14.xx;
    r13.xyzw = r13.xyzw * r15.xyzw;
    r14.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r14.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r14.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r13.xyzw;
    r14.xy = r14.xz + r14.yw;
    r11.xy = r14.xy + r12.xy;
    r11.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.w + r10.w;
    r13.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r13.xyzw;
    r13.xy = r13.xz + r13.yw;
    r11.xy = r13.xy + r12.xy;
    r11.x = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r11.xyz, r12.z).x;
    r10.w = r11.x + r10.w;
    r10.w = (_MainLightShadowParamsNew.x) * r10.w;
    r11.x = 1 + -(_MainLightShadowParamsNew.x);
    r10.w = r10.w * 0.0908999965 + r11.x;
    r11.x = cmp(0 >= r12.z);
    r11.y = cmp(r12.z >= 1);
    r11.x = (int)r11.y | (int)r11.x;
    r10.w = r11.x ? 1 : r10.w;
    r11.x = 1 + -r8.x;
    r8.x = (_EntityInfo.y) * r11.x + r8.x;
    r8.x = r10.w * r8.x;
    r8.y = saturate(r8.y * 2 + -1);
    r10.w = ((float4(_MainLightColor.rgb,1)).w) * r8.y;
    r11.x = cmp(0.5 < (_PerObjectShadowData.x));
    r8.y = r8.y * r9.w + 1;
    r8.y = min(1, r8.y);
    r8.y = r11.x ? r8.y : 1;
    r8.x = r8.y * r8.x;
    r8.y = 1 + -(_ReceiveShadows);
    r8.y = r8.x * (_ReceiveShadows) + r8.y;
    r9.w = (_ReceiveShadows) * r10.w;
    r10.w = -r10.w * (_ReceiveShadows) + 1;
    r8.x = r8.x * r9.w + r10.w;
  } else {
    r8.xy = float2(1,1);
  }
  r9.w = saturate(2.5 * ((float4(0,0,0,0)).w));
  r10.w = 1 + -r9.w;
  r8.x = r10.w * r8.x + r9.w;
  r9.xyz = float3(-0.800000012,-0.800000012,-0.800000012) + r9.xyz;
  r9.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r9.xyz + float3(0.800000012,0.800000012,0.800000012);
  r4.w = rsqrt(r4.w);
  r11.xyz = r6.xyz * r4.www;
  r10.xyz = r10.xyz * r8.www + -r11.xyz;
  r10.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r10.xyz + r11.xyz;
  r4.w = cmp(((float4(0,0,0,0)).w) != 0.000000);
  r5.x = dot((float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)), r5.xyz);
  r5.x = saturate(-((float4(0,0,0,0)).w) + r5.x);
  r11.xyz = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) * r9.xyz;
  r12.xyz = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r9.xyz;
  r12.xyz = -r9.xyz * (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r12.xyz;
  r11.xyz = (float3((float4(1,1,1,0)).w,(float4(1,1,1,0)).w,(float4(1,1,1,0)).w)) * r12.xyz + r11.xyz;
  r11.xyz = r11.xyz + -r9.xyz;
  r5.xyz = r5.xxx * r11.xyz + r9.xyz;
  r5.xyz = r4.www ? r5.xyz : r9.xyz;
  r4.y = max(9.99999975e-06, r4.y);
  r4.w = rcp(r4.y);
  r8.w = dot(r3.xyw, r10.xyz);
  r9.x = 1 + r8.w;
  r9.y = 3 * r10.y;
  r9.y = min(1, r9.y);
  r9.y = -r9.y * 0.5 + r3.y;
  r9.y = saturate(1.5 + r9.y);
  r9.x = r9.x * r9.y + -1;
  r9.x = r9.x + -r8.w;
  r9.x = v7.y * r9.x + r8.w;
  r3.z = r3.z * 2 + r9.x;
  r9.x = 3 * r3.z;
  r11.xy = float2(1.5,4.5) * r4.yy;
  r9.yz = r3.zz * float2(3,3) + -r11.xy;
  r9.xyz = float3(3,1,-1) + r9.xyz;
  r4.y = -r4.y * 3 + 2;
  r9.xyw = r9.xyz / r4.yyy;
  r11.xyz = float3(1,1,1) + -r9.xyw;
  r12.xyz = float3(0.333299994,-0.333299994,-0.333299994) + r3.zzz;
  r12.xyz = r4.www * r12.xyz + float3(0.5,0.5,-0.5);
  r13.xyz = float3(1,1,1) + -r12.xyz;
  r14.xy = min(r13.yx, r9.yx);
  r9.xz = min(r12.xz, r11.yz);
  r14.z = r11.x;
  r14.w = r9.x;
  r11.xyz = saturate(r14.zyw);
  r14.y = saturate(min(r13.z, r12.y));
  r14.x = saturate(r14.x);
  r9.zw = saturate(r9.zw);
  r4.y = r8.y + -r8.x;
  r4.y = (_EntityInfo.y) * r4.y + r8.x;
  r12.xyzw = r4.yyyy * float4(2,2,-2,-2) + float4(0,-1,1,2);
  r12.x = saturate(min(r12.x, r12.w));
  r12.yz = saturate(r12.yz);
  r4.y = cmp(0.5 < (_EntityInfo.y));
  if (r4.y != 0) {
    if (r7.w != 0) {
      r4.y = (int)((float4(0,0,0,0)).z);
      r4.w = 1 + -1;
      r4.y = min((int)r4.y, (int)r4.w);
      r4.y = max(0, (int)r4.y);
      r4.y = RecoveredEntityValue(32/4);
    } else {
      r4.y = 0;
    }
    r4.y = ((float4(_MainLightColor.rgb,1)).w) * r4.y;
    r13.y = r12.x * r4.y;
    r9.xy = -r12.zx * r4.yy + r12.zx;
    r4.w = r9.x + r9.y;
    r13.z = r12.y + r4.w;
    if (r7.w != 0) {
      r4.w = (int)((float4(0,0,0,0)).z);
      r9.x = 1 + -1;
      r4.w = min((int)r9.x, (int)r4.w);
      r4.w = max(0, (int)r4.w);
      r4.w = RecoveredEntityValue(28/4);
    } else {
      r4.w = 0;
    }
    r12.xy = r13.yz * r4.ww;
    r9.xy = -r13.yz * r4.ww + r13.yz;
    r4.w = r9.x + r9.y;
    r12.z = r12.z * r4.y + r4.w;
  } else {
    if (r7.w != 0) {
      r4.y = (int)((float4(0,0,0,0)).z);
      r4.w = 1 + -1;
      r4.y = min((int)r4.y, (int)r4.w);
      r4.y = max(0, (int)r4.y);
      r4.y = RecoveredEntityValue(32/4);
    } else {
      r4.y = 0;
    }
    r12.xz = r12.xz * r4.yy;
  }
  r4.y = 1 + -r11.x;
  r4.y = r4.y + -r11.y;
  r4.y = r4.y + -r11.z;
  r4.y = r12.z * r4.y + r11.z;
  r4.w = r12.x + r12.y;
  r9.xy = r14.xy * r4.ww;
  r4.w = r9.z + r9.w;
  r4.w = r4.w * r12.x + r9.y;
  r9.y = r12.y * r9.z;
  r9.z = v7.x * r11.x;
  r10.w = -r11.x * v7.x + r11.x;
  r10.w = r11.y + r10.w;
  r11.xyz = r2.www ? (float3(_ShallowColor2.x,_ShallowColor2.y,_ShallowColor2.z)) : (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z));
  r11.xyz = r2.zzz ? (float3(_ShallowColor3.x,_ShallowColor3.y,_ShallowColor3.z)) : r11.xyz;
  r11.xyz = r2.yyy ? (float3(_ShallowColor4.x,_ShallowColor4.y,_ShallowColor4.z)) : r11.xyz;
  r11.xyz = r2.xxx ? (float3(_ShallowColor5.x,_ShallowColor5.y,_ShallowColor5.z)) : r11.xyz;
  r12.xzw = r2.www ? (float3(_ShadowColor2.x,_ShadowColor2.y,_ShadowColor2.z)) : (float3(_ShadowColor.x,_ShadowColor.y,_ShadowColor.z));
  r12.xzw = r2.zzz ? (float3(_ShadowColor3.x,_ShadowColor3.y,_ShadowColor3.z)) : r12.xzw;
  r12.xzw = r2.yyy ? (float3(_ShadowColor4.x,_ShadowColor4.y,_ShadowColor4.z)) : r12.xzw;
  r12.xzw = r2.xxx ? (float3(_ShadowColor5.x,_ShadowColor5.y,_ShadowColor5.z)) : r12.xzw;
  r13.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r14.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r15.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r16.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r17.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r18.xyz = r0.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r11.w = 0.437249988 * r6.w;
  r11.w = min(1, r11.w);
  r19.x = r11.w * ((float4(0,0,0,0)).w) + -r11.w;
  r19.y = -r11.w * ((float4(0,0,0,0)).w) + r11.w;
  r19.xy = float2(1,-1) + r19.xy;
  r19.xy = (float2(_ShadowColorFadeByZ,_ShadowColorFadeByZ)) * r19.xy + float2(0,1);
  r11.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r11.xyz;
  r11.w = r11.x + r11.y;
  r11.w = r11.w + r11.z;
  r11.w = 0.333330005 * r11.w;
  r20.xyz = saturate(r11.xyz / r11.www);
  r11.xyz = r11.xyz * r19.yyy;
  r11.xyz = r20.xyz * r19.xxx + r11.xyz;
  r12.xzw = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r12.xzw;
  r11.w = r12.x + r12.z;
  r11.w = r11.w + r12.w;
  r11.w = 0.333330005 * r11.w;
  r20.xyz = saturate(r12.xzw / r11.www);
  r12.xzw = r12.xzw * r19.yyy;
  r12.xzw = r20.xyz * r19.xxx + r12.xzw;
  r13.xyz = r11.xyz * r13.xyz;
  r11.xyz = r11.xyz * r14.xyz;
  r14.xyz = r12.xzw * r15.xyz;
  r12.xzw = r12.xzw * r18.xyz;
  r15.xyz = float3(1.17549435e-38,1.17549435e-38,1.17549435e-38) + r5.xyz;
  r11.w = max(r15.x, r15.y);
  r11.w = max(r11.w, r15.z);
  r11.w = rcp(r11.w);
  if (r7.w != 0) {
    r13.w = (int)((float4(0,0,0,0)).z);
    r14.w = 1 + -1;
    r13.w = min((int)r14.w, (int)r13.w);
    r13.w = max(0, (int)r13.w);
    r13.w = RecoveredEntityValue(32/4);
  } else {
    r13.w = 0;
  }
  r14.w = 1 + -r8.z;
  r8.z = r13.w * r14.w + r8.z;
  r15.xyz = r8.zzz * r5.xyz;
  r8.z = min(1, r11.w);
  r18.xyz = r15.xyz * r8.zzz;
  r16.xyz = r16.xyz * r9.yyy;
  r16.xyz = r17.xyz * r4.www + r16.xyz;
  r16.xyz = r9.www * r12.yyy + r16.xyz;
  r14.xyz = r14.xyz * r10.www;
  r9.yzw = r12.xzw * r9.zzz + r14.xyz;
  r9.yzw = r11.xyz * r4.yyy + r9.yzw;
  r9.xyz = r13.xyz * r9.xxx + r9.yzw;
  r9.xyz = r9.xyz * r18.xyz;
  r9.xyz = r15.xyz * r16.xyz + r9.xyz;
  r9.xyz = r9.xyz + -r5.xyz;
  r5.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r9.xyz + r5.xyz;
  r4.y = cmp(0.5 < v7.z);
  if (r0.w == 0) {
    r9.xyz = r4.yyy ? r3.xyw : v2.xyz;
    r0.w = dot(r1.xyz, float3(0.289999992,0.600000024,0.109999999));
    r4.w = cmp(v7.z < 0.5);
    r11.xy = r0.ww * float2(0.287499994,0.400000006) + float2(1.4375,1);
    r8.z = dot(r10.xyz, r9.xyz);
    r9.x = r8.z + -r8.w;
    r9.x = saturate(-r9.x * 3 + 1);
    r9.y = r9.x + r9.x;
    r9.x = sqrt(r9.x);
    r9.x = r9.y * r9.x;
    r9.x = min(1, r9.x);
    r9.y = r8.w * 0.5 + 0.5;
    r9.z = saturate(r8.w);
    r9.x = r9.y * r9.x + -r9.z;
    r9.x = r9.x * 0.5 + r9.z;
    r8.z = saturate(r8.z);
    r9.y = max(r1.y, r1.z);
    r9.y = max(r9.y, r1.x);
    r9.z = cmp(1 < r9.y);
    r12.xyz = r1.xyz / r9.yyy;
    r9.yzw = r9.zzz ? r12.xyz : r1.xyz;
    r10.w = 1 + -r11.x;
    r9.x = r9.x * r10.w + r11.x;
    r9.yzw = log2(r9.yzw);
    r9.xyz = r9.xxx * r9.yzw;
    r9.xyz = exp2(r9.xyz);
    r11.xzw = r9.xyz + -r1.xyz;
    r11.xzw = r11.xzw * float3(0.5,0.5,0.5) + r1.xyz;
    r9.xyz = -r11.xzw + r9.xyz;
    r9.xyz = r8.zzz * r9.xyz + r11.xzw;
    r0.w = -r0.w * 0.0500000007 + 1.04999995;
    r11.xzw = log2(r1.xyz);
    r11.xyz = r11.yyy * r11.xzw;
    r11.xyz = exp2(r11.xyz);
    r11.xyz = r11.xyz * r0.www;
    r1.xyz = r4.www ? r9.xyz : r11.xyz;
  }
  r0.w = -r0.x * 0.959999979 + 0.959999979;
  r9.xyz = r1.xyz * r0.www;
  r11.xyz = float3(-0.0399999991,-0.0399999991,-0.0399999991) + r1.xyz;
  r11.xyz = r0.xxx * r11.xyz + float3(0.0399999991,0.0399999991,0.0399999991);
  r4.w = -r0.z * (_Glossiness) + 1;
  r4.w = r4.w * r4.w;
  r8.z = r4.w * 4 + 2;
  r9.w = r4.w * r4.w;
  r10.w = r4.w * r4.w + -1;
  r12.xyz = (float3((float4(RecoveredAmbient.rgb,0)).x,(float4(RecoveredAmbient.rgb,0)).y,(float4(RecoveredAmbient.rgb,0)).z)) + r5.xyz;
  r12.xyz = v8.xyz + r12.xyz;
  r11.w = dot(r12.xyz, float3(0.212672904,0.715152204,0.0721750036));
  r12.x = ((float4(1,10,0,0)).y) + -((float4(1,10,0,0)).x);
  r12.y = 1 / r12.x;
  r12.z = -((float4(1,10,0,0)).x) * r12.y + 1;
  r12.y = r11.w * r12.y + r12.z;
  r12.y = rcp(r12.y);
  r12.x = -r12.x * r12.y + ((float4(1,10,0,0)).y);
  r12.y = cmp(r11.w < ((float4(1,10,0,0)).x));
  r12.x = r12.y ? r11.w : r12.x;
  r11.w = 9.99999975e-05 + r11.w;
  r11.w = r12.x / r11.w;
  r12.xyz = r11.www * r5.xyz;
  r13.xyz = r2.www ? (float3(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z)) : (float3(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z));
  r13.xyz = r2.zzz ? (float3(_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z)) : r13.xyz;
  r13.xyz = r2.yyy ? (float3(_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z)) : r13.xyz;
  r13.xyz = r2.xxx ? (float3(_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z)) : r13.xyz;
  r12.w = r2.w ? (_HighlightShape2) : (_HighlightShape);
  r12.w = r2.z ? (_HighlightShape3) : r12.w;
  r12.w = r2.y ? (_HighlightShape4) : r12.w;
  r12.w = r2.x ? (_HighlightShape5) : r12.w;
  r13.w = cmp(0.5 < r12.w);
  if (r13.w != 0) {
    r3.z = saturate(r3.z * 1.5 + -0.5);
    r13.w = r2.w ? (_ShapeSoftness2) : (_ShapeSoftness);
    r13.w = r2.z ? (_ShapeSoftness3) : r13.w;
    r13.w = r2.y ? (_ShapeSoftness4) : r13.w;
    r13.w = r2.x ? (_ShapeSoftness5) : r13.w;
    r14.xyz = r6.xyz * r5.www + r10.xyz;
    r14.w = dot(r14.xyz, r14.xyz);
    r14.w = rsqrt(r14.w);
    r14.xyz = r14.xyz * r14.www;
    r14.x = saturate(dot(r3.xyw, r14.xyz));
    r3.z = r3.z * r3.z;
    r3.z = -r3.z * r14.x + 1;
    r3.z = r4.x + -r3.z;
    r13.w = max(9.99999975e-06, r13.w);
    r4.x = saturate(r3.z / r13.w);
  }
  r3.z = (_SpecIntensity) * r4.x;
  r13.xyz = r3.zzz * r13.xyz;
  r13.xyz = r13.xyz * r11.xyz;
  r3.z = cmp(r12.w < 0.5);
  r6.xyz = r6.xyz * r5.www + r10.xyz;
  r4.x = dot(r6.xyz, r6.xyz);
  r4.x = rsqrt(r4.x);
  r6.xyz = r6.xyz * r4.xxx;
  r4.x = r2.w ? (_SpecularRange2) : (_SpecularRange);
  r4.x = r2.z ? (_SpecularRange3) : r4.x;
  r4.x = r2.y ? (_SpecularRange4) : r4.x;
  r4.x = r2.x ? (_SpecularRange5) : r4.x;
  r5.w = r4.x * r8.w;
  r5.w = saturate(r5.w * 0.75 + 0.25);
  r12.w = dot(r3.xyw, r6.xyz);
  r12.w = r12.w * r4.x;
  r12.w = saturate(r12.w * 0.75 + 0.25);
  r6.x = dot(r10.xyz, r6.xyz);
  r4.x = r6.x * r4.x;
  r4.x = saturate(r4.x * 0.75 + 0.25);
  r6.x = r12.w * r12.w;
  r6.x = r6.x * r10.w + 1.00001001;
  r4.x = r4.x * r4.x;
  r6.x = r6.x * r6.x;
  r4.x = max(0.100000001, r4.x);
  r6.x = r6.x * r4.x;
  r6.x = r6.x * r8.z;
  r6.x = r9.w / r6.x;
  r0.z = saturate(-r0.z * (_Glossiness) + r6.x);
  r0.z = r0.z * r5.w;
  r4.w = max(9.99999975e-06, r4.w);
  r0.z = r0.z / r4.w;
  r4.w = r2.w ? (_ToonSpecular2) : (_ToonSpecular);
  r4.w = r2.z ? (_ToonSpecular3) : r4.w;
  r4.w = r2.y ? (_ToonSpecular4) : r4.w;
  r4.w = r2.x ? (_ToonSpecular5) : r4.w;
  r6.x = r2.w ? (_ModelSize2) : (_ModelSize);
  r6.x = r2.z ? (_ModelSize3) : r6.x;
  r6.x = r2.y ? (_ModelSize4) : r6.x;
  r6.x = r2.x ? (_ModelSize5) : r6.x;
  r4.w = r6.x * r4.w;
  r0.z = r4.w * r0.z;
  r0.z = saturate(10 * r0.z);
  r0.z = 100 * r0.z;
  r4.x = 0.166663334 / r4.x;
  r4.x = min(1, r4.x);
  r4.x = r4.x * r5.w;
  r4.x = 100 * r4.x;
  r0.z = r3.z ? r0.z : r4.x;
  r6.xyz = r0.zzz * r13.xyz;
  r13.xyz = r6.xyz * r12.xyz;
  r6.xyz = r6.xyz * r12.xyz + float3(-1,-1,-1);
  r6.xyz = max(float3(0,0,0), r6.xyz);
  r13.xyz = r9.xyz * r12.xyz + r13.xyz;
  r0.z = cmp((_Emission) >= 0.5);
  r14.xyz = r2.www ? (float3(_EmissionColor2.x,_EmissionColor2.y,_EmissionColor2.z)) : (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z));
  r14.xyz = r2.zzz ? (float3(_EmissionColor3.x,_EmissionColor3.y,_EmissionColor3.z)) : r14.xyz;
  r14.xyz = r2.yyy ? (float3(_EmissionColor4.x,_EmissionColor4.y,_EmissionColor4.z)) : r14.xyz;
  r14.xyz = r2.xxx ? (float3(_EmissionColor5.x,_EmissionColor5.y,_EmissionColor5.z)) : r14.xyz;
  r14.xyz = r14.xyz * r0.yyy;
  r14.xyz = r14.xyz * r1.xyz;
  r14.xyz = r0.zzz ? r14.xyz : 0;
  r0.y = r14.x + r14.y;
  r0.y = r0.y + r14.z;
  r15.xyz = v8.xyz * r11.www;
  r13.xyz = r15.xyz * r9.xyz + r13.xyz;
  if (r7.w != 0) {
    r0.z = (int)((float4(0,0,0,0)).z);
    r3.z = 1 + -1;
    r0.z = min((int)r3.z, (int)r0.z);
    r0.z = max(0, (int)r0.z);
    r16.x = RecoveredEntityValue(96/4);
    r16.y = RecoveredEntityValue(96/4+1);
    r16.z = RecoveredEntityValue(96/4+2);
    r17.x = RecoveredEntityValue(112/4);
    r17.y = RecoveredEntityValue(112/4+1);
    r17.z = RecoveredEntityValue(112/4+2);
  } else {
    r16.xyz = float3(0,0,0);
    r17.xyz = float3(0,0,0);
  }
  r0.z = cmp(0.5 < ((0.0)));
  r16.xyz = r1.www ? r16.xyz : r17.xyz;
  r16.xyz = r0.zzz ? float3(0.0500000007,0.0500000007,0.0500000007) : r16.xyz;
  r17.xyz = r11.www * r1.xyz;
  r13.xyz = r16.xyz * r17.xyz + r13.xyz;
  r6.xyz = r13.xyz + r6.xyz;
  r0.z = cmp(0.5 >= ((0.0)));
  if (r0.z != 0) {
    r0.z = dot(r7.xyz, r10.xyz);
    r0.z = saturate(-r0.z * 0.5 + 0.5);
    r1.x = r0.z * 0.800000012 + 0.200000003;
    r1.y = r3.y * 0.5 + 0.5;
    r3.z = r1.y * r1.y;
    r1.y = r1.w ? r1.y : r3.z;
    r1.y = -0.200000003 + r1.y;
    r1.y = saturate(1.25 * r1.y);
    r3.z = r1.y * -2 + 3;
    r1.y = r1.y * r1.y;
    r1.y = r3.z * r1.y;
    r3.z = r1.y * r1.y;
    r3.z = r3.z * r3.z;
    r3.z = r3.z * r1.y;
    r10.xyz = r1.www ? float3(1,0.300000012,-1) : float3(0.5,1,-0.5);
    r4.x = r10.y + r10.z;
    r3.z = r3.z * r4.x + r10.x;
    r1.y = r1.y * r3.z + -0.100000001;
    r1.y = (_RimGlowStyleForChara.x) * r1.y + 0.100000001;
    r3.z = r8.w * 0.5 + 0.5;
    r3.z = r3.z * r8.x;
    r3.z = r3.z * 1.39999998 + 0.100000001;
    if (r7.w != 0) {
      r4.x = (int)((float4(0,0,0,0)).z);
      r4.w = 1 + -1;
      r4.x = min((int)r4.x, (int)r4.w);
      r4.x = max(0, (int)r4.x);
      r4.x = RecoveredEntityValue(32/4);
    } else {
      r4.x = 0;
    }
    r4.x = r4.x * 0.399999976 + r8.y;
    r4.x = saturate(0.600000024 + r4.x);
    r1.x = r1.x * r1.y;
    r1.x = r1.x * r3.z;
    r1.x = r1.x * r4.x;
    r1.y = cmp(0 != v7.z);
    r3.z = saturate(-r7.y);
    r4.x = r4.z * (_Metallic) + 2.5;
    r1.y = r1.y ? 4.5 : r4.x;
    r1.y = r3.z * r1.y + -0.5;
    r1.y = (_RimGlowStyleForChara.y) * r1.y + 1;
    r1.x = r1.x * r1.y;
    r1.y = 0.0833333358 * r6.w;
    r1.y = min(1, r1.y);
    r4.xz = r1.yy * float2(-0.300000012,-0.300000012) + float2(0.5,0.600000024);
    r1.y = dot(r7.xyz, r3.xyw);
    r1.y = 1 + -r1.y;
    r4.xz = r1.yy + -r4.xz;
    r4.xz = saturate(float2(3.33333325,5.00000048) * r4.xz);
    r7.xy = r4.xz * float2(-2,-2) + float2(3,3);
    r4.xz = r4.xz * r4.xz;
    r4.xz = r7.xy * r4.xz;
    r1.y = r1.w ? r4.x : r4.z;
    r3.z = dot((float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)), float3(0.330000013,0.330000013,0.330000013));
    r4.xzw = (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) * (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
    r4.xzw = r4.xzw * r4.xzw;
    r4.xzw = r4.xzw * r4.xzw;
    r5.w = dot(r4.xzw, float3(0.699999988,0.699999988,0.699999988));
    r5.w = max(0.00999999978, r5.w);
    r5.w = rcp(r5.w);
    r3.z = r5.w * r3.z;
    r4.xzw = r3.zzz * r4.xzw + -r12.xyz;
    r4.xzw = r8.yyy * r4.xzw + r12.xyz;
    r0.z = r0.z * r0.z;
    r0.z = log2(r0.z);
    r0.z = 20 * r0.z;
    r0.z = exp2(r0.z);
    r7.xyz = r5.xyz * r11.www + -r4.xzw;
    r4.xzw = r0.zzz * r7.xyz + r4.xzw;
    r4.xzw = -r5.xyz * r11.www + r4.xzw;
    r4.xzw = (float3(_RimGlowStyleForChara.z,_RimGlowStyleForChara.z,_RimGlowStyleForChara.z)) * r4.xzw + r12.xyz;
    r0.z = r9.x + r9.y;
    r0.z = r1.z * r0.w + r0.z;
    r0.z = 0.330000013 * r0.z;
    r0.z = r0.z * r0.z;
    r0.z = (_RimGlowStyleForChara.w) * r0.z;
    r0.z = r0.z * -0.199999988 + 1;
    r9.xyz = saturate(r9.xyz);
    r5.xyz = log2(r9.xyz);
    r5.xyz = float3(0.200000003,0.200000003,0.200000003) * r5.xyz;
    r5.xyz = exp2(r5.xyz);
    r0.w = dot(r5.xyz, r5.xyz);
    r0.w = max(6.10351562e-05, r0.w);
    r0.w = rsqrt(r0.w);
    r5.xyz = r5.xyz * r0.www;
    r0.w = 48 * (_RimGlowIntensityForChara);
    r0.z = 0.100000001 * r0.z;
    r7.xyz = r0.zzz * r5.xyz;
    r5.xyz = -r0.zzz * r5.xyz + r11.xyz;
    r5.xyz = r0.xxx * r5.xyz + r7.xyz;
    r0.xzw = r5.xyz * r0.www;
    r1.x = r1.x * r1.y;
    r1.xyz = r1.xxx * r4.xzw;
    r0.xzw = r1.xyz * r0.xzw;
    r1.xyz = r2.www ? (float3(_RimGlowLightColor2.x,_RimGlowLightColor2.y,_RimGlowLightColor2.z)) : (float3(_RimGlowLightColor.x,_RimGlowLightColor.y,_RimGlowLightColor.z));
    r1.xyz = r2.zzz ? (float3(_RimGlowLightColor3.x,_RimGlowLightColor3.y,_RimGlowLightColor3.z)) : r1.xyz;
    r1.xyz = r2.yyy ? (float3(_RimGlowLightColor4.x,_RimGlowLightColor4.y,_RimGlowLightColor4.z)) : r1.xyz;
    r1.xyz = r2.xxx ? (float3(_RimGlowLightColor5.x,_RimGlowLightColor5.y,_RimGlowLightColor5.z)) : r1.xyz;
    r0.xzw = r1.xyz * r0.xzw;
    r1.x = saturate(r6.w * 0.200000003 + -1);
    r1.x = r1.x * -0.699999988 + 1;
    r2.xyz = r1.xxx * r0.xzw;
    r0.x = r2.x + r2.y;
    r0.x = r0.w * r1.x + r0.x;
    r0.x = r0.x * r0.x;
    r0.x = r0.x * 0.0500000007 + 1;
    r0.xzw = r2.xyz * r0.xxx;
    r1.x = r4.y ? 0.5 : 1;
    r0.xzw = r1.xxx * r0.xzw;
    r1.x = cmp(0.5 < ((float4(0,0,0,0)).w));
    r2.xyz = min(float3(0.699999988,0.699999988,0.699999988), r0.xzw);
    r0.xzw = r1.xxx ? r2.xyz : r0.xzw;
    r0.xzw = (float3(_RimGlowColorForChara.x,_RimGlowColorForChara.y,_RimGlowColorForChara.z)) * r0.xzw;
  } else {
    r0.xzw = float3(0,0,0);
  }
  r0.xzw = (float3(_Color.w,_Color.w,_Color.w)) * r0.xzw;
  r1.xyz = r15.xyz * float3(2,2,2) + float3(1,1,1);
  r2.xyz = r1.xyz * r0.xzw;
  r4.xyz = r6.xyz + r14.xyz;
  r2.x = dot(r2.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xzw = r0.xzw * r1.xyz + -r2.xxx;
  r0.xzw = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xzw + r2.xxx;
  r0.xzw = float3(-0.5,-0.5,-0.5) + r0.xzw;
  r0.xzw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xzw + float3(0.5,0.5,0.5);
  r0.xzw = max(float3(0,0,0), r0.xzw);
  r0.xzw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xzw;
  r1.x = dot(r4.xyz, float3(0.298999995,0.587000012,0.114));
  r2.xyz = r4.xyz + -r1.xxx;
  r1.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r2.xyz + r1.xxx;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r1.xyz + float3(0.5,0.5,0.5);
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r2.x = (_Override) * (_OverrideColor.w);
  r2.yzw = (float3(_OverrideColor.x,_OverrideColor.y,_OverrideColor.z)) + -r1.xyz;
  o0.xyz = r2.xxx * r2.yzw + r1.xyz;
  r1.x = -(_OverrideColor.w) * (_Override) + 1;
  r0.xzw = r1.xxx * r0.xzw;
  r0.xzw = max(float3(0,0,0), r0.xzw);
  r0.xzw = sqrt(r0.xzw);
  r0.xzw = float3(0.200000003,0.200000003,0.200000003) * r0.xzw;
  o1.xyz = min(float3(1,1,1), r0.xzw);
  o1.w = 0.333299994 * r0.y;
  o2.w = r1.w ? 0.340000004 : 0;
  o3.xyz = r3.xyw * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o0.w = 1;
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

#endif
ENDHLSL
}
Pass {
Name "CharacterOutlineDeferred"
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
#pragma shader_feature_local _ _MATCAP_ON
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
  out float4 o6 : TEXCOORD3,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
          o8.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r1.xxx + r5.xyz;
        } else {
          o8.xyz = r5.xyz;
        }
      } else {
        o8.xyz = r4.xyz;
      }
    } else {
      o8.xyz = r1.yzw;
    }
  } else {
    o8.xyz = float3(0,0,0);
  }
  o1.zw = r2.xy;
  o2.x = r2.z;
  o4.w = r0.w;
  o6.xyzw = float4(0,0,0,0);
  o7.xyz = r3.xyz;
  o7.w = 0;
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

float4 _BloomThreshold;



float4 _PerObjectShadowAtlas_TexelSize;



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
float4 _OutlineColor4;
float4 _OutlineColor5;
float _ReceiveShadows;
float _ShadowNormalBias;
float _Metallic;
float _SymmetryUV;
float _MarkAsIgnisFatuusMask;
float _MarkAsGhostMask;
float _MarkAsVfxMask;
float _PerObjectShadowIntensity;
float _PerObjectShadowIntensity2;
float _PerObjectShadowIntensity3;
float _PerObjectShadowIntensity4;
float _PerObjectShadowIntensity5;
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

Texture2D<float4> _OtherDataTex;

Texture2D<float4> _MainTex;

struct t1_t {
  float val[32];
};


Texture2DArray<float4> _MainLightShadowmapTexture;

SamplerComparisonState sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare;

SamplerState sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW;














// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD5,
  float4 v4 : TEXCOORD6,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD3,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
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
  r1.x = cmp(0 != ((float4(1,1,0,0)).w));
  bitmask.x = ((~(-1 << 1)) << 4) & 0xffffffff;  r1.x = (((uint)r1.x << 4) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.x = ((~(-1 << 1)) << 2) & 0xffffffff;  r0.x = (((uint)r0.x << 2) & bitmask.x) | ((uint)0 & ~bitmask.x);
  bitmask.z = ((~(-1 << 1)) << 1) & 0xffffffff;  r0.z = (((uint)r0.z << 1) & bitmask.z) | ((uint)0 & ~bitmask.z);
  bitmask.w = ((~(-1 << 1)) << 3) & 0xffffffff;  r0.w = (((uint)r0.w << 3) & bitmask.w) | ((uint)0 & ~bitmask.w);
  r0.w = (int)r1.x + (int)r0.w;
  r0.x = (int)r0.w + (int)r0.x;
  r0.x = (int)r0.x + (int)r0.z;
  bitmask.x = ((~(-1 << 1)) << 0) & 0xffffffff;  r0.x = (((uint)r0.y << 0) & bitmask.x) | ((uint)r0.x & ~bitmask.x);
  r0.x = (uint)r0.x;
  o2.z = 0.00392156886 * r0.x;
  r0.x = cmp(0.5 < (_SymmetryUV));
  r0.y = cmp(1 < v5.x);
  r0.x = r0.y ? r0.x : 0;
  r0.xy = r0.xx ? v5.xy : v1.xy;
  r0.xyz = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.xy, ((0.0))).xyz;
  r0.xyz = (float3(_Color.x,_Color.y,_Color.z)) * r0.xyz;
  r1.xy = _OtherDataTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v1.xy, ((0.0))).xy;
  r0.w = (_Metallic) * r1.y;
  r1.xyzw = cmp(r1.xxxx < float4(0.200000003,0.400000006,0.600000024,0.800000012));
  r2.xyzw = r1.wwww ? (float4(_OutlineColor2.x,_OutlineColor2.y,_OutlineColor2.z,_OutlineColor2.w)) : (float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.w));
  r2.xyzw = r1.zzzz ? (float4(_OutlineColor3.x,_OutlineColor3.y,_OutlineColor3.z,_OutlineColor3.w)) : r2.xyzw;
  r2.xyzw = r1.yyyy ? (float4(_OutlineColor4.x,_OutlineColor4.y,_OutlineColor4.z,_OutlineColor4.w)) : r2.xyzw;
  r2.xyzw = r1.xxxx ? (float4(_OutlineColor5.x,_OutlineColor5.y,_OutlineColor5.z,_OutlineColor5.w)) : r2.xyzw;
  r3.x = dot(v7.xyz, v7.xyz);
  r3.x = rsqrt(r3.x);
  r3.xyz = v7.xyz * r3.xxx;
  r4.xyz = (float3(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1])) * r3.yyy;
  r3.xyw = (float3(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0])) * r3.xxx + r4.xyz;
  r3.xyz = (float3(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2])) * r3.zzz + r3.xyw;
  r3.xyz = float3(1,1,-1) * r3.xyz;
  r4.xyz = (float3(unity_MatrixInvV[0][1],unity_MatrixInvV[1][1],unity_MatrixInvV[2][1])) * r3.yyy;
  r3.xyw = (float3(unity_MatrixInvV[0][0],unity_MatrixInvV[1][0],unity_MatrixInvV[2][0])) * r3.xxx + r4.xyz;
  r3.xyz = (float3(unity_MatrixInvV[0][2],unity_MatrixInvV[1][2],unity_MatrixInvV[2][2])) * r3.zzz + r3.xyw;
  r3.w = dot(r3.xyz, r3.xyz);
  r3.w = rsqrt(r3.w);
  r3.xyz = r3.xyz * r3.www;
  r3.w = cmp(0 < 1);
  if (r3.w != 0) {
    r4.x = (int)((float4(0,0,0,0)).z);
    r4.y = 1 + -1;
    r4.x = min((int)r4.x, (int)r4.y);
    r4.x = max(0, (int)r4.x);
    r5.x = RecoveredEntityValue(0/4);
    r5.y = RecoveredEntityValue(0/4+1);
    r5.z = RecoveredEntityValue(0/4+2);
    r5.w = RecoveredEntityValue(0/4+3);
    r6.x = RecoveredEntityValue(16/4);
    r6.y = RecoveredEntityValue(16/4+1);
    r6.z = RecoveredEntityValue(16/4+2);
    r6.w = RecoveredEntityValue(16/4+3);
    r4.y = RecoveredEntityValue(32/4);
    r4.x = r6.w;
  } else {
    r4.xy = float2(0,0);
    r5.xyzw = float4(0,0,0,0);
    r6.xyz = float3(0,0,0);
  }
  r6.xyz = -v3.xyz + r6.xyz;
  r4.z = dot(r6.xyz, r6.xyz);
  r4.z = max(1.17549435e-38, r4.z);
  r4.w = rsqrt(r4.z);
  r5.w = r5.w * r5.w;
  r4.z = r4.z / r5.w;
  r4.z = 1 + -r4.z;
  r4.z = max(0, r4.z);
  r5.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r5.xyz;
  r5.xyz = r4.zzz * r5.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r4.z = cmp(0.5 < ((0.0)));
  if (r4.z != 0) {
    r1.w = r1.w ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
    r1.z = r1.z ? (_PerObjectShadowIntensity3) : r1.w;
    r1.y = r1.y ? (_PerObjectShadowIntensity4) : r1.z;
    r1.x = r1.x ? (_PerObjectShadowIntensity5) : r1.y;
    r1.yzw = r3.xyz * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + v3.xyz;
    r1.yzw = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r1.yzw;
    r7.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r1.zzz;
    r7.xyz = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r1.yyy + r7.xyz;
    r1.yzw = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r1.www + r7.xyz;
    r1.yzw = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r1.yzw;
    r1.yz = r1.yz * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
    r7.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r1.yz;
    r4.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xy, r1.w).x;
    r7.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r1.yzyz;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xy, r1.w).x;
    r4.z = r5.w + r4.z;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.zw, r1.w).x;
    r4.z = r5.w + r4.z;
    r7.xy = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r1.yz;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xy, r1.w).x;
    r4.z = r5.w + r4.z;
    r7.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r1.yzyz;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xy, r1.w).x;
    r4.z = r5.w + r4.z;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.zw, r1.w).x;
    r4.z = r5.w + r4.z;
    r7.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r1.yzyz;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xy, r1.w).x;
    r4.z = r5.w + r4.z;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.zw, r1.w).x;
    r4.z = r5.w + r4.z;
    r1.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r1.yz, r1.w).x;
    r1.y = r4.z + r1.y;
    r1.y = r1.y * 0.111100003 + -1;
    r1.x = r1.x * r1.y;
    r1.x = (_PerObjectShadowData.x) * r1.x;
    r1.yzw = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + v3.xyz;
    r7.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + v3.xyz;
    r8.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + v3.xyz;
    r9.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + v3.xyz;
    r10.x = dot(r1.yzw, r1.yzw);
    r10.y = dot(r7.xyz, r7.xyz);
    r10.z = dot(r8.xyz, r8.xyz);
    r10.w = dot(r9.xyz, r9.xyz);
    r7.xyzw = cmp(r10.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r8.xyzw = r7.xyzw ? float4(1,1,1,1) : 0;
    r1.yzw = r7.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r1.yzw = r8.yzw + r1.yzw;
    r8.yzw = max(float3(0,0,0), r1.yzw);
    r1.y = dot(r8.xyzw, float4(4,3,2,1));
    r7.z = 4 + -r1.y;
    r1.y = (uint)r7.z;
    r1.y = (uint)r1.y << 2;
    r8.xyz = RecoveredCB2((int)(r1.y+1)).xyz * v3.yyy;
    r8.xyz = RecoveredCB2((int)(r1.y+0)).xyz * v3.xxx + r8.xyz;
    r8.xyz = RecoveredCB2((int)(r1.y+2)).xyz * v3.zzz + r8.xyz;
    r1.yzw = RecoveredCB2((int)(r1.y+3)).xyz + r8.xyz;
    r8.xy = float2(1024,1024) * r1.yz;
    r8.xy = frac(r8.xy);
    r4.z = dot(r8.xy, float2(12.9898005,78.2330017));
    r4.z = sin(r4.z);
    r4.z = 43758.5469 * r4.z;
    r4.z = frac(r4.z);
    sincos(r4.z, r8.x, r9.x);
    r10.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r8.xz = r8.xx;
    r8.yw = r9.xx;
    r8.xyzw = r8.xyzw * r10.xyzw;
    r9.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r4.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r9.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r8.xyzw;
    r9.xy = r9.xz + r9.yw;
    r7.xy = r9.xy + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r8.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r8.xyzw;
    r8.xy = r8.xz + r8.yw;
    r7.xy = r8.xy + r1.yz;
    r1.y = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xyz, r1.w).x;
    r1.y = r4.z + r1.y;
    r1.y = (_MainLightShadowParamsNew.x) * r1.y;
    r1.z = 1 + -(_MainLightShadowParamsNew.x);
    r1.y = r1.y * 0.0908999965 + r1.z;
    r1.z = cmp(0 >= r1.w);
    r1.w = cmp(r1.w >= 1);
    r1.z = (int)r1.w | (int)r1.z;
    r1.y = r1.z ? 1 : r1.y;
    r1.z = 1 + -r4.x;
    r1.z = (_EntityInfo.y) * r1.z + r4.x;
    r1.y = r1.y * r1.z;
    r1.z = saturate(r4.y * 2 + -1);
    r1.w = ((float4(_MainLightColor.rgb,1)).w) * r1.z;
    r4.x = cmp(0.5 < (_PerObjectShadowData.x));
    r1.x = r1.z * r1.x + 1;
    r1.x = min(1, r1.x);
    r1.x = r4.x ? r1.x : 1;
    r1.x = r1.x * r1.y;
    r1.y = 1 + -(_ReceiveShadows);
    r4.x = r1.x * (_ReceiveShadows) + r1.y;
    r1.y = (_ReceiveShadows) * r1.w;
    r1.z = -r1.w * (_ReceiveShadows) + 1;
    r4.y = r1.x * r1.y + r1.z;
  } else {
    r4.xy = float2(1,1);
  }
  r1.x = saturate(2.5 * ((float4(0,0,0,0)).w));
  r1.y = 1 + -r1.x;
  r1.x = r1.y * r4.y + r1.x;
  r1.yzw = float3(-0.800000012,-0.800000012,-0.800000012) + r5.xyz;
  r1.yzw = (float3(_Color.w,_Color.w,_Color.w)) * r1.yzw + float3(0.800000012,0.800000012,0.800000012);
  r4.yzw = r6.xyz * r4.www + -r3.xyz;
  r4.yzw = (float3(_Color.w,_Color.w,_Color.w)) * r4.yzw + r3.xyz;
  r1.x = -1 + r1.x;
  r1.x = (_Color.w) * r1.x + 1;
  r0.xyz = r0.www * -r0.xyz + r0.xyz;
  r0.xyz = float3(-1,-1,-1) + r0.xyz;
  r0.xyw = saturate(r2.www * r0.yzx + float3(1,1,1));
  r5.x = cmp(r0.x >= r0.y);
  r5.x = r5.x ? 1.000000 : 0;
  r6.xy = r0.yx;
  r6.zw = float2(-1,0.666666687);
  r7.xy = -r6.xy + r0.xy;
  r7.zw = float2(1,-1);
  r5.xyzw = r5.xxxx * r7.xyzw + r6.xyzw;
  r6.x = cmp(r0.w >= r5.x);
  r6.x = r6.x ? 1.000000 : 0;
  r0.xyz = r5.xyw;
  r5.xyw = r0.wyx;
  r5.xyzw = r5.xyzw + -r0.xyzw;
  r0.xyzw = r6.xxxx * r5.xyzw + r0.xyzw;
  r5.x = min(r0.w, r0.y);
  r5.x = -r5.x + r0.x;
  r0.y = r0.w + -r0.y;
  r0.w = r5.x * 6 + 9.99999975e-05;
  r0.y = r0.y / r0.w;
  r0.y = r0.z + r0.y;
  r0.z = 9.99999975e-05 + r0.x;
  r0.z = r5.x / r0.z;
  r0.w = r0.x + -r0.z;
  r0.w = 1 + r0.w;
  r0.w = r0.w * -0.200000003 + 0.800000012;
  r3.x = dot(r4.yzw, r3.xyz);
  r3.x = -0.280000001 + r3.x;
  r3.x = saturate(10.000001 * r3.x);
  r1.x = r3.x * r1.x;
  r1.x = r1.x * r4.x;
  r1.x = r1.x * 0.300000012 + 0.699999988;
  r0.w = r1.x * r0.w;
  r0.x = r0.w * r0.x;
  r3.xyz = float3(1,0.666666687,0.333333343) + abs(r0.yyy);
  r3.xyz = frac(r3.xyz);
  r3.xyz = r3.xyz * float3(6,6,6) + float3(-3,-3,-3);
  r3.xyz = saturate(float3(-1,-1,-1) + abs(r3.xyz));
  r3.xyz = float3(-1,-1,-1) + r3.xyz;
  r0.yzw = r0.zzz * r3.xyz + float3(1,1,1);
  r0.xyz = r0.xxx * r0.yzw;
  r2.xyz = r2.xyz * r0.xyz;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)) * r2.xyzw;
  r2.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r0.xyz;
  o0.w = r0.w;
  r0.w = max(r1.y, r1.z);
  r0.w = max(r0.w, r1.w);
  r1.x = cmp(1 < r0.w);
  r3.xyz = r1.yzw / r0.www;
  r1.xyz = r1.xxx ? r3.xyz : r1.yzw;
  r1.xyz = v8.xyz + r1.xyz;
  if (r3.w != 0) {
    r0.w = (int)((float4(0,0,0,0)).z);
    r1.w = 1 + -1;
    r0.w = min((int)r1.w, (int)r0.w);
    r0.w = max(0, (int)r0.w);
    r3.x = RecoveredEntityValue(112/4);
    r3.y = RecoveredEntityValue(112/4+1);
    r3.z = RecoveredEntityValue(112/4+2);
  } else {
    r3.xyz = float3(0,0,0);
  }
  r0.w = cmp(0.5 < ((0.0)));
  r3.xyz = r0.www ? float3(0.0500000007,0.0500000007,0.0500000007) : r3.xyz;
  r0.xyz = r3.xyz * r0.xyz;
  r0.xyz = r2.xyz * r1.xyz + r0.xyz;
  r0.w = dot(r0.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xyz = r0.xyz + -r0.www;
  r0.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xyz + r0.www;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  r0.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyz + float3(0.5,0.5,0.5);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r1.xyz = saturate(-(float3(_BloomThreshold.z,_BloomThreshold.z,_BloomThreshold.z)) + r0.xyz);
  r0.w = dot(r1.xyz, float3(0.212672904,0.715152204,0.0721750036));
  r0.w = cmp(0 < r0.w);
  o1.w = r0.w ? 1.000000 : 0;
  o0.xyz = r0.xyz;
  o1.xyz = float3(0,0,0);
  o2.w = 0;
  o3.xyzw = float4(0.5,0.5,0.5,1);
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,float4 v1 : TEXCOORD0,float4 v2 : TEXCOORD1,float4 v3 : TEXCOORD5,float4 v4 : TEXCOORD6,float4 v5 : TEXCOORD4,float4 v6 : TEXCOORD3,float4 v7 : TEXCOORD7,float3 v8 : TEXCOORD8) : SV_Target0 {
float4 g0=0;
float4 g1=0;
float4 g2=0;
float4 g3=0;
clip(_Outline-0.5);RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,v7,v8,g0,g1,g2,g3);
return g0;
}
#endif

ENDHLSL
}
}
Fallback Off
}