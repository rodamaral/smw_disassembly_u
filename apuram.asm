arch spc700

ORG $0000

; === $0000 ===
; New input values sampled from SPC I/O ports $F4-$F7
SpcInEdge0_00: skip 1
SpcInEdge1_01: skip 1
SpcInEdge2_02: skip 1
SpcInEdge3_03: skip 1

; === $0004 ===
; Output values sent to SPC I/O ports $F4-$F7
SpcOutBuf0_04: skip 1
SpcOutBuf1_05: skip 1
SpcOutBuf2_06: skip 1
SpcOutBuf3_07: skip 1

; === $0008 ===
; Most recent input values sampled from SPC I/O ports $F4-$F7
SpcInBuf_08: skip 4

skip 1
Port3Delay_0D: skip 1

skip 8
PitchValue_16: skip 2
Sfx1DF9Ptr_18: skip 2
Port3Ptr_1A: skip 2
skip 1
ChannelsMuted_1D: skip 1
skip 18
VoPhrasePtr_30: skip 16
BlockPtr_40: skip 2
MusicLoopCounter_42: skip 1
MasterTranspose_43: skip 1
SpcTimer_44: skip 2
CurrentChannel2_46: skip 1
skip 1
CurrentChannel_48: skip 1
TemporalFraction_49: skip 1
skip 6
MasterTempo_50: skip 2
TempoSetTimer_52: skip 1
TempoSetVal_53: skip 1
skip 3
MasterVolume_57: skip 1
VolFadeTimer_58: skip 1
VolFadeVal_59: skip 1
skip 7
EchoVolLeft_61: skip 2
EchoVolRight_63: skip 2
skip 11
VoTimers_70: skip 16
VoPanFade_80: skip 16
VoPitchSlide_90: skip 16
VoVibrato_A0: skip 16
skip 1
Tremolo_B1: skip 15
VoInstrument_C0: skip 16
skip 32

; === $00F0 ===
; SPC700 hardware registers
HwSpcTest_00F0: skip 1
HwSpcControl_00F1: skip 1
HwDspAddress_00F2: skip 1
HwDspData_00F3: skip 1
HwSnesPort0_00F4: skip 1
HwSnesPort1_00F5: skip 1
HwSnesPort2_00F6: skip 1
HwSnesPort3_00F7: skip 1

; === $00F8 ===
; regular ARAM bytes
HwAux0_00F8: skip 1
HwAux1_00F9: skip 1

; === $00FA ===
; Timer target values
HwTimerTarget0_00FA: skip 1
HwTimerTarget1_00FB: skip 1
HwTimerTarget2_00FC: skip 1

; === $00FD ===
; Readable timer counters
HwTimerCounter0_00FD: skip 1
HwTimerCounter1_00FE: skip 1
HwTimerCounter2_00FF: skip 1

NoteLength_0100: skip 16
skip 626
PauseTimer_0382: skip 1 ; TODO
skip 1
Port3PauseTimer_0384: skip 1 ; TODO
skip 3
SpcPauseState_0388: skip 1
skip 373
HotResetA5_04FE: skip 1
HotReset5A_04FF: skip 1

arch 65816
