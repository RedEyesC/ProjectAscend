Shader "ZZZ/Character/NapAvatarStandardTransparent" {
Properties {
_Surface ("Surface Type", Float) = 0
_SrcBlend ("Src Blend", Float) = 1
_DstBlend ("Dst Blend", Float) = 0
_AlphaSrcBlend ("Alpha Src Blend", Float) = 1
_AlphaDstBlend ("Alpha Dst Blend", Float) = 0
_CharEnableAnyHit ("Enable RT Any-Hit", Float) = 1
_EnableAnyHit ("Enable RT Any-Hit", Float) = 1
_CharIgnoreHitThreshold ("IgnoreHit Threshold", Vector) = (1,1,0,0)
_MaterialNum ("Material Number", Float) = 0
_Color ("Color", Color) = (1,1,1,1)
_MainTex ("Albedo (RGB)", 2D) = "white" {}
_LightTex ("Light Tex", 2D) = "linearGray" {}
_OtherDataTex ("Other Data Tex", 2D) = "white" {}
_OtherDataTex2 ("Other Data Tex", 2D) = "white" {}
_UseOverlayTex ("Use Overlay Tex", Float) = 0
_OverlayTexScale ("OverlayTex Scale Offset", Float) = 1000
_AlphaClip ("Alpha Clipping", Float) = 0
_Cutoff ("Threshold", Range(0,1)) = 0.5
_BumpScale ("Normal Scale", Range(-5,5)) = 1
_Glossiness ("Smoothness", Range(0,1)) = 0.5
_Metallic ("Metallic", Range(0,1)) = 0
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
_UseAlpha ("Use Alpha", Float) = 0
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
_MatcapBrightnessAlpha ("Matcap Brightness Alpha", Range(0,10)) = 0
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
_UseAlphaFX ("Use Alpha FX", Float) = 0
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
_CharacterMainLightData1 ("Character Main Light Data1", Vector) = (0,0,0,0)
_HeadMatrixWS2OS0 ("HeadMatrixWS2OS0", Vector) = (1,0,0,0)
_HeadMatrixWS2OS1 ("HeadMatrixWS2OS1", Vector) = (0,1,0,0)
_HeadMatrixWS2OS2 ("HeadMatrixWS2OS2", Vector) = (0,0,1,0)
_HeadMatrixWS2OS3 ("HeadMatrixWS2OS3", Vector) = (1,1,1,0)
_OverrideMainLightParam ("覆盖主光源参数 1", Float) = 0
_OverrideMainLightParam2 ("覆盖主光源参数 2", Float) = 0
_OverrideMainLightParam3 ("覆盖主光源参数 3", Float) = 0
_OverrideMainLightParam4 ("覆盖主光源参数 4", Float) = 0
_OverrideMainLightParam5 ("覆盖主光源参数 5", Float) = 0
_OverrideMainLightColor ("MainLightColor 2", Color) = (1,1,1,1)
_OverrideMainLightColor2 ("MainLightColor 2", Color) = (1,1,1,1)
_OverrideMainLightColor3 ("MainLightColor 3", Color) = (1,1,1,1)
_OverrideMainLightColor4 ("MainLightColor 4", Color) = (1,1,1,1)
_OverrideMainLightColor5 ("MainLightColor 5", Color) = (1,1,1,1)
_BrightMultiplier ("Bright Multiplier 1 (CG Only)", Range(0,100)) = 1
_BrightMultiplier2 ("Bright Multiplier 2 (CG Only)", Range(0,100)) = 1
_BrightMultiplier3 ("Bright Multiplier 3 (CG Only)", Range(0,100)) = 1
_BrightMultiplier4 ("Bright Multiplier 4 (CG Only)", Range(0,100)) = 1
_BrightMultiplier5 ("Bright Multiplier 5 (CG Only)", Range(0,100)) = 1
_AdditionalLightIntensity ("Additional Light Intensity", Float) = 1
_CharacterSimplify ("Character Simplify", Float) = 0
_CharacterStencilOp ("Stencil Op", Float) = 0
_StencilReadMask ("StencilReadMask", Float) = 1
_StencilComFunc ("StencilCompareFunc", Float) = 0
_MarkAsIgnisFatuusMask ("Mark As Glitch Mask", Float) = 0
_MarkAsGhostMask ("Mark As Ghost Mask", Float) = 0
_MarkAsVfxMask ("Mark As VFX Mask", Float) = 0
_PerObjectShadowIntensity ("Per-Object Shadow Intensity 1", Range(0,1)) = 1
_PerObjectShadowIntensity2 ("Per-Object Shadow Intensity 2", Range(0,1)) = 1
_PerObjectShadowIntensity3 ("Per-Object Shadow Intensity 3", Range(0,1)) = 1
_PerObjectShadowIntensity4 ("Per-Object Shadow Intensity 4", Range(0,1)) = 1
_PerObjectShadowIntensity5 ("Per-Object Shadow Intensity 5", Range(0,1)) = 1
_SpecSocketBindPoseMat0 ("Spec Socket Bind Pose Mat 0", Vector) = (1,0,0,0)
_SpecSocketBindPoseMat1 ("Spec Socket Bind Pose Mat 1", Vector) = (0,1,0,0)
_SpecSocketBindPoseMat2 ("Spec Socket Bind Pose Mat 2", Vector) = (0,0,1,0)
_SpecSocketBindPoseMat3 ("Spec Socket Bind Pose Mat 3", Vector) = (0,0,0,1)
_SpecSocketPosOffset ("Spec Socket Pos Offset", Vector) = (0,0,0,1)
_SpecSocketGPUAnimInstanceID ("Spec Socket GPUAnimInstanceID", Float) = 0
_SpecSocketTotalNumberOfBones ("Spec Socket TotalNumberOfBones", Float) = 0
_SpecSocketBoneIndex ("Spec Socket Bone Index", Float) = 0
_CharacterStencilDepth ("StencilRef", Float) = 128
_CharacterStencilCompDepth ("StencilComp", Float) = 0
RecoveredAmbient ("Character indirect lighting", Vector) = (0.15,0.15,0.15,0)
RecoveredOverlayStrength ("Bound detail overlay strength", Range(0,1)) = 0
_CharacterOverlayTex ("Character detail overlay (linear)", 2D) = "gray" {}
}
SubShader {
Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" "Queue"="Transparent" }
LOD 0
Pass {
Name "RecoveredCharacterForward"
Tags { "LightMode"="UniversalForward" }
Cull [_Cull]
ZTest LEqual
ZWrite Off
ZClip On
Blend One OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGBA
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
  out float o5 : TEXCOORD5,
  out float3 p5 : TEXCOORD8,
  out float4 o6 : TEXCOORD7,
  out float4 o7 : SV_POSITION0)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float3(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1])) * v0.yyy;
  r0.xyz = (float3(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0])) * v0.xxx + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2])) * v0.zzz + r0.xyz;
  r0.xyz = (float3(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3])) + r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])) * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])) * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])) * r0.zzzz + r1.xyzw;
  o7.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])) + r1.xyzw;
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
  o6.y = r0.w ? 0 : v3.w;
  o6.z = r0.w ? 1.000000 : 0;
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
  o6.x = r0.w * -v3.w + 1;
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
      r3.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r1.www + r3.xyz;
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
        r3.xyz = (float3(_AmbientLights[11].x,_AmbientLights[11].y,_AmbientLights[11].z)) * r1.www + r3.xyz;
        r0.w = cmp(3 < (int)r0.w);
        if (r0.w != 0) {
          r4.xyz = (float3(_AmbientLights[12].x,_AmbientLights[12].y,_AmbientLights[12].z)) + -r0.xyz;
          r0.w = dot(r4.xyz, r4.xyz);
          r0.w = max(1.17549435e-38, r0.w);
          r1.w = rsqrt(r0.w);
          r4.xyz = r4.xyz * r1.www;
          r5.y = (_AmbientLights[14].x) * r0.w;
          r1.w = cmp(-0.5 < (_AmbientLights[14].y));
          r6.x = 1 / r0.w;
          r6.y = r5.y * r5.y;
          r5.x = 1;
          r5.xy = r1.ww ? r6.xy : r5.xy;
          r0.w = cmp((_AmbientLights[14].y) < -1.5);
          r1.w = cmp(r5.y >= 1);
          r1.w = r1.w ? 1.000000 : 0;
          r0.w = r0.w ? r1.w : r5.y;
          r0.w = saturate(1 + -r0.w);
          r0.w = r0.w * r0.w;
          r0.w = r5.x * r0.w;
          r1.w = dot((float3(_AmbientLights[13].x,_AmbientLights[13].y,_AmbientLights[13].z)), r4.xyz);
          r1.w = saturate(r1.w * (_AmbientLights[14].z) + (_AmbientLights[14].w));
          r1.w = r1.w * r1.w;
          r0.w = r1.w * r0.w;
          r0.w = ((0.0)) * r0.w;
          r3.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r0.www + r3.xyz;
        }
      }
    }
  } else {
    r3.xyz = float3(0,0,0);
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
  r3.w = 0;
  o5 = r3.w;
  p5 = r3.xyz;
  o6.w = 0;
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
float4 _Lut_Params_Char;













float _is_apply_lut_character_on;

float4 _AlphaBlendAlphaParams;



float3 _RimGlowColorForChara;
float _RimGlowIntensityForChara;
float4 _RimGlowStyleForChara;
float4 _PerObjectShadowAtlas_TexelSize;
float4x4 _FXCC_LutToneParams;
float4x4 _SceneWeatherParamsPart1;
float4x4 _FxFogParamsPartA;
float4x4 _FxFogParamsPartB;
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
float _Surface;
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

Texture2D<float4> _InternalLut_Char;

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

SamplerState sampler_Recovered_Linear_ClampU_ClampV_ClampW;












// 3Dmigoto declarations
#define cmp -


void RecoveredSurface(
  linear sample float4 v0 : TEXCOORD0,
  float4 v1 : TEXCOORD1,
  linear sample float4 v2 : TEXCOORD2,
  linear sample float4 v3 : TEXCOORD3,
  linear sample float4 v4 : TEXCOORD4,
  linear sample float v5 : TEXCOORD5,
  linear sample float3 w5 : TEXCOORD8,
  linear sample float4 v6 : TEXCOORD7,
  float4 v7 : SV_POSITION0,
  uint v8 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21,r22;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v8.x ? 1 : -1;
  r0.yz = cmp(float2(0.5,0.5) < (float2(_DoubleSided,_SymmetryUV)));
  r0.w = cmp((int)v8.x == 0);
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
  r0.yzw = _OtherDataTex2.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.yz, ((0.0))).zxy;
  r0.yzw = saturate(r0.yzw);
  r1.w = cmp(0.5 < (_MatCap));
  if (r1.w != 0) {
    r5.xy = cmp(float2(0.5,0.5) < (float2(_Emission,_UseMatCapMask)));
    r1.w = r5.y ? r5.x : 0;
    r2.w = -0.200000003 + r0.y;
    r2.w = 1.25 * r2.w;
    r2.w = max(0, r2.w);
    r1.w = r1.w ? r2.w : r0.y;
    r0.y = r5.x ? r1.w : 0;
  }
  r1.w = 5 * r4.y;
  r1.w = floor(r1.w);
  r1.w = 4 + -r1.w;
  r1.w = max(0, r1.w);
  r1.w = (int)r1.w;
  r1.w = cmp((int)r1.w == asint((asfloat(_SkinMatId))));
  r2.w = r1.w ? 0.000000 : 0;
  r4.w = cmp(0.5 < (_UseOverlayTex));
  r5.xy = (float2(_OverlayTexScale,_OverlayTexScale)) * v0.xy;
  r5.xyz = lerp(float3(0.5,0.5,0.5),_CharacterOverlayTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r5.xy, ((0.0))).xyz,RecoveredOverlayStrength);
  r1.xyz = r1.xyz * (float3(_Color.x,_Color.y,_Color.z)) + r5.xyz;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = r4.www ? r1.xyz : r2.xyz;
  r5.xyzw = cmp(r4.yyyy < float4(0.200000003,0.400000006,0.600000024,0.800000012));
  r2.x = r5.w ? (_AlbedoSmoothness2) : (_AlbedoSmoothness);
  r2.x = r5.z ? (_AlbedoSmoothness3) : r2.x;
  r2.x = r5.y ? (_AlbedoSmoothness4) : r2.x;
  r2.x = r5.x ? (_AlbedoSmoothness5) : r2.x;
  r6.x = v2.w;
  r6.y = v3.w;
  r6.z = v4.w;
  r7.xyz = (float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + -r6.xyz;
  r2.y = dot(r7.xyz, r7.xyz);
  r2.z = max(1.17549435e-38, r2.y);
  r2.z = rsqrt(r2.z);
  r8.xyz = r7.xyz * r2.zzz;
  r4.y = sqrt(r2.y);
  r4.w = cmp(0 < 1);
  if (r4.w != 0) {
    r7.w = (int)((float4(0,0,0,0)).z);
    r8.w = 1 + -1;
    r7.w = min((int)r8.w, (int)r7.w);
    r7.w = max(0, (int)r7.w);
    r9.x = RecoveredEntityValue(0/4);
    r9.y = RecoveredEntityValue(0/4+1);
    r9.z = RecoveredEntityValue(0/4+2);
    r9.w = RecoveredEntityValue(0/4+3);
    r10.x = RecoveredEntityValue(16/4);
    r10.y = RecoveredEntityValue(16/4+1);
    r10.z = RecoveredEntityValue(16/4+2);
    r10.w = RecoveredEntityValue(16/4+3);
    r11.y = RecoveredEntityValue(32/4);
    r11.x = r10.w;
  } else {
    r11.xy = float2(0,0);
    r9.xyzw = float4(0,0,0,0);
    r10.xyz = float3(0,0,0);
  }
  r10.xyz = r10.xyz + -r6.xyz;
  r7.w = dot(r10.xyz, r10.xyz);
  r7.w = max(1.17549435e-38, r7.w);
  r8.w = rsqrt(r7.w);
  r9.w = r9.w * r9.w;
  r7.w = r7.w / r9.w;
  r7.w = 1 + -r7.w;
  r7.w = max(0, r7.w);
  r9.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r9.xyz;
  r9.xyz = r7.www * r9.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r9.w = -1 + r7.w;
  r7.w = r7.w * r9.w + 1;
  r11.zw = cmp(float2(0.5,0.5) < (float2((0.0),_is_apply_lut_character_on)));
  if (r11.z != 0) {
    r9.w = r5.w ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
    r9.w = r5.z ? (_PerObjectShadowIntensity3) : r9.w;
    r9.w = r5.y ? (_PerObjectShadowIntensity4) : r9.w;
    r9.w = r5.x ? (_PerObjectShadowIntensity5) : r9.w;
    r12.xyz = r3.xyw * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + r6.xyz;
    r12.xyz = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r12.xyz;
    r13.xyz = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r12.yyy;
    r12.xyw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r12.xxx + r13.xyz;
    r12.xyz = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r12.zzz + r12.xyw;
    r12.xyz = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r12.xyz;
    r12.xy = r12.xy * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
    r13.xy = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r12.xy;
    r10.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xy, r12.z).x;
    r13.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r12.xyxy;
    r11.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xy, r12.z).x;
    r10.w = r11.z + r10.w;
    r11.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.zw, r12.z).x;
    r10.w = r11.z + r10.w;
    r13.xy = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r12.xy;
    r11.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xy, r12.z).x;
    r10.w = r11.z + r10.w;
    r13.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r12.xyxy;
    r11.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xy, r12.z).x;
    r10.w = r11.z + r10.w;
    r11.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.zw, r12.z).x;
    r10.w = r11.z + r10.w;
    r13.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r12.xyxy;
    r11.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.xy, r12.z).x;
    r10.w = r11.z + r10.w;
    r11.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r13.zw, r12.z).x;
    r10.w = r11.z + r10.w;
    r11.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xy, r12.z).x;
    r10.w = r11.z + r10.w;
    r10.w = r10.w * 0.111100003 + -1;
    r9.w = r10.w * r9.w;
    r9.w = (_PerObjectShadowData.x) * r9.w;
    r12.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + r6.xyz;
    r13.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + r6.xyz;
    r14.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + r6.xyz;
    r15.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + r6.xyz;
    r12.x = dot(r12.xyz, r12.xyz);
    r12.y = dot(r13.xyz, r13.xyz);
    r12.z = dot(r14.xyz, r14.xyz);
    r12.w = dot(r15.xyz, r15.xyz);
    r12.xyzw = cmp(r12.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r13.xyzw = r12.xyzw ? float4(1,1,1,1) : 0;
    r12.xyz = r12.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r12.xyz = r13.yzw + r12.xyz;
    r13.yzw = max(float3(0,0,0), r12.xyz);
    r10.w = dot(r13.xyzw, float4(4,3,2,1));
    r12.z = 4 + -r10.w;
    r10.w = (uint)r12.z;
    r10.w = (uint)r10.w << 2;
    r13.xyz = RecoveredCB1((int)(r10.w+1)).xyz * v3.www;
    r13.xyz = RecoveredCB1((int)(r10.w+0)).xyz * v2.www + r13.xyz;
    r13.xyz = RecoveredCB1((int)(r10.w+2)).xyz * v4.www + r13.xyz;
    r13.xyz = RecoveredCB1((int)(r10.w+3)).xyz + r13.xyz;
    r14.xy = float2(1024,1024) * r13.xy;
    r14.xy = frac(r14.xy);
    r10.w = dot(r14.xy, float2(12.9898005,78.2330017));
    r10.w = sin(r10.w);
    r10.w = 43758.5469 * r10.w;
    r10.w = frac(r10.w);
    sincos(r10.w, r14.x, r15.x);
    r16.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r14.xz = r14.xx;
    r14.yw = r15.xx;
    r14.xyzw = r14.xyzw * r16.xyzw;
    r15.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r10.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r15.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r15.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r15.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r15.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r15.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r15.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r15.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r15.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r15.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r14.xyzw;
    r15.xy = r15.xz + r15.yw;
    r12.xy = r15.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r14.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r14.xyzw;
    r14.xy = r14.xz + r14.yw;
    r12.xy = r14.xy + r13.xy;
    r11.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r12.xyz, r13.z).x;
    r10.w = r11.z + r10.w;
    r10.w = (_MainLightShadowParamsNew.x) * r10.w;
    r11.z = 1 + -(_MainLightShadowParamsNew.x);
    r10.w = r10.w * 0.0908999965 + r11.z;
    r11.z = cmp(0 >= r13.z);
    r12.x = cmp(r13.z >= 1);
    r11.z = (int)r11.z | (int)r12.x;
    r10.w = r11.z ? 1 : r10.w;
    r11.z = 1 + -r11.x;
    r11.x = (_EntityInfo.y) * r11.z + r11.x;
    r10.w = r11.x * r10.w;
    r11.x = saturate(r11.y * 2 + -1);
    r11.y = ((float4(_MainLightColor.rgb,1)).w) * r11.x;
    r11.z = cmp(0.5 < (_PerObjectShadowData.x));
    r9.w = r11.x * r9.w + 1;
    r9.w = min(1, r9.w);
    r9.w = r11.z ? r9.w : 1;
    r9.w = r9.w * r10.w;
    r10.w = 1 + -(_ReceiveShadows);
    r10.w = r9.w * (_ReceiveShadows) + r10.w;
    r11.x = (_ReceiveShadows) * r11.y;
    r11.y = -r11.y * (_ReceiveShadows) + 1;
    r9.w = r9.w * r11.x + r11.y;
  } else {
    r10.w = 1;
    r9.w = 1;
  }
  r11.x = saturate(2.5 * ((float4(0,0,0,0)).w));
  r11.y = 1 + -r11.x;
  r9.w = r11.y * r9.w + r11.x;
  r9.xyz = float3(-0.800000012,-0.800000012,-0.800000012) + r9.xyz;
  r9.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r9.xyz + float3(0.800000012,0.800000012,0.800000012);
  r2.y = rsqrt(r2.y);
  r11.xyz = r7.xyz * r2.yyy;
  r10.xyz = r10.xyz * r8.www + -r11.xyz;
  r10.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r10.xyz + r11.xyz;
  r2.y = cmp(((float4(0,0,0,0)).w) != 0.000000);
  r6.y = dot((float3((float4(0,0,0,0)).x,(float4(0,0,0,0)).y,(float4(0,0,0,0)).z)), r6.xyz);
  r6.y = saturate(-((float4(0,0,0,0)).w) + r6.y);
  r11.xyz = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) * r9.xyz;
  r12.xyz = (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r9.xyz;
  r12.xyz = -r9.xyz * (float3((float4(1,1,1,0)).x,(float4(1,1,1,0)).y,(float4(1,1,1,0)).z)) + r12.xyz;
  r11.xyz = (float3((float4(1,1,1,0)).w,(float4(1,1,1,0)).w,(float4(1,1,1,0)).w)) * r12.xyz + r11.xyz;
  r11.xyz = r11.xyz + -r9.xyz;
  r11.xyz = r6.yyy * r11.xyz + r9.xyz;
  r9.xyz = r2.yyy ? r11.xyz : r9.xyz;
  r2.x = max(9.99999975e-06, r2.x);
  r2.y = rcp(r2.x);
  r6.y = dot(r3.xyw, r10.xyz);
  r8.w = 1 + r6.y;
  r11.x = 3 * r10.y;
  r11.x = min(1, r11.x);
  r11.x = -r11.x * 0.5 + r3.y;
  r11.x = saturate(1.5 + r11.x);
  r8.w = r8.w * r11.x + -1;
  r8.w = r8.w + -r6.y;
  r8.w = v6.y * r8.w + r6.y;
  r3.z = r3.z * 2 + r8.w;
  r11.x = 3 * r3.z;
  r12.xy = float2(1.5,4.5) * r2.xx;
  r11.yz = r3.zz * float2(3,3) + -r12.xy;
  r11.xyz = float3(3,1,-1) + r11.xyz;
  r2.x = -r2.x * 3 + 2;
  r12.xyw = r11.xyz / r2.xxx;
  r11.xyz = float3(1,1,1) + -r12.xyw;
  r13.xyz = float3(0.333299994,-0.333299994,-0.333299994) + r3.zzz;
  r13.xyz = r2.yyy * r13.xyz + float3(0.5,0.5,-0.5);
  r14.xyz = float3(1,1,1) + -r13.xyz;
  r15.xy = min(r14.yx, r12.yx);
  r12.xz = min(r13.xz, r11.yz);
  r15.z = r11.x;
  r15.w = r12.x;
  r11.xyz = saturate(r15.zyw);
  r15.y = saturate(min(r14.z, r13.y));
  r15.x = saturate(r15.x);
  r12.zw = saturate(r12.zw);
  r2.x = r10.w + -r9.w;
  r2.x = (_EntityInfo.y) * r2.x + r9.w;
  r13.xyzw = r2.xxxx * float4(2,2,-2,-2) + float4(0,-1,1,2);
  r13.x = saturate(min(r13.x, r13.w));
  r13.yz = saturate(r13.yz);
  r2.x = cmp(0.5 < (_EntityInfo.y));
  if (r2.x != 0) {
    if (r4.w != 0) {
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
    r12.xy = -r13.zx * r2.xx + r13.zx;
    r2.y = r12.x + r12.y;
    r14.z = r13.y + r2.y;
    if (r4.w != 0) {
      r2.y = (int)((float4(0,0,0,0)).z);
      r8.w = 1 + -1;
      r2.y = min((int)r8.w, (int)r2.y);
      r2.y = max(0, (int)r2.y);
      r2.y = RecoveredEntityValue(28/4);
    } else {
      r2.y = 0;
    }
    r13.xy = r14.yz * r2.yy;
    r12.xy = -r14.yz * r2.yy + r14.yz;
    r2.y = r12.x + r12.y;
    r13.z = r13.z * r2.x + r2.y;
  } else {
    if (r4.w != 0) {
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
  r2.x = 1 + -r11.x;
  r2.x = r2.x + -r11.y;
  r2.x = r2.x + -r11.z;
  r2.x = r13.z * r2.x + r11.z;
  r2.y = r13.x + r13.y;
  r12.xy = r15.xy * r2.yy;
  r2.y = r12.z + r12.w;
  r2.y = r2.y * r13.x + r12.y;
  r8.w = r13.y * r12.z;
  r11.z = v6.x * r11.x;
  r11.x = -r11.x * v6.x + r11.x;
  r11.x = r11.y + r11.x;
  r13.xzw = r5.www ? (float3(_ShallowColor2.x,_ShallowColor2.y,_ShallowColor2.z)) : (float3(_ShallowColor.x,_ShallowColor.y,_ShallowColor.z));
  r13.xzw = r5.zzz ? (float3(_ShallowColor3.x,_ShallowColor3.y,_ShallowColor3.z)) : r13.xzw;
  r13.xzw = r5.yyy ? (float3(_ShallowColor4.x,_ShallowColor4.y,_ShallowColor4.z)) : r13.xzw;
  r13.xzw = r5.xxx ? (float3(_ShallowColor5.x,_ShallowColor5.y,_ShallowColor5.z)) : r13.xzw;
  r14.xyz = r5.www ? (float3(_ShadowColor2.x,_ShadowColor2.y,_ShadowColor2.z)) : (float3(_ShadowColor.x,_ShadowColor.y,_ShadowColor.z));
  r14.xyz = r5.zzz ? (float3(_ShadowColor3.x,_ShadowColor3.y,_ShadowColor3.z)) : r14.xyz;
  r14.xyz = r5.yyy ? (float3(_ShadowColor4.x,_ShadowColor4.y,_ShadowColor4.z)) : r14.xyz;
  r14.xyz = r5.xxx ? (float3(_ShadowColor5.x,_ShadowColor5.y,_ShadowColor5.z)) : r14.xyz;
  r15.xyz = r1.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r16.xyz = r1.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r17.xyz = r1.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r18.xyz = r1.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r19.xyz = r1.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r20.xyz = r1.www ? (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) : (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z));
  r12.yz = float2(0.437249988,0.0500000007) * r4.yy;
  r11.y = min(1, r12.y);
  r21.x = r11.y * ((float4(0,0,0,0)).w) + -r11.y;
  r21.y = -r11.y * ((float4(0,0,0,0)).w) + r11.y;
  r21.xy = float2(1,-1) + r21.xy;
  r21.xy = (float2(_ShadowColorFadeByZ,_ShadowColorFadeByZ)) * r21.xy + float2(0,1);
  r13.xzw = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r13.xzw;
  r11.y = r13.x + r13.z;
  r11.y = r11.y + r13.w;
  r11.y = 0.333330005 * r11.y;
  r22.xyz = saturate(r13.xzw / r11.yyy);
  r13.xzw = r13.xzw * r21.yyy;
  r13.xzw = r22.xyz * r21.xxx + r13.xzw;
  r14.xyz = float3(6.10351562e-05,6.10351562e-05,6.10351562e-05) + r14.xyz;
  r11.y = r14.x + r14.y;
  r11.y = r11.y + r14.z;
  r11.y = 0.333330005 * r11.y;
  r22.xyz = saturate(r14.xyz / r11.yyy);
  r14.xyz = r14.xyz * r21.yyy;
  r14.xyz = r22.xyz * r21.xxx + r14.xyz;
  r15.xyz = r13.xzw * r15.xyz;
  r13.xzw = r13.xzw * r16.xyz;
  r16.xyz = r14.xyz * r17.xyz;
  r14.xyz = r14.xyz * r20.xyz;
  r17.xyz = float3(1.17549435e-38,1.17549435e-38,1.17549435e-38) + r9.xyz;
  r11.y = max(r17.x, r17.y);
  r11.y = max(r11.y, r17.z);
  r11.y = rcp(r11.y);
  if (r4.w != 0) {
    r12.y = (int)((float4(0,0,0,0)).z);
    r14.w = 1 + -1;
    r12.y = min((int)r14.w, (int)r12.y);
    r12.y = max(0, (int)r12.y);
    r12.y = RecoveredEntityValue(32/4);
  } else {
    r12.y = 0;
  }
  r14.w = 1 + -r7.w;
  r7.w = r12.y * r14.w + r7.w;
  r17.xyz = r9.xyz * r7.www;
  r7.w = min(1, r11.y);
  r20.xyz = r17.xyz * r7.www;
  r18.xyz = r18.xyz * r8.www;
  r18.xyz = r19.xyz * r2.yyy + r18.xyz;
  r18.xyz = r12.www * r13.yyy + r18.xyz;
  r16.xyz = r16.xyz * r11.xxx;
  r11.xyz = r14.xyz * r11.zzz + r16.xyz;
  r11.xyz = r13.xzw * r2.xxx + r11.xyz;
  r11.xyz = r15.xyz * r12.xxx + r11.xyz;
  r11.xyz = r11.xyz * r20.xyz;
  r11.xyz = r17.xyz * r18.xyz + r11.xyz;
  r11.xyz = r11.xyz + -r9.xyz;
  r9.xyz = (float3(_Color.w,_Color.w,_Color.w)) * r11.xyz + r9.xyz;
  r2.x = cmp(0.5 < v6.z);
  if (r1.w == 0) {
    r11.xyz = r2.xxx ? r3.xyw : v2.xyz;
    r1.w = dot(r1.xyz, float3(0.289999992,0.600000024,0.109999999));
    r2.y = cmp(v6.z < 0.5);
    r12.xy = r1.ww * float2(0.287499994,0.400000006) + float2(1.4375,1);
    r7.w = dot(r10.xyz, r11.xyz);
    r8.w = r7.w + -r6.y;
    r8.w = saturate(-r8.w * 3 + 1);
    r11.x = r8.w + r8.w;
    r8.w = sqrt(r8.w);
    r8.w = r11.x * r8.w;
    r8.w = min(1, r8.w);
    r11.x = r6.y * 0.5 + 0.5;
    r11.y = saturate(r6.y);
    r8.w = r11.x * r8.w + -r11.y;
    r8.w = r8.w * 0.5 + r11.y;
    r7.w = saturate(r7.w);
    r11.x = max(r1.y, r1.z);
    r11.x = max(r11.x, r1.x);
    r11.y = cmp(1 < r11.x);
    r13.xyz = r1.xyz / r11.xxx;
    r11.xyz = r11.yyy ? r13.xyz : r1.xyz;
    r12.w = 1 + -r12.x;
    r8.w = r8.w * r12.w + r12.x;
    r11.xyz = log2(r11.xyz);
    r11.xyz = r11.xyz * r8.www;
    r11.xyz = exp2(r11.xyz);
    r13.xyz = r11.xyz + -r1.xyz;
    r13.xyz = r13.xyz * float3(0.5,0.5,0.5) + r1.xyz;
    r11.xyz = -r13.xyz + r11.xyz;
    r11.xyz = r7.www * r11.xyz + r13.xyz;
    r1.w = -r1.w * 0.0500000007 + 1.04999995;
    r13.xyz = log2(r1.xyz);
    r12.xyw = r13.xyz * r12.yyy;
    r12.xyw = exp2(r12.xyw);
    r12.xyw = r12.xyw * r1.www;
    r1.xyz = r2.yyy ? r11.xyz : r12.xyw;
  }
  r1.w = -r0.x * 0.959999979 + 0.959999979;
  r11.xyz = r1.xyz * r1.www;
  r12.xyw = float3(-0.0399999991,-0.0399999991,-0.0399999991) + r1.xyz;
  r12.xyw = r0.xxx * r12.xyw + float3(0.0399999991,0.0399999991,0.0399999991);
  r2.y = -r0.w * (_Glossiness) + 1;
  r2.y = r2.y * r2.y;
  r7.w = r2.y * 4 + 2;
  r8.w = r2.y * r2.y;
  r13.x = r2.y * r2.y + -1;
  r13.yzw = (float3((float4(RecoveredAmbient.rgb,0)).x,(float4(RecoveredAmbient.rgb,0)).y,(float4(RecoveredAmbient.rgb,0)).z)) + r9.xyz;
  r13.yzw = w5.xyz + r13.yzw;
  r13.y = dot(r13.yzw, float3(0.212672904,0.715152204,0.0721750036));
  r13.z = ((float4(1,10,0,0)).y) + -((float4(1,10,0,0)).x);
  r13.w = 1 / r13.z;
  r14.x = -((float4(1,10,0,0)).x) * r13.w + 1;
  r13.w = r13.y * r13.w + r14.x;
  r13.w = rcp(r13.w);
  r13.z = -r13.z * r13.w + ((float4(1,10,0,0)).y);
  r13.w = cmp(r13.y < ((float4(1,10,0,0)).x));
  r13.z = r13.w ? r13.y : r13.z;
  r13.y = 9.99999975e-05 + r13.y;
  r13.y = r13.z / r13.y;
  r14.xyz = r13.yyy * r9.xyz;
  r15.xyz = r5.www ? (float3(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z)) : (float3(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z));
  r15.xyz = r5.zzz ? (float3(_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z)) : r15.xyz;
  r15.xyz = r5.yyy ? (float3(_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z)) : r15.xyz;
  r15.xyz = r5.xxx ? (float3(_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z)) : r15.xyz;
  r13.z = r5.w ? (_HighlightShape2) : (_HighlightShape);
  r13.z = r5.z ? (_HighlightShape3) : r13.z;
  r13.z = r5.y ? (_HighlightShape4) : r13.z;
  r13.z = r5.x ? (_HighlightShape5) : r13.z;
  r13.w = cmp(0.5 < r13.z);
  if (r13.w != 0) {
    r3.z = saturate(r3.z * 1.5 + -0.5);
    r13.w = r5.w ? (_ShapeSoftness2) : (_ShapeSoftness);
    r13.w = r5.z ? (_ShapeSoftness3) : r13.w;
    r13.w = r5.y ? (_ShapeSoftness4) : r13.w;
    r13.w = r5.x ? (_ShapeSoftness5) : r13.w;
    r16.xyz = r7.xyz * r2.zzz + r10.xyz;
    r14.w = dot(r16.xyz, r16.xyz);
    r14.w = rsqrt(r14.w);
    r16.xyz = r16.xyz * r14.www;
    r14.w = saturate(dot(r3.xyw, r16.xyz));
    r3.z = r3.z * r3.z;
    r3.z = -r3.z * r14.w + 1;
    r3.z = r4.x + -r3.z;
    r13.w = max(9.99999975e-06, r13.w);
    r4.x = saturate(r3.z / r13.w);
  }
  r3.z = (_SpecIntensity) * r4.x;
  r15.xyz = r3.zzz * r15.xyz;
  r15.xyz = r15.xyz * r12.xyw;
  r3.z = cmp(r13.z < 0.5);
  r7.xyz = r7.xyz * r2.zzz + r10.xyz;
  r2.z = dot(r7.xyz, r7.xyz);
  r2.z = rsqrt(r2.z);
  r7.xyz = r7.xyz * r2.zzz;
  r2.z = r5.w ? (_SpecularRange2) : (_SpecularRange);
  r2.z = r5.z ? (_SpecularRange3) : r2.z;
  r2.z = r5.y ? (_SpecularRange4) : r2.z;
  r2.z = r5.x ? (_SpecularRange5) : r2.z;
  r4.x = r2.z * r6.y;
  r4.x = saturate(r4.x * 0.75 + 0.25);
  r13.z = dot(r3.xyw, r7.xyz);
  r13.z = r13.z * r2.z;
  r13.z = saturate(r13.z * 0.75 + 0.25);
  r7.x = dot(r10.xyz, r7.xyz);
  r2.z = r7.x * r2.z;
  r2.z = saturate(r2.z * 0.75 + 0.25);
  r7.x = r13.z * r13.z;
  r7.x = r7.x * r13.x + 1.00001001;
  r2.z = r2.z * r2.z;
  r7.x = r7.x * r7.x;
  r2.z = max(0.100000001, r2.z);
  r7.x = r7.x * r2.z;
  r7.x = r7.x * r7.w;
  r7.x = r8.w / r7.x;
  r0.w = saturate(-r0.w * (_Glossiness) + r7.x);
  r0.w = r0.w * r4.x;
  r2.y = max(9.99999975e-06, r2.y);
  r0.w = r0.w / r2.y;
  r2.y = r5.w ? (_ToonSpecular2) : (_ToonSpecular);
  r2.y = r5.z ? (_ToonSpecular3) : r2.y;
  r2.y = r5.y ? (_ToonSpecular4) : r2.y;
  r2.y = r5.x ? (_ToonSpecular5) : r2.y;
  r7.x = r5.w ? (_ModelSize2) : (_ModelSize);
  r7.x = r5.z ? (_ModelSize3) : r7.x;
  r7.x = r5.y ? (_ModelSize4) : r7.x;
  r7.x = r5.x ? (_ModelSize5) : r7.x;
  r2.y = r7.x * r2.y;
  r0.w = r2.y * r0.w;
  r0.w = saturate(10 * r0.w);
  r0.w = 100 * r0.w;
  r2.y = 0.166663334 / r2.z;
  r2.y = min(1, r2.y);
  r2.y = r2.y * r4.x;
  r2.y = 100 * r2.y;
  r0.w = r3.z ? r0.w : r2.y;
  r7.xyz = r0.www * r15.xyz;
  r13.xzw = r7.xyz * r14.xyz;
  r7.xyz = r7.xyz * r14.xyz + float3(-1,-1,-1);
  r7.xyz = max(float3(0,0,0), r7.xyz);
  r13.xzw = r11.xyz * r14.xyz + r13.xzw;
  r0.w = cmp((_Emission) >= 0.5);
  r15.xyz = r5.www ? (float3(_EmissionColor2.x,_EmissionColor2.y,_EmissionColor2.z)) : (float3(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z));
  r15.xyz = r5.zzz ? (float3(_EmissionColor3.x,_EmissionColor3.y,_EmissionColor3.z)) : r15.xyz;
  r15.xyz = r5.yyy ? (float3(_EmissionColor4.x,_EmissionColor4.y,_EmissionColor4.z)) : r15.xyz;
  r15.xyz = r5.xxx ? (float3(_EmissionColor5.x,_EmissionColor5.y,_EmissionColor5.z)) : r15.xyz;
  r15.xyz = r15.xyz * r0.yyy;
  r15.xyz = r15.xyz * r1.xyz;
  r15.xyz = r0.www ? r15.xyz : 0;
  r16.xyz = w5.xyz * r13.yyy;
  r13.xzw = r16.xyz * r11.xyz + r13.xzw;
  if (r4.w != 0) {
    r0.y = (int)((float4(0,0,0,0)).z);
    r0.w = 1 + -1;
    r0.y = min((int)r0.y, (int)r0.w);
    r0.y = max(0, (int)r0.y);
    r17.x = RecoveredEntityValue(96/4);
    r17.y = RecoveredEntityValue(96/4+1);
    r17.z = RecoveredEntityValue(96/4+2);
    r18.x = RecoveredEntityValue(112/4);
    r18.y = RecoveredEntityValue(112/4+1);
    r18.z = RecoveredEntityValue(112/4+2);
  } else {
    r17.xyz = float3(0,0,0);
    r18.xyz = float3(0,0,0);
  }
  r0.y = cmp(0.5 < ((0.0)));
  r17.xyz = r2.www ? r17.xyz : r18.xyz;
  r17.xyz = r0.yyy ? float3(0.0500000007,0.0500000007,0.0500000007) : r17.xyz;
  r18.xyz = r13.yyy * r1.xyz;
  r13.xzw = r17.xyz * r18.xyz + r13.xzw;
  if (r11.w != 0) {
    r17.xyz = (float3(_Lut_Params_Char.w,_Lut_Params_Char.w,_Lut_Params_Char.w)) * r13.wxz;
    r17.xyz = r17.xyz * float3(5.55555582,5.55555582,5.55555582) + float3(0.0479959995,0.0479959995,0.0479959995);
    r17.xyz = log2(r17.xyz);
    r17.xyz = saturate(r17.xyz * float3(0.0734997839,0.0734997839,0.0734997839) + float3(0.386036009,0.386036009,0.386036009));
    r17.yzw = (float3(_Lut_Params_Char.z,_Lut_Params_Char.z,_Lut_Params_Char.z)) * r17.xyz;
    r0.y = floor(r17.y);
    r1.xy = float2(0.5,0.5) * (float2(_Lut_Params_Char.x,_Lut_Params_Char.y));
    r18.yz = r17.zw * (float2(_Lut_Params_Char.x,_Lut_Params_Char.y)) + r1.xy;
    r18.x = r0.y * (_Lut_Params_Char.y) + r18.y;
    r17.yzw = _InternalLut_Char.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r18.xz, 0).xyz;
    r1.x = (_Lut_Params_Char.y);
    r1.y = 0;
    r1.xy = r18.xz + r1.xy;
    r18.xyz = _InternalLut_Char.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r1.xy, 0).xyz;
    r0.y = r17.x * (_Lut_Params_Char.z) + -r0.y;
    r18.xyz = r18.xyz + -r17.yzw;
    r17.xyz = r0.yyy * r18.xyz + r17.yzw;
    r18.xyz = saturate(r17.xyz);
    r18.xyz = float3(1,1,1) + -r18.xyz;
    r18.xyz = r18.xyz + -r17.xyz;
    r17.xyz = (float3(_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2])) * r18.xyz + r17.xyz;
    r0.y = saturate(dot(r17.xyz, float3(0.212672904,0.715152204,0.0721750036)));
    r0.y = -(_FXCC_LutToneParams[2][0]) + r0.y;
    r0.y = saturate((_FXCC_LutToneParams[2][1]) * r0.y);
    r18.x = (_FXCC_LutToneParams[1][0]) + -(_FXCC_LutToneParams[0][0]);
    r18.y = (_FXCC_LutToneParams[1][1]) + -(_FXCC_LutToneParams[0][1]);
    r18.z = (_FXCC_LutToneParams[1][2]) + -(_FXCC_LutToneParams[0][2]);
    r19.x = (_FXCC_LutToneParams[0][0]);
    r19.y = (_FXCC_LutToneParams[0][1]);
    r19.z = (_FXCC_LutToneParams[0][2]);
    r18.xyz = r0.yyy * r18.xyz + r19.xyz;
    r18.xyz = r18.xyz + -r17.xyz;
    r13.xzw = (float3(_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3])) * r18.xyz + r17.xyz;
  }
  r7.xyz = r13.xzw + r7.xyz;
  r0.y = cmp(0.5 >= ((0.0)));
  if (r0.y != 0) {
    r0.y = dot(r8.xyz, r10.xyz);
    r0.y = saturate(-r0.y * 0.5 + 0.5);
    r0.w = r0.y * 0.800000012 + 0.200000003;
    r1.x = r3.y * 0.5 + 0.5;
    r1.y = r1.x * r1.x;
    r1.x = r2.w ? r1.x : r1.y;
    r1.x = -0.200000003 + r1.x;
    r1.x = saturate(1.25 * r1.x);
    r1.y = r1.x * -2 + 3;
    r1.x = r1.x * r1.x;
    r1.x = r1.y * r1.x;
    r1.y = r1.x * r1.x;
    r1.y = r1.y * r1.y;
    r1.y = r1.x * r1.y;
    r10.xyz = r2.www ? float3(1,0.300000012,-1) : float3(0.5,1,-0.5);
    r2.y = r10.y + r10.z;
    r1.y = r1.y * r2.y + r10.x;
    r1.x = r1.x * r1.y + -0.100000001;
    r1.x = (_RimGlowStyleForChara.x) * r1.x + 0.100000001;
    r1.y = r6.y * 0.5 + 0.5;
    r1.y = r1.y * r9.w;
    r1.y = r1.y * 1.39999998 + 0.100000001;
    if (r4.w != 0) {
      r2.y = (int)((float4(0,0,0,0)).z);
      r2.z = 1 + -1;
      r2.y = min((int)r2.y, (int)r2.z);
      r2.y = max(0, (int)r2.y);
      r2.y = RecoveredEntityValue(32/4);
    } else {
      r2.y = 0;
    }
    r2.y = r2.y * 0.399999976 + r10.w;
    r2.y = saturate(0.600000024 + r2.y);
    r0.w = r1.x * r0.w;
    r0.w = r0.w * r1.y;
    r0.w = r0.w * r2.y;
    r1.x = cmp(0 != v6.z);
    r1.y = saturate(-r8.y);
    r2.y = r4.z * (_Metallic) + 2.5;
    r1.x = r1.x ? 4.5 : r2.y;
    r1.x = r1.y * r1.x + -0.5;
    r1.x = (_RimGlowStyleForChara.y) * r1.x + 1;
    r0.w = r1.x * r0.w;
    r1.x = 0.0833333358 * r4.y;
    r1.x = min(1, r1.x);
    r1.xy = r1.xx * float2(-0.300000012,-0.300000012) + float2(0.5,0.600000024);
    r2.y = dot(r8.xyz, r3.xyw);
    r2.y = 1 + -r2.y;
    r1.xy = r2.yy + -r1.xy;
    r1.xy = saturate(float2(3.33333325,5.00000048) * r1.xy);
    r2.yz = r1.xy * float2(-2,-2) + float2(3,3);
    r1.xy = r1.xy * r1.xy;
    r1.xy = r2.yz * r1.xy;
    r1.x = r2.w ? r1.x : r1.y;
    r1.y = dot((float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)), float3(0.330000013,0.330000013,0.330000013));
    r2.yzw = (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) * (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
    r2.yzw = r2.yzw * r2.yzw;
    r2.yzw = r2.yzw * r2.yzw;
    r3.x = dot(r2.yzw, float3(0.699999988,0.699999988,0.699999988));
    r3.x = max(0.00999999978, r3.x);
    r3.x = rcp(r3.x);
    r1.y = r3.x * r1.y;
    r2.yzw = r1.yyy * r2.yzw + -r14.xyz;
    r2.yzw = r10.www * r2.yzw + r14.xyz;
    r0.y = r0.y * r0.y;
    r0.y = log2(r0.y);
    r0.y = 20 * r0.y;
    r0.y = exp2(r0.y);
    r3.xyz = r9.xyz * r13.yyy + -r2.yzw;
    r2.yzw = r0.yyy * r3.xyz + r2.yzw;
    r2.yzw = -r9.xyz * r13.yyy + r2.yzw;
    r2.yzw = (float3(_RimGlowStyleForChara.z,_RimGlowStyleForChara.z,_RimGlowStyleForChara.z)) * r2.yzw + r14.xyz;
    r0.y = r11.x + r11.y;
    r0.y = r1.z * r1.w + r0.y;
    r0.y = 0.330000013 * r0.y;
    r0.y = r0.y * r0.y;
    r0.y = (_RimGlowStyleForChara.w) * r0.y;
    r0.y = r0.y * -0.199999988 + 1;
    r11.xyz = saturate(r11.xyz);
    r1.yzw = log2(r11.xyz);
    r1.yzw = float3(0.200000003,0.200000003,0.200000003) * r1.yzw;
    r1.yzw = exp2(r1.yzw);
    r3.x = dot(r1.yzw, r1.yzw);
    r3.x = max(6.10351562e-05, r3.x);
    r3.x = rsqrt(r3.x);
    r1.yzw = r3.xxx * r1.yzw;
    r3.xyz = (int3)r1.yzw & int3(0x7fffffff,0x7fffffff,0x7fffffff);
    r3.xyz = cmp(int3(0x7f800000,0x7f800000,0x7f800000) < (uint3)r3.xyz);
    r3.x = (int)r3.y | (int)r3.x;
    r3.x = (int)r3.z | (int)r3.x;
    r1.yzw = r3.xxx ? float3(0,0,0) : r1.yzw;
    r3.x = 48 * (_RimGlowIntensityForChara);
    r0.y = 0.100000001 * r0.y;
    r3.yzw = r0.yyy * r1.yzw;
    r1.yzw = -r0.yyy * r1.yzw + r12.xyw;
    r1.yzw = r0.xxx * r1.yzw + r3.yzw;
    r1.yzw = r3.xxx * r1.yzw;
    r0.x = r1.x * r0.w;
    r0.xyw = r0.xxx * r2.yzw;
    r0.xyw = r0.xyw * r1.yzw;
    r1.xyz = r5.www ? (float3(_RimGlowLightColor2.x,_RimGlowLightColor2.y,_RimGlowLightColor2.z)) : (float3(_RimGlowLightColor.x,_RimGlowLightColor.y,_RimGlowLightColor.z));
    r1.xyz = r5.zzz ? (float3(_RimGlowLightColor3.x,_RimGlowLightColor3.y,_RimGlowLightColor3.z)) : r1.xyz;
    r1.xyz = r5.yyy ? (float3(_RimGlowLightColor4.x,_RimGlowLightColor4.y,_RimGlowLightColor4.z)) : r1.xyz;
    r1.xyz = r5.xxx ? (float3(_RimGlowLightColor5.x,_RimGlowLightColor5.y,_RimGlowLightColor5.z)) : r1.xyz;
    r0.xyw = r1.xyz * r0.xyw;
    r1.x = saturate(r4.y * 0.200000003 + -1);
    r1.x = r1.x * -0.699999988 + 1;
    r1.yzw = r1.xxx * r0.xyw;
    r0.x = r1.y + r1.z;
    r0.x = r0.w * r1.x + r0.x;
    r0.x = r0.x * r0.x;
    r0.x = r0.x * 0.0500000007 + 1;
    r0.xyw = r1.yzw * r0.xxx;
    r1.x = r2.x ? 0.5 : 1;
    r0.xyw = r1.xxx * r0.xyw;
    r1.x = cmp(0.5 < ((float4(0,0,0,0)).w));
    r1.yzw = min(float3(0.699999988,0.699999988,0.699999988), r0.xyw);
    r0.xyw = r1.xxx ? r1.yzw : r0.xyw;
    r0.xyw = (float3(_RimGlowColorForChara.x,_RimGlowColorForChara.y,_RimGlowColorForChara.z)) * r0.xyw;
  } else {
    r0.xyw = float3(0,0,0);
  }
  r0.xyw = (float3(_Color.w,_Color.w,_Color.w)) * r0.xyw;
  r1.xyz = r16.xyz * float3(2,2,2) + float3(1,1,1);
  r2.xyz = r1.xyz * r0.xyw;
  r3.xyz = r7.xyz + r15.xyz;
  r1.w = dot(r2.xyz, float3(0.298999995,0.587000012,0.114));
  r0.xyw = r0.xyw * r1.xyz + -r1.www;
  r0.xyw = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.xyw + r1.www;
  r0.xyw = float3(-0.5,-0.5,-0.5) + r0.xyw;
  r0.xyw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyw + float3(0.5,0.5,0.5);
  r0.xyw = max(float3(0,0,0), r0.xyw);
  r0.xyw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.xyw;
  r1.x = dot(r3.xyz, float3(0.298999995,0.587000012,0.114));
  r1.yzw = r3.xyz + -r1.xxx;
  r1.xyz = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r1.yzw + r1.xxx;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.xyz = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r1.xyz + float3(0.5,0.5,0.5);
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.w = (_Override) * (_OverrideColor.w);
  r2.xyz = (float3(_OverrideColor.x,_OverrideColor.y,_OverrideColor.z)) + -r1.xyz;
  r1.xyz = r1.www * r2.xyz + r1.xyz;
  r1.w = -(_OverrideColor.w) * (_Override) + 1;
  r0.xyw = r0.xyw * r1.www + r1.xyz;

  o0=float4(r0.xyw*r0.z,r0.z);return;
}

float4 ForwardFragment(linear sample float4 v0 : TEXCOORD0,
float4 v1 : TEXCOORD1,
linear sample float4 v2 : TEXCOORD2,
linear sample float4 v3 : TEXCOORD3,
linear sample float4 v4 : TEXCOORD4,
linear sample float v5 : TEXCOORD5,
linear sample float3 w5 : TEXCOORD8,
linear sample float4 v6 : TEXCOORD7,
float4 v7 : SV_POSITION0,
uint v8 : SV_IsFrontFace0) : SV_Target0 {
float4 g0=0;
RecoveredSurface(v0,v1,v2,v3,v4,v5,w5,v6,v7,v8,g0);
return g0;
}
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
  out float4 o3 : TEXCOORD6,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD7,
  out float3 o6 : TEXCOORD8)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7;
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
  r1.x = dot(r3.xyz, r3.xyz);
  r1.x = max(1.17549435e-38, r1.x);
  r1.x = rsqrt(r1.x);
  r1.xyz = r3.xyz * r1.xxx;
  r3.xy = (float2(unity_MatrixV[0][1],unity_MatrixV[1][1])) * r1.yy;
  r3.xy = (float2(unity_MatrixV[0][0],unity_MatrixV[1][0])) * r1.xx + r3.xy;
  r3.xy = (float2(unity_MatrixV[0][2],unity_MatrixV[1][2])) * r1.zz + r3.xy;
  r3.z = 9.99999975e-06;
  r1.w = dot(r3.xyz, r3.xyz);
  r1.w = rsqrt(r1.w);
  r3.xy = r3.xy * r1.ww;
  r1.w = rcp((unity_CameraProjection[1][1]));
  r2.w = -r2.z * r1.w;
  r4.xyz = saturate(r2.www * float3(10,1,0.5) + float3(0,-0.100000001,-1.04999995));
  r2.w = 0.00104999996 * r4.x;
  r3.z = -r4.x * 0.00104999996 + 0.00499999989;
  r2.w = r4.y * r3.z + r2.w;
  r3.z = 0.00350000011 + -r2.w;
  r2.w = r4.z * r3.z + r2.w;
  r3.z = (unity_OrthoParams.y) * 0.00499999989 + -r2.w;
  r2.w = (unity_OrthoParams.w) * r3.z + r2.w;
  r3.z = (_OutlineWidth) * v3.x;
  r2.w = r3.z * r2.w;
  r3.xy = r3.xy * r2.ww;
  r2.w = cmp(0.5 < ((float4(1,1,1,1)).w));
  r1.w = r2.z * r1.w + ((float4(1,1,1,1)).x);
  r1.w = r1.w / ((float4(1,1,1,1)).y);
  r1.w = min(1, abs(r1.w));
  r3.z = 1 + -((float4(1,1,1,1)).z);
  r1.w = r1.w * r3.z + ((float4(1,1,1,1)).z);
  r1.w = r2.w ? r1.w : 1;
  r2.xy = r3.xy * r1.ww + r2.xy;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  r3.xyz = r3.xyz * r0.www;
  r2.xyz = r3.xyz * (float3(_MaxOutlineZOffset,_MaxOutlineZOffset,_MaxOutlineZOffset)) + r2.xyz;
  r3.x = (glstate_matrix_projection[0][0]);
  r3.y = (glstate_matrix_projection[0][2]);
  r3.zw = (float2(glstate_matrix_projection[0][3],glstate_matrix_projection[2][3]));
  r2.w = 1;
  o0.x = dot(r3.xyz, r2.xzw);
  r3.x = (glstate_matrix_projection[1][1]);
  r3.y = (glstate_matrix_projection[1][2]);
  r3.z = (glstate_matrix_projection[1][3]);
  o0.y = dot(r3.xyz, r2.yzw);
  r3.x = (glstate_matrix_projection[2][0]);
  r3.y = (glstate_matrix_projection[2][1]);
  r3.z = (glstate_matrix_projection[2][2]);
  o0.z = dot(r3.xyzw, r2.xyzw);
  r2.x = (glstate_matrix_projection[3][2]);
  r2.y = (glstate_matrix_projection[3][3]);
  o0.w = dot(r2.xy, r2.zw);
  o1.xy = v4.xy * (float2(_MainTex_ST.x,_MainTex_ST.y)) + (float2(_MainTex_ST.z,_MainTex_ST.w));
  o4.xyzw = v7.xyxy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.y)) + (float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.w));
  r2.xyz = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + r0.xyz;
  r3.xyz = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + r0.xyz;
  r4.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + r0.xyz;
  r5.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + r0.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.y = dot(r3.xyz, r3.xyz);
  r2.z = dot(r4.xyz, r4.xyz);
  r2.w = dot(r5.xyz, r5.xyz);
  r2.xyzw = cmp(r2.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
  r3.xyzw = r2.xyzw ? float4(1,1,1,1) : 0;
  r2.xyz = r2.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
  r2.xyz = r3.yzw + r2.xyz;
  r3.yzw = max(float3(0,0,0), r2.xyz);
  r0.w = dot(r3.xyzw, float4(4,3,2,1));
  r0.w = 4 + -r0.w;
  r1.w = (uint)r0.w;
  r1.w = (uint)r1.w << 2;
  r2.xyz = RecoveredCB2((int)(r1.w+1)).xyz * r0.yyy;
  r2.xyz = RecoveredCB2((int)(r1.w+0)).xyz * r0.xxx + r2.xyz;
  r2.xyz = RecoveredCB2((int)(r1.w+2)).xyz * r0.zzz + r2.xyz;
  o3.xyz = RecoveredCB2((int)(r1.w+3)).xyz + r2.xyz;
  r1.w = min(4, ((float4(0,0,0,0)).x));
  r1.w = (int)r1.w;
  r2.x = cmp(0 < (int)r1.w);
  if (r2.x != 0) {
    r2.xyz = (float3(_AmbientLights[0].x,_AmbientLights[0].y,_AmbientLights[0].z)) + -r0.xyz;
    r2.w = dot(r2.xyz, r2.xyz);
    r2.w = max(1.17549435e-38, r2.w);
    r3.x = rsqrt(r2.w);
    r2.xyz = r3.xxx * r2.xyz;
    r3.y = (_AmbientLights[2].x) * r2.w;
    r3.z = cmp(-0.5 < (_AmbientLights[2].y));
    r4.x = 1 / r2.w;
    r4.y = r3.y * r3.y;
    r3.x = 1;
    r3.xy = r3.zz ? r4.xy : r3.xy;
    r2.w = cmp((_AmbientLights[2].y) < -1.5);
    r3.z = cmp(r3.y >= 1);
    r3.z = r3.z ? 1.000000 : 0;
    r2.w = r2.w ? r3.z : r3.y;
    r2.w = saturate(1 + -r2.w);
    r2.w = r2.w * r2.w;
    r2.w = r3.x * r2.w;
    r2.x = dot((float3(_AmbientLights[1].x,_AmbientLights[1].y,_AmbientLights[1].z)), r2.xyz);
    r2.x = saturate(r2.x * (_AmbientLights[2].z) + (_AmbientLights[2].w));
    r2.x = r2.x * r2.x;
    r2.x = r2.w * r2.x;
    r2.x = ((0.0)) * r2.x;
    r2.xyz = (float3(_AmbientLights[3].x,_AmbientLights[3].y,_AmbientLights[3].z)) * r2.xxx;
    r2.w = cmp(1 < (int)r1.w);
    if (r2.w != 0) {
      r3.xyz = (float3(_AmbientLights[4].x,_AmbientLights[4].y,_AmbientLights[4].z)) + -r0.xyz;
      r2.w = dot(r3.xyz, r3.xyz);
      r2.w = max(1.17549435e-38, r2.w);
      r3.w = rsqrt(r2.w);
      r3.xyz = r3.xyz * r3.www;
      r4.y = (_AmbientLights[6].x) * r2.w;
      r3.w = cmp(-0.5 < (_AmbientLights[6].y));
      r5.x = 1 / r2.w;
      r5.y = r4.y * r4.y;
      r4.x = 1;
      r4.xy = r3.ww ? r5.xy : r4.xy;
      r2.w = cmp((_AmbientLights[6].y) < -1.5);
      r3.w = cmp(r4.y >= 1);
      r3.w = r3.w ? 1.000000 : 0;
      r2.w = r2.w ? r3.w : r4.y;
      r2.w = saturate(1 + -r2.w);
      r2.w = r2.w * r2.w;
      r2.w = r4.x * r2.w;
      r3.x = dot((float3(_AmbientLights[5].x,_AmbientLights[5].y,_AmbientLights[5].z)), r3.xyz);
      r3.x = saturate(r3.x * (_AmbientLights[6].z) + (_AmbientLights[6].w));
      r3.x = r3.x * r3.x;
      r2.w = r3.x * r2.w;
      r2.w = ((0.0)) * r2.w;
      r3.xyz = (float3(_AmbientLights[7].x,_AmbientLights[7].y,_AmbientLights[7].z)) * r2.www + r2.xyz;
      r2.w = cmp(2 < (int)r1.w);
      if (r2.w != 0) {
        r4.xyz = (float3(_AmbientLights[8].x,_AmbientLights[8].y,_AmbientLights[8].z)) + -r0.xyz;
        r2.w = dot(r4.xyz, r4.xyz);
        r2.w = max(1.17549435e-38, r2.w);
        r3.w = rsqrt(r2.w);
        r4.xyz = r4.xyz * r3.www;
        r5.y = (_AmbientLights[10].x) * r2.w;
        r3.w = cmp(-0.5 < (_AmbientLights[10].y));
        r6.x = 1 / r2.w;
        r6.y = r5.y * r5.y;
        r5.x = 1;
        r5.xy = r3.ww ? r6.xy : r5.xy;
        r2.w = cmp((_AmbientLights[10].y) < -1.5);
        r3.w = cmp(r5.y >= 1);
        r3.w = r3.w ? 1.000000 : 0;
        r2.w = r2.w ? r3.w : r5.y;
        r2.w = saturate(1 + -r2.w);
        r2.w = r2.w * r2.w;
        r2.w = r5.x * r2.w;
        r3.w = dot((float3(_AmbientLights[9].x,_AmbientLights[9].y,_AmbientLights[9].z)), r4.xyz);
        r3.w = saturate(r3.w * (_AmbientLights[10].z) + (_AmbientLights[10].w));
        r3.w = r3.w * r3.w;
        r2.w = r3.w * r2.w;
        r2.w = ((0.0)) * r2.w;
        r4.xyz = (float3(_AmbientLights[11].x,_AmbientLights[11].y,_AmbientLights[11].z)) * r2.www + r3.xyz;
        r1.w = cmp(3 < (int)r1.w);
        if (r1.w != 0) {
          r5.xyz = (float3(_AmbientLights[12].x,_AmbientLights[12].y,_AmbientLights[12].z)) + -r0.xyz;
          r1.w = dot(r5.xyz, r5.xyz);
          r1.w = max(1.17549435e-38, r1.w);
          r2.w = rsqrt(r1.w);
          r5.xyz = r5.xyz * r2.www;
          r6.y = (_AmbientLights[14].x) * r1.w;
          r2.w = cmp(-0.5 < (_AmbientLights[14].y));
          r7.x = 1 / r1.w;
          r7.y = r6.y * r6.y;
          r6.x = 1;
          r6.xy = r2.ww ? r7.xy : r6.xy;
          r1.w = cmp((_AmbientLights[14].y) < -1.5);
          r2.w = cmp(r6.y >= 1);
          r2.w = r2.w ? 1.000000 : 0;
          r1.w = r1.w ? r2.w : r6.y;
          r1.w = saturate(1 + -r1.w);
          r1.w = r1.w * r1.w;
          r1.w = r6.x * r1.w;
          r2.w = dot((float3(_AmbientLights[13].x,_AmbientLights[13].y,_AmbientLights[13].z)), r5.xyz);
          r2.w = saturate(r2.w * (_AmbientLights[14].z) + (_AmbientLights[14].w));
          r2.w = r2.w * r2.w;
          r1.w = r2.w * r1.w;
          r1.w = ((0.0)) * r1.w;
          o6.xyz = (float3(_AmbientLights[15].x,_AmbientLights[15].y,_AmbientLights[15].z)) * r1.www + r4.xyz;
        } else {
          o6.xyz = r4.xyz;
        }
      } else {
        o6.xyz = r3.xyz;
      }
    } else {
      o6.xyz = r2.xyz;
    }
  } else {
    o6.xyz = float3(0,0,0);
  }
  o1.zw = float2(0,0);
  o3.w = r0.w;
  o5.xyz = r1.xyz;
  o5.w = 0;
  o2.xyz = r0.xyz;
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

float _is_apply_lut_character_on;

float4 _AlphaBlendAlphaParams;


float4 _PerObjectShadowAtlas_TexelSize;
float4x4 _FXCC_LutToneParams;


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

float4 _Color;
float4 _OutlineColor;
float4 _OutlineColor2;
float4 _OutlineColor3;
float4 _OutlineColor4;
float4 _OutlineColor5;
float _ReceiveShadows;
float _Surface;
float _ShadowNormalBias;
float _UseAlpha;
float _Metallic;
float _SymmetryUV;
float _PerObjectShadowIntensity;
float _PerObjectShadowIntensity2;
float _PerObjectShadowIntensity3;
float _PerObjectShadowIntensity4;
float _PerObjectShadowIntensity5;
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

Texture2D<float4> _InternalLut_Char;

Texture2D<float4> _OtherDataTex2;

Texture2D<float4> _OtherDataTex;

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
  float4 v3 : TEXCOORD6,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD7,
  float3 v6 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp(0.5 < (_SymmetryUV));
  r0.y = cmp(1 < v4.x);
  r0.x = r0.y ? r0.x : 0;
  r0.xy = r0.xx ? v4.xy : v1.xy;
  r0.xyz = _MainTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, r0.xy, ((0.0))).xyz;
  r0.xyz = (float3(_Color.x,_Color.y,_Color.z)) * r0.xyz;
  r1.xy = _OtherDataTex.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v1.xy, ((0.0))).xy;
  r0.w = (_Metallic) * r1.y;
  r1.xyzw = cmp(r1.xxxx < float4(0.200000003,0.400000006,0.600000024,0.800000012));
  r2.xyzw = r1.wwww ? (float4(_OutlineColor2.x,_OutlineColor2.y,_OutlineColor2.z,_OutlineColor2.w)) : (float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.w));
  r2.xyzw = r1.zzzz ? (float4(_OutlineColor3.x,_OutlineColor3.y,_OutlineColor3.z,_OutlineColor3.w)) : r2.xyzw;
  r2.xyzw = r1.yyyy ? (float4(_OutlineColor4.x,_OutlineColor4.y,_OutlineColor4.z,_OutlineColor4.w)) : r2.xyzw;
  r2.xyzw = r1.xxxx ? (float4(_OutlineColor5.x,_OutlineColor5.y,_OutlineColor5.z,_OutlineColor5.w)) : r2.xyzw;
  r3.x = dot(v5.xyz, v5.xyz);
  r3.x = rsqrt(r3.x);
  r3.xyz = v5.xyz * r3.xxx;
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
  r6.xyz = -v2.xyz + r6.xyz;
  r4.z = dot(r6.xyz, r6.xyz);
  r4.z = max(1.17549435e-38, r4.z);
  r4.w = rsqrt(r4.z);
  r5.w = r5.w * r5.w;
  r4.z = r4.z / r5.w;
  r4.z = 1 + -r4.z;
  r4.z = max(0, r4.z);
  r5.xyz = -(float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z)) + r5.xyz;
  r5.xyz = r4.zzz * r5.xyz + (float3((float4(_MainLightColor.rgb,1)).x,(float4(_MainLightColor.rgb,1)).y,(float4(_MainLightColor.rgb,1)).z));
  r7.xy = cmp(float2(0.5,0.5) < (float2((0.0),_is_apply_lut_character_on)));
  if (r7.x != 0) {
    r1.w = r1.w ? (_PerObjectShadowIntensity2) : (_PerObjectShadowIntensity);
    r1.z = r1.z ? (_PerObjectShadowIntensity3) : r1.w;
    r1.y = r1.y ? (_PerObjectShadowIntensity4) : r1.z;
    r1.x = r1.x ? (_PerObjectShadowIntensity5) : r1.y;
    r1.yzw = r3.xyz * (float3(_ShadowNormalBias,_ShadowNormalBias,_ShadowNormalBias)) + v2.xyz;
    r1.yzw = -(float3(_PerObjectShadowOffsetWS.x,_PerObjectShadowOffsetWS.y,_PerObjectShadowOffsetWS.z)) + r1.yzw;
    r7.xzw = (float3(_PerObjectShadowUvMatrix[0][1],_PerObjectShadowUvMatrix[1][1],_PerObjectShadowUvMatrix[2][1])) * r1.zzz;
    r7.xzw = (float3(_PerObjectShadowUvMatrix[0][0],_PerObjectShadowUvMatrix[1][0],_PerObjectShadowUvMatrix[2][0])) * r1.yyy + r7.xzw;
    r1.yzw = (float3(_PerObjectShadowUvMatrix[0][2],_PerObjectShadowUvMatrix[1][2],_PerObjectShadowUvMatrix[2][2])) * r1.www + r7.xzw;
    r1.yzw = (float3(_PerObjectShadowUvMatrix[0][3],_PerObjectShadowUvMatrix[1][3],_PerObjectShadowUvMatrix[2][3])) + r1.yzw;
    r1.yz = r1.yz * (float2(_PerObjectShadowResolve_ST.x,_PerObjectShadowResolve_ST.y)) + (float2(_PerObjectShadowResolve_ST.z,_PerObjectShadowResolve_ST.w));
    r7.xz = -(float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r1.yz;
    r4.z = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xz, r1.w).x;
    r8.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1,1,1,-1) + r1.yzyz;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xy, r1.w).x;
    r4.z = r5.w + r4.z;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.zw, r1.w).x;
    r4.z = r5.w + r4.z;
    r7.xz = (float2(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) + r1.yz;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r7.xz, r1.w).x;
    r4.z = r5.w + r4.z;
    r8.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(-1.41421294,0,1.41421294,0) + r1.yzyz;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xy, r1.w).x;
    r4.z = r5.w + r4.z;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.zw, r1.w).x;
    r4.z = r5.w + r4.z;
    r8.xyzw = (float4(_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y,_PerObjectShadowAtlas_TexelSize.x,_PerObjectShadowAtlas_TexelSize.y)) * float4(0,-1.41421294,0,1.41421294) + r1.yzyz;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xy, r1.w).x;
    r4.z = r5.w + r4.z;
    r5.w = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.zw, r1.w).x;
    r4.z = r5.w + r4.z;
    r1.y = _PerObjectShadowAtlas.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r1.yz, r1.w).x;
    r1.y = r4.z + r1.y;
    r1.y = r1.y * 0.111100003 + -1;
    r1.x = r1.x * r1.y;
    r1.x = (_PerObjectShadowData.x) * r1.x;
    r1.yzw = -(float3(_CascadeShadowSplitSpheres0.x,_CascadeShadowSplitSpheres0.y,_CascadeShadowSplitSpheres0.z)) + v2.xyz;
    r7.xzw = -(float3(_CascadeShadowSplitSpheres1.x,_CascadeShadowSplitSpheres1.y,_CascadeShadowSplitSpheres1.z)) + v2.xyz;
    r8.xyz = -(float3(_CascadeShadowSplitSpheres2.x,_CascadeShadowSplitSpheres2.y,_CascadeShadowSplitSpheres2.z)) + v2.xyz;
    r9.xyz = -(float3(_CascadeShadowSplitSpheres3.x,_CascadeShadowSplitSpheres3.y,_CascadeShadowSplitSpheres3.z)) + v2.xyz;
    r10.x = dot(r1.yzw, r1.yzw);
    r10.y = dot(r7.xzw, r7.xzw);
    r10.z = dot(r8.xyz, r8.xyz);
    r10.w = dot(r9.xyz, r9.xyz);
    r8.xyzw = cmp(r10.xyzw < (float4(_CascadeShadowSplitSphereRadii.x,_CascadeShadowSplitSphereRadii.y,_CascadeShadowSplitSphereRadii.z,_CascadeShadowSplitSphereRadii.w)));
    r9.xyzw = r8.xyzw ? float4(1,1,1,1) : 0;
    r1.yzw = r8.xyz ? float3(-1,-1,-1) : float3(-0,-0,-0);
    r1.yzw = r9.yzw + r1.yzw;
    r9.yzw = max(float3(0,0,0), r1.yzw);
    r1.y = dot(r9.xyzw, float4(4,3,2,1));
    r8.z = 4 + -r1.y;
    r1.y = (uint)r8.z;
    r1.y = (uint)r1.y << 2;
    r7.xzw = RecoveredCB1((int)(r1.y+1)).xyz * v2.yyy;
    r7.xzw = RecoveredCB1((int)(r1.y+0)).xyz * v2.xxx + r7.xzw;
    r7.xzw = RecoveredCB1((int)(r1.y+2)).xyz * v2.zzz + r7.xzw;
    r1.yzw = RecoveredCB1((int)(r1.y+3)).xyz + r7.xzw;
    r7.xz = float2(1024,1024) * r1.yz;
    r7.xz = frac(r7.xz);
    r4.z = dot(r7.xz, float2(12.9898005,78.2330017));
    r4.z = sin(r4.z);
    r4.z = 43758.5469 * r4.z;
    r4.z = frac(r4.z);
    sincos(r4.z, r7.x, r9.x);
    r10.xyzw = float4(1.29999995,1.29999995,1.29999995,1.29999995) * (float4(_MainLightShadowmapSize.x,_MainLightShadowmapSize.x,_MainLightShadowmapSize.y,_MainLightShadowmapSize.y));
    r11.xz = r7.xx;
    r11.yw = r9.xx;
    r9.xyzw = r11.xyzw * r10.xyzw;
    r10.xyzw = float4(-0.172399998,-0.978299975,-0.978299975,0.172399998) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r4.z = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r10.xyzw = float4(0.87470001,0.484600008,0.484600008,-0.87470001) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r10.xyzw = float4(-0.968299985,-0.0373999998,-0.0373999998,0.968299985) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r10.xyzw = float4(0.278299987,0.41960001,0.41960001,-0.278299987) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r10.xyzw = float4(-0.150700003,0.839100003,0.839100003,-0.150700003) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r10.xyzw = float4(-0.641700029,0.479299992,0.479299992,-0.641700029) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r10.xyzw = float4(0.577899992,-0.816100001,-0.816100001,0.577899992) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r10.xyzw = float4(-0.540899992,-0.458799988,-0.458799988,0.540899992) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r10.xyzw = float4(0.704400003,-0.1919,-0.1919,0.704400003) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r10.xyzw = float4(0.105300002,-0.446399987,-0.446399987,0.105300002) * r9.xyzw;
    r7.xz = r10.xz + r10.yw;
    r8.xy = r7.xz + r1.yz;
    r5.w = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
    r4.z = r5.w + r4.z;
    r9.xyzw = float4(-0.206599995,0.0661000013,0.0661000013,-0.206599995) * r9.xyzw;
    r7.xz = r9.xz + r9.yw;
    r8.xy = r7.xz + r1.yz;
    r1.y = _MainLightShadowmapTexture.SampleCmpLevelZero(sampler_Recovered_Linear_ClampU_ClampV_ClampW_Compare, r8.xyz, r1.w).x;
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
  r8.xy = -r6.xy + r0.xy;
  r8.zw = float2(1,-1);
  r5.xyzw = r5.xxxx * r8.xyzw + r6.xyzw;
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
  r0.xyzw = (float4(_Color.w,_Color.x,_Color.y,_Color.z)) * r2.wxyz;
  r2.xyz = (float3((float4(1,1,1,1)).x,(float4(1,1,1,1)).y,(float4(1,1,1,1)).z)) * r0.yzw;
  r1.x = max(r1.y, r1.z);
  r1.x = max(r1.x, r1.w);
  r2.w = cmp(1 < r1.x);
  r3.xyz = r1.yzw / r1.xxx;
  r1.xyz = r2.www ? r3.xyz : r1.yzw;
  r1.xyz = v6.xyz + r1.xyz;
  if (r3.w != 0) {
    r1.w = (int)((float4(0,0,0,0)).z);
    r2.w = 1 + -1;
    r1.w = min((int)r2.w, (int)r1.w);
    r1.w = max(0, (int)r1.w);
    r3.x = RecoveredEntityValue(112/4);
    r3.y = RecoveredEntityValue(112/4+1);
    r3.z = RecoveredEntityValue(112/4+2);
  } else {
    r3.xyz = float3(0,0,0);
  }
  r1.w = cmp(0.5 < ((0.0)));
  r3.xyz = r1.www ? float3(0.0500000007,0.0500000007,0.0500000007) : r3.xyz;
  r0.yzw = r3.xyz * r0.yzw;
  r0.yzw = r2.xyz * r1.xyz + r0.yzw;
  if (r7.y != 0) {
    r1.xyz = (float3(_Lut_Params_Char.w,_Lut_Params_Char.w,_Lut_Params_Char.w)) * r0.wyz;
    r1.xyz = r1.xyz * float3(5.55555582,5.55555582,5.55555582) + float3(0.0479959995,0.0479959995,0.0479959995);
    r1.xyz = log2(r1.xyz);
    r1.xyz = saturate(r1.xyz * float3(0.0734997839,0.0734997839,0.0734997839) + float3(0.386036009,0.386036009,0.386036009));
    r1.yzw = (float3(_Lut_Params_Char.z,_Lut_Params_Char.z,_Lut_Params_Char.z)) * r1.xyz;
    r1.y = floor(r1.y);
    r2.xy = float2(0.5,0.5) * (float2(_Lut_Params_Char.x,_Lut_Params_Char.y));
    r2.yz = r1.zw * (float2(_Lut_Params_Char.x,_Lut_Params_Char.y)) + r2.xy;
    r2.x = r1.y * (_Lut_Params_Char.y) + r2.y;
    r3.xyz = _InternalLut_Char.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r2.xz, 0).xyz;
    r4.x = (_Lut_Params_Char.y);
    r4.y = 0;
    r1.zw = r4.xy + r2.xz;
    r2.xyz = _InternalLut_Char.SampleLevel(sampler_Recovered_Linear_ClampU_ClampV_ClampW, r1.zw, 0).xyz;
    r1.x = r1.x * (_Lut_Params_Char.z) + -r1.y;
    r1.yzw = r2.xyz + -r3.xyz;
    r1.xyz = r1.xxx * r1.yzw + r3.xyz;
    r2.xyz = saturate(r1.xyz);
    r2.xyz = float3(1,1,1) + -r2.xyz;
    r2.xyz = r2.xyz + -r1.xyz;
    r1.xyz = (float3(_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2],_FXCC_LutToneParams[2][2])) * r2.xyz + r1.xyz;
    r1.w = saturate(dot(r1.xyz, float3(0.212672904,0.715152204,0.0721750036)));
    r1.w = -(_FXCC_LutToneParams[2][0]) + r1.w;
    r1.w = saturate((_FXCC_LutToneParams[2][1]) * r1.w);
    r2.x = (_FXCC_LutToneParams[1][0]) + -(_FXCC_LutToneParams[0][0]);
    r2.y = (_FXCC_LutToneParams[1][1]) + -(_FXCC_LutToneParams[0][1]);
    r2.z = (_FXCC_LutToneParams[1][2]) + -(_FXCC_LutToneParams[0][2]);
    r3.x = (_FXCC_LutToneParams[0][0]);
    r3.y = (_FXCC_LutToneParams[0][1]);
    r3.z = (_FXCC_LutToneParams[0][2]);
    r2.xyz = r1.www * r2.xyz + r3.xyz;
    r2.xyz = r2.xyz + -r1.xyz;
    r0.yzw = (float3(_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3],_FXCC_LutToneParams[2][3])) * r2.xyz + r1.xyz;
  }
  r1.x = dot(r0.yzw, float3(0.298999995,0.587000012,0.114));
  r0.yzw = -r1.xxx + r0.yzw;
  r0.yzw = (float3((float4(1,1,0,0)).x,(float4(1,1,0,0)).x,(float4(1,1,0,0)).x)) * r0.yzw + r1.xxx;
  r0.yzw = float3(-0.5,-0.5,-0.5) + r0.yzw;
  r0.yzw = (float3((float4(1,1,0,0)).y,(float4(1,1,0,0)).y,(float4(1,1,0,0)).y)) * r0.yzw + float3(0.5,0.5,0.5);
  r0.yzw = max(float3(0,0,0), r0.yzw);
  r1.x = _OtherDataTex2.SampleBias(sampler_Recovered_Linear_RepeatU_RepeatV_RepeatW, v1.xy, ((0.0))).x;
  r1.x = saturate(r1.x);
  r0.x = r1.x * r0.x;
  r1.x = cmp((_UseAlpha) < 0.5);
  r0.x = r1.x ? 1 : r0.x;
  r1.x = cmp(0.5 < (_SceneFogParamsPart3[3][3]));
  r1.y = r1.x ? abs(v2.y) : v2.y;
  r1.xz = v2.xz;
  r2.xyz = -(float3(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)) + r1.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = sqrt(r1.w);
  r2.w = max(0.00999999978, r1.w);
  r2.xyz = r2.xyz / r2.www;
  r2.x = dot(r2.xyz, (float3(_MainLightPosition.x,_MainLightPosition.y,_MainLightPosition.z)));
  r3.xy = -(float2(_SceneFogParamsPart2[0][0],_SceneFogParamsPart2[1][0]));
  r3.z = -(_SceneFogParamsPart2[1][1]);
  r3.w = -(_SceneFogParamsPart2[1][2]);
  r2.z = r3.x + r1.w;
  r2.z = max(0, r2.z);
  r2.z = min((_SceneFogParamsPart2[0][1]), r2.z);
  r2.y = r2.y * r2.z;
  r2.w = cmp((_SceneFogParamsPart2[0][2]) >= (_SceneFogParamsPart2[0][3]));
  r3.x = cmp((_SceneFogParamsPart1[3][0]) < 9.99999975e-05);
  r2.w = (int)r2.w | (int)r3.x;
  r3.x = (_SceneFogParamsPart2[0][3]) + -(_SceneFogParamsPart2[0][2]);
  r3.x = max(9.99999975e-05, r3.x);
  r3.x = 5 / r3.x;
  r4.x = -(_SceneFogParamsPart2[0][2]) + (_WorldSpaceCameraPos.y);
  r4.x = r4.x * r3.x;
  r2.y = r3.x * r2.y;
  r3.x = cmp(abs(r2.y) < 0.00999999978);
  r4.x = -1.44269502 * r4.x;
  r4.x = exp2(r4.x);
  r4.y = -1.44269502 * r2.y;
  r4.y = exp2(r4.y);
  r4.y = 1 + -r4.y;
  r4.y = r4.x * r4.y;
  r2.y = r4.y / r2.y;
  r2.y = r3.x ? r4.x : r2.y;
  r2.y = -r2.z * r2.y;
  r2.y = (_SceneFogParamsPart1[3][0]) * r2.y;
  r2.y = 0.0500000007 * r2.y;
  r4.x = (_SceneFogParamsPart1[0][0]) * r2.y;
  r4.y = (_SceneFogParamsPart1[0][1]) * r2.y;
  r4.z = (_SceneFogParamsPart1[0][2]) * r2.y;
  r4.xyz = float3(1.44269502,1.44269502,1.44269502) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = min(float3(1,1,1), r4.xyz);
  r4.xyz = r2.www ? float3(1,1,1) : r4.xyz;
  r2.y = saturate(0.0078125 * r2.z);
  r5.x = 0.5 * (_SceneFogParamsPart1[2][0]);
  r5.y = 0.5 * (_SceneFogParamsPart1[2][1]);
  r5.z = 0.5 * (_SceneFogParamsPart1[2][2]);
  r2.z = -(_SceneFogParamsPart1[2][3]) * (_SceneFogParamsPart1[2][3]) + 1;
  r2.w = (_SceneFogParamsPart1[2][3]) * (_SceneFogParamsPart1[2][3]) + 1;
  r2.x = dot(r2.xx, (float2(_SceneFogParamsPart1[2][3],_SceneFogParamsPart1[2][3])));
  r2.x = r2.w + -r2.x;
  r2.x = max(6.10351562e-05, r2.x);
  r2.x = log2(r2.x);
  r2.x = 1.5 * r2.x;
  r2.x = exp2(r2.x);
  r2.x = 12.566371 * r2.x;
  r2.x = r2.z / r2.x;
  r2.xzw = r5.xyz * r2.xxx;
  r5.x = 0.198943675 * (_SceneFogParamsPart1[1][0]);
  r5.y = 0.198943675 * (_SceneFogParamsPart1[1][1]);
  r5.z = 0.198943675 * (_SceneFogParamsPart1[1][2]);
  r6.xyz = float3(1,1,1) + -r4.xyz;
  r6.xyz = (float3(_SceneFogParamsPart1[3][1],_SceneFogParamsPart1[3][1],_SceneFogParamsPart1[3][1])) * r6.xyz;
  r2.xyz = r2.xzw * r2.yyy + r5.xyz;
  r2.xyz = r6.xyz * r2.xyz;
  r2.xyz = (float3(_MainLightColor.w,_MainLightColor.w,_MainLightColor.w)) * r2.xyz;
  r2.xyz = float3(3.14159274,3.14159274,3.14159274) * r2.xyz;
  r2.w = (_SceneFogParamsPart3[0][3]) + (_SceneFogParamsPart3[1][3]);
  r2.w = cmp(0 < r2.w);
  r3.x = -(_SceneFogParamsPart3[2][2]) + r1.y;
  r4.w = (_SceneFogParamsPart3[2][3]) + -(_SceneFogParamsPart3[2][2]);
  r3.x = r3.x / r4.w;
  r4.w = -(_SceneFogParamsPart3[2][1]) * 0.5 + (_SceneFogParamsPart3[2][0]);
  r4.w = -r4.w + r1.y;
  r4.w = saturate(r4.w / (_SceneFogParamsPart3[2][1]));
  r5.x = (_SceneFogParamsPart3[0][3]) + -(_SceneFogParamsPart3[1][3]);
  r5.x = r4.w * r5.x + (_SceneFogParamsPart3[1][3]);
  r5.x = 0.0500000007 * r5.x;
  r5.y = -(_SceneFogParamsPart3[3][0]) + r1.w;
  r5.y = max(0, r5.y);
  r5.y = min((_SceneFogParamsPart3[3][1]), r5.y);
  r3.x = -1.44269502 * r3.x;
  r3.x = exp2(r3.x);
  r3.x = -r3.x * r5.x;
  r3.x = r3.x * r5.y;
  r3.x = 1.44269502 * r3.x;
  r3.x = exp2(r3.x);
  r3.x = min(1, r3.x);
  r5.x = -(_SceneFogParamsPart3[3][1]) + r1.w;
  r5.y = (_SceneFogParamsPart3[3][2]) + -(_SceneFogParamsPart3[3][1]);
  r5.x = saturate(r5.x / r5.y);
  r5.y = 1 + -r3.x;
  r3.x = r5.x * r5.y + r3.x;
  r5.x = (_SceneFogParamsPart3[0][0]) + -(_SceneFogParamsPart3[1][0]);
  r5.y = (_SceneFogParamsPart3[0][1]) + -(_SceneFogParamsPart3[1][1]);
  r5.z = (_SceneFogParamsPart3[0][2]) + -(_SceneFogParamsPart3[1][2]);
  r6.x = (_SceneFogParamsPart3[1][0]);
  r6.y = (_SceneFogParamsPart3[1][1]);
  r6.z = (_SceneFogParamsPart3[1][2]);
  r5.xyz = r4.www * r5.xyz + r6.xyz;
  r4.w = 1 + -r3.x;
  r5.xyz = r5.xyz * r4.www;
  r6.xyz = r4.xyz * r3.xxx;
  r5.xyz = r2.xyz * r3.xxx + r5.xyz;
  r4.xyz = r2.www ? r6.xyz : r4.xyz;
  r2.xyz = r2.www ? r5.xyz : r2.xyz;
  r2.w = cmp(0 < (_SceneFogParamsPart2[3][0]));
  r3.x = cmp(0 < (_SceneFogParamsPart2[1][3]));
  r2.w = r2.w ? r3.x : 0;
  r3.x = 1 + -(_SceneFogParamsPart2[3][1]);
  r4.w = (_SceneFogParamsPart2[1][3]) * r3.x;
  r5.x = (_SceneFogParamsPart2[1][3]) + (_SceneFogParamsPart2[1][3]);
  r3.yzw = r3.yzw + r1.xyz;
  r1.x = dot(r3.yzw, r3.yzw);
  r1.x = sqrt(r1.x);
  r1.z = r4.w * -2 + r5.x;
  r1.x = -(_SceneFogParamsPart2[1][3]) * r3.x + r1.x;
  r1.z = 1 / r1.z;
  r1.x = saturate(r1.x * r1.z);
  r1.z = r1.x * -2 + 3;
  r1.x = r1.x * r1.x;
  r1.x = -r1.z * r1.x + 1;
  r1.x = (_SceneFogParamsPart2[3][0]) * r1.x;
  r1.z = 1 + -(_SceneFogParamsPart2[2][3]);
  r3.xyz = r1.zzz + -r4.xyz;
  r3.xyz = r1.xxx * r3.xyz + r4.xyz;
  r5.x = (_SceneFogParamsPart2[2][0]) + -r2.x;
  r5.y = (_SceneFogParamsPart2[2][1]) + -r2.y;
  r5.z = (_SceneFogParamsPart2[2][2]) + -r2.z;
  r5.xyz = r1.xxx * r5.xyz + r2.xyz;
  r3.xyz = r2.www ? r3.xyz : r4.xyz;
  r2.xyz = r2.www ? r5.xyz : r2.xyz;
  r1.x = cmp((_SceneFogParamsPart4[0][0]) >= 0.5);
  if (r1.x != 0) {
    r1.x = saturate(dot(r3.xyz, float3(0.298999995,0.587000012,0.114)));
    r1.x = 1 + -r1.x;
    r1.z = saturate((_SceneFogParamsPart4[1][2]));
    r4.xy = max(float2(0.00999999978,9.99999975e-05), (float2(_SceneFogParamsPart4[0][3],_SceneFogParamsPart4[1][3])));
    r1.x = saturate((_SceneFogParamsPart4[0][1]) + -r1.x);
    r2.w = cmp(9.99999975e-05 < r1.x);
    r1.y = -(_SceneFogParamsPart4[1][0]) + r1.y;
    r3.w = (_SceneFogParamsPart4[1][1]) + -(_SceneFogParamsPart4[1][0]);
    r3.w = max(9.99999975e-05, r3.w);
    r1.y = saturate(r1.y / r3.w);
    r1.y = 1 + -r1.y;
    r1.y = log2(r1.y);
    r1.y = r4.x * r1.y;
    r1.y = exp2(r1.y);
    r1.y = min(r1.y, r1.z);
    r1.z = r4.y * -r1.w;
    r1.z = 1.44269502 * r1.z;
    r1.z = exp2(r1.z);
    r1.z = 1 + -r1.z;
    r1.y = r1.y * r1.z;
    r1.y = min((_SceneFogParamsPart4[0][2]), r1.y);
    r1.x = min(r1.y, r1.x);
    r1.y = 1 + -r1.x;
    r1.y = min(1, r1.y);
    r4.x = (_SceneFogParamsPart4[2][0]) * r1.x;
    r4.y = (_SceneFogParamsPart4[2][1]) * r1.x;
    r4.z = (_SceneFogParamsPart4[2][2]) * r1.x;
    r1.xzw = r3.xyz * r1.yyy;
    r4.xyz = r2.xyz * r1.yyy + r4.xyz;
    r3.xyz = r2.www ? r1.xzw : r3.xyz;
    r2.xyz = r2.www ? r4.xyz : r2.xyz;
  }
  r0.yzw = r0.yzw * r3.xyz + r2.xyz;
  o0.xyz = r0.yzw * r0.xxx;
  r0.y = cmp((_AlphaBlendAlphaParams.x) < 0);
  r0.z = -1 + (_Surface);
  r0.z = r0.x * r0.z + 1;
  o0.w = r0.y ? r0.x : r0.z;
  return;
}
float4 ForwardFragment(float4 v0 : SV_POSITION0,float4 v1 : TEXCOORD0,float4 v2 : TEXCOORD1,float4 v3 : TEXCOORD6,float4 v4 : TEXCOORD4,float4 v5 : TEXCOORD7,float3 v6 : TEXCOORD8) : SV_Target0 {
float4 g0=0;
clip(_Outline-0.5);RecoveredSurface(v0,v1,v2,v3,v4,v5,v6,g0);
return g0;
}
#endif

ENDHLSL
}
}
Fallback Off
}