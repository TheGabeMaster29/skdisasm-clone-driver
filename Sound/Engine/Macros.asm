; ---------------------------------------------------------------------------
; play a sound effect or music
; input: track, terminate routine, branch or jump, move operand size
; ---------------------------------------------------------------------------

music macro track,terminate,byte
    if ("byte"="0") || ("byte"="")
	moveq	#signextendB(track),d0
    else
	move.w	#(track),d0
    endif
    if ("terminate"="0") || ("terminate"="")
	jsr	(Play_Music).w
    else
	jmp	(Play_Music).w
    endif
    endm

sfx macro track,terminate,byte
    if ("byte"="0") || ("byte"="")
	moveq	#signextendB(track),d0
    else
	move.w	#(track),d0
    endif
    if ("terminate"="0") || ("terminate"="")
	jsr	(Play_SFX).w
    else
	jmp	(Play_SFX).w
    endif
    endm

sfxcont macro track,wait,terminate,byte
    if ("byte"="0") || ("byte"="")
	moveq	#signextendB(track),d0
    else
	move.w	#(track),d0
    endif
	moveq	#signextendB(wait),d1
    if ("terminate"="0") || ("terminate"="")
	jsr	(Play_SFX_Continuous).w
    else
	jmp	(Play_SFX_Continuous).w
    endif
    endm

; extended music
emusic macro track,terminate
	move.w	#(track),d0
    if ("terminate"="0") || ("terminate"="")
	jsr	(SMPS_QueueSound1_Extended).w
    else
	jmp	(SMPS_QueueSound1_Extended).w
    endif
    endm

; extended sfx
esfx macro track,terminate
	move.w	#(track),d0
    if ("terminate"="0") || ("terminate"="")
	jsr	(SMPS_QueueSound2_Extended).w
    else
	jmp	(SMPS_QueueSound2_Extended).w
    endif
    endm

sample macro id,terminate,byte
    if ("byte"="0") || ("byte"="")
	moveq	#signextendB(id),d0
    else
	move.w	#(id),d0
    endif
    if ("terminate"="0") || ("terminate"="")
	jsr	(SMPS_PlayDACSample).w
    else
	jmp	(SMPS_PlayDACSample).w
    endif
    endm

; ---------------------------------------------------------------------------
; Music macros and constants
; ---------------------------------------------------------------------------

SMPS_MUSIC_METADATA macro address,fasttempo,flags
	dc.l ((fasttempo)<<24)|(((address)|(flags))&$FFFFFF)
    endm

SMPS_MUSIC_METADATA_FORCE_PAL_SPEED = $00000001						; forces song to play at PAL speeds on PAL consoles for synchronisation (used by drowning theme)

; ---------------------------------------------------------------------------
; SFX macros and constants
; ---------------------------------------------------------------------------

SMPS_SFX_METADATA macro address,priority,flags
	dc.l ((priority)<<24)|((address)&$FFFFFF)
    endm

; ---------------------------------------------------------------------------
; Special SFX macros and constants
; ---------------------------------------------------------------------------

SMPS_SPECIAL_SFX_METADATA macro address,flags
	dc.l address
    endm

; ---------------------------------------------------------------------------
; stop the Z80
; ---------------------------------------------------------------------------

SMPS_stopZ80 macro
	move.w	#$100,(SMPS_z80_bus_request).l
	SMPS_delayYM
    endm

; ---------------------------------------------------------------------------
; wait for Z80 to stop
; ---------------------------------------------------------------------------

SMPS_waitZ80 macro
.wait:	btst	#0,(SMPS_z80_bus_request).l
	bne.s	.wait
    endm

; ---------------------------------------------------------------------------
; reset the Z80
; ---------------------------------------------------------------------------

SMPS_resetZ80 macro
	move.w	#$100,(SMPS_z80_reset).l
    endm

; ---------------------------------------------------------------------------
; start the Z80
; ---------------------------------------------------------------------------

SMPS_startZ80 macro
	move.w	#0,(SMPS_z80_bus_request).l
    endm

; ---------------------------------------------------------------------------
; stop the Z80
; ---------------------------------------------------------------------------

SMPS_stopZ80_safe macro
	disableIntsSave	; mask off interrupts
	SMPS_stopZ80
	SMPS_waitZ80
    endm

; ---------------------------------------------------------------------------
; start the Z80
; ---------------------------------------------------------------------------

SMPS_startZ80_safe macro
	SMPS_startZ80
	enableIntsSave
    endm

; ---------------------------------------------------------------------------
; YM2612 busy handling.
;
; One YM internal cycle is 6 CPU cycles at a stock ~7.67 MHz 68000.
; Nuked OPN2 has a single write latch. The address byte and the data
; byte have to be written on different internal cycles, or the data
; byte replaces the address and the operator or channel register is
; never updated. The data move alone is about 12 CPU cycles: still two
; internal cycles at 150%, and about one at 175%, which is Genesis Plus
; GX's next step. SMPS_settleYMAddress is 12 NOPs (48 CPU cycles). That
; is still 17 YM-input clocks through 275% (48/2.75), and still more
; than one internal cycle at 500% (48/5 = 9.6 clocks, and a cycle is 6).
; The previous settle loop was about 150 cycles so those 17 clocks would
; also fit at 500%. Stock speed, which is what Kega Fusion runs, paid
; that on every WriteFMI / WriteFMII.
;
; A data write then leaves BUSY clear for 2 YM cycles and sets it for
; 32 (192 stock CPU cycles). That high period is the commit window:
; 83 YM-input clocks for an operator or global byte, 47 for a channel
; byte (frequency, algorithm, pan). SMPS_waitYMData polls until BUSY is
; visible and then SMPS_waitYM spins until it clears. That clear wait
; is when the $2A DAC address may be written, and it stays. Nuked, and
; GPGX's discrete and ASIC models, raise BUSY, so they take this path.
; Five reads put the last sample about 70 CPU cycles after the data
; write, which is after the 2-cycle low gap even at 500%.
;
; A core that never raises BUSY (Kega Fusion; GPGX's enhanced MAME
; model) used to exhaust a 32-read poll and then burn a 40-iteration
; hold, about 560 cycles, sized for the 83-clock window at 500%. With
; the long settle, a busy music frame ran past the next VBlank. The
; driver is called at the end of VBlank with interrupts on, and the
; running flag then skips that tick, so the song lags. The miss path
; is now five reads plus a 4-iteration pad, about 180 CPU cycles: the
; 83-clock window at 175% (83*1.75 = 145), not at 500%.
; SMPS_waitYM itself does not time out: BUSY clears on its own only while
; the Z80 is stopped. MPCM_stopZ80 masks interrupts for that whole window
; so a water H-int cannot restart the Z80 and leave bit 7 stuck.
; SMPS_delayYM stays the 12-cycle pad used when stopping the Z80.
; ---------------------------------------------------------------------------

SMPS_YM_WRITE_HOLD = 4

SMPS_delayYM macro
	nop		; 4(1/0)
	nop		; 4(1/0)
	nop		; 4(1/0)
    endm

SMPS_waitYM macro
.loop:	tst.b	(a0)	; 8(2/0)
	bmi.s	.loop	; 10(2/0) | 8(1/0)
    endm

; 12 NOPs = 48(12/0). Does not touch d2.
SMPS_settleYMAddress macro
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
    endm

; Busy flag rose: spin until it clears (Nuked / discrete / ASIC).
; Never rose: ~80 cycles of reads plus a 4-trip nop/dbf (~100) = ~180.
SMPS_waitYMData macro
	tst.b	(a0)
	bmi.s	.seen
	tst.b	(a0)
	bmi.s	.seen
	tst.b	(a0)
	bmi.s	.seen
	tst.b	(a0)
	bmi.s	.seen
	tst.b	(a0)
	bmi.s	.seen
	move.l	d2,-(sp)
	moveq	#SMPS_YM_WRITE_HOLD-1,d2
.hold:	nop
	dbf	d2,.hold
	move.l	(sp)+,d2
	bra.s	.out
.seen:	SMPS_waitYM				; spin until BUSY clears
.out:
    endm

; ---------------------------------------------------------------------------
; Pauses the driver: music, SFX, everything
; ---------------------------------------------------------------------------

SMPS_PauseMusic macro
	move.b	#1,(Clone_Driver_RAM+SMPS_RAM.f_pause).w
    endm

; ---------------------------------------------------------------------------
; Unpauses the driver
; ---------------------------------------------------------------------------

SMPS_UnpauseMusic macro
	move.b	#$80,(Clone_Driver_RAM+SMPS_RAM.f_pause).w
    endm

; ---------------------------------------------------------------------------
; update sound driver
; ---------------------------------------------------------------------------

SMPS_UpdateSoundDriver macro
	move	#$2300,sr								; enable interrupts (we can accept horizontal interrupts from now on)
	bset	#0,(Clone_Driver_RAM+SMPS_RAM.SMPS_running_flag).w			; set "SMPS running flag"
	bne.s	.skip									; if it was set already, don't call another instance of SMPS
	jsr	(SMPS_UpdateDriver).l							; update Sonic 2 Clone Driver v2
	clr.b	(Clone_Driver_RAM+SMPS_RAM.SMPS_running_flag).w				; reset "SMPS running flag"
.skip:
    endm

; ---------------------------------------------------------------------------
; pad RAM to even address
; ---------------------------------------------------------------------------

SMPS_RAM_even macro
    if (*)&1	; pretty much an 'even'
	ds.b 1
    endif
    endm

; ---------------------------------------------------------------------------
; helper for sound IDs
; ---------------------------------------------------------------------------

SMPS_id function ptr,((ptr-offset)/ptrsize+idstart)

	if MSUMode
; ---------------------------------------------------------------------------
; Macro to communicate with Sega CD
; Arguments:
; 1 - command id
; 2 - command arg
; 2 - command arg2
; -------------------------------------------------------------

MCDSend macro	id,arg,arg2
.wait
	tst.b	(MCD_Status).l
	bne.s	.wait
	move.b	id,(MCD_Command).l
	if ("arg"<>"")
		move.b arg,(MCD_Argument).l
	endif
	if ("arg2"<>"")
		move.l arg2,(MCD_Argument2).l
	endif
	addq.b  #1,(MCD_Command_Clock).l

.wait2
	tst.b	(MCD_Status).l								; waiting for the first command to be executed
	beq.s	.wait2
    endm
	endif
