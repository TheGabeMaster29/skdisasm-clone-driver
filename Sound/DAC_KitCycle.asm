; ---------------------------------------------------------------
; Runtime drum kit cycle
; ---------------------------------------------------------------
; Edit this file the same way as DAC_Remap.asm. Each line is one drum:
;
;	kit	dSnareS3, dSnare_S1		; Snare
;
; The name on the left is the drum already written in the song.
; The name on the right is the Mega PCM sample to play. A drum that
; is not listed keeps the sample DAC_Remap.asm gave it.
;
; The sound options menu stores the kit in DAC_DrumKit. DAC_ApplyKit runs
; only when a new hit is sent. It does not write to the Z80, so the
; sample already playing finishes on the old kit.
;
; Kit ids are S3K, then S2, then S1P. The menu opens on S3K.
; Right walks S1P, then S2, then S3K. The on-screen names are
; "S3K", "S2", and "S1P" because the level-select font has no slash or plus.
;	S3K	retail S3/S&K. The two S3D-only drums use their own samples.
;	S2	S1 kick, snare, and timpani, plus S2 clap/scratch/tom/bongo.
;	S1P	those same S1 drums at the prototype pitches, S2 extras unchanged.

	if (SMPS_S1DACSamples<>1)|(SMPS_S2DACSamples<>1)|(SMPS_S3DACSamples<>1)|(SMPS_SKDACSamples<>1)|(SMPS_S3DDACSamples<>1)
		fatal "DAC kit cycle needs the S1, S2, S3, S&K, and S3D sample banks enabled in Settings.asm"
	endif
	if SMPS_SCDACSamples<>0
		fatal "DAC kit cycle has no Sonic Crackers lines"
	endif

kit macro song, sample
	dc.b	song, sample
	endm

DACKit_Lists:
	dc.l	DACKit_ListS3K
	dc.l	DACKit_ListS12
	dc.l	DACKit_ListS1P

; ---------------------------------------------------------------
; S3K — Sonic 3 / S&K, plus the two drums that exist only in S3D
; ---------------------------------------------------------------
; Every other song drum stays on the retail sample from DAC_Remap.asm.
; S3/S&K tracks do not use these two ids. An imported S3D track plays
; them as the S3D recordings and plays every shared id as retail S3/S&K.
DACKit_ListS3K:
	kit	dFinalFightMetalCrash,	dFinalFightMetalCrash_S3D	; Final Fight metal crash
	kit	dIntroKick,		dIntroKick_S3D			; Intro kick
	dc.b	0
	even

; ---------------------------------------------------------------
; S12 — Sonic 1 and Sonic 2 as one kit
; ---------------------------------------------------------------
; Kick, snare, and timpani are the shared S1/S2 recordings.
; Clap, scratch, toms, and bongos are the Sonic 2 samples.
; Cymbals, metal hits, and voice samples are not listed.
DACKit_ListS12:
	kit	dKickS3,		dKick_S1			; Kick
	kit	dKick,			dKick_S1			; Kick (S1/S2 id)
	kit	dPowerKick,		dKick_S1			; Power kick
	kit	dGlassCrashKick,	dKick_S1			; Glass crash kick
	kit	dKickExtraBass,		dKick_S1			; Bassy kick
	kit	dLooseKick,		dKick_S1			; Loose kick
	kit	dModLooseKick,		dKick_S1			; Mod loose kick
	kit	dHipHopHitKick,		dKick_S1			; Hip hop hit kick
	kit	dHipHopHitPowerKick,	dKick_S1			; Hip hop power kick
	kit	dDanceStyleKick,	dKick_S1			; Dance-style kick
	kit	dHipHopHitKick2,	dKick_S1			; Hip hop hit kick 2
	kit	dPowerKick2,		dKick_S1			; Power kick 2
	kit	dKickHey,		dKick_S1			; Kick + "Hey!"
	kit	dPowerKickHit,		dKick_S1			; Power kick hit
	kit	dLowPowerKickHit,	dKick_S1			; Low power kick hit
	kit	dLowerPowerKickHit,	dKick_S1			; Lower power kick hit
	kit	dLowestPowerKickHit,	dKick_S1			; Lowest power kick hit

	kit	dSnareS3,		dSnare_S1			; Snare
	kit	dSnare,			dSnare_S1			; Snare (S1/S2 id)
	kit	dMuffledSnare,		dSnare_S1			; Muffled snare
	kit	dTightSnare,		dSnare_S1			; Tight snare
	kit	dMidpitchSnare,		dSnare_S1P			; Mid-pitch snare (S1 prototype snare, 16433 Hz)
	kit	dLooseSnare,		dSnare_S1			; Loose snare
	kit	dLooserSnare,		dSnare_S1			; Looser snare
	kit	dQuickLooseSnare,	dSnare_S1			; Quick loose snare
	kit	dGlassCrashSnare,	dSnare_S1			; Glass crash snare
	kit	dOddSnareKick,		dSnare_S1			; Snare + kick
	kit	dDanceSnare,		dSnare_S1			; Dance snare
	kit	dSnareGo,		dGoSnare_S2			; Snare + "Go!" (Launch Base)
	kit	dLooseSnareNoise,	dSnare_S1			; Loose-snare noise
	kit	dQuickHit,		dSnare_S1			; Quick hit

	kit	dTimpani,		dTimpani_S1			; Timpani
	kit	dHiTimpaniS3,		dHiTimpani_S1			; Hi-timpani
	kit	dHiTimpani,		dHiTimpani_S1			; Hi-timpani (S1/S2 id)
	kit	dMidTimpaniS3,		dMidTimpani_S1			; Mid-timpani
	kit	dMidTimpani,		dMidTimpani_S1			; Mid-timpani (S1/S2 id)
	kit	dLowTimpaniS3,		dLowTimpani_S1			; Low-timpani
	kit	dLowTimpani,		dLowTimpani_S1			; Low-timpani (S1/S2 id)
	kit	dVLowTimpani,		dVLowTimpani_S1			; Very low-timpani

	kit	dHighTom,		dHiTom_S2			; Hi-tom
	kit	dMidTomS3,		dMidTom_S2			; Mid-tom
	kit	dLowTomS3,		dLowTom_S2			; Low-tom
	kit	dFloorTomS3,		dFloorTom_S2			; Floor tom
	kit	dElectricHighTom,	dHiTom_S2			; Electric hi-tom
	kit	dElectricMidTom,	dMidTom_S2			; Electric mid-tom
	kit	dElectricLowTom,	dLowTom_S2			; Electric low-tom
	kit	dElectricFloorTom,	dFloorTom_S2			; Electric floor tom
	kit	dPowerTom,		dMidTom_S2			; Power tom
	kit	dHiHitDrum,		dHiTom_S2			; Hi-hit drum
	kit	dLowHitDrum,		dLowTom_S2			; Low-hit drum

	kit	dClapS3,		dClap_S2			; Clap
	kit	dEchoedClapHit,		dClap_S2			; Echoed clap hit
	kit	dLowerEchoedClapHit,	dClap_S2			; Lower echoed clap hit
	kit	dEchoedClapHit_S3,	dClap_S2			; Echoed clap hit (S3)
	kit	dLowerEchoedClapHit_S3,	dClap_S2			; Lower echoed clap hit (S3)

	kit	dScratchS3,		dScratch_S2			; Scratch

	kit	dHiWoodBlock,		dHighBongo_S2			; Hi-wood block
	kit	dLowWoodBlock,		dLowBongo_S2			; Low-wood block
	dc.b	0
	even

; ---------------------------------------------------------------
; S1P — Sonic 1 prototype pitches, Sonic 2 extras for the rest
; ---------------------------------------------------------------
; Kick, snare, and timpani use the slower prototype rates.
; Clap, scratch, toms, and bongos are the same Sonic 2 samples as S12.
DACKit_ListS1P:
	kit	dKickS3,		dKick_S1P			; Kick
	kit	dKick,			dKick_S1P			; Kick (S1/S2 id)
	kit	dPowerKick,		dKick_S1P			; Power kick
	kit	dGlassCrashKick,	dKick_S1P			; Glass crash kick
	kit	dKickExtraBass,		dKick_S1P			; Bassy kick
	kit	dLooseKick,		dKick_S1P			; Loose kick
	kit	dModLooseKick,		dKick_S1P			; Mod loose kick
	kit	dHipHopHitKick,		dKick_S1P			; Hip hop hit kick
	kit	dHipHopHitPowerKick,	dKick_S1P			; Hip hop power kick
	kit	dDanceStyleKick,	dKick_S1P			; Dance-style kick
	kit	dHipHopHitKick2,	dKick_S1P			; Hip hop hit kick 2
	kit	dPowerKick2,		dKick_S1P			; Power kick 2
	kit	dKickHey,		dKick_S1P			; Kick + "Hey!"
	kit	dPowerKickHit,		dKick_S1P			; Power kick hit
	kit	dLowPowerKickHit,	dKick_S1P			; Low power kick hit
	kit	dLowerPowerKickHit,	dKick_S1P			; Lower power kick hit
	kit	dLowestPowerKickHit,	dKick_S1P			; Lowest power kick hit

	kit	dSnareS3,		dSnare_S1P			; Snare
	kit	dSnare,			dSnare_S1P			; Snare (S1/S2 id)
	kit	dMuffledSnare,		dSnare_S1P			; Muffled snare
	kit	dTightSnare,		dSnare_S1P			; Tight snare
	kit	dMidpitchSnare,		dSnare_S1P			; Mid-pitch snare (S1 prototype snare, 16433 Hz)
	kit	dLooseSnare,		dSnare_S1P			; Loose snare
	kit	dLooserSnare,		dSnare_S1P			; Looser snare
	kit	dQuickLooseSnare,	dSnare_S1P			; Quick loose snare
	kit	dGlassCrashSnare,	dSnare_S1P			; Glass crash snare
	kit	dOddSnareKick,		dSnare_S1P			; Snare + kick
	kit	dDanceSnare,		dSnare_S1P			; Dance snare
	kit	dSnareGo,		dGoSnare_S1P			; Snare + "Go!" (Launch Base, proto snare)
	kit	dLooseSnareNoise,	dSnare_S1P			; Loose-snare noise
	kit	dQuickHit,		dSnare_S1P			; Quick hit

	kit	dTimpani,		dTimpani_S1P			; Timpani
	kit	dHiTimpaniS3,		dHiTimpani_S1P			; Hi-timpani
	kit	dHiTimpani,		dHiTimpani_S1P			; Hi-timpani (S1/S2 id)
	kit	dMidTimpaniS3,		dMidTimpani_S1P			; Mid-timpani
	kit	dMidTimpani,		dMidTimpani_S1P			; Mid-timpani (S1/S2 id)
	kit	dLowTimpaniS3,		dLowTimpani_S1P			; Low-timpani
	kit	dLowTimpani,		dLowTimpani_S1P			; Low-timpani (S1/S2 id)
	kit	dVLowTimpani,		dVLowTimpani_S1P		; Very low-timpani

	kit	dHighTom,		dHiTom_S2			; Hi-tom
	kit	dMidTomS3,		dMidTom_S2			; Mid-tom
	kit	dLowTomS3,		dLowTom_S2			; Low-tom
	kit	dFloorTomS3,		dFloorTom_S2			; Floor tom
	kit	dElectricHighTom,	dHiTom_S2			; Electric hi-tom
	kit	dElectricMidTom,	dMidTom_S2			; Electric mid-tom
	kit	dElectricLowTom,	dLowTom_S2			; Electric low-tom
	kit	dElectricFloorTom,	dFloorTom_S2			; Electric floor tom
	kit	dPowerTom,		dMidTom_S2			; Power tom
	kit	dHiHitDrum,		dHiTom_S2			; Hi-hit drum
	kit	dLowHitDrum,		dLowTom_S2			; Low-hit drum

	kit	dClapS3,		dClap_S2			; Clap
	kit	dEchoedClapHit,		dClap_S2			; Echoed clap hit
	kit	dLowerEchoedClapHit,	dClap_S2			; Lower echoed clap hit
	kit	dEchoedClapHit_S3,	dClap_S2			; Echoed clap hit (S3)
	kit	dLowerEchoedClapHit_S3,	dClap_S2			; Lower echoed clap hit (S3)

	kit	dScratchS3,		dScratch_S2			; Scratch

	kit	dHiWoodBlock,		dHighBongo_S2			; Hi-wood block
	kit	dLowWoodBlock,		dLowBongo_S2			; Low-wood block
	dc.b	0
	even

; ---------------------------------------------------------------------------
; Substitute d2.b from the current kit's list. No list entry means
; leave d2 alone. Does not start, stop, or rewrite a playing sample.
; ---------------------------------------------------------------------------
DAC_ApplyKit:
	moveq	#0,d0
	move.b	(DAC_DrumKit).w,d0
	cmpi.b	#DACKit__Last,d0
	bhi.s	.keep
	movem.l	d0-d1/a0,-(sp)
	lea	(DACKit_Lists).l,a0
	lsl.w	#2,d0
	movea.l	(a0,d0.w),a0

.walk:
	move.b	(a0)+,d1
	beq.s	.pop
	cmp.b	d1,d2
	beq.s	.hit
	addq.w	#1,a0
	bra.s	.walk

.hit:
	move.b	(a0),d2

.pop:
	movem.l	(sp)+,d0-d1/a0

.keep:
	rts
; End of function DAC_ApplyKit
