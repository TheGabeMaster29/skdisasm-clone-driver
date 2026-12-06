; ---------------------------------------------------------------
; DAC drum remap
; ---------------------------------------------------------------
; This is the file to edit or replace. One line per drum:
;
;	dSnareS3 = dSnare_S3
;	dKickS3  = dKick_S3
;
; The name on the left is the drum ID already written in the songs.
; The name on the right is the Mega PCM sample to play. Defaults are
; identity, so every drum still plays its own recording.
;
; Change only the right-hand side, then assemble again. The clone
; driver sends that sample ID to Mega PCM. $80 is a rest and is not
; a drum. Sample names live in "SMPS2ASM - DAC Sample Equates.asm"
; and exist for each sample set that is switched on.
;
; With the Sound Options menu built (SMPS_SoundOptionsMenu on a Sonic 3
; & Knuckles build), Sound/DAC_KitCycle.asm can replace the next hit
; and leave the sample already playing alone. With the menu off, and
; in Sonic 3 Alone, this file is the only drum map. Prototype sample names:
;	dKick_S1P dSnare_S1P dTimpani_S1P dHiTimpani_S1P
;	dMidTimpani_S1P dLowTimpani_S1P dVLowTimpani_S1P
;	dGoSnare_S2 is the S2-rate snare at full level mixed with "Go!"
;	at full dGo level. The S2 kit uses it for dSnareGo. dGoSnare_S1P
;	is that mix with the snare at the prototype pitch. S3K keeps dSnareGo_S3.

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
; Sonic 3D Blast. Extra samples beyond the Sonic 3 bank
; (Final Fight metal crash and the intro kick). Blue Sphere
; drums are the Sonic 3 / S&K lines above.
dFinalFightMetalCrash =		dFinalFightMetalCrash_S3D
dIntroKick =			dIntroKick_S3D
	endif

	if SMPS_S3DACSamples
; Sonic 3 alone. These clapped hits are not the S&K recordings.
; dEchoedClapHit_S3A is the sample name; the song ID keeps the _S3 suffix.
dEchoedClapHit_S3 =		dEchoedClapHit_S3A
dLowerEchoedClapHit_S3 =	dLowerEchoedClapHit_S3A
	endif

	if SMPS_S2DACSamples
; Sonic 2 drums, if those samples are switched on
dKick =				dKick_S2
dSnare =			dSnare_S2
dTimpani =			dTimpani_S2
dHiTimpani =			dHiTimpani_S2
dMidTimpani =			dMidTimpani_S2
dLowTimpani =			dLowTimpani_S2
dVLowTimpani =			dVLowTimpani_S2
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
	elseif SMPS_S1DACSamples
; Sonic 1 drums, if those samples are switched on
dKick =				dKick_S1
dSnare =			dSnare_S1
dTimpani =			dTimpani_S1
dHiTimpani =			dHiTimpani_S1
dMidTimpani =			dMidTimpani_S1
dLowTimpani =			dLowTimpani_S1
dVLowTimpani =			dVLowTimpani_S1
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
