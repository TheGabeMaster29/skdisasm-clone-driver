Map_TitleScreenText_:
		dc.w word_4CA4-Map_TitleScreenText_
		dc.w word_4CD0-Map_TitleScreenText_
		dc.w word_4CFC-Map_TitleScreenText_
		dc.w word_4D16-Map_TitleScreenText_
	if SoundOptionsMenu_Enable
		dc.w Map_Title_Sound-Map_TitleScreenText_
		dc.w Map_Title_SoundOnly-Map_TitleScreenText_
	endif
word_4CA4:	dc.w 7
		dc.b    0,  $C, $20,   0,   0,   0
		dc.b    0,  $C, $20,   4,   0, $20
		dc.b    0,  $C, $20,   8,   0, $40
		dc.b  $10,  $C,   0,  $C,   0,   0
		dc.b  $10,  $C,   0, $10,   0, $20
		dc.b  $10,  $C,   0, $14,   0, $40
		dc.b    0,   4, $20, $24, $FF, $EC
word_4CD0:	dc.w 7
		dc.b    0,  $C,   0,   0,   0,   0
		dc.b    0,  $C,   0,   4,   0, $20
		dc.b    0,  $C,   0,   8,   0, $40
		dc.b  $10,  $C, $20,  $C,   0,   0
		dc.b  $10,  $C, $20, $10,   0, $20
		dc.b  $10,  $C, $20, $14,   0, $40
		dc.b  $10,   4, $20, $24, $FF, $EC
	if SoundOptionsMenu_Enable
; Latter half of the title menu. SOUND sits above SOUND TEST.
; Highlighted row uses palette bit $20. The arrow sits on that row.
word_4CFC:	dc.w 6
		dc.b    0,  $C, $20, $18,   0,   0
		dc.b    0,   4, $20, $1C,   0, $20
		dc.b    0,   4, $20, $24, $FF, $EC
		dc.b  $10,  $C,   0, $18,   0,   0
		dc.b  $10,  $C,   0, $1C,   0, $20
		dc.b  $10,  $C,   0, $20,   0, $40
	else
; Sound Test, one row. Used when the menu is off, and by Sonic 3 Alone.
word_4CFC:	dc.w 4
		dc.b    8,  $C, $20, $18,   0,   0
		dc.b    8,  $C, $20, $1C,   0, $20
		dc.b    8,  $C, $20, $20,   0, $40
		dc.b    8,   4, $20, $24, $FF, $EC
	endif
word_4D16:	dc.w 3
		dc.b    0,   0,   0, $26,   0,   0
		dc.b    0,  $C,   0, $27,   0, $10
		dc.b    0,  $C,   0, $2B,   0, $38
	if SoundOptionsMenu_Enable
; Same pair, with SOUND TEST highlighted and SOUND left plain.
Map_Title_Sound:	dc.w 6
		dc.b    0,  $C,   0, $18,   0,   0
		dc.b    0,   4,   0, $1C,   0, $20
		dc.b  $10,  $C, $20, $18,   0,   0
		dc.b  $10,  $C, $20, $1C,   0, $20
		dc.b  $10,  $C, $20, $20,   0, $40
		dc.b  $10,   4, $20, $24, $FF, $EC
; SOUND by itself, in the same slot it uses above Sound Test.
; Shown when the level select cheat is off, so Sound Test stays hidden.
Map_Title_SoundOnly:	dc.w 3
		dc.b    0,  $C, $20, $18,   0,   0
		dc.b    0,   4, $20, $1C,   0, $20
		dc.b    0,   4, $20, $24, $FF, $EC
	endif
