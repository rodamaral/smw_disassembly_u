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

Port2Delay_0C: skip 1
Port3Delay_0D: skip 3

ARAM_10: skip 1
ARAM_11: skip 1
ARAM_12: skip 1
ARAM_13: skip 1
ARAM_14: skip 1
ARAM_15: skip 1

PitchValue_16: skip 2
Port0Ptr_18: skip 2
Port3Ptr_1A: skip 2
skip 1
ChannelsMuted_1D: skip 1
skip 16 ; seems unused
ARAM_2E: skip 1
ARAM_2F: skip 1
VoPhrasePtr_30: skip 16
BlockPtr_40: skip 2 ; done
MusicLoopCounter_42: skip 1 ;done
MasterTranspose_43: skip 1 ;done
SpcTimer_44: skip 2 ;done
CurrentChannel2_46: skip 1 ;done
ARAM_47: skip 1
CurrentChannel_48: skip 1 ;done
MusicSchedulerTimer_49: skip 1
skip 6
MasterTempoLow_50: skip 1 ;done
MasterTempoHigh_51: skip 1 ;done
TempoSetTimer_52: skip 1 ;done
TempoSetVal_53: skip 1 ;done
ARAM_54: skip 1
skip 1 ; unused
ARAM_56: skip 1
MasterVolume_57: skip 1 ;done
VolFadeTimer_58: skip 1 ;done
VolFadeVal_59: skip 1 ;done
ARAM_5A: skip 1
skip 1
ARAM_5C: skip 1
skip 3 ; unused
ARAM_60: skip 1
EchoVolLeft_61: skip 1 ;done
EchoVolLeftHigh_62: skip 1 ;done
EchoVolRight_63: skip 1 ;done
EchoVolRightHigh_64: skip 1 ;done
ARAM_65: skip 1
skip 1
ARAM_67: skip 1
skip 1
ARAM_69: skip 1
ARAM_6A: skip 1
skip 5
VoTimers_70: skip 16 ;done
VoPanFade_80: skip 16 ; done
VoPitchSlide_90: skip 16 ;done
VoVibrato_A0: skip 16 ;done
ARAM_B0: skip 1
Tremolo_B1: skip 15 ;done
VoInstrument_C0: skip 16 ;done
skip 32 ; unused

; === $00F0 ===
; SPC700 hardware registers
HwSpcTest_00F0: skip 1 ; done
HwSpcControl_00F1: skip 1 ; done
HwDspAddress_00F2: skip 1 ; done
HwDspData_00F3: skip 1 ; done
HwSnesPort0_00F4: skip 1 ; done
HwSnesPort1_00F5: skip 1 ; done
HwSnesPort2_00F6: skip 1 ; done
HwSnesPort3_00F7: skip 1 ; done

; === $00F8 ===
; regular ARAM bytes
HwAux0_00F8: skip 1 ; done
HwAux1_00F9: skip 1 ; done

; === $00FA ===
; Timer target values
HwTimerTarget0_00FA: skip 1 ; done
HwTimerTarget1_00FB: skip 1 ; done
HwTimerTarget2_00FC: skip 1 ; done

; === $00FD ===
; Readable timer counters
HwTimerCounter0_00FD: skip 1 ; done
HwTimerCounter1_00FE: skip 1 ; done
HwTimerCounter2_00FF: skip 1 ; done

NoteLength_0100: skip 16
ARAM_0110: skip 16
skip 240
ARAM_0200: skip 16
ARAM_0210: skip 16
skip 32
ARAM_0240: skip 16
ARAM_0250: skip 16
ARAM_0260: skip 16
skip 16
ARAM_0280: skip 16
ARAM_0290: skip 16
ARAM_02A0: skip 16
ARAM_02B0: skip 16
ARAM_02C0: skip 16
ARAM_02D0: skip 16
skip 15
ARAM_02FF: skip 1
ARAM_0300: skip 16
skip 16
ARAM_0320: skip 16
ARAM_0330: skip 16
ARAM_0340: skip 16
ARAM_0350: skip 16
ARAM_0360: skip 16
ARAM_0370: skip 16
ARAM_0380: skip 1
ARAM_0381: skip 1
PauseTimer_0382: skip 1 ; TODO
ARAM_0383: skip 1
Port3PauseTimer_0384: skip 1 ; TODO
ARAM_0385: skip 1
EnableYoshiDrums_0386: skip 1 ; TODO
ARAM_0387: skip 1
SpcPauseState_0388: skip 1
ARAM_0389: skip 1
skip 69
ARAM_03E0: skip 16
ARAM_03F0: skip 16
skip 254
HotResetA5_04FE: skip 1
HotReset5A_04FF: skip 1

ORG $135E

ARAM_135E: skip 1
ARAM_135F: skip 1
ARAM_1360: skip 1

ORG $5570

ARAM_5570: skip 1

ORG $5619

ARAM_5619: skip 1
ARAM_561A: skip 1

ORG $5681

ARAM_5681: skip 1
ARAM_5682: skip 1

arch 65816
