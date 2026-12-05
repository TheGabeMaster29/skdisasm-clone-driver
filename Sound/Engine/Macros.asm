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
; Retail Sonic 1 (s1disasm WriteFMI) does not countdown. It waits until
; bit 7 is clear, writes the address, burns three NOPs, waits until bit
; 7 is clear again, then writes the data. When the flag is already
; clear, each wait is one status read. That is the whole address/data
; gap: 3 NOPs plus that read, then the data move. The data bus cycle
; lands about 36 CPU cycles after the address. That covers the 17
; YM-input clocks at 175% (36/1.75 is about 20) and is still three
; internal cycles at 200%.
; Sonic 1 on Nuked overclock keeps its FM music; the known miss
; is the SEGA sample cutting short, which this gap is not.
;
; SMPS_waitYM spins only while bit 7 is set. A status read from the
; YM is a slow Z80-space access, so the address/data gap is eight
; NOPs (32 cycles, 17 YM clocks at 175%) and does not read the flag.
; Nuked does not raise BUSY on an address write, so that read was
; only costing time.
;
; Retail stops the Z80 for the whole update and does not write $2A
; between registers. Mega PCM restarts the Z80 after every write, so
; the DAC address has to be put back first. A data write leaves BUSY
; low for 2 YM cycles (21 CPU cycles at 175%) and then high for 32.
; Eight NOPs put the following check after that rise through about
; 300%. If the flag is set, SMPS_waitYM spins until it clears. 500%
; can still sample the low gap.
; SMPS_waitYM itself does not time out: BUSY clears on its own only while
; the Z80 is stopped. MPCM_stopZ80 masks interrupts for that whole window
; so a water H-int cannot restart the Z80 and leave bit 7 stuck.
;
; SMPS_DelayFirstFrame stays 1. That runs the tempo add before the
; notes. Data Select's tempo is $40, so the add does not overflow on
; the first frame and does not insert an extra music tick. The lag on
; that default is the per-write cost: every FM write was still doing a
; YM status read between address and data, and another eight NOPs plus
; a read before $2A, on a frame that also loads several voices.
;
; The first write probes. If bit 7 rises, f_ym_has_busy is set and
; later writes keep the eight-NOP gap and the spin. If it never rises,
; f_ym_no_busy is set. Later writes skip the address gap (the data
; move is already two internal cycles at stock speed) and use the old
; three NOPs plus one busy check before $2A. Song init clears both
; bits, so the next song probes once. SMPS_delayYM stays the 12-cycle
; pad used when stopping the Z80.
; ---------------------------------------------------------------------------

SMPS_delayYM macro
	nop		; 4(1/0)
	nop		; 4(1/0)
	nop		; 4(1/0)
    endm

SMPS_waitYM macro
.loop:	tst.b	(a0)	; 8(2/0)
	bmi.s	.loop	; 10(2/0) | 8(1/0)
    endm

; Eight NOPs (32 cycles) cover 17 YM-input clocks at 175%. Skipped
; once a core has shown that BUSY never rises.
SMPS_settleYMAddress macro
	btst	#f_ym_no_busy,(Clone_Driver_RAM+SMPS_RAM.variables.bitfield2).w
	bne.s	.fast
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
.fast:
    endm

; Probe on the first writes. After that, Fusion takes the short pad
; and Nuked keeps the eight NOPs plus the spin.
SMPS_waitYMData macro
	btst	#f_ym_no_busy,(Clone_Driver_RAM+SMPS_RAM.variables.bitfield2).w
	bne.s	.short
	btst	#f_ym_has_busy,(Clone_Driver_RAM+SMPS_RAM.variables.bitfield2).w
	bne.s	.known
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	tst.b	(a0)
	bmi.s	.risen
	bset	#f_ym_no_busy,(Clone_Driver_RAM+SMPS_RAM.variables.bitfield2).w
	bra.s	.out
.risen:
	bset	#f_ym_has_busy,(Clone_Driver_RAM+SMPS_RAM.variables.bitfield2).w
	SMPS_waitYM
	bra.s	.out
.known:
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	SMPS_waitYM
	bra.s	.out
.short:
	SMPS_delayYM
	SMPS_waitYM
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
