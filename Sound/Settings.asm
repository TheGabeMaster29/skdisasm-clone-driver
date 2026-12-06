; ========SONIC 1 GIT EQUATES========

; ---FLAGS---
SMPS_RingSFXBehaviour		= 1
;	| If 1, SndID_Ring alternates between the left and right speakers.
;
SMPS_GloopSFXBehaviour		= 0
;	| If 1, SndID_Gloop only plays on every other call.
;
SMPS_PushSFXBehaviour		= 0
;	| If 1, sfx_push plays similarly to a continuous SFX.
;
SMPS_EnableSpecSFX		= 0
;	| If 1, include the Special SFX system. Used by S1's waterfall SFX
;
SMPS_EnableSpinDashSFX		= 1
;	| If 1, include the spin dash charge SFX pitch system
;
SMPS_SpindashCharge_S2		= 0
;	| Clone Driver / Sonic 2 charge. Each queue of the charge sound raises
;	| the pitch, up to $C, and a 60-frame timer lets the next one start over
;	| if the button is left alone. Restarting mutes the FM channel (total
;	| level, then key off) before the new attack. The track is the G5-to-G6 rev.
;
SMPS_SpindashCharge_S3		= 1
;	| Retail Sonic 3 / S&K charge. The same sound id always restarts, and it
;	| ignores SFX priority. A mash keys the current note off and leaves total
;	| level alone, then waits one frame before the new attack. That gap is the
;	| release of whatever was still ringing, including a fade already under
;	| way. The rev counter is
;	| applied by the track: another charge does not clear it. Letting go plays
;	| sfx_Dash, which clears it immediately; the track also clears it when the
;	| fade ends, and any other non-continuous SFX clears it. It stops climbing
;	| once the transpose is $10. The track is the short C5 stab.
;
SMPS_SpindashChargeMode		= SMPS_SpindashCharge_S3
;	| Charge behaviour copied into v_spindash_charge_mode when the DAC driver
;	| loads. Sonic & Knuckles starts on S3: that is the retail charge. The
;	| G5-to-G6 rev is the Clone Driver stand-in (SMPS_SpindashCharge_S2).
;	| An in-game toggle writes SMPS_SpindashCharge_S2 or _S3 to
;	| v_spindash_charge_mode after the load. Both tracks are in the ROM, and
;	| the next charge uses the stored byte. Write it again after every driver
;	| load, because the load copies this equate back over the byte.
;
SMPS_EnableContSFX		= 1
;	| If 1, include S3K's continuous SFX system
;
SMPS_First_ContSFX		= sfx_SlideSkidLoud
;	| Set this to the sound ID of your first continuous SFX. This ID must be a higher number than any of your normal SFXes
;	| (Default value is S&K's)
;
SMPS_IdlingSegaSound		= 0
;	| If 1, the Sega sound makes the 68k idle. Needed for stock Sonic 1
;
SMPS_EnableUniversalVoiceBank	= 1
;	| If 1, include the Universal Voice Bank, used by S3 and S&K
;
SMPS_EnablePlaySoundLocal	= 0
;	| If 1, SMPS_PlaySoundLocal is included
;
SMPS_EnableModulationEnvelopes	= 1
;	| If 1, modulation envelope support is included
;
SMPS_IsOn32X			= 0
;	| If 1, DAC driver is made compatible with the 32X
;
SMPS_EnablePWM			= 0
;	| If 1, support for four PWM tracks is added
;
SMPS_Asserts			= 0
;	| If 1, some debugging logic is enabled to catch broken behaviour in songs and sounds.
;
SMPS_SoundTest			= 0
;	| If 1, some some extra logic for my 'sound test' homebrew is enabled.
;
SMPS_Z80NoAttack		= 1
;	| Default copied into v_smps_no_attack when the driver loads. The sound
;	| options menu can change that byte afterwards. Settings.asm keeps this
;	| compile-time default.
;	| If 1, smpsNoAttack matches SMPS Z80 (Sonic 3 / S&K): the flag keeps the
;	| channel from keying on. A tie after silence stays silent, which is why
;	| the drowning theme's FM3 plays almost nothing, and why an FM note held
;	| with smpsNoAttack does not restart after an SFX releases the channel.
;	| If 0, smpsNoAttack matches SMPS 68k (Sonic 1 / 2) and keys the note on.
;
SMPS_DelayFirstFrame		= 1
;	| Default copied into v_smps_delay_frame when the driver loads.
;	| If 1, restore the older tempo timing. The tempo counter starts at the
;	| song's tempo, and the tempo check runs before the notes. When the tempo
;	| is $80 or higher, the first note is held for one extra frame. If 0, the
;	| counter starts at 0 and the check runs after the notes, so the first
;	| note starts immediately.
;
SMPS_EnableFM6			= 0
;	| Default copied into v_smps_enable_fm6 when the driver loads.
;	| If 1, a song may play the FM6 channel, which takes the YM2612 channel
;	| away from DAC. If 0, FM6 is not used, matching Sonic 3's original
;	| driver: a header that lists an FM6 track is skipped and DAC stays on.
;
SMPS_SoundOptionsMenu		= 1
;	| If 1, Sonic 3 & Knuckles includes the Sound Options menu. The S3
;	| title always has a SOUND line. Sound Test under it stays behind the
;	| level select cheat. Level select grows a
;	| SOUND OPTIONS row, and that screen can change the drum kit, the
;	| spindash charge, and the three switches above. Those choices are
;	| loaded and saved in the unused SRAM tail. DAC_KitCycle.asm then
;	| replaces the next drum hit. If 0, none of that is built.
;	| DAC_Remap.asm is the only drum map, so an edit there is what plays,
;	| and the switches stay at the defaults above. Sonic 3 Alone does not
;	| read this flag: s3.asm leaves the menu out and does not apply the
;	| kit cycle.

; Level select drum-kit cycle. 0 is retail Sonic 3 / S&K.
; The two S3D-only drums are part of that kit. S12 is S1 plus S2 extras.
; Later kits need their sample banks below switched on.
DACKit_S3K			= 0
DACKit_S12			= 1
DACKit_S1P			= 2
DACKit__Last			= 2

SMPS_S1DACSamples		= 1
SMPS_S2DACSamples		= 1
SMPS_S3DACSamples		= 1
SMPS_SKDACSamples		= 1
SMPS_S3DDACSamples		= 1
SMPS_SCDACSamples		= 0

SMPS_S1PSGEnvelopes		= 0
SMPS_S2PSGEnvelopes		= 0
SMPS_S3PSGEnvelopes		= 1
SMPS_SKPSGEnvelopes		= 1
SMPS_S3DPSGEnvelopes		= 0
SMPS_KCPSGEnvelopes		= 0

; ---DISASM-DEPENDANT VARIABLES AND FUNCTIONS---
SoundDriverLoad			= SMPS_LoadDACDriver

PlayMusic			= SMPS_QueueSound1
Play_Music			= SMPS_QueueSound1
PlaySound			= SMPS_QueueSound1
Play_Sound			= SMPS_QueueSound1
PlaySFX				= SMPS_QueueSound2
Play_SFX			= SMPS_QueueSound2
PlaySound_Special		= SMPS_QueueSound2
Play_Sound_2			= SMPS_QueueSound2
PlaySound_Unused		= SMPS_QueueSound3
Play_Sample			= SMPS_PlayDACSample

mus_FadeOut			= mus_Fade
mus_StopSFX			= sfx_Stop

Clone_Driver_RAM		= (-(Snd_driver_RAM&$80000000)<<1)|Snd_driver_RAM

; ---SOUND ID BOUNDARIES---
MusID__First			= mus__First
;	| ID of your first song
;
MusID__End			= mus__Last+1
;	| ID of your last song+1
;
SndID__First			= sfx__First
;	| ID of your first SFX
;
SndID__End			= sfx__Last+1
;	| ID of your last SFX+1
;
FlgID__First			= flg__First
;	| ID of your first command
;
FlgID__End			= flg__Last+1
;	| ID of your last command+1
;

; ---MUSIC CONSTANTS---
MusID_ExtraLife			= mus_ExtraLife
;	| ID of your Extra Life jingle
;

; ---SFX CONSTANTS---
SndID_Ring			= sfx_RingRight
;	| ID of your ring SFX
;
SndID_RingLeft			= sfx_RingLeft
;	| ID of your alternate ring SFX
;
SndID_SpindashRev		= sfx_Spindash
;	| Set this to the ID of your Spin Dash SFX (if you have one). Use with EnableSpinDashSFX
;
