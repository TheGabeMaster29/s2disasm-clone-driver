; ---------------------------------------------------------------
; DAC drum remap
; ---------------------------------------------------------------
; This is the file to edit or replace. One line per Sonic 2 drum:
;
;	dSnare = dSnare_S2
;	dKick  = dKick_S2
;
; The name on the left is the drum ID written in the songs.
; The name on the right is the sample Mega PCM plays. The lines
; below are identity: each drum plays the Sonic 2 sample it
; already used.
;
; To play a Sonic 3 sample, turn on SMPS_S3DACSamples (or
; SMPS_SKDACSamples / SMPS_S3DDACSamples) in Settings.asm and
; change the right-hand side:
;
;	dSnare = dSnare_S3
;	dKick  = dKick_S3
;
; Assemble again after editing. The clone driver sends that
; sample ID to Mega PCM. $80 is a rest and is not a drum.
; Sample names live in "SMPS2ASM - DAC Sample Equates.asm".

	if SMPS_S1DACSamples||SMPS_S2DACSamples
; Sonic 2 kick, snare, and timpani (the recordings shared with Sonic 1)
dKick =				dKick_S2
dSnare =			dSnare_S2
dTimpani =			dTimpani_S2
dHiTimpani =			dHiTimpani_S2
dMidTimpani =			dMidTimpani_S2
dLowTimpani =			dLowTimpani_S2
dVLowTimpani =			dVLowTimpani_S2
	endif

	if SMPS_S2DACSamples
; Sonic 2
dClap =				dClap_S2
dScratch =			dScratch_S2
dHiTom =			dHiTom_S2
dVLowBongo =			dVLowBongo_S2
dMidTom =			dMidTom_S2
dLowTom =			dLowTom_S2
dFloorTom =			dFloorTom_S2
dHighBongo =			dHighBongo_S2
dMidBongo =			dMidBongo_S2
dLowBongo =			dLowBongo_S2
dHiClap =			dHighBongo
dMidClap =			dMidBongo
dLowClap =			dLowBongo
	endif

	if SMPS_S3DACSamples||SMPS_SKDACSamples||SMPS_S3DDACSamples
; Sonic 3, Sonic & Knuckles, and Sonic 3D Blast
dSnareS3 =			dSnare_S3
dHighTom =			dHighTom_S3
dMidTomS3 =			dMidTom_S3
dLowTomS3 =			dLowTom_S3
dFloorTomS3 =			dFloorTom_S3
dKickS3 =			dKick_S3
dMuffledSnare =			dMuffledSnare_S3
dCrashCymbal =			dCrashCymbal_S3
dRideCymbal =			dRideCymbal_S3
dLowMetalHit =			dLowMetalHit_S3
dMetalHit =			dMetalHit_S3
dHighMetalHit =			dHighMetalHit_S3
dHigherMetalHit =		dHigherMetalHit_S3
dMidMetalHit =			dMidMetalHit_S3
dClapS3 =			dClap_S3
dElectricHighTom =		dElectricHighTom_S3
dElectricMidTom =		dElectricMidTom_S3
dElectricLowTom =		dElectricLowTom_S3
dElectricFloorTom =		dElectricFloorTom_S3
dTightSnare =			dTightSnare_S3
dMidpitchSnare =		dMidpitchSnare_S3
dLooseSnare =			dLooseSnare_S3
dLooserSnare =			dLooserSnare_S3
dHiTimpaniS3 =			dHiTimpani_S3
dLowTimpaniS3 =			dLowTimpani_S3
dMidTimpaniS3 =			dMidTimpani_S3
dQuickLooseSnare =		dQuickLooseSnare_S3
dClick =			dClick_S3
dPowerKick =			dPowerKick_S3
dQuickGlassCrash =		dQuickGlassCrash_S3
	endif

	if SMPS_S3DACSamples||SMPS_SKDACSamples
; Sonic 3 & Knuckles
dGlassCrashSnare =		dGlassCrashSnare_S3
dGlassCrash =			dGlassCrash_S3
dGlassCrashKick =		dGlassCrashKick_S3
dQuietGlassCrash =		dQuietGlassCrash_S3
dOddSnareKick =			dOddSnareKick_S3
dKickExtraBass =		dKickExtraBass_S3
dComeOn =			dComeOn_S3
dDanceSnare =			dDanceSnare_S3
dLooseKick =			dLooseKick_S3
dModLooseKick =			dModLooseKick_S3
dWoo =				dWoo_S3
dGo =				dGo_S3
dSnareGo =			dSnareGo_S3
dPowerTom =			dPowerTom_S3
dHiWoodBlock =			dHiWoodBlock_S3
dLowWoodBlock =			dLowWoodBlock_S3
dHiHitDrum =			dHiHitDrum_S3
dLowHitDrum =			dLowHitDrum_S3
dMetalCrashHit =		dMetalCrashHit_S3
dEchoedClapHit =		dEchoedClapHit_SK
dLowerEchoedClapHit =		dLowerEchoedClapHit_SK
dHipHopHitKick =		dHipHopHitKick_S3
dHipHopHitPowerKick =		dHipHopHitPowerKick_S3
dBassHey =			dBassHey_S3
dDanceStyleKick =		dDanceStyleKick_S3
dHipHopHitKick2 =		dHipHopHitKick2_S3
dHipHopHitKick3 =		dHipHopHitKick2
dReverseFadingWind =		dReverseFadingWind_S3
dScratchS3 =			dScratch_S3
dLooseSnareNoise =		dLooseSnareNoise_S3
dPowerKick2 =			dPowerKick2_S3
dCrashingNoiseWoo =		dCrashingNoiseWoo_S3
dQuickHit =			dQuickHit_S3
dKickHey =			dKickHey_S3
dPowerKickHit =			dPowerKickHit_S3
dLowPowerKickHit =		dLowPowerKickHit_S3
dLowerPowerKickHit =		dLowerPowerKickHit_S3
dLowestPowerKickHit =		dLowestPowerKickHit_S3
	endif

	if SMPS_S3DDACSamples
; Sonic 3D Blast extras (Final Fight metal crash and the intro kick)
dFinalFightMetalCrash =		dFinalFightMetalCrash_S3D
dIntroKick =			dIntroKick_S3D
	endif

	if SMPS_S3DACSamples
; Sonic 3 alone clapped hits (not the Sonic & Knuckles recordings)
dEchoedClapHit_S3 =		dEchoedClapHit_S3A
dLowerEchoedClapHit_S3 =	dLowerEchoedClapHit_S3A
	endif

	if SMPS_SCDACSamples
; Sonic Crackers
dBeat =				dBeat_SC
dSnareSC =			dSnare_SC
dHiTimTom =			dHiTimTom_SC
dMidTimTom =			dMidTimTom_SC
dLowTimTom =			dLowTimTom_SC
dLetsGo =			dLetsGo_SC
dHey =				dHey_SC
	endif
