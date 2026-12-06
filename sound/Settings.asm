; ========SONIC 1 GIT EQUATES========

; ---FLAGS---
SMPS_RingSFXBehaviour	= 1
;	| If 1, SndID_Ring alternates between the left and right speakers.
;
SMPS_GloopSFXBehaviour	= 1
;	| If 1, SndID_Gloop only plays on every other call.
;
SMPS_PushSFXBehaviour	= 0
;	| If 1, sfx_push plays similarly to a continuous SFX.
;
SMPS_EnableSpecSFX	= 0
;	| If 1, include the Special SFX system. Used by S1's waterfall SFX
;
SMPS_EnableSpinDashSFX	= 1
;	| If 1, include the spin dash charge SFX pitch system
;
SMPS_SpindashCharge_S2	= 0
;	| Clone Driver / Sonic 2 charge. Each queue of the charge sound raises
;	| the pitch, up to $C, and a 60-frame timer lets the next one start over
;	| if the button is left alone. The track is the G5-to-G6 rev. This is
;	| the retail Sonic 2 charge, and the default here.
;
SMPS_SpindashCharge_S3	= 1
;	| Retail Sonic 3 / S&K charge. The same sound id always restarts, and it
;	| ignores SFX priority, so a mash keys the current note off and attacks
;	| again. The rev counter is applied by the track: another charge does not
;	| clear it, it clears when the track plays out or when any other
;	| non-continuous SFX starts, and it stops once the transpose is $10.
;	| The track is the short C5 stab.
;
SMPS_SpindashChargeMode	= SMPS_SpindashCharge_S2
;	| Charge behaviour copied into v_spindash_charge_mode when the DAC driver
;	| loads. Sonic 2 stays on the Clone / S2 charge.
;	| An in-game toggle writes SMPS_SpindashCharge_S2 or _S3 to
;	| v_spindash_charge_mode after the load. Both tracks are in the ROM, and
;	| the next charge uses the stored byte. Write it again after every driver
;	| load, because the load copies this equate back over the byte.
;
SMPS_EnableContSFX	= 0
;	| If 1, include S3K's continuous SFX system
;
SMPS_First_ContSFX	= $BC
;	| Set this to the sound ID of your first continuous SFX. This ID must be a higher number than any of your normal SFXes
;	| (Default value is S&K's)
;
SMPS_IdlingSegaSound	= 0
;	| If 1, the Sega sound makes the 68k idle. Needed for stock Sonic 1
;
SMPS_EnableUniversalVoiceBank	= 0
;	| If 1, include the Universal Voice Bank, used by S3 and S&K
;
SMPS_EnablePlaySoundLocal	= 1
;	| If 1, SMPS_PlaySoundLocal is included
;
SMPS_EnableModulationEnvelopes	= 0
;	| If 1, modulation envelope support is included
;
SMPS_IsOn32X	= 0
;	| If 1, DAC driver is made compatible with the 32X
;
SMPS_EnablePWM	= 0
;	| If 1, support for four PWM tracks is added
;
SMPS_Asserts	= 0
;	| If 1, some debugging logic is enabled to catch broken behaviour in songs and sounds.
;
SMPS_SoundTest	= 0
;	| If 1, some some extra logic for my 'sound test' homebrew is enabled.
;
SMPS_Z80NoAttack	= 0
;	| If 1, smpsNoAttack matches SMPS Z80 (Sonic 3 / S&K): a tie does not key
;	| the channel on, so a tie after silence stays silent. If 0, smpsNoAttack
;	| matches SMPS 68k (Sonic 1 / 2) and keys the note on. Sonic 2 stays at 0.
;
SMPS_DelayFirstFrame	= 1
;	| If 1, the tempo counter starts at the song's tempo and the tempo check
;	| runs before the notes. When the tempo is $80 or higher, the first note
;	| is held for one extra frame. If 0, the counter starts at 0 and the check
;	| runs after the notes, so the first note starts immediately.
;
SMPS_EnableFM6		= 1
;	| If 1, a song may play the FM6 channel, which takes the YM2612 channel
;	| away from DAC. If 0, FM6 is not used: a header that lists an FM6 track
;	| is skipped and DAC stays on.

SMPS_S1DACSamples		= 0
SMPS_S2DACSamples		= 1
SMPS_S3DACSamples		= 0
SMPS_SKDACSamples		= 0
SMPS_S3DDACSamples	= 0
SMPS_SCDACSamples		= 0

SMPS_S1PSGEnvelopes	= 0
SMPS_S2PSGEnvelopes	= 1
SMPS_S3PSGEnvelopes	= 0
SMPS_SKPSGEnvelopes	= 0
SMPS_S3DPSGEnvelopes	= 0
SMPS_KCPSGEnvelopes	= 0

; ---DISASM-DEPENDANT VARIABLES AND FUNCTIONS---
SoundDriverLoad		= SMPS_LoadDACDriver
DACDriverLoad		= SMPS_LoadDACDriver
JmpTo_SoundDriverLoad	= SMPS_LoadDACDriver

PlayMusic			= SMPS_QueueSound1
    if SMPS_EnablePlaySoundLocal
PlaySoundLocal		= SMPS_QueueSound2Local
    endif
PlaySound			= SMPS_QueueSound2
PlaySound2			= SMPS_QueueSound2
PlaySoundStereo		= SMPS_QueueSound2
Play_Sample			= SMPS_PlayDACSample

mus_FadeOut			= MusID_FadeOut
mus_StopSFX			= MusID_StopSFX

Clone_Driver_RAM	= (-(Snd_driver_RAM&$80000000)<<1)|Snd_driver_RAM
