; ---------------------------------------------------------------------------
; Driver options. Level-select background and font. No control-guide footer.
; Kit, spindash, and the three SMPS switches update RAM immediately.
; SRAM is written once, when leaving the menu. The sound test id stays
; in Sound_test_sound and is not saved.
;
; Rows: drum kit, spindash, Z80 No Attack, Delay First Frame, enable FM6, sound test, back.
; Start leaves the list unless the cursor is on BACK. B still leaves from any
; row except Sound Test, where it steps the high digit down.
; ---------------------------------------------------------------------------

SoundOpt_SoundTest = 5
SoundOpt_Back = 6
SoundOpt_Rows = 7
SoundOpt_LabelCol = 10
SoundOpt_ValueCol = 28
SoundOpt_RowWidth = 22

SoundOptions:
		cmpi.b	#1,(Sound_options_source).w
		beq.w	SoundOptions_FromLevel
		jsr	(Pal_FadeToBlack).l
		; The title theme is still fading. A long stretch with interrupts
		; masked freezes that fade. A blank VInt only runs the sound driver,
		; so the art load can leave interrupts on, the same way the level
		; select handoff avoids stalling the song.
		clr.b	(V_int_routine).w
		move.w	(VDP_reg_1_command).w,d0
		andi.b	#$BF,d0
		move.w	d0,(VDP_control_port).l
		jsr	(Clear_DisplayData).l
		lea	(VDP_control_port).l,a6
		move.w	#$8004,(a6)
		move.w	#$8230,(a6)
		move.w	#$8407,(a6)
		move.w	#$8700,(a6)
		move.w	#$8C81,(a6)
		move.w	#$8F02,(a6)
		move.w	#$9001,(a6)
		move.w	#$8B00,(a6)
		clearRAM	Sprite_table_input,(Sprite_table_input_end-Sprite_table_input)
		clearRAM	Object_RAM,(Object_RAM_end2-Object_RAM)
		clr.w	(DMA_queue).w
		move.l	#DMA_queue,(DMA_queue_slot).w
		move.l	#vdpComm(tiles_to_bytes($010),VRAM,WRITE),(VDP_control_port).l
		lea	(ArtNem_S22POptions).l,a0
		jsr	(Nem_Decomp).l
		lea	(RAM_start).l,a1
		lea	(MapEni_S22POptions).l,a0
		move.w	#make_art_tile($000,3,0),d0
		jsr	(Eni_Decomp).l
		lea	(RAM_start).l,a1
		move.l	#vdpComm(VRAM_Plane_B_Name_Table,VRAM,WRITE),d0
		moveq	#40-1,d1
		moveq	#28-1,d2
		jsr	(Plane_Map_To_VRAM).l
		bsr.w	SoundOptions_BuildPlane
		clr.w	(Anim_Counters).w
		lea	(AniPLC_SONICMILES).l,a2
		jsr	(AnimateTiles_DoAniPLC).l
		moveq	#PalID_S2Menu,d0
		jsr	(LoadPalette).l
		lea	(Normal_palette_line_3).w,a1
		lea	(Target_palette_line_3).w,a2
		moveq	#bytesToLcnt($20),d1

.saveline3:
		move.l	(a1),(a2)+
		clr.l	(a1)+
		dbf	d1,.saveline3
		move	#$2700,sr
		moveq	#palette_line_0,d3
		bsr.w	SoundOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	SoundOptions_DrawSelected
		move	#$2300,sr
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		move.w	(VDP_reg_1_command).w,d0
		ori.b	#$40,d0
		move.w	d0,(VDP_control_port).l
		jsr	(Pal_FadeFromBlack).l
		bra.w	SoundOptions_Main
; ---------------------------------------------------------------------------
; Level select already has this font and background. Only the name table
; changes, so the song is not stopped for another art decompress.

SoundOptions_FromLevel:
		jsr	(Pal_FadeToBlack).l
		bsr.w	SoundOptions_BuildPlane
		move	#$2700,sr
		moveq	#palette_line_0,d3
		bsr.w	SoundOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	SoundOptions_DrawSelected
		move	#$2300,sr
		jsr	(Pal_FadeFromBlack).l

SoundOptions_Main:
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		bsr.w	SoundOptions_Controls
		move.b	(Ctrl_1_pressed).w,d0
		btst	#button_start,d0
		beq.s	.checkb
		cmpi.b	#SoundOpt_Back,(Sound_options_cursor).w
		beq.w	SoundOptions_Exit

.checkb:
		btst	#button_B,d0
		beq.s	SoundOptions_Draw
		cmpi.b	#SoundOpt_SoundTest,(Sound_options_cursor).w
		beq.s	SoundOptions_Draw
		bra.w	SoundOptions_Exit

SoundOptions_Draw:
		move	#$2700,sr
		bsr.w	SoundOptions_StampValues
		moveq	#palette_line_0,d3
		bsr.w	SoundOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	SoundOptions_DrawSelected
		move	#$2300,sr
		lea	(AniPLC_SONICMILES).l,a2
		jsr	(AnimateTiles_DoAniPLC).l
		bra.w	SoundOptions_Main
; ---------------------------------------------------------------------------

SoundOptions_Exit:
		jsr	(DriverOptions_Save).l
		cmpi.b	#1,(Sound_options_source).w
		bne.s	.sega
		move.b	#2,(Sound_options_source).w
		move.b	#GameMode_LevelSelect,(Game_mode).w
		rts
; ---------------------------------------------------------------------------

.sega:
		clr.b	(Title_screen_option).w		; title menu comes back on 1 PLAYER
		move.b	#GameMode_SegaScreen,(Game_mode).w
		rts

; =============== S U B R O U T I N E =======================================


SoundOptions_BuildPlane:
		lea	(RAM_start).l,a3
		move.w	#bytesToWcnt($28*$1C*2),d1

.clear:
		clr.w	(a3)+
		dbf	d1,.clear
		lea	(SoundOptions_Text).l,a1
		lea	(SoundOptions_Lines).l,a2
		moveq	#SoundOpt_Rows-1,d1

.writename:
		moveq	#0,d0
		move.b	(a2)+,d0
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_LabelCol*2,d0
		lea	(RAM_start).l,a3
		lea	(a3,d0.w),a3
		moveq	#0,d2
		move.b	(a1)+,d2

.writechar:
		moveq	#0,d0
		move.b	(a1)+,d0
		move.w	d0,(a3)+
		dbf	d2,.writechar
		dbf	d1,.writename
		bsr.w	SoundOptions_StampValues
		move	#$2700,sr
		lea	(RAM_start).l,a1
		move.l	#vdpComm(VRAM_Plane_A_Name_Table,VRAM,WRITE),d0
		moveq	#40-1,d1
		moveq	#28-1,d2
		jsr	(Plane_Map_To_VRAM).l
		move	#$2300,sr
		rts
; End of function SoundOptions_BuildPlane

; =============== S U B R O U T I N E =======================================


SoundOptions_Controls:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_up_mask|button_down_mask,d1
		bne.s	.move
		subq.w	#1,(Level_select_repeat).w
		bpl.w	SoundOptions_Adjust

.move:
		move.w	#$B,(Level_select_repeat).w
		move.b	(Ctrl_1).w,d1
		andi.b	#button_up_mask|button_down_mask,d1
		beq.w	SoundOptions_Adjust
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		btst	#button_up,d1
		beq.s	.down
		subq.b	#1,d0
		bcc.s	.down
		moveq	#SoundOpt_Rows-1,d0

.down:
		btst	#button_down,d1
		beq.s	.store
		addq.b	#1,d0
		cmpi.b	#SoundOpt_Rows,d0
		blo.s	.store
		moveq	#0,d0

.store:
		move.b	d0,(Sound_options_cursor).w
		rts
; End of function SoundOptions_Controls

; ---------------------------------------------------------------------------

SoundOptions_Adjust:
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#SoundOpt_SoundTest,d0
		beq.w	SoundOptions_SoundTest
		cmpi.b	#SoundOpt_Back,d0
		beq.s	SoundOptions_AdjustDone
		tst.b	d0
		beq.s	SoundOptions_Kit
		cmpi.b	#1,d0
		beq.w	SoundOptions_Charge
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,a1
		cmpi.b	#2,d0
		beq.s	SoundOptions_Flip
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,a1
		cmpi.b	#3,d0
		beq.s	SoundOptions_Flip
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_enable_fm6).w,a1
		bra.s	SoundOptions_Flip

SoundOptions_AdjustDone:
		rts
; ---------------------------------------------------------------------------

SoundOptions_Flip:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.done
		eori.b	#1,(a1)

.done:
		rts
; ---------------------------------------------------------------------------

SoundOptions_Charge:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.done
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_spindash_charge_mode).w,d0
		eori.b	#1,d0
		andi.b	#1,d0
		move.b	d0,(Clone_Driver_RAM+SMPS_RAM.v_spindash_charge_mode).w

.done:
		rts
; ---------------------------------------------------------------------------

SoundOptions_Kit:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.done
		moveq	#0,d0
		move.b	(DAC_DrumKit).w,d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.known
		moveq	#DACKit_S3K,d0

.known:
		btst	#button_left,d1
		beq.s	.right
		move.b	DrumKit_Prev(pc,d0.w),d0

.right:
		btst	#button_right,d1
		beq.s	.store
		move.b	DrumKit_Next(pc,d0.w),d0

.store:
		move.b	d0,(DAC_DrumKit).w

.done:
		rts
; ---------------------------------------------------------------------------
; Right: S1P -> S2 -> S3K -> S1P. Indexed by the current kit id.
DrumKit_Next:
		dc.b	DACKit_S1P	; S3K
		dc.b	DACKit_S3K	; S2
		dc.b	DACKit_S12	; S1P
		even
DrumKit_Prev:
		dc.b	DACKit_S12	; S3K
		dc.b	DACKit_S1P	; S2
		dc.b	DACKit_S3K	; S1P
		even
; ---------------------------------------------------------------------------
; Same controls as the level select sound test, plus B stepping the high
; digit down. The id is not written to SRAM.

SoundOptions_SoundTest:
		move.w	(Sound_test_sound).w,d0
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_left,d1
		beq.s	.right
		subq.b	#1,d0
		bcc.s	.right
		moveq	#0,d0

.right:
		btst	#button_right,d1
		beq.s	.a
		addq.b	#1,d0
		cmpi.w	#$100,d0
		blo.s	.a
		moveq	#0,d0

.a:
		btst	#button_A,d1
		beq.s	.b
		addi.b	#$10,d0
		andi.b	#$FF,d0

.b:
		btst	#button_B,d1
		beq.s	.store
		subi.b	#$10,d0
		andi.b	#$FF,d0

.store:
		move.w	d0,(Sound_test_sound).w
		btst	#button_C,d1
		beq.s	.done
		move.w	(Sound_test_sound).w,d0
		jsr	(Play_Music).l

.done:
		rts

; =============== S U B R O U T I N E =======================================


SoundOptions_StampValues:
		moveq	#0,d0
		move.b	(DAC_DrumKit).w,d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.kitok
		moveq	#0,d0

.kitok:
		bsr.w	SoundOptions_NameOff
		lea	(DrumKit_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#0,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_spindash_charge_mode).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(Charge_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#1,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#2,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#3,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_enable_fm6).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#4,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#SoundOpt_SoundTest,d0
		bsr.w	SoundOptions_ValueAt
		moveq	#0,d0
		move.b	(SoundOpt_Star).l,d0
		move.w	d0,(a1)+
		move.w	(Sound_test_sound).w,d2
		move.b	d2,d0
		lsr.b	#4,d0
		bsr.w	SoundOptions_HexDigit
		move.b	d2,d0
		bsr.w	SoundOptions_HexDigit
		moveq	#0,d0
		move.b	(SoundOpt_Star).l,d0
		move.w	d0,(a1)
		rts
; End of function SoundOptions_StampValues

; ---------------------------------------------------------------------------

SoundOptions_NameOff:
		move.w	d0,d1
		add.w	d0,d0
		add.w	d1,d0
		rts

; d0 = row. Returns a1 at the value column.
SoundOptions_ValueAt:
		lea	(SoundOptions_Lines).l,a2
		move.b	(a2,d0.w),d0
		andi.w	#$FF,d0
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_ValueCol*2,d0
		lea	(RAM_start).l,a1
		lea	(a1,d0.w),a1
		rts

SoundOptions_Copy3:
		moveq	#3-1,d1

.char:
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		dbf	d1,.char
		rts

SoundOptions_HexDigit:
		andi.w	#$F,d0
		cmpi.b	#$A,d0
		blo.s	.digit
		addi.b	#4,d0

.digit:
		addi.b	#$10,d0
		move.w	d0,(a1)+
		rts

; =============== S U B R O U T I N E =======================================


SoundOptions_DrawAll:
		lea	(SoundOptions_Lines).l,a2
		moveq	#SoundOpt_Rows-1,d5

.row:
		moveq	#0,d4
		move.b	(a2)+,d4
		bsr.w	SoundOptions_DrawRow
		dbf	d5,.row
		rts
; End of function SoundOptions_DrawAll


; =============== S U B R O U T I N E =======================================


SoundOptions_DrawSelected:
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		moveq	#0,d4
		lea	(SoundOptions_Lines).l,a2
		move.b	(a2,d0.w),d4

; d3 = palette to add. d4 = nametable line.
SoundOptions_DrawRow:
		move.w	d4,d0
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_LabelCol*2,d0
		lea	(RAM_start).l,a1
		lea	(a1,d0.w),a1
		move.w	d4,d0
		lsl.w	#7,d0
		addi.w	#SoundOpt_LabelCol*2,d0
		addi.w	#VRAM_Plane_A_Name_Table,d0
		lsl.l	#2,d0
		lsr.w	#2,d0
		ori.w	#vdpComm($0000,VRAM,WRITE)>>16,d0
		swap	d0
		move.l	d0,(VDP_control_port).l
		lea	(VDP_data_port).l,a6
		moveq	#SoundOpt_RowWidth-1,d2

.cell:
		move.w	(a1)+,d0
		add.w	d3,d0
		move.w	d0,(a6)
		dbf	d2,.cell
		rts
; End of function SoundOptions_DrawRow

; ---------------------------------------------------------------------------
SoundOptions_Lines:
		dc.b	8,10,12,14,16,18,20
		even
SoundOptions_Text:
		levselstr "DRUM KIT"
		levselstr "SPINDASH"
		levselstr "Z80 No Attack"
		levselstr "Delay First Frame"
		levselstr "ENABLE FM6"
		levselstr "SOUND TEST"
		levselstr "BACK"
	save
	codepage LEVELSELECT
; The level select font has no slash and no plus.
DrumKit_Names:
		dc.b "S3K"
		dc.b "S2 "
		dc.b "S1P"
Charge_Names:
		dc.b "S3 "
		dc.b "S2 "
OnOff_Names:
		dc.b "OFF"
		dc.b "ON "
SoundOpt_Star:
		dc.b "*"
	restore
	even
