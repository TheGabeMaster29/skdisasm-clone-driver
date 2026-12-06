; DAC sample names
;
; These are Mega PCM sample IDs. They are the names allowed on the
; right-hand side of DAC_Remap.asm. A name exists only when that
; sample set is switched on in Settings.asm, because the ID is the slot
; in the Mega PCM table.
;
; Songs should keep using the drum names on the left of the remap.
; dSega is the Sega chant, not a music drum.

dac__First = __ST_SampleID+1

	if SMPS_S1DACSamples||SMPS_S2DACSamples
; Sonic 1, and the same kick / snare / timpani recordings Sonic 2 uses
dKick_S1 =			dac81.id
dKick_S2 =			dac81.id
dSnare_S1 =			dac82.id
dSnare_S2 =			dac82.id
dTimpani_S1 =			dac85.id
dTimpani_S2 =			dac85.id
dHiTimpani_S1 =			dac88.id
dHiTimpani_S2 =			dac88.id
dMidTimpani_S1 =		dac89.id
dMidTimpani_S2 =		dac89.id
dLowTimpani_S1 =		dac8A.id
dLowTimpani_S2 =		dac8A.id
dVLowTimpani_S1 =		dac8B.id
dVLowTimpani_S2 =		dac8B.id
	endif

	if SMPS_S2DACSamples
; Sonic 2
dClap_S2 =			dac83.id
dScratch_S2 =			dac84.id
dHiTom_S2 =			dac86.id
dVLowBongo_S2 =			dac87.id
dMidTom_S2 =			dac8C.id
dLowTom_S2 =			dac8D.id
dFloorTom_S2 =			dac8E.id
dHighBongo_S2 =			dac8F.id
dMidBongo_S2 =			dac90.id
dLowBongo_S2 =			dac91.id
dGoSnare_S2 =			dacGoSnare.id
dGoSnare_S1P =			dacGoSnareS1P.id
	endif

	if SMPS_S3DACSamples||SMPS_SKDACSamples||SMPS_S3DDACSamples
; Sonic 3, Sonic & Knuckles, and Sonic 3D Blast share these
dSnare_S3 =			dac92.id
dHighTom_S3 =			dac93.id
dMidTom_S3 =			dac94.id
dLowTom_S3 =			dac95.id
dFloorTom_S3 =			dac96.id
dKick_S3 =			dac97.id
dMuffledSnare_S3 =		dac98.id
dCrashCymbal_S3 =		dac99.id
dRideCymbal_S3 =		dac9A.id
dLowMetalHit_S3 =		dac9B.id
dMetalHit_S3 =			dac9C.id
dHighMetalHit_S3 =		dac9D.id
dHigherMetalHit_S3 =		dac9E.id
dMidMetalHit_S3 =		dac9F.id
dClap_S3 =			dacA0.id
dElectricHighTom_S3 =		dacA1.id
dElectricMidTom_S3 =		dacA2.id
dElectricLowTom_S3 =		dacA3.id
dElectricFloorTom_S3 =		dacA4.id
dTightSnare_S3 =		dacA5.id
dMidpitchSnare_S3 =		dacA6.id
dLooseSnare_S3 =		dacA7.id
dLooserSnare_S3 =		dacA8.id
dHiTimpani_S3 =			dacA9.id
dLowTimpani_S3 =		dacAA.id
dMidTimpani_S3 =		dacAB.id
dQuickLooseSnare_S3 =		dacAC.id
dClick_S3 =			dacAD.id
dPowerKick_S3 =			dacAE.id
dQuickGlassCrash_S3 =		dacAF.id
	endif

	if SMPS_S3DACSamples||SMPS_SKDACSamples
; Sonic 3 & Knuckles
dGlassCrashSnare_S3 =		dacB0.id
dGlassCrash_S3 =		dacB1.id
dGlassCrashKick_S3 =		dacB2.id
dQuietGlassCrash_S3 =		dacB3.id
dOddSnareKick_S3 =		dacB4.id
dKickExtraBass_S3 =		dacB5.id
dComeOn_S3 =			dacB6.id
dDanceSnare_S3 =		dacB7.id
dLooseKick_S3 =			dacB8.id
dModLooseKick_S3 =		dacB9.id
dWoo_S3 =			dacBA.id
dGo_S3 =			dacBB.id
dSnareGo_S3 =			dacBC.id
dPowerTom_S3 =			dacBD.id
dHiWoodBlock_S3 =		dacBE.id
dLowWoodBlock_S3 =		dacBF.id
dHiHitDrum_S3 =			dacC0.id
dLowHitDrum_S3 =		dacC1.id
dMetalCrashHit_S3 =		dacC2.id
dEchoedClapHit_SK =		dacC3.id
dLowerEchoedClapHit_SK =	dacC4.id
dHipHopHitKick_S3 =		dacC5.id
dHipHopHitPowerKick_S3 =	dacC6.id
dBassHey_S3 =			dacC7.id
dDanceStyleKick_S3 =		dacC8.id
dHipHopHitKick2_S3 =		dacC9.id
dReverseFadingWind_S3 =		dacCA.id
dScratch_S3 =			dacCB.id
dLooseSnareNoise_S3 =		dacCC.id
dPowerKick2_S3 =		dacCD.id
dCrashingNoiseWoo_S3 =		dacCE.id
dQuickHit_S3 =			dacCF.id
dKickHey_S3 =			dacD0.id
dPowerKickHit_S3 =		dacD1.id
dLowPowerKickHit_S3 =		dacD2.id
dLowerPowerKickHit_S3 =		dacD3.id
dLowestPowerKickHit_S3 =	dacD4.id
	endif

	if SMPS_S3DDACSamples
; Sonic 3D Blast. Not already in the Sonic 3 bank.
dFinalFightMetalCrash_S3D =	dacD5.id
dIntroKick_S3D =		dacD6.id
	endif

	if SMPS_S3DACSamples
; Sonic 3 alone. Different recordings from the Sonic & Knuckles claps.
dEchoedClapHit_S3A =		dacD7.id
dLowerEchoedClapHit_S3A =	dacD8.id
	endif

	if SMPS_SCDACSamples
; Sonic Crackers
dBeat_SC =			dacD9.id
dSnare_SC =			dacDA.id
dHiTimTom_SC =			dacDB.id
dMidTimTom_SC =			dacDC.id
dLowTimTom_SC =			dacDD.id
dLetsGo_SC =			dacDE.id
dHey_SC =			dacDF.id
	endif

	if SMPS_S1DACSamples||SMPS_S2DACSamples
; Sonic 1 prototype. Same Kick / Snare / Timpani recordings as retail
; Sonic 1, played at the slower prototype rates. See the DAC table.
dKick_S1P =			dacS1PKick.id
dSnare_S1P =			dacS1PSnare.id
dTimpani_S1P =			dacS1PTimpani.id
dHiTimpani_S1P =		dacS1PHiTimpani.id
dMidTimpani_S1P =		dacS1PMidTimpani.id
dLowTimpani_S1P =		dacS1PLowTimpani.id
dVLowTimpani_S1P =		dacS1PVLowTimpani.id
	endif

dSega =				dacE0.id

dac__Last = dSega
