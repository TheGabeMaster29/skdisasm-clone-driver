; ---------------------------------------------------------------
; Runtime drum kit cycle
; ---------------------------------------------------------------
; DAC_Remap.asm still chooses the sample ID baked into each song.
; With the identity defaults, songs ask for the retail S3/S&K drums.
;
; DAC_DrumKit (set from the level select, left/right on the row under
; Sound Test) picks a column below. The driver calls DAC_ApplyKit only
; when a new drum hit is about to be sent. A 0 byte keeps the song's
; sample. The routine never writes the Z80, so the hit already
; streaming finishes on the old kit.
;
; One row per Mega PCM sample, in MegaPCM_DAC_Table order, excluding
; the Sega chant. Columns are S1, S2, S1 prototype, S3D.

	if (SMPS_S1DACSamples<>1)|(SMPS_S2DACSamples<>1)|(SMPS_S3DACSamples<>1)|(SMPS_SKDACSamples<>1)|(SMPS_S3DDACSamples<>1)
		fatal "DAC kit cycle needs the S1, S2, S3, S&K, and S3D sample banks enabled in Settings.asm"
	endif
	if SMPS_SCDACSamples<>0
		fatal "DAC kit cycle map has no Sonic Crackers rows"
	endif

DACKit_row macro s1,s2,s1p,s3d
	dc.b s1,s2,s1p,s3d
	endm

DACKit_Maps:
	; Sonic 1 / 2 shared recordings. S1 and S2 already point here.
	DACKit_row 0, 0, dKick_S1P, 0			; Kick
	DACKit_row 0, 0, dSnare_S1P, 0			; Snare
	DACKit_row 0, 0, dTimpani_S1P, 0		; Timpani
	DACKit_row 0, 0, dHiTimpani_S1P, 0		; Hi-Timpani
	DACKit_row 0, 0, dMidTimpani_S1P, 0		; Mid-Timpani
	DACKit_row 0, 0, dLowTimpani_S1P, 0		; Low-Timpani
	DACKit_row 0, 0, dVLowTimpani_S1P, 0		; Very Low-Timpani

	; Sonic 2 only. S1 has no clap, scratch, tom, or bongo.
	DACKit_row dSnare_S1, 0, dSnare_S1P, 0		; Clap
	DACKit_row dSnare_S1, 0, dSnare_S1P, 0		; Scratch
	DACKit_row dHiTimpani_S1, 0, dHiTimpani_S1P, 0	; Hi-Tom
	DACKit_row dVLowTimpani_S1, 0, dVLowTimpani_S1P, 0 ; Very Low-Bongo
	DACKit_row dMidTimpani_S1, 0, dMidTimpani_S1P, 0	; Mid-Tom
	DACKit_row dLowTimpani_S1, 0, dLowTimpani_S1P, 0	; Low-Tom
	DACKit_row dVLowTimpani_S1, 0, dVLowTimpani_S1P, 0 ; Floor-Tom
	DACKit_row dHiTimpani_S1, 0, dHiTimpani_S1P, 0	; Hi-Bongo
	DACKit_row dMidTimpani_S1, 0, dMidTimpani_S1P, 0	; Mid-Bongo
	DACKit_row dLowTimpani_S1, 0, dLowTimpani_S1P, 0	; Low-Bongo

	; Sonic 3 / S&K / 3D shared drums.
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Snare
	DACKit_row dHiTimpani_S1, dHiTom_S2, dHiTimpani_S1P, 0		; Hi-Tom
	DACKit_row dMidTimpani_S1, dMidTom_S2, dMidTimpani_S1P, 0	; Mid-Tom
	DACKit_row dLowTimpani_S1, dLowTom_S2, dLowTimpani_S1P, 0	; Low-Tom
	DACKit_row dVLowTimpani_S1, dFloorTom_S2, dVLowTimpani_S1P, 0	; Floor-Tom
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Kick
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Muffled Snare
	DACKit_row 0, 0, 0, dFinalFightMetalCrash_S3D			; Crash Cymbal
	DACKit_row 0, 0, 0, 0						; Ride Cymbal
	DACKit_row 0, 0, 0, 0						; Low-Metal Hit
	DACKit_row 0, 0, 0, 0						; Metal Hit
	DACKit_row 0, 0, 0, 0						; High-Metal Hit
	DACKit_row 0, 0, 0, 0						; Higher-Metal Hit
	DACKit_row 0, 0, 0, 0						; Mid-Metal Hit
	DACKit_row dSnare_S1, dClap_S2, dSnare_S1P, 0			; Clap
	DACKit_row dHiTimpani_S1, dHiTom_S2, dHiTimpani_S1P, 0		; Electric High-Tom
	DACKit_row dMidTimpani_S1, dMidTom_S2, dMidTimpani_S1P, 0	; Electric Mid-Tom
	DACKit_row dLowTimpani_S1, dLowTom_S2, dLowTimpani_S1P, 0	; Electric Low-Tom
	DACKit_row dVLowTimpani_S1, dFloorTom_S2, dVLowTimpani_S1P, 0	; Electric Floor-Tom
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Tight Snare
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Mid-Pitch Snare
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Loose Snare
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Looser Snare
	DACKit_row dHiTimpani_S1, dHiTimpani_S2, dHiTimpani_S1P, 0	; Hi-Timpani
	DACKit_row dLowTimpani_S1, dLowTimpani_S2, dLowTimpani_S1P, 0	; Low-Timpani
	DACKit_row dMidTimpani_S1, dMidTimpani_S2, dMidTimpani_S1P, 0	; Mid-Timpani
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Quick Loose Snare
	DACKit_row 0, 0, 0, 0						; Click
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, dIntroKick_S3D	; Power Kick
	DACKit_row 0, 0, 0, dFinalFightMetalCrash_S3D			; Quick Glass Crash

	; Sonic 3 & Knuckles
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Glass Crash Snare
	DACKit_row 0, 0, 0, dFinalFightMetalCrash_S3D			; Glass Crash
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Glass Crash Kick
	DACKit_row 0, 0, 0, dFinalFightMetalCrash_S3D			; Quiet Glass Crash
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Snare + Kick
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Bassy Kick
	DACKit_row 0, 0, 0, 0						; "Come On!"
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Dance Snare
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Loose Kick
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Mod Loose Kick
	DACKit_row 0, 0, 0, 0						; "Woo!"
	DACKit_row 0, 0, 0, 0						; "Go!"
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Snare + "Go!"
	DACKit_row dMidTimpani_S1, dMidTom_S2, dMidTimpani_S1P, 0	; Power Tom
	DACKit_row dHiTimpani_S1, dHighBongo_S2, dHiTimpani_S1P, 0	; Hi-Wood Block
	DACKit_row dLowTimpani_S1, dLowBongo_S2, dLowTimpani_S1P, 0	; Low-Wood Block
	DACKit_row dHiTimpani_S1, dHiTom_S2, dHiTimpani_S1P, 0		; Hi-Hit Drum
	DACKit_row dLowTimpani_S1, dLowTom_S2, dLowTimpani_S1P, 0	; Low-Hit Drum
	DACKit_row 0, 0, 0, dFinalFightMetalCrash_S3D			; Metal Crash Hit
	DACKit_row dSnare_S1, dClap_S2, dSnare_S1P, 0			; Echoed Clap Hit
	DACKit_row dSnare_S1, dClap_S2, dSnare_S1P, 0			; Lower Echoed Clap Hit
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; HipHop Hit Kick
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; HipHop Hit Power Kick
	DACKit_row 0, 0, 0, 0						; Bass + "Hey!"
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Dance-Style Kick
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; HipHop Hit Kick 2
	DACKit_row 0, 0, 0, 0						; Reverse Fading Wind
	DACKit_row dSnare_S1, dScratch_S2, dSnare_S1P, 0		; Scratch
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Loose-Snare Noise
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Power Kick 2
	DACKit_row 0, 0, 0, dFinalFightMetalCrash_S3D			; Crash Noise + "Woo!"
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0			; Quick Hit
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Kick + "Hey!"
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Power Kick Hit
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Low Power Kick Hit
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Lower Power Kick Hit
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0			; Lowest Power Kick Hit

	; Sonic 3D extras. S3D keeps them; other kits use a plain drum.
	DACKit_row dSnare_S1, dSnare_S2, dSnare_S1P, 0		; Final Fight Metal Crash
	DACKit_row dKick_S1, dKick_S2, dKick_S1P, 0		; Intro Kick

	; Sonic 3 alone claps.
	DACKit_row dSnare_S1, dClap_S2, dSnare_S1P, 0		; Echoed Clap Hit (S3)
	DACKit_row dSnare_S1, dClap_S2, dSnare_S1P, 0		; Lower Echoed Clap Hit (S3)

	; Sonic 1 prototype recordings. S1P keeps them.
	DACKit_row dKick_S1, dKick_S2, 0, dKick_S3			; Kick
	DACKit_row dSnare_S1, dSnare_S2, 0, dSnare_S3			; Snare
	DACKit_row dTimpani_S1, dTimpani_S2, 0, dMidTimpani_S3		; Timpani
	DACKit_row dHiTimpani_S1, dHiTimpani_S2, 0, dHiTimpani_S3	; Hi-Timpani
	DACKit_row dMidTimpani_S1, dMidTimpani_S2, 0, dMidTimpani_S3	; Mid-Timpani
	DACKit_row dLowTimpani_S1, dLowTimpani_S2, 0, dLowTimpani_S3	; Low-Timpani
	DACKit_row dVLowTimpani_S1, dVLowTimpani_S2, 0, dLowTimpani_S3	; Very Low-Timpani
DACKit_Maps_End:

DACKit__Entries = (DACKit_Maps_End-DACKit_Maps)/4
	if DACKit__Entries<>(dacE0.id-$81)
		fatal "DAC kit cycle map is out of sync with MegaPCM_DAC_Table"
	endif

	even

; ---------------------------------------------------------------------------
; Substitute d2.b for the current kit. Rests and the Sega chant pass
; through. Does not start, stop, or rewrite a sample.
; ---------------------------------------------------------------------------
DAC_ApplyKit:
	tst.b	(DAC_DrumKit).w
	beq.s	.keep
	movem.l	d0-d1/a0,-(sp)
	moveq	#0,d0
	move.b	(DAC_DrumKit).w,d0
	cmpi.b	#DACKit__Last,d0
	bhi.s	.pop
	moveq	#0,d1
	move.b	d2,d1
	subi.w	#$81,d1
	bcs.s	.pop
	cmp.w	#DACKit__Entries,d1
	bhs.s	.pop
	lsl.w	#2,d1
	add.w	d1,d0
	subq.w	#1,d0
	lea	(DACKit_Maps).l,a0
	move.b	(a0,d0.w),d0
	beq.s	.pop
	move.b	d0,d2
.pop:
	movem.l	(sp)+,d0-d1/a0
.keep:
	rts
; End of function DAC_ApplyKit
