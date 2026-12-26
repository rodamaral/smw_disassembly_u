ORG $038000

rex_sfx_038000:
    db !SFXEnemyStomp1_13
    db !SFXEnemyStomp2_14
    db !SFXEnemyStomp3_15
    db !SFXEnemyStomp4_16
    db !SFXEnemyStomp5_17
    db !SFXEnemyStomp6_18
    db !SFXEnemyStomp7_19

DATA_038007:
    db $F0,$F8,$FC,$00,$04,$08,$10

DATA_03800E:
    db $A0,$D0,$C0,$D0

football_038012:
    JSL generic_spr_gfx_rt_2_0190B2         ;$038012 |
    LDA.b SpriteLock_9D                     ;$038016 |
    BNE return_038086                       ;$038018 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03801A |
    JSL sprite_vs_sprite_or_mario_01803A    ;$03801D |
    LDA.w SpriteStun_1540,X                 ;$038021 |
    BEQ CODE_03802D                         ;$038024 |
    DEC A                                   ;$038026 |
    BNE CODE_038031                         ;$038027 |
    JSL kick_sfx_smoke_effect_01AB6F        ;$038029 |
CODE_03802D:
    JSL update_sprite_pos_01802A            ;$03802D |
CODE_038031:
    LDA.w SpriteBlocked_1588,X              ;$038031 |
    AND.b #$03                              ;$038034 |
    BEQ CODE_03803F                         ;$038036 |
    LDA.b SpriteXSpeed_B6,X                 ;$038038 |
    EOR.b #$FF                              ;$03803A |
    INC A                                   ;$03803C |
    STA.b SpriteXSpeed_B6,X                 ;$03803D |
CODE_03803F:
    LDA.w SpriteBlocked_1588,X              ;$03803F |
    AND.b #$08                              ;$038042 |
    BEQ CODE_038048                         ;$038044 |
    STZ.b SpriteYSpeed_AA,X                 ;$038046 |
CODE_038048:
    LDA.w SpriteBlocked_1588,X              ;$038048 |
    AND.b #$04                              ;$03804B |
    BEQ return_038086                       ;$03804D |
    LDA.w SpriteStun_1540,X                 ;$03804F |
    BNE return_038086                       ;$038052 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$038054 |
    EOR.b #$40                              ;$038057 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$038059 |
    JSL get_RNG_01ACF7                      ;$03805C |
    AND.b #$03                              ;$038060 |
    TAY                                     ;$038062 |
    LDA.w DATA_03800E,Y                     ;$038063 |
    STA.b SpriteYSpeed_AA,X                 ;$038066 |
    LDY.w SpriteSlope_15B8,X                ;$038068 |
    INY                                     ;$03806B |
    INY                                     ;$03806C |
    INY                                     ;$03806D |
    LDA.w DATA_038007,Y                     ;$03806E |
    CLC                                     ;$038071 |
    ADC.b SpriteXSpeed_B6,X                 ;$038072 |
    BPL CODE_03807E                         ;$038074 |
    CMP.b #$E0                              ;$038076 |
    BCS CODE_038084                         ;$038078 |
    LDA.b #$E0                              ;$03807A |
    BRA CODE_038084                         ;$03807C |

CODE_03807E:
    CMP.b #$20                              ;$03807E |
    BCC CODE_038084                         ;$038080 |
    LDA.b #$20                              ;$038082 |
CODE_038084:
    STA.b SpriteXSpeed_B6,X                 ;$038084 |
return_038086:
    RTS                                     ;$038086 |

big_boo_boss_038087:
    JSL CODE_038398                         ;$038087 |
    JSL draw_boo_038239                     ;$03808B |
    LDA.w SpriteStatus_14C8,X               ;$03808F |
    BNE .CODE_0380A2                        ;$038092 |\ only possible after status 02 erased this slot
    INC.w CutsceneID_13C6                   ;$038094 ||
    LDA.b #$FF                              ;$038097 ||
    STA.w EndLevelTimer_1493                ;$038099 ||
    LDA.b #!MusicBossClear_0B               ;$03809C ||
    STA.w SPCIO2_1DFB                       ;$03809E ||
    RTS                                     ;$0380A1 |/

.CODE_0380A2:
    CMP.b #!StatusNormal_08                 ;$0380A2 |
    BNE return_0380D4                       ;$0380A4 |
    LDA.b SpriteLock_9D                     ;$0380A6 |
    BNE return_0380D4                       ;$0380A8 |
    LDA.b SpritePhase_C2,X                  ;$0380AA |
    JSL execute_pointer_0086DF              ;$0380AC |

.BooBossPtrs:
    dw CODE_0380BE                          ;$0380B | 0 stopped before fading in
    dw CODE_0380D5                          ;$0380B | 1 fading in
    dw CODE_038119                          ;$0380B | 2 floating around (visible)
    dw CODE_03818B                          ;$0380B | 3 hurt
    dw CODE_0381BC                          ;$0380B | 4 fading out
    dw CODE_038106                          ;$0380B | 5 floating around (invisible)
    dw CODE_0381D3                          ;$0380B | 6 dying

CODE_0380BE:
    LDA.b #$03                              ;$0380BE |
    STA.w SpriteAnimation_1602,X            ;$0380C0 |
    INC.w SpriteAnimationTimer_1570,X       ;$0380C3 |
    LDA.w SpriteAnimationTimer_1570,X       ;$0380C6 |
    CMP.b #$90                              ;$0380C9 |
    BNE return_0380D4                       ;$0380CB |
    LDA.b #$08                              ;$0380CD |
    STA.w SpriteStun_1540,X                 ;$0380CF |
    INC.b SpritePhase_C2,X                  ;$0380D2 |
return_0380D4:
    RTS                                     ;$0380D4 |

CODE_0380D5:
    LDA.w SpriteStun_1540,X                 ;$0380D5 |
    BNE return_0380F9                       ;$0380D8 |
    LDA.b #$08                              ;$0380DA |
    STA.w SpriteStun_1540,X                 ;$0380DC |
    INC.w BooTransparency_190B              ;$0380DF |
    LDA.w BooTransparency_190B              ;$0380E2 |
    CMP.b #$02                              ;$0380E5 |
    BNE CODE_0380EE                         ;$0380E7 |
    LDY.b #!SFXMagikoopaMagic_10            ;$0380E9 |
    STY.w SPCIO0_1DF9                       ;$0380EB |
CODE_0380EE:
    CMP.b #$07                              ;$0380EE |
    BNE return_0380F9                       ;$0380F0 |
    INC.b SpritePhase_C2,X                  ;$0380F2 |
    LDA.b #$40                              ;$0380F4 |
    STA.w SpriteStun_1540,X                 ;$0380F6 |
return_0380F9:
    RTS                                     ;$0380F9 |

DATA_0380FA:
    db $FF,$01

DATA_0380FC:
    db $F0,$10

DATA_0380FE:
    db $0C,$F4

DATA_038100:
    db $01,$FF

DATA_038102:
    db $01,$02,$02,$01

CODE_038106:
    LDA.w SpriteStun_1540,X                 ;$038106 |
    BNE CODE_038112                         ;$038109 |
    STZ.b SpritePhase_C2,X                  ;$03810B |
    LDA.b #$40                              ;$03810D |
    STA.w SpriteAnimationTimer_1570,X       ;$03810F |
CODE_038112:
    LDA.b #$03                              ;$038112 |
    STA.w SpriteAnimation_1602,X            ;$038114 |
    BRA CODE_03811F                         ;$038117 |

CODE_038119:
    STZ.w SpriteAnimation_1602,X            ;$038119 |
    JSR CODE_0381E4                         ;$03811C |
CODE_03811F:
    LDA.w SpriteTurnTimer_15AC,X            ;$03811F |
    BNE CODE_038132                         ;$038122 |
    JSR sub_horz_pos_bnk_3_03B817           ;$038124 |
    TYA                                     ;$038127 |
    CMP.w SpriteDir_157C,X                  ;$038128 |
    BEQ CODE_03814A                         ;$03812B |
    LDA.b #$1F                              ;$03812D |
    STA.w SpriteTurnTimer_15AC,X            ;$03812F |
CODE_038132:
    CMP.b #$10                              ;$038132 |
    BNE CODE_038140                         ;$038134 |
    PHA                                     ;$038136 |
    LDA.w SpriteDir_157C,X                  ;$038137 |
    EOR.b #$01                              ;$03813A |
    STA.w SpriteDir_157C,X                  ;$03813C |
    PLA                                     ;$03813F |
CODE_038140:
    LSR                                     ;$038140 |
    LSR                                     ;$038141 |
    LSR                                     ;$038142 |
    TAY                                     ;$038143 |
    LDA.w DATA_038102,Y                     ;$038144 |
    STA.w SpriteAnimation_1602,X            ;$038147 |
CODE_03814A:
    LDA.b Frame_14                          ;$03814A |
    AND.b #$07                              ;$03814C |
    BNE CODE_038166                         ;$03814E |
    LDA.w Sprite_151C,X                     ;$038150 |
    AND.b #$01                              ;$038153 |
    TAY                                     ;$038155 |
    LDA.b SpriteXSpeed_B6,X                 ;$038156 |
    CLC                                     ;$038158 |
    ADC.w DATA_0380FA,Y                     ;$038159 |
    STA.b SpriteXSpeed_B6,X                 ;$03815C |
    CMP.w DATA_0380FC,Y                     ;$03815E |
    BNE CODE_038166                         ;$038161 |
    INC.w Sprite_151C,X                     ;$038163 |
CODE_038166:
    LDA.b Frame_14                          ;$038166 |
    AND.b #$07                              ;$038168 |
    BNE CODE_038182                         ;$03816A |
    LDA.w Sprite_1528,X                     ;$03816C |
    AND.b #$01                              ;$03816F |
    TAY                                     ;$038171 |
    LDA.b SpriteYSpeed_AA,X                 ;$038172 |
    CLC                                     ;$038174 |
    ADC.w DATA_038100,Y                     ;$038175 |
    STA.b SpriteYSpeed_AA,X                 ;$038178 |
    CMP.w DATA_0380FE,Y                     ;$03817A |
    BNE CODE_038182                         ;$03817D |
    INC.w Sprite_1528,X                     ;$03817F |
CODE_038182:
    JSL update_x_no_gravity_018022          ;$038182 |
    JSL update_y_no_gravity_01801A          ;$038186 |
    RTS                                     ;$03818A |

CODE_03818B:
    LDA.w SpriteStun_1540,X                 ;$03818B |
    BNE CODE_0381AE                         ;$03818E |
    INC.b SpritePhase_C2,X                  ;$038190 |
    LDA.b #$08                              ;$038192 |
    STA.w SpriteStun_1540,X                 ;$038194 |
    JSL load_sprite_tables_07F78B           ;$038197 |
    INC.w Sprite_1534,X                     ;$03819B |
    LDA.w Sprite_1534,X                     ;$03819E |
    CMP.b #$03                              ;$0381A1 |
    BNE return_0381AD                       ;$0381A3 |
    LDA.b #$06                              ;$0381A5 |
    STA.b SpritePhase_C2,X                  ;$0381A7 |
    JSL kill_most_sprites_03A6C8            ;$0381A9 |
return_0381AD:
    RTS                                     ;$0381AD |

CODE_0381AE:
    AND.b #$0E                              ;$0381AE |
    EOR.w SpriteYXPPCCCT_15F6,X             ;$0381B0 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$0381B3 |
    LDA.b #$03                              ;$0381B6 |
    STA.w SpriteAnimation_1602,X            ;$0381B8 |
    RTS                                     ;$0381BB |

CODE_0381BC:
    LDA.w SpriteStun_1540,X                 ;$0381BC |
    BNE return_0381D2                       ;$0381BF |
    LDA.b #$08                              ;$0381C1 |
    STA.w SpriteStun_1540,X                 ;$0381C3 |
    DEC.w BooTransparency_190B              ;$0381C6 |
    BNE return_0381D2                       ;$0381C9 |
    INC.b SpritePhase_C2,X                  ;$0381CB |
    LDA.b #$C0                              ;$0381CD |
    STA.w SpriteStun_1540,X                 ;$0381CF |
return_0381D2:
    RTS                                     ;$0381D2 |

CODE_0381D3:
    LDA.b #!StatusFall_02                   ;$0381D3 |
    STA.w SpriteStatus_14C8,X               ;$0381D5 |
    STZ.b SpriteXSpeed_B6,X                 ;$0381D8 |
    LDA.b #$D0                              ;$0381DA |
    STA.b SpriteYSpeed_AA,X                 ;$0381DC |
    LDA.b #!SFXLemmyWendyFall_23            ;$0381DE |
    STA.w SPCIO0_1DF9                       ;$0381E0 |
    RTS                                     ;$0381E3 |

CODE_0381E4:
    LDY.b #$0B                              ;$0381E4 |
CODE_0381E6:
    LDA.w SpriteStatus_14C8,Y               ;$0381E6 |
    CMP.b #!StatusCarryable_09              ;$0381E9 |
    BEQ CODE_0381F5                         ;$0381EB |
    CMP.b #$0A                              ;$0381ED |
    BEQ CODE_0381F5                         ;$0381EF |
CODE_0381F1:
    DEY                                     ;$0381F1 |
    BPL CODE_0381E6                         ;$0381F2 |
    RTS                                     ;$0381F4 |

CODE_0381F5:
    PHX
    TYX                                     ;$0381F6 |
    JSL get_2nd_sprite_hitbox_03B6E5        ;$0381F7 |
    PLX                                     ;$0381FB |
    JSL get_1st_sprite_hitbox_03B69F        ;$0381FC |
    JSL check_for_contact_03B72B            ;$038200 |
    BCC CODE_0381F1                         ;$038204 |
    LDA.b #$03                              ;$038206 |
    STA.b SpritePhase_C2,X                  ;$038208 |
    LDA.b #$40                              ;$03820A |
    STA.w SpriteStun_1540,X                 ;$03820C |
    PHX                                     ;$03820F |
    TYX                                     ;$038210 |
    STZ.w SpriteStatus_14C8,X               ;$038211 |
    LDA.b SpriteXPosLow_E4,X                ;$038214 |
    STA.b InteractionPtXPos_9A              ;$038216 |
    LDA.w SpriteXPosHigh_14E0,X             ;$038218 |
    STA.b InteractionPtXPos_9A+1            ;$03821B |
    LDA.b SpriteYPosLow_D8,X                ;$03821D |
    STA.b InteractionPtYPos_98              ;$03821F |
    LDA.w SpriteYPosHigh_14D4,X             ;$038221 |
    STA.b InteractionPtYPos_98+1            ;$038224 |
    PHB                                     ;$038226 |
    LDA.b #$02                              ;$038227 |
    PHA                                     ;$038229 |
    PLB                                     ;$03822A |
    LDA.b #$FF                              ;$03822B |
    JSL shatter_block_028663                ;$03822D |
    PLB                                     ;$038231 |
    PLX                                     ;$038232 |
    LDA.b #!SFXEnemyHurt_28                 ;$038233 |
    STA.w SPCIO3_1DFC                       ;$038235 |
    RTS                                     ;$038238 |

draw_boo_038239:
    LDY.b #$24                              ;$038239 |
    STY.b ColorSettings_40                  ;$03823B |
    LDA.w BooTransparency_190B              ;$03823D |
    CMP.b #$08                              ;$038240 |
    DEC A                                   ;$038242 |
    BCS .CODE_03824A                        ;$038243 |
    LDY.b #$34                              ;$038245 |
    STY.b ColorSettings_40                  ;$038247 |
    INC A                                   ;$038249 |
.CODE_03824A:
    ASL                                     ;$03824A |
    ASL                                     ;$03824B |
    ASL                                     ;$03824C |
    ASL                                     ;$03824D |
    TAX                                     ;$03824E |
    STZ $00                                 ;$03824F |
    LDY.w DynPaletteIndex_0681              ;$038251 |
.CODE_038254:
    LDA.l boo_boss_pals_03B982,X            ;$038254 |
    STA.w DynPaletteTable_0682+2,Y          ;$038258 | $0684,Y
    INY                                     ;$03825B |
    INX                                     ;$03825C |
    INC $00                                 ;$03825D |
    LDA $00                                 ;$03825F |
    CMP.b #$10                              ;$038261 |
    BNE .CODE_038254                        ;$038263 |
    LDX.w DynPaletteIndex_0681              ;$038265 |
    LDA.b #$10                              ;$038268 |
    STA.w DynPaletteTable_0682,X            ;$03826A |
    LDA.b #$F0                              ;$03826D |
    STA.w DynPaletteTable_0682+1,X          ;$03826F | $0683,X
    STZ.w DynPaletteTable_0682+$12,X        ;$038272 | $0694,X
    TXA                                     ;$038275 |
    CLC                                     ;$038276 |
    ADC.b #$12                              ;$038277 |
    STA.w DynPaletteIndex_0681              ;$038279 |
    LDX.w CurrentSprite_15E9                ;$03827C |
    RTL                                     ;$03827F |

big_boo_disp_x_038280:
    db $08,$08,$20,$00,$00,$00,$00,$10
    db $10,$10,$10,$20,$20,$20,$20,$30
    db $30,$30,$30,$FD,$0C,$0C,$27,$00
    db $00,$00,$00,$10,$10,$10,$10,$1F
    db $20,$20,$1F,$2E,$2E,$2C,$2C,$FB
    db $12,$12,$30,$00,$00,$00,$00,$10
    db $10,$10,$10,$1F,$20,$20,$1F,$2E
    db $2E,$2E,$2E,$F8,$11,$FF,$08,$08
    db $00,$00,$00,$00,$10,$10,$10,$10
    db $20,$20,$20,$20,$30,$30,$30,$30
big_boo_disp_y_0382D0:
    db $12,$22,$18,$00,$10,$20,$30,$00
    db $10,$20,$30,$00,$10,$20,$30,$00
    db $10,$20,$30,$18,$16,$16,$12,$22
    db $00,$10,$20,$30,$00,$10,$20,$30
    db $00,$10,$20,$30,$00,$10,$20,$30
big_boo_tiles_0382F8:
    db $C0,$E0,$E8,$80,$A0,$A0,$80,$82
    db $A2,$A2,$82,$84,$A4,$C4,$E4,$86
    db $A6,$C6,$E6,$E8,$C0,$E0,$E8,$80
    db $A0,$A0,$80,$82,$A2,$A2,$82,$84
    db $A4,$C4,$E4,$86,$A6,$C6,$E6,$E8
    db $C0,$E0,$E8,$80,$A0,$A0,$80,$82
    db $A2,$A2,$82,$84,$A4,$A4,$84,$86
    db $A6,$A6,$86,$E8,$E8,$E8,$C2,$E2
    db $80,$A0,$A0,$80,$82,$A2,$A2,$82
    db $84,$A4,$C4,$E4,$86,$A6,$C6,$E6
big_boo_gfx_prop_038348:
    db $00,$00,$40,$00,$00,$80,$80,$00
    db $00,$80,$80,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$40,$00
    db $00,$80,$80,$00,$00,$80,$80,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$40,$00,$00,$80,$80,$00
    db $00,$80,$80,$00,$00,$80,$80,$00
    db $00,$80,$80,$00,$00,$40,$00,$00
    db $00,$00,$80,$80,$00,$00,$80,$80
    db $00,$00,$00,$00,$00,$00,$00,$00

CODE_038398:
    PHB
    PHK                                     ;$038399 |
    PLB                                     ;$03839A |
    JSR CODE_0383A0                         ;$03839B |
    PLB                                     ;$03839E |
    RTL                                     ;$03839F |

CODE_0383A0:
    LDA.b SpriteNumber_9E,X                 ;$0383A0 |
    CMP.b #!Boo_37                          ;$0383A2 |
    BNE .CODE_0383C2                        ;$0383A4 |
    LDA.b #$00                              ;$0383A6 |
    LDY.b SpritePhase_C2,X                  ;$0383A8 |
    BEQ .CODE_0383BA                        ;$0383AA |
    LDA.b #$06                              ;$0383AC |
    LDY.w SpriteLava_1558,X                 ;$0383AE |
    BEQ .CODE_0383BA                        ;$0383B1 |
    TYA                                     ;$0383B3 |
    AND.b #$04                              ;$0383B4 |
    LSR                                     ;$0383B6 |
    LSR                                     ;$0383B7 |
    ADC.b #$02                              ;$0383B8 |
.CODE_0383BA:
    STA.w SpriteAnimation_1602,X            ;$0383BA |
    JSL generic_spr_gfx_rt_2_0190B2         ;$0383BD |
    RTS                                     ;$0383C1 |

.CODE_0383C2:
    JSR get_draw_info_bnk_3_03B760          ;$0383C2 |
    LDA.w SpriteAnimation_1602,X            ;$0383C5 |
    STA $06                                 ;$0383C8 |
    ASL                                     ;$0383CA |
    ASL                                     ;$0383CB |
    STA $03                                 ;$0383CC |
    ASL                                     ;$0383CE |
    ASL                                     ;$0383CF |
    ADC $03                                 ;$0383D0 |
    STA $02                                 ;$0383D2 |
    LDA.w SpriteDir_157C,X                  ;$0383D4 |
    STA $04                                 ;$0383D7 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$0383D9 |
    STA $05                                 ;$0383DC |
    LDX.b #$00                              ;$0383DE |
.CODE_0383E0:
    PHX
    LDX $02                                 ;$0383E1 |
    LDA.w big_boo_tiles_0382F8,X            ;$0383E3 |
    STA.w $0302,Y                           ;$0383E6 |
    LDA $04                                 ;$0383E9 |
    LSR                                     ;$0383EB |
    LDA.w big_boo_gfx_prop_038348,X         ;$0383EC |
    ORA $05                                 ;$0383EF |
    BCS .CODE_0383F5                        ;$0383F1 |
    EOR.b #$40                              ;$0383F3 |
.CODE_0383F5:
    ORA.b SpriteYXPPCCCT_64                 ;$0383F5 |
    STA.w $0303,Y                           ;$0383F7 |
    LDA.w big_boo_disp_x_038280,X           ;$0383FA |
    BCS .CODE_038405                        ;$0383FD |
    EOR.b #$FF                              ;$0383FF |
    INC A                                   ;$038401 |
    CLC                                     ;$038402 |
    ADC.b #$28                              ;$038403 |
.CODE_038405:
    CLC                                     ;$038405 |
    ADC $00                                 ;$038406 |
    STA.w $0300,Y                           ;$038408 |
    PLX                                     ;$03840B |
    PHX                                     ;$03840C |
    LDA $06                                 ;$03840D |
    CMP.b #$03                              ;$03840F |
    BCC .CODE_038418                        ;$038411 |
    TXA                                     ;$038413 |
    CLC                                     ;$038414 |
    ADC.b #$14                              ;$038415 |
    TAX                                     ;$038417 |
.CODE_038418:
    LDA $01                                 ;$038418 |
    CLC                                     ;$03841A |
    ADC.w big_boo_disp_y_0382D0,X           ;$03841B |
    STA.w $0301,Y                           ;$03841E |
    PLX                                     ;$038421 |
    INY                                     ;$038422 |
    INY                                     ;$038423 |
    INY                                     ;$038424 |
    INY                                     ;$038425 |
    INC $02                                 ;$038426 |
    INX                                     ;$038428 |
    CPX.b #$14                              ;$038429 |
    BNE .CODE_0383E0                        ;$03842B |
    LDX.w CurrentSprite_15E9                ;$03842D |
    LDA.w SpriteAnimation_1602,X            ;$038430 |
    CMP.b #$03                              ;$038433 |
    BNE .CODE_03844B                        ;$038435 |
    LDA.w SpriteLava_1558,X                 ;$038437 |
    BEQ .CODE_03844B                        ;$03843A |
    LDY.w SpriteOAMIndex_15EA,X             ;$03843C |
    LDA.w $0301,Y                           ;$03843F |
    CLC                                     ;$038442 |
    ADC.b #$05                              ;$038443 |
    STA.w $0301,Y                           ;$038445 |
    STA.w $0305,Y                           ;$038448 |
.CODE_03844B:
    LDA.b #$13                              ;$03844B |
    LDY.b #$02                              ;$03844D |
    JSL finish_OAM_write_01B7B3             ;$03844F |
    RTS                                     ;$038453 |

grey_falling_plat_038454:
    JSR CODE_038492                         ;$038454 |
    LDA.b SpriteLock_9D                     ;$038457 |
    BNE return_038489                       ;$038459 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03845B |
    LDA.b SpriteYSpeed_AA,X                 ;$03845E |
    BEQ CODE_038476                         ;$038460 |
    LDA.w SpriteStun_1540,X                 ;$038462 |
    BNE CODE_038472                         ;$038465 |
    LDA.b SpriteYSpeed_AA,X                 ;$038467 |
    CMP.b #$40                              ;$038469 |
    BPL CODE_038472                         ;$03846B |
    CLC                                     ;$03846D |
    ADC.b #$02                              ;$03846E |
    STA.b SpriteYSpeed_AA,X                 ;$038470 |
CODE_038472:
    JSL update_y_no_gravity_01801A          ;$038472 |
CODE_038476:
    JSL player_solid_spr_interact_01B44F    ;$038476 |
    BCC return_038489                       ;$03847A |
    LDA.b SpriteYSpeed_AA,X                 ;$03847C |
    BNE return_038489                       ;$03847E |
    LDA.b #$03                              ;$038480 |
    STA.b SpriteYSpeed_AA,X                 ;$038482 |
    LDA.b #$18                              ;$038484 |
    STA.w SpriteStun_1540,X                 ;$038486 |
return_038489:
    RTS                                     ;$038489 |

falling_plat_disp_x_03848A:
    db $00,$10,$20,$30

falling_plat_tiles_03848E:
    db $60,$61,$61,$62

CODE_038492:
    JSR get_draw_info_bnk_3_03B760          ;$038492 |
    PHX                                     ;$038495 |
    LDX.b #$03                              ;$038496 |
CODE_038498:
    LDA $00                                 ;$038498 |
    CLC                                     ;$03849A |
    ADC.w falling_plat_disp_x_03848A,X      ;$03849B |
    STA.w $0300,Y                           ;$03849E |
    LDA $01                                 ;$0384A1 |
    STA.w $0301,Y                           ;$0384A3 |
    LDA.w falling_plat_tiles_03848E,X       ;$0384A6 |
    STA.w $0302,Y                           ;$0384A9 |
    LDA.b #$03                              ;$0384AC |
    ORA.b SpriteYXPPCCCT_64                 ;$0384AE |
    STA.w $0303,Y                           ;$0384B0 |
    INY                                     ;$0384B3 |
    INY                                     ;$0384B4 |
    INY                                     ;$0384B5 |
    INY                                     ;$0384B6 |
    DEX                                     ;$0384B7 |
    BPL CODE_038498                         ;$0384B8 |
    PLX                                     ;$0384BA |
    LDY.b #$02                              ;$0384BB |
    LDA.b #$03                              ;$0384BD |
    JSL finish_OAM_write_01B7B3             ;$0384BF |
    RTS                                     ;$0384C3 |

blurp_max_speed_y_0384C4:
    db $04,$FC

blurp_speed_x_0384C6:
    db $08,$F8

blurp_accel_y_0384C8:
    db $01,$FF

blurp_0384CA:
    JSL generic_spr_gfx_rt_2_0190B2         ;$0384CA |
    LDY.w SpriteOAMIndex_15EA,X             ;$0384CE |
    LDA.w Frame_14                          ;$0384D1 |
    LSR                                     ;$0384D4 |
    LSR                                     ;$0384D5 |
    LSR                                     ;$0384D6 |
    CLC                                     ;$0384D7 |
    ADC.w CurrentSprite_15E9                ;$0384D8 |
    LSR                                     ;$0384DB |
    LDA.b #$A2                              ;$0384DC |
    BCC CODE_0384E2                         ;$0384DE |
    LDA.b #$EC                              ;$0384E0 |
CODE_0384E2:
    STA.w $0302,Y                           ;$0384E2 |
    LDA.w SpriteStatus_14C8,X               ;$0384E5 |
    CMP.b #!StatusNormal_08                 ;$0384E8 |
    BEQ CODE_0384F5                         ;$0384EA |
CODE_0384EC:
    LDA.w $0303,Y                           ;$0384EC |
    ORA.b #$80                              ;$0384EF |
    STA.w $0303,Y                           ;$0384F1 |
    RTS                                     ;$0384F4 |

CODE_0384F5:
    LDA.b SpriteLock_9D                     ;$0384F5 |
    BNE return_03852A                       ;$0384F7 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$0384F9 |
    LDA.b Frame_14                          ;$0384FC |
    AND.b #$03                              ;$0384FE |
    BNE CODE_038516                         ;$038500 |
    LDA.b SpritePhase_C2,X                  ;$038502 |
    AND.b #$01                              ;$038504 |
    TAY                                     ;$038506 |
    LDA.b SpriteYSpeed_AA,X                 ;$038507 |
    CLC                                     ;$038509 |
    ADC.w blurp_accel_y_0384C8,Y            ;$03850A |
    STA.b SpriteYSpeed_AA,X                 ;$03850D |
    CMP.w blurp_max_speed_y_0384C4,Y        ;$03850F |
    BNE CODE_038516                         ;$038512 |
    INC.b SpritePhase_C2,X                  ;$038514 |
CODE_038516:
    LDY.w SpriteDir_157C,X                  ;$038516 |
    LDA.w blurp_speed_x_0384C6,Y            ;$038519 |
    STA.b SpriteXSpeed_B6,X                 ;$03851C |
    JSL update_x_no_gravity_018022          ;$03851E |
    JSL update_y_no_gravity_01801A          ;$038522 |
    JSL sprite_vs_sprite_or_mario_01803A    ;$038526 |
return_03852A:
    RTS                                     ;$03852A |

porcu_puff_accel_03852B:
    db $01,$FF

porcu_puff_max_speed_03852D:
    db $10,$F0

porcu_puffer_03852F:
    JSR CODE_0385A3                         ;$03852F |
    LDA.b SpriteLock_9D                     ;$038532 |
    BNE return_038586                       ;$038534 |
    LDA.w SpriteStatus_14C8,X               ;$038536 |
    CMP.b #!StatusNormal_08                 ;$038539 |
    BNE return_038586                       ;$03853B |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03853D |
    JSL sprite_vs_sprite_or_mario_01803A    ;$038540 |
    JSR sub_horz_pos_bnk_3_03B817           ;$038544 |
    TYA                                     ;$038547 |
    STA.w SpriteDir_157C,X                  ;$038548 |
    LDA.b Frame_14                          ;$03854B |
    AND.b #$03                              ;$03854D |
    BNE CODE_03855E                         ;$03854F |
    LDA.b SpriteXSpeed_B6,X                 ;$038551 |
    CMP.w porcu_puff_max_speed_03852D,Y     ;$038553 |
    BEQ CODE_03855E                         ;$038556 |
    CLC                                     ;$038558 |
    ADC.w porcu_puff_accel_03852B,Y         ;$038559 |
    STA.b SpriteXSpeed_B6,X                 ;$03855C |
CODE_03855E:
    LDA.b SpriteXSpeed_B6,X                 ;$03855E |
    PHA                                     ;$038560 |
    LDA.w Layer1DXPos_17BD                  ;$038561 |
    ASL                                     ;$038564 |
    ASL                                     ;$038565 |
    ASL                                     ;$038566 |
    CLC                                     ;$038567 |
    ADC.b SpriteXSpeed_B6,X                 ;$038568 |
    STA.b SpriteXSpeed_B6,X                 ;$03856A |
    JSL update_x_no_gravity_018022          ;$03856C |
    PLA                                     ;$038570 |
    STA.b SpriteXSpeed_B6,X                 ;$038571 |
    JSL sprite_layers_interaction_019138    ;$038573 |
    LDY.b #$04                              ;$038577 |
    LDA.w SpriteInLiquid_164A,X             ;$038579 |
    BEQ CODE_038580                         ;$03857C |
    LDY.b #$FC                              ;$03857E |
CODE_038580:
    STY.b SpriteYSpeed_AA,X                 ;$038580 |
    JSL update_y_no_gravity_01801A          ;$038582 |
return_038586:
    RTS                                     ;$038586 |

pocru_puffer_disp_x_038587:
    db $F8,$08,$F8,$08,$08,$F8,$08,$F8
pocru_puffer_disp_y_03858F:
    db $F8,$F8,$08,$08

pocru_puffer_tiles_038593:
    db $86,$C0,$A6,$C2,$86,$C0,$A6,$8A
pocru_puffer_gfx_prop_03859B:
    db $0D,$0D,$0D,$0D,$4D,$4D,$4D,$4D

CODE_0385A3:
    JSR get_draw_info_bnk_3_03B760          ;$0385A3 |
    LDA.b Frame_14                          ;$0385A6 |
    AND.b #$04                              ;$0385A8 |
    STA $03                                 ;$0385AA |
    LDA.w SpriteDir_157C,X                  ;$0385AC |
    STA $02                                 ;$0385AF |
    PHX                                     ;$0385B1 |
    LDX.b #$03                              ;$0385B2 |
CODE_0385B4:
    LDA $01                                 ;$0385B4 |
    CLC                                     ;$0385B6 |
    ADC.w pocru_puffer_disp_y_03858F,X      ;$0385B7 |
    STA.w $0301,Y                           ;$0385BA |
    PHX                                     ;$0385BD |
    LDA $02                                 ;$0385BE |
    BNE CODE_0385C6                         ;$0385C0 |
    TXA                                     ;$0385C2 |
    ORA.b #$04                              ;$0385C3 |
    TAX                                     ;$0385C5 |
CODE_0385C6:
    LDA $00                                 ;$0385C6 |
    CLC                                     ;$0385C8 |
    ADC.w pocru_puffer_disp_x_038587,X      ;$0385C9 |
    STA.w $0300,Y                           ;$0385CC |
    LDA.w pocru_puffer_gfx_prop_03859B,X    ;$0385CF |
    ORA.b SpriteYXPPCCCT_64                 ;$0385D2 |
    STA.w $0303,Y                           ;$0385D4 |
    PLA                                     ;$0385D7 |
    PHA                                     ;$0385D8 |
    ORA $03                                 ;$0385D9 |
    TAX                                     ;$0385DB |
    LDA.w pocru_puffer_tiles_038593,X       ;$0385DC |
    STA.w $0302,Y                           ;$0385DF |
    PLX                                     ;$0385E2 |
    INY                                     ;$0385E3 |
    INY                                     ;$0385E4 |
    INY                                     ;$0385E5 |
    INY                                     ;$0385E6 |
    DEX                                     ;$0385E7 |
    BPL CODE_0385B4                         ;$0385E8 |
    PLX                                     ;$0385EA |
    LDY.b #$02                              ;$0385EB |
    LDA.b #$03                              ;$0385ED |
    JSL finish_OAM_write_01B7B3             ;$0385EF |
    RTS                                     ;$0385F3 |

flying_block_speed_y_0385F4:
    db $08,$F8

flying_turn_blocks_0385F6:
    JSR CODE_0386A8                         ;$0385F6 |
    LDA.b SpriteLock_9D                     ;$0385F9 |
    BNE return_038675                       ;$0385FB |
    LDA.w BGFastScrollActive_1B9A           ;$0385FD |
    BEQ CODE_038629                         ;$038600 |
    LDA.w Sprite_1534,X                     ;$038602 |
    INC.w Sprite_1534,X                     ;$038605 |
    AND.b #$01                              ;$038608 |
    BNE CODE_03861E                         ;$03860A |
    DEC.w SpriteAnimation_1602,X            ;$03860C |
    LDA.w SpriteAnimation_1602,X            ;$03860F |
    CMP.b #$FF                              ;$038612 |
    BNE CODE_03861E                         ;$038614 |
    LDA.b #$FF                              ;$038616 |
    STA.w SpriteAnimation_1602,X            ;$038618 |
    INC.w SpriteDir_157C,X                  ;$03861B |
CODE_03861E:
    LDA.w SpriteDir_157C,X                  ;$03861E |
    AND.b #$01                              ;$038621 |
    TAY                                     ;$038623 |
    LDA.w flying_block_speed_y_0385F4,Y     ;$038624 |
    STA.b SpriteYSpeed_AA,X                 ;$038627 |
CODE_038629:
    LDA.b SpriteYSpeed_AA,X                 ;$038629 |
    PHA                                     ;$03862B |
    LDY.w Sprite_151C,X                     ;$03862C |
    BNE CODE_038636                         ;$03862F |
    EOR.b #$FF                              ;$038631 |
    INC A                                   ;$038633 |
    STA.b SpriteYSpeed_AA,X                 ;$038634 |
CODE_038636:
    JSL update_y_no_gravity_01801A          ;$038636 |
    PLA                                     ;$03863A |
    STA.b SpriteYSpeed_AA,X                 ;$03863B |
    LDA.w BGFastScrollActive_1B9A           ;$03863D |
    STA.b SpriteXSpeed_B6,X                 ;$038640 |
    JSL update_x_no_gravity_018022          ;$038642 |
    STA.w Sprite_1528,X                     ;$038646 |
    JSL player_solid_spr_interact_01B44F    ;$038649 |
    BCC return_038675                       ;$03864D |
    LDA.w BGFastScrollActive_1B9A           ;$03864F |
    BNE return_038675                       ;$038652 |
    LDA.b #$08                              ;$038654 |
    STA.w BGFastScrollActive_1B9A           ;$038656 |
    LDA.b #$7F                              ;$038659 |
    STA.w SpriteAnimation_1602,X            ;$03865B |
    LDY.b #$09                              ;$03865E |
CODE_038660:
    CPY.w CurrentSprite_15E9                ;$038660 |
    BEQ CODE_03866C                         ;$038663 |
    LDA.w SpriteNumber_9E,Y                 ;$038665 |
    CMP.b #!FlyingBlocks_C1                 ;$038668 |
    BEQ CODE_038670                         ;$03866A |
CODE_03866C:
    DEY                                     ;$03866C |
    BPL CODE_038660                         ;$03866D |
    INY                                     ;$03866F |
CODE_038670:
    LDA.b #$7F                              ;$038670 |
    STA.w SpriteAnimation_1602,Y            ;$038672 |
return_038675:
    RTS                                     ;$038675 |

forest_plat_disp_x_038676:
    db $00,$10,$20,$F2,$2E,$00,$10,$20
    db $FA,$2E

forest_plat_disp_y_038680:
    db $00,$00,$00,$F6,$F6,$00,$00,$00
    db $FE,$FE

forest_plat_tiles_03868A:
    db $40,$40,$40,$C6,$C6,$40,$40,$40
    db $5D,$5D

forest_plat_gfx_prop_038694:
    db $32,$32,$32,$72,$32,$32,$32,$32
    db $72,$32

forest_plat_tile_size_03869E:
    db $02,$02,$02,$02,$02,$02,$02,$02
    db $00,$00

CODE_0386A8:
    JSR get_draw_info_bnk_3_03B760          ;$0386A8 |
    LDY.w SpriteOAMIndex_15EA,X             ;$0386AB |
    LDA.b Frame_14                          ;$0386AE |
    LSR                                     ;$0386B0 |
    AND.b #$04                              ;$0386B1 |
    BEQ CODE_0386B6                         ;$0386B3 |
    INC A                                   ;$0386B5 |
CODE_0386B6:
    STA $02                                 ;$0386B6 |
    PHX                                     ;$0386B8 |
    LDX.b #$04                              ;$0386B9 |
CODE_0386BB:
    STX $06                                 ;$0386BB |
    TXA                                     ;$0386BD |
    CLC                                     ;$0386BE |
    ADC $02                                 ;$0386BF |
    TAX                                     ;$0386C1 |
    LDA $00                                 ;$0386C2 |
    CLC                                     ;$0386C4 |
    ADC.w forest_plat_disp_x_038676,X       ;$0386C5 |
    STA.w $0300,Y                           ;$0386C8 |
    LDA $01                                 ;$0386CB |
    CLC                                     ;$0386CD |
    ADC.w forest_plat_disp_y_038680,X       ;$0386CE |
    STA.w $0301,Y                           ;$0386D1 |
    LDA.w forest_plat_tiles_03868A,X        ;$0386D4 |
    STA.w $0302,Y                           ;$0386D7 |
    LDA.w forest_plat_gfx_prop_038694,X     ;$0386DA |
    STA.w $0303,Y                           ;$0386DD |
    PHY                                     ;$0386E0 |
    TYA                                     ;$0386E1 |
    LSR                                     ;$0386E2 |
    LSR                                     ;$0386E3 |
    TAY                                     ;$0386E4 |
    LDA.w forest_plat_tile_size_03869E,X    ;$0386E5 |
    STA.w OAMTileSize_0420+$40,Y            ;$0386E8 | $0460,Y
    PLY                                     ;$0386EB |
    INY                                     ;$0386EC |
    INY                                     ;$0386ED |
    INY                                     ;$0386EE |
    INY                                     ;$0386EF |
    LDX $06                                 ;$0386F0 |
    DEX                                     ;$0386F2 |
    BPL CODE_0386BB                         ;$0386F3 |
    PLX                                     ;$0386F5 |
    LDY.b #$FF                              ;$0386F6 |
    LDA.b #$04                              ;$0386F8 |
    JSL finish_OAM_write_01B7B3             ;$0386FA |
    RTS                                     ;$0386FE |

gray_lava_platform_0386FF:
    JSR CODE_03873A                         ;$0386FF |
    LDA.b SpriteLock_9D                     ;$038702 |
    BNE return_038733                       ;$038704 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$038706 |
    LDA.w SpriteStun_1540,X                 ;$038709 |
    DEC A                                   ;$03870C |
    BNE CODE_03871B                         ;$03870D |
    LDY.w SpriteLoadIndex_161A,X            ;$03870F |
    LDA.b #!Respawn_00                      ;$038712 |
    STA.w SpriteLoadStatus_1938,Y           ;$038714 |
    STZ.w SpriteStatus_14C8,X               ;$038717 |
    RTS                                     ;$03871A |

CODE_03871B:
    JSL update_y_no_gravity_01801A          ;$03871B |
    JSL player_solid_spr_interact_01B44F    ;$03871F |
    BCC return_038733                       ;$038723 |
    LDA.w SpriteStun_1540,X                 ;$038725 |
    BNE return_038733                       ;$038728 |
    LDA.b #$06                              ;$03872A |
    STA.b SpriteYSpeed_AA,X                 ;$03872C |
    LDA.b #$40                              ;$03872E |
    STA.w SpriteStun_1540,X                 ;$038730 |
return_038733:
    RTS                                     ;$038733 |

lava_plat_tiles_038734:
    db $85,$86,$85

DATA_038737:
    db $43,$03,$03

CODE_03873A:
    JSR get_draw_info_bnk_3_03B760          ;$03873A |
    PHX                                     ;$03873D |
    LDX.b #$02                              ;$03873E |
CODE_038740:
    LDA $00                                 ;$038740 |
    STA.w $0300,Y                           ;$038742 |
    CLC                                     ;$038745 |
    ADC.b #$10                              ;$038746 |
    STA $00                                 ;$038748 |
    LDA $01                                 ;$03874A |
    STA.w $0301,Y                           ;$03874C |
    LDA.w lava_plat_tiles_038734,X          ;$03874F |
    STA.w $0302,Y                           ;$038752 |
    LDA.w DATA_038737,X                     ;$038755 |
    ORA.b SpriteYXPPCCCT_64                 ;$038758 |
    STA.w $0303,Y                           ;$03875A |
    INY                                     ;$03875D |
    INY                                     ;$03875E |
    INY                                     ;$03875F |
    INY                                     ;$038760 |
    DEX                                     ;$038761 |
    BPL CODE_038740                         ;$038762 |
    PLX                                     ;$038764 |
    LDY.b #$02                              ;$038765 |
    LDA.b #$02                              ;$038767 |
    JSL finish_OAM_write_01B7B3             ;$038769 |
    RTS                                     ;$03876D |

mega_mole_speed_03876E:
    db $10,$F0

mega_mole_038770:
    JSR mega_mole_gfx_rt_03883F             ;$038770 |
    LDA.w SpriteStatus_14C8,X               ;$038773 |
    CMP.b #!StatusNormal_08                 ;$038776 |
    BNE return_038733                       ;$038778 |
    JSR sub_offscreen_3_bnk_3_03B84F        ;$03877A |
    LDY.w SpriteDir_157C,X                  ;$03877D |
    LDA.w mega_mole_speed_03876E,Y          ;$038780 |
    STA.b SpriteXSpeed_B6,X                 ;$038783 |
    LDA.b SpriteLock_9D                     ;$038785 |
    BNE return_038733                       ;$038787 |
    LDA.w SpriteBlocked_1588,X              ;$038789 |
    AND.b #$04                              ;$03878C |
    PHA                                     ;$03878E |
    JSL update_sprite_pos_01802A            ;$03878F |
    JSL sprite_sprite_interact_018032       ;$038793 |
    LDA.w SpriteBlocked_1588,X              ;$038797 |
    AND.b #$04                              ;$03879A |
    BEQ mega_mole_in_air_0387A3             ;$03879C |
    STZ.b SpriteYSpeed_AA,X                 ;$03879E |
    PLA                                     ;$0387A0 |
    BRA mega_mole_on_ground_0387B2          ;$0387A1 |

mega_mole_in_air_0387A3:
    PLA
    BEQ mega_mole_was_in_air_0387AB         ;$0387A4 |
    LDA.b #$0A                              ;$0387A6 |
    STA.w SpriteStun_1540,X                 ;$0387A8 |
mega_mole_was_in_air_0387AB:
    LDA.w SpriteStun_1540,X                 ;$0387AB |
    BEQ mega_mole_on_ground_0387B2          ;$0387AE |
    STZ.b SpriteYSpeed_AA,X                 ;$0387B0 |
mega_mole_on_ground_0387B2:
    LDY.w SpriteTurnTimer_15AC,X            ;$0387B2 |
    LDA.w SpriteBlocked_1588,X              ;$0387B5 |
    AND.b #$03                              ;$0387B8 |
    BEQ CODE_0387CD                         ;$0387BA |
    CPY.b #$00                              ;$0387BC |
    BNE CODE_0387C5                         ;$0387BE |
    LDA.b #$10                              ;$0387C0 |
    STA.w SpriteTurnTimer_15AC,X            ;$0387C2 |
CODE_0387C5:
    LDA.w SpriteDir_157C,X                  ;$0387C5 |
    EOR.b #$01                              ;$0387C8 |
    STA.w SpriteDir_157C,X                  ;$0387CA |
CODE_0387CD:
    CPY.b #$00                              ;$0387CD |
    BNE CODE_0387D7                         ;$0387CF |
    LDA.w SpriteDir_157C,X                  ;$0387D1 |
    STA.w Sprite_151C,X                     ;$0387D4 |
CODE_0387D7:
    JSL mario_sprite_interact_01A7DC        ;$0387D7 |
    BCC return_03882A                       ;$0387DB |
    JSR sub_vert_pos_bnk_3_03B829           ;$0387DD |
    LDA $0E                                 ;$0387E0 |
    CMP.b #$D8                              ;$0387E2 |
    BPL mega_mole_contact_03881E            ;$0387E4 |
    LDA.b PlayerYSpeed_7D                   ;$0387E6 |
    BMI return_03882A                       ;$0387E8 |
    LDA.b #$01                              ;$0387EA |
    STA.w OnSolidSprite_1471                ;$0387EC |
    LDA.b #$06                              ;$0387EF |
    STA.w SpritePlayerContact_154C,X        ;$0387F1 |
    STZ.b PlayerYSpeed_7D                   ;$0387F4 |
    LDA.b #$D6                              ;$0387F6 |
    LDY.w RidingYoshi_187A                  ;$0387F8 |
    BEQ mega_mole_no_yoshi_0387FF           ;$0387FB |
    LDA.b #$C6                              ;$0387FD |
mega_mole_no_yoshi_0387FF:
    CLC                                     ;$0387FF |
    ADC.b SpriteYPosLow_D8,X                ;$038800 |
    STA.b PlayerYPos_96                     ;$038802 |
    LDA.w SpriteYPosHigh_14D4,X             ;$038804 |
    ADC.b #$FF                              ;$038807 |
    STA.b PlayerYPos_96+1                   ;$038809 |
    LDY.b #$00                              ;$03880B |
    LDA.w SpriteXMovement_1491              ;$03880D |
    BPL CODE_038813                         ;$038810 |
    DEY                                     ;$038812 |
CODE_038813:
    CLC                                     ;$038813 |
    ADC.b PlayerXPos_94                     ;$038814 |
    STA.b PlayerXPos_94                     ;$038816 |
    TYA                                     ;$038818 |
    ADC.b PlayerXPos_94+1                   ;$038819 |
    STA.b PlayerXPos_94+1                   ;$03881B |
    RTS                                     ;$03881D |

mega_mole_contact_03881E:
    LDA.w SpritePlayerContact_154C,X        ;$03881E |
    ORA.w SpriteOnTongue_15D0,X             ;$038821 |
    BNE return_03882A                       ;$038824 |
    JSL hurt_mario_00F5B7                   ;$038826 |
return_03882A:
    RTS                                     ;$03882A |

mega_mole_tile_disp_x_03882B:
    db $00,$10,$00,$10,$10,$00,$10,$00
mega_mole_tile_disp_y_038833:
    db $F0,$F0,$00,$00

mega_mole_tiles_038837:
    db $C6,$C8,$E6,$E8,$CA,$CC,$EA,$EC

mega_mole_gfx_rt_03883F:
    JSR get_draw_info_bnk_3_03B760          ;$03883F |
    LDA.w Sprite_151C,X                     ;$038842 |
    STA $02                                 ;$038845 |
    LDA.b Frame_14                          ;$038847 |
    LSR                                     ;$038849 |
    LSR                                     ;$03884A |
    NOP                                     ;$03884B |
    CLC                                     ;$03884C |
    ADC.w CurrentSprite_15E9                ;$03884D |
    AND.b #$01                              ;$038850 |
    ASL                                     ;$038852 |
    ASL                                     ;$038853 |
    STA $03                                 ;$038854 |
    PHX                                     ;$038856 |
    LDX.b #$03                              ;$038857 |
mega_mole_gfx_loop_st_038859:
    PHX
    LDA $02                                 ;$03885A |
    BNE mega_mole_face_left_038862          ;$03885C |
    INX                                     ;$03885E |
    INX                                     ;$03885F |
    INX                                     ;$038860 |
    INX                                     ;$038861 |
mega_mole_face_left_038862:
    LDA $00                                 ;$038862 |
    CLC                                     ;$038864 |
    ADC.w mega_mole_tile_disp_x_03882B,X    ;$038865 |
    STA.w $0300,Y                           ;$038868 |
    PLX                                     ;$03886B |
    LDA $01                                 ;$03886C |
    CLC                                     ;$03886E |
    ADC.w mega_mole_tile_disp_y_038833,X    ;$03886F |
    STA.w $0301,Y                           ;$038872 |
    PHX                                     ;$038875 |
    TXA                                     ;$038876 |
    CLC                                     ;$038877 |
    ADC $03                                 ;$038878 |
    TAX                                     ;$03887A |
    LDA.w mega_mole_tiles_038837,X          ;$03887B |
    STA.w $0302,Y                           ;$03887E |
    LDA.b #$01                              ;$038881 |
    LDX $02                                 ;$038883 |
    BNE mega_mole_gfx_no_flip_038889        ;$038885 |
    ORA.b #$40                              ;$038887 |
mega_mole_gfx_no_flip_038889:
    ORA.b SpriteYXPPCCCT_64                 ;$038889 |
    STA.w $0303,Y                           ;$03888B |
    PLX                                     ;$03888E |
    INY                                     ;$03888F |
    INY                                     ;$038890 |
    INY                                     ;$038891 |
    INY                                     ;$038892 |
    DEX                                     ;$038893 |
    BPL mega_mole_gfx_loop_st_038859        ;$038894 |
    PLX                                     ;$038896 |
    LDY.b #$02                              ;$038897 |
    LDA.b #$03                              ;$038899 |
    JSL finish_OAM_write_01B7B3             ;$03889B |
    RTS                                     ;$03889F |

bat_tiles_0388A0:
    db $AE,$C0,$E8

swooper_0388A3:
    JSL generic_spr_gfx_rt_2_0190B2         ;$0388A3 |
    LDY.w SpriteOAMIndex_15EA,X             ;$0388A7 |
    PHX                                     ;$0388AA |
    LDA.w SpriteAnimation_1602,X            ;$0388AB |
    TAX                                     ;$0388AE |
    LDA.w bat_tiles_0388A0,X                ;$0388AF |
    STA.w $0302,Y                           ;$0388B2 |
    PLX                                     ;$0388B5 |
    LDA.w SpriteStatus_14C8,X               ;$0388B6 |
    CMP.b #!StatusNormal_08                 ;$0388B9 |
    BEQ CODE_0388C0                         ;$0388BB |
    JMP CODE_0384EC                         ;$0388BD |

CODE_0388C0:
    LDA.b SpriteLock_9D                     ;$0388C0 |
    BNE return_0388DF                       ;$0388C2 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$0388C4 |
    JSL sprite_vs_sprite_or_mario_01803A    ;$0388C7 |
    JSL update_x_no_gravity_018022          ;$0388CB |
    JSL update_y_no_gravity_01801A          ;$0388CF |
    LDA.b SpritePhase_C2,X                  ;$0388D3 |
    JSL execute_pointer_0086DF              ;$0388D5 |

.SwooperPtrs:
    dw CODE_0388E4                          ;$0388D9 | 0 waiting to swoop
    dw CODE_038905                          ;$0388DB | 1 swooping
    dw CODE_038936                          ;$0388DD | 2 flying straight

return_0388DF:
    RTS                                     ;$0388DF |

DATA_0388E0:
    db $10,$F0

DATA_0388E2:
    db $01,$FF

CODE_0388E4:
    LDA.w SpriteOffscreenX_15A0,X           ;$0388E4 |
    BNE return_038904                       ;$0388E7 |
    JSR sub_horz_pos_bnk_3_03B817           ;$0388E9 |
    LDA $0F                                 ;$0388EC |
    CLC                                     ;$0388EE |
    ADC.b #$50                              ;$0388EF |
    CMP.b #$A0                              ;$0388F1 |
    BCS return_038904                       ;$0388F3 |
    INC.b SpritePhase_C2,X                  ;$0388F5 |
    TYA                                     ;$0388F7 |
    STA.w SpriteDir_157C,X                  ;$0388F8 |
    LDA.b #$20                              ;$0388FB |
    STA.b SpriteYSpeed_AA,X                 ;$0388FD |
    LDA.b #!SFXSwooper_26                   ;$0388FF |
    STA.w SPCIO3_1DFC                       ;$038901 |
return_038904:
    RTS                                     ;$038904 |

CODE_038905:
    LDA.b Frame_13                          ;$038905 |
    AND.b #$03                              ;$038907 |
    BNE CODE_038915                         ;$038909 |
    LDA.b SpriteYSpeed_AA,X                 ;$03890B |
    BEQ CODE_038915                         ;$03890D |
    DEC.b SpriteYSpeed_AA,X                 ;$03890F |
    BNE CODE_038915                         ;$038911 |
    INC.b SpritePhase_C2,X                  ;$038913 |
CODE_038915:
    LDA.b Frame_13                          ;$038915 |
    AND.b #$03                              ;$038917 |
    BNE CODE_03892B                         ;$038919 |
    LDY.w SpriteDir_157C,X                  ;$03891B |
    LDA.b SpriteXSpeed_B6,X                 ;$03891E |
    CMP.w DATA_0388E0,Y                     ;$038920 |
    BEQ CODE_03892B                         ;$038923 |
    CLC                                     ;$038925 |
    ADC.w DATA_0388E2,Y                     ;$038926 |
    STA.b SpriteXSpeed_B6,X                 ;$038929 |
CODE_03892B:
    LDA.b Frame_14                          ;$03892B |
    AND.b #$04                              ;$03892D |
    LSR                                     ;$03892F |
    LSR                                     ;$038930 |
    INC A                                   ;$038931 |
    STA.w SpriteAnimation_1602,X            ;$038932 |
    RTS                                     ;$038935 |

CODE_038936:
    LDA.b Frame_13                          ;$038936 |
    AND.b #$01                              ;$038938 |
    BNE CODE_038952                         ;$03893A |
    LDA.w Sprite_151C,X                     ;$03893C |
    AND.b #$01                              ;$03893F |
    TAY                                     ;$038941 |
    LDA.b SpriteYSpeed_AA,X                 ;$038942 |
    CLC                                     ;$038944 |
    ADC.w blurp_accel_y_0384C8,Y            ;$038945 |
    STA.b SpriteYSpeed_AA,X                 ;$038948 |
    CMP.w blurp_max_speed_y_0384C4,Y        ;$03894A |
    BNE CODE_038952                         ;$03894D |
    INC.w Sprite_151C,X                     ;$03894F |
CODE_038952:
    BRA CODE_038915                         ;$038952 |

DATA_038954:
    db $20,$E0

DATA_038956:
    db $02,$FE

sliding_koopa_038958:
    LDA.b #$00                              ;$038958 |
    LDY.b SpriteXSpeed_B6,X                 ;$03895A |
    BEQ CODE_038964                         ;$03895C |
    BPL CODE_038961                         ;$03895E |
    INC A                                   ;$038960 |
CODE_038961:
    STA.w SpriteDir_157C,X                  ;$038961 |
CODE_038964:
    JSL generic_spr_gfx_rt_2_0190B2         ;$038964 |
    LDY.w SpriteOAMIndex_15EA,X             ;$038968 |
    LDA.w SpriteLava_1558,X                 ;$03896B |
    CMP.b #$01                              ;$03896E |
    BNE CODE_038983                         ;$038970 |
    LDA.w SpriteDir_157C,X                  ;$038972 |
    PHA                                     ;$038975 |
    LDA.b #!BlueKoopa_02                    ;$038976 |
    STA.b SpriteNumber_9E,X                 ;$038978 |
    JSL init_sprite_tables_07F7D2           ;$03897A |
    PLA                                     ;$03897E |
    STA.w SpriteDir_157C,X                  ;$03897F |
    SEC                                     ;$038982 |
CODE_038983:
    LDA.b #$86                              ;$038983 |
    BCC CODE_038989                         ;$038985 |
    LDA.b #$E0                              ;$038987 |
CODE_038989:
    STA.w $0302,Y                           ;$038989 |
    LDA.w SpriteStatus_14C8,X               ;$03898C |
    CMP.b #!StatusNormal_08                 ;$03898F |
    BNE return_0389FE                       ;$038991 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$038993 |
    JSL sprite_vs_sprite_or_mario_01803A    ;$038996 |
    LDA.b SpriteLock_9D                     ;$03899A |
    ORA.w SpriteStun_1540,X                 ;$03899C |
    ORA.w SpriteLava_1558,X                 ;$03899F |
    BNE return_0389FE                       ;$0389A2 |
    JSL update_sprite_pos_01802A            ;$0389A4 |
    LDA.w SpriteBlocked_1588,X              ;$0389A8 |
    AND.b #$04                              ;$0389AB |
    BEQ return_0389FE                       ;$0389AD |
    JSR CODE_0389FF                         ;$0389AF |
    LDY.b #$00                              ;$0389B2 |
    LDA.b SpriteXSpeed_B6,X                 ;$0389B4 |
    BEQ CODE_0389CC                         ;$0389B6 |
    BPL CODE_0389BD                         ;$0389B8 |
    EOR.b #$FF                              ;$0389BA |
    INC A                                   ;$0389BC |
CODE_0389BD:
    STA $00                                 ;$0389BD |
    LDA.w SpriteSlope_15B8,X                ;$0389BF |
    BEQ CODE_0389CC                         ;$0389C2 |
    LDY $00                                 ;$0389C4 |
    EOR.b SpriteXSpeed_B6,X                 ;$0389C6 |
    BPL CODE_0389CC                         ;$0389C8 |
    LDY.b #$D0                              ;$0389CA |
CODE_0389CC:
    STY.b SpriteYSpeed_AA,X                 ;$0389CC |
    LDA.b Frame_13                          ;$0389CE |
    AND.b #$01                              ;$0389D0 |
    BNE return_0389FE                       ;$0389D2 |
    LDA.w SpriteSlope_15B8,X                ;$0389D4 |
    BNE CODE_0389EC                         ;$0389D7 |
    LDA.b SpriteXSpeed_B6,X                 ;$0389D9 |
    BNE CODE_0389E3                         ;$0389DB |
    LDA.b #$20                              ;$0389DD |
    STA.w SpriteLava_1558,X                 ;$0389DF |
    RTS                                     ;$0389E2 |

CODE_0389E3:
    BPL CODE_0389E9                         ;$0389E3 |
    INC.b SpriteXSpeed_B6,X                 ;$0389E5 |
    INC.b SpriteXSpeed_B6,X                 ;$0389E7 |
CODE_0389E9:
    DEC.b SpriteXSpeed_B6,X                 ;$0389E9 |
    RTS                                     ;$0389EB |

CODE_0389EC:
    ASL                                     ;$0389EC |
    ROL                                     ;$0389ED |
    AND.b #$01                              ;$0389EE |
    TAY                                     ;$0389F0 |
    LDA.b SpriteXSpeed_B6,X                 ;$0389F1 |
    CMP.w DATA_038954,Y                     ;$0389F3 |
    BEQ return_0389FE                       ;$0389F6 |
    CLC                                     ;$0389F8 |
    ADC.w DATA_038956,Y                     ;$0389F9 |
    STA.b SpriteXSpeed_B6,X                 ;$0389FC |
return_0389FE:
    RTS                                     ;$0389FE |

CODE_0389FF:
    LDA.b SpriteXSpeed_B6,X                 ;$0389FF |
    BEQ return_038A20                       ;$038A01 |
    LDA.b Frame_13                          ;$038A03 |
    AND.b #$03                              ;$038A05 |
    BNE return_038A20                       ;$038A07 |
    LDA.b #$04                              ;$038A09 |
    STA $00                                 ;$038A0B |
    LDA.b #$0A                              ;$038A0D |
    STA $01                                 ;$038A0F |
    JSR is_spr_off_screen_bnk_3_03B8FB      ;$038A11 |
    BNE return_038A20                       ;$038A14 |
    LDY.b #$03                              ;$038A16 |
CODE_038A18:
    LDA.w SmokeSprNumber_17C0,Y             ;$038A18 |
    BEQ CODE_038A21                         ;$038A1B |
    DEY                                     ;$038A1D |
    BPL CODE_038A18                         ;$038A1E |
return_038A20:
    RTS                                     ;$038A20 |

CODE_038A21:
    LDA.b #$03                              ;$038A21 |
    STA.w SmokeSprNumber_17C0,Y             ;$038A23 |
    LDA.b SpriteXPosLow_E4,X                ;$038A26 |
    CLC                                     ;$038A28 |
    ADC $00                                 ;$038A29 |
    STA.w SmokeSprXPos_17C8,Y               ;$038A2B |
    LDA.b SpriteYPosLow_D8,X                ;$038A2E |
    CLC                                     ;$038A30 |
    ADC $01                                 ;$038A31 |
    STA.w SmokeSprYPos_17C4,Y               ;$038A33 |
    LDA.b #$13                              ;$038A36 |
    STA.w SmokeSprTimer_17CC,Y              ;$038A38 |
    RTS                                     ;$038A3B |

bowser_statue_038A3C:
    JSR bowser_statue_gfx_038B3D            ;$038A3C |
    LDA.b SpriteLock_9D                     ;$038A3F |
    BNE return_038A68                       ;$038A41 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$038A43 |
    LDA.b SpritePhase_C2,X                  ;$038A46 |
    JSL execute_pointer_0086DF              ;$038A48 |

.BowserStatuePtrs:
    dw CODE_038A57                          ;$038A4C | 0 normal
    dw CODE_038A54                          ;$038A4E | 1 fire
    dw CODE_038A69                          ;$038A50 | 2 jumping
    dw CODE_038A54                          ;$038A52 | 3 fire

CODE_038A54:
    JSR CODE_038ACB                         ;$038A54 |
CODE_038A57:
    JSL player_solid_spr_interact_01B44F    ;$038A57 |
    JSL update_sprite_pos_01802A            ;$038A5B |
    LDA.w SpriteBlocked_1588,X              ;$038A5F |
    AND.b #$04                              ;$038A62 |
    BEQ return_038A68                       ;$038A64 |
    STZ.b SpriteYSpeed_AA,X                 ;$038A66 |
return_038A68:
    RTS                                     ;$038A68 |

CODE_038A69:
    ASL.w dpmksPiS_167A,X                   ;$038A69 |
    LSR.w dpmksPiS_167A,X                   ;$038A6C |
    JSL mario_sprite_interact_01A7DC        ;$038A6F |
    STZ.w SpriteAnimation_1602,X            ;$038A73 |
    LDA.b SpriteYSpeed_AA,X                 ;$038A76 |
    CMP.b #$10                              ;$038A78 |
    BPL CODE_038A7F                         ;$038A7A |
    INC.w SpriteAnimation_1602,X            ;$038A7C |
CODE_038A7F:
    JSL update_sprite_pos_01802A            ;$038A7F |
    LDA.w SpriteBlocked_1588,X              ;$038A83 |
    AND.b #$03                              ;$038A86 |
    BEQ CODE_038A99                         ;$038A88 |
    LDA.b SpriteXSpeed_B6,X                 ;$038A8A |
    EOR.b #$FF                              ;$038A8C |
    INC A                                   ;$038A8E |
    STA.b SpriteXSpeed_B6,X                 ;$038A8F |
    LDA.w SpriteDir_157C,X                  ;$038A91 |
    EOR.b #$01                              ;$038A94 |
    STA.w SpriteDir_157C,X                  ;$038A96 |
CODE_038A99:
    LDA.w SpriteBlocked_1588,X              ;$038A99 |
    AND.b #$04                              ;$038A9C |
    BEQ return_038AC6                       ;$038A9E |
    LDA.b #$10                              ;$038AA0 |
    STA.b SpriteYSpeed_AA,X                 ;$038AA2 |
    STZ.b SpriteXSpeed_B6,X                 ;$038AA4 |
    LDA.w SpriteStun_1540,X                 ;$038AA6 |
    BEQ CODE_038AC1                         ;$038AA9 |
    DEC A                                   ;$038AAB |
    BNE return_038AC6                       ;$038AAC |
    LDA.b #$C0                              ;$038AAE |
    STA.b SpriteYSpeed_AA,X                 ;$038AB0 |
    JSR sub_horz_pos_bnk_3_03B817           ;$038AB2 |
    TYA                                     ;$038AB5 |
    STA.w SpriteDir_157C,X                  ;$038AB6 |
    LDA.w bwsr_statue_speed_038ABF,Y        ;$038AB9 |
    STA.b SpriteXSpeed_B6,X                 ;$038ABC |
    RTS                                     ;$038ABE |

bwsr_statue_speed_038ABF:
    db $10,$F0

CODE_038AC1:
    LDA.b #$30                              ;$038AC1 |
    STA.w SpriteStun_1540,X                 ;$038AC3 |
return_038AC6:
    RTS                                     ;$038AC6 |

bwser_fire_disp_x_lo_038AC7:
    db $10,$F0

bwser_fire_disp_x_hi_038AC9:
    db $00,$FF

CODE_038ACB:
    TXA                                     ;$038ACB |
    ASL                                     ;$038ACC |
    ASL                                     ;$038ACD |
    ADC.b Frame_13                          ;$038ACE |
    AND.b #$7F                              ;$038AD0 |
    BNE return_038B24                       ;$038AD2 |
    JSL find_free_spr_slot_02A9E4           ;$038AD4 |
    BMI return_038B24                       ;$038AD8 |
    LDA.b #!SFXFireSpit_17                  ;$038ADA |
    STA.w SPCIO3_1DFC                       ;$038ADC |
    LDA.b #!StatusNormal_08                 ;$038ADF |
    STA.w SpriteStatus_14C8,Y               ;$038AE1 |
    LDA.b #!StatueFireball_B3               ;$038AE4 |
    STA.w SpriteNumber_9E,Y                 ;$038AE6 |
    LDA.b SpriteXPosLow_E4,X                ;$038AE9 |
    STA $00                                 ;$038AEB |
    LDA.w SpriteXPosHigh_14E0,X             ;$038AED |
    STA $01                                 ;$038AF0 |
    PHX                                     ;$038AF2 |
    LDA.w SpriteDir_157C,X                  ;$038AF3 |
    TAX                                     ;$038AF6 |
    LDA $00                                 ;$038AF7 |
    CLC                                     ;$038AF9 |
    ADC.w bwser_fire_disp_x_lo_038AC7,X     ;$038AFA |
    STA.w SpriteXPosLow_E4,y                ;$038AFD |
    LDA $01                                 ;$038B00 |
    ADC.w bwser_fire_disp_x_hi_038AC9,X     ;$038B02 |
    STA.w SpriteXPosHigh_14E0,Y             ;$038B05 |
    TYX                                     ;$038B08 |
    JSL init_sprite_tables_07F7D2           ;$038B09 |
    PLX                                     ;$038B0D |
    LDA.b SpriteYPosLow_D8,X                ;$038B0E |
    SEC                                     ;$038B10 |
    SBC.b #$02                              ;$038B11 |
    STA.w SpriteYPosLow_D8,Y                ;$038B13 |
    LDA.w SpriteYPosHigh_14D4,X             ;$038B16 |
    SBC.b #$00                              ;$038B19 |
    STA.w SpriteYPosHigh_14D4,Y             ;$038B1B |
    LDA.w SpriteDir_157C,X                  ;$038B1E |
    STA.w SpriteDir_157C,Y                  ;$038B21 |
return_038B24:
    RTS                                     ;$038B24 |

bwsr_statue_disp_x_038B25:
    db $08,$F8,$00,$00,$08,$00

bwsr_statue_disp_y_038B2B:
    db $10,$F8,$00

bwsr_statue_tiles_038B2E:
    db $56,$30,$41,$56,$30,$35

bwsr_statue_tile_size_038B34:
    db $00,$02,$02

bwsr_statue_gfx_prop_038B37:
    db $00,$00,$00,$40,$40,$40

bowser_statue_gfx_038B3D:
    JSR get_draw_info_bnk_3_03B760          ;$038B3D |
    LDA.w SpriteAnimation_1602,X            ;$038B40 |
    STA $04                                 ;$038B43 |
    EOR.b #$01                              ;$038B45 |
    DEC A                                   ;$038B47 |
    STA $03                                 ;$038B48 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$038B4A |
    STA $05                                 ;$038B4D |
    LDA.w SpriteDir_157C,X                  ;$038B4F |
    STA $02                                 ;$038B52 |
    PHX                                     ;$038B54 |
    LDX.b #$02                              ;$038B55 |
CODE_038B57:
    PHX
    LDA $02                                 ;$038B58 |
    BNE CODE_038B5F                         ;$038B5A |
    INX                                     ;$038B5C |
    INX                                     ;$038B5D |
    INX                                     ;$038B5E |
CODE_038B5F:
    LDA $00                                 ;$038B5F |
    CLC                                     ;$038B61 |
    ADC.w bwsr_statue_disp_x_038B25,X       ;$038B62 |
    STA.w $0300,Y                           ;$038B65 |
    LDA.w bwsr_statue_gfx_prop_038B37,X     ;$038B68 |
    ORA $05                                 ;$038B6B |
    ORA.b SpriteYXPPCCCT_64                 ;$038B6D |
    STA.w $0303,Y                           ;$038B6F |
    PLX                                     ;$038B72 |
    LDA $01                                 ;$038B73 |
    CLC                                     ;$038B75 |
    ADC.w bwsr_statue_disp_y_038B2B,X       ;$038B76 |
    STA.w $0301,Y                           ;$038B79 |
    PHX                                     ;$038B7C |
    LDA $04                                 ;$038B7D |
    BEQ CODE_038B84                         ;$038B7F |
    INX                                     ;$038B81 |
    INX                                     ;$038B82 |
    INX                                     ;$038B83 |
CODE_038B84:
    LDA.w bwsr_statue_tiles_038B2E,X        ;$038B84 |
    STA.w $0302,Y                           ;$038B87 |
    PLX                                     ;$038B8A |
    PHY                                     ;$038B8B |
    TYA                                     ;$038B8C |
    LSR                                     ;$038B8D |
    LSR                                     ;$038B8E |
    TAY                                     ;$038B8F |
    LDA.w bwsr_statue_tile_size_038B34,X    ;$038B90 |
    STA.w OAMTileSize_0420+$40,Y            ;$038B93 | $0460,Y
    PLY                                     ;$038B96 |
    INY                                     ;$038B97 |
    INY                                     ;$038B98 |
    INY                                     ;$038B99 |
    INY                                     ;$038B9A |
    DEX                                     ;$038B9B |
    CPX $03                                 ;$038B9C |
    BNE CODE_038B57                         ;$038B9E |
    PLX                                     ;$038BA0 |
    LDY.b #$FF                              ;$038BA1 |
    LDA.b #$02                              ;$038BA3 |
    JSL finish_OAM_write_01B7B3             ;$038BA5 |
    RTS                                     ;$038BA9 |

DATA_038BAA:
    db $20,$20,$20,$20,$20,$20,$20,$20
    db $20,$20,$20,$20,$20,$20,$20,$20
    db $20,$1F,$1E,$1D,$1C,$1B,$1A,$19
    db $18,$17,$16,$15,$14,$13,$12,$11
    db $10,$0F,$0E,$0D,$0C,$0B,$0A,$09
    db $08,$07,$06,$05,$04,$03,$02,$01
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $01,$02,$03,$04,$05,$06,$07,$08
    db $09,$0A,$0B,$0C,$0D,$0E,$0F,$10
    db $11,$12,$13,$14,$15,$16,$17,$18
    db $19,$1A,$1B,$1C,$1D,$1E,$1F,$20
    db $20,$20,$20,$20,$20,$20,$20,$20
    db $20,$20,$20,$20,$20,$20,$20,$20
DATA_038C2A:
    db $00,$F8,$00,$08

return_038C2E:
    RTS                                     ;$038C2E |

carrot_top_lift_038C2F:
    JSR carrot_top_lift_gfx_038D24          ;$038C2F |
    LDA.b SpriteLock_9D                     ;$038C32 |
    BNE return_038C2E                       ;$038C34 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$038C36 |
    LDA.w SpriteStun_1540,X                 ;$038C39 |
    BNE CODE_038C45                         ;$038C3C |
    INC.b SpritePhase_C2,X                  ;$038C3E |
    LDA.b #$80                              ;$038C40 |
    STA.w SpriteStun_1540,X                 ;$038C42 |
CODE_038C45:
    LDA.b SpritePhase_C2,X                  ;$038C45 |
    AND.b #$03                              ;$038C47 |
    TAY                                     ;$038C49 |
    LDA.w DATA_038C2A,Y                     ;$038C4A |
    STA.b SpriteXSpeed_B6,X                 ;$038C4D |
    LDA.b SpriteXSpeed_B6,X                 ;$038C4F |
    LDY.b SpriteNumber_9E,X                 ;$038C51 |
    CPY.b #!CarrotTopLeft_B8                ;$038C53 |
    BEQ CODE_038C5A                         ;$038C55 |
    EOR.b #$FF                              ;$038C57 |
    INC A                                   ;$038C59 |
CODE_038C5A:
    STA.b SpriteYSpeed_AA,X                 ;$038C5A |
    JSL update_y_no_gravity_01801A          ;$038C5C |
    LDA.b SpriteXPosLow_E4,X                ;$038C60 |
    STA.w Sprite_151C,X                     ;$038C62 |
    JSL update_x_no_gravity_018022          ;$038C65 |
    JSR CODE_038CE4                         ;$038C69 |
    JSL get_1st_sprite_hitbox_03B69F        ;$038C6C |
    JSL check_for_contact_03B72B            ;$038C70 |
    BCC return_038CE3                       ;$038C74 |
    LDA.b PlayerYSpeed_7D                   ;$038C76 |
    BMI return_038CE3                       ;$038C78 |
    LDA.b PlayerXPos_94                     ;$038C7A |
    SEC                                     ;$038C7C |
    SBC.w Sprite_151C,X                     ;$038C7D |
    CLC                                     ;$038C80 |
    ADC.b #$1C                              ;$038C81 |
    LDY.b SpriteNumber_9E,X                 ;$038C83 |
    CPY.b #!CarrotTopLeft_B8                ;$038C85 |
    BNE CODE_038C8C                         ;$038C87 |
    CLC                                     ;$038C89 |
    ADC.b #$38                              ;$038C8A |
CODE_038C8C:
    TAY                                     ;$038C8C |
    LDA.w RidingYoshi_187A                  ;$038C8D |
    CMP.b #$01                              ;$038C90 |
    LDA.b #$20                              ;$038C92 |
    BCC CODE_038C98                         ;$038C94 |
    LDA.b #$30                              ;$038C96 |
CODE_038C98:
    CLC                                     ;$038C98 |
    ADC.b PlayerYPos_96                     ;$038C99 |
    STA $00                                 ;$038C9B |
    LDA.b SpriteYPosLow_D8,X                ;$038C9D |
    CLC                                     ;$038C9F |
    ADC.w DATA_038BAA,Y                     ;$038CA0 |
    CMP $00                                 ;$038CA3 |
    BPL return_038CE3                       ;$038CA5 |
    LDA.w RidingYoshi_187A                  ;$038CA7 |
    CMP.b #$01                              ;$038CAA |
    LDA.b #$1D                              ;$038CAC |
    BCC CODE_038CB2                         ;$038CAE |
    LDA.b #$2D                              ;$038CB0 |
CODE_038CB2:
    STA $00                                 ;$038CB2 |
    LDA.b SpriteYPosLow_D8,X                ;$038CB4 |
    CLC                                     ;$038CB6 |
    ADC.w DATA_038BAA,Y                     ;$038CB7 |
    PHP                                     ;$038CBA |
    SEC                                     ;$038CBB |
    SBC $00                                 ;$038CBC |
    STA.b PlayerYPos_96                     ;$038CBE |
    LDA.w SpriteYPosHigh_14D4,X             ;$038CC0 |
    SBC.b #$00                              ;$038CC3 |
    PLP                                     ;$038CC5 |
    ADC.b #$00                              ;$038CC6 |
    STA.b PlayerYPos_96+1                   ;$038CC8 |
    STZ.b PlayerYSpeed_7D                   ;$038CCA |
    LDA.b #$01                              ;$038CCC |
    STA.w OnSolidSprite_1471                ;$038CCE |
    LDY.b #$00                              ;$038CD1 |
    LDA.w SpriteXMovement_1491              ;$038CD3 |
    BPL CODE_038CD9                         ;$038CD6 |
    DEY                                     ;$038CD8 |
CODE_038CD9:
    CLC                                     ;$038CD9 |
    ADC.b PlayerXPos_94                     ;$038CDA |
    STA.b PlayerXPos_94                     ;$038CDC |
    TYA                                     ;$038CDE |
    ADC.b PlayerXPos_94+1                   ;$038CDF |
    STA.b PlayerXPos_94+1                   ;$038CE1 |
return_038CE3:
    RTS                                     ;$038CE3 |

CODE_038CE4:
    LDA.b PlayerXPos_94                     ;$038CE4 |
    CLC                                     ;$038CE6 |
    ADC.b #$04                              ;$038CE7 |
    STA $00                                 ;$038CE9 |
    LDA.b PlayerXPos_94+1                   ;$038CEB |
    ADC.b #$00                              ;$038CED |
    STA $08                                 ;$038CEF |
    LDA.b #$08                              ;$038CF1 |
    STA $02                                 ;$038CF3 |
    STA $03                                 ;$038CF5 |
    LDA.b #$20                              ;$038CF7 |
    LDY.w RidingYoshi_187A                  ;$038CF9 |
    BEQ CODE_038D00                         ;$038CFC |
    LDA.b #$30                              ;$038CFE |
CODE_038D00:
    CLC                                     ;$038D00 |
    ADC.b PlayerYPos_96                     ;$038D01 |
    STA $01                                 ;$038D03 |
    LDA.b PlayerYPos_96+1                   ;$038D05 |
    ADC.b #$00                              ;$038D07 |
    STA $09                                 ;$038D09 |
    RTS                                     ;$038D0B |

diag_plat_disp_x_038D0C:
    db $10,$00,$10,$00,$10,$00

diag_plat_disp_y_038D12:
    db $00,$10,$10,$00,$10,$10

diag_plat_tiles_2_038D18:
    db $E4,$E0,$E2,$E4,$E0,$E2

diag_plat_gfx_prop_038D1E:
    db $0B,$0B,$0B,$4B,$4B,$4B

carrot_top_lift_gfx_038D24:
    JSR get_draw_info_bnk_3_03B760          ;$038D24 |
    PHX                                     ;$038D27 |
    LDA.b SpriteNumber_9E,X                 ;$038D28 |
    CMP.b #!CarrotTopLeft_B8                ;$038D2A |
    LDX.b #$02                              ;$038D2C |
    STX $02                                 ;$038D2E |
    BCC CODE_038D34                         ;$038D30 |
    LDX.b #$05                              ;$038D32 |
CODE_038D34:
    LDA $00                                 ;$038D34 |
    CLC                                     ;$038D36 |
    ADC.w diag_plat_disp_x_038D0C,X         ;$038D37 |
    STA.w $0300,Y                           ;$038D3A |
    LDA $01                                 ;$038D3D |
    CLC                                     ;$038D3F |
    ADC.w diag_plat_disp_y_038D12,X         ;$038D40 |
    STA.w $0301,Y                           ;$038D43 |
    LDA.w diag_plat_tiles_2_038D18,X        ;$038D46 |
    STA.w $0302,Y                           ;$038D49 |
    LDA.w diag_plat_gfx_prop_038D1E,X       ;$038D4C |
    ORA.b SpriteYXPPCCCT_64                 ;$038D4F |
    STA.w $0303,Y                           ;$038D51 |
    INY                                     ;$038D54 |
    INY                                     ;$038D55 |
    INY                                     ;$038D56 |
    INY                                     ;$038D57 |
    DEX                                     ;$038D58 |
    DEC $02                                 ;$038D59 |
    BPL CODE_038D34                         ;$038D5B |
    PLX                                     ;$038D5D |
    LDY.b #$02                              ;$038D5E |
    TYA                                     ;$038D60 |
    JSL finish_OAM_write_01B7B3             ;$038D61 |
    RTS                                     ;$038D65 |

DATA_038D66:
    db $00,$04,$07,$08,$08,$07,$04,$00
    db $00

info_box_038D6F:
    JSL player_solid_spr_interact_01B44F    ;$038D6F |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$038D73 |
    LDA.w SpriteLava_1558,X                 ;$038D76 |
    CMP.b #$01                              ;$038D79 |
    BNE CODE_038D93                         ;$038D7B |
    LDA.b #!SFXSavePrompt_22                ;$038D7D |
    STA.w SPCIO3_1DFC                       ;$038D7F |
    STZ.w SpriteLava_1558,X                 ;$038D82 |
    STZ.b SpritePhase_C2,X                  ;$038D85 |
    LDA.b SpriteXPosLow_E4,X                ;$038D87 |
    LSR                                     ;$038D89 |
    LSR                                     ;$038D8A |
    LSR                                     ;$038D8B |
    LSR                                     ;$038D8C |
    AND.b #!Message_01                      ;$038D8D |
    INC A                                   ;$038D8F |
    STA.w MessageBoxTrigger_1426            ;$038D90 |
CODE_038D93:
    LDA.w SpriteLava_1558,X                 ;$038D93 |
    LSR                                     ;$038D96 |
    TAY                                     ;$038D97 |
    LDA.b Layer1YPos_1C                     ;$038D98 |
    PHA                                     ;$038D9A |
    CLC                                     ;$038D9B |
    ADC.w DATA_038D66,Y                     ;$038D9C |
    STA.b Layer1YPos_1C                     ;$038D9F |
    LDA.b Layer1YPos_1C+1                   ;$038DA1 |
    PHA                                     ;$038DA3 |
    ADC.b #$00                              ;$038DA4 |
    STA.b Layer1YPos_1C+1                   ;$038DA6 |
    JSL generic_spr_gfx_rt_2_0190B2         ;$038DA8 |
    LDY.w SpriteOAMIndex_15EA,X             ;$038DAC |
    LDA.b #$C0                              ;$038DAF |
    STA.w $0302,Y                           ;$038DB1 |
    PLA                                     ;$038DB4 |
    STA.b Layer1YPos_1C+1                   ;$038DB5 |
    PLA                                     ;$038DB7 |
    STA.b Layer1YPos_1C                     ;$038DB8 |
    RTS                                     ;$038DBA |

timed_lift_038DBB:
    JSR timed_platform_gfx_038E12           ;$038DBB |
    LDA.b SpriteLock_9D                     ;$038DBE |
    BNE return_038DEF                       ;$038DC0 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$038DC2 |
    LDA.b Frame_13                          ;$038DC5 |
    AND.b #$00                              ;$038DC7 |
    BNE CODE_038DD7                         ;$038DC9 |
    LDA.b SpritePhase_C2,X                  ;$038DCB |
    BEQ CODE_038DD7                         ;$038DCD |
    LDA.w SpriteAnimationTimer_1570,X       ;$038DCF |
    BEQ CODE_038DD7                         ;$038DD2 |
    DEC.w SpriteAnimationTimer_1570,X       ;$038DD4 |
CODE_038DD7:
    LDA.w SpriteAnimationTimer_1570,X       ;$038DD7 |
    BEQ CODE_038DF0                         ;$038DDA |
    JSL update_x_no_gravity_018022          ;$038DDC |
    STA.w Sprite_1528,X                     ;$038DE0 |
    JSL player_solid_spr_interact_01B44F    ;$038DE3 |
    BCC return_038DEF                       ;$038DE7 |
    LDA.b #$10                              ;$038DE9 |
    STA.b SpriteXSpeed_B6,X                 ;$038DEB |
    STA.b SpritePhase_C2,X                  ;$038DED |
return_038DEF:
    RTS                                     ;$038DEF |

CODE_038DF0:
    JSL update_sprite_pos_01802A            ;$038DF0 |
    LDA.w SpriteXMovement_1491              ;$038DF4 |
    STA.w Sprite_1528,X                     ;$038DF7 |
    JSL player_solid_spr_interact_01B44F    ;$038DFA |
    RTS                                     ;$038DFE |

timed_plat_disp_x_038DFF:
    db $00,$10,$0C

timed_plat_disp_y_038E02:
    db $00,$00,$04

timed_plat_tiles_038E05:
    db $C4,$C4,$00

timed_plat_gfx_prop_038E08:
    db $0B,$4B,$0B

timed_plat_tile_size_038E0B:
    db $02,$02,$00

timed_plat_num_tiles_038E0E:
    db $B6,$B5,$B4,$B3

timed_platform_gfx_038E12:
    JSR get_draw_info_bnk_3_03B760          ;$038E12 |
    LDA.w SpriteAnimationTimer_1570,X       ;$038E15 |
    PHX                                     ;$038E18 |
    PHA                                     ;$038E19 |
    LSR                                     ;$038E1A |
    LSR                                     ;$038E1B |
    LSR                                     ;$038E1C |
    LSR                                     ;$038E1D |
    LSR                                     ;$038E1E |
    LSR                                     ;$038E1F |
    TAX                                     ;$038E20 |
    LDA.w timed_plat_num_tiles_038E0E,X     ;$038E21 |
    STA $02                                 ;$038E24 |
    LDX.b #$02                              ;$038E26 |
    PLA                                     ;$038E28 |
    CMP.b #$08                              ;$038E29 |
    BCS CODE_038E2E                         ;$038E2B |
    DEX                                     ;$038E2D |
CODE_038E2E:
    LDA $00                                 ;$038E2E |
    CLC                                     ;$038E30 |
    ADC.w timed_plat_disp_x_038DFF,X        ;$038E31 |
    STA.w $0300,Y                           ;$038E34 |
    LDA $01                                 ;$038E37 |
    CLC                                     ;$038E39 |
    ADC.w timed_plat_disp_y_038E02,X        ;$038E3A |
    STA.w $0301,Y                           ;$038E3D |
    LDA.w timed_plat_tiles_038E05,X         ;$038E40 |
    CPX.b #$02                              ;$038E43 |
    BNE CODE_038E49                         ;$038E45 |
    LDA $02                                 ;$038E47 |
CODE_038E49:
    STA.w $0302,Y                           ;$038E49 |
    LDA.w timed_plat_gfx_prop_038E08,X      ;$038E4C |
    ORA.b SpriteYXPPCCCT_64                 ;$038E4F |
    STA.w $0303,Y                           ;$038E51 |
    PHY                                     ;$038E54 |
    TYA                                     ;$038E55 |
    LSR                                     ;$038E56 |
    LSR                                     ;$038E57 |
    TAY                                     ;$038E58 |
    LDA.w timed_plat_tile_size_038E0B,X     ;$038E59 |
    STA.w OAMTileSize_0420+$40,Y            ;$038E5C | $0460,Y
    PLY                                     ;$038E5F |
    INY                                     ;$038E60 |
    INY                                     ;$038E61 |
    INY                                     ;$038E62 |
    INY                                     ;$038E63 |
    DEX                                     ;$038E64 |
    BPL CODE_038E2E                         ;$038E65 |
    PLX                                     ;$038E67 |
    LDY.b #$FF                              ;$038E68 |
    LDA.b #$02                              ;$038E6A |
    JSL finish_OAM_write_01B7B3             ;$038E6C |
    RTS                                     ;$038E70 |

grey_move_blk_speed_038E71:
    db $00,$F0,$00,$10

grey_move_blk_timing_038E75:
    db $40,$50,$40,$50

grey_castle_block_038E79:
    JSR CODE_038EB4                         ;$038E79 |
    LDA.b SpriteLock_9D                     ;$038E7C |
    BNE return_038EA7                       ;$038E7E |
    LDA.w SpriteStun_1540,X                 ;$038E80 |
    BNE CODE_038E92                         ;$038E83 |
    INC.b SpritePhase_C2,X                  ;$038E85 |
    LDA.b SpritePhase_C2,X                  ;$038E87 |
    AND.b #$03                              ;$038E89 |
    TAY                                     ;$038E8B |
    LDA.w grey_move_blk_timing_038E75,Y     ;$038E8C |
    STA.w SpriteStun_1540,X                 ;$038E8F |
CODE_038E92:
    LDA.b SpritePhase_C2,X                  ;$038E92 |
    AND.b #$03                              ;$038E94 |
    TAY                                     ;$038E96 |
    LDA.w grey_move_blk_speed_038E71,Y      ;$038E97 |
    STA.b SpriteXSpeed_B6,X                 ;$038E9A |
    JSL update_x_no_gravity_018022          ;$038E9C |
    STA.w Sprite_1528,X                     ;$038EA0 |
    JSL player_solid_spr_interact_01B44F    ;$038EA3 |
return_038EA7:
    RTS                                     ;$038EA7 |

grey_move_blk_disp_x_038EA8:
    db $00,$10,$00,$10

grey_move_blk_disp_y_038EAC:
    db $00,$00,$10,$10

grey_move_blk_tiles_038EB0:
    db $CC,$CE,$EC,$EE

CODE_038EB4:
    JSR get_draw_info_bnk_3_03B760          ;$038EB4 |
    PHX                                     ;$038EB7 |
    LDX.b #$03                              ;$038EB8 |
CODE_038EBA:
    LDA $00                                 ;$038EBA |
    CLC                                     ;$038EBC |
    ADC.w grey_move_blk_disp_x_038EA8,X     ;$038EBD |
    STA.w $0300,Y                           ;$038EC0 |
    LDA $01                                 ;$038EC3 |
    CLC                                     ;$038EC5 |
    ADC.w grey_move_blk_disp_y_038EAC,X     ;$038EC6 |
    STA.w $0301,Y                           ;$038EC9 |
    LDA.w grey_move_blk_tiles_038EB0,X      ;$038ECC |
    STA.w $0302,Y                           ;$038ECF |
    LDA.b #$03                              ;$038ED2 |
    ORA.b SpriteYXPPCCCT_64                 ;$038ED4 |
    STA.w $0303,Y                           ;$038ED6 |
    INY                                     ;$038ED9 |
    INY                                     ;$038EDA |
    INY                                     ;$038EDB |
    INY                                     ;$038EDC |
    DEX                                     ;$038EDD |
    BPL CODE_038EBA                         ;$038EDE |
    PLX                                     ;$038EE0 |
    LDY.b #$02                              ;$038EE1 |
    LDA.b #$03                              ;$038EE3 |
    JSL finish_OAM_write_01B7B3             ;$038EE5 |
    RTS                                     ;$038EE9 |

statue_fire_speed_038EEA:
    db $10,$F0

statue_fireball_038EEC:
    JSR statue_fireball_gfx_038F1B          ;$038EEC |
    LDA.b SpriteLock_9D                     ;$038EEF |
    BNE return_038F06                       ;$038EF1 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$038EF3 |
    JSL mario_sprite_interact_01A7DC        ;$038EF6 |
    LDY.w SpriteDir_157C,X                  ;$038EFA |
    LDA.w statue_fire_speed_038EEA,Y        ;$038EFD |
    STA.b SpriteXSpeed_B6,X                 ;$038F00 |
    JSL update_x_no_gravity_018022          ;$038F02 |
return_038F06:
    RTS                                     ;$038F06 |

statue_fire_disp_x_038F07:
    db $08,$00,$00,$08

statue_fire_tiles_038F0B:
    db $32,$50,$33,$34,$32,$50,$33,$34
statue_fire_gfx_prop_038F13:
    db $09,$09,$09,$09,$89,$89,$89,$89

statue_fireball_gfx_038F1B:
    JSR get_draw_info_bnk_3_03B760          ;$038F1B |
    LDA.w SpriteDir_157C,X                  ;$038F1E |
    ASL                                     ;$038F21 |
    STA $02                                 ;$038F22 |
    LDA.b Frame_14                          ;$038F24 |
    LSR                                     ;$038F26 |
    AND.b #$03                              ;$038F27 |
    ASL                                     ;$038F29 |
    STA $03                                 ;$038F2A |
    PHX                                     ;$038F2C |
    LDX.b #$01                              ;$038F2D |
CODE_038F2F:
    LDA $01                                 ;$038F2F |
    STA.w $0301,Y                           ;$038F31 |
    PHX                                     ;$038F34 |
    TXA                                     ;$038F35 |
    ORA $02                                 ;$038F36 |
    TAX                                     ;$038F38 |
    LDA $00                                 ;$038F39 |
    CLC                                     ;$038F3B |
    ADC.w statue_fire_disp_x_038F07,X       ;$038F3C |
    STA.w $0300,Y                           ;$038F3F |
    PLA                                     ;$038F42 |
    PHA                                     ;$038F43 |
    ORA $03                                 ;$038F44 |
    TAX                                     ;$038F46 |
    LDA.w statue_fire_tiles_038F0B,X        ;$038F47 |
    STA.w $0302,Y                           ;$038F4A |
    LDA.w statue_fire_gfx_prop_038F13,X     ;$038F4D |
    LDX $02                                 ;$038F50 |
    BNE CODE_038F56                         ;$038F52 |
    EOR.b #$40                              ;$038F54 |
CODE_038F56:
    ORA.b SpriteYXPPCCCT_64                 ;$038F56 |
    STA.w $0303,Y                           ;$038F58 |
    PLX                                     ;$038F5B |
    INY                                     ;$038F5C |
    INY                                     ;$038F5D |
    INY                                     ;$038F5E |
    INY                                     ;$038F5F |
    DEX                                     ;$038F60 |
    BPL CODE_038F2F                         ;$038F61 |
    PLX                                     ;$038F63 |
    LDY.b #$00                              ;$038F64 |
    LDA.b #$01                              ;$038F66 |
    JSL finish_OAM_write_01B7B3             ;$038F68 |
    RTS                                     ;$038F6C |

boo_stream_frnt_tiles_038F6D:
    db $88,$8C,$8E,$A8,$AA,$AE,$88,$8C

reflecting_fireball_038F75:
    JSR CODE_038FF2                         ;$038F75 |
    BRA CODE_038FA4                         ;$038F78 |

boo_stream_038F7A:
    LDA.b #$00                              ;$038F7A |
    LDY.b SpriteXSpeed_B6,X                 ;$038F7C |
    BPL CODE_038F81                         ;$038F7E |
    INC A                                   ;$038F80 |
CODE_038F81:
    STA.w SpriteDir_157C,X                  ;$038F81 |
    JSL generic_spr_gfx_rt_2_0190B2         ;$038F84 |
    LDY.w SpriteOAMIndex_15EA,X             ;$038F88 |
    LDA.b Frame_14                          ;$038F8B |
    LSR                                     ;$038F8D |
    LSR                                     ;$038F8E |
    LSR                                     ;$038F8F |
    LSR                                     ;$038F90 |
    AND.b #$01                              ;$038F91 |
    STA $00                                 ;$038F93 |
    TXA                                     ;$038F95 |
    AND.b #$03                              ;$038F96 |
    ASL                                     ;$038F98 |
    ORA $00                                 ;$038F99 |
    PHX                                     ;$038F9B |
    TAX                                     ;$038F9C |
    LDA.w boo_stream_frnt_tiles_038F6D,X    ;$038F9D |
    STA.w $0302,Y                           ;$038FA0 |
    PLX                                     ;$038FA3 |
CODE_038FA4:
    LDA.w SpriteStatus_14C8,X               ;$038FA4 |
    CMP.b #!StatusNormal_08                 ;$038FA7 |
    BNE return_038FF1                       ;$038FA9 |
    LDA.b SpriteLock_9D                     ;$038FAB |
    BNE return_038FF1                       ;$038FAD |
    TXA                                     ;$038FAF |
    EOR.b Frame_14                          ;$038FB0 |
    AND.b #$07                              ;$038FB2 |
    ORA.w SpriteOffscreenVert_186C,X        ;$038FB4 |
    BNE CODE_038FC2                         ;$038FB7 |
    LDA.b SpriteNumber_9E,X                 ;$038FB9 |
    CMP.b #!BooStream_B0                    ;$038FBB |
    BNE CODE_038FC2                         ;$038FBD |
    JSR CODE_039020                         ;$038FBF |
CODE_038FC2:
    JSL update_y_no_gravity_01801A          ;$038FC2 |
    JSL update_x_no_gravity_018022          ;$038FC6 |
    JSL sprite_layers_interaction_019138    ;$038FCA |
    LDA.w SpriteBlocked_1588,X              ;$038FCE |
    AND.b #$03                              ;$038FD1 |
    BEQ CODE_038FDC                         ;$038FD3 |
    LDA.b SpriteXSpeed_B6,X                 ;$038FD5 |
    EOR.b #$FF                              ;$038FD7 |
    INC A                                   ;$038FD9 |
    STA.b SpriteXSpeed_B6,X                 ;$038FDA |
CODE_038FDC:
    LDA.w SpriteBlocked_1588,X              ;$038FDC |
    AND.b #$0C                              ;$038FDF |
    BEQ CODE_038FEA                         ;$038FE1 |
    LDA.b SpriteYSpeed_AA,X                 ;$038FE3 |
    EOR.b #$FF                              ;$038FE5 |
    INC A                                   ;$038FE7 |
    STA.b SpriteYSpeed_AA,X                 ;$038FE8 |
CODE_038FEA:
    JSL mario_sprite_interact_01A7DC        ;$038FEA |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$038FEE |
return_038FF1:
    RTS                                     ;$038FF1 |

CODE_038FF2:
    JSL generic_spr_gfx_rt_2_0190B2         ;$038FF2 |
    LDA.b Frame_14                          ;$038FF6 |
    LSR                                     ;$038FF8 |
    LSR                                     ;$038FF9 |
    LDA.b #$04                              ;$038FFA |
    BCC CODE_038FFF                         ;$038FFC |
    ASL                                     ;$038FFE |
CODE_038FFF:
    LDY.b SpriteXSpeed_B6,X                 ;$038FFF |
    BPL CODE_039005                         ;$039001 |
    EOR.b #$40                              ;$039003 |
CODE_039005:
    LDY.b SpriteYSpeed_AA,X                 ;$039005 |
    BMI CODE_03900B                         ;$039007 |
    EOR.b #$80                              ;$039009 |
CODE_03900B:
    STA $00                                 ;$03900B |
    LDY.w SpriteOAMIndex_15EA,X             ;$03900D |
    LDA.b #$AC                              ;$039010 |
    STA.w $0302,Y                           ;$039012 |
    LDA.w $0303,Y                           ;$039015 |
    AND.b #$31                              ;$039018 |
    ORA $00                                 ;$03901A |
    STA.w $0303,Y                           ;$03901C |
    RTS                                     ;$03901F |

CODE_039020:
    LDY.b #$0B                              ;$039020 |
.CODE_039022
    LDA.w MinorSprNumber_17F0,Y             ;$039022 |
    BEQ .CODE_039037                        ;$039025 |
    DEY                                     ;$039027 |
    BPL .CODE_039022                        ;$039028 |
    DEC.w MinorSprSlotIdx_185D              ;$03902A |
    BPL .ADDR_039034                        ;$03902D |
    LDA.b #$0B                              ;$03902F |
    STA.w MinorSprSlotIdx_185D              ;$039031 |
.ADDR_039034
    LDY.w MinorSprSlotIdx_185D              ;$039034 |
.CODE_039037
    LDA.b #!MinorBooStream_0A               ;$039037 |
    STA.w MinorSprNumber_17F0,Y             ;$039039 |
    LDA.b SpriteXPosLow_E4,X                ;$03903C |
    STA.w MinorSprXPosLow_1808,Y            ;$03903E |
    LDA.w SpriteXPosHigh_14E0,X             ;$039041 |
    STA.w MinExtSpriteXPosHigh_18EA,Y       ;$039044 |
    LDA.b SpriteYPosLow_D8,X                ;$039047 |
    STA.w MinorSprYPosLow_17FC,Y            ;$039049 |
    LDA.w SpriteYPosHigh_14D4,X             ;$03904C |
    STA.w MinorSprYPosHigh_1814,Y           ;$03904F |
    LDA.b #$30                              ;$039052 |
    STA.w MinorSprTimer_1850,Y              ;$039054 |
    LDA.b SpriteXSpeed_B6,X                 ;$039057 |
    STA.w MinorSprXSpeed_182C,Y             ;$039059 |
    RTS                                     ;$03905C |

fishin_boo_accel_x_03905D:
    db $01,$FF

fishin_boo_max_speed_x_03905F:
    db $20,$E0

fishin_boo_accel_y_039061:
    db $01,$FF

fishin_boo_max_speed_y_039063:
    db $10,$F0

fishin_boo_039065:
    JSR fishin_boo_gfx_039180               ;$039065 |
    LDA.b SpriteLock_9D                     ;$039068 |
    BNE return_0390EA                       ;$03906A |
    JSL mario_sprite_interact_01A7DC        ;$03906C |
    JSR sub_horz_pos_bnk_3_03B817           ;$039070 |
    STZ.w SpriteAnimation_1602,X            ;$039073 |
    LDA.w SpriteTurnTimer_15AC,X            ;$039076 |
    BEQ CODE_039086                         ;$039079 |
    INC.w SpriteAnimation_1602,X            ;$03907B |
    CMP.b #$10                              ;$03907E |
    BNE CODE_039086                         ;$039080 |
    TYA                                     ;$039082 |
    STA.w SpriteDir_157C,X                  ;$039083 |
CODE_039086:
    TXA                                     ;$039086 |
    ASL                                     ;$039087 |
    ASL                                     ;$039088 |
    ASL                                     ;$039089 |
    ASL                                     ;$03908A |
    ADC.b Frame_13                          ;$03908B |
    AND.b #$3F                              ;$03908D |
    ORA.w SpriteTurnTimer_15AC,X            ;$03908F |
    BNE CODE_039099                         ;$039092 |
    LDA.b #$20                              ;$039094 |
    STA.w SpriteTurnTimer_15AC,X            ;$039096 |
CODE_039099:
    LDA.w SpriteWillAppear_18BF             ;$039099 |
    BEQ CODE_0390A2                         ;$03909C |
    TYA                                     ;$03909E |
    EOR.b #$01                              ;$03909F |
    TAY                                     ;$0390A1 |
CODE_0390A2:
    LDA.b SpriteXSpeed_B6,X                 ;$0390A2 |
    CMP.w fishin_boo_max_speed_x_03905F,Y   ;$0390A4 |
    BEQ CODE_0390AF                         ;$0390A7 |
    CLC                                     ;$0390A9 |
    ADC.w fishin_boo_accel_x_03905D,Y       ;$0390AA |
    STA.b SpriteXSpeed_B6,X                 ;$0390AD |
CODE_0390AF:
    LDA.b Frame_13                          ;$0390AF |
    AND.b #$01                              ;$0390B1 |
    BNE CODE_0390C9                         ;$0390B3 |
    LDA.b SpritePhase_C2,X                  ;$0390B5 |
    AND.b #$01                              ;$0390B7 |
    TAY                                     ;$0390B9 |
    LDA.b SpriteYSpeed_AA,X                 ;$0390BA |
    CLC                                     ;$0390BC |
    ADC.w fishin_boo_accel_y_039061,Y       ;$0390BD |
    STA.b SpriteYSpeed_AA,X                 ;$0390C0 |
    CMP.w fishin_boo_max_speed_y_039063,Y   ;$0390C2 |
    BNE CODE_0390C9                         ;$0390C5 |
    INC.b SpritePhase_C2,X                  ;$0390C7 |
CODE_0390C9:
    LDA.b SpriteXSpeed_B6,X                 ;$0390C9 |
    PHA                                     ;$0390CB |
    LDY.w SpriteWillAppear_18BF             ;$0390CC |
    BNE CODE_0390DC                         ;$0390CF |
    LDA.w Layer1DXPos_17BD                  ;$0390D1 |
    ASL                                     ;$0390D4 |
    ASL                                     ;$0390D5 |
    ASL                                     ;$0390D6 |
    CLC                                     ;$0390D7 |
    ADC.b SpriteXSpeed_B6,X                 ;$0390D8 |
    STA.b SpriteXSpeed_B6,X                 ;$0390DA |
CODE_0390DC:
    JSL update_x_no_gravity_018022          ;$0390DC |
    PLA                                     ;$0390E0 |
    STA.b SpriteXSpeed_B6,X                 ;$0390E1 |
    JSL update_y_no_gravity_01801A          ;$0390E3 |
    JSR CODE_0390F3                         ;$0390E7 |
return_0390EA:
    RTS                                     ;$0390EA |

DATA_0390EB:
    db $1A,$14,$EE,$F8

DATA_0390EF:
    db $00,$00,$FF,$FF

CODE_0390F3:
    LDA.w SpriteDir_157C,X                  ;$0390F3 |
    ASL                                     ;$0390F6 |
    ADC.w SpriteAnimation_1602,X            ;$0390F7 |
    TAY                                     ;$0390FA |
    LDA.b SpriteXPosLow_E4,X                ;$0390FB |
    CLC                                     ;$0390FD |
    ADC.w DATA_0390EB,Y                     ;$0390FE |
    STA $04                                 ;$039101 |
    LDA.w SpriteXPosHigh_14E0,X             ;$039103 |
    ADC.w DATA_0390EF,Y                     ;$039106 |
    STA $0A                                 ;$039109 |
    LDA.b #$04                              ;$03910B |
    STA $06                                 ;$03910D |
    STA $07                                 ;$03910F |
    LDA.b SpriteYPosLow_D8,X                ;$039111 |
    CLC                                     ;$039113 |
    ADC.b #$47                              ;$039114 |
    STA $05                                 ;$039116 |
    LDA.w SpriteYPosHigh_14D4,X             ;$039118 |
    ADC.b #$00                              ;$03911B |
    STA $0B                                 ;$03911D |
    JSL get_mario_hitbox_03B664             ;$03911F |
    JSL check_for_contact_03B72B            ;$039123 |
    BCC return_03912D                       ;$039127 |
    JSL hurt_mario_00F5B7                   ;$039129 |
return_03912D:
    RTS                                     ;$03912D |

fishin_boo_disp_x_03912E:
    db $FB,$05,$00,$F2,$FD,$03,$EA,$EA
    db $EA,$EA,$FB,$05,$00,$FA,$FD,$03
    db $F2,$F2,$F2,$F2,$FB,$05,$00,$0E
    db $03,$FD,$16,$16,$16,$16,$FB,$05
    db $00,$06,$03,$FD,$0E,$0E,$0E,$0E
fishin_boo_disp_y_039156:
    db $0B,$0B,$00,$03,$0F,$0F,$13,$23
    db $33,$43

fishin_boo_tiles_1_039160:
    db $60,$60,$64,$8A,$60,$60,$AC,$AC
    db $AC,$CE

fishin_boo_gfx_prop_03916A:
    db $04,$04,$0D,$09,$04,$04,$0D,$0D
    db $0D,$07

fishin_boo_tiles_2_039174:
    db $CC,$CE,$CC,$CE

DATA_039178:
    db $00,$00,$40,$40

DATA_03917C:
    db $00,$40,$C0,$80

fishin_boo_gfx_039180:
    JSR get_draw_info_bnk_3_03B760          ;$039180 |
    LDA.w SpriteAnimation_1602,X            ;$039183 |
    STA $04                                 ;$039186 |
    LDA.w SpriteDir_157C,X                  ;$039188 |
    STA $02                                 ;$03918B |
    PHX                                     ;$03918D |
    PHY                                     ;$03918E |
    LDX.b #$09                              ;$03918F |
CODE_039191:
    LDA $01                                 ;$039191 |
    CLC                                     ;$039193 |
    ADC.w fishin_boo_disp_y_039156,X        ;$039194 |
    STA.w $0301,Y                           ;$039197 |
    STZ $03                                 ;$03919A |
    LDA.w fishin_boo_tiles_1_039160,X       ;$03919C |
    CPX.b #$09                              ;$03919F |
    BNE CODE_0391B4                         ;$0391A1 |
    LDA.b Frame_14                          ;$0391A3 |
    LSR                                     ;$0391A5 |
    LSR                                     ;$0391A6 |
    PHX                                     ;$0391A7 |
    AND.b #$03                              ;$0391A8 |
    TAX                                     ;$0391AA |
    LDA.w DATA_039178,X                     ;$0391AB |
    STA $03                                 ;$0391AE |
    LDA.w fishin_boo_tiles_2_039174,X       ;$0391B0 |
    PLX                                     ;$0391B3 |
CODE_0391B4:
    STA.w $0302,Y                           ;$0391B4 |
    LDA $02                                 ;$0391B7 |
    CMP.b #$01                              ;$0391B9 |
    LDA.w fishin_boo_gfx_prop_03916A,X      ;$0391BB |
    EOR $03                                 ;$0391BE |
    ORA.b SpriteYXPPCCCT_64                 ;$0391C0 |
    BCS CODE_0391C6                         ;$0391C2 |
    EOR.b #$40                              ;$0391C4 |
CODE_0391C6:
    STA.w $0303,Y                           ;$0391C6 |
    PHX                                     ;$0391C9 |
    LDA $04                                 ;$0391CA |
    BEQ CODE_0391D3                         ;$0391CC |
    TXA                                     ;$0391CE |
    CLC                                     ;$0391CF |
    ADC.b #$0A                              ;$0391D0 |
    TAX                                     ;$0391D2 |
CODE_0391D3:
    LDA $02                                 ;$0391D3 |
    BNE CODE_0391DC                         ;$0391D5 |
    TXA                                     ;$0391D7 |
    CLC                                     ;$0391D8 |
    ADC.b #$14                              ;$0391D9 |
    TAX                                     ;$0391DB |
CODE_0391DC:
    LDA $00                                 ;$0391DC |
    CLC                                     ;$0391DE |
    ADC.w fishin_boo_disp_x_03912E,X        ;$0391DF |
    STA.w $0300,Y                           ;$0391E2 |
    PLX                                     ;$0391E5 |
    INY                                     ;$0391E6 |
    INY                                     ;$0391E7 |
    INY                                     ;$0391E8 |
    INY                                     ;$0391E9 |
    DEX                                     ;$0391EA |
    BPL CODE_039191                         ;$0391EB |
    LDA.b Frame_14                          ;$0391ED |
    LSR                                     ;$0391EF |
    LSR                                     ;$0391F0 |
    LSR                                     ;$0391F1 |
    AND.b #$03                              ;$0391F2 |
    TAX                                     ;$0391F4 |
    PLY                                     ;$0391F5 |
    LDA.w DATA_03917C,X                     ;$0391F6 |
    EOR.w $0313,Y                           ;$0391F9 |
    STA.w $0313,Y                           ;$0391FC |
    STA.w $0327,Y                           ;$0391FF |
    EOR.b #$C0                              ;$039202 |
    STA.w $0317,Y                           ;$039204 |
    STA.w $0323,Y                           ;$039207 |
    PLX                                     ;$03920A |
    LDY.b #$02                              ;$03920B |
    LDA.b #$09                              ;$03920D |
    JSL finish_OAM_write_01B7B3             ;$03920F |
    RTS                                     ;$039213 |

falling_spike_039214:
    JSL generic_spr_gfx_rt_2_0190B2         ;$039214 |
    LDY.w SpriteOAMIndex_15EA,X             ;$039218 |
    LDA.b #$E0                              ;$03921B |
    STA.w $0302,Y                           ;$03921D |
    LDA.w $0301,Y                           ;$039220 |
    DEC A                                   ;$039223 |
    STA.w $0301,Y                           ;$039224 |
    LDA.w SpriteStun_1540,X                 ;$039227 |
    BEQ CODE_039237                         ;$03922A |
    LSR                                     ;$03922C |
    LSR                                     ;$03922D |
    AND.b #$01                              ;$03922E |
    CLC                                     ;$039230 |
    ADC.w $0300,Y                           ;$039231 |
    STA.w $0300,Y                           ;$039234 |
CODE_039237:
    LDA.b SpriteLock_9D                     ;$039237 |
    BNE CODE_03926C                         ;$039239 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03923B |
    JSL update_sprite_pos_01802A            ;$03923E |
    LDA.b SpritePhase_C2,X                  ;$039242 |
    JSL execute_pointer_0086DF              ;$039244 |

.FallingSpikePtrs:
    dw CODE_03924C                          ;$039248 | 0 
    dw CODE_039262                          ;$03924A | 1 

CODE_03924C:
    STZ.b SpriteYSpeed_AA,X                 ;$03924C |
    JSR sub_horz_pos_bnk_3_03B817           ;$03924E |
    LDA $0F                                 ;$039251 |
    CLC                                     ;$039253 |
    ADC.b #$40                              ;$039254 |
    CMP.b #$80                              ;$039256 |
    BCS return_039261                       ;$039258 |
    INC.b SpritePhase_C2,X                  ;$03925A |
    LDA.b #$40                              ;$03925C |
    STA.w SpriteStun_1540,X                 ;$03925E |
return_039261:
    RTS                                     ;$039261 |

CODE_039262:
    LDA.w SpriteStun_1540,X                 ;$039262 |
    BNE CODE_03926C                         ;$039265 |
    JSL mario_sprite_interact_01A7DC        ;$039267 |
    RTS                                     ;$03926B |

CODE_03926C:
    STZ.b SpriteYSpeed_AA,X                 ;$03926C |
    RTS                                     ;$03926E |

crt_eat_blk_speed_x_03926F:
    db $10,$F0,$00,$00,$00

crt_eat_blk_speed_y_039274:
    db $00,$00,$10,$F0,$00

DATA_039279:
    db $00,$00,$01,$00,$02,$00,$00,$00
    db $03,$00,$00

create_eat_block_039284:
    JSL generic_spr_gfx_rt_2_0190B2         ;$039284 |
    LDY.w SpriteOAMIndex_15EA,X             ;$039288 |
    LDA.w $0301,Y                           ;$03928B |
    DEC A                                   ;$03928E |
    STA.w $0301,Y                           ;$03928F |
    LDA.b #$2E                              ;$039292 |
    STA.w $0302,Y                           ;$039294 |
    LDA.w $0303,Y                           ;$039297 |
    AND.b #$3F                              ;$03929A |
    STA.w $0303,Y                           ;$03929C |
    LDY.b #$02                              ;$03929F |
    LDA.b #$00                              ;$0392A1 |
    JSL finish_OAM_write_01B7B3             ;$0392A3 |
    LDY.b #$04                              ;$0392A7 |
    LDA.w BlockSnakeActive_1909             ;$0392A9 |
    CMP.b #$FF                              ;$0392AC |
    BEQ CODE_0392C0                         ;$0392AE |
    LDA.b Frame_13                          ;$0392B0 |
    AND.b #$03                              ;$0392B2 |
    ORA.b SpriteLock_9D                     ;$0392B4 |
    BNE CODE_0392BD                         ;$0392B6 |
    LDA.b #!SFXGrinder_04                   ;$0392B8 |
    STA.w SPCIO1_1DFA                       ;$0392BA |
CODE_0392BD:
    LDY.w SpriteDir_157C,X                  ;$0392BD |
CODE_0392C0:
    LDA.b SpriteLock_9D                     ;$0392C0 |
    BNE return_03932B                       ;$0392C2 |
    LDA.w crt_eat_blk_speed_x_03926F,Y      ;$0392C4 |
    STA.b SpriteXSpeed_B6,X                 ;$0392C7 |
    LDA.w crt_eat_blk_speed_y_039274,Y      ;$0392C9 |
    STA.b SpriteYSpeed_AA,X                 ;$0392CC |
    JSL update_y_no_gravity_01801A          ;$0392CE |
    JSL update_x_no_gravity_018022          ;$0392D2 |
    STZ.w Sprite_1528,X                     ;$0392D6 |
    JSL player_solid_spr_interact_01B44F    ;$0392D9 |
    LDA.w BlockSnakeActive_1909             ;$0392DD |
    CMP.b #$FF                              ;$0392E0 |
    BEQ return_03932B                       ;$0392E2 |
    LDA.b SpriteYPosLow_D8,X                ;$0392E4 |
    ORA.b SpriteXPosLow_E4,X                ;$0392E6 |
    AND.b #$0F                              ;$0392E8 |
    BNE return_03932B                       ;$0392EA |
    LDA.w Sprite_151C,X                     ;$0392EC |
    BNE CODE_03932C                         ;$0392EF |
    DEC.w SpriteAnimationTimer_1570,X       ;$0392F1 |
    BMI CODE_0392F8                         ;$0392F4 |
    BNE CODE_03931F                         ;$0392F6 |
CODE_0392F8:
    LDY.w CurrentPlayer_0DB3                ;$0392F8 |
    LDA.w OWPlayerSubmap_1F11,Y             ;$0392FB |
    CMP.b #$01                              ;$0392FE |
    LDY.w Sprite_1534,X                     ;$039300 |
    INC.w Sprite_1534,X                     ;$039303 |
    LDA.w crt_eat_blk_data_1_0393A4,Y       ;$039306 |
    BCS CODE_03930E                         ;$039309 |
    LDA.w crt_eat_blk_data_2_0393EF,Y       ;$03930B |
CODE_03930E:
    STA.w SpriteAnimation_1602,X            ;$03930E |
    PHA                                     ;$039311 |
    LSR                                     ;$039312 |
    LSR                                     ;$039313 |
    LSR                                     ;$039314 |
    LSR                                     ;$039315 |
    STA.w SpriteAnimationTimer_1570,X       ;$039316 |
    PLA                                     ;$039319 |
    AND.b #$03                              ;$03931A |
    STA.w SpriteDir_157C,X                  ;$03931C |
CODE_03931F:
    LDA.b #!GenUsedBlock_0D                 ;$03931F |
    JSR gen_tile_from_spr1_03938B           ;$039321 |
    LDA.w SpriteAnimation_1602,X            ;$039324 |
    CMP.b #$FF                              ;$039327 |
    BEQ CODE_039387                         ;$039329 |
return_03932B:
    RTS                                     ;$03932B |

CODE_03932C:
    LDA.b #!GenEmpty_02                     ;$03932C |
    JSR gen_tile_from_spr1_03938B           ;$03932E |
    LDA.b #$01                              ;$039331 |
    STA.b SpriteXSpeed_B6,X                 ;$039333 |
    STA.b SpriteYSpeed_AA,X                 ;$039335 |
    JSL sprite_layers_interaction_019138    ;$039337 |
    LDA.w SpriteBlocked_1588,X              ;$03933B |
    PHA                                     ;$03933E |
    LDA.b #$FF                              ;$03933F |
    STA.b SpriteXSpeed_B6,X                 ;$039341 |
    STA.b SpriteYSpeed_AA,X                 ;$039343 |
    LDA.b SpriteXPosLow_E4,X                ;$039345 |
    PHA                                     ;$039347 |
    SEC                                     ;$039348 |
    SBC.b #$01                              ;$039349 |
    STA.b SpriteXPosLow_E4,X                ;$03934B |
    LDA.w SpriteXPosHigh_14E0,X             ;$03934D |
    PHA                                     ;$039350 |
    SBC.b #$00                              ;$039351 |
    STA.w SpriteXPosHigh_14E0,X             ;$039353 |
    LDA.b SpriteYPosLow_D8,X                ;$039356 |
    PHA                                     ;$039358 |
    SEC                                     ;$039359 |
    SBC.b #$01                              ;$03935A |
    STA.b SpriteYPosLow_D8,X                ;$03935C |
    LDA.w SpriteYPosHigh_14D4,X             ;$03935E |
    PHA                                     ;$039361 |
    SBC.b #$00                              ;$039362 |
    STA.w SpriteYPosHigh_14D4,X             ;$039364 |
    JSL sprite_layers_interaction_019138    ;$039367 |
    PLA                                     ;$03936B |
    STA.w SpriteYPosHigh_14D4,X             ;$03936C |
    PLA                                     ;$03936F |
    STA.b SpriteYPosLow_D8,X                ;$039370 |
    PLA                                     ;$039372 |
    STA.w SpriteXPosHigh_14E0,X             ;$039373 |
    PLA                                     ;$039376 |
    STA.b SpriteXPosLow_E4,X                ;$039377 |
    PLA                                     ;$039379 |
    ORA.w SpriteBlocked_1588,X              ;$03937A |
    BEQ CODE_039387                         ;$03937D |
    TAY                                     ;$03937F |
    LDA.w DATA_039279,Y                     ;$039380 |
    STA.w SpriteDir_157C,X                  ;$039383 |
    RTS                                     ;$039386 |

CODE_039387:
    STZ.w SpriteStatus_14C8,X               ;$039387 |
    RTS                                     ;$03938A |

gen_tile_from_spr1_03938B:
    STA.b TileGenerate_9C                   ;$03938B |
    LDA.b SpriteXPosLow_E4,X                ;$03938D |
    STA.b InteractionPtXPos_9A              ;$03938F |
    LDA.w SpriteXPosHigh_14E0,X             ;$039391 |
    STA.b InteractionPtXPos_9A+1            ;$039394 |
    LDA.b SpriteYPosLow_D8,X                ;$039396 |
    STA.b InteractionPtYPos_98              ;$039398 |
    LDA.w SpriteYPosHigh_14D4,X             ;$03939A |
    STA.b InteractionPtYPos_98+1            ;$03939D |
    JSL generate_tile_00BEB0                ;$03939F |
    RTS                                     ;$0393A3 |

crt_eat_blk_data_1_0393A4:
    db $10,$13,$10,$13,$10,$13,$10,$13
    db $10,$13,$10,$13,$10,$13,$10,$13
    db $F0,$F0,$20,$12,$10,$12,$10,$12
    db $10,$12,$10,$12,$10,$12,$10,$12
    db $D0,$C3,$F1,$21,$22,$F1,$F1,$51
    db $43,$10,$13,$10,$13,$10,$13,$F0
    db $F0,$F0,$60,$32,$60,$32,$71,$32
    db $60,$32,$61,$32,$70,$33,$10,$33
    db $10,$33,$10,$33,$10,$33,$F0,$10
    db $F2,$52,$FF

crt_eat_blk_data_2_0393EF:
    db $80,$13,$10,$13,$10,$13,$10,$13
    db $60,$23,$20,$23,$B0,$22,$A1,$22
    db $A0,$22,$A1,$22,$C0,$13,$10,$13
    db $10,$13,$10,$13,$10,$13,$10,$13
    db $10,$13,$F0,$F0,$F0,$52,$50,$33
    db $50,$32,$50,$33,$50,$22,$50,$33
    db $F0,$50,$82,$FF

wooden_spike_039423:
    JSR wood_spike_gfx_0394CF               ;$039423 |
    LDA.b SpriteLock_9D                     ;$039426 |
    BNE return_039440                       ;$039428 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03942A |
    JSR CODE_039488                         ;$03942D |
    LDA.b SpritePhase_C2,X                  ;$039430 |
    AND.b #$03                              ;$039432 |
    JSL execute_pointer_0086DF              ;$039434 |

.WoodenSpikePtrs:
    dw CODE_039458                          ;$039438 | 0 retracting
    dw CODE_03944E                          ;$03943A | 1 waiting to extend
    dw CODE_039441                          ;$03943C | 2 extending
    dw CODE_03946B                          ;$03943E | 3 waiting to retract

return_039440:
    RTS                                     ;$039440 |

CODE_039441:
    LDA.w SpriteStun_1540,X                 ;$039441 |
    BEQ CODE_03944A                         ;$039444 |
    LDA.b #$20                              ;$039446 |
    BRA CODE_039475                         ;$039448 |

CODE_03944A:
    LDA.b #$30                              ;$03944A |
    BRA set_timer_next_state_039465         ;$03944C |

CODE_03944E:
    LDA.w SpriteStun_1540,X                 ;$03944E |
    BNE return_039457                       ;$039451 |
    LDA.b #$18                              ;$039453 |
    BRA set_timer_next_state_039465         ;$039455 |

return_039457:
    RTS                                     ;$039457 |

CODE_039458:
    LDA.w SpriteStun_1540,X                 ;$039458 |
    BEQ CODE_039463                         ;$03945B |
    LDA.b #$F0                              ;$03945D |
    JSR CODE_039475                         ;$03945F |
    RTS                                     ;$039462 |

CODE_039463:
    LDA.b #$30                              ;$039463 |
set_timer_next_state_039465:
    STA.w SpriteStun_1540,X                 ;$039465 |
    INC.b SpritePhase_C2,X                  ;$039468 |
    RTS                                     ;$03946A |

CODE_03946B:
    LDA.w SpriteStun_1540,X                 ;$03946B |
    BNE return_039474                       ;$03946E |
    LDA.b #$2F                              ;$039470 |
    BRA set_timer_next_state_039465         ;$039472 |

return_039474:
    RTS                                     ;$039474 |

CODE_039475:
    LDY.w Sprite_151C,X                     ;$039475 |
    BEQ CODE_03947D                         ;$039478 |
    EOR.b #$FF                              ;$03947A |
    INC A                                   ;$03947C |
CODE_03947D:
    STA.b SpriteYSpeed_AA,X                 ;$03947D |
    JSL update_y_no_gravity_01801A          ;$03947F |
    RTS                                     ;$039483 |

DATA_039484:
    db $01,$FF

DATA_039486:
    db $00,$FF

CODE_039488:
    JSL mario_sprite_interact_01A7DC        ;$039488 |
    BCC return_0394B0                       ;$03948C |
    JSR sub_horz_pos_bnk_3_03B817           ;$03948E |
    LDA $0F                                 ;$039491 |
    CLC                                     ;$039493 |
    ADC.b #$04                              ;$039494 |
    CMP.b #$08                              ;$039496 |
    BCS CODE_03949F                         ;$039498 |
    JSL hurt_mario_00F5B7                   ;$03949A |
    RTS                                     ;$03949E |

CODE_03949F:
    LDA.b PlayerXPos_94                     ;$03949F |
    CLC                                     ;$0394A1 |
    ADC.w DATA_039484,Y                     ;$0394A2 |
    STA.b PlayerXPos_94                     ;$0394A5 |
    LDA.b PlayerXPos_94+1                   ;$0394A7 |
    ADC.w DATA_039486,Y                     ;$0394A9 |
    STA.b PlayerXPos_94+1                   ;$0394AC |
    STZ.b PlayerXSpeed_7B                   ;$0394AE |
return_0394B0:
    RTS                                     ;$0394B0 |

wood_spike_disp_y_0394B1:
    db $00,$10,$20,$30,$40,$40,$30,$20
    db $10,$00

wood_spike_tiles_0394BB:
    db $6A,$6A,$6A,$6A,$4A,$6A,$6A,$6A
    db $6A,$4A

wood_spike_gfx_prop_0394C5:
    db $81,$81,$81,$81,$81,$01,$01,$01
    db $01,$01

wood_spike_gfx_0394CF:
    JSR get_draw_info_bnk_3_03B760          ;$0394CF |
    STZ $02                                 ;$0394D2 |
    LDA.b SpriteNumber_9E,X                 ;$0394D4 |
    CMP.b #!WoodenSpikeUp_AD                ;$0394D6 |
    BNE CODE_0394DE                         ;$0394D8 |
    LDA.b #$05                              ;$0394DA |
    STA $02                                 ;$0394DC |
CODE_0394DE:
    PHX
    LDX.b #$04                              ;$0394DF |
wood_spike_gfx_loop_st_0394E1:
    PHX
    TXA                                     ;$0394E2 |
    CLC                                     ;$0394E3 |
    ADC $02                                 ;$0394E4 |
    TAX                                     ;$0394E6 |
    LDA $00                                 ;$0394E7 |
    STA.w $0300,Y                           ;$0394E9 |
    LDA $01                                 ;$0394EC |
    CLC                                     ;$0394EE |
    ADC.w wood_spike_disp_y_0394B1,X        ;$0394EF |
    STA.w $0301,Y                           ;$0394F2 |
    LDA.w wood_spike_tiles_0394BB,X         ;$0394F5 |
    STA.w $0302,Y                           ;$0394F8 |
    LDA.w wood_spike_gfx_prop_0394C5,X      ;$0394FB |
    STA.w $0303,Y                           ;$0394FE |
    INY                                     ;$039501 |
    INY                                     ;$039502 |
    INY                                     ;$039503 |
    INY                                     ;$039504 |
    PLX                                     ;$039505 |
    DEX                                     ;$039506 |
    BPL wood_spike_gfx_loop_st_0394E1       ;$039507 |
    PLX                                     ;$039509 |
    LDY.b #$02                              ;$03950A |
    LDA.b #$04                              ;$03950C |
    JSL finish_OAM_write_01B7B3             ;$03950E |
    RTS                                     ;$039512 |

rex_speed_039513:
    db $08,$F8,$10,$F0

rex_main_rt_039517:
    JSR rex_gfx_rt_03967E                   ;$039517 |
    LDA.w SpriteStatus_14C8,X               ;$03951A |
    CMP.b #!StatusNormal_08                 ;$03951D |
    BNE rex_return_039533                   ;$03951F |
    LDA.b SpriteLock_9D                     ;$039521 |
    BNE rex_return_039533                   ;$039523 |
    LDA.w SpriteLava_1558,X                 ;$039525 |
    BEQ rex_alive_039534                    ;$039528 |
    STA.w SpriteOnTongue_15D0,X             ;$03952A |
    DEC A                                   ;$03952D |
    BNE rex_return_039533                   ;$03952E |
    STZ.w SpriteStatus_14C8,X               ;$039530 |
rex_return_039533:
    RTS                                     ;$039533 |

rex_alive_039534:
    JSR sub_offscreen_0_bnk_3_03B85D        ;$039534 |
    INC.w SpriteAnimationTimer_1570,X       ;$039537 |
    LDA.w SpriteAnimationTimer_1570,X       ;$03953A |
    LSR                                     ;$03953D |
    LSR                                     ;$03953E |
    LDY.b SpritePhase_C2,X                  ;$03953F |
    BEQ CODE_03954A                         ;$039541 |
    AND.b #$01                              ;$039543 |
    CLC                                     ;$039545 |
    ADC.b #$03                              ;$039546 |
    BRA CODE_03954D                         ;$039548 |

CODE_03954A:
    LSR                                     ;$03954A |
    AND.b #$01                              ;$03954B |
CODE_03954D:
    STA.w SpriteAnimation_1602,X            ;$03954D |
    LDA.w SpriteBlocked_1588,X              ;$039550 |
    AND.b #$04                              ;$039553 |
    BEQ rex_in_air_039569                   ;$039555 |
    LDA.b #$10                              ;$039557 |
    STA.b SpriteYSpeed_AA,X                 ;$039559 |
    LDY.w SpriteDir_157C,X                  ;$03955B |
    LDA.b SpritePhase_C2,X                  ;$03955E |
    BEQ rex_no_adjust_speed_039564          ;$039560 |
    INY                                     ;$039562 |
    INY                                     ;$039563 |
rex_no_adjust_speed_039564:
    LDA.w rex_speed_039513,Y                ;$039564 |
    STA.b SpriteXSpeed_B6,X                 ;$039567 |
rex_in_air_039569:
    LDA.w SpriteDisableTimer_1FE2,X         ;$039569 |
    BNE rex_half_smushed_039572             ;$03956C |
    JSL update_sprite_pos_01802A            ;$03956E |
rex_half_smushed_039572:
    LDA.w SpriteBlocked_1588,X              ;$039572 |
    AND.b #$03                              ;$039575 |
    BEQ CODE_039581                         ;$039577 |
    LDA.w SpriteDir_157C,X                  ;$039579 |
    EOR.b #$01                              ;$03957C |
    STA.w SpriteDir_157C,X                  ;$03957E |
CODE_039581:
    JSL sprite_sprite_interact_018032       ;$039581 |
    JSL mario_sprite_interact_01A7DC        ;$039585 |
    BCC no_rex_contact_0395DD               ;$039589 |
    LDA.w StarTimer_1490                    ;$03958B |
    BNE rex_star_kill_0395F2                ;$03958E |
    LDA.w SpritePlayerContact_154C,X        ;$039590 |
    BNE no_rex_contact_0395DD               ;$039593 |
    LDA.b #$08                              ;$039595 |
    STA.w SpritePlayerContact_154C,X        ;$039597 |
    LDA.b PlayerYSpeed_7D                   ;$03959A |
    CMP.b #$10                              ;$03959C |
    BMI rex_wins_0395CA                     ;$03959E |
mario_beats_rex_0395A0:
    JSR rex_points_039628                   ;$0395A0 |
    JSL boost_mario_speed_01AA33            ;$0395A3 |
    JSL display_contact_gfx_01AB99          ;$0395A7 |
    LDA.w SpinJumpFlag_140D                 ;$0395AB |
    ORA.w RidingYoshi_187A                  ;$0395AE |
    BNE rex_spin_kill_0395DE                ;$0395B1 |
    INC.b SpritePhase_C2,X                  ;$0395B3 |
    LDA.b SpritePhase_C2,X                  ;$0395B5 |
    CMP.b #$02                              ;$0395B7 |
    BNE smush_rex_0395C1                    ;$0395B9 |
    LDA.b #$20                              ;$0395BB |
    STA.w SpriteLava_1558,X                 ;$0395BD |
    RTS                                     ;$0395C0 |

smush_rex_0395C1:
    LDA.b #$0C                              ;$0395C1 |
    STA.w SpriteDisableTimer_1FE2,X         ;$0395C3 |
    STZ.w dscccccc_1662,X                   ;$0395C6 |
    RTS                                     ;$0395C9 |

rex_wins_0395CA:
    LDA.w FlashingTimer_1497                ;$0395CA |
    ORA.w RidingYoshi_187A                  ;$0395CD |
    BNE no_rex_contact_0395DD               ;$0395D0 |
    JSR sub_horz_pos_bnk_3_03B817           ;$0395D2 |
    TYA                                     ;$0395D5 |
    STA.w SpriteDir_157C,X                  ;$0395D6 |
    JSL hurt_mario_00F5B7                   ;$0395D9 |
no_rex_contact_0395DD:
    RTS                                     ;$0395DD |

rex_spin_kill_0395DE:
    LDA.b #!StatusSpinkill_04               ;$0395DE |
    STA.w SpriteStatus_14C8,X               ;$0395E0 |
    LDA.b #$1F                              ;$0395E3 |
    STA.w SpriteStun_1540,X                 ;$0395E5 |
    JSL create_4_spinjump_stars_07FC3B      ;$0395E8 |
    LDA.b #!SFXSpinJumpKill_08              ;$0395EC |
    STA.w SPCIO0_1DF9                       ;$0395EE |
    RTS                                     ;$0395F1 |

rex_star_kill_0395F2:
    LDA.b #$02                              ;$0395F2 |
    STA.w SpriteStatus_14C8,X               ;$0395F4 |
    LDA.b #$D0                              ;$0395F7 |
    STA.b SpriteYSpeed_AA,X                 ;$0395F9 |
    JSR sub_horz_pos_bnk_3_03B817           ;$0395FB |
    LDA.w rex_killed_speed_039625,Y         ;$0395FE |
    STA.b SpriteXSpeed_B6,X                 ;$039601 |
    INC.w StarKillCounter_18D2              ;$039603 |
    LDA.w StarKillCounter_18D2              ;$039606 |
    CMP.b #$08                              ;$039609 |
    BCC ADDR_039612                         ;$03960B |
    LDA.b #$08                              ;$03960D |
    STA.w StarKillCounter_18D2              ;$03960F |
ADDR_039612:
    JSL give_points_02ACE5                  ;$039612 |
    LDY.w StarKillCounter_18D2              ;$039616 |
    CPY.b #$08                              ;$039619 |
    BCS return_039623                       ;$03961B |
    LDA.w rex_sfx_038000-1,Y                ;$03961D |
    STA.w SPCIO0_1DF9                       ;$039620 |
return_039623:
    RTS                                     ;$039623 |

    RTS                                     ;$039624 |

rex_killed_speed_039625:
    db $F0,$10

    RTS                                     ;$039627 |

rex_points_039628:
    PHY
    LDA.w SpriteStompCounter_1697           ;$039629 |
    CLC                                     ;$03962C |
    ADC.w SpriteKill_1626,X                 ;$03962D |
    INC.w SpriteStompCounter_1697           ;$039630 |
    TAY                                     ;$039633 |
    INY                                     ;$039634 |
    CPY.b #$08                              ;$039635 |
    BCS CODE_03963F                         ;$039637 |
    LDA.w rex_sfx_038000-1,Y                ;$039639 |
    STA.w SPCIO0_1DF9                       ;$03963C |
CODE_03963F:
    TYA                                     ;$03963F |
    CMP.b #$08                              ;$039640 |
    BCC CODE_039646                         ;$039642 |
    LDA.b #$08                              ;$039644 |
CODE_039646:
    JSL give_points_02ACE5                  ;$039646 |
    PLY                                     ;$03964A |
    RTS                                     ;$03964B |

rex_tile_disp_x_03964C:
    db $FC,$00,$FC,$00,$FE,$00,$00,$00
    db $00,$00,$00,$08,$04,$00,$04,$00
    db $02,$00,$00,$00,$00,$00,$08,$00
rex_tile_disp_y_039664:
    db $F1,$00,$F0,$00,$F8,$00,$00,$00
    db $00,$00,$08,$08

rex_tiles_039670:
    db $8A,$AA,$8A,$AC,$8A,$AA,$8C,$8C
    db $A8,$A8,$A2,$B2

rex_gfx_prop_03967C:
    db $47,$07

rex_gfx_rt_03967E:
    LDA.w SpriteLava_1558,X                 ;$03967E |
    BEQ rex_gfx_alive_039688                ;$039681 |
    LDA.b #$05                              ;$039683 |
    STA.w SpriteAnimation_1602,X            ;$039685 |
rex_gfx_alive_039688:
    LDA.w SpriteDisableTimer_1FE2,X         ;$039688 |
    BEQ rex_not_half_smushed_039692         ;$03968B |
    LDA.b #$02                              ;$03968D |
    STA.w SpriteAnimation_1602,X            ;$03968F |
rex_not_half_smushed_039692:
    JSR get_draw_info_bnk_3_03B760          ;$039692 |
    LDA.w SpriteAnimation_1602,X            ;$039695 |
    ASL                                     ;$039698 |
    STA $03                                 ;$039699 |
    LDA.w SpriteDir_157C,X                  ;$03969B |
    STA $02                                 ;$03969E |
    PHX                                     ;$0396A0 |
    LDX.b #$01                              ;$0396A1 |
rex_gfx_loop_start_0396A3:
    PHX
    TXA                                     ;$0396A4 |
    ORA $03                                 ;$0396A5 |
    PHA                                     ;$0396A7 |
    LDX $02                                 ;$0396A8 |
    BNE rex_face_left_0396AF                ;$0396AA |
    CLC                                     ;$0396AC |
    ADC.b #$0C                              ;$0396AD |
rex_face_left_0396AF:
    TAX                                     ;$0396AF |
    LDA $00                                 ;$0396B0 |
    CLC                                     ;$0396B2 |
    ADC.w rex_tile_disp_x_03964C,X          ;$0396B3 |
    STA.w $0300,Y                           ;$0396B6 |
    PLX                                     ;$0396B9 |
    LDA $01                                 ;$0396BA |
    CLC                                     ;$0396BC |
    ADC.w rex_tile_disp_y_039664,X          ;$0396BD |
    STA.w $0301,Y                           ;$0396C0 |
    LDA.w rex_tiles_039670,X                ;$0396C3 |
    STA.w $0302,Y                           ;$0396C6 |
    LDX $02                                 ;$0396C9 |
    LDA.w rex_gfx_prop_03967C,X             ;$0396CB |
    ORA.b SpriteYXPPCCCT_64                 ;$0396CE |
    STA.w $0303,Y                           ;$0396D0 |
    TYA                                     ;$0396D3 |
    LSR                                     ;$0396D4 |
    LSR                                     ;$0396D5 |
    LDX $03                                 ;$0396D6 |
    CPX.b #$0A                              ;$0396D8 |
    TAX                                     ;$0396DA |
    LDA.b #$00                              ;$0396DB |
    BCS rex8x_8_tile_0396E1                 ;$0396DD |
    LDA.b #$02                              ;$0396DF |
rex8x_8_tile_0396E1:
    STA.w OAMTileSize_0420+$40,X            ;$0396E1 | $0460,X
    PLX                                     ;$0396E4 |
    INY                                     ;$0396E5 |
    INY                                     ;$0396E6 |
    INY                                     ;$0396E7 |
    INY                                     ;$0396E8 |
    DEX                                     ;$0396E9 |
    BPL rex_gfx_loop_start_0396A3           ;$0396EA |
    PLX                                     ;$0396EC |
    LDY.b #$FF                              ;$0396ED |
    LDA.b #$01                              ;$0396EF |
    JSL finish_OAM_write_01B7B3             ;$0396F1 |
    RTS                                     ;$0396F5 |

fishbone_0396F6:
    JSR fishbone_gfx_03978C                 ;$0396F6 |
    LDA.b SpriteLock_9D                     ;$0396F9 |
    BNE return_03972A                       ;$0396FB |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$0396FD |
    JSL mario_sprite_interact_01A7DC        ;$039700 |
    JSL update_x_no_gravity_018022          ;$039704 |
    TXA                                     ;$039708 |
    ASL                                     ;$039709 |
    ASL                                     ;$03970A |
    ASL                                     ;$03970B |
    ASL                                     ;$03970C |
    ADC.b Frame_13                          ;$03970D |
    AND.b #$7F                              ;$03970F |
    BNE CODE_039720                         ;$039711 |
    JSL get_RNG_01ACF7                      ;$039713 |
    AND.b #$01                              ;$039717 |
    BNE CODE_039720                         ;$039719 |
    LDA.b #$0C                              ;$03971B |
    STA.w SpriteLava_1558,X                 ;$03971D |
CODE_039720:
    LDA.b SpritePhase_C2,X                  ;$039720 |
    JSL execute_pointer_0086DF              ;$039722 |

fishbone_ptrs_039726:
    dw CODE_03972F                          ;$039726 | 0 boosting
    dw CODE_03975E                          ;$039728 | 1 decelerating

return_03972A:
    RTS                                     ;$03972A |

fishbone_max_speed_03972B:
    db $10,$F0

fishbone_acceler_03972D:
    db $01,$FF

CODE_03972F:
    INC.w SpriteAnimationTimer_1570,X       ;$03972F |
    LDA.w SpriteAnimationTimer_1570,X       ;$039732 |
    NOP                                     ;$039735 |
    LSR                                     ;$039736 |
    AND.b #$01                              ;$039737 |
    STA.w SpriteAnimation_1602,X            ;$039739 |
    LDA.w SpriteStun_1540,X                 ;$03973C |
    BEQ CODE_039756                         ;$03973F |
    AND.b #$01                              ;$039741 |
    BNE return_039755                       ;$039743 |
    LDY.w SpriteDir_157C,X                  ;$039745 |
    LDA.b SpriteXSpeed_B6,X                 ;$039748 |
    CMP.w fishbone_max_speed_03972B,Y       ;$03974A |
    BEQ return_039755                       ;$03974D |
    CLC                                     ;$03974F |
    ADC.w fishbone_acceler_03972D,Y         ;$039750 |
    STA.b SpriteXSpeed_B6,X                 ;$039753 |
return_039755:
    RTS                                     ;$039755 |

CODE_039756:
    INC.b SpritePhase_C2,X                  ;$039756 |
    LDA.b #$30                              ;$039758 |
    STA.w SpriteStun_1540,X                 ;$03975A |
    RTS                                     ;$03975D |

CODE_03975E:
    STZ.w SpriteAnimation_1602,X            ;$03975E |
    LDA.w SpriteStun_1540,X                 ;$039761 |
    BEQ CODE_039776                         ;$039764 |
    AND.b #$03                              ;$039766 |
    BNE return_039775                       ;$039768 |
    LDA.b SpriteXSpeed_B6,X                 ;$03976A |
    BEQ return_039775                       ;$03976C |
    BPL CODE_039773                         ;$03976E |
    INC.b SpriteXSpeed_B6,X                 ;$039770 |
    RTS                                     ;$039772 |

CODE_039773:
    DEC.b SpriteXSpeed_B6,X                 ;$039773 |
return_039775:
    RTS                                     ;$039775 |

CODE_039776:
    STZ.b SpritePhase_C2,X                  ;$039776 |
    LDA.b #$30                              ;$039778 |
    STA.w SpriteStun_1540,X                 ;$03977A |
    RTS                                     ;$03977D |

fishbone_disp_x_03977E:
    db $F8,$F8,$10,$10

fishbone_disp_y_039782:
    db $00,$08

fishbone_gfx_prop_039784:
    db $4D,$CD,$0D,$8D

fishbone_tail_tiles_039788:
    db $A3,$A3,$B3,$B3

fishbone_gfx_03978C:
    JSL generic_spr_gfx_rt_2_0190B2         ;$03978C |
    LDY.w SpriteOAMIndex_15EA,X             ;$039790 |
    LDA.w SpriteLava_1558,X                 ;$039793 |
    CMP.b #$01                              ;$039796 |
    LDA.b #$A6                              ;$039798 |
    BCC CODE_03979E                         ;$03979A |
    LDA.b #$A8                              ;$03979C |
CODE_03979E:
    STA.w $0302,Y                           ;$03979E |
    JSR get_draw_info_bnk_3_03B760          ;$0397A1 |
    LDA.w SpriteDir_157C,X                  ;$0397A4 |
    ASL                                     ;$0397A7 |
    STA $02                                 ;$0397A8 |
    LDA.w SpriteAnimation_1602,X            ;$0397AA |
    ASL                                     ;$0397AD |
    STA $03                                 ;$0397AE |
    LDA.w SpriteOAMIndex_15EA,X             ;$0397B0 |
    CLC                                     ;$0397B3 |
    ADC.b #$04                              ;$0397B4 |
    STA.w SpriteOAMIndex_15EA,X             ;$0397B6 |
    TAY                                     ;$0397B9 |
    PHX                                     ;$0397BA |
    LDX.b #$01                              ;$0397BB |
CODE_0397BD:
    LDA $01                                 ;$0397BD |
    CLC                                     ;$0397BF |
    ADC.w fishbone_disp_y_039782,X          ;$0397C0 |
    STA.w $0301,Y                           ;$0397C3 |
    PHX                                     ;$0397C6 |
    TXA                                     ;$0397C7 |
    ORA $02                                 ;$0397C8 |
    TAX                                     ;$0397CA |
    LDA $00                                 ;$0397CB |
    CLC                                     ;$0397CD |
    ADC.w fishbone_disp_x_03977E,X          ;$0397CE |
    STA.w $0300,Y                           ;$0397D1 |
    LDA.w fishbone_gfx_prop_039784,X        ;$0397D4 |
    ORA.b SpriteYXPPCCCT_64                 ;$0397D7 |
    STA.w $0303,Y                           ;$0397D9 |
    PLA                                     ;$0397DC |
    PHA                                     ;$0397DD |
    ORA $03                                 ;$0397DE |
    TAX                                     ;$0397E0 |
    LDA.w fishbone_tail_tiles_039788,X      ;$0397E1 |
    STA.w $0302,Y                           ;$0397E4 |
    PLX                                     ;$0397E7 |
    INY                                     ;$0397E8 |
    INY                                     ;$0397E9 |
    INY                                     ;$0397EA |
    INY                                     ;$0397EB |
    DEX                                     ;$0397EC |
    BPL CODE_0397BD                         ;$0397ED |
    PLX                                     ;$0397EF |
    LDY.b #$00                              ;$0397F0 |
    LDA.b #$02                              ;$0397F2 |
    JSL finish_OAM_write_01B7B3             ;$0397F4 |
    RTS                                     ;$0397F8 |

CODE_0397F9:
    STA $01                                 ;$0397F9 |
    PHX                                     ;$0397FB |
    PHY                                     ;$0397FC |
    JSR sub_vert_pos_bnk_3_03B829           ;$0397FD |
    STY $02                                 ;$039800 |
    LDA $0E                                 ;$039802 | Scratch address is possibly uninitialized
    BPL CODE_03980B                         ;$039804 |
    EOR.b #$FF                              ;$039806 |
    CLC                                     ;$039808 |
    ADC.b #$01                              ;$039809 |
CODE_03980B:
    STA $0C                                 ;$03980B |
    JSR sub_horz_pos_bnk_3_03B817           ;$03980D |
    STY $03                                 ;$039810 |
    LDA $0F                                 ;$039812 |
    BPL CODE_03981B                         ;$039814 |
    EOR.b #$FF                              ;$039816 |
    CLC                                     ;$039818 |
    ADC.b #$01                              ;$039819 |
CODE_03981B:
    STA $0D                                 ;$03981B |
    LDY.b #$00                              ;$03981D |
    LDA $0D                                 ;$03981F |
    CMP $0C                                 ;$039821 |
    BCS CODE_03982E                         ;$039823 |
    INY                                     ;$039825 |
    PHA                                     ;$039826 |
    LDA $0C                                 ;$039827 |
    STA $0D                                 ;$039829 |
    PLA                                     ;$03982B |
    STA $0C                                 ;$03982C |
CODE_03982E:
    LDA.b #$00                              ;$03982E |
    STA $0B                                 ;$039830 |
    STA $00                                 ;$039832 |
    LDX $01                                 ;$039834 |
CODE_039836:
    LDA $0B                                 ;$039836 |
    CLC                                     ;$039838 |
    ADC $0C                                 ;$039839 |
    CMP $0D                                 ;$03983B |
    BCC CODE_039843                         ;$03983D |
    SBC $0D                                 ;$03983F |
    INC $00                                 ;$039841 |
CODE_039843:
    STA $0B                                 ;$039843 |
    DEX                                     ;$039845 |
    BNE CODE_039836                         ;$039846 |
    TYA                                     ;$039848 |
    BEQ CODE_039855                         ;$039849 |
    LDA $00                                 ;$03984B |
    PHA                                     ;$03984D |
    LDA $01                                 ;$03984E |
    STA $00                                 ;$039850 |
    PLA                                     ;$039852 |
    STA $01                                 ;$039853 |
CODE_039855:
    LDA $00                                 ;$039855 |
    LDY $02                                 ;$039857 |
    BEQ CODE_039862                         ;$039859 |
    EOR.b #$FF                              ;$03985B |
    CLC                                     ;$03985D |
    ADC.b #$01                              ;$03985E |
    STA $00                                 ;$039860 |
CODE_039862:
    LDA $01                                 ;$039862 |
    LDY $03                                 ;$039864 |
    BEQ CODE_03986F                         ;$039866 |
    EOR.b #$FF                              ;$039868 |
    CLC                                     ;$03986A |
    ADC.b #$01                              ;$03986B |
    STA $01                                 ;$03986D |
CODE_03986F:
    PLY
    PLX                                     ;$039870 |
    RTS                                     ;$039871 |

reznor_init_039872:
    CPX.b #$07                              ;$039872 |
    BNE +                                   ;$039874 |\ skip if not slot 7 (main Reznor)
    LDA.b #$04                              ;$039876 ||
    STA.b SpritePhase_C2,X                  ;$039878 ||
    JSL init_mode7_bosses_03DD7D            ;$03987A |/
+   JSL get_RNG_01ACF7                      ;$03987E |
    STA.w SpriteAnimationTimer_1570,X       ;$039882 |
    RTL                                     ;$039885 |

reznor_start_pos_lo_039886:
    db $00,$80,$00,$80

reznor_start_pos_hi_03988A:
    db $00,$00,$01,$01

rebound_speed_x_03988E:
    db $20,$E0

reznor_039890:
    INC.w ReznorOAMIndex_140F               ;$039890 |
    LDA.b SpriteLock_9D                     ;$039893 |
    BEQ .ReznorNotLocked                    ;$039895 |
    JMP draw_reznor_039A7B                  ;$039897 |

.ReznorNotLocked:
    CPX.b #$07                              ;$03989A |
    BNE .CODE_039910                        ;$03989C |
    PHX                                     ;$03989E |
    JSL CODE_03D70C                         ;$03989F |
..ReznorSignCode:
    LDA.b #$80                              ;$0398A3 |
    STA.b Mode7CenterX_2A                   ;$0398A5 |
    STZ.b Mode7CenterX_2A+1                 ;$0398A7 |
    LDX.b #$00                              ;$0398A9 |
    LDA.b #$C0                              ;$0398AB |
    STA.b SpriteXPosLow_E4                  ;$0398AD | NOTE: hardcoded slot 0
    STZ.w SpriteXPosHigh_14E0               ;$0398AF | NOTE: hardcoded slot 0
    LDA.b #$B2                              ;$0398B2 |
    STA.b SpriteYPosLow_D8                  ;$0398B4 | NOTE: hardcoded slot 0
    STZ.w SpriteYPosHigh_14D4               ;$0398B6 | NOTE: hardcoded slot 0
    LDA.b #$2C                              ;$0398B9 |
    STA.w Mode7TileIndex_1BA2               ;$0398BB |
    JSL CODE_03DEDF                         ;$0398BE |
    PLX                                     ;$0398C2 |
    REP #$20                                ;$0398C3 | A->16
    LDA.b Mode7Angle_36                     ;$0398C5 |
    CLC                                     ;$0398C7 |
    ADC.w #$0001                            ;$0398C8 |
    AND.w #$01FF                            ;$0398CB |
    STA.b Mode7Angle_36                     ;$0398CE |
    SEP #$20                                ;$0398D0 | A->8
    CPX.b #$07                              ;$0398D2 |
    BNE .CODE_039910                        ;$0398D4 |
    LDA.w Sprite_163E,X                     ;$0398D6 |
    BEQ .ReznorNoLevelEnd                   ;$0398D9 |
    DEC A                                   ;$0398DB |
    BNE .CODE_039910                        ;$0398DC |\
    DEC.w CutsceneID_13C6                   ;$0398DE || $163E == 1
    LDA.b #$FF                              ;$0398E1 || trigger level end
    STA.w EndLevelTimer_1493                ;$0398E3 ||
    LDA.b #!MusicBossClear_0B               ;$0398E6 ||
    STA.w SPCIO2_1DFB                       ;$0398E8 ||
    RTS                                     ;$0398EB |/

.ReznorNoLevelEnd:
    LDA.w Sprite_151C+7                     ;$0398EC | NOTE: hardcoded slot 7
    CLC                                     ;$0398EF |
    ADC.w Sprite_151C+6                     ;$0398F0 | NOTE: hardcoded slot 6
    ADC.w Sprite_151C+5                     ;$0398F3 | NOTE: hardcoded slot 5
    ADC.w Sprite_151C+4                     ;$0398F6 | NOTE: hardcoded slot 4
    CMP.b #$04                              ;$0398F9 |
    BNE .CODE_039910                        ;$0398FB |
    LDA.b #$90                              ;$0398FD |
    STA.w Sprite_163E,X                     ;$0398FF |
    JSL kill_most_sprites_03A6C8            ;$039902 |
    LDY.b #$07                              ;$039906 |
    LDA.b #$00                              ;$039908 |
..CODE_03990A:
    STA.w ExtSprNumber_170B,Y               ;$03990A |
    DEY                                     ;$03990D |
    BPL ..CODE_03990A                       ;$03990E |
.CODE_039910:
    LDA.w SpriteStatus_14C8,X               ;$039910 |
    CMP.b #!StatusNormal_08                 ;$039913 |
    BEQ .CODE_03991A                        ;$039915 |
    JMP draw_reznor_039A7B                  ;$039917 |

.CODE_03991A:
    TXA                                     ;$03991A |
    AND.b #$03                              ;$03991B |
    TAY                                     ;$03991D |
    LDA.b Mode7Angle_36                     ;$03991E |
    CLC                                     ;$039920 |
    ADC.w reznor_start_pos_lo_039886,Y      ;$039921 |
    STA $00                                 ;$039924 |
    LDA.b Mode7Angle_36+1                   ;$039926 |
    ADC.w reznor_start_pos_hi_03988A,Y      ;$039928 |
    AND.b #$01                              ;$03992B |
    STA $01                                 ;$03992D |
    REP #$30                                ;$03992F | AXY->16
    LDA $00                                 ;$039931 |
    EOR.w #$01FF                            ;$039933 |
    INC A                                   ;$039936 |
    STA $00                                 ;$039937 |
    CLC                                     ;$039939 |
    ADC.w #$0080                            ;$03993A |
    AND.w #$01FF                            ;$03993D |
    STA $02                                 ;$039940 |
    LDA $00                                 ;$039942 |
    AND.w #$00FF                            ;$039944 |
    ASL                                     ;$039947 |
    TAX                                     ;$039948 |
    LDA.l circle_coordinates_07F7DB,X       ;$039949 |
    STA $04                                 ;$03994D |
    LDA $02                                 ;$03994F |
    AND.w #$00FF                            ;$039951 |
    ASL                                     ;$039954 |
    TAX                                     ;$039955 |
    LDA.l circle_coordinates_07F7DB,X       ;$039956 |
    STA $06                                 ;$03995A |
    SEP #$30                                ;$03995C | AXY->8
    LDA $04                                 ;$03995E |
    STA.w $4202                             ;$039960 |
    LDA.b #$38                              ;$039963 |
    LDY $05                                 ;$039965 |
    BNE CODE_039978                         ;$039967 |
    STA.w $4203                             ;$039969 |
    NOP                                     ;$03996C |
    NOP                                     ;$03996D |
    NOP                                     ;$03996E |
    NOP                                     ;$03996F |
    ASL.w $4216                             ;$039970 |
    LDA.w $4217                             ;$039973 |
    ADC.b #$00                              ;$039976 |
CODE_039978:
    LSR $01                                 ;$039978 |
    BCC CODE_03997F                         ;$03997A |
    EOR.b #$FF                              ;$03997C |
    INC A                                   ;$03997E |
CODE_03997F:
    STA $04                                 ;$03997F |
    LDA $06                                 ;$039981 |
    STA.w $4202                             ;$039983 |
    LDA.b #$38                              ;$039986 |
    LDY $07                                 ;$039988 |
    BNE CODE_03999B                         ;$03998A |
    STA.w $4203                             ;$03998C |
    NOP                                     ;$03998F |
    NOP                                     ;$039990 |
    NOP                                     ;$039991 |
    NOP                                     ;$039992 |
    ASL.w $4216                             ;$039993 |
    LDA.w $4217                             ;$039996 |
    ADC.b #$00                              ;$039999 |
CODE_03999B:
    LSR $03                                 ;$03999B |
    BCC CODE_0399A2                         ;$03999D |
    EOR.b #$FF                              ;$03999F |
    INC A                                   ;$0399A1 |
CODE_0399A2:
    STA $06                                 ;$0399A2 |
    LDX.w CurrentSprite_15E9                ;$0399A4 |
    LDA.b SpriteXPosLow_E4,X                ;$0399A7 |
    PHA                                     ;$0399A9 |
    STZ $00                                 ;$0399AA |
    LDA $04                                 ;$0399AC |
    BPL CODE_0399B2                         ;$0399AE |
    DEC $00                                 ;$0399B0 |
CODE_0399B2:
    CLC                                     ;$0399B2 |
    ADC.b Mode7CenterX_2A                   ;$0399B3 |
    PHP                                     ;$0399B5 |
    CLC                                     ;$0399B6 |
    ADC.b #$40                              ;$0399B7 |
    STA.b SpriteXPosLow_E4,X                ;$0399B9 |
    LDA.b Mode7CenterX_2A+1                 ;$0399BB |
    ADC.b #$00                              ;$0399BD |
    PLP                                     ;$0399BF |
    ADC $00                                 ;$0399C0 |
    STA.w SpriteXPosHigh_14E0,X             ;$0399C2 |
    PLA                                     ;$0399C5 |
    SEC                                     ;$0399C6 |
    SBC.b SpriteXPosLow_E4,X                ;$0399C7 |
    EOR.b #$FF                              ;$0399C9 |
    INC A                                   ;$0399CB |
    STA.w Sprite_1528,X                     ;$0399CC |
    STZ $01                                 ;$0399CF |
    LDA $06                                 ;$0399D1 |
    BPL CODE_0399D7                         ;$0399D3 |
    DEC $01                                 ;$0399D5 |
CODE_0399D7:
    CLC                                     ;$0399D7 |
    ADC.b Mode7CenterY_2C                   ;$0399D8 |
    PHP                                     ;$0399DA |
    ADC.b #$20                              ;$0399DB |
    STA.b SpriteYPosLow_D8,X                ;$0399DD |
    LDA.b Mode7CenterY_2C+1                 ;$0399DF |
    ADC.b #$00                              ;$0399E1 |
    PLP                                     ;$0399E3 |
    ADC $01                                 ;$0399E4 |
    STA.w SpriteYPosHigh_14D4,X             ;$0399E6 |
    LDA.w Sprite_151C,X                     ;$0399E9 |
    BEQ reznor_alive_0399F5                 ;$0399EC |
    JSL player_solid_spr_interact_01B44F    ;$0399EE |
    JMP draw_reznor_039A7B                  ;$0399F2 |

reznor_alive_0399F5:
    LDA.b Frame_13                          ;$0399F5 |
    AND.b #$00                              ;$0399F7 |
    ORA.w SpriteTurnTimer_15AC,X            ;$0399F9 |
    BNE no_set_rznr_fire_time_039A10        ;$0399FC |
    INC.w SpriteAnimationTimer_1570,X       ;$0399FE |
    LDA.w SpriteAnimationTimer_1570,X       ;$039A01 |
    CMP.b #$00                              ;$039A04 |
    BNE no_set_rznr_fire_time_039A10        ;$039A06 |
    STZ.w SpriteAnimationTimer_1570,X       ;$039A08 |
    LDA.b #$40                              ;$039A0B |
    STA.w SpriteLava_1558,X                 ;$039A0D |
no_set_rznr_fire_time_039A10:
    TXA                                     ;$039A10 |
    ASL                                     ;$039A11 |
    ASL                                     ;$039A12 |
    ASL                                     ;$039A13 |
    ASL                                     ;$039A14 |
    ADC.b Frame_14                          ;$039A15 |
    AND.b #$3F                              ;$039A17 |
    ORA.w SpriteLava_1558,X                 ;$039A19 |
    ORA.w SpriteTurnTimer_15AC,X            ;$039A1C |
    BNE no_set_renr_turn_time_039A37        ;$039A1F |
    LDA.w SpriteDir_157C,X                  ;$039A21 |
    PHA                                     ;$039A24 |
    JSR sub_horz_pos_bnk_3_03B817           ;$039A25 |
    TYA                                     ;$039A28 |
    STA.w SpriteDir_157C,X                  ;$039A29 |
    PLA                                     ;$039A2C |
    CMP.w SpriteDir_157C,X                  ;$039A2D |
    BEQ no_set_renr_turn_time_039A37        ;$039A30 |
    LDA.b #$0A                              ;$039A32 |
    STA.w SpriteTurnTimer_15AC,X            ;$039A34 |
no_set_renr_turn_time_039A37:
    LDA.w SpritePlayerContact_154C,X        ;$039A37 |
    BNE draw_reznor_039A7B                  ;$039A3A |
    JSL mario_sprite_interact_01A7DC        ;$039A3C |
    BCC draw_reznor_039A7B                  ;$039A40 |
    LDA.b #$08                              ;$039A42 |
    STA.w SpritePlayerContact_154C,X        ;$039A44 |
    LDA.b PlayerYPos_96                     ;$039A47 |
    SEC                                     ;$039A49 |
    SBC.b SpriteYPosLow_D8,X                ;$039A4A |
    CMP.b #$ED                              ;$039A4C |
    BMI hit_reznor_039A77                   ;$039A4E |
    CMP.b #$F2                              ;$039A50 |
    BMI hit_plat_side_039A6D                ;$039A52 |
    LDA.b PlayerYSpeed_7D                   ;$039A54 |
    BPL hit_plat_side_039A6D                ;$039A56 |
hit_plat_bottom_039A58:
    LDA.b #$29                              ;$039A58 |
    STA.w dscccccc_1662,X                   ;$039A5A |
    LDA.b #$0F                              ;$039A5D |
    STA.w SpriteSprContact_1564,X           ;$039A5F |
    LDA.b #$10                              ;$039A62 |
    STA.b PlayerYSpeed_7D                   ;$039A64 |
    LDA.b #!SFXHitHead_01                   ;$039A66 |
    STA.w SPCIO0_1DF9                       ;$039A68 |
    BRA draw_reznor_039A7B                  ;$039A6B |

hit_plat_side_039A6D:
    JSR sub_horz_pos_bnk_3_03B817           ;$039A6D |
    LDA.w rebound_speed_x_03988E,Y          ;$039A70 |
    STA.b PlayerXSpeed_7B                   ;$039A73 |
    BRA draw_reznor_039A7B                  ;$039A75 |

hit_reznor_039A77:
    JSL hurt_mario_00F5B7                   ;$039A77 |
draw_reznor_039A7B:
    STZ.w SpriteAnimation_1602,X            ;$039A7B |
    LDA.w SpriteDir_157C,X                  ;$039A7E |
    PHA                                     ;$039A81 |
    LDY.w SpriteTurnTimer_15AC,X            ;$039A82 |
    BEQ reznor_no_turning_039A95            ;$039A85 |
    CPY.b #$05                              ;$039A87 |
    BCC reznor_turning_039A90               ;$039A89 |
    EOR.b #$01                              ;$039A8B |
    STA.w SpriteDir_157C,X                  ;$039A8D |
reznor_turning_039A90:
    LDA.b #$02                              ;$039A90 |
    STA.w SpriteAnimation_1602,X            ;$039A92 |
reznor_no_turning_039A95:
    LDA.w SpriteLava_1558,X                 ;$039A95 |
    BEQ reznor_no_firing_039AA6             ;$039A98 |
    CMP.b #$20                              ;$039A9A |
    BNE reznor_firing_039AA1                ;$039A9C |
    JSR reznor_fire_rt_039AF8               ;$039A9E |
reznor_firing_039AA1:
    LDA.b #$01                              ;$039AA1 |
    STA.w SpriteAnimation_1602,X            ;$039AA3 |
reznor_no_firing_039AA6:
    JSR reznor_gfx_rt_039B75                ;$039AA6 |
    PLA                                     ;$039AA9 |
    STA.w SpriteDir_157C,X                  ;$039AAA |
    LDA.b SpriteLock_9D                     ;$039AAD |
    ORA.w Sprite_151C,X                     ;$039AAF |
    BNE return_039AF7                       ;$039AB2 |
    LDA.w SpriteSprContact_1564,X           ;$039AB4 |
    CMP.b #$0C                              ;$039AB7 |
    BNE return_039AF7                       ;$039AB9 |
kill_reznor_039ABB:
    LDA.b #!SFXKickShell_03                 ;$039ABB |
    STA.w SPCIO0_1DF9                       ;$039ABD |
    STZ.w SpriteLava_1558,X                 ;$039AC0 |
    INC.w Sprite_151C,X                     ;$039AC3 |
    JSL find_free_spr_slot_02A9E4           ;$039AC6 |
    BMI return_039AF7                       ;$039ACA |
    LDA.b #!StatusFall_02                   ;$039ACC |
    STA.w SpriteStatus_14C8,Y               ;$039ACE |
    LDA.b #!Reznor_A9                       ;$039AD1 |
    STA.w SpriteNumber_9E,Y                 ;$039AD3 |
    LDA.b SpriteXPosLow_E4,X                ;$039AD6 |
    STA.w SpriteXPosLow_E4,y                ;$039AD8 |
    LDA.w SpriteXPosHigh_14E0,X             ;$039ADB |
    STA.w SpriteXPosHigh_14E0,Y             ;$039ADE |
    LDA.b SpriteYPosLow_D8,X                ;$039AE1 |
    STA.w SpriteYPosLow_D8,Y                ;$039AE3 |
    LDA.w SpriteYPosHigh_14D4,X             ;$039AE6 |
    STA.w SpriteYPosHigh_14D4,Y             ;$039AE9 |
    PHX                                     ;$039AEC |
    TYX                                     ;$039AED |
    JSL init_sprite_tables_07F7D2           ;$039AEE |
    LDA.b #$C0                              ;$039AF2 |
    STA.b SpriteYSpeed_AA,X                 ;$039AF4 |
    PLX                                     ;$039AF6 |
return_039AF7:
    RTS                                     ;$039AF7 |

reznor_fire_rt_039AF8:
    LDY.b #$07                              ;$039AF8 |
CODE_039AFA:
    LDA.w ExtSprNumber_170B,Y               ;$039AFA |
    BEQ found_rznr_fire_slot_039B03         ;$039AFD |
    DEY                                     ;$039AFF |
    BPL CODE_039AFA                         ;$039B00 |
    RTS                                     ;$039B02 |

found_rznr_fire_slot_039B03:
    LDA.b #!SFXMagikoopaMagic_10            ;$039B03 |
    STA.w SPCIO0_1DF9                       ;$039B05 |
    LDA.b #$02                              ;$039B08 |
    STA.w ExtSprNumber_170B,Y               ;$039B0A |
    LDA.b SpriteXPosLow_E4,X                ;$039B0D |
    PHA                                     ;$039B0F |
    SEC                                     ;$039B10 |
    SBC.b #$08                              ;$039B11 |
    STA.w ExtSprXPosLow_171F,Y              ;$039B13 |
    STA.b SpriteXPosLow_E4,X                ;$039B16 |
    LDA.w SpriteXPosHigh_14E0,X             ;$039B18 |
    SBC.b #$00                              ;$039B1B |
    STA.w ExtSprXPosHigh_1733,Y             ;$039B1D |
    LDA.b SpriteYPosLow_D8,X                ;$039B20 |
    PHA                                     ;$039B22 |
    SEC                                     ;$039B23 |
    SBC.b #$14                              ;$039B24 |
    STA.b SpriteYPosLow_D8,X                ;$039B26 |
    STA.w ExtSprYPosLow_1715,Y              ;$039B28 |
    LDA.w SpriteYPosHigh_14D4,X             ;$039B2B |
    PHA                                     ;$039B2E |
    SBC.b #$00                              ;$039B2F |
    STA.w ExtSprYPosHigh_1729,Y             ;$039B31 |
    STA.w SpriteYPosHigh_14D4,X             ;$039B34 |
    LDA.b #$10                              ;$039B37 |
    JSR CODE_0397F9                         ;$039B39 |
    PLA                                     ;$039B3C |
    STA.w SpriteYPosHigh_14D4,X             ;$039B3D |
    PLA                                     ;$039B40 |
    STA.b SpriteYPosLow_D8,X                ;$039B41 |
    PLA                                     ;$039B43 |
    STA.b SpriteXPosLow_E4,X                ;$039B44 |
    LDA $00                                 ;$039B46 |
    STA.w ExtSprYSpeed_173D,Y               ;$039B48 |
    LDA $01                                 ;$039B4B |
    STA.w ExtSprXSpeed_1747,Y               ;$039B4D |
    RTS                                     ;$039B50 |

reznor_tile_disp_x_039B51:
    db $00,$F0,$00,$F0,$F0,$00,$F0,$00
reznor_tile_disp_y_039B59:
    db $E0,$E0,$F0,$F0

reznor_tiles_039B5D:
    db $40,$42,$60,$62,$44,$46,$64,$66
    db $28,$28,$48,$48

reznor_pal_039B69:
    db $3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F
    db $7F,$3F,$7F,$3F

reznor_gfx_rt_039B75:
    LDA.w Sprite_151C,X                     ;$039B75 |
    BNE draw_reznor_plats_039BDF            ;$039B78 |
    JSR get_draw_info_bnk_3_03B760          ;$039B7A |
    LDA.w SpriteAnimation_1602,X            ;$039B7D |
    ASL                                     ;$039B80 |
    ASL                                     ;$039B81 |
    STA $03                                 ;$039B82 |
    LDA.w SpriteDir_157C,X                  ;$039B84 |
    ASL                                     ;$039B87 |
    ASL                                     ;$039B88 |
    STA $02                                 ;$039B89 |
    PHX                                     ;$039B8B |
    LDX.b #$03                              ;$039B8C |
rznr_gfx_loop_start_039B8E:
    PHX
    LDA $03                                 ;$039B8F |
    CMP.b #$08                              ;$039B91 |
    BCS CODE_039B99                         ;$039B93 |
    TXA                                     ;$039B95 |
    ORA $02                                 ;$039B96 |
    TAX                                     ;$039B98 |
CODE_039B99:
    LDA $00                                 ;$039B99 |
    CLC                                     ;$039B9B |
    ADC.w reznor_tile_disp_x_039B51,X       ;$039B9C |
    STA.w $0300,Y                           ;$039B9F |
    PLX                                     ;$039BA2 |
    LDA $01                                 ;$039BA3 |
    CLC                                     ;$039BA5 |
    ADC.w reznor_tile_disp_y_039B59,X       ;$039BA6 |
    STA.w $0301,Y                           ;$039BA9 |
    PHX                                     ;$039BAC |
    TXA                                     ;$039BAD |
    ORA $03                                 ;$039BAE |
    TAX                                     ;$039BB0 |
    LDA.w reznor_tiles_039B5D,X             ;$039BB1 |
    STA.w $0302,Y                           ;$039BB4 |
    LDA.w reznor_pal_039B69,X               ;$039BB7 |
    CPX.b #$08                              ;$039BBA |
    BCS no_reznor_gfx_flip_039BC4           ;$039BBC |
    LDX $02                                 ;$039BBE |
    BNE no_reznor_gfx_flip_039BC4           ;$039BC0 |
    EOR.b #$40                              ;$039BC2 |
no_reznor_gfx_flip_039BC4:
    STA.w $0303,Y                           ;$039BC4 |
    PLX                                     ;$039BC7 |
    INY                                     ;$039BC8 |
    INY                                     ;$039BC9 |
    INY                                     ;$039BCA |
    INY                                     ;$039BCB |
    DEX                                     ;$039BCC |
    BPL rznr_gfx_loop_start_039B8E          ;$039BCD |
    PLX                                     ;$039BCF |
    LDY.b #$02                              ;$039BD0 |
    LDA.b #$03                              ;$039BD2 |
    JSL finish_OAM_write_01B7B3             ;$039BD4 |
    LDA.w SpriteStatus_14C8,X               ;$039BD8 |
    CMP.b #!StatusFall_02                   ;$039BDB |
    BEQ return_039BE2                       ;$039BDD |
draw_reznor_plats_039BDF:
    JSR reznor_plat_gfx_rt_039BEB           ;$039BDF |
return_039BE2:
    RTS                                     ;$039BE2 |

reznor_plat_disp_y_039BE3:
    db $00,$03,$04,$05,$05,$04,$03,$00

reznor_plat_gfx_rt_039BEB:
    LDA.w SpriteOAMIndex_15EA,X             ;$039BEB |
    CLC                                     ;$039BEE |
    ADC.b #$10                              ;$039BEF |
    STA.w SpriteOAMIndex_15EA,X             ;$039BF1 |
    JSR get_draw_info_bnk_3_03B760          ;$039BF4 |
    LDA.w SpriteSprContact_1564,X           ;$039BF7 |
    LSR                                     ;$039BFA |
    PHY                                     ;$039BFB |
    TAY                                     ;$039BFC |
    LDA.w reznor_plat_disp_y_039BE3,Y       ;$039BFD |
    STA $02                                 ;$039C00 |
    PLY                                     ;$039C02 |
    LDA $00                                 ;$039C03 |
    STA.w $0304,Y                           ;$039C05 |
    SEC                                     ;$039C08 |
    SBC.b #$10                              ;$039C09 |
    STA.w $0300,Y                           ;$039C0B |
    LDA $01                                 ;$039C0E |
    SEC                                     ;$039C10 |
    SBC $02                                 ;$039C11 |
    STA.w $0301,Y                           ;$039C13 |
    STA.w $0305,Y                           ;$039C16 |
    LDA.b #$4E                              ;$039C19 |
    STA.w $0302,Y                           ;$039C1B |
    STA.w $0306,Y                           ;$039C1E |
    LDA.b #$33                              ;$039C21 |
    STA.w $0303,Y                           ;$039C23 |
    ORA.b #$40                              ;$039C26 |
    STA.w $0307,Y                           ;$039C28 |
    LDY.b #$02                              ;$039C2B |
    LDA.b #$01                              ;$039C2D |
    JSL finish_OAM_write_01B7B3             ;$039C2F |
    RTS                                     ;$039C33 |

invis_blk_p_dinos_main_039C34:
    LDA.b SpriteNumber_9E,X                 ;$039C34 |
    CMP.b #!InvisibleBlock_6D               ;$039C36 |
    BNE dino_main_rt_039C3F                 ;$039C38 |
    JSL player_solid_spr_interact_01B44F    ;$039C3A |
    RTL                                     ;$039C3E |

dino_main_rt_039C3F:
    PHB
    PHK                                     ;$039C40 |
    PLB                                     ;$039C41 |
    JSR dino_main_sub_rt_039C47             ;$039C42 |
    PLB                                     ;$039C45 |
    RTL                                     ;$039C46 |

dino_main_sub_rt_039C47:
    JSR dino_gfx_rt_039E49                  ;$039C47 |
    LDA.b SpriteLock_9D                     ;$039C4A |
    BNE return_039CA3                       ;$039C4C |
    LDA.w SpriteStatus_14C8,X               ;$039C4E |
    CMP.b #!StatusNormal_08                 ;$039C51 |
    BNE return_039CA3                       ;$039C53 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$039C55 |
    JSL mario_sprite_interact_01A7DC        ;$039C58 |
    JSL update_sprite_pos_01802A            ;$039C5C |
    LDA.b SpritePhase_C2,X                  ;$039C60 |
    JSL execute_pointer_0086DF              ;$039C62 |

.RhinoStatePtrs:
    dw CODE_039CA8                          ;$039C66 | 0 walking
    dw CODE_039D41                          ;$039C68 | 1 fire horizontal
    dw CODE_039D41                          ;$039C6A | 2 fire vertical
    dw CODE_039C74                          ;$039C6C | 3 jumping

DATA_039C6E:
    db $00,$FE,$02

DATA_039C71:
    db $00,$FF,$00

CODE_039C74:
    LDA.b SpriteYSpeed_AA,X                 ;$039C74 |
    BMI CODE_039C89                         ;$039C76 |
    STZ.b SpritePhase_C2,X                  ;$039C78 |
    LDA.w SpriteBlocked_1588,X              ;$039C7A |
    AND.b #$03                              ;$039C7D |
    BEQ CODE_039C89                         ;$039C7F |
    LDA.w SpriteDir_157C,X                  ;$039C81 |
    EOR.b #$01                              ;$039C84 |
    STA.w SpriteDir_157C,X                  ;$039C86 |
CODE_039C89:
    STZ.w SpriteAnimation_1602,X            ;$039C89 |
    LDA.w SpriteBlocked_1588,X              ;$039C8C |
    AND.b #$03                              ;$039C8F |
    TAY                                     ;$039C91 |
    LDA.b SpriteXPosLow_E4,X                ;$039C92 |
    CLC                                     ;$039C94 |
    ADC.w DATA_039C6E,Y                     ;$039C95 |
    STA.b SpriteXPosLow_E4,X                ;$039C98 |
    LDA.w SpriteXPosHigh_14E0,X             ;$039C9A |
    ADC.w DATA_039C71,Y                     ;$039C9D |
    STA.w SpriteXPosHigh_14E0,X             ;$039CA0 |
return_039CA3:
    RTS                                     ;$039CA3 |

dino_speed_039CA4:
    db $08,$F8,$10,$F0

CODE_039CA8:
    LDA.w SpriteBlocked_1588,X              ;$039CA8 |
    AND.b #$04                              ;$039CAB |
    BEQ CODE_039C89                         ;$039CAD |
    LDA.w SpriteStun_1540,X                 ;$039CAF |
    BNE CODE_039CC8                         ;$039CB2 |
    LDA.b SpriteNumber_9E,X                 ;$039CB4 |
    CMP.b #!DinoRhino_6E                    ;$039CB6 |
    BEQ CODE_039CC8                         ;$039CB8 |
    LDA.b #$FF                              ;$039CBA |
    STA.w SpriteStun_1540,X                 ;$039CBC |
    JSL get_RNG_01ACF7                      ;$039CBF |
    AND.b #$01                              ;$039CC3 |
    INC A                                   ;$039CC5 |
    STA.b SpritePhase_C2,X                  ;$039CC6 |
CODE_039CC8:
    TXA                                     ;$039CC8 |
    ASL                                     ;$039CC9 |
    ASL                                     ;$039CCA |
    ASL                                     ;$039CCB |
    ASL                                     ;$039CCC |
    ADC.b Frame_14                          ;$039CCD |
    AND.b #$3F                              ;$039CCF |
    BNE CODE_039CDA                         ;$039CD1 |
    JSR sub_horz_pos_bnk_3_03B817           ;$039CD3 |
    TYA                                     ;$039CD6 |
    STA.w SpriteDir_157C,X                  ;$039CD7 |
CODE_039CDA:
    LDA.b #$10                              ;$039CDA |
    STA.b SpriteYSpeed_AA,X                 ;$039CDC |
    LDY.w SpriteDir_157C,X                  ;$039CDE |
    LDA.b SpriteNumber_9E,X                 ;$039CE1 |
    CMP.b #!DinoRhino_6E                    ;$039CE3 |
    BEQ CODE_039CE9                         ;$039CE5 |
    INY                                     ;$039CE7 |
    INY                                     ;$039CE8 |
CODE_039CE9:
    LDA.w dino_speed_039CA4,Y               ;$039CE9 |
    STA.b SpriteXSpeed_B6,X                 ;$039CEC |
    JSR dino_set_gfx_frame_039DEF           ;$039CEE |
    LDA.w SpriteBlocked_1588,X              ;$039CF1 |
    AND.b #$03                              ;$039CF4 |
    BEQ return_039D00                       ;$039CF6 |
    LDA.b #$C0                              ;$039CF8 |
    STA.b SpriteYSpeed_AA,X                 ;$039CFA |
    LDA.b #$03                              ;$039CFC |
    STA.b SpritePhase_C2,X                  ;$039CFE |
return_039D00:
    RTS                                     ;$039D00 |

dino_flame_table_039D01:
    db $41,$42,$42,$32,$22,$12,$02,$02
    db $02,$02,$02,$02,$02,$02,$02,$02
    db $02,$02,$02,$02,$02,$02,$02,$12
    db $22,$32,$42,$42,$42,$42,$41,$41
    db $41,$43,$43,$33,$23,$13,$03,$03
    db $03,$03,$03,$03,$03,$03,$03,$03
    db $03,$03,$03,$03,$03,$03,$03,$13
    db $23,$33,$43,$43,$43,$43,$41,$41

CODE_039D41:
    STZ.b SpriteXSpeed_B6,X                 ;$039D41 |
    LDA.w SpriteStun_1540,X                 ;$039D43 |
    BNE dino_flame_timer_set_039D51         ;$039D46 |
    STZ.b SpritePhase_C2,X                  ;$039D48 |
    LDA.b #$40                              ;$039D4A |
    STA.w SpriteStun_1540,X                 ;$039D4C |
    LDA.b #$00                              ;$039D4F |
dino_flame_timer_set_039D51:
    CMP.b #$C0                              ;$039D51 |
    BNE CODE_039D5A                         ;$039D53 |
    LDY.b #!SFXFireSpit_17                  ;$039D55 |
    STY.w SPCIO3_1DFC                       ;$039D57 |
CODE_039D5A:
    LSR                                     ;$039D5A |
    LSR                                     ;$039D5B |
    LSR                                     ;$039D5C |
    LDY.b SpritePhase_C2,X                  ;$039D5D |
    CPY.b #$02                              ;$039D5F |
    BNE CODE_039D66                         ;$039D61 |
    CLC                                     ;$039D63 |
    ADC.b #$20                              ;$039D64 |
CODE_039D66:
    TAY                                     ;$039D66 |
    LDA.w dino_flame_table_039D01,Y         ;$039D67 |
    PHA                                     ;$039D6A |
    AND.b #$0F                              ;$039D6B |
    STA.w SpriteAnimation_1602,X            ;$039D6D |
    PLA                                     ;$039D70 |
    LSR                                     ;$039D71 |
    LSR                                     ;$039D72 |
    LSR                                     ;$039D73 |
    LSR                                     ;$039D74 |
    STA.w Sprite_151C,X                     ;$039D75 |
    BNE return_039D9D                       ;$039D78 |
    LDA.b SpriteNumber_9E,X                 ;$039D7A |
    CMP.b #!DinoRhino_6E                    ;$039D7C |
    BEQ return_039D9D                       ;$039D7E |
    TXA                                     ;$039D80 |
    EOR.b Frame_13                          ;$039D81 |
    AND.b #$03                              ;$039D83 |
    BNE return_039D9D                       ;$039D85 |
    JSR dino_flame_clipping_039DB6          ;$039D87 |
    JSL get_mario_hitbox_03B664             ;$039D8A |
    JSL check_for_contact_03B72B            ;$039D8E |
    BCC return_039D9D                       ;$039D92 |
    LDA.w StarTimer_1490                    ;$039D94 |
    BNE return_039D9D                       ;$039D97 |
    JSL hurt_mario_00F5B7                   ;$039D99 |
return_039D9D:
    RTS                                     ;$039D9D |

dino_flame_1_039D9E:
    db $DC,$02,$10,$02

dino_flame_2_039DA2:
    db $FF,$00,$00,$00

dino_flame_3_039DA6:
    db $24,$0C,$24,$0C

dino_flame_4_039DAA:
    db $02,$DC,$02,$DC

dino_flame_5_039DAE:
    db $00,$FF,$00,$FF

dino_flame_6_039DB2:
    db $0C,$24,$0C,$24

dino_flame_clipping_039DB6:
    LDA.w SpriteAnimation_1602,X            ;$039DB6 |
    SEC                                     ;$039DB9 |
    SBC.b #$02                              ;$039DBA |
    TAY                                     ;$039DBC |
    LDA.w SpriteDir_157C,X                  ;$039DBD |
    BNE CODE_039DC4                         ;$039DC0 |
    INY                                     ;$039DC2 |
    INY                                     ;$039DC3 |
CODE_039DC4:
    LDA.b SpriteXPosLow_E4,X                ;$039DC4 |
    CLC                                     ;$039DC6 |
    ADC.w dino_flame_1_039D9E,Y             ;$039DC7 |
    STA $04                                 ;$039DCA |
    LDA.w SpriteXPosHigh_14E0,X             ;$039DCC |
    ADC.w dino_flame_2_039DA2,Y             ;$039DCF |
    STA $0A                                 ;$039DD2 |
    LDA.w dino_flame_3_039DA6,Y             ;$039DD4 |
    STA $06                                 ;$039DD7 |
    LDA.b SpriteYPosLow_D8,X                ;$039DD9 |
    CLC                                     ;$039DDB |
    ADC.w dino_flame_4_039DAA,Y             ;$039DDC |
    STA $05                                 ;$039DDF |
    LDA.w SpriteYPosHigh_14D4,X             ;$039DE1 |
    ADC.w dino_flame_5_039DAE,Y             ;$039DE4 |
    STA $0B                                 ;$039DE7 |
    LDA.w dino_flame_6_039DB2,Y             ;$039DE9 |
    STA $07                                 ;$039DEC |
    RTS                                     ;$039DEE |

dino_set_gfx_frame_039DEF:
    INC.w SpriteAnimationTimer_1570,X       ;$039DEF |
    LDA.w SpriteAnimationTimer_1570,X       ;$039DF2 |
    AND.b #$08                              ;$039DF5 |
    LSR                                     ;$039DF7 |
    LSR                                     ;$039DF8 |
    LSR                                     ;$039DF9 |
    STA.w SpriteAnimation_1602,X            ;$039DFA |
    RTS                                     ;$039DFD |

dino_torch_tile_disp_x_039DFE:
    db $D8,$E0,$EC,$F8,$00,$FF,$FF,$FF
    db $FF,$00

dino_torch_tile_disp_y_039E08:
    db $00,$00,$00,$00,$00,$D8,$E0,$EC
    db $F8,$00

dino_flame_tiles_039E12:
    db $80,$82,$84,$86,$00,$88,$8A,$8C
    db $8E,$00

dino_torch_gfx_prop_039E1C:
    db $09,$05,$05,$05,$0F

dino_torch_tiles_039E21:
    db $EA,$AA,$C4,$C6

dino_rhino_tile_disp_x_039E25:
    db $F8,$08,$F8,$08,$08,$F8,$08,$F8
dino_rhino_gfx_prop_039E2D:
    db $2F,$2F,$2F,$2F,$6F,$6F,$6F,$6F
dino_rhino_tile_disp_y_039E35:
    db $F0,$F0,$00,$00

dino_rhino_tiles_039E39:
    db $C0,$C2,$E4,$E6,$C0,$C2,$E0,$E2
    db $C8,$CA,$E8,$E2,$CC,$CE,$EC,$EE

dino_gfx_rt_039E49:
    JSR get_draw_info_bnk_3_03B760          ;$039E49 |
    LDA.w SpriteDir_157C,X                  ;$039E4C |
    STA $02                                 ;$039E4F |
    LDA.w SpriteAnimation_1602,X            ;$039E51 |
    STA $04                                 ;$039E54 |
    LDA.b SpriteNumber_9E,X                 ;$039E56 |
    CMP.b #!DinoTorch_6F                    ;$039E58 |
    BEQ CODE_039EA9                         ;$039E5A |
    PHX                                     ;$039E5C |
    LDX.b #$03                              ;$039E5D |
CODE_039E5F:
    STX $0F                                 ;$039E5F |
    LDA $02                                 ;$039E61 |
    CMP.b #$01                              ;$039E63 |
    BCS CODE_039E6C                         ;$039E65 |
    TXA                                     ;$039E67 |
    CLC                                     ;$039E68 |
    ADC.b #$04                              ;$039E69 |
    TAX                                     ;$039E6B |
CODE_039E6C:
    LDA.w dino_rhino_gfx_prop_039E2D,X      ;$039E6C |
    STA.w $0303,Y                           ;$039E6F |
    LDA.w dino_rhino_tile_disp_x_039E25,X   ;$039E72 |
    CLC                                     ;$039E75 |
    ADC $00                                 ;$039E76 |
    STA.w $0300,Y                           ;$039E78 |
    LDA $04                                 ;$039E7B |
    CMP.b #$01                              ;$039E7D |
    LDX $0F                                 ;$039E7F |
    LDA.w dino_rhino_tile_disp_y_039E35,X   ;$039E81 |
    ADC $01                                 ;$039E84 |
    STA.w $0301,Y                           ;$039E86 |
    LDA $04                                 ;$039E89 |
    ASL                                     ;$039E8B |
    ASL                                     ;$039E8C |
    ADC $0F                                 ;$039E8D |
    TAX                                     ;$039E8F |
    LDA.w dino_rhino_tiles_039E39,X         ;$039E90 |
    STA.w $0302,Y                           ;$039E93 |
    INY                                     ;$039E96 |
    INY                                     ;$039E97 |
    INY                                     ;$039E98 |
    INY                                     ;$039E99 |
    LDX $0F                                 ;$039E9A |
    DEX                                     ;$039E9C |
    BPL CODE_039E5F                         ;$039E9D |
    PLX                                     ;$039E9F |
    LDA.b #$03                              ;$039EA0 |
    LDY.b #$02                              ;$039EA2 |
    JSL finish_OAM_write_01B7B3             ;$039EA4 |
    RTS                                     ;$039EA8 |

CODE_039EA9:
    LDA.w Sprite_151C,X                     ;$039EA9 |
    STA $03                                 ;$039EAC |
    LDA.w SpriteAnimation_1602,X            ;$039EAE |
    STA $04                                 ;$039EB1 |
    PHX                                     ;$039EB3 |
    LDA.b Frame_14                          ;$039EB4 |
    AND.b #$02                              ;$039EB6 |
    ASL                                     ;$039EB8 |
    ASL                                     ;$039EB9 |
    ASL                                     ;$039EBA |
    ASL                                     ;$039EBB |
    ASL                                     ;$039EBC |
    LDX $04                                 ;$039EBD |
    CPX.b #$03                              ;$039EBF |
    BEQ CODE_039EC4                         ;$039EC1 |
    ASL                                     ;$039EC3 |
CODE_039EC4:
    STA $05                                 ;$039EC4 |
    LDX.b #$04                              ;$039EC6 |
CODE_039EC8:
    STX $06                                 ;$039EC8 |
    LDA $04                                 ;$039ECA |
    CMP.b #$03                              ;$039ECC |
    BNE CODE_039ED5                         ;$039ECE |
    TXA                                     ;$039ED0 |
    CLC                                     ;$039ED1 |
    ADC.b #$05                              ;$039ED2 |
    TAX                                     ;$039ED4 |
CODE_039ED5:
    PHX
    LDA.w dino_torch_tile_disp_x_039DFE,X   ;$039ED6 |
    LDX $02                                 ;$039ED9 |
    BNE CODE_039EE0                         ;$039EDB |
    EOR.b #$FF                              ;$039EDD |
    INC A                                   ;$039EDF |
CODE_039EE0:
    PLX
    CLC                                     ;$039EE1 |
    ADC $00                                 ;$039EE2 |
    STA.w $0300,Y                           ;$039EE4 |
    LDA.w dino_torch_tile_disp_y_039E08,X   ;$039EE7 |
    CLC                                     ;$039EEA |
    ADC $01                                 ;$039EEB |
    STA.w $0301,Y                           ;$039EED |
    LDA $06                                 ;$039EF0 |
    CMP.b #$04                              ;$039EF2 |
    BNE CODE_039EFD                         ;$039EF4 |
    LDX $04                                 ;$039EF6 |
    LDA.w dino_torch_tiles_039E21,X         ;$039EF8 |
    BRA CODE_039F00                         ;$039EFB |

CODE_039EFD:
    LDA.w dino_flame_tiles_039E12,X         ;$039EFD |
CODE_039F00:
    STA.w $0302,Y                           ;$039F00 |
    LDA.b #$00                              ;$039F03 |
    LDX $02                                 ;$039F05 |
    BNE CODE_039F0B                         ;$039F07 |
    ORA.b #$40                              ;$039F09 |
CODE_039F0B:
    LDX $06                                 ;$039F0B |
    CPX.b #$04                              ;$039F0D |
    BEQ CODE_039F13                         ;$039F0F |
    EOR $05                                 ;$039F11 |
CODE_039F13:
    ORA.w dino_torch_gfx_prop_039E1C,X      ;$039F13 |
    ORA.b SpriteYXPPCCCT_64                 ;$039F16 |
    STA.w $0303,Y                           ;$039F18 |
    INY                                     ;$039F1B |
    INY                                     ;$039F1C |
    INY                                     ;$039F1D |
    INY                                     ;$039F1E |
    DEX                                     ;$039F1F |
    CPX $03                                 ;$039F20 |
    BPL CODE_039EC8                         ;$039F22 |
    PLX                                     ;$039F24 |
    LDY.w Sprite_151C,X                     ;$039F25 |
    LDA.w dino_tiles_written_039F32,Y       ;$039F28 |
    LDY.b #$02                              ;$039F2B |
    JSL finish_OAM_write_01B7B3             ;$039F2D |
    RTS                                     ;$039F31 |

dino_tiles_written_039F32:
    db $04,$03,$02,$01,$00

    RTS                                     ;$039F37 |

blargg_039F38:
    JSR CODE_03A062                         ;$039F38 |
    LDA.b SpriteLock_9D                     ;$039F3B |
    BNE return_039F56                       ;$039F3D |
    JSL mario_sprite_interact_01A7DC        ;$039F3F |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$039F43 |
    LDA.b SpritePhase_C2,X                  ;$039F46 |
    JSL execute_pointer_0086DF              ;$039F48 |

.BlarggPtrs:
    dw CODE_039F57                          ;$039F4C | 0 hiding under the lava
    dw CODE_039F8B                          ;$039F4E | 1 eye emerging
    dw CODE_039FA4                          ;$039F50 | 2 eye looking around
    dw CODE_039FC8                          ;$039F52 | 3 eye retracting
    dw CODE_039FEF                          ;$039F54 | 4 attacking

return_039F56:
    RTS                                     ;$039F56 |

CODE_039F57:
    LDA.w SpriteOffscreenX_15A0,X           ;$039F57 |
    ORA.w SpriteStun_1540,X                 ;$039F5A |
    BNE return_039F8A                       ;$039F5D |
    JSR sub_horz_pos_bnk_3_03B817           ;$039F5F |
    LDA $0F                                 ;$039F62 |
    CLC                                     ;$039F64 |
    ADC.b #$70                              ;$039F65 |
    CMP.b #$E0                              ;$039F67 |
    BCS return_039F8A                       ;$039F69 |
    LDA.b #$E3                              ;$039F6B |
    STA.b SpriteYSpeed_AA,X                 ;$039F6D |
    LDA.w SpriteXPosHigh_14E0,X             ;$039F6F |
    STA.w Sprite_151C,X                     ;$039F72 |
    LDA.b SpriteXPosLow_E4,X                ;$039F75 |
    STA.w Sprite_1528,X                     ;$039F77 |
    LDA.w SpriteYPosHigh_14D4,X             ;$039F7A |
    STA.w Sprite_1534,X                     ;$039F7D |
    LDA.b SpriteYPosLow_D8,X                ;$039F80 |
    STA.w Sprite_1594,X                     ;$039F82 |
    JSR CODE_039FC0                         ;$039F85 |
    INC.b SpritePhase_C2,X                  ;$039F88 |
return_039F8A:
    RTS                                     ;$039F8A |

CODE_039F8B:
    LDA.b SpriteYSpeed_AA,X                 ;$039F8B |
    CMP.b #$10                              ;$039F8D |
    BMI CODE_039F9B                         ;$039F8F |
    LDA.b #$50                              ;$039F91 |
    STA.w SpriteStun_1540,X                 ;$039F93 |
    INC.b SpritePhase_C2,X                  ;$039F96 |
    STZ.b SpriteYSpeed_AA,X                 ;$039F98 |
    RTS                                     ;$039F9A |

CODE_039F9B:
    JSL update_y_no_gravity_01801A          ;$039F9B |
    INC.b SpriteYSpeed_AA,X                 ;$039F9F |
    INC.b SpriteYSpeed_AA,X                 ;$039FA1 |
    RTS                                     ;$039FA3 |

CODE_039FA4:
    LDA.w SpriteStun_1540,X                 ;$039FA4 |
    BNE CODE_039FB1                         ;$039FA7 |
    INC.b SpritePhase_C2,X                  ;$039FA9 |
    LDA.b #$0A                              ;$039FAB |
    STA.w SpriteStun_1540,X                 ;$039FAD |
    RTS                                     ;$039FB0 |

CODE_039FB1:
    CMP.b #$20                              ;$039FB1 |
    BCC CODE_039FC0                         ;$039FB3 |
    AND.b #$1F                              ;$039FB5 |
    BNE return_039FC7                       ;$039FB7 |
    LDA.w SpriteDir_157C,X                  ;$039FB9 |
    EOR.b #$01                              ;$039FBC |
    BRA CODE_039FC4                         ;$039FBE |

CODE_039FC0:
    JSR sub_horz_pos_bnk_3_03B817           ;$039FC0 |
    TYA                                     ;$039FC3 |
CODE_039FC4:
    STA.w SpriteDir_157C,X                  ;$039FC4 |
return_039FC7:
    RTS                                     ;$039FC7 |

CODE_039FC8:
    LDA.w SpriteStun_1540,X                 ;$039FC8 |
    BEQ CODE_039FD6                         ;$039FCB |
    LDA.b #$20                              ;$039FCD |
    STA.b SpriteYSpeed_AA,X                 ;$039FCF |
    JSL update_y_no_gravity_01801A          ;$039FD1 |
    RTS                                     ;$039FD5 |

CODE_039FD6:
    LDA.b #$20                              ;$039FD6 |
    STA.w SpriteStun_1540,X                 ;$039FD8 |
    LDY.w SpriteDir_157C,X                  ;$039FDB |
    LDA.w DATA_039FED,Y                     ;$039FDE |
    STA.b SpriteXSpeed_B6,X                 ;$039FE1 |
    LDA.b #$E2                              ;$039FE3 |
    STA.b SpriteYSpeed_AA,X                 ;$039FE5 |
    JSR CODE_03A045                         ;$039FE7 |
    INC.b SpritePhase_C2,X                  ;$039FEA |
    RTS                                     ;$039FEC |

DATA_039FED:
    db $10,$F0

CODE_039FEF:
    STZ.w SpriteAnimation_1602,X            ;$039FEF |
    LDA.w SpriteStun_1540,X                 ;$039FF2 |
    BEQ CODE_03A002                         ;$039FF5 |
    DEC A                                   ;$039FF7 |
    BNE CODE_03A038                         ;$039FF8 |
    LDA.b #!SFXBlarggRoar_25                ;$039FFA |
    STA.w SPCIO0_1DF9                       ;$039FFC |
    JSR CODE_03A045                         ;$039FFF |
CODE_03A002:
    JSL update_x_no_gravity_018022          ;$03A002 |
    JSL update_y_no_gravity_01801A          ;$03A006 |
    LDA.b Frame_13                          ;$03A00A |
    AND.b #$00                              ;$03A00C |
    BNE CODE_03A012                         ;$03A00E |
    INC.b SpriteYSpeed_AA,X                 ;$03A010 |
CODE_03A012:
    LDA.b SpriteYSpeed_AA,X                 ;$03A012 |
    CMP.b #$20                              ;$03A014 |
    BMI CODE_03A038                         ;$03A016 |
    JSR CODE_03A045                         ;$03A018 |
    STZ.b SpritePhase_C2,X                  ;$03A01B |
    LDA.w Sprite_151C,X                     ;$03A01D |
    STA.w SpriteXPosHigh_14E0,X             ;$03A020 |
    LDA.w Sprite_1528,X                     ;$03A023 |
    STA.b SpriteXPosLow_E4,X                ;$03A026 |
    LDA.w Sprite_1534,X                     ;$03A028 |
    STA.w SpriteYPosHigh_14D4,X             ;$03A02B |
    LDA.w Sprite_1594,X                     ;$03A02E |
    STA.b SpriteYPosLow_D8,X                ;$03A031 |
    LDA.b #$40                              ;$03A033 |
    STA.w SpriteStun_1540,X                 ;$03A035 |
CODE_03A038:
    LDA.b SpriteYSpeed_AA,X                 ;$03A038 |
    CLC                                     ;$03A03A |
    ADC.b #$06                              ;$03A03B |
    CMP.b #$0C                              ;$03A03D |
    BCS return_03A044                       ;$03A03F |
    INC.w SpriteAnimation_1602,X            ;$03A041 |
return_03A044:
    RTS                                     ;$03A044 |

CODE_03A045:
    LDA.b SpriteYPosLow_D8,X                ;$03A045 |
    PHA                                     ;$03A047 |
    SEC                                     ;$03A048 |
    SBC.b #$0C                              ;$03A049 |
    STA.b SpriteYPosLow_D8,X                ;$03A04B |
    LDA.w SpriteYPosHigh_14D4,X             ;$03A04D |
    PHA                                     ;$03A050 |
    SBC.b #$00                              ;$03A051 |
    STA.w SpriteYPosHigh_14D4,X             ;$03A053 |
    JSL try_spawn_5_lava_splashes_028528    ;$03A056 |
    PLA                                     ;$03A05A |
    STA.w SpriteYPosHigh_14D4,X             ;$03A05B |
    PLA                                     ;$03A05E |
    STA.b SpriteYPosLow_D8,X                ;$03A05F |
    RTS                                     ;$03A061 |

CODE_03A062:
    JSR get_draw_info_bnk_3_03B760          ;$03A062 |
    LDA.b SpritePhase_C2,X                  ;$03A065 |
    BEQ CODE_03A038                         ;$03A067 |
    CMP.b #$04                              ;$03A069 |
    BEQ CODE_03A09D                         ;$03A06B |
    JSL generic_spr_gfx_rt_2_0190B2         ;$03A06D |
    LDY.w SpriteOAMIndex_15EA,X             ;$03A071 |
    LDA.b #$A0                              ;$03A074 |
    STA.w $0302,Y                           ;$03A076 |
    LDA.w $0303,Y                           ;$03A079 |
    AND.b #$CF                              ;$03A07C |
    STA.w $0303,Y                           ;$03A07E |
    RTS                                     ;$03A081 |

DATA_03A082:
    db $F8,$08,$F8,$08,$18,$08,$F8,$08
    db $F8,$E8

DATA_03A08C:
    db $F8,$F8,$08,$08,$08

blargg_tilemap_03A091:
    db $A2,$A4,$C2,$C4,$A6,$A2,$A4,$E6
    db $C8,$A6

DATA_03A09B:
    db $45,$05

CODE_03A09D:
    LDA.w SpriteAnimation_1602,X            ;$03A09D |
    ASL                                     ;$03A0A0 |
    ASL                                     ;$03A0A1 |
    ADC.w SpriteAnimation_1602,X            ;$03A0A2 |
    STA $03                                 ;$03A0A5 |
    LDA.w SpriteDir_157C,X                  ;$03A0A7 |
    STA $02                                 ;$03A0AA |
    PHX                                     ;$03A0AC |
    LDX.b #$04                              ;$03A0AD |
CODE_03A0AF:
    PHX
    PHX                                     ;$03A0B0 |
    LDA $01                                 ;$03A0B1 |
    CLC                                     ;$03A0B3 |
    ADC.w DATA_03A08C,X                     ;$03A0B4 |
    STA.w $0301,Y                           ;$03A0B7 |
    LDA $02                                 ;$03A0BA |
    BNE CODE_03A0C3                         ;$03A0BC |
    TXA                                     ;$03A0BE |
    CLC                                     ;$03A0BF |
    ADC.b #$05                              ;$03A0C0 |
    TAX                                     ;$03A0C2 |
CODE_03A0C3:
    LDA $00                                 ;$03A0C3 |
    CLC                                     ;$03A0C5 |
    ADC.w DATA_03A082,X                     ;$03A0C6 |
    STA.w $0300,Y                           ;$03A0C9 |
    PLA                                     ;$03A0CC |
    CLC                                     ;$03A0CD |
    ADC $03                                 ;$03A0CE |
    TAX                                     ;$03A0D0 |
    LDA.w blargg_tilemap_03A091,X           ;$03A0D1 |
    STA.w $0302,Y                           ;$03A0D4 |
    LDX $02                                 ;$03A0D7 |
    LDA.w DATA_03A09B,X                     ;$03A0D9 |
    STA.w $0303,Y                           ;$03A0DC |
    PLX                                     ;$03A0DF |
    INY                                     ;$03A0E0 |
    INY                                     ;$03A0E1 |
    INY                                     ;$03A0E2 |
    INY                                     ;$03A0E3 |
    DEX                                     ;$03A0E4 |
    BPL CODE_03A0AF                         ;$03A0E5 |
    PLX                                     ;$03A0E7 |
    LDY.b #$02                              ;$03A0E8 |
    LDA.b #$04                              ;$03A0EA |
    JSL finish_OAM_write_01B7B3             ;$03A0EC |
    RTS                                     ;$03A0F0 |

init_bowser_scene_03A0F1:
    JSL init_sprite_tables_07F7D2           ;$03A0F1 |
    STZ.w SpriteOffscreenX_15A0,X           ;$03A0F5 |
    LDA.b #$80                              ;$03A0F8 |
    STA.b SpriteYPosLow_D8,X                ;$03A0FA |
    LDA.b #$FF                              ;$03A0FC |
    STA.w SpriteYPosHigh_14D4,X             ;$03A0FE |
    LDA.b #$D0                              ;$03A101 |
    STA.b SpriteXPosLow_E4,X                ;$03A103 |
    LDA.b #$00                              ;$03A105 |
    STA.w SpriteXPosHigh_14E0,X             ;$03A107 |
    LDA.b #$02                              ;$03A10A |
    STA.w SpriteMisc_187B,X                 ;$03A10C |
    LDA.b #$03                              ;$03A10F |
    STA.b SpritePhase_C2,X                  ;$03A111 |
    JSL init_mode7_bosses_03DD7D            ;$03A113 |
    RTL                                     ;$03A117 |

bnk_3_call_spr_main_03A118:
    PHB
    PHK                                     ;$03A119 |
    PLB                                     ;$03A11A |
    LDA.b SpriteNumber_9E,X                 ;$03A11B |
    CMP.b #!LightSwitch_C8                  ;$03A11D |
    BNE +                                   ;$03A11F |\
    JSR light_switch_03C1F5                 ;$03A121 ||
    PLB                                     ;$03A124 ||
    RTL                                     ;$03A125 |/

+   CMP.b #!InvisibleMushroom_C7            ;$03A124|
    BNE +                                   ;$03A128 |\
    JSR invis_mushroom_03C30F               ;$03A12A ||
    PLB                                     ;$03A12D ||
    RTL                                     ;$03A12E |/

+   CMP.b #!Ninji_51                        ;$03A12F |
    BNE +                                   ;$03A131 |\
    JSR ninji_03C34C                        ;$03A133 ||
    PLB                                     ;$03A136 ||
    RTL                                     ;$03A137 |/

+   CMP.b #!Football_1B                     ;$03A138 |
    BNE +                                   ;$03A13A |\
    JSR football_038012                     ;$03A13C ||
    PLB                                     ;$03A13F ||
    RTL                                     ;$03A140 |/

+   CMP.b #!Spotlight_C6                    ;$03A141 |
    BNE +                                   ;$03A143 |\
    JSR dark_room_with_light_03C4DC         ;$03A145 ||
    PLB                                     ;$03A148 ||
    RTL                                     ;$03A149 |/

+   CMP.b #!Firework_7A                     ;$03A14A |
    BNE +                                   ;$03A14C |\
    JSR firework_03C816                     ;$03A14E ||
    PLB                                     ;$03A151 ||
    RTL                                     ;$03A152 |/

+   CMP.b #!Peach_7C                        ;$03A153 |
    BNE +                                   ;$03A155 |\
    JSR princess_peach_03AC97               ;$03A157 ||
    PLB                                     ;$03A15A ||
    RTL                                     ;$03A15B |/

+   CMP.b #!BigBooBoss_C5                   ;$03A15C |
    BNE +                                   ;$03A15E |\
    JSR big_boo_boss_038087                 ;$03A160 ||
    PLB                                     ;$03A163 ||
    RTL                                     ;$03A164 |/

+   CMP.b #!GrayPlatFalls_C4                ;$03A165 |
    BNE +                                   ;$03A167 |\
    JSR grey_falling_plat_038454            ;$03A169 ||
    PLB                                     ;$03A16C ||
    RTL                                     ;$03A16D |/

+   CMP.b #!Blurp_C2                        ;$03A16E |
    BNE +                                   ;$03A170 |\
    JSR blurp_0384CA                        ;$03A172 ||
    PLB                                     ;$03A175 ||
    RTL                                     ;$03A176 |/

+   CMP.b #!PorcuPuffer_C3                  ;$03A177 |
    BNE +                                   ;$03A179 |\
    JSR porcu_puffer_03852F                 ;$03A17B ||
    PLB                                     ;$03A17E ||
    RTL                                     ;$03A17F |/

+   CMP.b #!FlyingBlocks_C1                 ;$03A180 |
    BNE +                                   ;$03A182 |\
    JSR flying_turn_blocks_0385F6           ;$03A184 ||
    PLB                                     ;$03A187 ||
    RTL                                     ;$03A188 |/

+   CMP.b #!GrayLavaPlat_C0                 ;$03A189 |
    BNE +                                   ;$03A18B |\
    JSR gray_lava_platform_0386FF           ;$03A18D ||
    PLB                                     ;$03A190 ||
    RTL                                     ;$03A191 |/

+   CMP.b #!MegaMole_BF                     ;$03A192 |
    BNE +                                   ;$03A194 |\
    JSR mega_mole_038770                    ;$03A196 ||
    PLB                                     ;$03A199 ||
    RTL                                     ;$03A19A |/

+   CMP.b #!Swooper_BE                      ;$03A19B |
    BNE +                                   ;$03A19D |\
    JSR swooper_0388A3                      ;$03A19F ||
    PLB                                     ;$03A1A2 ||
    RTL                                     ;$03A1A3 |/

+   CMP.b #!SlidingKoopa_BD                 ;$03A1A4 |
    BNE +                                   ;$03A1A6 |\
    JSR sliding_koopa_038958                ;$03A1A8 ||
    PLB                                     ;$03A1AB ||
    RTL                                     ;$03A1AC |/

+   CMP.b #!BowserStatue_BC                 ;$03A1AD |
    BNE +                                   ;$03A1AF |\
    JSR bowser_statue_038A3C                ;$03A1B1 ||
    PLB                                     ;$03A1B4 ||
    RTL                                     ;$03A1B5 |/

+   CMP.b #!CarrotTopLeft_B8                ;$03A1B6 |
    BEQ +                                   ;$03A1B8 |\
    CMP.b #!CarrotTopRight_B7               ;$03A1BA ||
    BNE ++                                  ;$03A1BC |/
+   JSR carrot_top_lift_038C2F              ;$03A1BE |
    PLB                                     ;$03A1C1 |
    RTL                                     ;$03A1C2 |

++  CMP.b #!InfoBox_B9                      ;$03A1C3 |
    BNE +                                   ;$03A1C5 |\
    JSR info_box_038D6F                     ;$03A1C7 ||
    PLB                                     ;$03A1CA ||
    RTL                                     ;$03A1CB |/

+   CMP.b #!TimedLift_BA                    ;$03A1CC |
    BNE +                                   ;$03A1CE |\
    JSR timed_lift_038DBB                   ;$03A1D0 ||
    PLB                                     ;$03A1D3 ||
    RTL                                     ;$03A1D4 |/

+   CMP.b #!CastleBlock_BB                  ;$03A1D5 |
    BNE +                                   ;$03A1D7 |\
    JSR grey_castle_block_038E79            ;$03A1D9 ||
    PLB                                     ;$03A1DC ||
    RTL                                     ;$03A1DD |/

+   CMP.b #!StatueFireball_B3               ;$03A1DE |
    BNE +                                   ;$03A1E0 |\
    JSR statue_fireball_038EEC              ;$03A1E2 ||
    PLB                                     ;$03A1E5 ||
    RTL                                     ;$03A1E6 |/

+   LDA.b SpriteNumber_9E,X                 ;$03A1E5 |
    CMP.b #!FallingSpike_B2                 ;$03A1E9 |
    BNE +                                   ;$03A1EB |\
    JSR falling_spike_039214                ;$03A1ED ||
    PLB                                     ;$03A1F0 ||
    RTL                                     ;$03A1F1 |/

+   CMP.b #!FishinBoo_AE                    ;$03A1F2 |
    BNE +                                   ;$03A1F4 |\
    JSR fishin_boo_039065                   ;$03A1F6 ||
    PLB                                     ;$03A1F9 ||
    RTL                                     ;$03A1FA |/

+   CMP.b #!ReflectingFireball_B6           ;$03A1FB |
    BNE +                                   ;$03A1FD |\
    JSR reflecting_fireball_038F75          ;$03A1FF ||
    PLB                                     ;$03A202 ||
    RTL                                     ;$03A203 |/

+   CMP.b #!BooStream_B0                    ;$03A204 |
    BNE +                                   ;$03A206 |\
    JSR boo_stream_038F7A                   ;$03A208 ||
    PLB                                     ;$03A20B ||
    RTL                                     ;$03A20C |/

+   CMP.b #!CreateEatBlock_B1               ;$03A20D |
    BNE +                                   ;$03A20F |\
    JSR create_eat_block_039284             ;$03A211 ||
    PLB                                     ;$03A214 ||
    RTL                                     ;$03A215 |/

+   CMP.b #!WoodenSpikeDown_AC              ;$03A216 |
    BEQ +                                   ;$03A218 |\
    CMP.b #!WoodenSpikeUp_AD                ;$03A21A ||
    BNE ++                                  ;$03A21C |/
+   JSR wooden_spike_039423                 ;$03A21E |
    PLB                                     ;$03A221 |
    RTL                                     ;$03A222 |

++  CMP.b #!Rex_AB                          ;$03A223 |
    BNE +                                   ;$03A225 |\
    JSR rex_main_rt_039517                  ;$03A227 ||
    PLB                                     ;$03A22A ||
    RTL                                     ;$03A22B |/

+   CMP.b #!Fishbone_AA                     ;$03A22C |
    BNE +                                   ;$03A22E |\
    JSR fishbone_0396F6                     ;$03A230 ||
    PLB                                     ;$03A233 ||
    RTL                                     ;$03A234 |/

+   CMP.b #!Reznor_A9                       ;$03A235 |
    BNE +                                   ;$03A237 |\
    JSR reznor_039890                       ;$03A239 ||
    PLB                                     ;$03A23C ||
    RTL                                     ;$03A23D |/

+   CMP.b #!Blargg_A8                       ;$03A23E |
    BNE +                                   ;$03A240 |\
    JSR blargg_039F38                       ;$03A242 ||
    PLB                                     ;$03A245 ||
    RTL                                     ;$03A246 |/

+   CMP.b #!BowserBall_A1                   ;$03A247 |
    BNE +                                   ;$03A249 |\
    JSR bowser_bowling_ball_03B163          ;$03A24B ||
    PLB                                     ;$03A24E ||
    RTL                                     ;$03A24F |/

+   CMP.b #!MechaKoopa_A2                   ;$03A250 |
    BNE .bowser_fight_03A259                ;$03A252 |\
    JSR mecha_koopa_03B2A9                  ;$03A254 ||
    PLB                                     ;$03A257 ||
    RTL                                     ;$03A258 |/

.bowser_fight_03A259
    JSL CODE_03DFCC                         ;$03A259 |
    JSR CODE_03A279                         ;$03A25D |
    JSR CODE_03B43C                         ;$03A260 |
    PLB                                     ;$03A263 |
    RTL                                     ;$03A264 |

DATA_03A265:
    db $04,$03,$02,$01,$00,$01,$02,$03
    db $04,$05,$06,$07,$07,$07,$07,$07
    db $07,$07,$07,$07

CODE_03A279:
    LDA.b Mode7XScale_38                    ;$03A279 |
    LSR                                     ;$03A27B |
    LSR                                     ;$03A27C |
    LSR                                     ;$03A27D |
    TAY                                     ;$03A27E |
    LDA.w DATA_03A265,Y                     ;$03A27F |
    STA.w BowserPalette_1429                ;$03A282 |
    LDA.w SpriteAnimationTimer_1570,X       ;$03A285 |
    CLC                                     ;$03A288 |
    ADC.b #$1E                              ;$03A289 |
    ORA.w SpriteDir_157C,X                  ;$03A28B |
    STA.w Mode7TileIndex_1BA2               ;$03A28E |
    LDA.b Frame_14                          ;$03A291 |
    LSR                                     ;$03A293 |
    AND.b #$03                              ;$03A294 |
    STA.w ClownCarPropeller_1428            ;$03A296 |
    LDA.b #$90                              ;$03A299 |
    STA.b Mode7CenterX_2A                   ;$03A29B |
    LDA.b #$C8                              ;$03A29D |
    STA.b Mode7CenterY_2C                   ;$03A29F |
    JSL CODE_03DEDF                         ;$03A2A1 |
    LDA.w BowserHurtState_14B5              ;$03A2A5 |
    BEQ CODE_03A2AD                         ;$03A2A8 |
    JSR CODE_03AF59                         ;$03A2AA |
CODE_03A2AD:
    LDA.w SpriteSprContact_1564,X           ;$03A2AD |
    BEQ CODE_03A2B5                         ;$03A2B0 |
    JSR CODE_03A3E2                         ;$03A2B2 |
CODE_03A2B5:
    LDA.w Sprite_1594,X                     ;$03A2B5 |
    BEQ CODE_03A2CE                         ;$03A2B8 |
    DEC A                                   ;$03A2BA |
    LSR                                     ;$03A2BB |
    LSR                                     ;$03A2BC |
    PHA                                     ;$03A2BD |
    LSR                                     ;$03A2BE |
    TAY                                     ;$03A2BF |
    LDA.w DATA_03A8BE,Y                     ;$03A2C0 |
    STA $02                                 ;$03A2C3 |
    PLA                                     ;$03A2C5 |
    AND.b #$03                              ;$03A2C6 |
    STA $03                                 ;$03A2C8 |
    JSR CODE_03AA6E                         ;$03A2CA |
    NOP                                     ;$03A2CD |
CODE_03A2CE:
    LDA.b SpriteLock_9D                     ;$03A2CE |
    BNE return_03A340                       ;$03A2D0 |
    STZ.w Sprite_1594,X                     ;$03A2D2 |
    LDA.b #!Priority3_30                    ;$03A2D5 |
    STA.b SpriteYXPPCCCT_64                 ;$03A2D7 |
    LDA.b Mode7XScale_38                    ;$03A2D9 |
    CMP.b #$20                              ;$03A2DB |
    BCS CODE_03A2E1                         ;$03A2DD |
    STZ.b SpriteYXPPCCCT_64                 ;$03A2DF |
CODE_03A2E1:
    JSR CODE_03A661                         ;$03A2E1 |
    LDA.w BowserWaitTimer_14B0              ;$03A2E4 |
    BEQ CODE_03A2F2                         ;$03A2E7 |
    LDA.b Frame_13                          ;$03A2E9 |
    AND.b #$03                              ;$03A2EB |
    BNE CODE_03A2F2                         ;$03A2ED |
    DEC.w BowserWaitTimer_14B0              ;$03A2EF |
CODE_03A2F2:
    LDA.b Frame_13                          ;$03A2F2 |
    AND.b #$7F                              ;$03A2F4 |
    BNE CODE_03A305                         ;$03A2F6 |
    JSL get_RNG_01ACF7                      ;$03A2F8 |
    AND.b #$01                              ;$03A2FC |
    BNE CODE_03A305                         ;$03A2FE |
    LDA.b #$0C                              ;$03A300 |
    STA.w SpriteLava_1558,X                 ;$03A302 |
CODE_03A305:
    JSR CODE_03B078                         ;$03A305 |
    LDA.w Sprite_151C,X                     ;$03A308 |
    CMP.b #$09                              ;$03A30B |
    BEQ CODE_03A31A                         ;$03A30D |
    STZ.w ClownCarImage_1427                ;$03A30F |
    LDA.w SpriteLava_1558,X                 ;$03A312 |
    BEQ CODE_03A31A                         ;$03A315 |
    INC.w ClownCarImage_1427                ;$03A317 |
CODE_03A31A:
    JSR CODE_03A5AD                         ;$03A31A |
    JSL update_x_no_gravity_018022          ;$03A31D |
    JSL update_y_no_gravity_01801A          ;$03A321 |
    LDA.w Sprite_151C,X                     ;$03A325 |
    JSL execute_pointer_0086DF              ;$03A328 |

.BowserFightPtrs:
    dw CODE_03A441                          ;$03A32C | 0 descending at the start
    dw CODE_03A6F8                          ;$03A32E | 1 swooping out
    dw CODE_03A84B                          ;$03A340 | 2 swooping in
    dw CODE_03A7AD                          ;$03A342 | 3 flames dropping
    dw CODE_03AB9F                          ;$03A344 | 4 rising up being defeated
    dw CODE_03ABBE                          ;$03A346 | 5 death smoke puffs / rotation
    dw CODE_03AC03                          ;$03A348 | 6 dropping peach/flying away
    dw CODE_03A49C                          ;$03A34A | 7 phase one
    dw CODE_03AB21                          ;$03A34C | 8 phase two
    dw CODE_03AB64                          ;$03A34E | 9 phase three

return_03A340:
    RTS                                     ;$03A340 |

DATA_03A341:
    db $D5,$DD,$23,$2B,$D5,$DD,$23,$2B
    db $D5,$DD,$23,$2B,$D5,$DD,$23,$2B
    db $D6,$DE,$22,$2A,$D6,$DE,$22,$2A
    db $D7,$DF,$21,$29,$D7,$DF,$21,$29
    db $D8,$E0,$20,$28,$D8,$E0,$20,$28
    db $DA,$E2,$1E,$26,$DA,$E2,$1E,$26
    db $DC,$E4,$1C,$24,$DC,$E4,$1C,$24
    db $E0,$E8,$18,$20,$E0,$E8,$18,$20
    db $E8,$F0,$10,$18,$E8,$F0,$10,$18
DATA_03A389:
    db $DD,$D5,$D5,$DD,$23,$2B,$2B,$23
    db $DD,$D5,$D5,$DD,$23,$2B,$2B,$23
    db $DE,$D6,$D6,$DE,$22,$2A,$2A,$22
    db $DF,$D7,$D7,$DF,$21,$29,$29,$21
    db $E0,$D8,$D8,$E0,$20,$28,$28,$20
    db $E2,$DA,$DA,$E2,$1E,$26,$26,$1E
    db $E4,$DC,$DC,$E4,$1C,$24,$24,$1C
    db $E8,$E0,$E0,$E8,$18,$20,$20,$18
    db $F0,$E8,$E8,$F0,$10,$18,$18,$10
DATA_03A3D1:
    db $80,$40,$00,$C0,$00,$C0,$80,$40
DATA_03A3D9:
    db $E3,$ED,$ED,$EB,$EB,$E9,$E9,$E7
    db $E7

CODE_03A3E2:
    JSR get_draw_info_bnk_3_03B760          ;$03A3E2 |
    LDA.w SpriteSprContact_1564,X           ;$03A3E5 |
    DEC A                                   ;$03A3E8 |
    LSR                                     ;$03A3E9 |
    STA $03                                 ;$03A3EA |
    ASL                                     ;$03A3EC |
    ASL                                     ;$03A3ED |
    ASL                                     ;$03A3EE |
    STA $02                                 ;$03A3EF |
    LDA.b #$70                              ;$03A3F1 |
    STA.w SpriteOAMIndex_15EA,X             ;$03A3F3 |
    TAY                                     ;$03A3F6 |
    PHX                                     ;$03A3F7 |
    LDX.b #$07                              ;$03A3F8 |
CODE_03A3FA:
    PHX
    TXA                                     ;$03A3FB |
    ORA $02                                 ;$03A3FC |
    TAX                                     ;$03A3FE |
    LDA $00                                 ;$03A3FF |
    CLC                                     ;$03A401 |
    ADC.w DATA_03A341,X                     ;$03A402 |
    CLC                                     ;$03A405 |
    ADC.b #$08                              ;$03A406 |
    STA.w $0300,Y                           ;$03A408 |
    LDA $01                                 ;$03A40B |
    CLC                                     ;$03A40D |
    ADC.w DATA_03A389,X                     ;$03A40E |
    CLC                                     ;$03A411 |
    ADC.b #$30                              ;$03A412 |
    STA.w $0301,Y                           ;$03A414 |
    LDX $03                                 ;$03A417 |
    LDA.w DATA_03A3D9,X                     ;$03A419 |
    STA.w $0302,Y                           ;$03A41C |
    PLX                                     ;$03A41F |
    LDA.w DATA_03A3D1,X                     ;$03A420 |
    STA.w $0303,Y                           ;$03A423 |
    INY                                     ;$03A426 |
    INY                                     ;$03A427 |
    INY                                     ;$03A428 |
    INY                                     ;$03A429 |
    DEX                                     ;$03A42A |
    BPL CODE_03A3FA                         ;$03A42B |
    PLX                                     ;$03A42D |
    LDY.b #$02                              ;$03A42E |
    LDA.b #$07                              ;$03A430 |
    JSL finish_OAM_write_01B7B3             ;$03A432 |
    RTS                                     ;$03A436 |

DATA_03A437:
    db $00,$00,$00,$00,$02,$04,$06,$08
    db $0A,$0E

CODE_03A441:
    LDA.w SpritePlayerContact_154C,X        ;$03A441 |
    BNE CODE_03A482                         ;$03A444 |
    LDA.w SpriteStun_1540,X                 ;$03A446 |
    BNE CODE_03A465                         ;$03A449 |
    LDA.b #$0E                              ;$03A44B |
    STA.w SpriteAnimationTimer_1570,X       ;$03A44D |
    LDA.b #$04                              ;$03A450 |
    STA.b SpriteYSpeed_AA,X                 ;$03A452 |
    STZ.b SpriteXSpeed_B6,X                 ;$03A454 |
    LDA.b SpriteYPosLow_D8,X                ;$03A456 |
    SEC                                     ;$03A458 |
    SBC.b Layer1YPos_1C                     ;$03A459 |
    CMP.b #$10                              ;$03A45B |
    BNE return_03A464                       ;$03A45D |
    LDA.b #$A4                              ;$03A45F |
    STA.w SpriteStun_1540,X                 ;$03A461 |
return_03A464:
    RTS                                     ;$03A464 |

CODE_03A465:
    STZ.b SpriteYSpeed_AA,X                 ;$03A465 |
    STZ.b SpriteXSpeed_B6,X                 ;$03A467 |
    CMP.b #$01                              ;$03A469 |
    BEQ CODE_03A47C                         ;$03A46B |
    CMP.b #$40                              ;$03A46D |
    BCS return_03A47B                       ;$03A46F |
    LSR                                     ;$03A471 |
    LSR                                     ;$03A472 |
    LSR                                     ;$03A473 |
    TAY                                     ;$03A474 |
    LDA.w DATA_03A437,Y                     ;$03A475 |
    STA.w SpriteAnimationTimer_1570,X       ;$03A478 |
return_03A47B:
    RTS                                     ;$03A47B |

CODE_03A47C:
    LDA.b #$24                              ;$03A47C |
    STA.w SpritePlayerContact_154C,X        ;$03A47E |
    RTS                                     ;$03A481 |

CODE_03A482:
    DEC A                                   ;$03A482 |
    BNE return_03A48F                       ;$03A483 |
    LDA.b #$07                              ;$03A485 |
    STA.w Sprite_151C,X                     ;$03A487 |
    LDA.b #$78                              ;$03A48A |
    STA.w BowserWaitTimer_14B0              ;$03A48C |
return_03A48F:
    RTS                                     ;$03A48F |

DATA_03A490:
    db $FF,$01

DATA_03A492:
    db $C8,$38

DATA_03A494:
    db $01,$FF

DATA_03A496:
    db $1C,$E4

DATA_03A498:
    db $00,$02,$04,$02

CODE_03A49C:
    JSR CODE_03A4D2                         ;$03A49C |
    JSR CODE_03A4FD                         ;$03A49F |
    JSR CODE_03A4ED                         ;$03A4A2 |
    LDA.w Sprite_1528,X                     ;$03A4A5 |
    AND.b #$01                              ;$03A4A8 |
    TAY                                     ;$03A4AA |
    LDA.b SpriteXSpeed_B6,X                 ;$03A4AB |
    CLC                                     ;$03A4AD |
    ADC.w DATA_03A490,Y                     ;$03A4AE |
    STA.b SpriteXSpeed_B6,X                 ;$03A4B1 |
    CMP.w DATA_03A492,Y                     ;$03A4B3 |
    BNE CODE_03A4BB                         ;$03A4B6 |
    INC.w Sprite_1528,X                     ;$03A4B8 |
CODE_03A4BB:
    LDA.w Sprite_1534,X                     ;$03A4BB |
    AND.b #$01                              ;$03A4BE |
    TAY                                     ;$03A4C0 |
    LDA.b SpriteYSpeed_AA,X                 ;$03A4C1 |
    CLC                                     ;$03A4C3 |
    ADC.w DATA_03A494,Y                     ;$03A4C4 |
    STA.b SpriteYSpeed_AA,X                 ;$03A4C7 |
    CMP.w DATA_03A496,Y                     ;$03A4C9 |
    BNE return_03A4D1                       ;$03A4CC |
    INC.w Sprite_1534,X                     ;$03A4CE |
return_03A4D1:
    RTS                                     ;$03A4D1 |

CODE_03A4D2:
    LDY.b #$00                              ;$03A4D2 |
    LDA.b Frame_13                          ;$03A4D4 |
    AND.b #$E0                              ;$03A4D6 |
    BNE CODE_03A4E6                         ;$03A4D8 |
    LDA.b Frame_13                          ;$03A4DA |
    AND.b #$18                              ;$03A4DC |
    LSR                                     ;$03A4DE |
    LSR                                     ;$03A4DF |
    LSR                                     ;$03A4E0 |
    TAY                                     ;$03A4E1 |
    LDA.w DATA_03A498,Y                     ;$03A4E2 |
    TAY                                     ;$03A4E5 |
CODE_03A4E6:
    TYA                                     ;$03A4E6 |
    STA.w SpriteAnimationTimer_1570,X       ;$03A4E7 |
    RTS                                     ;$03A4EA |

DATA_03A4EB:
    db $80,$00

CODE_03A4ED:
    LDA.b Frame_13                          ;$03A4ED |
    AND.b #$1F                              ;$03A4EF |
    BNE return_03A4FC                       ;$03A4F1 |
    JSR sub_horz_pos_bnk_3_03B817           ;$03A4F3 |
    LDA.w DATA_03A4EB,Y                     ;$03A4F6 |
    STA.w SpriteDir_157C,X                  ;$03A4F9 |
return_03A4FC:
    RTS                                     ;$03A4FC |

CODE_03A4FD:
    LDA.w BowserWaitTimer_14B0              ;$03A4FD |
    BNE return_03A52C                       ;$03A500 |
    LDA.w Sprite_151C,X                     ;$03A502 |
    CMP.b #$08                              ;$03A505 |
    BNE CODE_03A51A                         ;$03A507 |
    INC.w BowserAttackType_14B8             ;$03A509 |
    LDA.w BowserAttackType_14B8             ;$03A50C |
    CMP.b #$03                              ;$03A50F |
    BEQ CODE_03A51A                         ;$03A511 |
    LDA.b #$FF                              ;$03A513 |
    STA.w BowserSteelieTimer_14B6           ;$03A515 |
    BRA return_03A52C                       ;$03A518 |

CODE_03A51A:
    STZ.w BowserAttackType_14B8             ;$03A51A |
    LDA.w SpriteStatus_14C8                 ;$03A51D | NOTE: hardcoded slot 0
    BEQ CODE_03A527                         ;$03A520 |
    LDA.w SpriteStatus_14C8+1               ;$03A522 | NOTE: hardcoded slot 1
    BNE return_03A52C                       ;$03A525 |
CODE_03A527:
    LDA.b #$FF                              ;$03A527 |
    STA.w BowserWaitTimer_14B1              ;$03A529 |
return_03A52C:
    RTS                                     ;$03A52C |

DATA_03A52D:
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$02,$04,$06,$08,$0A,$0E,$0E
    db $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    db $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    db $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    db $0E,$0E,$0A,$08,$06,$04,$02,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
DATA_03A56D:
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$10,$20,$30,$40,$50,$60
    db $80,$A0,$C0,$E0,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$C0,$80,$60
    db $40,$30,$20,$10,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00

CODE_03A5AD:
    LDA.w BowserWaitTimer_14B1              ;$03A5AD |
    BEQ CODE_03A5D8                         ;$03A5B0 |
    DEC.w BowserWaitTimer_14B1              ;$03A5B2 |
    BNE CODE_03A5BD                         ;$03A5B5 |
    LDA.b #$54                              ;$03A5B7 |
    STA.w BowserWaitTimer_14B0              ;$03A5B9 |
    RTS                                     ;$03A5BC |

CODE_03A5BD:
    LSR                                     ;$03A5BD |
    LSR                                     ;$03A5BE |
    TAY                                     ;$03A5BF |
    LDA.w DATA_03A52D,Y                     ;$03A5C0 |
    STA.w SpriteAnimationTimer_1570,X       ;$03A5C3 |
    LDA.w BowserWaitTimer_14B1              ;$03A5C6 |
    CMP.b #$80                              ;$03A5C9 |
    BNE CODE_03A5D5                         ;$03A5CB |
    JSR CODE_03B019                         ;$03A5CD |
    LDA.b #!SFXSpringboard_08               ;$03A5D0 |
    STA.w SPCIO3_1DFC                       ;$03A5D2 |
CODE_03A5D5:
    PLA
    PLA                                     ;$03A5D6 |
    RTS                                     ;$03A5D7 |

CODE_03A5D8:
    LDA.w BowserSteelieTimer_14B6           ;$03A5D8 |
    BEQ return_03A60D                       ;$03A5DB |
    DEC.w BowserSteelieTimer_14B6           ;$03A5DD |
    BEQ CODE_03A60E                         ;$03A5E0 |
    LSR                                     ;$03A5E2 |
    LSR                                     ;$03A5E3 |
    TAY                                     ;$03A5E4 |
    LDA.w DATA_03A52D,Y                     ;$03A5E5 |
    STA.w SpriteAnimationTimer_1570,X       ;$03A5E8 |
    LDA.w DATA_03A56D,Y                     ;$03A5EB |
    STA.b Mode7Angle_36                     ;$03A5EE |
    STZ.b Mode7Angle_36+1                   ;$03A5F0 |
    CMP.b #$FF                              ;$03A5F2 |
    BNE CODE_03A5FC                         ;$03A5F4 |
    STZ.b Mode7Angle_36                     ;$03A5F6 |
    INC.b Mode7Angle_36+1                   ;$03A5F8 |
    STZ.b SpriteYXPPCCCT_64                 ;$03A5FA |
CODE_03A5FC:
    LDA.w BowserSteelieTimer_14B6           ;$03A5FC |
    CMP.b #$80                              ;$03A5FF |
    BNE CODE_03A60B                         ;$03A601 |
    LDA.b #!SFXBulletBill_09                ;$03A603 |
    STA.w SPCIO3_1DFC                       ;$03A605 |
    JSR CODE_03A61D                         ;$03A608 |
CODE_03A60B:
    PLA
    PLA                                     ;$03A60C |
return_03A60D:
    RTS                                     ;$03A60D |

CODE_03A60E:
    LDA.b #$60                              ;$03A60E |
    LDY.w BowserAttackType_14B8             ;$03A610 |
    CPY.b #$02                              ;$03A613 |
    BEQ CODE_03A619                         ;$03A615 |
    LDA.b #$20                              ;$03A617 |
CODE_03A619:
    STA.w BowserWaitTimer_14B0              ;$03A619 |
    RTS                                     ;$03A61C |

CODE_03A61D:
    LDA.b #!StatusNormal_08                 ;$03A61D |
    STA.w SpriteStatus_14C8+8               ;$03A61F | NOTE: hardcoded slot 8
    LDA.b #!BowserBall_A1                   ;$03A622 |
    STA.b SpriteNumber_9E+8                 ;$03A624 | NOTE: hardcoded slot 8
    LDA.b SpriteXPosLow_E4,X                ;$03A626 |
    CLC                                     ;$03A628 |
    ADC.b #$08                              ;$03A629 |
    STA.b SpriteXPosLow_E4+8                ;$03A62B | NOTE: hardcoded slot 8
    LDA.w SpriteXPosHigh_14E0,X             ;$03A62D |
    ADC.b #$00                              ;$03A630 |
    STA.w SpriteXPosHigh_14E0+8             ;$03A632 | NOTE: hardcoded slot 8
    LDA.b SpriteYPosLow_D8,X                ;$03A635 |
    CLC                                     ;$03A637 |
    ADC.b #$40                              ;$03A638 |
    STA.b SpriteYPosLow_D8+8                ;$03A63A | NOTE: hardcoded slot 8
    LDA.w SpriteYPosHigh_14D4,X             ;$03A63C |
    ADC.b #$00                              ;$03A63F |
    STA.w SpriteYPosHigh_14D4+8             ;$03A641 | NOTE: hardcoded slot 8
    PHX                                     ;$03A644 |
    LDX.b #$08                              ;$03A645 |
    JSL init_sprite_tables_07F7D2           ;$03A647 | init slot 8
    PLX                                     ;$03A64B |
    RTS                                     ;$03A64C |

DATA_03A64D:
    db $00,$00,$00,$00,$FC,$F8,$F4,$F0
    db $F4,$F8,$FC,$00,$04,$08,$0C,$10
    db $0C,$08,$04,$00

CODE_03A661:
    LDA.w BowserHurtState_14B5              ;$03A661 |
    BEQ return_03A6BF                       ;$03A664 |
    STZ.w BowserWaitTimer_14B1              ;$03A666 |
    STZ.w BowserSteelieTimer_14B6           ;$03A669 |
    DEC.w BowserHurtState_14B5              ;$03A66C |
    BNE CODE_03A691                         ;$03A66F |
    LDA.b #$50                              ;$03A671 |
    STA.w BowserWaitTimer_14B0              ;$03A673 |
    DEC.w SpriteMisc_187B,X                 ;$03A676 |
    BNE CODE_03A691                         ;$03A679 |
    LDA.w Sprite_151C,X                     ;$03A67B |
    CMP.b #$09                              ;$03A67E |
    BEQ CODE_03A6C0                         ;$03A680 |
    LDA.b #$02                              ;$03A682 |
    STA.w SpriteMisc_187B,X                 ;$03A684 |
    LDA.b #$01                              ;$03A687 |
    STA.w Sprite_151C,X                     ;$03A689 |
    LDA.b #$80                              ;$03A68C |
    STA.w SpriteStun_1540,X                 ;$03A68E |
CODE_03A691:
    PLY
    PLY                                     ;$03A692 |
    PHA                                     ;$03A693 |
    LDA.w BowserHurtState_14B5              ;$03A694 |
    LSR                                     ;$03A697 |
    LSR                                     ;$03A698 |
    TAY                                     ;$03A699 |
    LDA.w DATA_03A64D,Y                     ;$03A69A |
    STA.b Mode7Angle_36                     ;$03A69D |
    STZ.b Mode7Angle_36+1                   ;$03A69F |
    BPL CODE_03A6A5                         ;$03A6A1 |
    INC.b Mode7Angle_36+1                   ;$03A6A3 |
CODE_03A6A5:
    PLA
    LDY.b #$0C                              ;$03A6A6 |
    CMP.b #$40                              ;$03A6A8 |
    BCS CODE_03A6B6                         ;$03A6AA |
CODE_03A6AC:
    LDA.b Frame_13                          ;$03A6AC |
    LDY.b #$10                              ;$03A6AE |
    AND.b #$04                              ;$03A6B0 |
    BEQ CODE_03A6B6                         ;$03A6B2 |
    LDY.b #$12                              ;$03A6B4 |
CODE_03A6B6:
    TYA                                     ;$03A6B6 |
    STA.w SpriteAnimationTimer_1570,X       ;$03A6B7 |
    LDA.b #$02                              ;$03A6BA |
    STA.w ClownCarImage_1427                ;$03A6BC |
return_03A6BF:
    RTS                                     ;$03A6BF |

CODE_03A6C0:
    LDA.b #$04                              ;$03A6C0 |
    STA.w Sprite_151C,X                     ;$03A6C2 |
    STZ.b SpriteXSpeed_B6,X                 ;$03A6C5 |
    RTS                                     ;$03A6C7 |

kill_most_sprites_03A6C8:
    LDY.b #$09                              ;$03A6C8 |
CODE_03A6CA:
    LDA.w SpriteStatus_14C8,Y               ;$03A6CA |
    BEQ CODE_03A6EC                         ;$03A6CD |
    LDA.w SpriteNumber_9E,Y                 ;$03A6CF |
    CMP.b #!Reznor_A9                       ;$03A6D2 |
    BEQ CODE_03A6EC                         ;$03A6D4 |
    CMP.b #!KoopaKid_29                     ;$03A6D6 |
    BEQ CODE_03A6EC                         ;$03A6D8 |
    CMP.b #!Bowser_A0                       ;$03A6DA |
    BEQ CODE_03A6EC                         ;$03A6DC |
    CMP.b #!BigBooBoss_C5                   ;$03A6DE |
    BEQ CODE_03A6EC                         ;$03A6E0 |
    LDA.b #!StatusSpinkill_04               ;$03A6E2 |
    STA.w SpriteStatus_14C8,Y               ;$03A6E4 |
    LDA.b #$1F                              ;$03A6E7 |
    STA.w SpriteStun_1540,Y                 ;$03A6E9 |
CODE_03A6EC:
    DEY                                     ;$03A6EC |
    BPL CODE_03A6CA                         ;$03A6ED |
    RTL                                     ;$03A6EF |

DATA_03A6F0:
    db $0E,$0E,$0A,$08,$06,$04,$02,$00

CODE_03A6F8:
    LDA.w SpriteStun_1540,X                 ;$03A6F8 |
    BEQ CODE_03A731                         ;$03A6FB |
    CMP.b #$01                              ;$03A6FD |
    BNE CODE_03A706                         ;$03A6FF |
    LDY.b #!MusicBowserZoomOut_17           ;$03A701 |
    STY.w SPCIO2_1DFB                       ;$03A703 |
CODE_03A706:
    LSR                                     ;$03A706 |
    LSR                                     ;$03A707 |
    LSR                                     ;$03A708 |
    LSR                                     ;$03A709 |
    TAY                                     ;$03A70A |
    LDA.w DATA_03A6F0,Y                     ;$03A70B |
    STA.w SpriteAnimationTimer_1570,X       ;$03A70E |
    STZ.b SpriteXSpeed_B6,X                 ;$03A711 |
    STZ.b SpriteYSpeed_AA,X                 ;$03A713 |
    STZ.w Sprite_1528,X                     ;$03A715 |
    STZ.w Sprite_1534,X                     ;$03A718 |
    STZ.w BowserFlyawayCounter_14B2         ;$03A71B |
    RTS                                     ;$03A71E |

DATA_03A71F:
    db $01,$FF

DATA_03A721:
    db $10,$80

DATA_03A723:
    db $07,$03

DATA_03A725:
    db $FF,$01

DATA_03A727:
    db $F0,$08

DATA_03A729:
    db $01,$FF

DATA_03A72B:
    db $03,$03

DATA_03A72D:
    db $60,$02

DATA_03A72F:
    db $01,$01

CODE_03A731:
    LDY.w Sprite_1528,X                     ;$03A731 |
    CPY.b #$02                              ;$03A734 |
    BCS CODE_03A74F                         ;$03A736 |
    LDA.b Frame_13                          ;$03A738 |
    AND.w DATA_03A723,Y                     ;$03A73A |
    BNE CODE_03A74F                         ;$03A73D |
    LDA.b SpriteXSpeed_B6,X                 ;$03A73F |
    CLC                                     ;$03A741 |
    ADC.w DATA_03A71F,Y                     ;$03A742 |
    STA.b SpriteXSpeed_B6,X                 ;$03A745 |
    CMP.w DATA_03A721,Y                     ;$03A747 |
    BNE CODE_03A74F                         ;$03A74A |
    INC.w Sprite_1528,X                     ;$03A74C |
CODE_03A74F:
    LDY.w Sprite_1534,X                     ;$03A74F |
    CPY.b #$02                              ;$03A752 |
    BCS CODE_03A76D                         ;$03A754 |
    LDA.b Frame_13                          ;$03A756 |
    AND.w DATA_03A72B,Y                     ;$03A758 |
    BNE CODE_03A76D                         ;$03A75B |
    LDA.b SpriteYSpeed_AA,X                 ;$03A75D |
    CLC                                     ;$03A75F |
    ADC.w DATA_03A725,Y                     ;$03A760 |
    STA.b SpriteYSpeed_AA,X                 ;$03A763 |
    CMP.w DATA_03A727,Y                     ;$03A765 |
    BNE CODE_03A76D                         ;$03A768 |
    INC.w Sprite_1534,X                     ;$03A76A |
CODE_03A76D:
    LDY.w BowserFlyawayCounter_14B2         ;$03A76D |
    CPY.b #$02                              ;$03A770 |
    BEQ CODE_03A794                         ;$03A772 |
    LDA.b Frame_13                          ;$03A774 |
    AND.w DATA_03A72F,Y                     ;$03A776 |
    BNE CODE_03A78D                         ;$03A779 |
    LDA.b Mode7XScale_38                    ;$03A77B |
    CLC                                     ;$03A77D |
    ADC.w DATA_03A729,Y                     ;$03A77E |
    STA.b Mode7XScale_38                    ;$03A781 |
    STA.b Mode7YScale_39                    ;$03A783 |
    CMP.w DATA_03A72D,Y                     ;$03A785 |
    BNE CODE_03A78D                         ;$03A788 |
    INC.w BowserFlyawayCounter_14B2         ;$03A78A |
CODE_03A78D:
    LDA.w SpriteXPosHigh_14E0,X             ;$03A78D |
    CMP.b #$FE                              ;$03A790 |
    BNE return_03A7AC                       ;$03A792 |
CODE_03A794:
    LDA.b #$03                              ;$03A794 |
    STA.w Sprite_151C,X                     ;$03A796 |
    LDA.b #$80                              ;$03A799 |
    STA.w BowserWaitTimer_14B0              ;$03A79B |
    JSL get_RNG_01ACF7                      ;$03A79E |
    AND.b #$F0                              ;$03A7A2 |
    STA.w BowserFireXPos_14B7               ;$03A7A4 |
    LDA.b #!MusicBowserInterlude_1D         ;$03A7A7 |
    STA.w SPCIO2_1DFB                       ;$03A7A9 |
return_03A7AC:
    RTS                                     ;$03A7AC |

CODE_03A7AD:
    LDA.b #$60                              ;$03A7AD |
    STA.b Mode7XScale_38                    ;$03A7AF |
    STA.b Mode7YScale_39                    ;$03A7B1 |
    LDA.b #$FF                              ;$03A7B3 |
    STA.w SpriteXPosHigh_14E0,X             ;$03A7B5 |
    LDA.b #$60                              ;$03A7B8 |
    STA.b SpriteXPosLow_E4,X                ;$03A7BA |
    LDA.w BowserWaitTimer_14B0              ;$03A7BC |
    BNE CODE_03A7DF                         ;$03A7BF |
    LDA.b #!MusicBowserZoomIn_18            ;$03A7C1 |
    STA.w SPCIO2_1DFB                       ;$03A7C3 |
    LDA.b #$02                              ;$03A7C6 |
    STA.w Sprite_151C,X                     ;$03A7C8 |
    LDA.b #$18                              ;$03A7CB |
    STA.b SpriteYPosLow_D8,X                ;$03A7CD |
    LDA.b #$00                              ;$03A7CF |
    STA.w SpriteYPosHigh_14D4,X             ;$03A7D1 |
    LDA.b #$08                              ;$03A7D4 |
    STA.b Mode7XScale_38                    ;$03A7D6 |
    STA.b Mode7YScale_39                    ;$03A7D8 |
    LDA.b #$64                              ;$03A7DA |
    STA.b SpriteXSpeed_B6,X                 ;$03A7DC |
    RTS                                     ;$03A7DE |

CODE_03A7DF:
    CMP.b #$60                              ;$03A7DF |
    BCS return_03A840                       ;$03A7E1 |
    LDA.b Frame_13                          ;$03A7E3 |
    AND.b #$1F                              ;$03A7E5 |
    BNE return_03A840                       ;$03A7E7 |
    LDY.b #$07                              ;$03A7E9 |
CODE_03A7EB:
    LDA.w SpriteStatus_14C8,Y               ;$03A7EB |
    BEQ CODE_03A7F6                         ;$03A7EE |
    DEY                                     ;$03A7F0 |
    CPY.b #$01                              ;$03A7F1 |
    BNE CODE_03A7EB                         ;$03A7F3 |
    RTS                                     ;$03A7F5 |

CODE_03A7F6:
    LDA.b #!SFXFireSpit_17                  ;$03A7F6 |
    STA.w SPCIO3_1DFC                       ;$03A7F8 |
    LDA.b #!StatusNormal_08                 ;$03A7FB |
    STA.w SpriteStatus_14C8,Y               ;$03A7FD |
    LDA.b #!Podoboo_33                      ;$03A800 |
    STA.w SpriteNumber_9E,Y                 ;$03A802 |
    LDA.w BowserFireXPos_14B7               ;$03A805 |
    PHA                                     ;$03A808 |
    STA.w SpriteXPosLow_E4,y                ;$03A809 |
    CLC                                     ;$03A80C |
    ADC.b #$20                              ;$03A80D |
    STA.w BowserFireXPos_14B7               ;$03A80F |
    LDA.b #$00                              ;$03A812 |
    STA.w SpriteXPosHigh_14E0,Y             ;$03A814 |
    LDA.b #$00                              ;$03A817 |
    STA.w SpriteYPosLow_D8,Y                ;$03A819 |
    STA.w SpriteYPosHigh_14D4,Y             ;$03A81C |
    PHX                                     ;$03A81F |
    TYX                                     ;$03A820 |
    JSL init_sprite_tables_07F7D2           ;$03A821 |
    INC.b SpritePhase_C2,X                  ;$03A825 |
    ASL.w dnctswye_1686,X                   ;$03A827 |
    LSR.w dnctswye_1686,X                   ;$03A82A |
    LDA.b #$39                              ;$03A82D |
    STA.w dscccccc_1662,X                   ;$03A82F |
    PLX                                     ;$03A832 |
    PLA                                     ;$03A833 |
    LSR                                     ;$03A834 |
    LSR                                     ;$03A835 |
    LSR                                     ;$03A836 |
    LSR                                     ;$03A837 |
    LSR                                     ;$03A838 |
    TAY                                     ;$03A839 |
    LDA.w bowser_music_03A841,Y             ;$03A83A |
    STA.w SPCIO3_1DFC                       ;$03A83D |
return_03A840:
    RTS                                     ;$03A840 |

bowser_music_03A841:
    db !SFXPodoboo_2D

; TODO: unknown values
bowser_musics_03A842:
    db $2E,$2F,$30,$31,$32,$33,$34
    db !MusicBowserFight3_19
    db !MusicBowserFight4_1A

CODE_03A84B:
    STZ.b SpriteYSpeed_AA,X                 ;$03A84B |
    LDA.w SpriteStun_1540,X                 ;$03A84D |
    BNE CODE_03A86E                         ;$03A850 |
    LDA.b SpriteXSpeed_B6,X                 ;$03A852 |
    BEQ CODE_03A858                         ;$03A854 |
    DEC.b SpriteXSpeed_B6,X                 ;$03A856 |
CODE_03A858:
    LDA.b Frame_13                          ;$03A858 |
    AND.b #$03                              ;$03A85A |
    BNE return_03A86D                       ;$03A85C |
    INC.b Mode7XScale_38                    ;$03A85E |
    INC.b Mode7YScale_39                    ;$03A860 |
    LDA.b Mode7XScale_38                    ;$03A862 |
    CMP.b #$20                              ;$03A864 |
    BNE return_03A86D                       ;$03A866 |
    LDA.b #$FF                              ;$03A868 |
    STA.w SpriteStun_1540,X                 ;$03A86A |
return_03A86D:
    RTS                                     ;$03A86D |

CODE_03A86E:
    CMP.b #$A0                              ;$03A86E |
    BNE CODE_03A877                         ;$03A870 |
    PHA                                     ;$03A872 |
    JSR CODE_03A8D6                         ;$03A873 |
    PLA                                     ;$03A876 |
CODE_03A877:
    STZ.b SpriteXSpeed_B6,X                 ;$03A877 |
    STZ.b SpriteYSpeed_AA,X                 ;$03A879 |
    CMP.b #$01                              ;$03A87B |
    BEQ CODE_03A89D                         ;$03A87D |
    CMP.b #$40                              ;$03A87F |
    BCS CODE_03A8AE                         ;$03A881 |
    CMP.b #$3F                              ;$03A883 |
    BNE CODE_03A892                         ;$03A885 |
    PHA                                     ;$03A887 |
    LDY.w BowserMusicIndex_14B4             ;$03A888 |
    LDA.w bowser_musics_03A842,Y            ;$03A88B |
    STA.w SPCIO2_1DFB                       ;$03A88E |
    PLA                                     ;$03A891 |
CODE_03A892:
    LSR                                     ;$03A892 |
    LSR                                     ;$03A893 |
    LSR                                     ;$03A894 |
    TAY                                     ;$03A895 |
    LDA.w DATA_03A437,Y                     ;$03A896 |
    STA.w SpriteAnimationTimer_1570,X       ;$03A899 |
    RTS                                     ;$03A89C |

CODE_03A89D:
    LDA.w BowserMusicIndex_14B4             ;$03A89D |
    INC A                                   ;$03A8A0 |
    STA.w Sprite_151C,X                     ;$03A8A1 |
    STZ.b SpriteXSpeed_B6,X                 ;$03A8A4 |
    STZ.b SpriteYSpeed_AA,X                 ;$03A8A6 |
    LDA.b #$80                              ;$03A8A8 |
    STA.w BowserWaitTimer_14B0              ;$03A8AA |
    RTS                                     ;$03A8AD |

CODE_03A8AE:
    CMP.b #$E8                              ;$03A8AE |
    BNE CODE_03A8B7                         ;$03A8B0 |
    LDY.b #!SFXPeachExitsCar_2A             ;$03A8B2 |
    STY.w SPCIO0_1DF9                       ;$03A8B4 |
CODE_03A8B7:
    SEC                                     ;$03A8B7 |
    SBC.b #$3F                              ;$03A8B8 |
    STA.w Sprite_1594,X                     ;$03A8BA |
    RTS                                     ;$03A8BD |

DATA_03A8BE:
    db $00,$00,$00,$08,$10,$14,$14,$16
    db $16,$18,$18,$17,$16,$16,$17,$18
    db $18,$17,$14,$10,$0C,$08,$04,$00

CODE_03A8D6:
    LDY.b #$07                              ;$03A8D6 |
CODE_03A8D8:
    LDA.w SpriteStatus_14C8,Y               ;$03A8D8 |
    BEQ CODE_03A8E3                         ;$03A8DB |
    DEY                                     ;$03A8DD |
    CPY.b #$01                              ;$03A8DE |
    BNE CODE_03A8D8                         ;$03A8E0 |
    RTS                                     ;$03A8E2 |

CODE_03A8E3:
    LDA.b #!SFXMagikoopaMagic_10            ;$03A8E3 |
    STA.w SPCIO0_1DF9                       ;$03A8E5 |
    LDA.b #!StatusNormal_08                 ;$03A8E8 |
    STA.w SpriteStatus_14C8,Y               ;$03A8EA |
    LDA.b #!Mushroom_74                     ;$03A8ED |
    STA.w SpriteNumber_9E,Y                 ;$03A8EF |
    LDA.b SpriteXPosLow_E4,X                ;$03A8F2 |
    CLC                                     ;$03A8F4 |
    ADC.b #$04                              ;$03A8F5 |
    STA.w SpriteXPosLow_E4,y                ;$03A8F7 |
    LDA.w SpriteXPosHigh_14E0,X             ;$03A8FA |
    ADC.b #$00                              ;$03A8FD |
    STA.w SpriteXPosHigh_14E0,Y             ;$03A8FF |
    LDA.b SpriteYPosLow_D8,X                ;$03A902 |
    CLC                                     ;$03A904 |
    ADC.b #$18                              ;$03A905 |
    STA.w SpriteYPosLow_D8,Y                ;$03A907 |
    LDA.w SpriteYPosHigh_14D4,X             ;$03A90A |
    ADC.b #$00                              ;$03A90D |
    STA.w SpriteYPosHigh_14D4,Y             ;$03A90F |
    PHX                                     ;$03A912 |
    TYX                                     ;$03A913 |
    JSL init_sprite_tables_07F7D2           ;$03A914 |
    LDA.b #$C0                              ;$03A918 |
    STA.b SpriteYSpeed_AA,X                 ;$03A91A |
    STZ.w SpriteDir_157C,X                  ;$03A91C |
    LDY.b #$0C                              ;$03A91F |
    LDA.b SpriteXPosLow_E4,X                ;$03A921 |
    BPL CODE_03A92A                         ;$03A923 |
    LDY.b #$F4                              ;$03A925 |
    INC.w SpriteDir_157C,X                  ;$03A927 |
CODE_03A92A:
    STY.b SpriteXSpeed_B6,X                 ;$03A92A |
    PLX                                     ;$03A92C |
    RTS                                     ;$03A92D |

DATA_03A92E:
    db $00,$08,$00,$08,$00,$08,$00,$08
    db $00,$08,$00,$08,$00,$08,$00,$08
    db $00,$08,$00,$08,$00,$08,$00,$08
    db $00,$08,$00,$08,$00,$08,$00,$08
    db $00,$08,$00,$08,$00,$08,$00,$08
    db $00,$08,$00,$08,$00,$08,$00,$08
    db $08,$00,$08,$00,$08,$00,$08,$00
    db $08,$00,$08,$00,$08,$00,$08,$00
    db $08,$00,$08,$00,$08,$00,$08,$00
    db $08,$00,$08,$00,$08,$00,$08,$00
DATA_03A97E:
    db $00,$00,$08,$08,$00,$00,$08,$08
    db $00,$00,$08,$08,$00,$00,$08,$08
    db $00,$00,$10,$10,$00,$00,$10,$10
    db $00,$00,$10,$10,$00,$00,$10,$10
    db $00,$00,$10,$10,$00,$00,$10,$10
    db $00,$00,$10,$10,$00,$00,$10,$10
    db $00,$00,$10,$10,$00,$00,$10,$10
    db $00,$00,$10,$10,$00,$00,$10,$10
    db $00,$00,$10,$10,$00,$00,$10,$10
    db $00,$00,$10,$10,$00,$00,$10,$10
DATA_03A9CE:
    db $05,$06,$15,$16,$9D,$9E,$4E,$AE
    db $06,$05,$16,$15,$9E,$9D,$AE,$4E
    db $8A,$8B,$AA,$68,$83,$84,$AA,$68
    db $8A,$8B,$80,$81,$83,$84,$80,$81
    db $85,$86,$A5,$A6,$83,$84,$A5,$A6
    db $82,$83,$A2,$A3,$82,$83,$A2,$A3
    db $8A,$8B,$AA,$68,$83,$84,$AA,$68
    db $8A,$8B,$80,$81,$83,$84,$80,$81
    db $85,$86,$A5,$A6,$83,$84,$A5,$A6
    db $82,$83,$A2,$A3,$82,$83,$A2,$A3
DATA_03AA1E:
    db $01,$01,$01,$01,$01,$01,$01,$01
    db $41,$41,$41,$41,$41,$41,$41,$41
    db $01,$01,$01,$01,$01,$01,$01,$01
    db $01,$01,$01,$01,$01,$01,$01,$01
    db $00,$00,$00,$00,$01,$01,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $41,$41,$41,$41,$41,$41,$41,$41
    db $41,$41,$41,$41,$41,$41,$41,$41
    db $40,$40,$40,$40,$41,$41,$40,$40
    db $40,$40,$40,$40,$40,$40,$40,$40

CODE_03AA6E:
    LDA.b SpriteXPosLow_E4,X                ;$03AA6E |
    CLC                                     ;$03AA70 |
    ADC.b #$04                              ;$03AA71 |
    SEC                                     ;$03AA73 |
    SBC.b Layer1XPos_1A                     ;$03AA74 |
    STA $00                                 ;$03AA76 |
    LDA.b SpriteYPosLow_D8,X                ;$03AA78 |
    CLC                                     ;$03AA7A |
    ADC.b #$20                              ;$03AA7B |
    SEC                                     ;$03AA7D |
    SBC $02                                 ;$03AA7E |
    SEC                                     ;$03AA80 |
    SBC.b Layer1YPos_1C                     ;$03AA81 |
    STA $01                                 ;$03AA83 |
    CPY.b #$08                              ;$03AA85 |
    BCC CODE_03AAC6                         ;$03AA87 |
    CPY.b #$10                              ;$03AA89 |
    BCS CODE_03AAC6                         ;$03AA8B |
    LDA $00                                 ;$03AA8D |
    SEC                                     ;$03AA8F |
    SBC.b #$04                              ;$03AA90 |
    STA.w $02A0                             ;$03AA92 |
    CLC                                     ;$03AA95 |
    ADC.b #$10                              ;$03AA96 |
    STA.w $02A4                             ;$03AA98 |
    LDA $01                                 ;$03AA9B |
    SEC                                     ;$03AA9D |
    SBC.b #$18                              ;$03AA9E |
    STA.w $02A1                             ;$03AAA0 |
    STA.w $02A5                             ;$03AAA3 |
    LDA.b #$20                              ;$03AAA6 |
    STA.w $02A2                             ;$03AAA8 |
    LDA.b #$22                              ;$03AAAB |
    STA.w $02A6                             ;$03AAAD |
    LDA.b Frame_14                          ;$03AAB0 |
    LSR                                     ;$03AAB2 |
    AND.b #$06                              ;$03AAB3 |
    INC A                                   ;$03AAB5 |
    INC A                                   ;$03AAB6 |
    INC A                                   ;$03AAB7 |
    STA.w $02A3                             ;$03AAB8 |
    STA.w $02A7                             ;$03AABB |
    LDA.b #$02                              ;$03AABE |
    STA.w OAMTileSize_0420+$28              ;$03AAC0 | $0448
    STA.w OAMTileSize_0420+$29              ;$03AAC3 | $0449
CODE_03AAC6:
    LDY.b #$70                              ;$03AAC6 |
CODE_03AAC8:
    LDA $03                                 ;$03AAC8 |
    ASL                                     ;$03AACA |
    ASL                                     ;$03AACB |
    STA $04                                 ;$03AACC |
    PHX                                     ;$03AACE |
    LDX.b #$03                              ;$03AACF |
CODE_03AAD1:
    PHX
    TXA                                     ;$03AAD2 |
    CLC                                     ;$03AAD3 |
    ADC $04                                 ;$03AAD4 |
    TAX                                     ;$03AAD6 |
    LDA $00                                 ;$03AAD7 |
    CLC                                     ;$03AAD9 |
    ADC.w DATA_03A92E,X                     ;$03AADA |
    STA.w $0300,Y                           ;$03AADD |
    LDA $01                                 ;$03AAE0 |
    CLC                                     ;$03AAE2 |
    ADC.w DATA_03A97E,X                     ;$03AAE3 |
    STA.w $0301,Y                           ;$03AAE6 |
    LDA.w DATA_03A9CE,X                     ;$03AAE9 |
    STA.w $0302,Y                           ;$03AAEC |
    LDA.w DATA_03AA1E,X                     ;$03AAEF |
    PHX                                     ;$03AAF2 |
    LDX.w CurrentSprite_15E9                ;$03AAF3 |
    CPX.b #$09                              ;$03AAF6 |
    BEQ CODE_03AAFC                         ;$03AAF8 |
    ORA.b #$30                              ;$03AAFA |
CODE_03AAFC:
    STA.w $0303,Y                           ;$03AAFC |
    PLX                                     ;$03AAFF |
    PHY                                     ;$03AB00 |
    TYA                                     ;$03AB01 |
    LSR                                     ;$03AB02 |
    LSR                                     ;$03AB03 |
    TAY                                     ;$03AB04 |
    LDA.b #$02                              ;$03AB05 |
    STA.w OAMTileSize_0420+$40,Y            ;$03AB07 | $0460,Y
    PLY                                     ;$03AB0A |
    INY                                     ;$03AB0B |
    INY                                     ;$03AB0C |
    INY                                     ;$03AB0D |
    INY                                     ;$03AB0E |
    PLX                                     ;$03AB0F |
    DEX                                     ;$03AB10 |
    BPL CODE_03AAD1                         ;$03AB11 |
    PLX                                     ;$03AB13 |
    RTS                                     ;$03AB14 |

DATA_03AB15:
    db $01,$FF

DATA_03AB17:
    db $20,$E0

DATA_03AB19:
    db $02,$FE

DATA_03AB1B:
    db $20,$E0,$01,$FF,$10,$F0

CODE_03AB21:
    JSR CODE_03A4FD                         ;$03AB21 |
    JSR CODE_03A4D2                         ;$03AB24 |
    JSR CODE_03A4ED                         ;$03AB27 |
    LDA.b Frame_13                          ;$03AB2A |
    AND.b #$00                              ;$03AB2C |
    BNE CODE_03AB4B                         ;$03AB2E |
    LDY.b #$00                              ;$03AB30 |
    LDA.b SpriteXPosLow_E4,X                ;$03AB32 |
    CMP.b PlayerXPos_94                     ;$03AB34 |
    LDA.w SpriteXPosHigh_14E0,X             ;$03AB36 |
    SBC.b PlayerXPos_94+1                   ;$03AB39 |
    BMI CODE_03AB3E                         ;$03AB3B |
    INY                                     ;$03AB3D |
CODE_03AB3E:
    LDA.b SpriteXSpeed_B6,X                 ;$03AB3E |
    CMP.w DATA_03AB17,Y                     ;$03AB40 |
    BEQ CODE_03AB4B                         ;$03AB43 |
    CLC                                     ;$03AB45 |
    ADC.w DATA_03AB15,Y                     ;$03AB46 |
    STA.b SpriteXSpeed_B6,X                 ;$03AB49 |
CODE_03AB4B:
    LDY.b #$00                              ;$03AB4B |
    LDA.b SpriteYPosLow_D8,X                ;$03AB4D |
    CMP.b #$10                              ;$03AB4F |
    BMI CODE_03AB54                         ;$03AB51 |
    INY                                     ;$03AB53 |
CODE_03AB54:
    LDA.b SpriteYSpeed_AA,X                 ;$03AB54 |
    CMP.w DATA_03AB1B,Y                     ;$03AB56 |
    BEQ return_03AB61                       ;$03AB59 |
    CLC                                     ;$03AB5B |
    ADC.w DATA_03AB19,Y                     ;$03AB5C |
    STA.b SpriteYSpeed_AA,X                 ;$03AB5F |
return_03AB61:
    RTS                                     ;$03AB61 |

DATA_03AB62:
    db $10,$F0

CODE_03AB64:
    LDA.b #$03                              ;$03AB64 |
    STA.w ClownCarImage_1427                ;$03AB66 |
    JSR CODE_03A4FD                         ;$03AB69 |
    JSR CODE_03A4D2                         ;$03AB6C |
    JSR CODE_03A4ED                         ;$03AB6F |
    LDA.b SpriteYSpeed_AA,X                 ;$03AB72 |
    CLC                                     ;$03AB74 |
    ADC.b #$03                              ;$03AB75 |
    STA.b SpriteYSpeed_AA,X                 ;$03AB77 |
    LDA.b SpriteYPosLow_D8,X                ;$03AB79 |
    CMP.b #$64                              ;$03AB7B |
    BCC return_03AB9E                       ;$03AB7D |
    LDA.w SpriteYPosHigh_14D4,X             ;$03AB7F |
    BMI return_03AB9E                       ;$03AB82 |
    LDA.b #$64                              ;$03AB84 |
    STA.b SpriteYPosLow_D8,X                ;$03AB86 |
    LDA.b #$A0                              ;$03AB88 |
    STA.b SpriteYSpeed_AA,X                 ;$03AB8A |
    LDA.b #!SFXBulletBill_09                ;$03AB8C |
    STA.w SPCIO3_1DFC                       ;$03AB8E |
    JSR sub_horz_pos_bnk_3_03B817           ;$03AB91 |
    LDA.w DATA_03AB62,Y                     ;$03AB94 |
    STA.b SpriteXSpeed_B6,X                 ;$03AB97 |
    LDA.b #$20                              ;$03AB99 |
    STA.w ScreenShakeTimer_1887             ;$03AB9B |
return_03AB9E:
    RTS                                     ;$03AB9E |

CODE_03AB9F:
    JSR CODE_03A6AC                         ;$03AB9F |
    LDA.w SpriteYPosHigh_14D4,X             ;$03ABA2 |
    BMI CODE_03ABAF                         ;$03ABA5 |
    BNE CODE_03ABB9                         ;$03ABA7 |
    LDA.b SpriteYPosLow_D8,X                ;$03ABA9 |
    CMP.b #$10                              ;$03ABAB |
    BCS CODE_03ABB9                         ;$03ABAD |
CODE_03ABAF:
    LDA.b #$05                              ;$03ABAF |
    STA.w Sprite_151C,X                     ;$03ABB1 |
    LDA.b #$60                              ;$03ABB4 |
    STA.w SpriteStun_1540,X                 ;$03ABB6 |
CODE_03ABB9:
    LDA.b #$F8                              ;$03ABB9 |
    STA.b SpriteYSpeed_AA,X                 ;$03ABBB |
    RTS                                     ;$03ABBD |

CODE_03ABBE:
    JSR CODE_03A6AC                         ;$03ABBE |
    STZ.b SpriteXSpeed_B6,X                 ;$03ABC1 |
    STZ.b SpriteYSpeed_AA,X                 ;$03ABC3 |
    LDA.w SpriteStun_1540,X                 ;$03ABC5 |
    BNE CODE_03ABEB                         ;$03ABC8 |
    LDA.b Mode7Angle_36                     ;$03ABCA |
    CLC                                     ;$03ABCC |
    ADC.b #$0A                              ;$03ABCD |
    STA.b Mode7Angle_36                     ;$03ABCF |
    LDA.b Mode7Angle_36+1                   ;$03ABD1 |
    ADC.b #$00                              ;$03ABD3 |
    STA.b Mode7Angle_36+1                   ;$03ABD5 |
    BEQ return_03ABEA                       ;$03ABD7 |
    STZ.b Mode7Angle_36                     ;$03ABD9 |
    LDA.b #$20                              ;$03ABDB |
    STA.w SpritePlayerContact_154C,X        ;$03ABDD |
    LDA.b #$60                              ;$03ABE0 |
    STA.w SpriteStun_1540,X                 ;$03ABE2 |
    LDA.b #$06                              ;$03ABE5 |
    STA.w Sprite_151C,X                     ;$03ABE7 |
return_03ABEA:
    RTS                                     ;$03ABEA |

CODE_03ABEB:
    CMP.b #$40                              ;$03ABEB |
    BCC return_03AC02                       ;$03ABED |
    CMP.b #$5E                              ;$03ABEF |
    BNE CODE_03ABF8                         ;$03ABF1 |
    LDY.b #!MusicBowserDeath_1B             ;$03ABF3 |
    STY.w SPCIO2_1DFB                       ;$03ABF5 |
CODE_03ABF8:
    LDA.w SpriteSprContact_1564,X           ;$03ABF8 |
    BNE return_03AC02                       ;$03ABFB |
    LDA.b #$12                              ;$03ABFD |
    STA.w SpriteSprContact_1564,X           ;$03ABFF |
return_03AC02:
    RTS                                     ;$03AC02 |

CODE_03AC03:
    JSR CODE_03A6AC                         ;$03AC03 |
    LDA.w SpritePlayerContact_154C,X        ;$03AC06 |
    CMP.b #$01                              ;$03AC09 |
    BNE CODE_03AC22                         ;$03AC0B |
    LDA.b #!AniFrozen_0B                    ;$03AC0D |
    STA.b PlayerAnimation_71                ;$03AC0F |
    INC.w FinalCutscene_190D                ;$03AC11 |
    STZ.w BackgroundColor_0701              ;$03AC14 |
    STZ.w BackgroundColor_0701+1            ;$03AC17 | $0702
    LDA.b #$03                              ;$03AC1A |
    STA.w PlayerBehindNet_13F9              ;$03AC1C |
    JSR CODE_03AC63                         ;$03AC1F |
CODE_03AC22:
    LDA.w SpriteStun_1540,X                 ;$03AC22 |
    BNE return_03AC4C                       ;$03AC25 |
    LDA.b #$FA                              ;$03AC27 |
    STA.b SpriteXSpeed_B6,X                 ;$03AC29 |
    LDA.b #$FC                              ;$03AC2B |
    STA.b SpriteYSpeed_AA,X                 ;$03AC2D |
    LDA.b Mode7Angle_36                     ;$03AC2F |
    CLC                                     ;$03AC31 |
    ADC.b #$05                              ;$03AC32 |
    STA.b Mode7Angle_36                     ;$03AC34 |
    LDA.b Mode7Angle_36+1                   ;$03AC36 |
    ADC.b #$00                              ;$03AC38 |
    STA.b Mode7Angle_36+1                   ;$03AC3A |
    LDA.b Frame_13                          ;$03AC3C |
    AND.b #$03                              ;$03AC3E |
    BNE return_03AC4C                       ;$03AC40 |
    LDA.b Mode7XScale_38                    ;$03AC42 |
    CMP.b #$80                              ;$03AC44 |
    BCS CODE_03AC4D                         ;$03AC46 |
    INC.b Mode7XScale_38                    ;$03AC48 |
    INC.b Mode7YScale_39                    ;$03AC4A |
return_03AC4C:
    RTS                                     ;$03AC4C |

CODE_03AC4D:
    LDA.w SpriteInLiquid_164A,X             ;$03AC4D |
    BNE CODE_03AC5A                         ;$03AC50 |
    LDA.b #!MusicPeachKiss_1C               ;$03AC52 |
    STA.w SPCIO2_1DFB                       ;$03AC54 |
    INC.w SpriteInLiquid_164A,X             ;$03AC57 |
CODE_03AC5A:
    LDA.b #$FE                              ;$03AC5A |
    STA.w SpriteXPosHigh_14E0,X             ;$03AC5C |
    STA.w SpriteYPosHigh_14D4,X             ;$03AC5F |
    RTS                                     ;$03AC62 |

CODE_03AC63:
    LDA.b #!StatusNormal_08                 ;$03AC63 |
    STA.w SpriteStatus_14C8+8               ;$03AC65 | NOTE: hardcoded slot 8
    LDA.b #!Peach_7C                        ;$03AC68 |
    STA.b SpriteNumber_9E+8                 ;$03AC6A | NOTE: hardcoded slot 8
    LDA.b SpriteXPosLow_E4,X                ;$03AC6C |
    CLC                                     ;$03AC6E |
    ADC.b #$08                              ;$03AC6F |
    STA.b SpriteXPosLow_E4+8                ;$03AC71 | NOTE: hardcoded slot 8
    LDA.w SpriteXPosHigh_14E0,X             ;$03AC73 |
    ADC.b #$00                              ;$03AC76 |
    STA.w SpriteXPosHigh_14E0+8             ;$03AC78 | NOTE: hardcoded slot 8
    LDA.b SpriteYPosLow_D8,X                ;$03AC7B |
    CLC                                     ;$03AC7D |
    ADC.b #$47                              ;$03AC7E |
    STA.b SpriteYPosLow_D8+8                ;$03AC80 | NOTE: hardcoded slot 8
    LDA.w SpriteYPosHigh_14D4,X             ;$03AC82 |
    ADC.b #$00                              ;$03AC85 |
    STA.w SpriteYPosHigh_14D4+8             ;$03AC87 | NOTE: hardcoded slot 8
    PHX                                     ;$03AC8A |
    LDX.b #$08                              ;$03AC8B |
    JSL init_sprite_tables_07F7D2           ;$03AC8D | init slot 8
    PLX                                     ;$03AC91 |
    RTS                                     ;$03AC92 |

blush_tile_disp_y_03AC93:
    db $01,$11

blush_tiles_03AC95:
    db $6E,$88

princess_peach_03AC97:
    LDA.b SpriteXPosLow_E4,X                ;$03AC97 |
    SEC                                     ;$03AC99 |
    SBC.b Layer1XPos_1A                     ;$03AC9A |
    STA $00                                 ;$03AC9C |
    LDA.b SpriteYPosLow_D8,X                ;$03AC9E |
    SEC                                     ;$03ACA0 |
    SBC.b Layer1YPos_1C                     ;$03ACA1 |
    STA $01                                 ;$03ACA3 |
    LDA.b Frame_13                          ;$03ACA5 |
    AND.b #$7F                              ;$03ACA7 |
    BNE CODE_03ACB8                         ;$03ACA9 |
    JSL get_RNG_01ACF7                      ;$03ACAB |
    AND.b #$07                              ;$03ACAF |
    BNE CODE_03ACB8                         ;$03ACB1 |
    LDA.b #$0C                              ;$03ACB3 |
    STA.w SpritePlayerContact_154C,X        ;$03ACB5 |
CODE_03ACB8:
    LDY.w SpriteAnimation_1602,X            ;$03ACB8 |
    LDA.w SpritePlayerContact_154C,X        ;$03ACBB |
    BEQ CODE_03ACC1                         ;$03ACBE |
    INY                                     ;$03ACC0 |
CODE_03ACC1:
    LDA.w SpriteDir_157C,X                  ;$03ACC1 |
    BNE CODE_03ACCB                         ;$03ACC4 |
    TYA                                     ;$03ACC6 |
    CLC                                     ;$03ACC7 |
    ADC.b #$08                              ;$03ACC8 |
    TAY                                     ;$03ACCA |
CODE_03ACCB:
    STY $03                                 ;$03ACCB |
    LDA.b #$D0                              ;$03ACCD |
    STA.w SpriteOAMIndex_15EA,X             ;$03ACCF |
    TAY                                     ;$03ACD2 |
    JSR CODE_03AAC8                         ;$03ACD3 |
    LDY.b #$02                              ;$03ACD6 |
    LDA.b #$03                              ;$03ACD8 |
    JSL finish_OAM_write_01B7B3             ;$03ACDA |
    LDA.w SpriteLava_1558,X                 ;$03ACDE |
    BEQ CODE_03AD18                         ;$03ACE1 |
    PHX                                     ;$03ACE3 |
    LDX.b #$00                              ;$03ACE4 |
    LDA.b Powerup_19                        ;$03ACE6 |
    BNE CODE_03ACEB                         ;$03ACE8 |
    INX                                     ;$03ACEA |
CODE_03ACEB:
    LDY.b #$4C                              ;$03ACEB |
    LDA.b PlayerXPosScrRel_7E               ;$03ACED |
    STA.w $0300,Y                           ;$03ACEF |
    LDA.b PlayerYPosScrRel_80               ;$03ACF2 |
    CLC                                     ;$03ACF4 |
    ADC.w blush_tile_disp_y_03AC93,X        ;$03ACF5 |
    STA.w $0301,Y                           ;$03ACF8 |
    LDA.w blush_tiles_03AC95,X              ;$03ACFB |
    STA.w $0302,Y                           ;$03ACFE |
    PLX                                     ;$03AD01 |
    LDA.b PlayerDir_76                      ;$03AD02 |
    CMP.b #$01                              ;$03AD04 |
    LDA.b #$31                              ;$03AD06 |
    BCC CODE_03AD0C                         ;$03AD08 |
    ORA.b #$40                              ;$03AD0A |
CODE_03AD0C:
    STA.w $0303,Y                           ;$03AD0C |
    TYA                                     ;$03AD0F |
    LSR                                     ;$03AD10 |
    LSR                                     ;$03AD11 |
    TAY                                     ;$03AD12 |
    LDA.b #$02                              ;$03AD13 |
    STA.w OAMTileSize_0420+$40,Y            ;$03AD15 | $0460,Y
CODE_03AD18:
    STZ.b SpriteXSpeed_B6,X                 ;$03AD18 |
    STZ.b PlayerXSpeed_7B                   ;$03AD1A |
    LDA.b #$04                              ;$03AD1C |
    STA.w SpriteAnimation_1602,X            ;$03AD1E |
    LDA.b SpritePhase_C2,X                  ;$03AD21 |
    JSL execute_pointer_0086DF              ;$03AD23 |

peach_ptrs_03AD27:
    dw CODE_03AD37                          ;$02AD27 | 0 floating down
    dw CODE_03ADB3                          ;$02AD29 | 1 waiting after fall
    dw CODE_03ADDD                          ;$02AD2B | 2 walking towards Mario
    dw CODE_03AE25                          ;$02AD2D | 3 standing next to Mario
    dw CODE_03AE32                          ;$02AD2F | 4 kissing Mario
    dw CODE_03AEAF                          ;$02AD31 | 5 displaying end text
    dw CODE_03AEE8                          ;$02AD33 | 6 fading end text
    dw peach_fireworks_03C796               ;$02AD35 | 7 fireworks

CODE_03AD37:
    LDA.b #$06                              ;$03AD37 |
    STA.w SpriteAnimation_1602,X            ;$03AD39 |
    JSL update_y_no_gravity_01801A          ;$03AD3C |
    LDA.b SpriteYSpeed_AA,X                 ;$03AD40 |
    CMP.b #$08                              ;$03AD42 |
    BCS CODE_03AD4B                         ;$03AD44 |
    CLC                                     ;$03AD46 |
    ADC.b #$01                              ;$03AD47 |
    STA.b SpriteYSpeed_AA,X                 ;$03AD49 |
CODE_03AD4B:
    LDA.w SpriteYPosHigh_14D4,X             ;$03AD4B |
    BMI CODE_03AD63                         ;$03AD4E |
    LDA.b SpriteYPosLow_D8,X                ;$03AD50 |
    CMP.b #$A0                              ;$03AD52 |
    BCC CODE_03AD63                         ;$03AD54 |
    LDA.b #$A0                              ;$03AD56 |
    STA.b SpriteYPosLow_D8,X                ;$03AD58 |
    STZ.b SpriteYSpeed_AA,X                 ;$03AD5A |
    LDA.b #$A0                              ;$03AD5C |
    STA.w SpriteStun_1540,X                 ;$03AD5E |
    INC.b SpritePhase_C2,X                  ;$03AD61 |
CODE_03AD63:
    LDA.b Frame_13                          ;$03AD63 |
    AND.b #$07                              ;$03AD65 |
    BNE return_03AD73                       ;$03AD67 |
    LDY.b #$0B                              ;$03AD69 |
CODE_03AD6B:
    LDA.w MinorSprNumber_17F0,Y             ;$03AD6B |
    BEQ CODE_03AD74                         ;$03AD6E |
    DEY                                     ;$03AD70 |
    BPL CODE_03AD6B                         ;$03AD71 |
return_03AD73:
    RTS                                     ;$03AD73 |

CODE_03AD74:
    LDA.b #!MinorSparkle_05                 ;$03AD74 |
    STA.w MinorSprNumber_17F0,Y             ;$03AD76 |
    JSL get_RNG_01ACF7                      ;$03AD79 |
    STZ $00                                 ;$03AD7D |
    AND.b #$1F                              ;$03AD7F |
    CLC                                     ;$03AD81 |
    ADC.b #$F8                              ;$03AD82 |
    BPL CODE_03AD88                         ;$03AD84 |
    DEC $00                                 ;$03AD86 |
CODE_03AD88:
    CLC                                     ;$03AD88 |
    ADC.b SpriteXPosLow_E4,X                ;$03AD89 |
    STA.w MinorSprXPosLow_1808,Y            ;$03AD8B |
    LDA.w SpriteXPosHigh_14E0,X             ;$03AD8E |
    ADC $00                                 ;$03AD91 |
    STA.w MinExtSpriteXPosHigh_18EA,Y       ;$03AD93 |
    LDA.w RandomNumber_148D+1               ;$03AD96 |
    AND.b #$1F                              ;$03AD99 |
    ADC.b SpriteYPosLow_D8,X                ;$03AD9B |
    STA.w MinorSprYPosLow_17FC,Y            ;$03AD9D |
    LDA.w SpriteYPosHigh_14D4,X             ;$03ADA0 |
    ADC.b #$00                              ;$03ADA3 |
    STA.w MinorSprYPosHigh_1814,Y           ;$03ADA5 |
    LDA.b #$00                              ;$03ADA8 |
    STA.w MinorSprYSpeed_1820,Y             ;$03ADAA |
    LDA.b #$17                              ;$03ADAD |
    STA.w MinorSprTimer_1850,Y              ;$03ADAF |
    RTS                                     ;$03ADB2 |

CODE_03ADB3:
    LDA.w SpriteStun_1540,X                 ;$03ADB3 |
    BNE CODE_03ADC2                         ;$03ADB6 |
    INC.b SpritePhase_C2,X                  ;$03ADB8 |
    JSR CODE_03ADCC                         ;$03ADBA |
    BCC CODE_03ADC2                         ;$03ADBD |
    INC.w Sprite_151C,X                     ;$03ADBF |
CODE_03ADC2:
    JSR sub_horz_pos_bnk_3_03B817           ;$03ADC2 |
    TYA                                     ;$03ADC5 |
    STA.w SpriteDir_157C,X                  ;$03ADC6 |
    STA.b PlayerDir_76                      ;$03ADC9 |
    RTS                                     ;$03ADCB |

CODE_03ADCC:
    JSL get_1st_sprite_hitbox_03B69F        ;$03ADCC |
    JSL get_mario_hitbox_03B664             ;$03ADD0 |
    JSL check_for_contact_03B72B            ;$03ADD4 |
    RTS                                     ;$03ADD8 |

DATA_03ADD9:
    db $08,$F8,$F8,$08

CODE_03ADDD:
    LDA.b Frame_14                          ;$03ADDD |
    AND.b #$08                              ;$03ADDF |
    BNE CODE_03ADE8                         ;$03ADE1 |
    LDA.b #$08                              ;$03ADE3 |
    STA.w SpriteAnimation_1602,X            ;$03ADE5 |
CODE_03ADE8:
    JSR CODE_03ADCC                         ;$03ADE8 |
    PHP                                     ;$03ADEB |
    JSR sub_horz_pos_bnk_3_03B817           ;$03ADEC |
    PLP                                     ;$03ADEF |
    LDA.w Sprite_151C,X                     ;$03ADF0 |
    BNE ADDR_03ADF9                         ;$03ADF3 |
    BCS CODE_03AE14                         ;$03ADF5 |
    BRA CODE_03ADFF                         ;$03ADF7 |

ADDR_03ADF9:
    BCC CODE_03AE14                         ;$03ADF9 |
    TYA                                     ;$03ADFB |
    EOR.b #$01                              ;$03ADFC |
    TAY                                     ;$03ADFE |
CODE_03ADFF:
    LDA.w DATA_03ADD9,Y                     ;$03ADFF |
    STA.b SpriteXSpeed_B6,X                 ;$03AE02 |
    EOR.b #$FF                              ;$03AE04 |
    INC A                                   ;$03AE06 |
    STA.b PlayerXSpeed_7B                   ;$03AE07 |
    TYA                                     ;$03AE09 |
    STA.w SpriteDir_157C,X                  ;$03AE0A |
    STA.b PlayerDir_76                      ;$03AE0D |
    JSL update_x_no_gravity_018022          ;$03AE0F |
    RTS                                     ;$03AE13 |

CODE_03AE14:
    JSR sub_horz_pos_bnk_3_03B817           ;$03AE14 |
    TYA                                     ;$03AE17 |
    STA.w SpriteDir_157C,X                  ;$03AE18 |
    STA.b PlayerDir_76                      ;$03AE1B |
    INC.b SpritePhase_C2,X                  ;$03AE1D |
    LDA.b #$60                              ;$03AE1F |
    STA.w SpriteStun_1540,X                 ;$03AE21 |
    RTS                                     ;$03AE24 |

CODE_03AE25:
    LDA.w SpriteStun_1540,X                 ;$03AE25 |
    BNE return_03AE31                       ;$03AE28 |
    INC.b SpritePhase_C2,X                  ;$03AE2A |
    LDA.b #$A0                              ;$03AE2C |
    STA.w SpriteStun_1540,X                 ;$03AE2E |
return_03AE31:
    RTS                                     ;$03AE31 |

CODE_03AE32:
    LDA.w SpriteStun_1540,X                 ;$03AE32 |
    BNE CODE_03AE3F                         ;$03AE35 |
    INC.b SpritePhase_C2,X                  ;$03AE37 |
    STZ.w Unused_188A                       ;$03AE39 |
    STZ.w PlayerYOffset_188B                ;$03AE3C |
CODE_03AE3F:
    CMP.b #$50                              ;$03AE3F |
    BCC return_03AE5A                       ;$03AE41 |
    PHA                                     ;$03AE43 |
    BNE CODE_03AE4B                         ;$03AE44 |
    LDA.b #$14                              ;$03AE46 |
    STA.w SpritePlayerContact_154C,X        ;$03AE48 |
CODE_03AE4B:
    LDA.b #$0A                              ;$03AE4B |
    STA.w SpriteAnimation_1602,X            ;$03AE4D |
    PLA                                     ;$03AE50 |
    CMP.b #$68                              ;$03AE51 |
    BNE return_03AE5A                       ;$03AE53 |
    LDA.b #$80                              ;$03AE55 |
    STA.w SpriteLava_1558,X                 ;$03AE57 |
return_03AE5A:
    RTS                                     ;$03AE5A |

DATA_03AE5B:
    db $08,$08,$08,$08,$08,$08,$18,$08
    db $08,$08,$08,$08,$08,$08,$08,$08
    db $08,$08,$08,$08,$08,$08,$20,$08
    db $08,$08,$08,$08,$20,$08,$08,$10
    db $08,$08,$08,$08,$08,$08,$08,$08
    db $20,$08,$08,$08,$08,$08,$20,$08
    db $04,$20,$08,$08,$08,$08,$08,$08
    db $08,$08,$08,$08,$08,$08,$10,$08
    db $08,$08,$08,$08,$08,$08,$08,$08
    db $08,$08,$10,$08,$08,$08,$08,$08
    db $08,$08,$08,$40

CODE_03AEAF:
    JSR CODE_03D674                         ;$03AEAF |
    LDA.w SpriteStun_1540,X                 ;$03AEB2 |
    BNE return_03AEC7                       ;$03AEB5 |
    LDY.w FinalMessageTimer_1921            ;$03AEB7 |
    CPY.b #$54                              ;$03AEBA |
    BEQ CODE_03AEC8                         ;$03AEBC |
    INC.w FinalMessageTimer_1921            ;$03AEBE |
    LDA.w DATA_03AE5B,Y                     ;$03AEC1 |
    STA.w SpriteStun_1540,X                 ;$03AEC4 |
return_03AEC7:
    RTS                                     ;$03AEC7 |

CODE_03AEC8:
    INC.b SpritePhase_C2,X                  ;$03AEC8 |
    LDA.b #$40                              ;$03AECA |
    STA.w SpriteStun_1540,X                 ;$03AECC |
    RTS                                     ;$03AECF |

CODE_03AED0:
    INC.b SpritePhase_C2,X                  ;$03AED0 |
    LDA.b #$80                              ;$03AED2 |
    STA.w SpriteDisableTimer_1FE2+9         ;$03AED4 | NOTE: hardcoded slot 9
    RTS                                     ;$03AED7 |

DATA_03AED8:
    db $00,$00,$94,$18,$18,$9C,$9C,$FF
    db $00,$00,$52,$63,$63,$73,$73,$7F

CODE_03AEE8:
    LDA.w SpriteStun_1540,X                 ;$03AEE8 |
    BEQ CODE_03AED0                         ;$03AEEB |
    LSR                                     ;$03AEED |
    STA $00                                 ;$03AEEE |
    STZ $01                                 ;$03AEF0 |
    REP #$20                                ;$03AEF2 | A->16
    LDA $00                                 ;$03AEF4 |
    ASL                                     ;$03AEF6 |
    ASL                                     ;$03AEF7 |
    ASL                                     ;$03AEF8 |
    ASL                                     ;$03AEF9 |
    ASL                                     ;$03AEFA |
    ORA $00                                 ;$03AEFB |
    STA $00                                 ;$03AEFD |
    ASL                                     ;$03AEFF |
    ASL                                     ;$03AF00 |
    ASL                                     ;$03AF01 |
    ASL                                     ;$03AF02 |
    ASL                                     ;$03AF03 |
    ORA $00                                 ;$03AF04 |
    STA $00                                 ;$03AF06 |
    SEP #$20                                ;$03AF08 | A->8
    PHX                                     ;$03AF0A |
    TAX                                     ;$03AF0B |
    LDY.w DynPaletteIndex_0681              ;$03AF0C |
    LDA.b #$02                              ;$03AF0F |
    STA.w DynPaletteTable_0682,Y            ;$03AF11 |
    LDA.b #$F1                              ;$03AF14 |
    STA.w DynPaletteTable_0682+1,Y          ;$03AF16 | $0683,Y
    LDA $00                                 ;$03AF19 |
    STA.w DynPaletteTable_0682+2,Y          ;$03AF1B | $0684,Y
    LDA $01                                 ;$03AF1E |
    STA.w DynPaletteTable_0682+3,Y          ;$03AF20 | $0685,Y
    LDA.b #$00                              ;$03AF23 |
    STA.w DynPaletteTable_0682+4,Y          ;$03AF25 | $0686,Y
    TYA                                     ;$03AF28 |
    CLC                                     ;$03AF29 |
    ADC.b #$04                              ;$03AF2A |
    STA.w DynPaletteIndex_0681              ;$03AF2C |
    PLX                                     ;$03AF2F |
    JSR CODE_03D674                         ;$03AF30 |
    RTS                                     ;$03AF33 |

DATA_03AF34:
    db $F4,$FF,$0C,$19,$24,$19,$0C,$FF
DATA_03AF3C:
    db $FC,$F6,$F4,$F6,$FC,$02,$04,$02
DATA_03AF44:
    db $05,$05,$05,$05,$45,$45,$45,$45
DATA_03AF4C:
    db $34,$34,$34,$35,$35,$36,$36,$37
    db $38,$3A,$3E,$46,$54

CODE_03AF59:
    JSR get_draw_info_bnk_3_03B760          ;$03AF59 |
    LDA.w SpriteDir_157C,X                  ;$03AF5C |
    STA $04                                 ;$03AF5F |
    LDA.b Frame_14                          ;$03AF61 |
    LSR                                     ;$03AF63 |
    LSR                                     ;$03AF64 |
    AND.b #$07                              ;$03AF65 |
    STA $02                                 ;$03AF67 |
    LDA.b #$EC                              ;$03AF69 |
    STA.w SpriteOAMIndex_15EA,X             ;$03AF6B |
    TAY                                     ;$03AF6E |
    PHX                                     ;$03AF6F |
    LDX.b #$03                              ;$03AF70 |
CODE_03AF72:
    PHX
    TXA                                     ;$03AF73 |
    ASL                                     ;$03AF74 |
    ASL                                     ;$03AF75 |
    ADC $02                                 ;$03AF76 |
    AND.b #$07                              ;$03AF78 |
    TAX                                     ;$03AF7A |
    LDA $00                                 ;$03AF7B |
    CLC                                     ;$03AF7D |
    ADC.w DATA_03AF34,X                     ;$03AF7E |
    STA.w $0300,Y                           ;$03AF81 |
    LDA $01                                 ;$03AF84 |
    CLC                                     ;$03AF86 |
    ADC.w DATA_03AF3C,X                     ;$03AF87 |
    STA.w $0301,Y                           ;$03AF8A |
    LDA.b #$59                              ;$03AF8D |
    STA.w $0302,Y                           ;$03AF8F |
    LDA.w DATA_03AF44,X                     ;$03AF92 |
    ORA.b SpriteYXPPCCCT_64                 ;$03AF95 |
    STA.w $0303,Y                           ;$03AF97 |
    PLX                                     ;$03AF9A |
    INY                                     ;$03AF9B |
    INY                                     ;$03AF9C |
    INY                                     ;$03AF9D |
    INY                                     ;$03AF9E |
    DEX                                     ;$03AF9F |
    BPL CODE_03AF72                         ;$03AFA0 |
    LDA.w ClownCarTeardropPos_14B3          ;$03AFA2 |
    INC.w ClownCarTeardropPos_14B3          ;$03AFA5 |
    LSR                                     ;$03AFA8 |
    LSR                                     ;$03AFA9 |
    LSR                                     ;$03AFAA |
    CMP.b #$0D                              ;$03AFAB |
    BCS CODE_03AFD7                         ;$03AFAD |
    TAX                                     ;$03AFAF |
    LDY.b #$FC                              ;$03AFB0 |
    LDA $04                                 ;$03AFB2 |
    ASL                                     ;$03AFB4 |
    ROL                                     ;$03AFB5 |
    ASL                                     ;$03AFB6 |
    ASL                                     ;$03AFB7 |
    ASL                                     ;$03AFB8 |
    ADC $00                                 ;$03AFB9 |
    CLC                                     ;$03AFBB |
    ADC.b #$15                              ;$03AFBC |
    STA.w $0300,Y                           ;$03AFBE |
    LDA $01                                 ;$03AFC1 |
    CLC                                     ;$03AFC3 |
    ADC.l DATA_03AF4C,X                     ;$03AFC4 |
    STA.w $0301,Y                           ;$03AFC8 |
    LDA.b #$49                              ;$03AFCB |
    STA.w $0302,Y                           ;$03AFCD |
    LDA.b #$07                              ;$03AFD0 |
    ORA.b SpriteYXPPCCCT_64                 ;$03AFD2 |
    STA.w $0303,Y                           ;$03AFD4 |
CODE_03AFD7:
    PLX
    LDY.b #$00                              ;$03AFD8 |
    LDA.b #$04                              ;$03AFDA |
    JSL finish_OAM_write_01B7B3             ;$03AFDC |
    LDY.w SpriteOAMIndex_15EA,X             ;$03AFE0 |
    PHX                                     ;$03AFE3 |
    LDX.b #$04                              ;$03AFE4 |
CODE_03AFE6:
    LDA.w $0300,Y                           ;$03AFE6 |
    STA.w OAMMirror_0200,Y                  ;$03AFE9 |
    LDA.w $0301,Y                           ;$03AFEC |
    STA.w $0201,Y                           ;$03AFEF |
    LDA.w $0302,Y                           ;$03AFF2 |
    STA.w $0202,Y                           ;$03AFF5 |
    LDA.w $0303,Y                           ;$03AFF8 |
    STA.w $0203,Y                           ;$03AFFB |
    PHY                                     ;$03AFFE |
    TYA                                     ;$03AFFF |
    LSR                                     ;$03B000 |
    LSR                                     ;$03B001 |
    TAY                                     ;$03B002 |
    LDA.w OAMTileSize_0420+$40,Y            ;$03B003 | $0460,Y
    STA.w OAMTileSize_0420,Y                ;$03B006 |
    PLY                                     ;$03B009 |
    INY                                     ;$03B00A |
    INY                                     ;$03B00B |
    INY                                     ;$03B00C |
    INY                                     ;$03B00D |
    DEX                                     ;$03B00E |
    BPL CODE_03AFE6                         ;$03B00F |
    PLX                                     ;$03B011 |
    RTS                                     ;$03B012 |

DATA_03B013:
    db $00,$10

DATA_03B015:
    db $00,$00

DATA_03B017:
    db $F8,$08

CODE_03B019:
    STZ $02                                 ;$03B019 |
    JSR CODE_03B020                         ;$03B01B |
    INC $02                                 ;$03B01E |
CODE_03B020:
    LDY.b #$01                              ;$03B020 |
CODE_03B022:
    LDA.w SpriteStatus_14C8,Y               ;$03B022 |
    BEQ CODE_03B02B                         ;$03B025 |
    DEY                                     ;$03B027 |
    BPL CODE_03B022                         ;$03B028 |
    RTS                                     ;$03B02A |

CODE_03B02B:
    LDA.b #!StatusNormal_08                 ;$03B02B |
    STA.w SpriteStatus_14C8,Y               ;$03B02D |
    LDA.b #!MechaKoopa_A2                   ;$03B030 |
    STA.w SpriteNumber_9E,Y                 ;$03B032 |
    LDA.b SpriteYPosLow_D8,X                ;$03B035 |
    CLC                                     ;$03B037 |
    ADC.b #$10                              ;$03B038 |
    STA.w SpriteYPosLow_D8,Y                ;$03B03A |
    LDA.w SpriteYPosHigh_14D4,X             ;$03B03D |
    ADC.b #$00                              ;$03B040 |
    STA.w SpriteYPosHigh_14D4,Y             ;$03B042 |
    LDA.b SpriteXPosLow_E4,X                ;$03B045 |
    STA $00                                 ;$03B047 |
    LDA.w SpriteXPosHigh_14E0,X             ;$03B049 |
    STA $01                                 ;$03B04C |
    PHX                                     ;$03B04E |
    LDX $02                                 ;$03B04F |
    LDA $00                                 ;$03B051 |
    CLC                                     ;$03B053 |
    ADC.w DATA_03B013,X                     ;$03B054 |
    STA.w SpriteXPosLow_E4,y                ;$03B057 |
    LDA $01                                 ;$03B05A |
    ADC.w DATA_03B015,X                     ;$03B05C |
    STA.w SpriteXPosHigh_14E0,Y             ;$03B05F |
    TYX                                     ;$03B062 |
    JSL init_sprite_tables_07F7D2           ;$03B063 |
    LDY $02                                 ;$03B067 |
    LDA.w DATA_03B017,Y                     ;$03B069 |
    STA.b SpriteXSpeed_B6,X                 ;$03B06C |
    LDA.b #$C0                              ;$03B06E |
    STA.b SpriteYSpeed_AA,X                 ;$03B070 |
    PLX                                     ;$03B072 |
    RTS                                     ;$03B073 |

DATA_03B074:
    db $40,$C0

DATA_03B076:
    db $10,$F0

CODE_03B078:
    LDA.b Mode7XScale_38                    ;$03B078 |
    CMP.b #$20                              ;$03B07A |
    BNE return_03B0DB                       ;$03B07C |
    LDA.w Sprite_151C,X                     ;$03B07E |
    CMP.b #$07                              ;$03B081 |
    BCC return_03B0F2                       ;$03B083 |
    LDA.b Mode7Angle_36                     ;$03B085 |
    ORA.b Mode7Angle_36+1                   ;$03B087 |
    BNE return_03B0F2                       ;$03B089 |
    JSR CODE_03B0DC                         ;$03B08B |
    LDA.w SpritePlayerContact_154C,X        ;$03B08E |
    BNE return_03B0DB                       ;$03B091 |
    LDA.b #$24                              ;$03B093 |
    STA.w dscccccc_1662,X                   ;$03B095 |
    JSL mario_sprite_interact_01A7DC        ;$03B098 |
    BCC CODE_03B0BD                         ;$03B09C |
    JSR CODE_03B0D6                         ;$03B09E |
    STZ.b PlayerYSpeed_7D                   ;$03B0A1 |
    JSR sub_horz_pos_bnk_3_03B817           ;$03B0A3 |
    LDA.w BowserWaitTimer_14B1              ;$03B0A6 |
    ORA.w BowserSteelieTimer_14B6           ;$03B0A9 |
    BEQ CODE_03B0B3                         ;$03B0AC |
    LDA.w DATA_03B076,Y                     ;$03B0AE |
    BRA CODE_03B0B6                         ;$03B0B1 |

CODE_03B0B3:
    LDA.w DATA_03B074,Y                     ;$03B0B3 |
CODE_03B0B6:
    STA.b PlayerXSpeed_7B                   ;$03B0B6 |
    LDA.b #!SFXHitHead_01                   ;$03B0B8 |
    STA.w SPCIO0_1DF9                       ;$03B0BA |
CODE_03B0BD:
    INC.w dscccccc_1662,X                   ;$03B0BD |
    JSL mario_sprite_interact_01A7DC        ;$03B0C0 |
    BCC CODE_03B0C9                         ;$03B0C4 |
    JSR CODE_03B0D2                         ;$03B0C6 |
CODE_03B0C9:
    INC.w dscccccc_1662,X                   ;$03B0C9 |
    JSL mario_sprite_interact_01A7DC        ;$03B0CC |
    BCC return_03B0DB                       ;$03B0D0 |
CODE_03B0D2:
    JSL hurt_mario_00F5B7                   ;$03B0D2 |
CODE_03B0D6:
    LDA.b #$20                              ;$03B0D6 |
    STA.w SpritePlayerContact_154C,X        ;$03B0D8 |
return_03B0DB:
    RTS                                     ;$03B0DB |

CODE_03B0DC:
    LDY.b #$01                              ;$03B0DC |
CODE_03B0DE:
    PHY
    LDA.w SpriteStatus_14C8,Y               ;$03B0DF |
    CMP.b #!StatusCarryable_09              ;$03B0E2 |
    BNE CODE_03B0EE                         ;$03B0E4 |
    LDA.w SpriteOffscreenX_15A0,Y           ;$03B0E6 |
    BNE CODE_03B0EE                         ;$03B0E9 |
    JSR CODE_03B0F3                         ;$03B0EB |
CODE_03B0EE:
    PLY
    DEY                                     ;$03B0EF |
    BPL CODE_03B0DE                         ;$03B0F0 |
return_03B0F2:
    RTS                                     ;$03B0F2 |

CODE_03B0F3:
    PHX
    TYX                                     ;$03B0F4 |
    JSL get_2nd_sprite_hitbox_03B6E5        ;$03B0F5 |
    PLX                                     ;$03B0F9 |
    LDA.b #$24                              ;$03B0FA |
    STA.w dscccccc_1662,X                   ;$03B0FC |
    JSL get_1st_sprite_hitbox_03B69F        ;$03B0FF |
    JSL check_for_contact_03B72B            ;$03B103 |
    BCS CODE_03B142                         ;$03B107 |
    INC.w dscccccc_1662,X                   ;$03B109 |
    JSL get_1st_sprite_hitbox_03B69F        ;$03B10C |
    JSL check_for_contact_03B72B            ;$03B110 |
    BCC return_03B160                       ;$03B114 |
    LDA.w BowserHurtState_14B5              ;$03B116 |
    BNE return_03B160                       ;$03B119 |
    LDA.b #$4C                              ;$03B11B |
    STA.w BowserHurtState_14B5              ;$03B11D |
    STZ.w ClownCarTeardropPos_14B3          ;$03B120 |
    LDA.w Sprite_151C,X                     ;$03B123 |
    STA.w BowserMusicIndex_14B4             ;$03B126 |
    LDA.b #!SFXEnemyHurt_28                 ;$03B129 |
    STA.w SPCIO3_1DFC                       ;$03B12B |
    LDA.w Sprite_151C,X                     ;$03B12E |
    CMP.b #$09                              ;$03B131 |
    BNE CODE_03B142                         ;$03B133 |
    LDA.w SpriteMisc_187B,X                 ;$03B135 |
    CMP.b #$01                              ;$03B138 |
    BNE CODE_03B142                         ;$03B13A |
    PHY                                     ;$03B13C |
    JSL kill_most_sprites_03A6C8            ;$03B13D |
    PLY                                     ;$03B141 |
CODE_03B142:
    LDA.b #$00                              ;$03B142 |
    STA.w SpriteXSpeed_B6,Y                 ;$03B144 |
    PHX                                     ;$03B147 |
    LDX.b #$10                              ;$03B148 |
    LDA.w SpriteYSpeed_AA,Y                 ;$03B14A |
    BMI CODE_03B151                         ;$03B14D |
    LDX.b #$D0                              ;$03B14F |
CODE_03B151:
    TXA                                     ;$03B151 |
    STA.w SpriteYSpeed_AA,Y                 ;$03B152 |
    LDA.b #!StatusFall_02                   ;$03B155 |
    STA.w SpriteStatus_14C8,Y               ;$03B157 |
    TYX                                     ;$03B15A |
    JSL kick_sfx_smoke_effect_01AB6F        ;$03B15B |
    PLX                                     ;$03B15F |
return_03B160:
    RTS                                     ;$03B160 |

bowser_ball_speed_03B161:
    db $10,$F0

bowser_bowling_ball_03B163:
    JSR bowser_ball_gfx_03B221              ;$03B163 |
    LDA.b SpriteLock_9D                     ;$03B166 |
    BNE return_03B1D4                       ;$03B168 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03B16A |
    JSL mario_sprite_interact_01A7DC        ;$03B16D |
    JSL update_x_no_gravity_018022          ;$03B171 |
    JSL update_y_no_gravity_01801A          ;$03B175 |
    LDA.b SpriteYSpeed_AA,X                 ;$03B179 |
    CMP.b #$40                              ;$03B17B |
    BPL CODE_03B186                         ;$03B17D |
    CLC                                     ;$03B17F |
    ADC.b #$03                              ;$03B180 |
    STA.b SpriteYSpeed_AA,X                 ;$03B182 |
    BRA CODE_03B18A                         ;$03B184 |

CODE_03B186:
    LDA.b #$40                              ;$03B186 |
    STA.b SpriteYSpeed_AA,X                 ;$03B188 |
CODE_03B18A:
    LDA.b SpriteYSpeed_AA,X                 ;$03B18A |
    BMI CODE_03B1C5                         ;$03B18C |
    LDA.w SpriteYPosHigh_14D4,X             ;$03B18E |
    BMI CODE_03B1C5                         ;$03B191 |
    LDA.b SpriteYPosLow_D8,X                ;$03B193 |
    CMP.b #$B0                              ;$03B195 |
    BCC CODE_03B1C5                         ;$03B197 |
    LDA.b #$B0                              ;$03B199 |
    STA.b SpriteYPosLow_D8,X                ;$03B19B |
    LDA.b SpriteYSpeed_AA,X                 ;$03B19D |
    CMP.b #$3E                              ;$03B19F |
    BCC CODE_03B1AD                         ;$03B1A1 |
    LDY.b #!SFXYoshiStompsEnemy_25          ;$03B1A3 |
    STY.w SPCIO3_1DFC                       ;$03B1A5 |
    LDY.b #$20                              ;$03B1A8 |
    STY.w ScreenShakeTimer_1887             ;$03B1AA |
CODE_03B1AD:
    CMP.b #$08                              ;$03B1AD |
    BCC CODE_03B1B6                         ;$03B1AF |
    LDA.b #!SFXHitHead_01                   ;$03B1B1 |
    STA.w SPCIO0_1DF9                       ;$03B1B3 |
CODE_03B1B6:
    JSR CODE_03B7F8                         ;$03B1B6 |
    LDA.b SpriteXSpeed_B6,X                 ;$03B1B9 |
    BNE CODE_03B1C5                         ;$03B1BB |
    JSR sub_horz_pos_bnk_3_03B817           ;$03B1BD |
    LDA.w bowser_ball_speed_03B161,Y        ;$03B1C0 |
    STA.b SpriteXSpeed_B6,X                 ;$03B1C3 |
CODE_03B1C5:
    LDA.b SpriteXSpeed_B6,X                 ;$03B1C5 |
    BEQ return_03B1D4                       ;$03B1C7 |
    BMI CODE_03B1D1                         ;$03B1C9 |
    DEC.w SpriteAnimationTimer_1570,X       ;$03B1CB |
    DEC.w SpriteAnimationTimer_1570,X       ;$03B1CE |
CODE_03B1D1:
    INC.w SpriteAnimationTimer_1570,X       ;$03B1D1 |
return_03B1D4:
    RTS                                     ;$03B1D4 |

bowser_ball_disp_x_03B1D5:
    db $F0,$00,$10,$F0,$00,$10,$F0,$00
    db $10,$00,$00,$F8

bowser_ball_disp_y_03B1E1:
    db $E2,$E2,$E2,$F2,$F2,$F2,$02,$02
    db $02,$02,$02,$EA

bowser_ball_tiles_03B1ED:
    db $45,$47,$45,$65,$66,$65,$45,$47
    db $45,$39,$38,$63

bowser_ball_gfx_prop_03B1F9:
    db $0D,$0D,$4D,$0D,$0D,$4D,$8D,$8D
    db $CD,$0D,$0D,$0D

bowser_ball_tile_size_03B205:
    db $02,$02,$02,$02,$02,$02,$02,$02
    db $02,$00,$00,$02

bowser_ball_disp_x_2_03B211:
    db $04,$0D,$10,$0D,$04,$FB,$F8,$FB
bowser_ball_disp_y_2_03B219:
    db $00,$FD,$F4,$EB,$E8,$EB,$F4,$FD

bowser_ball_gfx_03B221:
    LDA.b #$70                              ;$03B221 |
    STA.w SpriteOAMIndex_15EA,X             ;$03B223 |
    JSR get_draw_info_bnk_3_03B760          ;$03B226 |
    PHX                                     ;$03B229 |
    LDX.b #$0B                              ;$03B22A |
CODE_03B22C:
    LDA $00                                 ;$03B22C |
    CLC                                     ;$03B22E |
    ADC.w bowser_ball_disp_x_03B1D5,X       ;$03B22F |
    STA.w $0300,Y                           ;$03B232 |
    LDA $01                                 ;$03B235 |
    CLC                                     ;$03B237 |
    ADC.w bowser_ball_disp_y_03B1E1,X       ;$03B238 |
    STA.w $0301,Y                           ;$03B23B |
    LDA.w bowser_ball_tiles_03B1ED,X        ;$03B23E |
    STA.w $0302,Y                           ;$03B241 |
    LDA.w bowser_ball_gfx_prop_03B1F9,X     ;$03B244 |
    ORA.b SpriteYXPPCCCT_64                 ;$03B247 |
    STA.w $0303,Y                           ;$03B249 |
    PHY                                     ;$03B24C |
    TYA                                     ;$03B24D |
    LSR                                     ;$03B24E |
    LSR                                     ;$03B24F |
    TAY                                     ;$03B250 |
    LDA.w bowser_ball_tile_size_03B205,X    ;$03B251 |
    STA.w OAMTileSize_0420+$40,Y            ;$03B254 | $0460,Y
    PLY                                     ;$03B257 |
    INY                                     ;$03B258 |
    INY                                     ;$03B259 |
    INY                                     ;$03B25A |
    INY                                     ;$03B25B |
    DEX                                     ;$03B25C |
    BPL CODE_03B22C                         ;$03B25D |
    PLX                                     ;$03B25F |
    PHX                                     ;$03B260 |
    LDY.w SpriteOAMIndex_15EA,X             ;$03B261 |
    LDA.w SpriteAnimationTimer_1570,X       ;$03B264 |
    LSR                                     ;$03B267 |
    LSR                                     ;$03B268 |
    LSR                                     ;$03B269 |
    AND.b #$07                              ;$03B26A |
    PHA                                     ;$03B26C |
    TAX                                     ;$03B26D |
    LDA.w $0304,Y                           ;$03B26E |
    CLC                                     ;$03B271 |
    ADC.w bowser_ball_disp_x_2_03B211,X     ;$03B272 |
    STA.w $0304,Y                           ;$03B275 |
    LDA.w $0305,Y                           ;$03B278 |
    CLC                                     ;$03B27B |
    ADC.w bowser_ball_disp_y_2_03B219,X     ;$03B27C |
    STA.w $0305,Y                           ;$03B27F |
    PLA                                     ;$03B282 |
    CLC                                     ;$03B283 |
    ADC.b #$02                              ;$03B284 |
    AND.b #$07                              ;$03B286 |
    TAX                                     ;$03B288 |
    LDA.w $0308,Y                           ;$03B289 |
    CLC                                     ;$03B28C |
    ADC.w bowser_ball_disp_x_2_03B211,X     ;$03B28D |
    STA.w $0308,Y                           ;$03B290 |
    LDA.w $0309,Y                           ;$03B293 |
    CLC                                     ;$03B296 |
    ADC.w bowser_ball_disp_y_2_03B219,X     ;$03B297 |
    STA.w $0309,Y                           ;$03B29A |
    PLX                                     ;$03B29D |
    LDA.b #$0B                              ;$03B29E |
    LDY.b #$FF                              ;$03B2A0 |
    JSL finish_OAM_write_01B7B3             ;$03B2A2 |
    RTS                                     ;$03B2A6 |

mechakoopa_speed_03B2A7:
    db $08,$F8

mecha_koopa_03B2A9:
    JSL CODE_03B307                         ;$03B2A9 |
    LDA.w SpriteStatus_14C8,X               ;$03B2AD |
    CMP.b #!StatusNormal_08                 ;$03B2B0 |
    BNE return_03B306                       ;$03B2B2 |
    LDA.b SpriteLock_9D                     ;$03B2B4 |
    BNE return_03B306                       ;$03B2B6 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03B2B8 |
    JSL sprite_vs_sprite_or_mario_01803A    ;$03B2BB |
    JSL update_sprite_pos_01802A            ;$03B2BF |
    LDA.w SpriteBlocked_1588,X              ;$03B2C3 |
    AND.b #$04                              ;$03B2C6 |
    BEQ CODE_03B2E3                         ;$03B2C8 |
    STZ.b SpriteYSpeed_AA,X                 ;$03B2CA |
    LDY.w SpriteDir_157C,X                  ;$03B2CC |
    LDA.w mechakoopa_speed_03B2A7,Y         ;$03B2CF |
    STA.b SpriteXSpeed_B6,X                 ;$03B2D2 |
    LDA.b SpritePhase_C2,X                  ;$03B2D4 |
    INC.b SpritePhase_C2,X                  ;$03B2D6 |
    AND.b #$3F                              ;$03B2D8 |
    BNE CODE_03B2E3                         ;$03B2DA |
    JSR sub_horz_pos_bnk_3_03B817           ;$03B2DC |
    TYA                                     ;$03B2DF |
    STA.w SpriteDir_157C,X                  ;$03B2E0 |
CODE_03B2E3:
    LDA.w SpriteBlocked_1588,X              ;$03B2E3 |
    AND.b #$03                              ;$03B2E6 |
    BEQ CODE_03B2F9                         ;$03B2E8 |
    LDA.b SpriteXSpeed_B6,X                 ;$03B2EA |
    EOR.b #$FF                              ;$03B2EC |
    INC A                                   ;$03B2EE |
    STA.b SpriteXSpeed_B6,X                 ;$03B2EF |
    LDA.w SpriteDir_157C,X                  ;$03B2F1 |
    EOR.b #$01                              ;$03B2F4 |
    STA.w SpriteDir_157C,X                  ;$03B2F6 |
CODE_03B2F9:
    INC.w SpriteAnimationTimer_1570,X       ;$03B2F9 |
    LDA.w SpriteAnimationTimer_1570,X       ;$03B2FC |
    AND.b #$0C                              ;$03B2FF |
    LSR                                     ;$03B301 |
    LSR                                     ;$03B302 |
    STA.w SpriteAnimation_1602,X            ;$03B303 |
return_03B306:
    RTS                                     ;$03B306 |

CODE_03B307:
    PHB
    PHK                                     ;$03B308 |
    PLB                                     ;$03B309 |
    JSR mecha_koopa_gfx_03B355              ;$03B30A |
    PLB                                     ;$03B30D |
    RTL                                     ;$03B30E |

mechakoopa_disp_x_03B30F:
    db $F8,$08,$F8,$00,$08,$00,$10,$00
mechakoopa_disp_y_03B317:
    db $F8,$F8,$08,$00,$F9,$F9,$09,$00
    db $F8,$F8,$08,$00,$F9,$F9,$09,$00
    db $FD,$00,$05,$00,$00,$00,$08,$00
mechakoopa_tiles_03B32F:
    db $40,$42,$60,$51,$40,$42,$60,$0A
    db $40,$42,$60,$0C,$40,$42,$60,$0E
    db $00,$02,$10,$01,$00,$02,$10,$01
mechakoopa_gfx_prop_03B347:
    db $00,$00,$00,$00,$40,$40,$40,$40
mechakoopa_tile_size_03B34F:
    db $02,$00,$00,$02

mechakoopa_palette_03B353:
    db $0B,$05

mecha_koopa_gfx_03B355:
    LDA.b #$0B                              ;$03B355 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$03B357 |
    LDA.w SpriteStun_1540,X                 ;$03B35A |
    BEQ CODE_03B37F                         ;$03B35D |
    LDY.b #$05                              ;$03B35F |
    CMP.b #$05                              ;$03B361 |
    BCC CODE_03B369                         ;$03B363 |
    CMP.b #$FA                              ;$03B365 |
    BCC CODE_03B36B                         ;$03B367 |
CODE_03B369:
    LDY.b #$04                              ;$03B369 |
CODE_03B36B:
    TYA                                     ;$03B36B |
    STA.w SpriteAnimation_1602,X            ;$03B36C |
    LDA.w SpriteStun_1540,X                 ;$03B36F |
    CMP.b #$30                              ;$03B372 |
    BCS CODE_03B37F                         ;$03B374 |
    AND.b #$01                              ;$03B376 |
    TAY                                     ;$03B378 |
    LDA.w mechakoopa_palette_03B353,Y       ;$03B379 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$03B37C |
CODE_03B37F:
    JSR get_draw_info_bnk_3_03B760          ;$03B37F |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$03B382 |
    STA $04                                 ;$03B385 |
    TYA                                     ;$03B387 |
    CLC                                     ;$03B388 |
    ADC.b #$0C                              ;$03B389 |
    TAY                                     ;$03B38B |
    LDA.w SpriteAnimation_1602,X            ;$03B38C |
    ASL                                     ;$03B38F |
    ASL                                     ;$03B390 |
    STA $03                                 ;$03B391 |
    LDA.w SpriteDir_157C,X                  ;$03B393 |
    ASL                                     ;$03B396 |
    ASL                                     ;$03B397 |
    EOR.b #$04                              ;$03B398 |
    STA $02                                 ;$03B39A |
    PHX                                     ;$03B39C |
    LDX.b #$03                              ;$03B39D |
CODE_03B39F:
    PHX
    PHY                                     ;$03B3A0 |
    TYA                                     ;$03B3A1 |
    LSR                                     ;$03B3A2 |
    LSR                                     ;$03B3A3 |
    TAY                                     ;$03B3A4 |
    LDA.w mechakoopa_tile_size_03B34F,X     ;$03B3A5 |
    STA.w OAMTileSize_0420+$40,Y            ;$03B3A8 | $0460,Y
    PLY                                     ;$03B3AB |
    PLA                                     ;$03B3AC |
    PHA                                     ;$03B3AD |
    CLC                                     ;$03B3AE |
    ADC $02                                 ;$03B3AF |
    TAX                                     ;$03B3B1 |
    LDA $00                                 ;$03B3B2 |
    CLC                                     ;$03B3B4 |
    ADC.w mechakoopa_disp_x_03B30F,X        ;$03B3B5 |
    STA.w $0300,Y                           ;$03B3B8 |
    LDA.w mechakoopa_gfx_prop_03B347,X      ;$03B3BB |
    ORA $04                                 ;$03B3BE |
    ORA.b SpriteYXPPCCCT_64                 ;$03B3C0 |
    STA.w $0303,Y                           ;$03B3C2 |
    PLA                                     ;$03B3C5 |
    PHA                                     ;$03B3C6 |
    CLC                                     ;$03B3C7 |
    ADC $03                                 ;$03B3C8 |
    TAX                                     ;$03B3CA |
    LDA.w mechakoopa_tiles_03B32F,X         ;$03B3CB |
    STA.w $0302,Y                           ;$03B3CE |
    LDA $01                                 ;$03B3D1 |
    CLC                                     ;$03B3D3 |
    ADC.w mechakoopa_disp_y_03B317,X        ;$03B3D4 |
    STA.w $0301,Y                           ;$03B3D7 |
    PLX                                     ;$03B3DA |
    DEY                                     ;$03B3DB |
    DEY                                     ;$03B3DC |
    DEY                                     ;$03B3DD |
    DEY                                     ;$03B3DE |
    DEX                                     ;$03B3DF |
    BPL CODE_03B39F                         ;$03B3E0 |
    PLX                                     ;$03B3E2 |
    LDY.b #$FF                              ;$03B3E3 |
    LDA.b #$03                              ;$03B3E5 |
    JSL finish_OAM_write_01B7B3             ;$03B3E7 |
    JSR mecha_koopa_key_gfx_03B3F7          ;$03B3EB |
    RTS                                     ;$03B3EE |

mecha_key_disp_x_03B3EF:
    db $F9,$0F

mecha_key_gfx_prop_03B3F1:
    db $4D,$0D

mecha_key_tiles_03B3F3:
    db $70,$71,$72,$71

mecha_koopa_key_gfx_03B3F7:
    LDA.w SpriteOAMIndex_15EA,X             ;$03B3F7 |
    CLC                                     ;$03B3FA |
    ADC.b #$10                              ;$03B3FB |
    STA.w SpriteOAMIndex_15EA,X             ;$03B3FD |
    JSR get_draw_info_bnk_3_03B760          ;$03B400 |
    PHX                                     ;$03B403 |
    LDA.w SpriteAnimationTimer_1570,X       ;$03B404 |
    LSR                                     ;$03B407 |
    LSR                                     ;$03B408 |
    AND.b #$03                              ;$03B409 |
    STA $02                                 ;$03B40B |
    LDA.w SpriteDir_157C,X                  ;$03B40D |
    TAX                                     ;$03B410 |
    LDA $00                                 ;$03B411 |
    CLC                                     ;$03B413 |
    ADC.w mecha_key_disp_x_03B3EF,X         ;$03B414 |
    STA.w $0300,Y                           ;$03B417 |
    LDA $01                                 ;$03B41A |
    SEC                                     ;$03B41C |
    SBC.b #$00                              ;$03B41D |
    STA.w $0301,Y                           ;$03B41F |
    LDA.w mecha_key_gfx_prop_03B3F1,X       ;$03B422 |
    ORA.b SpriteYXPPCCCT_64                 ;$03B425 |
    STA.w $0303,Y                           ;$03B427 |
    LDX $02                                 ;$03B42A |
    LDA.w mecha_key_tiles_03B3F3,X          ;$03B42C |
    STA.w $0302,Y                           ;$03B42F |
    PLX                                     ;$03B432 |
    LDY.b #$00                              ;$03B433 |
    LDA.b #$00                              ;$03B435 |
    JSL finish_OAM_write_01B7B3             ;$03B437 |
    RTS                                     ;$03B43B |

CODE_03B43C:
    JSR bowser_item_box_gfx_03B44F          ;$03B43C |
    JSR bowser_scene_gfx_03B4AC             ;$03B43F |
    RTS                                     ;$03B442 |

bowser_item_box_pos_x_03B443:
    db $70,$80,$70,$80

bowser_item_box_pos_y_03B447:
    db $07,$07,$17,$17

bowser_item_box_prop_03B44B:
    db $37,$77,$B7,$F7

bowser_item_box_gfx_03B44F:
    LDA.w FinalCutscene_190D                ;$03B44F |
    BEQ CODE_03B457                         ;$03B452 |
    STZ.w PlayerItembox_0DC2                ;$03B454 |
CODE_03B457:
    LDA.w PlayerItembox_0DC2                ;$03B457 |
    BEQ return_03B48B                       ;$03B45A |
    PHX                                     ;$03B45C |
    LDX.b #$03                              ;$03B45D |
    LDY.b #$04                              ;$03B45F |
CODE_03B461:
    LDA.w bowser_item_box_pos_x_03B443,X    ;$03B461 |
    STA.w OAMMirror_0200,Y                  ;$03B464 |
    LDA.w bowser_item_box_pos_y_03B447,X    ;$03B467 |
    STA.w $0201,Y                           ;$03B46A |
    LDA.b #$43                              ;$03B46D |
    STA.w $0202,Y                           ;$03B46F |
    LDA.w bowser_item_box_prop_03B44B,X     ;$03B472 |
    STA.w $0203,Y                           ;$03B475 |
    PHY                                     ;$03B478 |
    TYA                                     ;$03B479 |
    LSR                                     ;$03B47A |
    LSR                                     ;$03B47B |
    TAY                                     ;$03B47C |
    LDA.b #$02                              ;$03B47D |
    STA.w OAMTileSize_0420,Y                ;$03B47F |
    PLY                                     ;$03B482 |
    INY                                     ;$03B483 |
    INY                                     ;$03B484 |
    INY                                     ;$03B485 |
    INY                                     ;$03B486 |
    DEX                                     ;$03B487 |
    BPL CODE_03B461                         ;$03B488 |
    PLX                                     ;$03B48A |
return_03B48B:
    RTS                                     ;$03B48B |

bowser_roof_pos_x_03B48C:
    db $00,$30,$60,$90,$C0,$F0,$00,$30
    db $40,$50,$60,$90,$A0,$B0,$C0,$F0
bowser_roof_pos_y_03B49C:
    db $B0,$B0,$B0,$B0,$B0,$B0,$D0,$D0
    db $D0,$D0,$D0,$D0,$D0,$D0,$D0,$D0

bowser_scene_gfx_03B4AC:
    PHX
    LDY.b #$BC                              ;$03B4AD |
    STZ $01                                 ;$03B4AF |
    LDA.w FinalCutscene_190D                ;$03B4B1 |
    STA $0F                                 ;$03B4B4 |
    CMP.b #$01                              ;$03B4B6 |
    LDX.b #$10                              ;$03B4B8 |
    BCC CODE_03B4BF                         ;$03B4BA |
    LDY.b #$90                              ;$03B4BC |
    DEX                                     ;$03B4BE |
CODE_03B4BF:
    LDA.b #$C0                              ;$03B4BF |
    SEC                                     ;$03B4C1 |
    SBC.b Layer1YPos_1C                     ;$03B4C2 |
    STA.w $0301,Y                           ;$03B4C4 |
    LDA $01                                 ;$03B4C7 |
    SEC                                     ;$03B4C9 |
    SBC.b Layer1XPos_1A                     ;$03B4CA |
    STA.w $0300,Y                           ;$03B4CC |
    CLC                                     ;$03B4CF |
    ADC.b #$10                              ;$03B4D0 |
    STA $01                                 ;$03B4D2 |
    LDA.b #$08                              ;$03B4D4 |
    STA.w $0302,Y                           ;$03B4D6 |
    LDA.b #$0D                              ;$03B4D9 |
    ORA.b SpriteYXPPCCCT_64                 ;$03B4DB |
    STA.w $0303,Y                           ;$03B4DD |
    PHY                                     ;$03B4E0 |
    TYA                                     ;$03B4E1 |
    LSR                                     ;$03B4E2 |
    LSR                                     ;$03B4E3 |
    TAY                                     ;$03B4E4 |
    LDA.b #$02                              ;$03B4E5 |
    STA.w OAMTileSize_0420+$40,Y            ;$03B4E7 | $0460,Y
    PLY                                     ;$03B4EA |
    INY                                     ;$03B4EB |
    INY                                     ;$03B4EC |
    INY                                     ;$03B4ED |
    INY                                     ;$03B4EE |
    DEX                                     ;$03B4EF |
    BPL CODE_03B4BF                         ;$03B4F0 |
    LDX.b #$0F                              ;$03B4F2 |
    LDA $0F                                 ;$03B4F4 |
    BNE CODE_03B532                         ;$03B4F6 |
    LDY.b #$14                              ;$03B4F8 |
CODE_03B4FA:
    LDA.w bowser_roof_pos_x_03B48C,X        ;$03B4FA |
    SEC                                     ;$03B4FD |
    SBC.b Layer1XPos_1A                     ;$03B4FE |
    STA.w OAMMirror_0200,Y                  ;$03B500 |
    LDA.w bowser_roof_pos_y_03B49C,X        ;$03B503 |
    SEC                                     ;$03B506 |
    SBC.b Layer1YPos_1C                     ;$03B507 |
    STA.w $0201,Y                           ;$03B509 |
    LDA.b #$08                              ;$03B50C |
    CPX.b #$06                              ;$03B50E |
    BCS CODE_03B514                         ;$03B510 |
    LDA.b #$03                              ;$03B512 |
CODE_03B514:
    STA.w $0202,Y                           ;$03B514 |
    LDA.b #$0D                              ;$03B517 |
    ORA.b SpriteYXPPCCCT_64                 ;$03B519 |
    STA.w $0203,Y                           ;$03B51B |
    PHY                                     ;$03B51E |
    TYA                                     ;$03B51F |
    LSR                                     ;$03B520 |
    LSR                                     ;$03B521 |
    TAY                                     ;$03B522 |
    LDA.b #$02                              ;$03B523 |
    STA.w OAMTileSize_0420,Y                ;$03B525 |
    PLY                                     ;$03B528 |
    INY                                     ;$03B529 |
    INY                                     ;$03B52A |
    INY                                     ;$03B52B |
    INY                                     ;$03B52C |
    DEX                                     ;$03B52D |
    BPL CODE_03B4FA                         ;$03B52E |
    BRA CODE_03B56A                         ;$03B530 |

CODE_03B532:
    LDY.b #$50                              ;$03B532 |
CODE_03B534:
    LDA.w bowser_roof_pos_x_03B48C,X        ;$03B534 |
    SEC                                     ;$03B537 |
    SBC.b Layer1XPos_1A                     ;$03B538 |
    STA.w $0300,Y                           ;$03B53A |
    LDA.w bowser_roof_pos_y_03B49C,X        ;$03B53D |
    SEC                                     ;$03B540 |
    SBC.b Layer1YPos_1C                     ;$03B541 |
    STA.w $0301,Y                           ;$03B543 |
    LDA.b #$08                              ;$03B546 |
    CPX.b #$06                              ;$03B548 |
    BCS CODE_03B54E                         ;$03B54A |
    LDA.b #$03                              ;$03B54C |
CODE_03B54E:
    STA.w $0302,Y                           ;$03B54E |
    LDA.b #$0D                              ;$03B551 |
    ORA.b SpriteYXPPCCCT_64                 ;$03B553 |
    STA.w $0303,Y                           ;$03B555 |
    PHY                                     ;$03B558 |
    TYA                                     ;$03B559 |
    LSR                                     ;$03B55A |
    LSR                                     ;$03B55B |
    TAY                                     ;$03B55C |
    LDA.b #$02                              ;$03B55D |
    STA.w OAMTileSize_0420+$40,Y            ;$03B55F | $0460,Y
    PLY                                     ;$03B562 |
    INY                                     ;$03B563 |
    INY                                     ;$03B564 |
    INY                                     ;$03B565 |
    INY                                     ;$03B566 |
    DEX                                     ;$03B567 |
    BPL CODE_03B534                         ;$03B568 |
CODE_03B56A:
    PLX
    RTS                                     ;$03B56B |

sprite_hitbox_x_offsets_03B56C:
    db $02,$02,$10,$14,$00,$00,$01,$08
    db $F8,$FE,$03,$06,$01,$00,$06,$02
    db $00,$E8,$FC,$FC,$04,$00,$FC,$02
    db $02,$02,$02,$02,$00,$02,$E0,$F0
    db $FC,$FC,$00,$F8,$F4,$F2,$00,$FC
    db $F2,$F0,$02,$00,$F8,$04,$02,$02
    db $08,$00,$00,$00,$FC,$03,$08,$00
    db $08,$04,$F8,$00

sprite_hitbox_widths_03B5A4:
    db $0C,$0C,$10,$08,$30,$50,$0E,$28
    db $20,$14,$01,$03,$0D,$0F,$14,$24
    db $0F,$40,$08,$08,$18,$0F,$18,$0C
    db $0C,$0C,$0C,$0C,$0A,$1C,$30,$30
    db $08,$08,$10,$20,$38,$3C,$20,$18
    db $1C,$20,$0C,$10,$10,$08,$1C,$1C
    db $10,$30,$30,$40,$08,$12,$34,$0F
    db $20,$08,$20,$10

sprite_hitbox_y_offsets_03B5DC:
    db $03,$03,$FE,$08,$FE,$FE,$02,$08
    db $FE,$08,$07,$06,$FE,$FC,$06,$FE
    db $FE,$E8,$10,$10,$02,$FE,$F4,$08
    db $13,$23,$33,$43,$0A,$FD,$F8,$FC
    db $E8,$10,$00,$E8,$20,$04,$58,$FC
    db $E8,$FC,$F8,$02,$F8,$04,$FE,$FE
    db $F2,$FE,$FE,$FE,$FC,$00,$08,$F8
    db $10,$03,$10,$00

sprite_hitbox_heights_03B620:
    db $0A,$15,$12,$08,$0E,$0E,$18,$30
    db $10,$1E,$02,$03,$16,$10,$14,$12
    db $20,$40,$34,$74,$0C,$0E,$18,$45
    db $3A,$2A,$1A,$0A,$30,$1B,$20,$12
    db $18,$18,$10,$20,$38,$14,$08,$18
    db $28,$1B,$13,$4C,$10,$04,$22,$20
    db $1C,$12,$12,$12,$08,$20,$2E,$14
    db $28,$0A,$10,$0D

mario_hitbox_y_offset_03B65C:
    db $06,$14,$10,$18

mario_hitbox_height_03B660:
    db $1A,$0C,$20,$18

; Output:
; $00: player hitbox left X position (low byte)
; $08: player hitbox left X position (high byte)
; $01: player hitbox top Y position (low byte)
; $09: player hitbox top Y position (high byte)
; $02: player hitbox width
; $03: player hitbox height
get_mario_hitbox_03B664:
    PHX
    LDA.b PlayerXPos_94                     ;$03B665 |
    CLC                                     ;$03B667 |
    ADC.b #$02                              ;$03B668 |
    STA $00                                 ;$03B66A |
    LDA.b PlayerXPos_94+1                   ;$03B66C |
    ADC.b #$00                              ;$03B66E |
    STA $08                                 ;$03B670 |
    LDA.b #$0C                              ;$03B672 |
    STA $02                                 ;$03B674 |
    LDX.b #$00                              ;$03B676 | X: hitbox preset
    LDA.b PlayerIsDucking_73                ;$03B678 | calculate preset:
    BNE +                                   ;$03B67A |\ branch if ducking
    LDA.b Powerup_19                        ;$03B67C ||
    BNE ++                                  ;$03B67E || branch if big Mario
+   INX                                     ;$03B680 |/
++  LDA.w RidingYoshi_187A                  ;$03B681 |
    BEQ +                                   ;$03B684 |\ skip if riding Yoshi
    INX                                     ;$03B686 ||
    INX                                     ;$03B687 |/
+   LDA.l mario_hitbox_height_03B660,X      ;$03B688 |
    STA $03                                 ;$03B68C |
    LDA.b PlayerYPos_96                     ;$03B68E |
    CLC                                     ;$03B690 |
    ADC.l mario_hitbox_y_offset_03B65C,X    ;$03B691 |
    STA $01                                 ;$03B695 |
    LDA.b PlayerYPos_96+1                   ;$03B697 |
    ADC.b #$00                              ;$03B699 |
    STA $09                                 ;$03B69B |
    PLX                                     ;$03B69D |
    RTL                                     ;$03B69E |

; Output:
; $04: Hitbox left X position (low byte)
; $0A: Hitbox left X position (high byte)
; $05: Hitbox top Y position (low byte)
; $0B: Hitbox top Y position (high byte)
; $06: Hitbox width
; $07: Hitbox height
get_1st_sprite_hitbox_03B69F:
    PHY
    PHX                                     ;$03B6A0 |
    TXY                                     ;$03B6A1 |
    LDA.w dscccccc_1662,X                   ;$03B6A2 |
    AND.b #$3F                              ;$03B6A5 | get the cccccc tweakers
    TAX                                     ;$03B6A7 |
    STZ $0F                                 ;$03B6A8 | $0F: Sign extension for X/Y offsets (00 or FF)
    LDA.l sprite_hitbox_x_offsets_03B56C,X  ;$03B6AA |
    BPL +                                   ;$03B6AE |\ skip if X offset is positive
    DEC $0F                                 ;$03B6B0 |/
+   CLC                                     ;$03B6B2 |
    ADC.w SpriteXPosLow_E4,y                ;$03B6B3 |
    STA $04                                 ;$03B6B6 |
    LDA.w SpriteXPosHigh_14E0,Y             ;$03B6B8 |
    ADC $0F                                 ;$03B6BB |
    STA $0A                                 ;$03B6BD |
    LDA.l sprite_hitbox_widths_03B5A4,X     ;$03B6BF |
    STA $06                                 ;$03B6C3 |
    STZ $0F                                 ;$03B6C5 |
    LDA.l sprite_hitbox_y_offsets_03B5DC,X  ;$03B6C7 |
    BPL +                                   ;$03B6CB |\ skip if Y offset is non-negative
    DEC $0F                                 ;$03B6CD |/
+   CLC                                     ;$03B6CF |
    ADC.w SpriteYPosLow_D8,Y                ;$03B6D0 |
    STA $05                                 ;$03B6D3 |
    LDA.w SpriteYPosHigh_14D4,Y             ;$03B6D5 |
    ADC $0F                                 ;$03B6D8 |
    STA $0B                                 ;$03B6DA |
    LDA.l sprite_hitbox_heights_03B620,X    ;$03B6DC |
    STA $07                                 ;$03B6E0 |
    PLX                                     ;$03B6E2 |
    PLY                                     ;$03B6E3 |
    RTL                                     ;$03B6E4 |

; Output:
; $00: Hitbox left X position (low byte)
; $08: Hitbox left X position (high byte)
; $01: Hitbox top Y position (low byte)
; $09: Hitbox top Y position (high byte)
; $02: Hitbox width
; $03: Hitbox height
get_2nd_sprite_hitbox_03B6E5:
    PHY
    PHX                                     ;$03B6E6 |
    TXY                                     ;$03B6E7 |
    LDA.w dscccccc_1662,X                   ;$03B6E8 |
    AND.b #$3F                              ;$03B6EB | get the cccccc tweakers
    TAX                                     ;$03B6ED |
    STZ $0F                                 ;$03B6EE | $0F: Sign extension for X/Y offsets (00 or FF)
    LDA.l sprite_hitbox_x_offsets_03B56C,X  ;$03B6F0 |
    BPL +                                   ;$03B6F4 |\ skip if X offset is positive
    DEC $0F                                 ;$03B6F6 |/
+   CLC                                     ;$03B6F8 |
    ADC.w SpriteXPosLow_E4,y                ;$03B6F9 |
    STA $00                                 ;$03B6FC |
    LDA.w SpriteXPosHigh_14E0,Y             ;$03B6FE |
    ADC $0F                                 ;$03B701 |
    STA $08                                 ;$03B703 |
    LDA.l sprite_hitbox_widths_03B5A4,X     ;$03B705 |
    STA $02                                 ;$03B709 |
    STZ $0F                                 ;$03B70B |
    LDA.l sprite_hitbox_y_offsets_03B5DC,X  ;$03B70D |
    BPL +                                   ;$03B711 |\ skip if Y offset is non-negative
    DEC $0F                                 ;$03B713 |/
+   CLC                                     ;$03B715 |
    ADC.w SpriteYPosLow_D8,Y                ;$03B716 |
    STA $01                                 ;$03B719 |
    LDA.w SpriteYPosHigh_14D4,Y             ;$03B71B |
    ADC $0F                                 ;$03B71E |
    STA $09                                 ;$03B720 |
    LDA.l sprite_hitbox_heights_03B620,X    ;$03B722 |
    STA $03                                 ;$03B726 |
    PLX                                     ;$03B728 |
    PLY                                     ;$03B729 |
    RTL                                     ;$03B72A |

; Inputs:
; $00-$0B: Hitbox data populated by get_1st_sprite_hitbox_03B69F
;          and get_2nd_sprite_hitbox_03B6E5
; Writes: $0C and $0F
; Returns: carry set if contact, clear if not
check_for_contact_03B72B:
    PHX
    LDX.b #$01                              ;$03B72C | X: axis index (01 = Y, 00 = X)
-   LDA $00,X                               ;$03B72E | Get low byte of 1st hitbox position
    SEC                                     ;$03B730 |
    SBC $04,X                               ;$03B731 | Subtract low byte of 2nd hitbox position
    PHA                                     ;$03B733 |
    LDA $08,X                               ;$03B734 | Get high byte of 1st hitbox position
    SBC $0A,X                               ;$03B736 | Subtract high byte of 2nd hitbox position
    STA $0C                                 ;$03B738 | $0C: High byte of position difference
    PLA                                     ;$03B73A |
    CLC                                     ;$03B73B |
    ADC.b #$80                              ;$03B73C | Add 128 to low byte of position difference
    LDA $0C                                 ;$03B73E |
    ADC.b #$00                              ;$03B740 | Include carry in high byte
    BNE +                                   ;$03B742 | Return no contact if signed position difference is outside -128..127
    LDA $04,X                               ;$03B744 | Get low byte of 2nd hitbox position
    SEC                                     ;$03B746 |
    SBC $00,X                               ;$03B747 | Subtract low byte of 1st hitbox position
    CLC                                     ;$03B749 |
    ADC $06,X                               ;$03B74A | Add 2nd hitbox dimension
    STA $0F                                 ;$03B74C | $0F: Position difference + 2nd hitbox dimension
    LDA $02,X                               ;$03B74E | Get 1st hitbox dimension
    CLC                                     ;$03B750 |
    ADC $06,X                               ;$03B751 | Add 2nd hitbox dimension
    CMP $0F                                 ;$03B753 |
    BCC +                                   ;$03B755 | Return no contact if dimensions don't overlap
    DEX                                     ;$03B757 |
    BPL -                                   ;$03B758 | Repeat for the other axis
+   PLX                                     ;$03B75A |
    RTL                                     ;$03B75B |

DATA_03B75C:
    db $0C,$1C

DATA_03B75E:
    db $01,$02

get_draw_info_bnk_3_03B760:
    STZ.w SpriteOffscreenVert_186C,X        ;$03B760 |
    STZ.w SpriteOffscreenX_15A0,X           ;$03B763 |
    LDA.b SpriteXPosLow_E4,X                ;$03B766 |
    CMP.b Layer1XPos_1A                     ;$03B768 |
    LDA.w SpriteXPosHigh_14E0,X             ;$03B76A |
    SBC.b Layer1XPos_1A+1                   ;$03B76D |
    BEQ CODE_03B774                         ;$03B76F |
    INC.w SpriteOffscreenX_15A0,X           ;$03B771 |
CODE_03B774:
    LDA.w SpriteXPosHigh_14E0,X             ;$03B774 |
    XBA                                     ;$03B777 |
    LDA.b SpriteXPosLow_E4,X                ;$03B778 |
    REP #$20                                ;$03B77A | A->16
    SEC                                     ;$03B77C |
    SBC.b Layer1XPos_1A                     ;$03B77D |
    CLC                                     ;$03B77F |
    ADC.w #$0040                            ;$03B780 |
    CMP.w #$0180                            ;$03B783 |
    SEP #$20                                ;$03B786 | A->8
    ROL                                     ;$03B788 |
    AND.b #$01                              ;$03B789 |
    STA.w SpriteWayOffscreenX_15C4,X        ;$03B78B |
    BNE CODE_03B7CF                         ;$03B78E |
    LDY.b #$00                              ;$03B790 |
    LDA.w dscccccc_1662,X                   ;$03B792 |
    AND.b #$20                              ;$03B795 |
    BEQ CODE_03B79A                         ;$03B797 |
    INY                                     ;$03B799 |
CODE_03B79A:
    LDA.b SpriteYPosLow_D8,X                ;$03B79A |
    CLC                                     ;$03B79C |
    ADC.w DATA_03B75C,Y                     ;$03B79D |
    PHP                                     ;$03B7A0 |
    CMP.b Layer1YPos_1C                     ;$03B7A1 |
    ROL $00                                 ;$03B7A3 |
    PLP                                     ;$03B7A5 |
    LDA.w SpriteYPosHigh_14D4,X             ;$03B7A6 |
    ADC.b #$00                              ;$03B7A9 |
    LSR $00                                 ;$03B7AB |
    SBC.b Layer1YPos_1C+1                   ;$03B7AD |
    BEQ CODE_03B7BA                         ;$03B7AF |
    LDA.w SpriteOffscreenVert_186C,X        ;$03B7B1 |
    ORA.w DATA_03B75E,Y                     ;$03B7B4 |
    STA.w SpriteOffscreenVert_186C,X        ;$03B7B7 |
CODE_03B7BA:
    DEY                                     ;$03B7BA |
    BPL CODE_03B79A                         ;$03B7BB |
    LDY.w SpriteOAMIndex_15EA,X             ;$03B7BD |
    LDA.b SpriteXPosLow_E4,X                ;$03B7C0 |
    SEC                                     ;$03B7C2 |
    SBC.b Layer1XPos_1A                     ;$03B7C3 |
    STA $00                                 ;$03B7C5 |
    LDA.b SpriteYPosLow_D8,X                ;$03B7C7 |
    SEC                                     ;$03B7C9 |
    SBC.b Layer1YPos_1C                     ;$03B7CA |
    STA $01                                 ;$03B7CC |
    RTS                                     ;$03B7CE |

CODE_03B7CF:
    PLA
    PLA                                     ;$03B7D0 |
    RTS                                     ;$03B7D1 |

DATA_03B7D2:
    db $00,$00,$00,$F8,$F8,$F8,$F8,$F8
    db $F8,$F7,$F6,$F5,$F4,$F3,$F2,$E8
    db $E8,$E8,$E8,$00,$00,$00,$00,$FE
    db $FC,$F8,$EC,$EC,$EC,$E8,$E4,$E0
    db $DC,$D8,$D4,$D0,$CC,$C8

CODE_03B7F8:
    LDA.b SpriteYSpeed_AA,X                 ;$03B7F8 |
    PHA                                     ;$03B7FA |
    STZ.b SpriteYSpeed_AA,X                 ;$03B7FB |
    PLA                                     ;$03B7FD |
    LSR                                     ;$03B7FE |
    LSR                                     ;$03B7FF |
    TAY                                     ;$03B800 |
    LDA.b SpriteNumber_9E,X                 ;$03B801 |
    CMP.b #!BowserBall_A1                   ;$03B803 |
    BNE CODE_03B80C                         ;$03B805 |
    TYA                                     ;$03B807 |
    CLC                                     ;$03B808 |
    ADC.b #$13                              ;$03B809 |
    TAY                                     ;$03B80B |
CODE_03B80C:
    LDA.w DATA_03B7D2,Y                     ;$03B80C |
    LDY.w SpriteBlocked_1588,X              ;$03B80F |
    BMI return_03B816                       ;$03B812 |
    STA.b SpriteYSpeed_AA,X                 ;$03B814 |
return_03B816:
    RTS                                     ;$03B816 |

sub_horz_pos_bnk_3_03B817:
    LDY.b #$00                              ;$03B817 |
    LDA.b PlayerXPos_94                     ;$03B819 |
    SEC                                     ;$03B81B |
    SBC.b SpriteXPosLow_E4,X                ;$03B81C |
    STA $0F                                 ;$03B81E |
    LDA.b PlayerXPos_94+1                   ;$03B820 |
    SBC.w SpriteXPosHigh_14E0,X             ;$03B822 |
    BPL return_03B828                       ;$03B825 |
    INY                                     ;$03B827 |
return_03B828:
    RTS                                     ;$03B828 |

sub_vert_pos_bnk_3_03B829:
    LDY.b #$00                              ;$03B829 |
    LDA.b PlayerYPos_96                     ;$03B82B |
    SEC                                     ;$03B82D |
    SBC.b SpriteYPosLow_D8,X                ;$03B82E |
    STA $0F                                 ;$03B830 |
    LDA.b PlayerYPos_96+1                   ;$03B832 |
    SBC.w SpriteYPosHigh_14D4,X             ;$03B834 |
    BPL return_03B83A                       ;$03B837 |
    INY                                     ;$03B839 |
return_03B83A:
    RTS                                     ;$03B83A |

DATA_03B83B:
    db $40,$B0

DATA_03B83D:
    db $01,$FF

DATA_03B83F:
    db $30,$C0,$A0,$80,$A0,$40,$60,$B0
DATA_03B847:
    db $01,$FF,$01,$FF,$01,$00,$01,$FF

sub_offscreen_3_bnk_3_03B84F:
    LDA.b #$06                              ;$03B84F |
    BRA CODE_03B859                         ;$03B851 |

sub_offscreen_2_bnk_3_03B853:
    LDA.b #$04                              ;$03B853 |
    BRA CODE_03B859                         ;$03B855 |

sub_offscreen_1_bnk_3_03B857:
    LDA.b #$02                              ;$03B857 |
CODE_03B859:
    STA $03                                 ;$03B859 |
    BRA CODE_03B85F                         ;$03B85B |

sub_offscreen_0_bnk_3_03B85D:
    STZ $03                                 ;$03B85D |
CODE_03B85F:
    JSR is_spr_off_screen_bnk_3_03B8FB      ;$03B85F |
    BEQ return_03B8C2                       ;$03B862 |
    LDA.b ScreenMode_5B                     ;$03B864 |
    AND.b #!Layer1Vert_01                   ;$03B866 |
    BNE vertical_level_bnk_3_03B8C3         ;$03B868 |
    LDA.b SpriteYPosLow_D8,X                ;$03B86A |
    CLC                                     ;$03B86C |
    ADC.b #$50                              ;$03B86D |
    LDA.w SpriteYPosHigh_14D4,X             ;$03B86F |
    ADC.b #$00                              ;$03B872 |
    CMP.b #$02                              ;$03B874 |
    BPL off_scr_erase_spr_bnk_3_03B8AC      ;$03B876 |
    LDA.w dpmksPiS_167A,X                   ;$03B878 |
    AND.b #$04                              ;$03B87B |
    BNE return_03B8C2                       ;$03B87D |
    LDA.b Frame_13                          ;$03B87F |
    AND.b #$01                              ;$03B881 |
    ORA $03                                 ;$03B883 |
    STA $01                                 ;$03B885 |
    TAY                                     ;$03B887 |
    LDA.b Layer1XPos_1A                     ;$03B888 |
    CLC                                     ;$03B88A |
    ADC.w DATA_03B83F,Y                     ;$03B88B |
    ROL $00                                 ;$03B88E |
    CMP.b SpriteXPosLow_E4,X                ;$03B890 |
    PHP                                     ;$03B892 |
    LDA.b Layer1XPos_1A+1                   ;$03B893 |
    LSR $00                                 ;$03B895 |
    ADC.w DATA_03B847,Y                     ;$03B897 |
    PLP                                     ;$03B89A |
    SBC.w SpriteXPosHigh_14E0,X             ;$03B89B |
    STA $00                                 ;$03B89E |
    LSR $01                                 ;$03B8A0 |
    BCC CODE_03B8A8                         ;$03B8A2 |
    EOR.b #$80                              ;$03B8A4 |
    STA $00                                 ;$03B8A6 |
CODE_03B8A8:
    LDA $00                                 ;$03B8A8 |
    BPL return_03B8C2                       ;$03B8AA |
off_scr_erase_spr_bnk_3_03B8AC:
    LDA.w SpriteStatus_14C8,X               ;$03B8AC |
    CMP.b #!StatusNormal_08                 ;$03B8AF |
    BCC off_scr_kill_spr_bnk_3_03B8BF       ;$03B8B1 |
    LDY.w SpriteLoadIndex_161A,X            ;$03B8B3 |
    CPY.b #!NoRespawn_FF                    ;$03B8B6 |
    BEQ off_scr_kill_spr_bnk_3_03B8BF       ;$03B8B8 |
    LDA.b #!Respawn_00                      ;$03B8BA |
    STA.w SpriteLoadStatus_1938,Y           ;$03B8BC |
off_scr_kill_spr_bnk_3_03B8BF:
    STZ.w SpriteStatus_14C8,X               ;$03B8BF |
return_03B8C2:
    RTS                                     ;$03B8C2 |

vertical_level_bnk_3_03B8C3:
    LDA.w dpmksPiS_167A,X                   ;$03B8C3 |
    AND.b #$04                              ;$03B8C6 |
    BNE return_03B8C2                       ;$03B8C8 |
    LDA.b Frame_13                          ;$03B8CA |
    LSR                                     ;$03B8CC |
    BCS return_03B8C2                       ;$03B8CD |
    AND.b #$01                              ;$03B8CF |
    STA $01                                 ;$03B8D1 |
    TAY                                     ;$03B8D3 |
    LDA.b Layer1YPos_1C                     ;$03B8D4 |
    CLC                                     ;$03B8D6 |
    ADC.w DATA_03B83B,Y                     ;$03B8D7 |
    ROL $00                                 ;$03B8DA |
    CMP.b SpriteYPosLow_D8,X                ;$03B8DC |
    PHP                                     ;$03B8DE |
    LDA.w Layer1YPos_1C+1                   ;$03B8DF |
    LSR $00                                 ;$03B8E2 |
    ADC.w DATA_03B83D,Y                     ;$03B8E4 |
    PLP                                     ;$03B8E7 |
    SBC.w SpriteYPosHigh_14D4,X             ;$03B8E8 |
    STA $00                                 ;$03B8EB |
    LDY $01                                 ;$03B8ED |
    BEQ CODE_03B8F5                         ;$03B8EF |
    EOR.b #$80                              ;$03B8F1 |
    STA $00                                 ;$03B8F3 |
CODE_03B8F5:
    LDA $00                                 ;$03B8F5 |
    BPL return_03B8C2                       ;$03B8F7 |
    BMI off_scr_erase_spr_bnk_3_03B8AC      ;$03B8F9 |
is_spr_off_screen_bnk_3_03B8FB:
    LDA.w SpriteOffscreenX_15A0,X           ;$03B8FB |
    ORA.w SpriteOffscreenVert_186C,X        ;$03B8FE |
    RTS                                     ;$03B901 |

magi_koopa_pals_03B902:
    db $FF,$7F,$4A,$29,$00,$00,$00,$14
    db $00,$20,$92,$7E,$0A,$00,$2A,$00
    db $FF,$7F,$AD,$35,$00,$00,$00,$24
    db $00,$2C,$2F,$72,$0D,$00,$AD,$00
    db $FF,$7F,$10,$42,$00,$00,$00,$30
    db $00,$38,$CC,$65,$50,$00,$10,$01
    db $FF,$7F,$73,$4E,$00,$00,$00,$3C
    db $41,$44,$69,$59,$B3,$00,$73,$01
    db $FF,$7F,$D6,$5A,$00,$00,$00,$48
    db $A4,$50,$06,$4D,$16,$01,$D6,$01
    db $FF,$7F,$39,$67,$00,$00,$42,$54
    db $07,$5D,$A3,$40,$79,$01,$39,$02
    db $FF,$7F,$9C,$73,$00,$00,$A5,$60
    db $6A,$69,$40,$34,$DC,$01,$9C,$02
    db $FF,$7F,$FF,$7F,$00,$00,$08,$6D
    db $CD,$75,$00,$28,$3F,$02,$FF,$02
boo_boss_pals_03B982:
    db $FF,$7F,$63,$0C,$00,$00,$00,$0C
    db $00,$0C,$00,$0C,$00,$0C,$03,$00
    db $FF,$7F,$E7,$1C,$00,$00,$00,$1C
    db $00,$1C,$20,$1C,$81,$1C,$07,$00
    db $FF,$7F,$6B,$2D,$00,$00,$00,$2C
    db $40,$2C,$A2,$2C,$05,$2D,$0B,$00
    db $FF,$7F,$EF,$3D,$00,$00,$60,$3C
    db $C3,$3C,$26,$3D,$89,$3D,$0F,$00
    db $FF,$7F,$73,$4E,$00,$00,$E4,$4C
    db $47,$4D,$AA,$4D,$0D,$4E,$13,$10
    db $FF,$7F,$F7,$5E,$00,$00,$68,$5D
    db $CB,$5D,$2E,$5E,$91,$5E,$17,$20
    db $FF,$7F,$7B,$6F,$00,$00,$EC,$6D
    db $4F,$6E,$B2,$6E,$15,$6F,$1B,$30
    db $FF,$7F,$FF,$7F,$00,$00,$70,$7E
    db $D3,$7E,$36,$7F,$99,$7F,$1F,$40
DATA_03BA02:
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF

gen_tile_from_spr2_03C000:
    STA.b TileGenerate_9C                   ;$03C000 |
    LDA.b SpriteXPosLow_E4,X                ;$03C002 |
    SEC                                     ;$03C004 |
    SBC.b #$08                              ;$03C005 |
    STA.b InteractionPtXPos_9A              ;$03C007 |
    LDA.w SpriteXPosHigh_14E0,X             ;$03C009 |
    SBC.b #$00                              ;$03C00C |
    STA.b InteractionPtXPos_9A+1            ;$03C00E |
    LDA.b SpriteYPosLow_D8,X                ;$03C010 |
    CLC                                     ;$03C012 |
    ADC.b #$08                              ;$03C013 |
    STA.b InteractionPtYPos_98              ;$03C015 |
    LDA.w SpriteYPosHigh_14D4,X             ;$03C017 |
    ADC.b #$00                              ;$03C01A |
    STA.b InteractionPtYPos_98+1            ;$03C01C |
    JSL generate_tile_00BEB0                ;$03C01E |
    RTL                                     ;$03C022 |

CODE_03C023:
    PHB
    PHK                                     ;$03C024 |
    PLB                                     ;$03C025 |
    JSR CODE_03C02F                         ;$03C026 |
    PLB                                     ;$03C029 |
    RTL                                     ;$03C02A |

DATA_03C02B:
    db $74,$75,$77,$76

CODE_03C02F:
    LDY.w Sprite_160E,X                     ;$03C02F |
    LDA.b #!StatusEmpty_00                  ;$03C032 |
    STA.w SpriteStatus_14C8,Y               ;$03C034 |
    LDA.b #!SFXYoshiGulp_06                 ;$03C037 |
    STA.w SPCIO0_1DF9                       ;$03C039 |
    LDA.w Sprite_160E,Y                     ;$03C03C |
    BNE CODE_03C09B                         ;$03C03F |
    LDA.w SpriteNumber_9E,Y                 ;$03C041 |
    CMP.b #!ChangingItem_81                 ;$03C044 |
    BNE CODE_03C054                         ;$03C046 |
    LDA.b Frame_14                          ;$03C048 |
    LSR                                     ;$03C04A |
    LSR                                     ;$03C04B |
    LSR                                     ;$03C04C |
    LSR                                     ;$03C04D |
    AND.b #$03                              ;$03C04E |
    TAY                                     ;$03C050 |
    LDA.w DATA_03C02B,Y                     ;$03C051 |
CODE_03C054:
    CMP.b #!Mushroom_74                     ;$03C054 |
    BCC CODE_03C09B                         ;$03C056 |
    CMP.b #!1Up_78                          ;$03C058 |
    BCS CODE_03C09B                         ;$03C05A |
ADDR_03C05C:
    STZ.w YoshiSwallowTimer_18AC            ;$03C05C |
    STZ.w YoshiHasWings_141E                ;$03C05F |
    LDA.b #!Yoshi_35                        ;$03C062 |
    STA.w SpriteNumber_9E,X                 ;$03C064 |
    LDA.b #$08                              ;$03C067 |
    STA.w SpriteStatus_14C8,X               ;$03C069 |
    LDA.b #!SFXMountYoshi_1F                ;$03C06C |
    STA.w SPCIO3_1DFC                       ;$03C06E |
    LDA.b SpriteYPosLow_D8,X                ;$03C071 |
    SBC.b #$10                              ;$03C073 |
    STA.b SpriteYPosLow_D8,X                ;$03C075 |
    LDA.w SpriteYPosHigh_14D4,X             ;$03C077 |
    SBC.b #$00                              ;$03C07A |
    STA.w SpriteYPosHigh_14D4,X             ;$03C07C |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$03C07F |
    PHA                                     ;$03C082 |
    JSL init_sprite_tables_07F7D2           ;$03C083 |
    PLA                                     ;$03C087 |
    AND.b #$FE                              ;$03C088 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$03C08A |
    LDA.b #$0C                              ;$03C08D |
    STA.w SpriteAnimation_1602,X            ;$03C08F |
    DEC.w Sprite_160E,X                     ;$03C092 |
    LDA.b #$40                              ;$03C095 |
    STA.w YoshiGrowingTimer_18E8            ;$03C097 |
    RTS                                     ;$03C09A |

CODE_03C09B:
    INC.w SpriteAnimationTimer_1570,X       ;$03C09B |
    LDA.w SpriteAnimationTimer_1570,X       ;$03C09E |
    CMP.b #$05                              ;$03C0A1 |
    BNE CODE_03C0A7                         ;$03C0A3 |
    BRA ADDR_03C05C                         ;$03C0A5 |

CODE_03C0A7:
    JSL collect_1_coin_05B34A               ;$03C0A7 |
    LDA.b #$01                              ;$03C0AB |
    JSL give_points_02ACE5                  ;$03C0AD |
    RTS                                     ;$03C0B1 |

DATA_03C0B2:
    db $68,$6A,$6C,$6E

DATA_03C0B6:
    db $00,$03,$01,$02,$04,$02,$00,$01
    db $00,$04,$00,$02,$00,$03,$04,$01

CODE_03C0C6:
    LDA.b SpriteLock_9D                     ;$03C0C6 |
    BNE CODE_03C0CD                         ;$03C0C8 |
    JSR CODE_03C11E                         ;$03C0CA |
CODE_03C0CD:
    STZ $00                                 ;$03C0CD |
    LDX.b #$13                              ;$03C0CF |
    LDY.b #$B0                              ;$03C0D1 |
CODE_03C0D3:
    STX $02                                 ;$03C0D3 |
    LDA $00                                 ;$03C0D5 |
    STA.w $0300,Y                           ;$03C0D7 |
    CLC                                     ;$03C0DA |
    ADC.b #$10                              ;$03C0DB |
    STA $00                                 ;$03C0DD |
    LDA.b #$C4                              ;$03C0DF |
    STA.w $0301,Y                           ;$03C0E1 |
    LDA.b SpriteYXPPCCCT_64                 ;$03C0E4 |
    ORA.b #$09                              ;$03C0E6 |
    STA.w $0303,Y                           ;$03C0E8 |
    PHX                                     ;$03C0EB |
    LDA.b Frame_14                          ;$03C0EC |
    LSR                                     ;$03C0EE |
    LSR                                     ;$03C0EF |
    LSR                                     ;$03C0F0 |
    CLC                                     ;$03C0F1 |
    ADC.l DATA_03C0B6,X                     ;$03C0F2 |
    AND.b #$03                              ;$03C0F6 |
    TAX                                     ;$03C0F8 |
    LDA.l DATA_03C0B2,X                     ;$03C0F9 |
    STA.w $0302,Y                           ;$03C0FD |
    TYA                                     ;$03C100 |
    LSR                                     ;$03C101 |
    LSR                                     ;$03C102 |
    TAX                                     ;$03C103 |
    LDA.b #$02                              ;$03C104 |
    STA.w OAMTileSize_0420+$40,X            ;$03C106 | $0460,X
    PLX                                     ;$03C109 |
    INY                                     ;$03C10A |
    INY                                     ;$03C10B |
    INY                                     ;$03C10C |
    INY                                     ;$03C10D |
    DEX                                     ;$03C10E |
    BPL CODE_03C0D3                         ;$03C10F |
    RTL                                     ;$03C111 |

iggy_plat_speed_03C112:
    db $FF,$01,$FF,$01

DATA_03C116:
    db $FF,$00,$FF,$00

iggy_plat_bounds_03C11A:
    db $E7,$18,$D7,$28

CODE_03C11E:
    LDA.b SpriteLock_9D                     ;$03C11E |
    ORA.w EndLevelTimer_1493                ;$03C120 |
    BNE return_03C175                       ;$03C123 |
    LDA.w IggyLarryPlatWait_1906            ;$03C125 |
    BEQ CODE_03C12D                         ;$03C128 |
    DEC.w IggyLarryPlatWait_1906            ;$03C12A |
CODE_03C12D:
    LDA.b Frame_13                          ;$03C12D |
    AND.b #$01                              ;$03C12F |
    ORA.w IggyLarryPlatWait_1906            ;$03C131 |
    BNE return_03C175                       ;$03C134 |
    LDA.w IggyLarryPlatTilt_1905            ;$03C136 |
    AND.b #$01                              ;$03C139 |
    TAX                                     ;$03C13B |
    LDA.w IggyLarryPlatPhase_1907           ;$03C13C |
    CMP.b #$04                              ;$03C13F |
    BCC CODE_03C145                         ;$03C141 |
    INX                                     ;$03C143 |
    INX                                     ;$03C144 |
CODE_03C145:
    LDA.b Mode7Angle_36                     ;$03C145 |
    CLC                                     ;$03C147 |
    ADC.l iggy_plat_speed_03C112,X          ;$03C148 |
    STA.b Mode7Angle_36                     ;$03C14C |
    PHA                                     ;$03C14E |
    LDA.b Mode7Angle_36+1                   ;$03C14F |
    ADC.l DATA_03C116,X                     ;$03C151 |
    AND.b #$01                              ;$03C155 |
    STA.b Mode7Angle_36+1                   ;$03C157 |
    PLA                                     ;$03C159 |
    CMP.l iggy_plat_bounds_03C11A,X         ;$03C15A |
    BNE return_03C175                       ;$03C15E |
    INC.w IggyLarryPlatTilt_1905            ;$03C160 |
    LDA.b #$40                              ;$03C163 |
    STA.w IggyLarryPlatWait_1906            ;$03C165 |
    INC.w IggyLarryPlatPhase_1907           ;$03C168 |
    LDA.w IggyLarryPlatPhase_1907           ;$03C16B |
    CMP.b #$06                              ;$03C16E |
    BNE return_03C175                       ;$03C170 |
    STZ.w IggyLarryPlatPhase_1907           ;$03C172 |
return_03C175:
    RTS                                     ;$03C175 |

DATA_03C176:
    db $0C,$0C,$0C,$0C,$0C,$0C,$0D,$0D
    db $0D,$0D,$FC,$FC,$FC,$FC,$FC,$FC
    db $FB,$FB,$FB,$FB,$0C,$0C,$0C,$0C
    db $0C,$0C,$0D,$0D,$0D,$0D,$FC,$FC
    db $FC,$FC,$FC,$FC,$FB,$FB,$FB,$FB
DATA_03C19E:
    db $0E,$0E,$0E,$0D,$0D,$0D,$0C,$0C
    db $0B,$0B,$0E,$0E,$0E,$0D,$0D,$0D
    db $0C,$0C,$0B,$0B,$12,$12,$12,$11
    db $11,$11,$10,$10,$0F,$0F,$12,$12
    db $12,$11,$11,$11,$10,$10,$0F,$0F
DATA_03C1C6:
    db $02,$FE

DATA_03C1C8:
    db $00,$FF

CODE_03C1CA:
    PHB
    PHK                                     ;$03C1CB |
    PLB                                     ;$03C1CC |
    LDY.b #$00                              ;$03C1CD |
    LDA.w SpriteSlope_15B8,X                ;$03C1CF |
    BPL CODE_03C1D5                         ;$03C1D2 |
    INY                                     ;$03C1D4 |
CODE_03C1D5:
    LDA.b SpriteXPosLow_E4,X                ;$03C1D5 |
    CLC                                     ;$03C1D7 |
    ADC.w DATA_03C1C6,Y                     ;$03C1D8 |
    STA.b SpriteXPosLow_E4,X                ;$03C1DB |
    LDA.w SpriteXPosHigh_14E0,X             ;$03C1DD |
    ADC.w DATA_03C1C8,Y                     ;$03C1E0 |
    STA.w SpriteXPosHigh_14E0,X             ;$03C1E3 |
    LDA.b #$18                              ;$03C1E6 |
    STA.b SpriteYSpeed_AA,X                 ;$03C1E8 |
    PLB                                     ;$03C1EA |
    RTL                                     ;$03C1EB |

DATA_03C1EC:
    db $00,$04,$07,$08,$08,$07,$04,$00
    db $00

light_switch_03C1F5:
    LDA.b SpriteLock_9D                     ;$03C1F5 |
    BNE CODE_03C22B                         ;$03C1F7 |
    JSL player_solid_spr_interact_01B44F    ;$03C1F9 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03C1FD |
    LDA.w SpriteLava_1558,X                 ;$03C200 |
    CMP.b #$05                              ;$03C203 |
    BNE CODE_03C22B                         ;$03C205 |
    STZ.b SpritePhase_C2,X                  ;$03C207 |
    LDY.b #!SFXOnOffSwitch_0B               ;$03C209 |
    STY.w SPCIO0_1DF9                       ;$03C20B |
    PHA                                     ;$03C20E |
    LDY.b #$09                              ;$03C20F |
CODE_03C211:
    LDA.w SpriteStatus_14C8,Y               ;$03C211 |
    CMP.b #!StatusNormal_08                 ;$03C214 |
    BNE CODE_03C227                         ;$03C216 |
    LDA.w SpriteNumber_9E,Y                 ;$03C218 |
    CMP.b #!Spotlight_C6                    ;$03C21B |
    BNE CODE_03C227                         ;$03C21D |
    LDA.w SpritePhase_C2,y                  ;$03C21F |
    EOR.b #$01                              ;$03C222 |
    STA.w SpritePhase_C2,y                  ;$03C224 |
CODE_03C227:
    DEY                                     ;$03C227 |
    BPL CODE_03C211                         ;$03C228 |
    PLA                                     ;$03C22A |
CODE_03C22B:
    LDA.w SpriteLava_1558,X                 ;$03C22B |
    LSR                                     ;$03C22E |
    TAY                                     ;$03C22F |
    LDA.b Layer1YPos_1C                     ;$03C230 |
    PHA                                     ;$03C232 |
    CLC                                     ;$03C233 |
    ADC.w DATA_03C1EC,Y                     ;$03C234 |
    STA.b Layer1YPos_1C                     ;$03C237 |
    LDA.b Layer1YPos_1C+1                   ;$03C239 |
    PHA                                     ;$03C23B |
    ADC.b #$00                              ;$03C23C |
    STA.b Layer1YPos_1C+1                   ;$03C23E |
    JSL generic_spr_gfx_rt_2_0190B2         ;$03C240 |
    LDY.w SpriteOAMIndex_15EA,X             ;$03C244 |
    LDA.b #$2A                              ;$03C247 |
    STA.w $0302,Y                           ;$03C249 |
    LDA.w $0303,Y                           ;$03C24C |
    AND.b #$BF                              ;$03C24F |
    STA.w $0303,Y                           ;$03C251 |
    PLA                                     ;$03C254 |
    STA.b Layer1YPos_1C+1                   ;$03C255 |
    PLA                                     ;$03C257 |
    STA.b Layer1YPos_1C                     ;$03C258 |
    RTS                                     ;$03C25A |

chainsaw_motor_tiles_03C25B:
    db $E0,$C2,$C0,$C2

DATA_03C25F:
    db $F2,$0E

DATA_03C261:
    db $33,$B3

draw_chainsaw_03C263:
    PHB
    PHK                                     ;$03C264 |
    PLB                                     ;$03C265 |
    JSR chainsaw_gfx_03C26B                 ;$03C266 |
    PLB                                     ;$03C269 |
    RTL                                     ;$03C26A |

chainsaw_gfx_03C26B:
    JSR get_draw_info_bnk_3_03B760          ;$03C26B |
    PHX                                     ;$03C26E |
    LDA.b SpriteNumber_9E,X                 ;$03C26F |
    SEC                                     ;$03C271 |
    SBC.b #!ChainsawUp_65                   ;$03C272 |
    TAX                                     ;$03C274 |
    LDA.w DATA_03C25F,X                     ;$03C275 |
    STA $03                                 ;$03C278 |
    LDA.w DATA_03C261,X                     ;$03C27A |
    STA $04                                 ;$03C27D |
    PLX                                     ;$03C27F |
    LDA.b Frame_14                          ;$03C280 |
    AND.b #$02                              ;$03C282 |
    STA $02                                 ;$03C284 |
    LDA $00                                 ;$03C286 |
    SEC                                     ;$03C288 |
    SBC.b #$08                              ;$03C289 |
    STA.w $0300,Y                           ;$03C28B |
    STA.w $0304,Y                           ;$03C28E |
    STA.w $0308,Y                           ;$03C291 |
    LDA $01                                 ;$03C294 |
    SEC                                     ;$03C296 |
    SBC.b #$08                              ;$03C297 |
    STA.w $0301,Y                           ;$03C299 |
    CLC                                     ;$03C29C |
    ADC $03                                 ;$03C29D |
    CLC                                     ;$03C29F |
    ADC $02                                 ;$03C2A0 |
    STA.w $0305,Y                           ;$03C2A2 |
    CLC                                     ;$03C2A5 |
    ADC $03                                 ;$03C2A6 |
    STA.w $0309,Y                           ;$03C2A8 |
    LDA.b Frame_14                          ;$03C2AB |
    LSR                                     ;$03C2AD |
    LSR                                     ;$03C2AE |
    AND.b #$03                              ;$03C2AF |
    PHX                                     ;$03C2B1 |
    TAX                                     ;$03C2B2 |
    LDA.w chainsaw_motor_tiles_03C25B,X     ;$03C2B3 |
    STA.w $0302,Y                           ;$03C2B6 |
    PLX                                     ;$03C2B9 |
    LDA.b #$AE                              ;$03C2BA |
    STA.w $0306,Y                           ;$03C2BC |
    LDA.b #$8E                              ;$03C2BF |
    STA.w $030A,Y                           ;$03C2C1 |
    LDA.b #$37                              ;$03C2C4 |
    STA.w $0303,Y                           ;$03C2C6 |
    LDA $04                                 ;$03C2C9 |
    STA.w $0307,Y                           ;$03C2CB |
    STA.w $030B,Y                           ;$03C2CE |
    LDY.b #$02                              ;$03C2D1 |
    TYA                                     ;$03C2D3 |
    JSL finish_OAM_write_01B7B3             ;$03C2D4 |
    RTS                                     ;$03C2D8 |

trigger_inivis_1_up_03C2D9:
    PHX
    LDX.b #$0B                              ;$03C2DA |
CODE_03C2DC:
    LDA.w SpriteStatus_14C8,X               ;$03C2DC |
    BEQ generate_1_up_03C2E6                ;$03C2DF |
    DEX                                     ;$03C2E1 |
    BPL CODE_03C2DC                         ;$03C2E2 |
    PLX                                     ;$03C2E4 |
    RTL                                     ;$03C2E5 |

generate_1_up_03C2E6:
    LDA.b #!StatusNormal_08                 ;$03C2E6 |
    STA.w SpriteStatus_14C8,X               ;$03C2E8 |
    LDA.b #!1Up_78                          ;$03C2EB |
    STA.b SpriteNumber_9E,X                 ;$03C2ED |
    LDA.b PlayerXPos_94                     ;$03C2EF |
    STA.b SpriteXPosLow_E4,X                ;$03C2F1 |
    LDA.b PlayerXPos_94+1                   ;$03C2F3 |
    STA.w SpriteXPosHigh_14E0,X             ;$03C2F5 |
    LDA.b PlayerYPos_96                     ;$03C2F8 |
    STA.b SpriteYPosLow_D8,X                ;$03C2FA |
    LDA.b PlayerYPos_96+1                   ;$03C2FC |
    STA.w SpriteYPosHigh_14D4,X             ;$03C2FE |
    JSL init_sprite_tables_07F7D2           ;$03C301 |
    LDA.b #$10                              ;$03C305 |
    STA.w SpritePlayerContact_154C,X        ;$03C307 |
    JSR popup_mushroom_03C334               ;$03C30A |
    PLX                                     ;$03C30D |
    RTL                                     ;$03C30E |

invis_mushroom_03C30F:
    JSR get_draw_info_bnk_3_03B760          ;$03C30F |
    JSL mario_sprite_interact_01A7DC        ;$03C312 |
    BCC return_03C347                       ;$03C316 |
    LDA.b #!Mushroom_74                     ;$03C318 |
    STA.b SpriteNumber_9E,X                 ;$03C31A |
    JSL init_sprite_tables_07F7D2           ;$03C31C |
    LDA.b #$20                              ;$03C320 |
    STA.w SpritePlayerContact_154C,X        ;$03C322 |
    LDA.b SpriteYPosLow_D8,X                ;$03C325 |
    SEC                                     ;$03C327 |
    SBC.b #$0F                              ;$03C328 |
    STA.b SpriteYPosLow_D8,X                ;$03C32A |
    LDA.w SpriteYPosHigh_14D4,X             ;$03C32C |
    SBC.b #$00                              ;$03C32F |
    STA.w SpriteYPosHigh_14D4,X             ;$03C331 |
popup_mushroom_03C334:
    LDA.b #$00                              ;$03C334 |
    LDY.b PlayerXSpeed_7B                   ;$03C336 |
    BPL CODE_03C33B                         ;$03C338 |
    INC A                                   ;$03C33A |
CODE_03C33B:
    STA.w SpriteDir_157C,X                  ;$03C33B |
    LDA.b #$C0                              ;$03C33E |
    STA.b SpriteYSpeed_AA,X                 ;$03C340 |
    LDA.b #!SFXHitQuestBlock_02             ;$03C342 |
    STA.w SPCIO3_1DFC                       ;$03C344 |
return_03C347:
    RTS                                     ;$03C347 |

ninji_speed_y_03C348:
    db $D0,$C0,$B0,$D0

ninji_03C34C:
    JSL generic_spr_gfx_rt_2_0190B2         ;$03C34C |
    LDA.b SpriteLock_9D                     ;$03C350 |
    BNE return_03C38F                       ;$03C352 |
    JSR sub_horz_pos_bnk_3_03B817           ;$03C354 |
    TYA                                     ;$03C357 |
    STA.w SpriteDir_157C,X                  ;$03C358 |
    JSR sub_offscreen_0_bnk_3_03B85D        ;$03C35B |
    JSL sprite_vs_sprite_or_mario_01803A    ;$03C35E |
    JSL update_sprite_pos_01802A            ;$03C362 |
    LDA.w SpriteBlocked_1588,X              ;$03C366 |
    AND.b #$04                              ;$03C369 |
    BEQ CODE_03C385                         ;$03C36B |
    STZ.b SpriteYSpeed_AA,X                 ;$03C36D |
    LDA.w SpriteStun_1540,X                 ;$03C36F |
    BNE CODE_03C385                         ;$03C372 |
    LDA.b #$60                              ;$03C374 |
    STA.w SpriteStun_1540,X                 ;$03C376 |
    INC.b SpritePhase_C2,X                  ;$03C379 |
    LDA.b SpritePhase_C2,X                  ;$03C37B |
    AND.b #$03                              ;$03C37D |
    TAY                                     ;$03C37F |
    LDA.w ninji_speed_y_03C348,Y            ;$03C380 |
    STA.b SpriteYSpeed_AA,X                 ;$03C383 |
CODE_03C385:
    LDA.b #$00                              ;$03C385 |
    LDY.b SpriteYSpeed_AA,X                 ;$03C387 |
    BMI CODE_03C38C                         ;$03C389 |
    INC A                                   ;$03C38B |
CODE_03C38C:
    STA.w SpriteAnimation_1602,X            ;$03C38C |
return_03C38F:
    RTS                                     ;$03C38F |

CODE_03C390:
    PHB
    PHK                                     ;$03C391 |
    PLB                                     ;$03C392 |
    LDA.w SpriteDir_157C,X                  ;$03C393 |
    PHA                                     ;$03C396 |
    LDY.w SpriteTurnTimer_15AC,X            ;$03C397 |
    BEQ CODE_03C3A5                         ;$03C39A |
    CPY.b #$05                              ;$03C39C |
    BCC CODE_03C3A5                         ;$03C39E |
    EOR.b #$01                              ;$03C3A0 |
    STA.w SpriteDir_157C,X                  ;$03C3A2 |
CODE_03C3A5:
    JSR CODE_03C3DA                         ;$03C3A5 |
    PLA                                     ;$03C3A8 |
    STA.w SpriteDir_157C,X                  ;$03C3A9 |
    PLB                                     ;$03C3AC |
    RTL                                     ;$03C3AD |

CODE_03C3AE:
    JSL generic_spr_gfx_rt_2_0190B2         ;$03C3AE |
    RTS                                     ;$03C3B2 |

dry_bones_tile_disp_x_03C3B3:
    db $00,$08,$00,$00,$F8,$00,$00,$04
    db $00,$00,$FC,$00

dry_bones_gfx_prop_03C3BF:
    db $43,$43,$43,$03,$03,$03

dry_bones_tile_disp_y_03C3C5:
    db $F4,$F0,$00,$F4,$F1,$00,$F4,$F0
    db $00

dry_bones_tiles_03C3CE:
    db $00,$64,$66,$00,$64,$68,$82,$64
    db $E6

DATA_03C3D7:
    db $00,$00,$FF

CODE_03C3DA:
    LDA.b SpriteNumber_9E,X                 ;$03C3DA |
    CMP.b #!BonyBeetle_31                   ;$03C3DC |
    BEQ CODE_03C3AE                         ;$03C3DE |
    JSR get_draw_info_bnk_3_03B760          ;$03C3E0 |
    LDA.w SpriteTurnTimer_15AC,X            ;$03C3E3 |
    STA $05                                 ;$03C3E6 |
    LDA.w SpriteDir_157C,X                  ;$03C3E8 |
    ASL                                     ;$03C3EB |
    ADC.w SpriteDir_157C,X                  ;$03C3EC |
    STA $02                                 ;$03C3EF |
    PHX                                     ;$03C3F1 |
    LDA.w SpriteAnimation_1602,X            ;$03C3F2 |
    PHA                                     ;$03C3F5 |
    ASL                                     ;$03C3F6 |
    ADC.w SpriteAnimation_1602,X            ;$03C3F7 |
    STA $03                                 ;$03C3FA |
    PLX                                     ;$03C3FC |
    LDA.w DATA_03C3D7,X                     ;$03C3FD |
    STA $04                                 ;$03C400 |
    LDX.b #$02                              ;$03C402 |
CODE_03C404:
    PHX
    TXA                                     ;$03C405 |
    CLC                                     ;$03C406 |
    ADC $02                                 ;$03C407 |
    TAX                                     ;$03C409 |
    PHX                                     ;$03C40A |
    LDA $05                                 ;$03C40B |
    BEQ CODE_03C414                         ;$03C40D |
    TXA                                     ;$03C40F |
    CLC                                     ;$03C410 |
    ADC.b #$06                              ;$03C411 |
    TAX                                     ;$03C413 |
CODE_03C414:
    LDA $00                                 ;$03C414 |
    CLC                                     ;$03C416 |
    ADC.w dry_bones_tile_disp_x_03C3B3,X    ;$03C417 |
    STA.w $0300,Y                           ;$03C41A |
    PLX                                     ;$03C41D |
    LDA.w dry_bones_gfx_prop_03C3BF,X       ;$03C41E |
    ORA.b SpriteYXPPCCCT_64                 ;$03C421 |
    STA.w $0303,Y                           ;$03C423 |
    PLA                                     ;$03C426 |
    PHA                                     ;$03C427 |
    CLC                                     ;$03C428 |
    ADC $03                                 ;$03C429 |
    TAX                                     ;$03C42B |
    LDA $01                                 ;$03C42C |
    CLC                                     ;$03C42E |
    ADC.w dry_bones_tile_disp_y_03C3C5,X    ;$03C42F |
    STA.w $0301,Y                           ;$03C432 |
    LDA.w dry_bones_tiles_03C3CE,X          ;$03C435 |
    STA.w $0302,Y                           ;$03C438 |
    PLX                                     ;$03C43B |
    INY                                     ;$03C43C |
    INY                                     ;$03C43D |
    INY                                     ;$03C43E |
    INY                                     ;$03C43F |
    DEX                                     ;$03C440 |
    CPX $04                                 ;$03C441 |
    BNE CODE_03C404                         ;$03C443 |
    PLX                                     ;$03C445 |
    LDY.b #$02                              ;$03C446 |
    TYA                                     ;$03C448 |
    JSL finish_OAM_write_01B7B3             ;$03C449 |
    RTS                                     ;$03C44D |

CODE_03C44E:
    LDA.w SpriteOffscreenX_15A0,X           ;$03C44E |
    ORA.w SpriteOffscreenVert_186C,X        ;$03C451 |
    BNE return_03C460                       ;$03C454 |
    LDY.b #$07                              ;$03C456 |
CODE_03C458:
    LDA.w ExtSprNumber_170B,Y               ;$03C458 |
    BEQ CODE_03C461                         ;$03C45B |
    DEY                                     ;$03C45D |
    BPL CODE_03C458                         ;$03C45E |
return_03C460:
    RTL                                     ;$03C460 |

CODE_03C461:
    LDA.b #$06                              ;$03C461 |
    STA.w ExtSprNumber_170B,Y               ;$03C463 |
    LDA.b SpriteYPosLow_D8,X                ;$03C466 |
    SEC                                     ;$03C468 |
    SBC.b #$10                              ;$03C469 |
    STA.w ExtSprYPosLow_1715,Y              ;$03C46B |
    LDA.w SpriteYPosHigh_14D4,X             ;$03C46E |
    SBC.b #$00                              ;$03C471 |
    STA.w ExtSprYPosHigh_1729,Y             ;$03C473 |
    LDA.b SpriteXPosLow_E4,X                ;$03C476 |
    STA.w ExtSprXPosLow_171F,Y              ;$03C478 |
    LDA.w SpriteXPosHigh_14E0,X             ;$03C47B |
    STA.w ExtSprXPosHigh_1733,Y             ;$03C47E |
    LDA.w SpriteDir_157C,X                  ;$03C481 |
    LSR                                     ;$03C484 |
    LDA.b #$18                              ;$03C485 |
    BCC CODE_03C48B                         ;$03C487 |
    LDA.b #$E8                              ;$03C489 |
CODE_03C48B:
    STA.w ExtSprXSpeed_1747,Y               ;$03C48B |
    RTL                                     ;$03C48E |

DATA_03C48F:
    db $01,$FF

DATA_03C491:
    db $FF,$90

disco_ball_tiles_03C493:
    db $80,$82,$84,$86,$88,$8C,$C0,$C2
    db $C2

DATA_03C49C:
    db $31,$33,$35,$37,$31,$33,$35,$37
    db $39

CODE_03C4A5:
    LDY.w SpriteOAMIndex_15EA,X             ;$03C4A5 |
    LDA.b #$78                              ;$03C4A8 |
    STA.w $0300,Y                           ;$03C4AA |
    LDA.b #$28                              ;$03C4AD |
    STA.w $0301,Y                           ;$03C4AF |
    PHX                                     ;$03C4B2 |
    LDA.b SpritePhase_C2,X                  ;$03C4B3 |
    LDX.b #$08                              ;$03C4B5 |
    AND.b #$01                              ;$03C4B7 |
    BEQ CODE_03C4C1                         ;$03C4B9 |
    LDA.b Frame_13                          ;$03C4BB |
    LSR                                     ;$03C4BD |
    AND.b #$07                              ;$03C4BE |
    TAX                                     ;$03C4C0 |
CODE_03C4C1:
    LDA.w disco_ball_tiles_03C493,X         ;$03C4C1 |
    STA.w $0302,Y                           ;$03C4C4 |
    LDA.w DATA_03C49C,X                     ;$03C4C7 |
    STA.w $0303,Y                           ;$03C4CA |
    TYA                                     ;$03C4CD |
    LSR                                     ;$03C4CE |
    LSR                                     ;$03C4CF |
    TAY                                     ;$03C4D0 |
    LDA.b #$02                              ;$03C4D1 |
    STA.w OAMTileSize_0420+$40,Y            ;$03C4D3 | $0460,Y
    PLX                                     ;$03C4D6 |
    RTS                                     ;$03C4D7 |

DATA_03C4D8:
    db $10,$8C

DATA_03C4DA:
    db $42,$31

dark_room_with_light_03C4DC:
    LDA.w Sprite_1534,X                     ;$03C4DC |
    BNE CODE_03C500                         ;$03C4DF |
    LDY.b #$09                              ;$03C4E1 |
CODE_03C4E3:
    CPY.w CurrentSprite_15E9                ;$03C4E3 |
    BEQ CODE_03C4FA                         ;$03C4E6 |
    LDA.w SpriteStatus_14C8,Y               ;$03C4E8 |
    CMP.b #!StatusNormal_08                 ;$03C4EB |
    BNE CODE_03C4FA                         ;$03C4ED |
    LDA.w SpriteNumber_9E,Y                 ;$03C4EF |
    CMP.b #!Spotlight_C6                    ;$03C4F2 |
    BNE CODE_03C4FA                         ;$03C4F4 |
    STZ.w SpriteStatus_14C8,X               ;$03C4F6 |
return_03C4F9:
    RTS                                     ;$03C4F9 |

CODE_03C4FA:
    DEY                                     ;$03C4FA |
    BPL CODE_03C4E3                         ;$03C4FB |
    INC.w Sprite_1534,X                     ;$03C4FD |
CODE_03C500:
    JSR CODE_03C4A5                         ;$03C500 |
    LDA.b #$FF                              ;$03C503 |
    STA.b ColorSettings_40                  ;$03C505 |
    LDA.b #$20                              ;$03C507 |
    STA.b ColorAddition_44                  ;$03C509 |
    LDA.b #$20                              ;$03C50B |
    STA.b OBJCWWindow_43                    ;$03C50D |
    LDA.b #$80                              ;$03C50F |
    STA.w HDMAEnable_0D9F                   ;$03C511 |
    LDA.b SpritePhase_C2,X                  ;$03C514 |
    AND.b #$01                              ;$03C516 |
    TAY                                     ;$03C518 |
    LDA.w DATA_03C4D8,Y                     ;$03C519 |
    STA.w BackgroundColor_0701              ;$03C51C |
    LDA.w DATA_03C4DA,Y                     ;$03C51F |
    STA.w BackgroundColor_0701+1            ;$03C522 | $0702
    LDA.b SpriteLock_9D                     ;$03C525 |
    BNE return_03C4F9                       ;$03C527 |
    LDA.w LightSkipInit_1482                ;$03C529 |
    BNE CODE_03C54D                         ;$03C52C |
    LDA.b #$00                              ;$03C52E |
    STA.w LightBotWinOpenPos_1476           ;$03C530 |
    LDA.b #$90                              ;$03C533 |
    STA.w LightBotWinClosePos_1478          ;$03C535 |
    LDA.b #$78                              ;$03C538 |
    STA.w LightTopWinOpenPos_1472           ;$03C53A |
    LDA.b #$87                              ;$03C53D |
    STA.w LightTopWinClosePos_1474          ;$03C53F |
    LDA.b #$01                              ;$03C542 |
    STA.w LightExists_1486                  ;$03C544 |
    STZ.w LightMoveDir_1483                 ;$03C547 |
    INC.w LightSkipInit_1482                ;$03C54A |
CODE_03C54D:
    LDY.w LightMoveDir_1483                 ;$03C54D |
    LDA.w LightBotWinOpenPos_1476           ;$03C550 |
    CLC                                     ;$03C553 |
    ADC.w DATA_03C48F,Y                     ;$03C554 |
    STA.w LightBotWinOpenPos_1476           ;$03C557 |
    LDA.w LightBotWinClosePos_1478          ;$03C55A |
    CLC                                     ;$03C55D |
    ADC.w DATA_03C48F,Y                     ;$03C55E |
    STA.w LightBotWinClosePos_1478          ;$03C561 |
    CMP.w DATA_03C491,Y                     ;$03C564 |
    BNE CODE_03C572                         ;$03C567 |
    LDA.w LightMoveDir_1483                 ;$03C569 |
    INC A                                   ;$03C56C |
    AND.b #$01                              ;$03C56D |
    STA.w LightMoveDir_1483                 ;$03C56F |
CODE_03C572:
    LDA.b Frame_13                          ;$03C572 |
    AND.b #$03                              ;$03C574 |
    BNE return_03C4F9                       ;$03C576 |
    LDY.b #$00                              ;$03C578 |
    LDA.w LightTopWinOpenPos_1472           ;$03C57A |
    STA.w LightWinOpenCalc_147A             ;$03C57D |
    SEC                                     ;$03C580 |
    SBC.w LightBotWinOpenPos_1476           ;$03C581 |
    BCS CODE_03C58A                         ;$03C584 |
    INY                                     ;$03C586 |
    EOR.b #$FF                              ;$03C587 |
    INC A                                   ;$03C589 |
CODE_03C58A:
    STA.w LightLeftWidth_1480               ;$03C58A |
    STY.w LightLeftRelPos_1484              ;$03C58D |
    STZ.w LightWinOpenMove_147E             ;$03C590 |
    LDY.b #$00                              ;$03C593 |
    LDA.w LightTopWinClosePos_1474          ;$03C595 |
    STA.w LightWinCloseCalc_147C            ;$03C598 |
    SEC                                     ;$03C59B |
    SBC.w LightBotWinClosePos_1478          ;$03C59C |
    BCS CODE_03C5A5                         ;$03C59F |
    INY                                     ;$03C5A1 |
    EOR.b #$FF                              ;$03C5A2 |
    INC A                                   ;$03C5A4 |
CODE_03C5A5:
    STA.w LightRightWidth_1481              ;$03C5A5 |
    STY.w LightRightRelPos_1485             ;$03C5A8 |
    STZ.w LightWinCloseMove_147F            ;$03C5AB |
    LDA.b SpritePhase_C2,X                  ;$03C5AE |
    STA $0F                                 ;$03C5B0 |
    PHX                                     ;$03C5B2 |
    REP #$10                                ;$03C5B3 | XY->16
    LDX.w #$0000                            ;$03C5B5 |
CODE_03C5B8:
    CPX.w #$005F                            ;$03C5B8 |
    BCC CODE_03C607                         ;$03C5BB |
    LDA.w LightWinOpenMove_147E             ;$03C5BD |
    CLC                                     ;$03C5C0 |
    ADC.w LightLeftWidth_1480               ;$03C5C1 |
    STA.w LightWinOpenMove_147E             ;$03C5C4 |
    BCS CODE_03C5CD                         ;$03C5C7 |
    CMP.b #$CF                              ;$03C5C9 |
    BCC CODE_03C5E0                         ;$03C5CB |
CODE_03C5CD:
    SBC.b #$CF                              ;$03C5CD |
    STA.w LightWinOpenMove_147E             ;$03C5CF |
    INC.w LightWinOpenCalc_147A             ;$03C5D2 |
    LDA.w LightLeftRelPos_1484              ;$03C5D5 |
    BNE CODE_03C5E0                         ;$03C5D8 |
    DEC.w LightWinOpenCalc_147A             ;$03C5DA |
    DEC.w LightWinOpenCalc_147A             ;$03C5DD |
CODE_03C5E0:
    LDA.w LightWinCloseMove_147F            ;$03C5E0 |
    CLC                                     ;$03C5E3 |
    ADC.w LightRightWidth_1481              ;$03C5E4 |
    STA.w LightWinCloseMove_147F            ;$03C5E7 |
    BCS CODE_03C5F0                         ;$03C5EA |
    CMP.b #$CF                              ;$03C5EC |
    BCC CODE_03C603                         ;$03C5EE |
CODE_03C5F0:
    SBC.b #$CF                              ;$03C5F0 |
    STA.w LightWinCloseMove_147F            ;$03C5F2 |
    INC.w LightWinCloseCalc_147C            ;$03C5F5 |
    LDA.w LightRightRelPos_1485             ;$03C5F8 |
    BNE CODE_03C603                         ;$03C5FB |
    DEC.w LightWinCloseCalc_147C            ;$03C5FD |
    DEC.w LightWinCloseCalc_147C            ;$03C600 |
CODE_03C603:
    LDA $0F                                 ;$03C603 |
    BNE CODE_03C60F                         ;$03C605 |
CODE_03C607:
    LDA.b #$01                              ;$03C607 |
    STA.w WindowTable_04A0,X                ;$03C609 |
    DEC A                                   ;$03C60C |
    BRA CODE_03C618                         ;$03C60D |

CODE_03C60F:
    LDA.w LightWinOpenCalc_147A             ;$03C60F |
    STA.w WindowTable_04A0,X                ;$03C612 |
    LDA.w LightWinCloseCalc_147C            ;$03C615 |
CODE_03C618:
    STA.w WindowTable_04A0+1,X              ;$03C618 |
    INX                                     ;$03C61B |
    INX                                     ;$03C61C |
    CPX.w #$01C0                            ;$03C61D |
    BNE CODE_03C5B8                         ;$03C620 |
    SEP #$10                                ;$03C622 | XY->8
    PLX                                     ;$03C624 |
    RTS                                     ;$03C625 |

DATA_03C626:
    db $14,$28,$38,$20,$30,$4C,$40,$34
    db $2C,$1C,$08,$0C,$04,$0C,$1C,$24
    db $2C,$38,$40,$48,$50,$5C,$5C,$6C
    db $4C,$58,$24,$78,$64,$70,$78,$7C
    db $70,$68,$58,$4C,$40,$34,$24,$04
    db $18,$2C,$0C,$0C,$14,$18,$1C,$24
    db $2C,$28,$24,$30,$30,$34,$38,$3C
    db $44,$54,$48,$5C,$68,$40,$4C,$40
    db $3C,$40,$50,$54,$60,$54,$4C,$5C
    db $5C,$68,$74,$6C,$7C,$78,$68,$80
    db $18,$48,$2C,$1C

DATA_03C67A:
    db $1C,$0C,$08,$1C,$14,$08,$14,$24
    db $28,$2C,$30,$3C,$44,$4C,$44,$34
    db $40,$34,$24,$1C,$10,$0C,$18,$18
    db $2C,$28,$68,$28,$34,$34,$38,$40
    db $44,$44,$38,$3C,$44,$48,$4C,$5C
    db $5C,$54,$64,$74,$74,$88,$80,$94
    db $8C,$78,$6C,$64,$70,$7C,$8C,$98
    db $90,$98,$84,$84,$88,$78,$78,$6C
    db $5C,$50,$50,$48,$50,$5C,$64,$64
    db $74,$78,$74,$64,$60,$58,$54,$50
    db $50,$58,$30,$34

DATA_03C6CE:
    db $20,$30,$39,$47,$50,$60,$70,$7C
    db $7B,$80,$7D,$78,$6E,$60,$4F,$47
    db $41,$38,$30,$2A,$20,$10,$04,$00
    db $00,$08,$10,$20,$1A,$10,$0A,$06
    db $0F,$17,$16,$1C,$1F,$21,$10,$18
    db $20,$2C,$2E,$3B,$30,$30,$2D,$2A
    db $34,$36,$3A,$3F,$45,$4D,$5F,$54
    db $4E,$67,$70,$67,$70,$5C,$4E,$40
    db $48,$56,$57,$5F,$68,$72,$77,$6F
    db $66,$60,$67,$5C,$57,$4B,$4D,$54
    db $48,$43,$3D,$3C

DATA_03C722:
    db $18,$1E,$25,$22,$1A,$17,$20,$30
    db $41,$4F,$61,$70,$7F,$8C,$94,$92
    db $A0,$86,$93,$88,$88,$78,$66,$50
    db $40,$30,$22,$20,$2C,$30,$40,$4F
    db $59,$51,$3F,$39,$4C,$5F,$6A,$6F
    db $77,$7E,$6C,$60,$58,$48,$3D,$2F
    db $28,$38,$44,$30,$36,$27,$21,$2F
    db $39,$2A,$2F,$39,$40,$3F,$49,$50
    db $60,$59,$4C,$51,$48,$4F,$56,$67
    db $5B,$68,$75,$7D,$87,$8A,$7A,$6B
    db $70,$82,$73,$92

DATA_03C776:
    db $60,$B0,$40,$80

firework_sfx_1_03C77A:
    db !SFXFireworkWhistle1_26
    db !SFXNothing_00
    db !SFXFireworkWhistle1_26
    db !SFXFireworkWhistle2_28

firework_sfx_2_03C77E:
    db !SFXNothing_00
    db !SFXFireworkWhistle_2B
    db !SFXNothing_00
    db !SFXNothing_00

firework_sfx_3_03C782:
    db !SFXFireworkBang1_27
    db !SFXNothing_00
    db !SFXFireworkBang1_27
    db !SFXFireworkBang2_29

firework_sfx_4_03C786:
    db !SFXNothing_00
    db !SFXFireworkBang_2C
    db !SFXNothing_00
    db !SFXNothing_00

DATA_03C78A:
    db $00,$AA,$FF,$AA

DATA_03C78E:
    db $00,$7E,$27,$7E

DATA_03C792:
    db $C0,$C0,$FF,$C0

peach_fireworks_03C796:
    LDA.w SpriteSprContact_1564,X           ;$03C796 |
    BEQ .CODE_03C7A7                        ;$03C799 |
    DEC A                                   ;$03C79B |
    BNE +                                   ;$03C79C |\
    INC.w CutsceneID_13C6                   ;$03C79E ||
    LDA.b #$FF                              ;$03C7A1 ||
    STA.w EndLevelTimer_1493                ;$03C7A3 ||
+   RTS                                     ;$03C7A6 |/

.CODE_03C7A7:
    LDA.w SpriteSprContact_1564+9           ;$03C7A7 | NOTE: hardcoded slot 9
    AND.b #$03                              ;$03C7AA |
    TAY                                     ;$03C7AC |
    LDA.w DATA_03C78A,Y                     ;$03C7AD |
    STA.w BackgroundColor_0701              ;$03C7B0 |
    LDA.w DATA_03C78E,Y                     ;$03C7B3 |
    STA.w BackgroundColor_0701+1            ;$03C7B6 | $0702
    LDA.w SpriteDisableTimer_1FE2+9         ;$03C7B9 | NOTE: hardcoded slot 9
    BNE return_03C80F                       ;$03C7BC |
    LDA.w Sprite_1534,X                     ;$03C7BE |
    CMP.b #$04                              ;$03C7C1 |
    BEQ CODE_03C810                         ;$03C7C3 |
    LDY.b #$01                              ;$03C7C5 |
CODE_03C7C7:
    LDA.w SpriteStatus_14C8,Y               ;$03C7C7 |
    BEQ CODE_03C7D0                         ;$03C7CA |
    DEY                                     ;$03C7CC |
    BPL CODE_03C7C7                         ;$03C7CD |
    RTS                                     ;$03C7CF |

CODE_03C7D0:
    LDA.b #!StatusNormal_08                 ;$03C7D0 |
    STA.w SpriteStatus_14C8,Y               ;$03C7D2 |
    LDA.b #!Firework_7A                     ;$03C7D5 |
    STA.w SpriteNumber_9E,Y                 ;$03C7D7 |
    LDA.b #$00                              ;$03C7DA |
    STA.w SpriteXPosHigh_14E0,Y             ;$03C7DC |
    LDA.b #$A8                              ;$03C7DF |
    CLC                                     ;$03C7E1 |
    ADC.b Layer1YPos_1C                     ;$03C7E2 |
    STA.w SpriteYPosLow_D8,Y                ;$03C7E4 |
    LDA.b Layer1YPos_1C+1                   ;$03C7E7 |
    ADC.b #$00                              ;$03C7E9 |
    STA.w SpriteYPosHigh_14D4,Y             ;$03C7EB |
    PHX                                     ;$03C7EE |
    TYX                                     ;$03C7EF |
    JSL init_sprite_tables_07F7D2           ;$03C7F0 |
    PLX                                     ;$03C7F4 |
    PHX                                     ;$03C7F5 |
    LDA.w Sprite_1534,X                     ;$03C7F6 |
    AND.b #$03                              ;$03C7F9 |
    STA.w Sprite_1534,Y                     ;$03C7FB |
    TAX                                     ;$03C7FE |
    LDA.w DATA_03C792,X                     ;$03C7FF |
    STA.w SpriteDisableTimer_1FE2+9         ;$03C802 | NOTE: hardcoded slot 9
    LDA.w DATA_03C776,X                     ;$03C805 |
    STA.w SpriteXPosLow_E4,y                ;$03C808 |
    PLX                                     ;$03C80B |
    INC.w Sprite_1534,X                     ;$03C80C |
return_03C80F:
    RTS                                     ;$03C80F |

CODE_03C810:
    LDA.b #$70                              ;$03C810 |
    STA.w SpriteSprContact_1564,X           ;$03C812 |
    RTS                                     ;$03C815 |

firework_03C816:
    LDA.b SpritePhase_C2,X                  ;$03C816 |
    JSL execute_pointer_0086DF              ;$03C818 |

.FireworkPtrs:
    dw CODE_03C828                          ;$03C81C | 0 initial fire
    dw CODE_03C845                          ;$03C81E | 1 shooting up
    dw CODE_03C88D                          ;$03C820 | 2 exploding
    dw CODE_03C941                          ;$03C822 | 3 fading away

firework_speed_y_03C824:
    db $E4,$E6,$E4,$E2

CODE_03C828:
    LDY.w Sprite_1534,X                     ;$03C828 |
    LDA.w firework_speed_y_03C824,Y         ;$03C82B |
    STA.b SpriteYSpeed_AA,X                 ;$03C82E |
    LDA.b #!SFXYoshiStompsEnemy_25          ;$03C830 |
    STA.w SPCIO3_1DFC                       ;$03C832 |
    LDA.b #$10                              ;$03C835 |
    STA.w SpriteSprContact_1564,X           ;$03C837 |
    INC.b SpritePhase_C2,X                  ;$03C83A |
    RTS                                     ;$03C83C |

DATA_03C83D:
    db $14,$0C,$10,$15

DATA_03C841:
    db $08,$10,$0C,$05

CODE_03C845:
    LDA.w SpriteSprContact_1564,X           ;$03C845 |
    CMP.b #$01                              ;$03C848 |
    BNE CODE_03C85B                         ;$03C84A |
    LDY.w Sprite_1534,X                     ;$03C84C |
    LDA.w firework_sfx_1_03C77A,Y           ;$03C84F |
    STA.w SPCIO0_1DF9                       ;$03C852 |
    LDA.w firework_sfx_2_03C77E,Y           ;$03C855 |
    STA.w SPCIO3_1DFC                       ;$03C858 |
CODE_03C85B:
    JSL update_y_no_gravity_01801A          ;$03C85B |
    INC.b SpriteXSpeed_B6,X                 ;$03C85F |
    LDA.b SpriteXSpeed_B6,X                 ;$03C861 |
    AND.b #$03                              ;$03C863 |
    BNE CODE_03C869                         ;$03C865 |
    INC.b SpriteYSpeed_AA,X                 ;$03C867 |
CODE_03C869:
    LDA.b SpriteYSpeed_AA,X                 ;$03C869 |
    CMP.b #$FC                              ;$03C86B |
    BNE CODE_03C885                         ;$03C86D |
    INC.b SpritePhase_C2,X                  ;$03C86F |
    LDY.w Sprite_1534,X                     ;$03C871 |
    LDA.w DATA_03C83D,Y                     ;$03C874 |
    STA.w Sprite_151C,X                     ;$03C877 |
    LDA.w DATA_03C841,Y                     ;$03C87A |
    STA.w SpriteTurnTimer_15AC,X            ;$03C87D |
    LDA.b #$08                              ;$03C880 |
    STA.w SpriteSprContact_1564+9           ;$03C882 | NOTE: hardcoded slot 9
CODE_03C885:
    JSR CODE_03C96D                         ;$03C885 |
    RTS                                     ;$03C888 |

DATA_03C889:
    db $FF,$80,$C0,$FF

CODE_03C88D:
    LDA.w SpriteTurnTimer_15AC,X            ;$03C88D |
    DEC A                                   ;$03C890 |
    BNE CODE_03C8A2                         ;$03C891 |
    LDY.w Sprite_1534,X                     ;$03C893 |
    LDA.w firework_sfx_3_03C782,Y           ;$03C896 |
    STA.w SPCIO0_1DF9                       ;$03C899 |
    LDA.w firework_sfx_4_03C786,Y           ;$03C89C |
    STA.w SPCIO3_1DFC                       ;$03C89F |
CODE_03C8A2:
    JSR CODE_03C8B1                         ;$03C8A2 |
    LDA.b SpritePhase_C2,X                  ;$03C8A5 |
    CMP.b #$02                              ;$03C8A7 |
    BNE CODE_03C8AE                         ;$03C8A9 |
    JSR CODE_03C8B1                         ;$03C8AB |
CODE_03C8AE:
    JMP CODE_03C9E9                         ;$03C8AE |

CODE_03C8B1:
    LDY.w Sprite_1534,X                     ;$03C8B1 |
    LDA.w SpriteAnimationTimer_1570,X       ;$03C8B4 |
    CLC                                     ;$03C8B7 |
    ADC.w Sprite_151C,X                     ;$03C8B8 |
    STA.w SpriteAnimationTimer_1570,X       ;$03C8BB |
    BCS ADDR_03C8DB                         ;$03C8BE |
    CMP.w DATA_03C889,Y                     ;$03C8C0 |
    BCS CODE_03C8E0                         ;$03C8C3 |
    LDA.w Sprite_151C,X                     ;$03C8C5 |
    CMP.b #$02                              ;$03C8C8 |
    BCC CODE_03C8D4                         ;$03C8CA |
    SEC                                     ;$03C8CC |
    SBC.b #$01                              ;$03C8CD |
    STA.w Sprite_151C,X                     ;$03C8CF |
    BCS CODE_03C8E4                         ;$03C8D2 |
CODE_03C8D4:
    LDA.b #$01                              ;$03C8D4 |
    STA.w Sprite_151C,X                     ;$03C8D6 |
    BRA CODE_03C8E4                         ;$03C8D9 |

ADDR_03C8DB:
    LDA.b #$FF                              ;$03C8DB |
    STA.w SpriteAnimationTimer_1570,X       ;$03C8DD |
CODE_03C8E0:
    INC.b SpritePhase_C2,X                  ;$03C8E0 |
    STZ.b SpriteYSpeed_AA,X                 ;$03C8E2 |
CODE_03C8E4:
    LDA.w Sprite_151C,X                     ;$03C8E4 |
    AND.b #$FF                              ;$03C8E7 |
    TAY                                     ;$03C8E9 |
    LDA.w DATA_03C8F1,Y                     ;$03C8EA |
    STA.w SpriteAnimation_1602,X            ;$03C8ED |
    RTS                                     ;$03C8F0 |

DATA_03C8F1:
    db $06,$05,$04,$03,$03,$03,$03,$02
    db $02,$02,$02,$02,$02,$02,$01,$01
    db $01,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $03,$03,$03,$03,$03,$03,$03,$03
    db $03,$03,$02,$02,$02,$02,$02,$02
    db $02,$02,$02,$02,$02,$02,$02,$02
    db $02,$02,$02,$02,$02,$02,$02,$02

CODE_03C941:
    LDA.b Frame_13                          ;$03C941 |
    AND.b #$07                              ;$03C943 |
    BNE CODE_03C949                         ;$03C945 |
    INC.b SpriteYSpeed_AA,X                 ;$03C947 |
CODE_03C949:
    JSL update_y_no_gravity_01801A          ;$03C949 |
    LDA.b #$07                              ;$03C94D |
    LDY.b SpriteYSpeed_AA,X                 ;$03C94F |
    CPY.b #$08                              ;$03C951 |
    BNE CODE_03C958                         ;$03C953 |
    STZ.w SpriteStatus_14C8,X               ;$03C955 |
CODE_03C958:
    CPY.b #$03                              ;$03C958 |
    BCC CODE_03C962                         ;$03C95A |
    INC A                                   ;$03C95C |
    CPY.b #$05                              ;$03C95D |
    BCC CODE_03C962                         ;$03C95F |
    INC A                                   ;$03C961 |
CODE_03C962:
    STA.w SpriteAnimation_1602,X            ;$03C962 |
    JSR CODE_03C9E9                         ;$03C965 |
    RTS                                     ;$03C968 |

DATA_03C969:
    db $EC,$8E,$EC,$EC

CODE_03C96D:
    TXA                                     ;$03C96D |
    EOR.b Frame_13                          ;$03C96E |
    AND.b #$03                              ;$03C970 |
    BNE return_03C9B8                       ;$03C972 |
    JSR get_draw_info_bnk_3_03B760          ;$03C974 |
    LDY.b #$00                              ;$03C977 |
    LDA $00                                 ;$03C979 |
    STA.w $0300,Y                           ;$03C97B |
    STA.w $0304,Y                           ;$03C97E |
    LDA $01                                 ;$03C981 |
    STA.w $0301,Y                           ;$03C983 |
    PHX                                     ;$03C986 |
    LDA.w Sprite_1534,X                     ;$03C987 |
    TAX                                     ;$03C98A |
    LDA.b Frame_13                          ;$03C98B |
    LSR                                     ;$03C98D |
    LSR                                     ;$03C98E |
    AND.b #$02                              ;$03C98F |
    LSR                                     ;$03C991 |
    ADC.w DATA_03C969,X                     ;$03C992 |
    STA.w $0302,Y                           ;$03C995 |
    PLX                                     ;$03C998 |
    LDA.b Frame_13                          ;$03C999 |
    ASL                                     ;$03C99B |
    AND.b #$0E                              ;$03C99C |
    STA $02                                 ;$03C99E |
    LDA.b Frame_13                          ;$03C9A0 |
    ASL                                     ;$03C9A2 |
    ASL                                     ;$03C9A3 |
    ASL                                     ;$03C9A4 |
    ASL                                     ;$03C9A5 |
    AND.b #$40                              ;$03C9A6 |
    ORA $02                                 ;$03C9A8 |
    ORA.b #$31                              ;$03C9AA |
    STA.w $0303,Y                           ;$03C9AC |
    TYA                                     ;$03C9AF |
    LSR                                     ;$03C9B0 |
    LSR                                     ;$03C9B1 |
    TAY                                     ;$03C9B2 |
    LDA.b #$00                              ;$03C9B3 |
    STA.w OAMTileSize_0420+$40,Y            ;$03C9B5 | $0460,Y
return_03C9B8:
    RTS                                     ;$03C9B8 |

DATA_03C9B9:
    db $36,$35,$C7,$34,$34,$34,$34,$24
    db $03,$03,$36,$35,$C7,$34,$34,$24
    db $24,$24,$24,$03,$36,$35,$C7,$34
    db $34,$34,$24,$24,$03,$24,$36,$35
    db $C7,$34,$24,$24,$24,$24,$24,$03
DATA_03C9E1:
    db $00,$01,$01,$00,$00,$FF,$FF,$00

CODE_03C9E9:
    TXA                                     ;$03C9E9 |
    EOR.b Frame_13                          ;$03C9EA |
    STA $05                                 ;$03C9EC |
    LDA.w SpriteAnimationTimer_1570,X       ;$03C9EE |
    STA $06                                 ;$03C9F1 |
    LDA.w SpriteAnimation_1602,X            ;$03C9F3 |
    STA $07                                 ;$03C9F6 |
    LDA.b SpriteXPosLow_E4,X                ;$03C9F8 |
    STA $08                                 ;$03C9FA |
    LDA.b SpriteYPosLow_D8,X                ;$03C9FC |
    SEC                                     ;$03C9FE |
    SBC.b Layer1YPos_1C                     ;$03C9FF |
    STA $09                                 ;$03CA01 |
    LDA.w Sprite_1534,X                     ;$03CA03 |
    STA $0A                                 ;$03CA06 |
    PHX                                     ;$03CA08 |
    LDX.b #$3F                              ;$03CA09 |
    LDY.b #$00                              ;$03CA0B |
CODE_03CA0D:
    STX $04                                 ;$03CA0D |
    LDA $0A                                 ;$03CA0F |
    CMP.b #$03                              ;$03CA11 |
    LDA.w DATA_03C626,X                     ;$03CA13 |
    BCC CODE_03CA1B                         ;$03CA16 |
    LDA.w DATA_03C6CE,X                     ;$03CA18 |
CODE_03CA1B:
    SEC                                     ;$03CA1B |
    SBC.b #$40                              ;$03CA1C |
    STA $00                                 ;$03CA1E |
    PHY                                     ;$03CA20 |
    LDA $0A                                 ;$03CA21 |
    CMP.b #$03                              ;$03CA23 |
    LDA.w DATA_03C67A,X                     ;$03CA25 |
    BCC CODE_03CA2D                         ;$03CA28 |
    LDA.w DATA_03C722,X                     ;$03CA2A |
CODE_03CA2D:
    SEC                                     ;$03CA2D |
    SBC.b #$50                              ;$03CA2E |
    STA $01                                 ;$03CA30 |
    LDA $00                                 ;$03CA32 |
    BPL CODE_03CA39                         ;$03CA34 |
    EOR.b #$FF                              ;$03CA36 |
    INC A                                   ;$03CA38 |
CODE_03CA39:
    STA.w $4202                             ;$03CA39 |
    LDA $06                                 ;$03CA3C |
    STA.w $4203                             ;$03CA3E |
    NOP                                     ;$03CA41 |
    NOP                                     ;$03CA42 |
    NOP                                     ;$03CA43 |
    NOP                                     ;$03CA44 |
    LDA.w $4217                             ;$03CA45 |
    LDY $00                                 ;$03CA48 |
    BPL CODE_03CA4F                         ;$03CA4A |
    EOR.b #$FF                              ;$03CA4C |
    INC A                                   ;$03CA4E |
CODE_03CA4F:
    STA $02                                 ;$03CA4F |
    LDA $01                                 ;$03CA51 |
    BPL CODE_03CA58                         ;$03CA53 |
    EOR.b #$FF                              ;$03CA55 |
    INC A                                   ;$03CA57 |
CODE_03CA58:
    STA.w $4202                             ;$03CA58 |
    LDA $06                                 ;$03CA5B |
    STA.w $4203                             ;$03CA5D |
    NOP                                     ;$03CA60 |
    NOP                                     ;$03CA61 |
    NOP                                     ;$03CA62 |
    NOP                                     ;$03CA63 |
    LDA.w $4217                             ;$03CA64 |
    LDY $01                                 ;$03CA67 |
    BPL CODE_03CA6E                         ;$03CA69 |
    EOR.b #$FF                              ;$03CA6B |
    INC A                                   ;$03CA6D |
CODE_03CA6E:
    STA $03                                 ;$03CA6E |
    LDY.b #$00                              ;$03CA70 |
    LDA $07                                 ;$03CA72 |
    CMP.b #$06                              ;$03CA74 |
    BCC CODE_03CA82                         ;$03CA76 |
    LDA $05                                 ;$03CA78 |
    CLC                                     ;$03CA7A |
    ADC $04                                 ;$03CA7B |
    LSR                                     ;$03CA7D |
    LSR                                     ;$03CA7E |
    AND.b #$07                              ;$03CA7F |
    TAY                                     ;$03CA81 |
CODE_03CA82:
    LDA.w DATA_03C9E1,Y                     ;$03CA82 |
    PLY                                     ;$03CA85 |
    CLC                                     ;$03CA86 |
    ADC $02                                 ;$03CA87 |
    CLC                                     ;$03CA89 |
    ADC $08                                 ;$03CA8A |
    STA.w OAMMirror_0200,Y                  ;$03CA8C |
    LDA $03                                 ;$03CA8F |
    CLC                                     ;$03CA91 |
    ADC $09                                 ;$03CA92 |
    STA.w $0201,Y                           ;$03CA94 |
    PHX                                     ;$03CA97 |
    LDA $05                                 ;$03CA98 |
    AND.b #$03                              ;$03CA9A |
    STA $0F                                 ;$03CA9C |
    ASL                                     ;$03CA9E |
    ASL                                     ;$03CA9F |
    ASL                                     ;$03CAA0 |
    ADC $0F                                 ;$03CAA1 |
    ADC $0F                                 ;$03CAA3 |
    ADC $07                                 ;$03CAA5 |
    TAX                                     ;$03CAA7 |
    LDA.w DATA_03C9B9,X                     ;$03CAA8 |
    STA.w $0202,Y                           ;$03CAAB |
    PLX                                     ;$03CAAE |
    LDA $05                                 ;$03CAAF |
    LSR                                     ;$03CAB1 |
    NOP                                     ;$03CAB2 |
    NOP                                     ;$03CAB3 |
    PHX                                     ;$03CAB4 |
    LDX $0A                                 ;$03CAB5 |
    CPX.b #$03                              ;$03CAB7 |
    BEQ CODE_03CABD                         ;$03CAB9 |
    EOR $04                                 ;$03CABB |
CODE_03CABD:
    AND.b #$0E                              ;$03CABD |
    ORA.b #$31                              ;$03CABF |
    STA.w $0203,Y                           ;$03CAC1 |
    PLX                                     ;$03CAC4 |
    PHY                                     ;$03CAC5 |
    TYA                                     ;$03CAC6 |
    LSR                                     ;$03CAC7 |
    LSR                                     ;$03CAC8 |
    TAY                                     ;$03CAC9 |
    LDA.b #$00                              ;$03CACA |
    STA.w OAMTileSize_0420,Y                ;$03CACC |
    PLY                                     ;$03CACF |
    INY                                     ;$03CAD0 |
    INY                                     ;$03CAD1 |
    INY                                     ;$03CAD2 |
    INY                                     ;$03CAD3 |
    DEX                                     ;$03CAD4 |
    BMI CODE_03CADA                         ;$03CAD5 |
    JMP CODE_03CA0D                         ;$03CAD7 |

CODE_03CADA:
    LDX.b #$53                              ;$03CADA |
CODE_03CADC:
    STX $04                                 ;$03CADC |
    LDA $0A                                 ;$03CADE |
    CMP.b #$03                              ;$03CAE0 |
    LDA.w DATA_03C626,X                     ;$03CAE2 |
    BCC CODE_03CAEA                         ;$03CAE5 |
    LDA.w DATA_03C6CE,X                     ;$03CAE7 |
CODE_03CAEA:
    SEC                                     ;$03CAEA |
    SBC.b #$40                              ;$03CAEB |
    STA $00                                 ;$03CAED |
    LDA $0A                                 ;$03CAEF |
    CMP.b #$03                              ;$03CAF1 |
    LDA.w DATA_03C67A,X                     ;$03CAF3 |
    BCC CODE_03CAFB                         ;$03CAF6 |
    LDA.w DATA_03C722,X                     ;$03CAF8 |
CODE_03CAFB:
    SEC                                     ;$03CAFB |
    SBC.b #$50                              ;$03CAFC |
    STA $01                                 ;$03CAFE |
    PHY                                     ;$03CB00 |
    LDA $00                                 ;$03CB01 |
    BPL CODE_03CB08                         ;$03CB03 |
    EOR.b #$FF                              ;$03CB05 |
    INC A                                   ;$03CB07 |
CODE_03CB08:
    STA.w $4202                             ;$03CB08 |
    LDA $06                                 ;$03CB0B |
    STA.w $4203                             ;$03CB0D |
    NOP                                     ;$03CB10 |
    NOP                                     ;$03CB11 |
    NOP                                     ;$03CB12 |
    NOP                                     ;$03CB13 |
    LDA.w $4217                             ;$03CB14 |
    LDY $00                                 ;$03CB17 |
    BPL CODE_03CB1E                         ;$03CB19 |
    EOR.b #$FF                              ;$03CB1B |
    INC A                                   ;$03CB1D |
CODE_03CB1E:
    STA $02                                 ;$03CB1E |
    LDA $01                                 ;$03CB20 |
    BPL CODE_03CB27                         ;$03CB22 |
    EOR.b #$FF                              ;$03CB24 |
    INC A                                   ;$03CB26 |
CODE_03CB27:
    STA.w $4202                             ;$03CB27 |
    LDA $06                                 ;$03CB2A |
    STA.w $4203                             ;$03CB2C |
    NOP                                     ;$03CB2F |
    NOP                                     ;$03CB30 |
    NOP                                     ;$03CB31 |
    NOP                                     ;$03CB32 |
    LDA.w $4217                             ;$03CB33 |
    LDY $01                                 ;$03CB36 |
    BPL CODE_03CB3D                         ;$03CB38 |
    EOR.b #$FF                              ;$03CB3A |
    INC A                                   ;$03CB3C |
CODE_03CB3D:
    STA $03                                 ;$03CB3D |
    LDY.b #$00                              ;$03CB3F |
    LDA $07                                 ;$03CB41 |
    CMP.b #$06                              ;$03CB43 |
    BCC CODE_03CB51                         ;$03CB45 |
    LDA $05                                 ;$03CB47 |
    CLC                                     ;$03CB49 |
    ADC $04                                 ;$03CB4A |
    LSR                                     ;$03CB4C |
    LSR                                     ;$03CB4D |
    AND.b #$07                              ;$03CB4E |
    TAY                                     ;$03CB50 |
CODE_03CB51:
    LDA.w DATA_03C9E1,Y                     ;$03CB51 |
    PLY                                     ;$03CB54 |
    CLC                                     ;$03CB55 |
    ADC $02                                 ;$03CB56 |
    CLC                                     ;$03CB58 |
    ADC $08                                 ;$03CB59 |
    STA.w $0300,Y                           ;$03CB5B |
    LDA $03                                 ;$03CB5E |
    CLC                                     ;$03CB60 |
    ADC $09                                 ;$03CB61 |
    STA.w $0301,Y                           ;$03CB63 |
    PHX                                     ;$03CB66 |
    LDA $05                                 ;$03CB67 |
    AND.b #$03                              ;$03CB69 |
    STA $0F                                 ;$03CB6B |
    ASL                                     ;$03CB6D |
    ASL                                     ;$03CB6E |
    ASL                                     ;$03CB6F |
    ADC $0F                                 ;$03CB70 |
    ADC $0F                                 ;$03CB72 |
    ADC $07                                 ;$03CB74 |
    TAX                                     ;$03CB76 |
    LDA.w DATA_03C9B9,X                     ;$03CB77 |
    STA.w $0302,Y                           ;$03CB7A |
    PLX                                     ;$03CB7D |
    LDA $05                                 ;$03CB7E |
    LSR                                     ;$03CB80 |
    NOP                                     ;$03CB81 |
    NOP                                     ;$03CB82 |
    PHX                                     ;$03CB83 |
    LDX $0A                                 ;$03CB84 |
    CPX.b #$03                              ;$03CB86 |
    BEQ CODE_03CB8C                         ;$03CB88 |
    EOR $04                                 ;$03CB8A |
CODE_03CB8C:
    AND.b #$0E                              ;$03CB8C |
    ORA.b #$31                              ;$03CB8E |
    STA.w $0303,Y                           ;$03CB90 |
    PLX                                     ;$03CB93 |
    PHY                                     ;$03CB94 |
    TYA                                     ;$03CB95 |
    LSR                                     ;$03CB96 |
    LSR                                     ;$03CB97 |
    TAY                                     ;$03CB98 |
    LDA.b #$00                              ;$03CB99 |
    STA.w OAMTileSize_0420+$40,Y            ;$03CB9B | $0460,Y
    PLY                                     ;$03CB9E |
    INY                                     ;$03CB9F |
    INY                                     ;$03CBA0 |
    INY                                     ;$03CBA1 |
    INY                                     ;$03CBA2 |
    DEX                                     ;$03CBA3 |
    CPX.b #$3F                              ;$03CBA4 |
    BEQ CODE_03CBAB                         ;$03CBA6 |
    JMP CODE_03CADC                         ;$03CBA8 |

CODE_03CBAB:
    PLX
    RTS                                     ;$03CBAC |

chuck_spr_gen_disp_x_03CBAD:
    db $14,$EC

chuck_spr_gen_speed_hi_03CBAF:
    db $00,$FF

chuck_spr_gen_speed_lo_03CBB1:
    db $18,$E8

CODE_03CBB3:
    JSL find_free_spr_slot_02A9E4           ;$03CBB3 |
    BMI return_03CC08                       ;$03CBB7 |
    LDA.b #!Football_1B                     ;$03CBB9 |
    STA.w SpriteNumber_9E,Y                 ;$03CBBB |
    PHX                                     ;$03CBBE |
    TYX                                     ;$03CBBF |
    JSL init_sprite_tables_07F7D2           ;$03CBC0 |
    PLX                                     ;$03CBC4 |
    LDA.b #!StatusNormal_08                 ;$03CBC5 |
    STA.w SpriteStatus_14C8,Y               ;$03CBC7 |
    LDA.b SpriteYPosLow_D8,X                ;$03CBCA |
    STA.w SpriteYPosLow_D8,Y                ;$03CBCC |
    LDA.w SpriteYPosHigh_14D4,X             ;$03CBCF |
    STA.w SpriteYPosHigh_14D4,Y             ;$03CBD2 |
    LDA.b SpriteXPosLow_E4,X                ;$03CBD5 |
    STA $01                                 ;$03CBD7 |
    LDA.w SpriteXPosHigh_14E0,X             ;$03CBD9 |
    STA $00                                 ;$03CBDC |
    PHX                                     ;$03CBDE |
    LDA.w SpriteDir_157C,X                  ;$03CBDF |
    TAX                                     ;$03CBE2 |
    LDA $01                                 ;$03CBE3 |
    CLC                                     ;$03CBE5 |
    ADC.l chuck_spr_gen_disp_x_03CBAD,X     ;$03CBE6 |
    STA.w SpriteXPosLow_E4,y                ;$03CBEA |
    LDA $00                                 ;$03CBED |
    ADC.l chuck_spr_gen_speed_hi_03CBAF,X   ;$03CBEF |
    STA.w SpriteXPosHigh_14E0,Y             ;$03CBF3 |
    LDA.l chuck_spr_gen_speed_lo_03CBB1,X   ;$03CBF6 |
    STA.w SpriteXSpeed_B6,Y                 ;$03CBFA |
    LDA.b #$E0                              ;$03CBFD |
    STA.w SpriteYSpeed_AA,Y                 ;$03CBFF |
    LDA.b #$10                              ;$03CC02 |
    STA.w SpriteStun_1540,Y                 ;$03CC04 |
    PLX                                     ;$03CC07 |
return_03CC08:
    RTL                                     ;$03CC08 |

CODE_03CC09:
    PHB
    PHK                                     ;$03CC0A |
    PLB                                     ;$03CC0B |
    STZ.w dscccccc_1662,X                   ;$03CC0C |
    JSR CODE_03CC14                         ;$03CC0F |
    PLB                                     ;$03CC12 |
    RTL                                     ;$03CC13 |

CODE_03CC14:
    JSR CODE_03D484                         ;$03CC14 |
    LDA.w SpriteStatus_14C8,X               ;$03CC17 |
    CMP.b #!StatusNormal_08                 ;$03CC1A |
    BNE return_03CC37                       ;$03CC1C |
    LDA.b SpriteLock_9D                     ;$03CC1E |
    BNE return_03CC37                       ;$03CC20 |
    LDA.w Sprite_151C,X                     ;$03CC22 |
    JSL execute_pointer_0086DF              ;$03CC25 |

.PipeKoopaPtrs:
    dw CODE_03CC8A                          ;$03CC29 | 0 in pipe
    dw CODE_03CD21                          ;$03CC2B | 1 rising
    dw CODE_03CDC7                          ;$03CC2D | 2 out of pipe
    dw CODE_03CDEF                          ;$03CC2F | 3 descending
    dw CODE_03CE0E                          ;$03CC31 | 4 hit
    dw CODE_03CE5A                          ;$03CC33 | 5 falling
    dw pipe_koopa_sinking_03CE89            ;$03CC35 | 6 sinking in lava

return_03CC37:
    RTS                                     ;$03CC37 |

DATA_03CC38:
    db $18,$38,$58,$78,$98,$B8,$D8,$78
DATA_03CC40:
    db $40,$50,$50,$40,$30,$40,$50,$40
DATA_03CC48:
    db $50,$4A,$50,$4A,$4A,$40,$4A,$48
    db $4A

DATA_03CC51:
    db $02,$04,$06,$08,$0B,$0C,$0E,$10
    db $13

DATA_03CC5A:
    db $00,$01,$02,$03,$04,$05,$06,$00
    db $01,$02,$03,$04,$05,$06,$00,$01
    db $02,$03,$04,$05,$06,$00,$01,$02
    db $03,$04,$05,$06,$00,$01,$02,$03
    db $04,$05,$06,$00,$01,$02,$03,$04
    db $05,$06,$00,$01,$02,$03,$04,$05

CODE_03CC8A:
    LDA.w SpriteStun_1540,X                 ;$03CC8A |
    BNE return_03CCDF                       ;$03CC8D |
    LDA.w SpriteAnimationTimer_1570,X       ;$03CC8F |
    BNE CODE_03CC9D                         ;$03CC92 |
    JSL get_RNG_01ACF7                      ;$03CC94 |
    AND.b #$0F                              ;$03CC98 |
    STA.w Sprite_160E,X                     ;$03CC9A |
CODE_03CC9D:
    LDA.w Sprite_160E,X                     ;$03CC9D |
    ORA.w SpriteAnimationTimer_1570,X       ;$03CCA0 |
    TAY                                     ;$03CCA3 |
    LDA.w DATA_03CC5A,Y                     ;$03CCA4 |
    TAY                                     ;$03CCA7 |
    LDA.w DATA_03CC38,Y                     ;$03CCA8 |
    STA.b SpriteXPosLow_E4,X                ;$03CCAB |
    LDA.b SpritePhase_C2,X                  ;$03CCAD |
    CMP.b #$06                              ;$03CCAF |
    LDA.w DATA_03CC40,Y                     ;$03CCB1 |
    BCC CODE_03CCB8                         ;$03CCB4 |
    LDA.b #$50                              ;$03CCB6 |
CODE_03CCB8:
    STA.b SpriteYPosLow_D8,X                ;$03CCB8 |
    LDA.b #$08                              ;$03CCBA |
    LDY.w SpriteAnimationTimer_1570,X       ;$03CCBC |
    BNE CODE_03CCCC                         ;$03CCBF |
    JSR CODE_03CCE2                         ;$03CCC1 |
    JSL get_RNG_01ACF7                      ;$03CCC4 |
    LSR                                     ;$03CCC8 |
    LSR                                     ;$03CCC9 |
    AND.b #$07                              ;$03CCCA |
CODE_03CCCC:
    STA.w Sprite_1528,X                     ;$03CCCC |
    TAY                                     ;$03CCCF |
    LDA.w DATA_03CC48,Y                     ;$03CCD0 |
    STA.w SpriteStun_1540,X                 ;$03CCD3 |
    INC.w Sprite_151C,X                     ;$03CCD6 |
    LDA.w DATA_03CC51,Y                     ;$03CCD9 |
    STA.w SpriteAnimation_1602,X            ;$03CCDC |
return_03CCDF:
    RTS                                     ;$03CCDF |

DATA_03CCE0:
    db $10,$20

CODE_03CCE2:
    LDY.b #$01                              ;$03CCE2 |
    JSR CODE_03CCE8                         ;$03CCE4 |
    DEY                                     ;$03CCE7 |
CODE_03CCE8:
    LDA.b #!StatusNormal_08                 ;$03CCE8 |
    STA.w SpriteStatus_14C8,Y               ;$03CCEA |
    LDA.b #!KoopaKid_29                     ;$03CCED |
    STA.w SpriteNumber_9E,Y                 ;$03CCEF |
    PHX                                     ;$03CCF2 |
    TYX                                     ;$03CCF3 |
    JSL init_sprite_tables_07F7D2           ;$03CCF4 |
    PLX                                     ;$03CCF8 |
    LDA.w DATA_03CCE0,Y                     ;$03CCF9 |
    STA.w SpriteAnimationTimer_1570,Y       ;$03CCFC |
    LDA.b SpritePhase_C2,X                  ;$03CCFF |
    STA.w SpritePhase_C2,y                  ;$03CD01 |
    LDA.w Sprite_160E,X                     ;$03CD04 |
    STA.w Sprite_160E,Y                     ;$03CD07 |
    LDA.b SpriteXPosLow_E4,X                ;$03CD0A |
    STA.w SpriteXPosLow_E4,y                ;$03CD0C |
    LDA.w SpriteXPosHigh_14E0,X             ;$03CD0F |
    STA.w SpriteXPosHigh_14E0,Y             ;$03CD12 |
    LDA.b SpriteYPosLow_D8,X                ;$03CD15 |
    STA.w SpriteYPosLow_D8,Y                ;$03CD17 |
    LDA.w SpriteYPosHigh_14D4,X             ;$03CD1A |
    STA.w SpriteYPosHigh_14D4,Y             ;$03CD1D |
    RTS                                     ;$03CD20 |

CODE_03CD21:
    LDA.w SpriteStun_1540,X                 ;$03CD21 |
    BNE CODE_03CD2E                         ;$03CD24 |
    LDA.b #$40                              ;$03CD26 |
    STA.w SpriteStun_1540,X                 ;$03CD28 |
    INC.w Sprite_151C,X                     ;$03CD2B |
CODE_03CD2E:
    LDA.b #$F8                              ;$03CD2E |
    STA.b SpriteYSpeed_AA,X                 ;$03CD30 |
    JSL update_y_no_gravity_01801A          ;$03CD32 |
    RTS                                     ;$03CD36 |

DATA_03CD37:
    db $02,$02,$02,$02,$03,$03,$03,$03
    db $03,$03,$03,$03,$02,$02,$02,$02
    db $04,$04,$04,$04,$05,$05,$04,$05
    db $05,$04,$05,$05,$04,$04,$04,$04
    db $06,$06,$06,$06,$07,$07,$07,$07
    db $07,$07,$07,$07,$06,$06,$06,$06
    db $08,$08,$08,$08,$08,$09,$09,$08
    db $08,$09,$09,$08,$08,$08,$08,$08
    db $0B,$0B,$0B,$0B,$0B,$0A,$0B,$0A
    db $0B,$0A,$0B,$0A,$0B,$0B,$0B,$0B
    db $0C,$0C,$0C,$0C,$0D,$0C,$0D,$0C
    db $0D,$0C,$0D,$0C,$0D,$0D,$0D,$0D
    db $0E,$0E,$0E,$0E,$0E,$0F,$0E,$0F
    db $0E,$0F,$0E,$0F,$0E,$0E,$0E,$0E
    db $10,$10,$10,$10,$11,$12,$11,$10
    db $11,$12,$11,$10,$11,$11,$11,$11
    db $13,$13,$13,$13,$13,$13,$13,$13
    db $13,$13,$13,$13,$13,$13,$13,$13

CODE_03CDC7:
    JSR CODE_03CEA7                         ;$03CDC7 |
    LDA.w SpriteStun_1540,X                 ;$03CDCA |
    BNE CODE_03CDDA                         ;$03CDCD |
CODE_03CDCF:
    LDA.b #$24                              ;$03CDCF |
    STA.w SpriteStun_1540,X                 ;$03CDD1 |
    LDA.b #$03                              ;$03CDD4 |
    STA.w Sprite_151C,X                     ;$03CDD6 |
    RTS                                     ;$03CDD9 |

CODE_03CDDA:
    LSR                                     ;$03CDDA |
    LSR                                     ;$03CDDB |
    STA $00                                 ;$03CDDC |
    LDA.w Sprite_1528,X                     ;$03CDDE |
    ASL                                     ;$03CDE1 |
    ASL                                     ;$03CDE2 |
    ASL                                     ;$03CDE3 |
    ASL                                     ;$03CDE4 |
    ORA $00                                 ;$03CDE5 |
    TAY                                     ;$03CDE7 |
    LDA.w DATA_03CD37,Y                     ;$03CDE8 |
    STA.w SpriteAnimation_1602,X            ;$03CDEB |
    RTS                                     ;$03CDEE |

CODE_03CDEF:
    LDA.w SpriteStun_1540,X                 ;$03CDEF |
    BNE CODE_03CE05                         ;$03CDF2 |
    LDA.w SpriteAnimationTimer_1570,X       ;$03CDF4 |
    BEQ CODE_03CDFD                         ;$03CDF7 |
    STZ.w SpriteStatus_14C8,X               ;$03CDF9 |
    RTS                                     ;$03CDFC |

CODE_03CDFD:
    STZ.w Sprite_151C,X                     ;$03CDFD |
    LDA.b #$30                              ;$03CE00 |
    STA.w SpriteStun_1540,X                 ;$03CE02 |
CODE_03CE05:
    LDA.b #$10                              ;$03CE05 |
    STA.b SpriteYSpeed_AA,X                 ;$03CE07 |
    JSL update_y_no_gravity_01801A          ;$03CE09 |
    RTS                                     ;$03CE0D |

CODE_03CE0E:
    LDA.w SpriteStun_1540,X                 ;$03CE0E |
    BNE CODE_03CE2A                         ;$03CE11 |
    INC.w Sprite_1534,X                     ;$03CE13 |
    LDA.w Sprite_1534,X                     ;$03CE16 |
    CMP.b #$03                              ;$03CE19 |
    BNE CODE_03CDCF                         ;$03CE1B |
    LDA.b #$05                              ;$03CE1D |
    STA.w Sprite_151C,X                     ;$03CE1F |
    STZ.b SpriteYSpeed_AA,X                 ;$03CE22 |
    LDA.b #!SFXLemmyWendyFall_23            ;$03CE24 |
    STA.w SPCIO0_1DF9                       ;$03CE26 |
    RTS                                     ;$03CE29 |

CODE_03CE2A:
    LDY.w SpriteAnimationTimer_1570,X       ;$03CE2A |
    BNE CODE_03CE42                         ;$03CE2D |
CODE_03CE2F:
    CMP.b #$24                              ;$03CE2F |
    BNE CODE_03CE38                         ;$03CE31 |
    LDY.b #!SFXCorrect_29                   ;$03CE33 |
    STY.w SPCIO3_1DFC                       ;$03CE35 |
CODE_03CE38:
    LDA.b Frame_14                          ;$03CE38 |
    LSR                                     ;$03CE3A |
    LSR                                     ;$03CE3B |
    AND.b #$01                              ;$03CE3C |
    STA.w SpriteAnimation_1602,X            ;$03CE3E |
    RTS                                     ;$03CE41 |

CODE_03CE42:
    CMP.b #$10                              ;$03CE42 |
    BNE CODE_03CE4B                         ;$03CE44 |
    LDY.b #!SFXWrong_2A                     ;$03CE46 |
    STY.w SPCIO3_1DFC                       ;$03CE48 |
CODE_03CE4B:
    LSR                                     ;$03CE4B |
    LSR                                     ;$03CE4C |
    LSR                                     ;$03CE4D |
    TAY                                     ;$03CE4E |
    LDA.w DATA_03CE56,Y                     ;$03CE4F |
    STA.w SpriteAnimation_1602,X            ;$03CE52 |
    RTS                                     ;$03CE55 |

DATA_03CE56:
    db $16,$16,$15,$14

CODE_03CE5A:
    JSL update_y_no_gravity_01801A          ;$03CE5A |
    LDA.b SpriteYSpeed_AA,X                 ;$03CE5E |
    CMP.b #$40                              ;$03CE60 |
    BPL CODE_03CE69                         ;$03CE62 |
    CLC                                     ;$03CE64 |
    ADC.b #$03                              ;$03CE65 |
    STA.b SpriteYSpeed_AA,X                 ;$03CE67 |
CODE_03CE69:
    LDA.w SpriteYPosHigh_14D4,X             ;$03CE69 |
    BEQ CODE_03CE87                         ;$03CE6C |
    LDA.b SpriteYPosLow_D8,X                ;$03CE6E |
    CMP.b #$85                              ;$03CE70 |
    BCC CODE_03CE87                         ;$03CE72 |
    LDA.b #$06                              ;$03CE74 |
    STA.w Sprite_151C,X                     ;$03CE76 |
    LDA.b #$80                              ;$03CE79 |
    STA.w SpriteStun_1540,X                 ;$03CE7B |
    LDA.b #!SFXLemmyWendyLava_20            ;$03CE7E |
    STA.w SPCIO3_1DFC                       ;$03CE80 |
    JSL try_spawn_5_lava_splashes_028528    ;$03CE83 |
CODE_03CE87:
    BRA CODE_03CE2F                         ;$03CE87 |

pipe_koopa_sinking_03CE89:
    LDA.w SpriteStun_1540,X                 ;$03CE89 |
    BNE +                                   ;$03CE8C |\
    STZ.w SpriteStatus_14C8,X               ;$03CE8E ||
    INC.w CutsceneID_13C6                   ;$03CE91 ||
    LDA.b #$FF                              ;$03CE94 ||
    STA.w EndLevelTimer_1493                ;$03CE96 ||
    LDA.b #!MusicBossClear_0B               ;$03CE99 ||
    STA.w SPCIO2_1DFB                       ;$03CE9B |/
+   LDA.b #$04                              ;$03CE9E |
    STA.b SpriteYSpeed_AA,X                 ;$03CEA0 |
    JSL update_y_no_gravity_01801A          ;$03CEA2 |
    RTS                                     ;$03CEA6 |

CODE_03CEA7:
    JSL mario_sprite_interact_01A7DC        ;$03CEA7 |
    BCC return_03CEF1                       ;$03CEAB |
    LDA.b PlayerYSpeed_7D                   ;$03CEAD |
    CMP.b #$10                              ;$03CEAF |
    BMI CODE_03CEED                         ;$03CEB1 |
    JSL display_contact_gfx_01AB99          ;$03CEB3 |
    LDA.b #$02                              ;$03CEB7 |
    JSL give_points_02ACE5                  ;$03CEB9 |
    JSL boost_mario_speed_01AA33            ;$03CEBD |
    LDA.b #!SFXSpinJumpSpiky_02             ;$03CEC1 |
    STA.w SPCIO0_1DF9                       ;$03CEC3 |
    LDA.w SpriteAnimationTimer_1570,X       ;$03CEC6 |
    BNE CODE_03CEDB                         ;$03CEC9 |
    LDA.b #!SFXEnemyHurt_28                 ;$03CECB |
    STA.w SPCIO3_1DFC                       ;$03CECD |
    LDA.w Sprite_1534,X                     ;$03CED0 |
    CMP.b #$02                              ;$03CED3 |
    BNE CODE_03CEDB                         ;$03CED5 |
    JSL kill_most_sprites_03A6C8            ;$03CED7 |
CODE_03CEDB:
    LDA.b #$04                              ;$03CEDB |
    STA.w Sprite_151C,X                     ;$03CEDD |
    LDA.b #$50                              ;$03CEE0 |
    LDY.w SpriteAnimationTimer_1570,X       ;$03CEE2 |
    BEQ CODE_03CEE9                         ;$03CEE5 |
    LDA.b #$1F                              ;$03CEE7 |
CODE_03CEE9:
    STA.w SpriteStun_1540,X                 ;$03CEE9 |
    RTS                                     ;$03CEEC |

CODE_03CEED:
    JSL hurt_mario_00F5B7                   ;$03CEED |
return_03CEF1:
    RTS                                     ;$03CEF1 |

DATA_03CEF2:
    db $F8,$08,$F8,$08,$00,$00,$F8,$08
    db $F8,$08,$00,$00,$F8,$00,$00,$00
    db $00,$00,$FB,$00,$FB,$03,$00,$00
    db $F8,$08,$00,$00,$08,$00,$F8,$08
    db $00,$00,$00,$00,$F8,$00,$00,$00
    db $00,$00,$F8,$00,$08,$00,$00,$00
    db $F8,$08,$00,$06,$00,$00,$F8,$08
    db $00,$02,$00,$00,$F8,$08,$00,$04
    db $00,$08,$F8,$08,$00,$00,$08,$00
    db $F8,$08,$00,$00,$00,$00,$F8,$08
    db $00,$00,$00,$00,$F8,$08,$00,$00
    db $08,$00,$F8,$08,$00,$00,$08,$00
    db $F8,$08,$00,$00,$00,$00,$F8,$08
    db $00,$00,$00,$00,$F8,$08,$00,$00
    db $00,$00,$F8,$08,$00,$00,$08,$00
    db $F8,$08,$00,$00,$00,$00,$F8,$08
    db $00,$00,$00,$00,$F8,$08,$00,$00
    db $00,$00

DATA_03CF7C:
    db $F8,$08,$F8,$08,$00,$00,$F8,$08
    db $F8,$08,$00,$00,$F8,$00,$08,$00
    db $00,$00,$FB,$00,$FB,$03,$00,$00
    db $F8,$08,$00,$00,$08,$00,$F8,$08
    db $00,$00,$00,$00,$F8,$00,$08,$00
    db $00,$00,$F8,$00,$08,$00,$00,$00
    db $F8,$08,$00,$06,$00,$08,$F8,$08
    db $00,$02,$00,$08,$F8,$08,$00,$04
    db $00,$08,$F8,$08,$00,$00,$08,$00
    db $F8,$08,$00,$00,$00,$00,$F8,$08
    db $00,$00,$00,$00,$F8,$08,$00,$00
    db $08,$00,$F8,$08,$00,$00,$08,$00
    db $F8,$08,$00,$00,$00,$00,$F8,$08
    db $00,$00,$00,$00,$F8,$08,$00,$00
    db $00,$00,$F8,$08,$00,$00,$08,$00
    db $F8,$08,$00,$00,$00,$00,$F8,$08
    db $00,$00,$00,$00,$F8,$08,$00,$00
    db $00,$00

DATA_03D006:
    db $04,$04,$14,$14,$00,$00,$04,$04
    db $14,$14,$00,$00,$00,$08,$F8,$00
    db $00,$00,$00,$08,$F8,$F8,$00,$00
    db $05,$05,$00,$F8,$F8,$00,$05,$05
    db $00,$00,$00,$00,$00,$08,$F8,$00
    db $00,$00,$00,$08,$00,$00,$00,$00
    db $05,$05,$00,$F8,$00,$00,$05,$05
    db $00,$F8,$00,$00,$05,$05,$00,$0F
    db $F8,$F8,$05,$05,$00,$F8,$F8,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$05,$05,$00,$F8
    db $F8,$00,$05,$05,$00,$F8,$F8,$00
    db $04,$04,$02,$00,$00,$00,$04,$04
    db $01,$00,$00,$00,$04,$04,$00,$00
    db $00,$00,$05,$05,$00,$F8,$F8,$00
    db $05,$05,$00,$00,$00,$00,$05,$05
    db $03,$00,$00,$00,$05,$05,$04,$00
    db $00,$00

DATA_03D090:
    db $04,$04,$14,$14,$00,$00,$04,$04
    db $14,$14,$00,$00,$00,$08,$00,$00
    db $00,$00,$00,$08,$F8,$F8,$00,$00
    db $05,$05,$00,$F8,$F8,$00,$05,$05
    db $00,$00,$00,$00,$00,$08,$00,$00
    db $00,$00,$00,$08,$08,$00,$00,$00
    db $05,$05,$00,$F8,$F8,$00,$05,$05
    db $00,$F8,$F8,$00,$05,$05,$00,$0F
    db $F8,$F8,$05,$05,$00,$F8,$F8,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$05,$05,$00,$F8
    db $F8,$00,$05,$05,$00,$F8,$F8,$00
    db $04,$04,$02,$00,$00,$00,$04,$04
    db $01,$00,$00,$00,$04,$04,$00,$00
    db $00,$00,$05,$05,$00,$F8,$F8,$00
    db $05,$05,$00,$00,$00,$00,$05,$05
    db $03,$00,$00,$00,$05,$05,$04,$00
    db $00,$00

DATA_03D11A:
    db $20,$20,$26,$26,$08,$00,$2E,$2E
    db $24,$24,$08,$00,$00,$28,$02,$00
    db $00,$00,$04,$28,$12,$12,$00,$00
    db $22,$22,$04,$12,$12,$00,$20,$20
    db $08,$00,$00,$00,$00,$28,$02,$00
    db $00,$00,$0A,$28,$13,$00,$00,$00
    db $20,$20,$0C,$02,$00,$00,$20,$20
    db $0C,$02,$00,$00,$22,$22,$06,$03
    db $12,$12,$20,$20,$06,$12,$12,$00
    db $2A,$2A,$00,$00,$00,$00,$2C,$2C
    db $00,$00,$00,$00,$20,$20,$06,$12
    db $12,$00,$20,$20,$06,$12,$12,$00
    db $22,$22,$08,$00,$00,$00,$20,$20
    db $08,$00,$00,$00,$2E,$2E,$08,$00
    db $00,$00,$4E,$4E,$60,$43,$43,$00
    db $4E,$4E,$64,$00,$00,$00,$62,$62
    db $64,$00,$00,$00,$62,$62,$64,$00
    db $00,$00

DATA_03D1A4:
    db $20,$20,$26,$26,$48,$00,$2E,$2E
    db $24,$24,$48,$00,$40,$28,$42,$00
    db $00,$00,$44,$28,$52,$52,$00,$00
    db $22,$22,$44,$52,$52,$00,$20,$20
    db $48,$00,$00,$00,$40,$28,$42,$00
    db $00,$00,$4A,$28,$53,$00,$00,$00
    db $20,$20,$4C,$1E,$1F,$00,$20,$20
    db $4C,$1F,$1E,$00,$22,$22,$44,$03
    db $52,$52,$20,$20,$44,$52,$52,$00
    db $2A,$2A,$00,$00,$00,$00,$2C,$2C
    db $00,$00,$00,$00,$20,$20,$46,$52
    db $52,$00,$20,$20,$46,$52,$52,$00
    db $22,$22,$48,$00,$00,$00,$20,$20
    db $48,$00,$00,$00,$2E,$2E,$48,$00
    db $00,$00,$4E,$4E,$66,$68,$68,$00
    db $4E,$4E,$6A,$00,$00,$00,$62,$62
    db $6A,$00,$00,$00,$62,$62,$6A,$00
    db $00,$00

lemmy_gfx_prop_03D22E:
    db $05,$45,$05,$45,$05,$00,$05,$45
    db $05,$45,$05,$00,$05,$05,$05,$00
    db $00,$00,$05,$05,$05,$45,$00,$00
    db $05,$45,$05,$05,$45,$00,$05,$45
    db $05,$00,$00,$00,$05,$05,$05,$00
    db $00,$00,$05,$05,$05,$00,$00,$00
    db $05,$45,$05,$05,$00,$00,$05,$45
    db $45,$45,$00,$00,$05,$45,$05,$05
    db $05,$45,$05,$45,$45,$05,$45,$00
    db $05,$45,$00,$00,$00,$00,$05,$45
    db $00,$00,$00,$00,$05,$45,$45,$05
    db $45,$00,$05,$45,$05,$05,$45,$00
    db $05,$45,$05,$00,$00,$00,$05,$45
    db $05,$00,$00,$00,$05,$45,$05,$00
    db $00,$00,$07,$47,$07,$07,$47,$00
    db $07,$47,$07,$00,$00,$00,$07,$47
    db $07,$00,$00,$00,$07,$47,$07,$00
    db $00,$00

wendy_gfx_prop_03D2B8:
    db $09,$49,$09,$49,$09,$00,$09,$49
    db $09,$49,$09,$00,$09,$09,$09,$00
    db $00,$00,$09,$09,$09,$49,$00,$00
    db $09,$49,$09,$09,$49,$00,$09,$49
    db $09,$00,$00,$00,$09,$09,$09,$00
    db $00,$00,$09,$09,$09,$00,$00,$00
    db $09,$49,$09,$09,$09,$00,$09,$49
    db $49,$49,$49,$00,$09,$49,$09,$09
    db $09,$49,$09,$49,$49,$09,$49,$00
    db $09,$49,$00,$00,$00,$00,$09,$49
    db $00,$00,$00,$00,$09,$49,$49,$09
    db $49,$00,$09,$49,$09,$09,$49,$00
    db $09,$49,$09,$00,$00,$00,$09,$49
    db $09,$00,$00,$00,$09,$49,$09,$00
    db $00,$00,$05,$45,$05,$05,$45,$00
    db $05,$45,$05,$00,$00,$00,$05,$45
    db $05,$00,$00,$00,$05,$45,$05,$00
    db $00,$00

DATA_03D342:
    db $02,$02,$02,$02,$02,$04,$02,$02
    db $02,$02,$02,$04,$02,$02,$00,$04
    db $04,$04,$02,$02,$00,$00,$04,$04
    db $02,$02,$02,$00,$00,$04,$02,$02
    db $02,$04,$04,$04,$02,$02,$00,$04
    db $04,$04,$02,$02,$00,$04,$04,$04
    db $02,$02,$02,$00,$04,$04,$02,$02
    db $02,$00,$04,$04,$02,$02,$02,$00
    db $00,$00,$02,$02,$02,$00,$00,$04
    db $02,$02,$04,$04,$04,$04,$02,$02
    db $04,$04,$04,$04,$02,$02,$02,$00
    db $00,$04,$02,$02,$02,$00,$00,$04
    db $02,$02,$02,$04,$04,$04,$02,$02
    db $02,$04,$04,$04,$02,$02,$02,$04
    db $04,$04,$02,$02,$02,$00,$00,$04
    db $02,$02,$02,$04,$04,$04,$02,$02
    db $02,$04,$04,$04,$02,$02,$02,$04
    db $04,$04

DATA_03D3CC:
    db $02,$02,$02,$02,$02,$04,$02,$02
    db $02,$02,$02,$04,$02,$02,$00,$04
    db $04,$04,$02,$02,$00,$00,$04,$04
    db $02,$02,$02,$00,$00,$04,$02,$02
    db $02,$04,$04,$04,$02,$02,$00,$04
    db $04,$04,$02,$02,$00,$04,$04,$04
    db $02,$02,$02,$00,$00,$04,$02,$02
    db $02,$00,$00,$04,$02,$02,$02,$00
    db $00,$00,$02,$02,$02,$00,$00,$04
    db $02,$02,$04,$04,$04,$04,$02,$02
    db $04,$04,$04,$04,$02,$02,$02,$00
    db $00,$04,$02,$02,$02,$00,$00,$04
    db $02,$02,$02,$04,$04,$04,$02,$02
    db $02,$04,$04,$04,$02,$02,$02,$04
    db $04,$04,$02,$02,$02,$00,$00,$04
    db $02,$02,$02,$04,$04,$04,$02,$02
    db $02,$04,$04,$04,$02,$02,$02,$04
    db $04,$04

DATA_03D456:
    db $04,$04,$02,$03,$04,$02,$02,$02
    db $03,$03,$05,$04,$01,$01,$04,$04
    db $02,$02,$02,$04,$02,$02,$02

DATA_03D46D:
    db $04,$04,$02,$03,$04,$02,$02,$02
    db $04,$04,$05,$04,$01,$01,$04,$04
    db $02,$02,$02,$04,$02,$02,$02

CODE_03D484:
    JSR get_draw_info_bnk_3_03B760          ;$03D484 |
    LDA.w SpriteAnimation_1602,X            ;$03D487 |
    ASL                                     ;$03D48A |
    ASL                                     ;$03D48B |
    ADC.w SpriteAnimation_1602,X            ;$03D48C |
    ADC.w SpriteAnimation_1602,X            ;$03D48F |
    STA $02                                 ;$03D492 |
    LDA.b SpritePhase_C2,X                  ;$03D494 |
    CMP.b #$06                              ;$03D496 |
    BEQ CODE_03D4DF                         ;$03D498 |
    PHX                                     ;$03D49A |
    LDA.w SpriteAnimation_1602,X            ;$03D49B |
    TAX                                     ;$03D49E |
    LDA.w DATA_03D456,X                     ;$03D49F |
    TAX                                     ;$03D4A2 |
CODE_03D4A3:
    PHX
    TXA                                     ;$03D4A4 |
    CLC                                     ;$03D4A5 |
    ADC $02                                 ;$03D4A6 |
    TAX                                     ;$03D4A8 |
    LDA $00                                 ;$03D4A9 |
    CLC                                     ;$03D4AB |
    ADC.w DATA_03CEF2,X                     ;$03D4AC |
    STA.w $0300,Y                           ;$03D4AF |
    LDA $01                                 ;$03D4B2 |
    CLC                                     ;$03D4B4 |
    ADC.w DATA_03D006,X                     ;$03D4B5 |
    STA.w $0301,Y                           ;$03D4B8 |
    LDA.w DATA_03D11A,X                     ;$03D4BB |
    STA.w $0302,Y                           ;$03D4BE |
    LDA.w lemmy_gfx_prop_03D22E,X           ;$03D4C1 |
    ORA.b #$10                              ;$03D4C4 |
    STA.w $0303,Y                           ;$03D4C6 |
    PHY                                     ;$03D4C9 |
    TYA                                     ;$03D4CA |
    LSR                                     ;$03D4CB |
    LSR                                     ;$03D4CC |
    TAY                                     ;$03D4CD |
    LDA.w DATA_03D342,X                     ;$03D4CE |
    STA.w OAMTileSize_0420+$40,Y            ;$03D4D1 | $0460,Y
    PLY                                     ;$03D4D4 |
    INY                                     ;$03D4D5 |
    INY                                     ;$03D4D6 |
    INY                                     ;$03D4D7 |
    INY                                     ;$03D4D8 |
    PLX                                     ;$03D4D9 |
    DEX                                     ;$03D4DA |
    BPL CODE_03D4A3                         ;$03D4DB |
CODE_03D4DD:
    PLX
    RTS                                     ;$03D4DE |

CODE_03D4DF:
    PHX
    LDA.w SpriteAnimation_1602,X            ;$03D4E0 |
    TAX                                     ;$03D4E3 |
    LDA.w DATA_03D46D,X                     ;$03D4E4 |
    TAX                                     ;$03D4E7 |
CODE_03D4E8:
    PHX
    TXA                                     ;$03D4E9 |
    CLC                                     ;$03D4EA |
    ADC $02                                 ;$03D4EB |
    TAX                                     ;$03D4ED |
    LDA $00                                 ;$03D4EE |
    CLC                                     ;$03D4F0 |
    ADC.w DATA_03CF7C,X                     ;$03D4F1 |
    STA.w $0300,Y                           ;$03D4F4 |
    LDA $01                                 ;$03D4F7 |
    CLC                                     ;$03D4F9 |
    ADC.w DATA_03D090,X                     ;$03D4FA |
    STA.w $0301,Y                           ;$03D4FD |
    LDA.w DATA_03D1A4,X                     ;$03D500 |
    STA.w $0302,Y                           ;$03D503 |
    LDA.w wendy_gfx_prop_03D2B8,X           ;$03D506 |
    ORA.b #$10                              ;$03D509 |
    STA.w $0303,Y                           ;$03D50B |
    PHY                                     ;$03D50E |
    TYA                                     ;$03D50F |
    LSR                                     ;$03D510 |
    LSR                                     ;$03D511 |
    TAY                                     ;$03D512 |
    LDA.w DATA_03D3CC,X                     ;$03D513 |
    STA.w OAMTileSize_0420+$40,Y            ;$03D516 | $0460,Y
    PLY                                     ;$03D519 |
    INY                                     ;$03D51A |
    INY                                     ;$03D51B |
    INY                                     ;$03D51C |
    INY                                     ;$03D51D |
    PLX                                     ;$03D51E |
    DEX                                     ;$03D51F |
    BPL CODE_03D4E8                         ;$03D520 |
    BRA CODE_03D4DD                         ;$03D522 |

DATA_03D524:
    db $18,$20

DATA_03D526:
    db $A1,$0E,$20,$20,$88,$0E,$28,$20
    db $AB,$0E,$30,$20,$99,$0E,$38,$20
    db $A8,$0E,$40,$20,$BF,$0E,$48,$20
    db $AC,$0E,$58,$20,$88,$0E,$60,$20
    db $8B,$0E,$68,$20,$AF,$0E,$70,$20
    db $8C,$0E,$78,$20,$9E,$0E,$80,$20
    db $AD,$0E,$88,$20,$AE,$0E,$90,$20
    db $AB,$0E,$98,$20,$8C,$0E,$A8,$20
    db $99,$0E,$B0,$20,$AC,$0E,$C0,$20
    db $A8,$0E,$C8,$20,$AF,$0E,$D0,$20
    db $8C,$0E,$D8,$20,$AB,$0E,$E0,$20
    db $BD,$0E,$18,$30,$A1,$0E,$20,$30
    db $88,$0E,$28,$30,$AB,$0E,$30,$30
    db $99,$0E,$38,$30,$A8,$0E,$40,$30
    db $BE,$0E,$48,$30,$AD,$0E,$50,$30
    db $98,$0E,$58,$30,$8C,$0E,$68,$30
    db $A0,$0E,$70,$30,$AB,$0E,$78,$30
    db $99,$0E,$80,$30,$9E,$0E,$88,$30
    db $8A,$0E,$90,$30,$8C,$0E,$98,$30
    db $AC,$0E,$A0,$30,$AC,$0E,$A8,$30
    db $BE,$0E,$B0,$30,$B0,$0E,$B8,$30
    db $A8,$0E,$C0,$30,$AC,$0E,$C8,$30
    db $98,$0E,$D0,$30,$99,$0E,$D8,$30
    db $BE,$0E,$18,$40,$88,$0E,$20,$40
    db $9E,$0E,$28,$40,$8B,$0E,$38,$40
    db $98,$0E,$40,$40,$99,$0E,$48,$40
    db $AC,$0E,$58,$40,$8D,$0E,$60,$40
    db $AB,$0E,$68,$40,$99,$0E,$70,$40
    db $8C,$0E,$78,$40,$9E,$0E,$80,$40
    db $8B,$0E,$88,$40,$AC,$0E,$98,$40
    db $88,$0E,$A0,$40,$AB,$0E,$A8,$40
    db $8C,$0E,$B8,$40,$8E,$0E,$C0,$40
    db $A8,$0E,$C8,$40,$99,$0E,$D0,$40
    db $9E,$0E,$D8,$40,$8E,$0E,$18,$50
    db $AD,$0E,$20,$50,$A8,$0E,$30,$50
    db $AD,$0E,$38,$50,$88,$0E,$40,$50
    db $9B,$0E,$48,$50,$8C,$0E,$58,$50
    db $88,$0E,$68,$50,$AF,$0E,$70,$50
    db $88,$0E,$78,$50,$8A,$0E,$80,$50
    db $88,$0E,$88,$50,$AD,$0E,$90,$50
    db $99,$0E,$98,$50,$A8,$0E,$A0,$50
    db $9E,$0E,$A8,$50,$BD,$0E

CODE_03D674:
    PHX
    REP #$30                                ;$03D675 | AXY->16
    LDX.w FinalMessageTimer_1921            ;$03D677 |
    BEQ CODE_03D6A8                         ;$03D67A |
    DEX                                     ;$03D67C |
    LDY.w #$0000                            ;$03D67D |
CODE_03D680:
    PHX
    TXA                                     ;$03D681 |
    ASL                                     ;$03D682 |
    ASL                                     ;$03D683 |
    TAX                                     ;$03D684 |
    LDA.w DATA_03D524,X                     ;$03D685 |
    STA.w OAMMirror_0200,Y                  ;$03D688 |
    LDA.w DATA_03D526,X                     ;$03D68B |
    STA.w $0202,Y                           ;$03D68E |
    PHY                                     ;$03D691 |
    TYA                                     ;$03D692 |
    LSR                                     ;$03D693 |
    LSR                                     ;$03D694 |
    TAY                                     ;$03D695 |
    SEP #$20                                ;$03D696 | A->8
    LDA.b #$00                              ;$03D698 |
    STA.w OAMTileSize_0420,Y                ;$03D69A |
    REP #$20                                ;$03D69D | A->16
    PLY                                     ;$03D69F |
    PLX                                     ;$03D6A0 |
    INY                                     ;$03D6A1 |
    INY                                     ;$03D6A2 |
    INY                                     ;$03D6A3 |
    INY                                     ;$03D6A4 |
    DEX                                     ;$03D6A5 |
    BPL CODE_03D680                         ;$03D6A6 |
CODE_03D6A8:
    SEP #$30                                ;$03D6A8 | AXY->8
    PLX                                     ;$03D6AA |
    RTS                                     ;$03D6AB |

DATA_03D6AC:
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF

DATA_03D700:
    db $B0,$A0,$90,$80,$70,$60,$50,$40
    db $30,$20,$10,$00

CODE_03D70C:
    PHX
    LDA.w Sprite_151C+4                     ;$03D70D | NOTE: hardcoded slot 4
    CLC                                     ;$03D710 |
    ADC.w Sprite_151C+5                     ;$03D711 | NOTE: hardcoded slot 5
    ADC.w Sprite_151C+6                     ;$03D714 | NOTE: hardcoded slot 6
    ADC.w Sprite_151C+7                     ;$03D717 | NOTE: hardcoded slot 7
    CMP.b #$02                              ;$03D71A |
    BCC CODE_03D757                         ;$03D71C |
break_bridge_03D71E:
    LDX.w ReznorBridgeCount_1B9F            ;$03D71E |
    CPX.b #$0C                              ;$03D721 |
    BCS CODE_03D757                         ;$03D723 |
    LDA.l DATA_03D700,X                     ;$03D725 |
    STA.b InteractionPtXPos_9A              ;$03D729 |
    STZ.b InteractionPtXPos_9A+1            ;$03D72B |
    LDA.b #$B0                              ;$03D72D |
    STA.b InteractionPtYPos_98              ;$03D72F |
    STZ.b InteractionPtYPos_98+1            ;$03D731 |
    LDA.w ReznorBridgeTimer_14A7            ;$03D733 |
    BEQ CODE_03D74A                         ;$03D736 |
    CMP.b #$3C                              ;$03D738 |
    BNE CODE_03D757                         ;$03D73A |
    JSR break_bridge_tile_03D77F            ;$03D73C |
    JSR CODE_03D759                         ;$03D73F |
    JSR break_bridge_tile_03D77F            ;$03D742 |
    INC.w ReznorBridgeCount_1B9F            ;$03D745 |
    BRA CODE_03D757                         ;$03D748 |

CODE_03D74A:
    JSR CODE_03D766                         ;$03D74A |
    LDA.b #$40                              ;$03D74D |
    STA.w ReznorBridgeTimer_14A7            ;$03D74F |
    LDA.b #!SFXShatterBlock_07              ;$03D752 |
    STA.w SPCIO3_1DFC                       ;$03D754 |
CODE_03D757:
    PLX
    RTL                                     ;$03D758 |

CODE_03D759:
    REP #$20                                ;$03D759 | A->16
    LDA.w #$0170                            ;$03D75B |
    SEC                                     ;$03D75E |
    SBC.b InteractionPtXPos_9A              ;$03D75F |
    STA.b InteractionPtXPos_9A              ;$03D761 |
    SEP #$20                                ;$03D763 | A->8
    RTS                                     ;$03D765 |

CODE_03D766:
    JSR CODE_03D76C                         ;$03D766 |
    JSR CODE_03D759                         ;$03D769 |
CODE_03D76C:
    REP #$20                                ;$03D76C | A->16
    LDA.b InteractionPtXPos_9A              ;$03D76E |
    SEC                                     ;$03D770 |
    SBC.b Layer1XPos_1A                     ;$03D771 |
    CMP.w #$0100                            ;$03D773 |
    SEP #$20                                ;$03D776 | A->8
    BCS return_03D77E                       ;$03D778 |
    JSL create_puff_of_smoke_028A44         ;$03D77A |
return_03D77E:
    RTS                                     ;$03D77E |

break_bridge_tile_03D77F:
    LDA.b InteractionPtXPos_9A              ;$03D77F |
    LSR                                     ;$03D781 |
    LSR                                     ;$03D782 |
    LSR                                     ;$03D783 |
    STA $01                                 ;$03D784 |
    LSR                                     ;$03D786 |
    ORA.b InteractionPtYPos_98              ;$03D787 |
    REP #$20                                ;$03D789 | A->16
    AND.w #$00FF                            ;$03D78B |
    LDX.b InteractionPtXPos_9A+1            ;$03D78E |
    BEQ +                                   ;$03D790 |\
    CLC                                     ;$03D792 ||
    ADC.w #$01B0                            ;$03D793 ||
    LDX.b #$04                              ;$03D796 |/
+   STX $00                                 ;$03D798 |
    REP #$10                                ;$03D79A | XY->16
    TAX                                     ;$03D79C |
    SEP #$20                                ;$03D79D | A->8
    LDA.b #!Map16LowAir_25                  ;$03D79F |
    STA.l Map16TilesLow_C800,X              ;$03D7A1 |
    LDA.b #!Map16HighAir_00                 ;$03D7A5 |
    STA.l Map16TilesHigh_7FC800,X           ;$03D7A7 |
    REP #$20                                ;$03D7AB | A->16
    LDA.l DynStripeImgSize_7F837B           ;$03D7AD |
    TAX                                     ;$03D7B1 |
    LDA.w #$C05A                            ;$03D7B2 |
    CLC                                     ;$03D7B5 |
    ADC $00                                 ;$03D7B6 |
    STA.l DynamicStripeImage_7F837D,X       ;$03D7B8 |
    ORA.w #$2000                            ;$03D7BC |
    STA.l DynamicStripeImage_7F837D+6,X     ;$03D7BF |
    LDA.w #$0240                            ;$03D7C3 |
    STA.l DynamicStripeImage_7F837D+2,X     ;$03D7C6 |
    STA.l DynamicStripeImage_7F837D+8,X     ;$03D7CA |
    LDA.w #$38FC                            ;$03D7CE |
    STA.l DynamicStripeImage_7F837D+4,X     ;$03D7D1 |
    STA.l DynamicStripeImage_7F837D+10,X    ;$03D7D5 |
    LDA.w #$00FF                            ;$03D7D9 |
    STA.l DynamicStripeImage_7F837D+12,X    ;$03D7DC |
    TXA                                     ;$03D7E0 |
    CLC                                     ;$03D7E1 |
    ADC.w #$000C                            ;$03D7E2 |
    STA.l DynStripeImgSize_7F837B           ;$03D7E5 |
    SEP #$30                                ;$03D7E9 | AXY->8
    RTS                                     ;$03D7EB |

iggy_platform_03D7EC:
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$15,$16,$17,$18,$17,$18
    db $17,$18,$17,$18,$19,$1A,$00,$00
    db $00,$00,$01,$02,$03,$04,$03,$04
    db $03,$04,$03,$04,$05,$12,$00,$00
    db $00,$00,$00,$07,$04,$03,$04,$03
    db $04,$03,$04,$03,$08,$00,$00,$00
    db $00,$00,$00,$09,$0A,$04,$03,$04
    db $03,$04,$03,$0B,$0C,$00,$00,$00
    db $00,$00,$00,$00,$0D,$0E,$04,$03
    db $04,$03,$0F,$10,$00,$00,$00,$00
    db $00,$00,$00,$00,$11,$02,$03,$04
    db $03,$04,$05,$12,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$07,$04,$03
    db $04,$03,$08,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$09,$0A,$04
    db $03,$0B,$0C,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$13,$03
    db $04,$14,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$13
    db $14,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
DATA_03D8EC:
    db $FF,$FF

DATA_03D8EE:
    db $FF,$FF,$FF,$FF,$24,$34,$25,$0B
    db $26,$36,$0E,$1B,$0C,$1C,$0D,$1D
    db $0E,$1E,$29,$39,$2A,$3A,$2B,$3B
    db $26,$38,$20,$30,$21,$31,$27,$37
    db $28,$38,$FF,$FF,$22,$32,$0E,$33
    db $0C,$1C,$0D,$1D,$0E,$3C,$2D,$3D
    db $FF,$FF,$07,$17,$0E,$23,$0E,$04
    db $0C,$1C,$0D,$1D,$0E,$09,$0E,$2C
    db $0A,$1A,$FF,$FF,$24,$34,$2B,$3B
    db $FF,$FF,$07,$17,$0E,$18,$0E,$19
    db $0A,$1A,$02,$12,$03,$13,$03,$08
    db $03,$05,$03,$05,$03,$14,$03,$15
    db $03,$05,$03,$05,$03,$08,$03,$06
    db $0F,$1F

CODE_03D958:
    REP #$10                                ;$03D958 | XY->16
    STZ.w $2115                             ;$03D95A |
    STZ.w $2116                             ;$03D95D |
    STZ.w $2117                             ;$03D960 |
    LDX.w #$4000                            ;$03D963 |
    LDA.b #$FF                              ;$03D966 |
CODE_03D968:
    STA.w $2118                             ;$03D968 |
    DEX                                     ;$03D96B |
    BNE CODE_03D968                         ;$03D96C |
    SEP #$10                                ;$03D96E | XY->8
    BIT.w IRQNMICommand_0D9B                ;$03D970 |
    BVS return_03D990                       ;$03D973 |
    PHB                                     ;$03D975 |
    PHK                                     ;$03D976 |
    PLB                                     ;$03D977 |
    LDA.b #$EC                              ;$03D978 |
    STA $05                                 ;$03D97A |
    LDA.b #$D7                              ;$03D97C |
    STA $06                                 ;$03D97E |
    LDA.b #$03                              ;$03D980 |
    STA $07                                 ;$03D982 |
    LDA.b #$10                              ;$03D984 |
    STA $00                                 ;$03D986 |
    LDA.b #$08                              ;$03D988 |
    STA $01                                 ;$03D98A |
    JSR CODE_03D991                         ;$03D98C |
    PLB                                     ;$03D98F |
return_03D990:
    RTL                                     ;$03D990 |

CODE_03D991:
    STZ.w $2115                             ;$03D991 |
    LDY.b #$00                              ;$03D994 |
CODE_03D996:
    STY $02                                 ;$03D996 |
    LDA.b #$00                              ;$03D998 |
CODE_03D99A:
    STA $03                                 ;$03D99A |
    LDA $00                                 ;$03D99C |
    STA.w $2116                             ;$03D99E |
    LDA $01                                 ;$03D9A1 |
    STA.w $2117                             ;$03D9A3 |
    LDY $02                                 ;$03D9A6 |
    LDA.b #$10                              ;$03D9A8 |
    STA $04                                 ;$03D9AA |
CODE_03D9AC:
    LDA [$05],Y                             ;$03D9AC |
    STA.w $0AF6,Y                           ;$03D9AE |
    ASL                                     ;$03D9B1 |
    ASL                                     ;$03D9B2 |
    ORA $03                                 ;$03D9B3 |
    TAX                                     ;$03D9B5 |
    LDA.l DATA_03D8EC,X                     ;$03D9B6 |
    STA.w $2118                             ;$03D9BA |
    LDA.l DATA_03D8EE,X                     ;$03D9BD |
    STA.w $2118                             ;$03D9C1 |
    INY                                     ;$03D9C4 |
    DEC $04                                 ;$03D9C5 |
    BNE CODE_03D9AC                         ;$03D9C7 |
    LDA $00                                 ;$03D9C9 |
    CLC                                     ;$03D9CB |
    ADC.b #$80                              ;$03D9CC |
    STA $00                                 ;$03D9CE |
    BCC CODE_03D9D4                         ;$03D9D0 |
    INC $01                                 ;$03D9D2 |
CODE_03D9D4:
    LDA $03                                 ;$03D9D4 |
    EOR.b #$01                              ;$03D9D6 |
    BNE CODE_03D99A                         ;$03D9D8 |
    TYA                                     ;$03D9DA |
    BNE CODE_03D996                         ;$03D9DB |
    RTS                                     ;$03D9DD |

DATA_03D9DE:
    db $FF,$00,$FF,$FF,$02,$04,$06,$FF
    db $08,$0A,$0C,$FF,$0E,$10,$12,$FF
    db $FF,$00,$FF,$FF,$02,$04,$06,$FF
    db $08,$0A,$0C,$FF,$0E,$14,$16,$FF
    db $FF,$00,$FF,$FF,$02,$04,$06,$FF
    db $08,$0A,$0C,$FF,$0E,$18,$1A,$FF
    db $46,$48,$4A,$FF,$4C,$4E,$50,$FF
    db $52,$54,$0C,$FF,$0E,$18,$1A,$FF
    db $FF,$FF,$FF,$FF,$B2,$B4,$06,$FF
    db $D2,$D4,$0C,$FF,$0E,$18,$1A,$FF
    db $FF,$1C,$FF,$FF,$1E,$20,$22,$FF
    db $24,$26,$28,$FF,$FF,$2A,$2C,$FF
    db $FF,$2E,$30,$FF,$32,$34,$35,$33
    db $36,$38,$39,$37,$42,$44,$45,$43
    db $FF,$2E,$30,$FF,$32,$34,$35,$33
    db $36,$38,$39,$37,$42,$44,$45,$43
    db $FF,$2E,$30,$FF,$32,$34,$35,$33
    db $36,$38,$39,$37,$3E,$40,$41,$3F
    db $5A,$FF,$FF,$FF,$5C,$5E,$06,$FF
    db $08,$0A,$0C,$FF,$0E,$10,$12,$FF
    db $5A,$FF,$FF,$FF,$5C,$5E,$06,$FF
    db $08,$0A,$0C,$FF,$0E,$14,$16,$FF
    db $5A,$FF,$FF,$FF,$5C,$5E,$06,$FF
    db $08,$0A,$0C,$FF,$0E,$18,$1A,$FF
    db $6C,$6E,$FF,$FF,$72,$74,$50,$FF
    db $52,$54,$0C,$FF,$0E,$18,$1A,$FF
    db $FF,$BE,$FF,$FF,$DC,$DE,$06,$FF
    db $D2,$D4,$0C,$FF,$0E,$18,$1A,$FF
    db $60,$62,$FF,$FF,$64,$66,$22,$FF
    db $24,$26,$28,$FF,$FF,$2A,$2C,$FF
    db $FF,$68,$69,$FF,$32,$6A,$6B,$33
    db $36,$38,$39,$37,$42,$44,$45,$43
    db $FF,$68,$69,$FF,$32,$6A,$6B,$33
    db $36,$38,$39,$37,$42,$44,$45,$43
    db $FF,$68,$69,$FF,$32,$6A,$6B,$33
    db $36,$38,$39,$37,$3E,$40,$41,$3F
    db $7A,$7C,$FF,$FF,$7E,$80,$82,$FF
    db $84,$86,$0C,$FF,$0E,$10,$12,$FF
    db $7A,$7C,$FF,$FF,$7E,$80,$06,$FF
    db $84,$86,$0C,$FF,$0E,$14,$16,$FF
    db $7A,$7C,$FF,$FF,$7E,$80,$06,$FF
    db $84,$86,$0C,$FF,$0E,$18,$1A,$FF
    db $A0,$A2,$A4,$FF,$A6,$A8,$AA,$FF
    db $52,$54,$0C,$FF,$0E,$18,$1A,$FF
    db $FF,$B8,$FF,$FF,$D6,$D8,$DA,$FF
    db $D2,$D4,$0C,$FF,$0E,$18,$1A,$FF
    db $88,$8A,$8C,$FF,$8E,$90,$92,$FF
    db $94,$96,$28,$FF,$FF,$2A,$2C,$FF
    db $98,$9A,$9B,$99,$9C,$9E,$9F,$9D
    db $36,$38,$39,$37,$42,$44,$45,$43
    db $98,$9A,$9B,$99,$9C,$9E,$9F,$9D
    db $36,$38,$39,$37,$42,$44,$45,$43
    db $98,$9A,$9B,$99,$9C,$9E,$9F,$9D
    db $36,$38,$39,$37,$3E,$40,$41,$3F
    db $FF,$FF,$FF,$FF,$FF,$CC,$FF,$FF
    db $C0,$C2,$C4,$FF,$E0,$E2,$E4,$FF
    db $FF,$FF,$FF,$FF,$FF,$CC,$FF,$FF
    db $C6,$C8,$CA,$FF,$E6,$E8,$EA,$FF
    db $FF,$FF,$FF,$FF,$FF,$CD,$FF,$FF
    db $C5,$C3,$C1,$FF,$E5,$E3,$E1,$FF
    db $FF,$90,$92,$94,$96,$FF,$FF,$FF
    db $FF,$B0,$B2,$B4,$B6,$38,$FF,$FF
    db $FF,$D0,$D2,$D4,$D6,$58,$5A,$FF
    db $FF,$F0,$F2,$F4,$F6,$78,$7A,$FF
    db $FF,$90,$92,$94,$96,$FF,$FF,$FF
    db $FF,$98,$9A,$9C,$B6,$38,$FF,$FF
    db $FF,$D0,$D2,$D4,$D6,$58,$5A,$FF
    db $FF,$F0,$F2,$F4,$F6,$78,$7A,$FF
    db $FF,$90,$92,$94,$96,$FF,$FF,$FF
    db $FF,$98,$BA,$BC,$B6,$38,$FF,$FF
    db $FF,$D8,$DA,$DC,$D6,$58,$5A,$FF
    db $FF,$F8,$FA,$FC,$F6,$78,$7A,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$90,$92,$94,$96,$FF,$FF
    db $FF,$FF,$98,$BA,$BC,$B6,$38,$FF
    db $FF,$FF,$D8,$DA,$DC,$D6,$58,$5A
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$90,$92,$94,$96,$FF,$FF
    db $FF,$FF,$98,$BA,$BC,$B6,$38,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$90,$92,$94,$96,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$90,$92,$94,$96,$FF,$FF,$FF
    db $FF,$98,$BA,$BC,$B6,$38,$FF,$FF
    db $FF,$D8,$DA,$DC,$D6,$58,$5A,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $04,$06,$08,$0A,$0B,$09,$07,$05
    db $24,$26,$28,$2A,$2C,$29,$27,$25
    db $FF,$84,$86,$88,$89,$87,$85,$FF
    db $FF,$A4,$A6,$A8,$A9,$A7,$A5,$FF
    db $04,$06,$08,$0A,$0B,$09,$07,$05
    db $24,$26,$28,$2D,$2B,$29,$27,$25
    db $FF,$84,$86,$88,$89,$87,$85,$FF
    db $FF,$A4,$A6,$0C,$0D,$A7,$A5,$FF
    db $80,$82,$83,$8A,$82,$83,$8C,$8E
    db $A0,$A2,$A3,$C4,$A2,$A3,$AC,$AE
    db $80,$8A,$8A,$8A,$8A,$8A,$8C,$8E
    db $A0,$60,$61,$C4,$60,$61,$AC,$AE
    db $80,$03,$01,$8A,$00,$02,$8C,$8E
    db $A0,$23,$21,$C4,$20,$22,$AC,$AE
    db $80,$00,$02,$8A,$03,$01,$AA,$8E
    db $A0,$20,$22,$C4,$23,$21,$AC,$AE
    db $C0,$C2,$C4,$C4,$C4,$CA,$CC,$CE
    db $E0,$E2,$E4,$E6,$E8,$EA,$EC,$EE
    db $40,$42,$44,$46,$48,$4A,$4C,$4E
    db $FF,$62,$64,$66,$68,$6A,$6C,$FF
    db $10,$12,$14,$16,$18,$1A,$1C,$1E
    db $10,$30,$32,$34,$36,$1A,$1C,$1E
koopa_pal_ptr_lo_03DD6E:
    db $BC,$A4,$98,$78,$6C

koopa_pal_ptr_hi_03DD73:
    db $B2,$B2,$B2,$B3,$B3

DATA_03DD78:
    db $0B,$0B,$0B,$21,$00

; Input:
; $C2 - Tilemap to load. 0 = Morton, 1 = Roy, 2 = Ludwig, 3 = Bowser, 4 = Reznor
init_mode7_bosses_03DD7D:
    PHX
    PHB                                     ;$03DD7E |
    PHK                                     ;$03DD7F |
    PLB                                     ;$03DD80 |
    LDY.b SpritePhase_C2,X                  ;$03DD81 |
    STY.w ActiveBoss_13FC                   ;$03DD83 |
    CPY.b #!BossReznor_04                   ;$03DD86 |
    BNE +                                   ;$03DD88 |\ skip if not Reznor
    JSR upload_reznor_wheel_to_VRAM_03DE8E  ;$03DD8A || Reznor:
    LDA.b #$48                              ;$03DD8D ||
    STA.b Mode7CenterY_2C                   ;$03DD8F ||
    LDA.b #$14                              ;$03DD91 ||
    STA.b Mode7XScale_38                    ;$03DD93 ||
    STA.b Mode7YScale_39                    ;$03DD95 |/
+   LDA.b #$FF                              ;$03DD97 |
    STA.b LevelScreens_5D                   ;$03DD99 |
    INC A                                   ;$03DD9B |
    STA.b LastScreenHoriz_5E                ;$03DD9C |
    LDY.w ActiveBoss_13FC                   ;$03DD9E |
    LDX.w DATA_03DD78,Y                     ;$03DDA1 |
    LDA.w koopa_pal_ptr_lo_03DD6E,Y         ;$03DDA4 |
    STA $00                                 ;$03DDA7 |
    LDA.w koopa_pal_ptr_hi_03DD73,Y         ;$03DDA9 |
    STA $01                                 ;$03DDAC |
    STZ $02                                 ;$03DDAE |
    LDY.b #$0B                              ;$03DDB0 | Y: loop counter
-   LDA [$00],Y                             ;$03DDB2 |\
    STA.w MainPalette_0703+4,Y              ;$03DDB4 || $0707,Y
    DEY                                     ;$03DDB7 ||
    BPL -                                   ;$03DDB8 |/
    LDA.b #$80                              ;$03DDBA |
    STA.w $2115                             ;$03DDBC |
    STZ.w $2116                             ;$03DDBF |
    STZ.w $2117                             ;$03DDC2 |
    TXY                                     ;$03DDC5 |
    BEQ .skip_reznor_03DDD7                 ;$03DDC6 |\ skip if Reznor
    JSL prepare_graphics_file_00BA28        ;$03DDC8 || decompress GFX file to RAM
    LDA.b #$80                              ;$03DDCC ||
    STA $03                                 ;$03DDCE || $03: loop counter
-   JSR .upload_GFX_tile_to_VRAM_03DDE5     ;$03DDD0 ||\ upload 0x80 tiles to VRAM
    DEC $03                                 ;$03DDD3 |||
    BNE -                                   ;$03DDD5 ||/
.skip_reznor_03DDD7
    LDX.b #$5F                              ;$03DDD7 | X: loop counter
-   LDA.b #$FF                              ;$03DDD9 |\
    STA.l Mode7BossTilemap_C680,X           ;$03DDDB || clear out Mode 7 tilemap
    DEX                                     ;$03DDDF ||
    BPL -                                   ;$03DDE0 |/
    PLB                                     ;$03DDE2 |
    PLX                                     ;$03DDE3 |
    RTL                                     ;$03DDE4 |

.upload_GFX_tile_to_VRAM_03DDE5:
    LDX.b #$00                              ;$03DDE5 |
    TXY                                     ;$03DDE7 |
    LDA.b #$08                              ;$03DDE8 | upload one 8x8 of the GFX file to VRAM:
    STA $05                                 ;$03DDEA | $05: outer loop counter
--  JSR .read_two_GFX_bitplanes_03DE39      ;$03DDEC |\ 
    PHY                                     ;$03DDEF ||
    TYA                                     ;$03DDF0 ||
    LSR                                     ;$03DDF1 ||
    CLC                                     ;$03DDF2 ||
    ADC.b #$0F                              ;$03DDF3 ||
    TAY                                     ;$03DDF5 ||
    JSR .read_GFX_bitplane_03DE3C           ;$03DDF6 ||
    LDY.b #$08                              ;$03DDF9 || Y: loop counter
-   LDA.w Mode7GfxBuffer_1BA3,X             ;$03DDFB ||\
    ASL                                     ;$03DDFE |||
    ROL                                     ;$03DDFF |||
    ROL                                     ;$03DE00 |||
    ROL                                     ;$03DE01 |||
    AND.b #$07                              ;$03DE02 |||
    STA.w Mode7GfxBuffer_1BA3,X             ;$03DE04 |||
    STA.w $2119                             ;$03DE07 |||
    INX                                     ;$03DE0A |||
    DEY                                     ;$03DE0B |||
    BNE -                                   ;$03DE0C ||/
    PLY                                     ;$03DE0E ||
    DEC $05                                 ;$03DE0F ||
    BNE --                                  ;$03DE11 |/
    LDA.b #$07                              ;$03DE13 | A: outer loop counter
--  TAX                                     ;$03DE15 |\ upload the "mirrored" 8x8 tile to VRAM 
    LDY.b #$08                              ;$03DE16 ||
    STY $05                                 ;$03DE18 || $05: loop counter
-   LDY.w Mode7GfxBuffer_1BA3,X             ;$03DE1A ||\
    STY.w $2119                             ;$03DE1D |||
    DEX                                     ;$03DE20 |||
    DEC $05                                 ;$03DE21 |||
    BNE -                                   ;$03DE23 ||/
    CLC                                     ;$03DE25 ||
    ADC.b #$08                              ;$03DE26 ||
    CMP.b #$40                              ;$03DE28 ||
    BCC --                                  ;$03DE2A |/
    REP #$20                                ;$03DE2C | A->16
    LDA $00                                 ;$03DE2E |
    CLC                                     ;$03DE30 |
    ADC.w #$0018                            ;$03DE31 |
    STA $00                                 ;$03DE34 |
    SEP #$20                                ;$03DE36 | A->8
    RTS                                     ;$03DE38 |

.read_two_GFX_bitplanes_03DE39:             ;        | subroutine to get two bits of each pixel's data in a row
    JSR .read_GFX_bitplane_03DE3C           ;$03DE39 | 
.read_GFX_bitplane_03DE3C:                  ;        | subroutine to get one bit of each pixel's data in a row, for 3bpp->8bpp conversion
    PHX                                     ;$03DE3C |
    LDA [$00],Y                             ;$03DE3D |
    PHY                                     ;$03DE3F |
    LDY.b #$08                              ;$03DE40 |
-   ASL                                     ;$03DE42 |\
    ROR.w Mode7GfxBuffer_1BA3,X             ;$03DE43 || get one bit for each pixel
    INX                                     ;$03DE46 ||
    DEY                                     ;$03DE47 ||
    BNE -                                   ;$03DE48 |/
    PLY                                     ;$03DE4A |
    INY                                     ;$03DE4B |
    PLX                                     ;$03DE4C |
    RTS                                     ;$03DE4D |

reznor_wheel_tiles_03DE4E:                  ;$03DE4E | Mode 7 tilemap for Reznor's wheel
    db $40,$41,$42,$43,$44,$45,$46,$47
    db $50,$51,$52,$53,$54,$55,$56,$57
    db $60,$61,$62,$63,$64,$65,$66,$67
    db $70,$71,$72,$73,$74,$75,$76,$77
    db $48,$49,$4A,$4B,$4C,$4D,$4E,$4F
    db $58,$59,$5A,$5B,$5C,$5D,$5E,$5F
    db $68,$69,$6A,$6B,$6C,$6D,$6E,$6F
    db $78,$79,$7A,$7B,$7C,$7D,$7E,$3F

upload_reznor_wheel_to_VRAM_03DE8E:
    STZ.w $2115                             ;$03DE8E |
    REP #$20                                ;$03DE91 | A->16
    LDA.w #$0A1C                            ;$03DE93 |
    STA $00                                 ;$03DE96 |
    LDX.b #$00                              ;$03DE98 | X: outer loop counter
--  REP #$20                                ;$03DE9A |\ A->16
    LDA $00                                 ;$03DE9C ||
    CLC                                     ;$03DE9E ||
    ADC.w #$0080                            ;$03DE9F || increase VRAM address to next row
    STA $00                                 ;$03DEA2 ||
    STA.w $2116                             ;$03DEA4 ||
    SEP #$20                                ;$03DEA7 || A->8
    LDY.b #$08                              ;$03DEA9 || Y: inner loop counter
-   LDA.l reznor_wheel_tiles_03DE4E,X       ;$03DEAB ||\
    STA.w $2118                             ;$03DEAF ||| write tile to VRAM
    INX                                     ;$03DEB2 |||
    DEY                                     ;$03DEB3 |||
    BNE -                                   ;$03DEB4 ||/
    CPX.b #$40                              ;$03DEB6 ||
    BCC --                                  ;$03DEB8 |/
    RTS                                     ;$03DEBA |

DATA_03DEBB:
    db $00,$01,$10,$01

DATA_03DEBF:
    db $6E,$70,$FF,$50,$FE,$FE,$FF,$57
DATA_03DEC7:
    db $72,$74,$52,$54,$3C,$3E,$55,$53
DATA_03DECF:
    db $76,$56,$56,$FF,$FF,$FF,$51,$FF
DATA_03DED7:
    db $20,$03,$30,$03,$40,$03,$50,$03

CODE_03DEDF:
    PHB
    PHK                                     ;$03DEE0 |
    PLB                                     ;$03DEE1 |
    LDA.w SpriteXPosHigh_14E0,X             ;$03DEE2 |
    XBA                                     ;$03DEE5 |
    LDA.b SpriteXPosLow_E4,X                ;$03DEE6 |
    LDY.b #$00                              ;$03DEE8 |
    JSR CODE_03DFAE                         ;$03DEEA |
    LDA.w SpriteYPosHigh_14D4,X             ;$03DEED |
    XBA                                     ;$03DEF0 |
    LDA.b SpriteYPosLow_D8,X                ;$03DEF1 |
    LDY.b #$02                              ;$03DEF3 |
    JSR CODE_03DFAE                         ;$03DEF5 |
    PHX                                     ;$03DEF8 |
    REP #$30                                ;$03DEF9 | AXY->16
    STZ $06                                 ;$03DEFB |
    LDY.w #$0003                            ;$03DEFD |
    LDA.w IRQNMICommand_0D9B                ;$03DF00 |
    LSR                                     ;$03DF03 |
    BCC CODE_03DF44                         ;$03DF04 |
    LDA.w ClownCarPropeller_1428            ;$03DF06 |
    AND.w #$0003                            ;$03DF09 |
    ASL                                     ;$03DF0C |
    TAX                                     ;$03DF0D |
    LDA.l DATA_03DEBF,X                     ;$03DF0E |
    STA.l Mode7BossTilemap_C680+1           ;$03DF12 |
    LDA.l DATA_03DEC7,X                     ;$03DF16 |
    STA.l Mode7BossTilemap_C680+3           ;$03DF1A |
    LDA.l DATA_03DECF,X                     ;$03DF1E |
    STA.l Mode7BossTilemap_C680+5           ;$03DF22 |
    LDA.w #$0008                            ;$03DF26 |
    STA $06                                 ;$03DF29 |
    LDX.w #$0380                            ;$03DF2B |
    LDA.w Mode7TileIndex_1BA2               ;$03DF2E |
    AND.w #$007F                            ;$03DF31 |
    CMP.w #$002C                            ;$03DF34 |
    BCC CODE_03DF3C                         ;$03DF37 |
    LDX.w #$0388                            ;$03DF39 |
CODE_03DF3C:
    TXA                                     ;$03DF3C |
    LDX.w #$000A                            ;$03DF3D |
    LDY.w #$0007                            ;$03DF40 |
    SEC                                     ;$03DF43 |
CODE_03DF44:
    STY $00                                 ;$03DF44 |
    BCS CODE_03DF55                         ;$03DF46 |
CODE_03DF48:
    LDA.w Mode7TileIndex_1BA2               ;$03DF48 |
    AND.w #$007F                            ;$03DF4B |
    ASL                                     ;$03DF4E |
    ASL                                     ;$03DF4F |
    ASL                                     ;$03DF50 |
    ASL                                     ;$03DF51 |
    LDX.w #$0003                            ;$03DF52 |
CODE_03DF55:
    STX $02                                 ;$03DF55 |
    PHA                                     ;$03DF57 |
    LDY.w LevelLoadObjectTile_1BA1          ;$03DF58 |
    BPL CODE_03DF60                         ;$03DF5B |
    CLC                                     ;$03DF5D |
    ADC $00                                 ;$03DF5E |
CODE_03DF60:
    TAY                                     ;$03DF60 |
    SEP #$20                                ;$03DF61 | A->8
    LDX $06                                 ;$03DF63 |
    LDA $00                                 ;$03DF65 |
    STA $04                                 ;$03DF67 |
CODE_03DF69:
    LDA.w DATA_03D9DE,Y                     ;$03DF69 |
    INY                                     ;$03DF6C |
    BIT.w Mode7TileIndex_1BA2               ;$03DF6D |
    BPL CODE_03DF76                         ;$03DF70 |
    EOR.b #$01                              ;$03DF72 |
    DEY                                     ;$03DF74 |
    DEY                                     ;$03DF75 |
CODE_03DF76:
    STA.l Mode7BossTilemap_C680,X           ;$03DF76 |
    INX                                     ;$03DF7A |
    DEC $04                                 ;$03DF7B |
    BPL CODE_03DF69                         ;$03DF7D |
    STX $06                                 ;$03DF7F |
    REP #$20                                ;$03DF81 | A->16
    PLA                                     ;$03DF83 |
    SEC                                     ;$03DF84 |
    ADC $00                                 ;$03DF85 |
    LDX $02                                 ;$03DF87 |
    CPX.w #$0004                            ;$03DF89 |
    BEQ CODE_03DF48                         ;$03DF8C |
    CPX.w #$0008                            ;$03DF8E |
    BNE CODE_03DF96                         ;$03DF91 |
    LDA.w #$0360                            ;$03DF93 |
CODE_03DF96:
    CPX.w #$000A                            ;$03DF96 |
    BNE CODE_03DFA6                         ;$03DF99 |
    LDA.w ClownCarImage_1427                ;$03DF9B |
    AND.w #$0003                            ;$03DF9E |
    ASL                                     ;$03DFA1 |
    TAY                                     ;$03DFA2 |
    LDA.w DATA_03DED7,Y                     ;$03DFA3 |
CODE_03DFA6:
    DEX                                     ;$03DFA6 |
    BPL CODE_03DF55                         ;$03DFA7 |
    SEP #$30                                ;$03DFA9 | AXY->8
    PLX                                     ;$03DFAB |
    PLB                                     ;$03DFAC |
    RTL                                     ;$03DFAD |

CODE_03DFAE:
    PHX
    TYX                                     ;$03DFAF |
    REP #$20                                ;$03DFB0 | A->16
    EOR.w #$FFFF                            ;$03DFB2 |
    INC A                                   ;$03DFB5 |
    CLC                                     ;$03DFB6 |
    ADC.l DATA_03DEBB,X                     ;$03DFB7 |
    CLC                                     ;$03DFBB |
    ADC.b Layer1XPos_1A,X                   ;$03DFBC |
    STA.b Mode7XPos_3A,X                    ;$03DFBE |
    SEP #$20                                ;$03DFC0 | A->8
    PLX                                     ;$03DFC2 |
    RTS                                     ;$03DFC3 |

DATA_03DFC4:
    db $00,$0E,$1C,$2A,$38,$46,$54,$62

CODE_03DFCC:
    PHX
    LDX.w DynPaletteIndex_0681              ;$03DFCD |
    LDA.b #$10                              ;$03DFD0 |
    STA.w DynPaletteTable_0682,X            ;$03DFD2 |
    STZ.w DynPaletteTable_0682+1,X          ;$03DFD5 | $0683,X
    STZ.w DynPaletteTable_0682+2,X          ;$03DFD8 | $0684,X
    STZ.w DynPaletteTable_0682+3,X          ;$03DFDB | $0685,X
    TXY                                     ;$03DFDE |
    LDX.w LightningFlashIndex_1FFB          ;$03DFDF |
    BNE CODE_03E01B                         ;$03DFE2 |
    LDA.w FinalCutscene_190D                ;$03DFE4 |
    BEQ CODE_03DFF0                         ;$03DFE7 |
    REP #$20                                ;$03DFE9 | A->16
    LDA.w BackgroundColor_0701              ;$03DFEB |
    BRA CODE_03E031                         ;$03DFEE |

CODE_03DFF0:
    LDA.b Frame_14                          ;$03DFF0 |
    LSR                                     ;$03DFF2 |
    BCC CODE_03E036                         ;$03DFF3 |
    DEC.w LightningWaitTimer_1FFC           ;$03DFF5 |
    BNE CODE_03E036                         ;$03DFF8 |
    TAX                                     ;$03DFFA |
    LDA.l CODE_04F708,X                     ;$03DFFB |
    AND.b #$07                              ;$03DFFF |
    TAX                                     ;$03E001 |
    LDA.l DATA_04F6F8,X                     ;$03E002 |
    STA.w LightningWaitTimer_1FFC           ;$03E006 |
    LDA.l DATA_04F700,X                     ;$03E009 |
    STA.w LightningFlashIndex_1FFB          ;$03E00D |
    TAX                                     ;$03E010 |
    LDA.b #$08                              ;$03E011 |
    STA.w LightningTimer_1FFD               ;$03E013 |
    LDA.b #!SFXThunder_18                   ;$03E016 |
    STA.w SPCIO3_1DFC                       ;$03E018 |
CODE_03E01B:
    DEC.w LightningTimer_1FFD               ;$03E01B |
    BPL CODE_03E028                         ;$03E01E |
    DEC.w LightningFlashIndex_1FFB          ;$03E020 |
    LDA.b #$04                              ;$03E023 |
    STA.w LightningTimer_1FFD               ;$03E025 |
CODE_03E028:
    TXA                                     ;$03E028 |
    ASL                                     ;$03E029 |
    TAX                                     ;$03E02A |
    REP #$20                                ;$03E02B | A->16
    LDA.l DATA_00B5DE,X                     ;$03E02D |
CODE_03E031:
    STA.w DynPaletteTable_0682+2,Y          ;$03E031 | $0684,Y
    SEP #$20                                ;$03E034 | A->8
CODE_03E036:
    LDX.w BowserPalette_1429                ;$03E036 |
    LDA.l DATA_03DFC4,X                     ;$03E039 |
    TAX                                     ;$03E03D |
    LDA.b #$0E                              ;$03E03E |
    STA $00                                 ;$03E040 |
CODE_03E042:
    LDA.l DATA_00B69E,X                     ;$03E042 |
    STA.w DynPaletteTable_0682+4,Y          ;$03E046 | $0686,Y
    INX                                     ;$03E049 |
    INY                                     ;$03E04A |
    DEC $00                                 ;$03E04B |
    BNE CODE_03E042                         ;$03E04D |
    TYX                                     ;$03E04F |
    STZ.w DynPaletteTable_0682+4,X          ;$03E050 | $0686,X
    INX                                     ;$03E053 |
    INX                                     ;$03E054 |
    INX                                     ;$03E055 |
    INX                                     ;$03E056 |
    STX.w DynPaletteIndex_0681              ;$03E057 |
    PLX                                     ;$03E05A |
    RTL                                     ;$03E05B |

DATA_03E05C:
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF

music_bank_3_03E400:
    dw .end-.start                          ;               | Length of music bank 3
    dw $1360                                ;               | Location of music in ARAM

.start
    db $78,$13,$BE,$14,$F2,$14,$1C,$16
    db $78,$13,$BE,$14,$F2,$14,$1C,$16
    db $78,$13,$BE,$14,$F2,$14,$1C,$16
    db $9E,$13,$AE,$13,$BE,$13,$DE,$13
    db $CE,$13,$EE,$13,$FE,$13,$0E,$14
    db $1E,$14,$2E,$14,$3E,$14,$4E,$14
    db $5E,$14,$6E,$14,$7E,$14,$8E,$14
    db $9E,$14,$AE,$14,$00,$00,$94,$21
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$97,$21
    db $BB,$21,$51,$22,$F7,$21,$33,$22
    db $15,$22,$D9,$21,$73,$22,$92,$22
    db $B4,$23,$E2,$23,$00,$00,$00,$00
    db $00,$00,$CC,$23,$0F,$24,$C9,$22
    db $B4,$23,$E2,$23,$00,$23,$00,$00
    db $1A,$23,$CC,$23,$0F,$24,$44,$24
    db $6B,$24,$AF,$24,$00,$00,$00,$00
    db $00,$00,$8E,$24,$DF,$24,$35,$25
    db $6E,$25,$B2,$25,$5C,$25,$00,$00
    db $0F,$25,$91,$25,$E2,$25,$12,$26
    db $8D,$26,$B1,$26,$61,$26,$00,$00
    db $3A,$26,$A0,$26,$E1,$26,$11,$27
    db $7E,$27,$A8,$27,$54,$27,$00,$00
    db $33,$27,$94,$27,$0F,$24,$D1,$22
    db $B4,$23,$E2,$23,$00,$23,$7E,$23
    db $50,$23,$CC,$23,$0F,$24,$14,$28
    db $54,$28,$80,$28,$4C,$28,$2C,$28
    db $FD,$27,$6B,$28,$A4,$28,$C8,$28
    db $E7,$28,$7D,$29,$23,$29,$5F,$29
    db $41,$29,$05,$29,$9F,$29,$D1,$22
    db $BE,$29,$E2,$23,$00,$23,$7E,$23
    db $50,$23,$CC,$23,$0F,$24,$14,$28
    db $F5,$29,$0D,$2A,$4C,$28,$2C,$28
    db $FD,$27,$6B,$28,$A4,$28,$47,$2A
    db $66,$2A,$00,$2B,$A2,$2A,$E0,$2A
    db $C0,$2A,$84,$2A,$24,$2B,$79,$2B
    db $43,$2B,$E2,$23,$00,$23,$E2,$2B
    db $AE,$2B,$CC,$23,$0F,$24,$47,$2C
    db $18,$2C,$0D,$2A,$4C,$28,$5F,$2C
    db $30,$2C,$6B,$28,$A4,$28,$25,$2A
    db $66,$2A,$00,$2B,$A2,$2A,$E0,$2A
    db $C0,$2A,$84,$2A,$24,$2B,$7F,$2C
    db $98,$2C,$0C,$2D,$C8,$2C,$F6,$2C
    db $E0,$2C,$B0,$2C,$00,$00,$C2,$14
    db $00,$00,$76,$1E,$C5,$1E,$F0,$1E
    db $A2,$1E,$03,$1F,$2A,$1F,$49,$1F
    db $68,$1F,$A4,$1F,$0A,$20,$4C,$20
    db $E9,$1F,$C8,$1F,$83,$1F,$2C,$20
    db $7B,$20,$A6,$20,$C8,$20,$5A,$21
    db $04,$21,$3E,$21,$22,$21,$E6,$20
    db $7A,$21,$D2,$14,$E2,$14,$2C,$15
    db $4C,$15,$3C,$15,$5C,$15,$6C,$15
    db $7C,$15,$8C,$15,$9C,$15,$AC,$15
    db $CC,$15,$BC,$15,$DC,$15,$EC,$15
    db $AE,$13,$4E,$14,$5E,$14,$6E,$14
    db $7E,$14,$8E,$14,$6E,$14,$FC,$15
    db $6E,$14,$7E,$14,$8E,$14,$9E,$14
    db $0C,$16,$00,$00,$3D,$16,$93,$17
    db $BD,$17,$1B,$17,$57,$17,$99,$16
    db $00,$00,$E7,$17,$3D,$16,$93,$17
    db $BD,$17,$1B,$17,$57,$17,$DE,$16
    db $00,$00,$E7,$17,$00,$18,$EF,$18
    db $10,$19,$89,$18,$BC,$18,$55,$18
    db $00,$00,$E7,$17,$31,$19,$E4,$19
    db $05,$1A,$8A,$19,$B7,$19,$5F,$19
    db $00,$00,$E7,$17,$C8,$1A,$AB,$1B
    db $CC,$1B,$3F,$1B,$77,$1B,$91,$1B
    db $00,$00,$E7,$17,$ED,$1B,$6E,$1C
    db $8F,$1C,$1B,$1C,$48,$1C,$5B,$1C
    db $00,$00,$E7,$17,$C8,$1A,$AB,$1B
    db $CC,$1B,$3F,$1B,$77,$1B,$91,$1B
    db $01,$1B,$E7,$17,$B0,$1C,$70,$1D
    db $90,$1D,$19,$1D,$4A,$1D,$5D,$1D
    db $E2,$1C,$AE,$1D,$3D,$16,$93,$17
    db $BD,$17,$1B,$17,$57,$17,$99,$16
    db $7C,$16,$E7,$17,$3D,$16,$93,$17
    db $BD,$17,$1B,$17,$57,$17,$DE,$16
    db $7C,$16,$E7,$17,$00,$18,$EF,$18
    db $10,$19,$89,$18,$BC,$18,$55,$18
    db $34,$18,$E7,$17,$26,$1A,$A6,$1A
    db $B7,$1A,$4E,$1A,$67,$1A,$80,$1A
    db $40,$1A,$E7,$17,$32,$16,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$3A,$16,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$C1,$1D,$D4,$1D
    db $58,$1E,$F8,$1D,$3E,$1E,$0A,$1E
    db $E6,$1D,$24,$1E,$2C,$15,$4C,$15
    db $2C,$15,$5C,$15,$6C,$15,$7C,$15
    db $6C,$15,$9C,$15,$FF,$00,$1C,$16
    db $00,$00,$DA,$04,$E2,$16,$E3,$90
    db $1B,$00,$E4,$01,$00,$DA,$12,$E2
    db $1E,$DB,$0A,$DE,$14,$19,$27,$0C
    db $6D,$B4,$0C,$2E,$B7,$B9,$30,$6E
    db $B7,$0C,$2D,$B9,$0C,$6E,$BB,$C6
    db $0C,$2D,$BB,$30,$6E,$B9,$0C,$2D
    db $B3,$0C,$6E,$B4,$0C,$2D,$B7,$B9
    db $30,$6E,$B7,$0C,$2D,$B8,$0C,$6E
    db $B9,$C6,$0C,$2D,$B9,$30,$6E,$B7
    db $0C,$2D,$B8,$00,$DA,$12,$DB,$0F
    db $DE,$14,$14,$20,$48,$6D,$B7,$18
    db $B9,$48,$B7,$0C,$B4,$B5,$30,$B7
    db $0C,$C6,$B9,$B7,$B9,$48,$B7,$18
    db $B4,$DA,$00,$DB,$05,$DE,$14,$19
    db $27,$30,$6B,$C7,$0C,$C7,$B7,$0C
    db $2C,$B9,$BC,$06,$7B,$BB,$BC,$0C
    db $69,$BB,$18,$C6,$0C,$C7,$B3,$0C
    db $2C,$B7,$BB,$06,$7B,$B9,$BB,$0C
    db $69,$B9,$18,$C6,$0C,$C7,$B2,$0C
    db $2C,$B4,$B9,$06,$7B,$B7,$B9,$0C
    db $69,$B7,$18,$C6,$0C,$C7,$06,$4B
    db $AD,$AF,$B0,$B2,$B4,$B5,$30,$6B
    db $B4,$0C,$C7,$B7,$0C,$2C,$B9,$BC
    db $06,$7B,$BB,$BC,$0C,$69,$BB,$18
    db $C6,$0C,$C7,$B3,$0C,$2C,$B7,$BB
    db $06,$7B,$B9,$BB,$0C,$69,$B9,$18
    db $C6,$0C,$C7,$B2,$0C,$2C,$B4,$B9
    db $06,$7B,$B7,$B9,$0C,$69,$B7,$18
    db $C6,$0C,$C7,$06,$4B,$AD,$AF,$B0
    db $B2,$B4,$B5,$DA,$12,$DB,$08,$DE
    db $14,$1F,$25,$0C,$6D,$B0,$0C,$2E
    db $B4,$B4,$30,$6E,$B4,$0C,$2D,$B4
    db $0C,$6E,$B7,$C6,$0C,$2D,$B7,$30
    db $6E,$B3,$0C,$2D,$AF,$0C,$6E,$AE
    db $0C,$2D,$B2,$B2,$30,$6E,$B2,$0C
    db $2D,$B2,$0C,$6E,$B4,$C6,$0C,$2D
    db $B4,$30,$6E,$B4,$0C,$2D,$B4,$DA
    db $12,$DB,$0C,$DE,$14,$1B,$26,$0C
    db $6D,$AB,$0C,$2E,$B0,$B0,$30,$6E
    db $B0,$0C,$2D,$B0,$0C,$6E,$B3,$C6
    db $0C,$2D,$B3,$30,$6E,$AF,$0C,$2D
    db $AB,$0C,$6E,$AB,$0C,$2E,$AE,$AE
    db $30,$6E,$AE,$0C,$2D,$AE,$0C,$6E
    db $B1,$C6,$0C,$2D,$B1,$30,$6E,$B1
    db $0C,$2D,$B1,$DA,$04,$DB,$08,$DE
    db $14,$19,$28,$0C,$3B,$C7,$9C,$C7
    db $9C,$C7,$9C,$C7,$9C,$C7,$9B,$C7
    db $9B,$C7,$9B,$C7,$9B,$C7,$9A,$C7
    db $9A,$C7,$9A,$C7,$9A,$C7,$99,$C7
    db $99,$C7,$99,$C7,$99,$DA,$08,$DB
    db $0C,$DE,$14,$19,$28,$0C,$6E,$98
    db $9F,$93,$9F,$98,$9F,$93,$9F,$97
    db $9F,$93,$9F,$97,$9F,$93,$9F,$96
    db $9F,$93,$9F,$96,$9F,$93,$9F,$95
    db $9C,$90,$9C,$95,$9C,$90,$9C,$DA
    db $05,$DB,$14,$DE,$00,$00,$00,$E9
    db $F3,$17,$08,$0C,$4B,$D1,$0C,$4C
    db $D2,$0C,$49,$D1,$0C,$4B,$D2,$00
    db $0C,$6E,$B9,$0C,$2D,$BB,$BC,$30
    db $6E,$B9,$0C,$2D,$B8,$0C,$6E,$B7
    db $0C,$2D,$B8,$B9,$30,$6E,$B4,$0C
    db $C7,$12,$6E,$B4,$06,$6D,$B3,$0C
    db $2C,$B2,$12,$6E,$B4,$06,$6D,$B3
    db $0C,$2C,$B2,$0C,$2E,$B4,$B2,$30
    db $4E,$B7,$C6,$00,$30,$6D,$B0,$0C
    db $C6,$AF,$C6,$AD,$AB,$AC,$AD,$B4
    db $30,$C6,$24,$B4,$18,$B0,$0C,$AF
    db $B0,$B1,$30,$B2,$06,$C7,$AB,$AD
    db $AF,$B0,$B2,$B4,$B5,$06,$7B,$B4
    db $B5,$0C,$69,$B4,$18,$C6,$0C,$C7
    db $06,$4B,$AF,$B0,$B2,$B4,$B5,$B6
    db $06,$7B,$B7,$B9,$0C,$69,$B7,$18
    db $C6,$0C,$C7,$06,$4B,$B2,$B4,$B5
    db $B7,$B9,$BB,$30,$BC,$C6,$BB,$0C
    db $C7,$06,$4B,$BB,$BC,$BB,$B9,$B7
    db $B5,$0C,$6E,$B5,$0C,$2D,$B5,$B9
    db $30,$6E,$B6,$0C,$2D,$B6,$0C,$6E
    db $B4,$0C,$2D,$B4,$B4,$30,$6E,$B1
    db $0C,$C7,$12,$6E,$AD,$06,$6D,$AD
    db $0C,$2C,$AD,$12,$6E,$AD,$06,$6D
    db $AD,$0C,$2C,$AD,$0C,$2E,$AD,$AD
    db $30,$4E,$B2,$C6,$0C,$6E,$B0,$0C
    db $2D,$B0,$B5,$30,$6E,$B0,$0C,$2D
    db $B0,$0C,$6E,$B0,$0C,$2D,$B0,$B0
    db $30,$6E,$AB,$0C,$C7,$12,$6E,$A9
    db $06,$6D,$A9,$0C,$2C,$A9,$12,$6E
    db $A9,$06,$6D,$A9,$0C,$2C,$A9,$0C
    db $2E,$A9,$A9,$30,$4E,$AF,$C6,$0C
    db $C7,$9D,$C7,$9D,$C7,$9E,$C7,$9E
    db $C7,$9C,$C7,$9C,$C7,$99,$C7,$99
    db $C7,$9A,$C7,$9A,$C7,$9A,$C7,$9A
    db $C7,$97,$C7,$97,$C7,$97,$C7,$97
    db $0C,$91,$A1,$98,$A1,$92,$A1,$98
    db $A1,$93,$9F,$98,$9F,$95,$9F,$90
    db $9F,$8E,$9D,$95,$9D,$8E,$9D,$90
    db $91,$93,$9D,$8E,$9D,$93,$9D,$8E
    db $9D,$0C,$6E,$B9,$0C,$2D,$BB,$BC
    db $30,$6E,$B9,$0C,$2D,$B8,$0C,$6E
    db $B7,$0C,$2D,$B8,$B9,$30,$6E,$C0
    db $0C,$C7,$0C,$6E,$C0,$0C,$2D,$BF
    db $C0,$18,$6E,$BC,$0C,$2E,$BC,$18
    db $6E,$B9,$30,$4E,$BC,$C6,$00,$06
    db $7B,$B4,$B5,$0C,$69,$B4,$18,$C6
    db $0C,$C7,$06,$4B,$AF,$B0,$B2,$B4
    db $B5,$B6,$06,$7B,$B7,$B9,$0C,$69
    db $B7,$18,$C6,$0C,$C7,$06,$4B,$B2
    db $B4,$B5,$B7,$B9,$BB,$30,$BC,$BB
    db $60,$BC,$0C,$6E,$B5,$0C,$2D,$B5
    db $B9,$30,$6E,$B6,$0C,$2D,$B6,$0C
    db $6E,$B4,$0C,$2D,$B4,$B4,$30,$6E
    db $BD,$0C,$C7,$0C,$6E,$B9,$0C,$2D
    db $B9,$B9,$18,$6E,$B9,$0C,$2E,$B5
    db $18,$6E,$B5,$30,$4E,$B7,$C6,$0C
    db $6E,$B0,$0C,$2D,$B0,$B5,$30,$6E
    db $B0,$0C,$2D,$B0,$0C,$6E,$B0,$0C
    db $2D,$B0,$B0,$30,$6E,$B7,$0C,$C7
    db $0C,$6E,$B5,$0C,$2D,$B5,$B5,$18
    db $6E,$B5,$0C,$2E,$B2,$18,$6E,$B2
    db $30,$4E,$B4,$C6,$0C,$C7,$98,$C7
    db $98,$C7,$98,$C7,$98,$C7,$9C,$C7
    db $9C,$C7,$99,$C7,$99,$C7,$95,$C7
    db $95,$C7,$97,$C7,$97,$C7,$9C,$C7
    db $9C,$C7,$9C,$C7,$9C,$0C,$91,$9D
    db $98,$9D,$92,$9E,$98,$9E,$93,$9F
    db $9A,$9F,$95,$A1,$9C,$A1,$8E,$9A
    db $95,$9A,$93,$9F,$9A,$9F,$98,$9F
    db $93,$9F,$98,$98,$97,$96,$0C,$6E
    db $B9,$0C,$2D,$BB,$BC,$30,$6E,$B9
    db $0C,$2D,$B8,$0C,$6E,$B7,$0C,$2D
    db $B8,$B9,$30,$6E,$C0,$0C,$C7,$00
    db $30,$6D,$B0,$0C,$C6,$AF,$C6,$AD
    db $AB,$AC,$AD,$B4,$30,$C6,$0C,$6E
    db $B5,$0C,$2D,$B5,$B9,$30,$6E,$B6
    db $0C,$2D,$B6,$0C,$6E,$B4,$0C,$2D
    db $B4,$B4,$30,$6E,$BD,$0C,$C7,$0C
    db $6E,$B0,$0C,$2D,$B0,$B5,$30,$6E
    db $B0,$0C,$2D,$B0,$0C,$6E,$B0,$0C
    db $2D,$B0,$B0,$30,$6E,$B7,$0C,$C7
    db $06,$7B,$B4,$B5,$0C,$69,$B4,$18
    db $C6,$0C,$C7,$06,$4B,$AF,$B0,$B2
    db $B4,$B5,$B6,$06,$7B,$B7,$B9,$0C
    db $69,$B7,$18,$C6,$0C,$C7,$06,$4B
    db $B2,$B4,$B5,$B7,$B9,$BB,$0C,$C7
    db $98,$C7,$98,$C7,$98,$C7,$98,$C7
    db $9C,$C7,$9C,$C7,$99,$C7,$99,$0C
    db $91,$9D,$98,$9D,$92,$9E,$98,$9E
    db $93,$9F,$9A,$9F,$95,$A1,$9C,$A1
    db $DA,$12,$18,$6D,$AD,$0C,$B4,$C7
    db $C7,$0C,$2D,$B4,$0C,$6E,$B3,$0C
    db $2D,$B4,$0C,$6E,$B5,$0C,$2D,$B4
    db $B1,$30,$6E,$AD,$0C,$2D,$AD,$0C
    db $6E,$B4,$0C,$2D,$B2,$0C,$6D,$B4
    db $0C,$2D,$B2,$0C,$6E,$B4,$0C,$2D
    db $B2,$C7,$0C,$6D,$AD,$30,$C6,$C7
    db $00,$DB,$0F,$DE,$14,$14,$20,$DA
    db $12,$18,$6D,$B9,$0C,$C0,$C7,$C7
    db $0C,$2D,$C0,$0C,$6E,$BF,$0C,$2D
    db $C0,$0C,$6E,$C1,$0C,$2D,$C0,$BD
    db $30,$6E,$B9,$0C,$2D,$B9,$0C,$6E
    db $C0,$0C,$2D,$BE,$0C,$6D,$C0,$0C
    db $2D,$BE,$0C,$6E,$C0,$0C,$2D,$BE
    db $C7,$0C,$6D,$B9,$30,$C6,$C7,$DA
    db $12,$18,$6D,$A8,$0C,$AB,$C7,$C7
    db $0C,$2D,$AB,$0C,$6E,$AA,$0C,$2D
    db $AB,$0C,$6E,$AD,$0C,$2D,$AB,$A8
    db $30,$6E,$A5,$0C,$2D,$A5,$0C,$6E
    db $AB,$0C,$2D,$AA,$0C,$6D,$AB,$0C
    db $2D,$AA,$0C,$6E,$AB,$0C,$2D,$AA
    db $C7,$0C,$6D,$A4,$30,$C6,$C7,$DB
    db $05,$DE,$19,$19,$35,$DA,$00,$30
    db $6B,$A8,$0C,$C6,$A7,$A8,$AD,$48
    db $B4,$0C,$B3,$B4,$30,$B9,$B4,$60
    db $B2,$DB,$08,$DE,$19,$18,$34,$DA
    db $00,$30,$6B,$9F,$0C,$C6,$9E,$9F
    db $A5,$48,$AB,$0C,$AA,$AB,$30,$B4
    db $AB,$60,$AA,$0C,$C7,$99,$C7,$99
    db $C7,$99,$C7,$99,$C7,$99,$C7,$99
    db $C7,$99,$C7,$99,$C7,$98,$C7,$98
    db $C7,$98,$C7,$98,$C7,$98,$C7,$98
    db $C7,$98,$C7,$98,$0C,$95,$9F,$90
    db $9F,$95,$9F,$90,$9F,$95,$9F,$90
    db $9F,$95,$9F,$90,$8F,$8E,$9E,$95
    db $9E,$8E,$9E,$95,$9E,$8E,$9E,$95
    db $9E,$8E,$9E,$90,$92,$18,$6D,$AB
    db $0C,$B2,$C7,$C7,$0C,$2D,$B2,$0C
    db $6E,$B1,$0C,$2D,$B2,$0C,$6E,$B4
    db $0C,$2D,$B2,$AF,$30,$6E,$AB,$0C
    db $2D,$B2,$18,$4E,$B0,$B0,$10,$6D
    db $B0,$10,$6E,$B2,$10,$6E,$B3,$30
    db $B4,$C7,$00,$18,$6D,$A3,$0C,$A9
    db $C7,$C7,$0C,$2D,$A9,$0C,$6E,$A8
    db $0C,$2D,$A9,$0C,$6E,$AB,$0C,$2D
    db $A9,$A6,$30,$6E,$A3,$0C,$2D,$A9
    db $18,$4E,$A8,$A8,$10,$6D,$A8,$10
    db $6E,$A9,$10,$6E,$AA,$30,$AC,$C7
    db $30,$69,$AB,$0C,$C6,$A9,$AB,$AF
    db $48,$B2,$0C,$B0,$B2,$48,$B0,$18
    db $B2,$60,$B4,$30,$69,$A3,$0C,$C6
    db $A3,$A6,$A9,$48,$AB,$0C,$A9,$AB
    db $48,$A8,$18,$AB,$60,$AC,$0C,$C7
    db $97,$C7,$97,$C7,$97,$C7,$97,$C7
    db $97,$C7,$97,$C7,$97,$C7,$97,$C7
    db $9C,$C7,$9C,$C7,$9C,$C7,$9C,$C7
    db $97,$C7,$97,$C7,$97,$C7,$97,$0C
    db $93,$9D,$8E,$9D,$93,$9D,$8E,$9D
    db $93,$9D,$8E,$9D,$93,$9D,$95,$97
    db $98,$9F,$93,$9F,$98,$9F,$93,$9F
    db $90,$A0,$97,$A0,$90,$A0,$92,$94
    db $18,$6D,$AB,$0C,$B2,$C7,$C7,$0C
    db $2D,$B2,$0C,$6E,$B1,$0C,$2D,$B2
    db $0C,$6E,$B4,$0C,$2D,$B2,$C7,$30
    db $6E,$AB,$0C,$2D,$B2,$18,$4E,$B0
    db $B0,$10,$6D,$B0,$10,$6E,$B2,$10
    db $6E,$B3,$18,$2E,$B4,$C7,$30,$4E
    db $B7,$00,$18,$6D,$B7,$0C,$BE,$C7
    db $C7,$0C,$2D,$BE,$0C,$6E,$BD,$0C
    db $2D,$BE,$0C,$6E,$C0,$0C,$2D,$BE
    db $C7,$30,$6E,$B7,$0C,$2D,$BE,$18
    db $4E,$BC,$BC,$10,$6D,$BC,$10,$6E
    db $BE,$10,$6E,$BF,$18,$2E,$C0,$C7
    db $06,$C7,$AB,$AD,$AF,$B0,$B2,$B4
    db $B5,$18,$6D,$A3,$0C,$A9,$C7,$C7
    db $0C,$2D,$A9,$0C,$6E,$A8,$0C,$2D
    db $A9,$0C,$6E,$AB,$0C,$2D,$A9,$C7
    db $30,$6E,$A3,$0C,$2D,$A9,$18,$4E
    db $A8,$A8,$10,$6D,$A8,$10,$6E,$A9
    db $10,$6E,$AA,$18,$2E,$AB,$C7,$30
    db $4E,$AF,$30,$69,$AB,$0C,$C6,$A9
    db $AB,$AF,$48,$B2,$0C,$B0,$B2,$30
    db $B0,$B2,$30,$B4,$B3,$30,$69,$A3
    db $0C,$C6,$A3,$A6,$A9,$48,$AB,$0C
    db $A9,$AB,$30,$A8,$AB,$30,$AB,$AF
    db $0C,$C7,$97,$C7,$97,$C7,$97,$C7
    db $97,$C7,$97,$C7,$97,$C7,$97,$C7
    db $97,$C7,$9C,$C7,$9C,$C7,$9C,$C7
    db $9C,$DA,$01,$18,$AF,$C7,$A7,$C6
    db $0C,$93,$9D,$8E,$9D,$93,$9D,$8E
    db $9D,$93,$9D,$8E,$9D,$93,$9D,$95
    db $97,$98,$9F,$93,$9F,$98,$9F,$93
    db $9F,$18,$8C,$C7,$93,$C6,$DA,$05
    db $DB,$14,$DE,$00,$00,$00,$E9,$F3
    db $17,$06,$18,$4C,$D1,$C7,$30,$6D
    db $D2,$DA,$04,$DB,$0A,$DE,$22,$19
    db $38,$60,$5E,$BC,$C6,$DA,$01,$60
    db $C6,$C6,$C6,$00,$DA,$04,$DB,$08
    db $DE,$20,$18,$36,$60,$5D,$B4,$C6
    db $DA,$01,$60,$C6,$C6,$C6,$DA,$04
    db $DB,$0C,$DE,$21,$1A,$37,$60,$5D
    db $AB,$C6,$DA,$01,$60,$C6,$C6,$C6
    db $DA,$04,$DB,$0A,$DE,$22,$18,$36
    db $60,$5D,$A4,$C6,$DA,$01,$60,$C6
    db $C6,$C6,$DA,$04,$DB,$0F,$10,$5D
    db $B0,$C7,$B0,$AE,$C7,$AE,$AD,$C7
    db $AD,$AC,$C7,$AC,$30,$AB,$24,$A7
    db $6C,$A6,$60,$C6,$DA,$04,$DB,$0F
    db $10,$5D,$AB,$C7,$AB,$A8,$C7,$A8
    db $A9,$C7,$A9,$A9,$C7,$A9,$30,$A6
    db $24,$A3,$6C,$A2,$60,$C6,$DA,$04
    db $DB,$0F,$10,$5D,$A8,$C7,$A8,$A4
    db $C7,$A4,$A4,$C7,$A4,$A4,$C7,$A4
    db $30,$A3,$24,$9D,$6C,$9C,$60,$C6
    db $DA,$08,$DB,$0A,$DE,$22,$19,$38
    db $10,$5D,$8C,$8C,$8C,$90,$90,$90
    db $91,$91,$91,$92,$92,$92,$30,$93
    db $24,$93,$6C,$8C,$60,$C6,$DA,$01
    db $E2,$12,$DB,$0A,$DE,$14,$19,$28
    db $18,$7C,$A7,$0C,$A8,$AB,$AD,$30
    db $AB,$0C,$AD,$AF,$C6,$AF,$30,$AD
    db $0C,$A7,$A8,$AB,$AD,$30,$AB,$0C
    db $AC,$AD,$C6,$AD,$60,$AB,$60,$77
    db $C6,$00,$DA,$02,$DB,$0A,$18,$79
    db $A7,$0C,$A8,$AB,$AD,$30,$AB,$0C
    db $AD,$AF,$C6,$AF,$30,$AD,$0C,$A7
    db $A8,$AB,$AD,$30,$AB,$0C,$AC,$AD
    db $C6,$AD,$60,$AB,$C6,$DA,$01,$DB
    db $0C,$DE,$14,$19,$28,$06,$C6,$18
    db $79,$A7,$0C,$A8,$AB,$AD,$30,$AB
    db $0C,$AD,$AF,$C6,$AF,$30,$AD,$0C
    db $A7,$A8,$AB,$AD,$30,$AB,$0C,$AC
    db $AD,$C6,$AD,$60,$AB,$60,$75,$C6
    db $DA,$01,$DB,$0A,$DE,$14,$19,$28
    db $18,$7B,$C7,$60,$98,$97,$96,$95
    db $C6,$C6,$C6,$DA,$01,$DB,$0A,$DE
    db $14,$19,$28,$18,$7B,$C7,$0C,$C7
    db $24,$9F,$30,$B0,$0C,$C7,$24,$9F
    db $30,$AF,$0C,$C7,$24,$9F,$30,$AE
    db $0C,$C7,$24,$9F,$30,$B1,$60,$C6
    db $C6,$C6,$DA,$01,$DB,$0A,$DE,$14
    db $19,$28,$18,$7B,$C7,$18,$C7,$48
    db $A8,$18,$C7,$48,$A7,$18,$C7,$48
    db $A6,$18,$C7,$48,$A5,$60,$C6,$C6
    db $C6,$DA,$01,$DB,$0A,$DE,$14,$19
    db $28,$18,$7B,$C7,$24,$C7,$3C,$AB
    db $24,$C7,$3C,$AB,$24,$C7,$3C,$AB
    db $24,$C7,$3C,$AB,$60,$C6,$C6,$C6
    db $DA,$01,$DB,$0A,$DE,$14,$19,$28
    db $18,$7B,$C7,$30,$C7,$B4,$30,$C7
    db $B3,$30,$C7,$B2,$30,$C7,$B4,$60
    db $C6,$C6,$C6,$DA,$04,$DB,$08,$DE
    db $22,$18,$14,$08,$5C,$C7,$A9,$C7
    db $A9,$AD,$C7,$24,$AA,$0C,$C7,$08
    db $A9,$A8,$C7,$A8,$A8,$C7,$24,$AB
    db $0C,$C7,$08,$C7,$E2,$1C,$DA,$04
    db $DB,$0A,$DE,$22,$18,$14,$08,$5D
    db $AC,$AD,$C7,$AF,$B0,$C7,$24,$AD
    db $0C,$C7,$08,$AC,$AB,$C7,$AC,$AD
    db $C7,$24,$B4,$0C,$C7,$08,$C7,$00
    db $DA,$04,$DB,$0C,$DE,$22,$18,$14
    db $08,$5C,$C7,$A4,$C7,$A4,$A9,$C7
    db $24,$A4,$0C,$C7,$08,$A4,$A4,$C7
    db $A4,$A4,$C7,$24,$A5,$0C,$C7,$08
    db $C7,$DA,$06,$DB,$0A,$DE,$22,$18
    db $14,$08,$5D,$B8,$B9,$C7,$BB,$BC
    db $C7,$24,$B9,$0C,$C7,$08,$B8,$B7
    db $C7,$B8,$B9,$C7,$24,$C0,$0C,$C7
    db $08,$C7,$DA,$0D,$DB,$0F,$DE,$22
    db $18,$14,$01,$C7,$08,$C7,$18,$4E
    db $C7,$9D,$C7,$9E,$C7,$9F,$C7,$9F
    db $18,$9E,$08,$C7,$C7,$9D,$18,$C6
    db $08,$C7,$C7,$AB,$DA,$0D,$DB,$0F
    db $DE,$22,$18,$14,$08,$C7,$18,$4E
    db $C7,$98,$C7,$98,$C7,$9A,$C7,$99
    db $18,$A1,$08,$C7,$C7,$A3,$18,$C6
    db $08,$C7,$C7,$A4,$DA,$08,$DB,$0A
    db $DE,$22,$18,$14,$08,$C7,$18,$5F
    db $91,$08,$C7,$C7,$91,$18,$92,$08
    db $C7,$C7,$92,$18,$93,$08,$C7,$C7
    db $93,$18,$95,$08,$95,$90,$8F,$18
    db $8E,$08,$C6,$C7,$93,$18,$C6,$08
    db $C7,$C7,$98,$DA,$04,$DB,$14,$08
    db $C7,$18,$6C,$D1,$08,$D2,$C7,$D1
    db $18,$D1,$08,$D2,$C7,$D1,$18,$D1
    db $08,$D2,$C7,$D1,$D1,$C7,$D1,$D2
    db $D1,$D1,$18,$D2,$08,$C6,$C7,$D2
    db $18,$C6,$08,$C7,$C7,$D2,$DA,$04
    db $DB,$0A,$DE,$22,$19,$38,$18,$4D
    db $B4,$08,$C7,$C7,$B4,$E3,$60,$18
    db $18,$B4,$08,$C7,$C7,$B7,$18,$B7
    db $08,$C7,$C7,$B7,$18,$B7,$C7,$00
    db $DA,$04,$DB,$08,$DE,$20,$18,$36
    db $18,$4D,$A4,$08,$C7,$C7,$A4,$18
    db $A4,$08,$C7,$C7,$A7,$18,$A7,$08
    db $C7,$C7,$A7,$18,$A7,$C7,$DA,$04
    db $DB,$0C,$DE,$21,$1A,$37,$18,$4D
    db $AD,$08,$C7,$C7,$AD,$18,$AD,$08
    db $C7,$C7,$AF,$18,$AF,$08,$C7,$C7
    db $AF,$18,$AF,$C7,$DA,$04,$DB,$0A
    db $DE,$22,$18,$36,$18,$4D,$A9,$08
    db $C7,$C7,$A9,$18,$A9,$08,$C7,$C7
    db $AB,$18,$AB,$08,$C7,$C7,$AB,$18
    db $AB,$C7,$DA,$04,$DB,$0F,$08,$4D
    db $C7,$C7,$9A,$18,$9A,$08,$C7,$C7
    db $9A,$18,$9A,$08,$C7,$C7,$9F,$18
    db $9F,$18,$C7,$18,$7D,$9F,$DA,$04
    db $DB,$0F,$08,$4C,$C7,$C7,$8E,$18
    db $8E,$08,$C7,$C7,$8E,$18,$8E,$08
    db $C7,$C7,$93,$18,$93,$18,$C7,$18
    db $7E,$93,$DA,$08,$DB,$0A,$DE,$22
    db $19,$38,$08,$5F,$C7,$C7,$8E,$18
    db $8E,$08,$C7,$C7,$8E,$18,$8E,$08
    db $C7,$C7,$93,$18,$93,$18,$C7,$18
    db $7F,$93,$DA,$00,$DB,$0A,$08,$6C
    db $C7,$C7,$D0,$18,$D0,$08,$C7,$C7
    db $D0,$18,$D0,$08,$C7,$C7,$D0,$18
    db $D0,$18,$C7,$D0,$24,$C7,$00,$DA
    db $04,$E2,$16,$E3,$90,$1C,$DB,$0A
    db $DE,$22,$19,$38,$18,$4C,$B4,$08
    db $C7,$C7,$B4,$18,$B4,$08,$C7,$C7
    db $B7,$18,$B7,$08,$C7,$C7,$B7,$18
    db $B7,$C7,$00,$DA,$04,$DB,$08,$DE
    db $20,$18,$36,$18,$4C,$A4,$08,$C7
    db $C7,$A4,$18,$A4,$08,$C7,$C7,$A7
    db $18,$A7,$08,$C7,$C7,$A7,$18,$A7
    db $C7,$DA,$04,$DB,$0C,$DE,$21,$1A
    db $37,$18,$4C,$AD,$08,$C7,$C7,$AD
    db $18,$AD,$08,$C7,$C7,$AF,$18,$AF
    db $08,$C7,$C7,$AF,$18,$AF,$C7,$DA
    db $04,$DB,$0A,$DE,$22,$18,$36,$18
    db $4C,$A9,$08,$C7,$C7,$A9,$18,$A9
    db $08,$C7,$C7,$AB,$18,$AB,$08,$C7
    db $C7,$AB,$18,$AB,$C7,$DA,$04,$DB
    db $0F,$08,$4C,$C7,$C7,$9A,$18,$9A
    db $08,$C7,$C7,$9A,$18,$9A,$08,$C7
    db $C7,$9F,$18,$9F,$08,$C7,$C7,$C7
    db $18,$7D,$9F,$DA,$04,$DB,$0F,$08
    db $4B,$C7,$C7,$8E,$18,$8E,$08,$C7
    db $C7,$8E,$18,$8E,$08,$C7,$C7,$93
    db $18,$93,$08,$C7,$C7,$C7,$18,$7E
    db $93,$DA,$08,$DB,$0A,$DE,$22,$19
    db $38,$08,$5E,$C7,$C7,$8E,$18,$8E
    db $08,$C7,$C7,$8E,$18,$8E,$08,$C7
    db $C7,$93,$18,$93,$08,$C7,$C7,$C7
    db $18,$7F,$93,$DA,$00,$DB,$0A,$08
    db $6B,$C7,$C7,$D0,$18,$D0,$08,$C7
    db $C7,$D0,$18,$D0,$08,$C7,$C7,$D0
    db $18,$D0,$C7,$08,$D0,$DB,$14,$08
    db $D1,$D1,$DA,$00,$DB,$0A,$DE,$22
    db $19,$38,$08,$5D,$A8,$C7,$AB,$AD
    db $C7,$24,$AB,$0C,$C7,$08,$AD,$AF
    db $C7,$B0,$AF,$AE,$24,$AD,$0C,$C7
    db $08,$A7,$A8,$C7,$AB,$AD,$C7,$24
    db $AB,$0C,$C7,$08,$AC,$AD,$C7,$AE
    db $AD,$AC,$24,$AB,$0C,$C7,$08,$AC
    db $00,$DA,$06,$DB,$0A,$DE,$22,$19
    db $38,$08,$5D,$A8,$C7,$AB,$AD,$C7
    db $24,$AB,$0C,$C7,$08,$AD,$AF,$C7
    db $B0,$AF,$AE,$24,$AD,$0C,$C7,$08
    db $A7,$A8,$C7,$AB,$AD,$C7,$24,$AB
    db $0C,$C7,$08,$AC,$AD,$C7,$AE,$AD
    db $AC,$24,$AB,$0C,$C7,$08,$AC,$00
    db $DA,$12,$DB,$05,$DE,$22,$19,$28
    db $60,$6B,$B4,$30,$B3,$08,$C6,$C6
    db $B3,$BB,$C6,$B9,$48,$B7,$18,$B2
    db $60,$B1,$DA,$06,$DB,$08,$DE,$14
    db $1F,$30,$08,$6B,$A4,$C7,$A4,$A8
    db $C7,$24,$A4,$0C,$C7,$08,$A8,$AB
    db $C7,$AB,$A7,$A7,$24,$A7,$0C,$C7
    db $08,$A3,$A2,$C7,$A6,$A6,$C7,$24
    db $A6,$0C,$C7,$08,$A6,$A8,$C7,$AB
    db $A8,$A8,$24,$A8,$0C,$C7,$08,$A8
    db $08,$6D,$A4,$C7,$A4,$A8,$C7,$24
    db $A4,$0C,$C7,$08,$A8,$AB,$C7,$AB
    db $A7,$A7,$24,$A7,$0C,$C7,$08,$A3
    db $A2,$C7,$A6,$A6,$C7,$24,$A6,$0C
    db $C7,$08,$A6,$A8,$C7,$AB,$A8,$A8
    db $24,$A8,$0C,$C7,$08,$A8,$DA,$06
    db $DB,$0C,$DE,$14,$1F,$30,$08,$6D
    db $9F,$C7,$A8,$A4,$C7,$24,$A8,$0C
    db $C7,$08,$A4,$A7,$C7,$A7,$AB,$AB
    db $24,$A3,$0C,$C7,$08,$9F,$9F,$C7
    db $A2,$A2,$C7,$24,$A2,$0C,$C7,$08
    db $A2,$A5,$C7,$A8,$A5,$A5,$24,$A5
    db $0C,$C7,$08,$A5,$DA,$0D,$DB,$0F
    db $01,$C7,$18,$4E,$C7,$9F,$C7,$9F
    db $C7,$9F,$C7,$9F,$C7,$9F,$C7,$9F
    db $C7,$9F,$C7,$9F,$DA,$0D,$DB,$0F
    db $18,$4E,$C7,$9C,$C7,$9C,$C7,$9B
    db $C7,$9B,$C7,$9A,$C7,$9A,$C7,$99
    db $C7,$99,$DA,$08,$DB,$0A,$DE,$14
    db $1F,$30,$18,$6F,$98,$C7,$18,$93
    db $08,$C7,$C7,$93,$18,$97,$C7,$18
    db $93,$08,$C7,$C7,$93,$18,$96,$C7
    db $18,$93,$08,$C7,$C7,$93,$18,$95
    db $C7,$18,$90,$08,$C7,$C7,$90,$DA
    db $00,$DB,$14,$18,$6B,$D1,$08,$D2
    db $C7,$D1,$18,$D1,$08,$D2,$C7,$D1
    db $18,$D1,$08,$D2,$C7,$D1,$D1,$C7
    db $D1,$D2,$D1,$D1,$18,$D1,$08,$D2
    db $C7,$D1,$18,$D1,$08,$D2,$C7,$D1
    db $18,$D1,$08,$D2,$C7,$D1,$D1,$C7
    db $D1,$D2,$D1,$D1,$08,$AD,$C7,$AF
    db $B0,$C7,$24,$AD,$0C,$C7,$08,$AC
    db $AB,$C7,$AC,$AD,$C7,$24,$A8,$0C
    db $C7,$08,$C7,$A8,$C7,$A4,$A1,$C7
    db $A8,$A4,$C7,$A1,$A4,$C7,$AB,$30
    db $C6,$C7,$00,$01,$C7,$18,$C7,$9D
    db $C7,$9E,$C7,$9F,$C7,$9F,$18,$9E
    db $08,$C7,$C7,$9E,$18,$C6,$08,$9E
    db $C7,$9F,$18,$C6,$08,$C7,$C7,$A3
    db $A4,$C7,$A4,$A6,$C7,$A6,$18,$C7
    db $98,$C7,$98,$C7,$9A,$C7,$99,$18
    db $A1,$08,$C7,$C7,$A1,$18,$C6,$08
    db $A1,$C7,$A3,$18,$C6,$08,$C7,$C7
    db $9A,$9C,$C7,$9C,$9D,$C7,$9D,$18
    db $91,$08,$C7,$C7,$91,$18,$92,$08
    db $C7,$C7,$92,$18,$93,$08,$C7,$C7
    db $93,$18,$95,$08,$95,$90,$8F,$18
    db $8E,$08,$C6,$C7,$8E,$18,$C6,$08
    db $8E,$C7,$93,$18,$C6,$08,$C7,$C7
    db $93,$95,$C7,$95,$97,$C7,$97,$18
    db $D1,$08,$D2,$C7,$D1,$18,$D1,$08
    db $D2,$C7,$D1,$18,$D1,$08,$D2,$C7
    db $D1,$D1,$C7,$D1,$D2,$D1,$D1,$18
    db $D2,$08,$C6,$C7,$D2,$18,$C6,$08
    db $D2,$C7,$D2,$18,$C6,$08,$C6,$C7
    db $D1,$D2,$C7,$D1,$D2,$D1,$D1,$08
    db $A9,$C7,$A9,$AD,$C7,$24,$AA,$0C
    db $C7,$08,$A9,$A8,$C7,$A8,$A8,$C7
    db $24,$AB,$0C,$C7,$08,$C7,$AD,$C7
    db $AD,$AD,$C7,$A9,$C7,$C7,$A9,$A9
    db $C7,$A8,$30,$C6,$C7,$08,$AD,$C7
    db $AF,$B0,$C7,$24,$AD,$0C,$C7,$08
    db $AC,$AB,$C7,$AC,$AD,$C7,$24,$B4
    db $0C,$C7,$08,$C7,$B4,$C7,$B3,$B4
    db $C7,$B0,$C7,$C7,$B0,$AD,$C7,$B0
    db $30,$C6,$C7,$00,$48,$B0,$08,$AD
    db $C6,$B0,$48,$B4,$08,$B3,$C6,$B4
    db $30,$B9,$30,$B4,$60,$B0,$01,$C7
    db $18,$C7,$9D,$C7,$9E,$C7,$9F,$C7
    db $9F,$18,$9E,$08,$C7,$C7,$9D,$18
    db $C6,$08,$C7,$C7,$AB,$18,$C6,$08
    db $B0,$C7,$B0,$AF,$C7,$AF,$AE,$C7
    db $AE,$18,$C7,$98,$C7,$98,$C7,$9A
    db $C7,$99,$18,$A1,$08,$C7,$C7,$A3
    db $18,$C6,$08,$C7,$C7,$A4,$18,$C6
    db $08,$A8,$C7,$A8,$A7,$C7,$A7,$A6
    db $C7,$A6,$18,$91,$08,$C7,$C7,$91
    db $18,$92,$08,$C7,$C7,$92,$18,$93
    db $08,$C7,$C7,$93,$18,$95,$08,$95
    db $90,$8F,$18,$8E,$08,$C6,$C7,$93
    db $18,$C6,$08,$C7,$C7,$98,$18,$C6
    db $08,$98,$C7,$98,$97,$C7,$97,$96
    db $C7,$96,$18,$D1,$08,$D2,$C7,$D1
    db $18,$D1,$08,$D2,$C7,$D1,$18,$D1
    db $08,$D2,$C7,$D1,$D1,$C7,$D1,$D2
    db $D1,$D1,$18,$D2,$08,$C6,$C7,$D2
    db $18,$C6,$08,$C7,$C7,$D2,$18,$C6
    db $08,$D2,$C7,$D1,$D2,$C7,$D1,$D2
    db $C7,$D1,$DA,$04,$18,$6C,$AD,$B4
    db $08,$B4,$C7,$B4,$B3,$C7,$B4,$B5
    db $C6,$B4,$B1,$C7,$24,$AD,$0C,$C7
    db $08,$AD,$B4,$C6,$B2,$B4,$C6,$B2
    db $B4,$C6,$B2,$B0,$C7,$AD,$30,$C6
    db $C7,$00,$DA,$04,$18,$6B,$A8,$AB
    db $08,$AB,$C7,$AB,$AA,$C7,$AB,$AD
    db $C6,$AB,$A8,$C7,$24,$A5,$0C,$C7
    db $08,$A5,$AB,$C6,$AA,$AB,$C6,$AA
    db $AB,$C6,$AA,$A8,$C7,$A4,$30,$C6
    db $C7,$18,$C7,$08,$AD,$C6,$AC,$AD
    db $C6,$B4,$C6,$C6,$AD,$AD,$C6,$AC
    db $AD,$C6,$B4,$C6,$C6,$AD,$AF,$C6
    db $B1,$18,$C7,$08,$AD,$C6,$AC,$AD
    db $C6,$B2,$C6,$C6,$AD,$AD,$C6,$AC
    db $AD,$C6,$B2,$30,$C6,$01,$C7,$18
    db $C7,$9F,$C7,$9F,$C7,$9F,$C7,$9F
    db $C7,$9E,$C7,$9E,$C7,$9E,$C7,$9E
    db $18,$C7,$99,$C7,$99,$C7,$99,$C7
    db $99,$C7,$98,$C7,$98,$C7,$98,$C7
    db $98,$18,$95,$08,$C7,$C7,$95,$18
    db $90,$08,$C7,$C7,$90,$18,$95,$08
    db $C7,$C7,$95,$18,$95,$08,$95,$90
    db $8F,$18,$8E,$08,$C7,$C7,$8E,$18
    db $95,$08,$C7,$C7,$95,$18,$8E,$08
    db $C7,$C7,$8E,$8E,$C7,$8E,$90,$C7
    db $92,$18,$D1,$08,$D2,$C7,$D1,$18
    db $D1,$08,$D2,$C7,$D1,$18,$D1,$08
    db $D2,$C7,$D1,$D1,$C7,$D1,$D2,$D1
    db $D1,$18,$D1,$08,$D2,$C7,$D1,$18
    db $D1,$08,$D2,$C7,$D1,$18,$D1,$08
    db $D2,$C7,$D1,$D2,$C7,$D1,$D2,$C7
    db $D1,$18,$AB,$B2,$08,$B2,$C7,$B2
    db $B1,$C7,$B2,$B4,$C6,$B2,$AF,$C7
    db $24,$AB,$0C,$C7,$08,$B2,$18,$B0
    db $B0,$10,$B0,$B2,$B3,$18,$B4,$C7
    db $AB,$C6,$00,$18,$A3,$A9,$08,$A9
    db $C7,$A9,$A8,$C7,$A9,$AB,$C6,$A9
    db $A6,$C7,$24,$A3,$0C,$C7,$08,$A9
    db $18,$A8,$A8,$10,$A8,$A9,$AA,$18
    db $AB,$C7,$A3,$C6,$18,$C7,$08,$AB
    db $C6,$AA,$AB,$C6,$B2,$C6,$C6,$AB
    db $AB,$C6,$AA,$AB,$C6,$B2,$C6,$C6
    db $AB,$AD,$C6,$AF,$30,$B0,$10,$B0
    db $AF,$AD,$AB,$06,$AD,$AF,$B0,$B2
    db $B3,$B4,$B5,$B6,$30,$B7,$01,$C7
    db $18,$C7,$9D,$C7,$9D,$C7,$9D,$C7
    db $9D,$C7,$9C,$10,$9C,$9D,$9E,$18
    db $9F,$C7,$9B,$C6,$18,$C7,$97,$C7
    db $97,$C7,$97,$C7,$97,$C7,$9F,$10
    db $9F,$A0,$A1,$18,$A3,$C7,$A3,$C6
    db $18,$93,$08,$C7,$C7,$93,$18,$8E
    db $08,$C7,$C7,$8E,$18,$93,$08,$C7
    db $C7,$93,$18,$93,$08,$93,$95,$97
    db $18,$98,$08,$C7,$C7,$98,$10,$98
    db $9A,$9B,$18,$9C,$C7,$93,$C6,$18
    db $D1,$08,$D2,$C7,$D1,$18,$D1,$08
    db $D2,$C7,$D1,$18,$D1,$08,$D2,$C7
    db $D1,$D1,$C7,$D1,$D2,$D1,$D1,$18
    db $D1,$08,$D2,$C7,$D1,$10,$D2,$D2
    db $D2,$18,$D1,$08,$D2,$C7,$D1,$D2
    db $C7,$D1,$D2,$D1,$D1,$08,$A9,$C7
    db $A9,$AD,$C7,$24,$AA,$0C,$C7,$08
    db $A9,$A8,$C7,$A8,$A8,$C7,$24,$AB
    db $0C,$C7,$08,$C7,$08,$AD,$C7,$AF
    db $B0,$C7,$24,$AD,$0C,$C7,$08,$AC
    db $AB,$C7,$AC,$AD,$C7,$24,$B4,$0C
    db $C7,$08,$C7,$00,$DA,$04,$DB,$0C
    db $DE,$22,$18,$14,$08,$5C,$A4,$C7
    db $A4,$A9,$C7,$24,$A4,$0C,$C7,$08
    db $A4,$A4,$C7,$A4,$A4,$C7,$24,$A5
    db $0C,$C7,$08,$C7,$48,$B0,$08,$AD
    db $C6,$B0,$60,$B4,$01,$C7,$18,$C7
    db $9D,$C7,$9E,$C7,$9F,$C7,$9F,$18
    db $9E,$08,$C7,$C7,$9D,$18,$C6,$08
    db $C7,$C7,$AB,$18,$C7,$98,$C7,$98
    db $C7,$9A,$C7,$99,$18,$A1,$08,$C7
    db $C7,$A3,$18,$C6,$08,$C7,$C7,$A4
    db $18,$91,$08,$C7,$C7,$91,$18,$92
    db $08,$C7,$C7,$92,$18,$93,$08,$C7
    db $C7,$93,$18,$95,$08,$95,$90,$8F
    db $18,$8E,$08,$C6,$C7,$93,$18,$C6
    db $08,$C7,$C7,$98,$18,$D1,$08,$D2
    db $C7,$D1,$18,$D1,$08,$D2,$C7,$D1
    db $18,$D1,$08,$D2,$C7,$D1,$D1,$C7
    db $D1,$D2,$D1,$D1,$18,$D2,$08,$C6
    db $C7,$D2,$18,$C6,$08,$C7,$C7,$D2
    db $DA,$04,$DB,$0A,$DE,$22,$19,$38
    db $18,$4D,$B4,$08,$C7,$C7,$B4,$18
    db $B4,$08,$C7,$C7,$B7,$18,$B7,$08
    db $C7,$C7,$B7,$18,$B7,$C7,$00,$DA
    db $04,$DB,$08,$DE,$20,$18,$36,$18
    db $4D,$A4,$08,$C7,$C7,$A4,$18,$A4
    db $08,$C7,$C7,$A7,$18,$A7,$08,$C7
    db $C7,$A7,$18,$A7,$C7,$DA,$04,$DB
    db $0C,$DE,$21,$1A,$37,$18,$4D,$AD
    db $08,$C7,$C7,$AD,$18,$AD,$08,$C7
    db $C7,$AF,$18,$AF,$08,$C7,$C7,$AF
    db $18,$AF,$C7,$DA,$04,$DB,$0A,$DE
    db $22,$18,$36,$18,$4D,$A9,$08,$C7
    db $C7,$A9,$18,$A9,$08,$C7,$C7,$AB
    db $18,$AB,$08,$C7,$C7,$AB,$18,$AB
    db $C7,$DA,$04,$DB,$0F,$08,$4D,$C7
    db $C7,$9A,$18,$9A,$08,$C7,$C7,$9A
    db $18,$9A,$08,$C7,$C7,$9F,$18,$9F
    db $08,$C7,$C7,$C7,$18,$7D,$9F,$DA
    db $04,$DB,$0F,$08,$4C,$C7,$C7,$8E
    db $18,$8E,$08,$C7,$C7,$8E,$18,$8E
    db $08,$C7,$C7,$93,$18,$93,$08,$C7
    db $C7,$C7,$18,$7E,$93,$DA,$08,$DB
    db $0A,$DE,$22,$19,$38,$08,$5F,$C7
    db $C7,$8E,$18,$8E,$08,$C7,$C7,$8E
    db $18,$8E,$08,$C7,$C7,$93,$18,$93
    db $08,$C7,$C7,$C7,$18,$7F,$93,$DA
    db $00,$DB,$0A,$08,$6C,$C7,$C7,$D0
    db $18,$D0,$08,$C7,$C7,$D0,$18,$D0
    db $08,$C7,$C7,$D0,$18,$D0,$C7,$08
    db $D0,$DB,$14,$08,$D1,$D1,$DA,$06
    db $DB,$0A,$DE,$22,$19,$38,$08,$6F
    db $B4,$C7,$B7,$B9,$C7,$24,$B7,$0C
    db $C7,$08,$B9,$BB,$C7,$BC,$BB,$BA
    db $24,$B9,$0C,$C7,$08,$B3,$B4,$C7
    db $B7,$B9,$C7,$24,$B7,$0C,$C7,$08
    db $B8,$B9,$C7,$BA,$B9,$B8,$24,$B7
    db $0C,$C7,$08,$B8,$00,$08,$B9,$C7
    db $BB,$BC,$C7,$24,$B9,$0C,$C7,$08
    db $B8,$B7,$C7,$B8,$B9,$C7,$24,$C0
    db $0C,$C7,$08,$C7,$00,$18,$91,$08
    db $C7,$C7,$91,$18,$92,$08,$C7,$C7
    db $92,$18,$93,$08,$C7,$C7,$93,$18
    db $95,$08,$C7,$C7,$95,$DA,$04,$DB
    db $0A,$DE,$22,$19,$38,$18,$5D,$C0
    db $08,$C7,$C7,$C0,$E3,$78,$18,$18
    db $C0,$08,$C7,$C7,$C3,$18,$C3,$08
    db $C7,$C7,$C3,$18,$C3,$C3,$00,$DA
    db $04,$DB,$0A,$DE,$22,$19,$38,$18
    db $5D,$C0,$08,$C7,$C7,$C0,$18,$C0
    db $08,$C7,$C7,$C3,$18,$C3,$08,$C7
    db $C7,$C3,$18,$C3,$C3,$00,$DA,$04
    db $DB,$08,$DE,$20,$18,$36,$18,$5D
    db $A4,$08,$C7,$C7,$A4,$18,$A4,$08
    db $C7,$C7,$A7,$18,$A7,$08,$C7,$C7
    db $A7,$18,$A7,$A7,$DA,$04,$DB,$0C
    db $DE,$21,$1A,$37,$18,$5D,$B9,$08
    db $C7,$C7,$B9,$18,$B9,$08,$C7,$C7
    db $BB,$18,$BB,$08,$C7,$C7,$BB,$18
    db $BB,$BB,$DA,$04,$DB,$0A,$DE,$22
    db $18,$36,$18,$5D,$A9,$08,$C7,$C7
    db $A9,$18,$A9,$08,$C7,$C7,$AB,$18
    db $AB,$08,$C7,$C7,$AB,$18,$AB,$AB
    db $DA,$04,$DB,$0F,$08,$5D,$C7,$C7
    db $9A,$18,$9A,$08,$C7,$C7,$9A,$18
    db $9A,$08,$C7,$C7,$9F,$18,$9F,$08
    db $C7,$C7,$9F,$08,$7D,$C7,$C7,$9F
    db $DA,$04,$DB,$0F,$08,$5C,$C7,$C7
    db $8E,$18,$8E,$08,$C7,$C7,$8E,$18
    db $8E,$08,$C7,$C7,$93,$18,$93,$08
    db $C7,$C7,$93,$08,$7E,$C7,$C7,$93
    db $DA,$08,$DB,$0A,$DE,$22,$19,$38
    db $08,$5F,$C7,$C7,$8E,$18,$8E,$08
    db $C7,$C7,$8E,$18,$8E,$08,$C7,$C7
    db $93,$18,$93,$08,$C7,$C7,$C7,$08
    db $7F,$C7,$C7,$93,$DA,$00,$DB,$0A
    db $08,$6C,$C7,$C7,$D0,$18,$D0,$08
    db $C7,$C7,$D0,$18,$D0,$08,$C7,$C7
    db $D0,$18,$D0,$C7,$08,$D0,$DB,$14
    db $08,$D1,$D1,$DA,$04,$DE,$14,$19
    db $30,$DB,$0A,$08,$4F,$B9,$C6,$B7
    db $B9,$C6,$24,$B7,$0C,$C6,$08,$B9
    db $BB,$C6,$C7,$BB,$C6,$24,$B9,$0C
    db $C6,$08,$C6,$B9,$C6,$B7,$B9,$C6
    db $24,$B7,$0C,$C6,$08,$B8,$B9,$C6
    db $C7,$B9,$C6,$24,$B7,$0C,$C6,$08
    db $B8,$DE,$16,$18,$30,$DB,$0A,$08
    db $4E,$AD,$C6,$AB,$AD,$C6,$24,$AB
    db $0C,$C6,$08,$AD,$AF,$C6,$C7,$AF
    db $C6,$24,$AD,$0C,$C6,$08,$C6,$AD
    db $C6,$AB,$AD,$C6,$24,$AB,$0C,$C7
    db $08,$AC,$AD,$C6,$C7,$AD,$C6,$24
    db $AB,$0C,$C6,$08,$AC,$00,$DE,$15
    db $19,$31,$DB,$08,$08,$4E,$A8,$C6
    db $A4,$A8,$C6,$24,$A8,$0C,$C6,$08
    db $A8,$AB,$C6,$C7,$AB,$C6,$24,$A7
    db $0C,$C6,$08,$C6,$A6,$C6,$A6,$A6
    db $C6,$24,$A6,$0C,$C6,$08,$A6,$A8
    db $C6,$C7,$A8,$C6,$24,$A8,$0C,$C6
    db $08,$A8,$DA,$06,$DB,$0C,$DE,$14
    db $1A,$30,$08,$4E,$A4,$C6,$A4,$A4
    db $C6,$24,$A4,$0C,$C6,$08,$A4,$A7
    db $C6,$C7,$A7,$C6,$24,$A3,$0C,$C6
    db $08,$C6,$A2,$C6,$A2,$A2,$C6,$24
    db $A2,$0C,$C6,$08,$A2,$A5,$C6,$C7
    db $A5,$C6,$24,$A5,$0C,$C6,$08,$A5
    db $08,$B9,$C6,$BB,$BC,$C6,$24,$B9
    db $0C,$C6,$08,$B8,$B7,$C6,$B8,$B9
    db $C6,$24,$C0,$0C,$C6,$08,$C6,$00
    db $08,$A9,$C6,$A9,$AD,$C6,$24,$AA
    db $0C,$C6,$08,$A9,$A8,$C6,$A8,$A8
    db $C6,$24,$AB,$0C,$C6,$08,$C6,$08
    db $AD,$C6,$AF,$B0,$C6,$24,$AD,$0C
    db $C6,$08,$AC,$AB,$C6,$AC,$AD,$C6
    db $24,$B4,$0C,$C6,$08,$C6,$00,$DA
    db $04,$DB,$0C,$DE,$22,$18,$14,$08
    db $5C,$A4,$C6,$A4,$A9,$C6,$24,$A4
    db $0C,$C6,$08,$A4,$A4,$C6,$A4,$A4
    db $C6,$24,$A5,$0C,$C6,$08,$C6,$DA
    db $04,$DB,$0A,$DE,$22,$19,$38,$60
    db $5E,$BC,$C6,$DA,$01,$10,$9F,$C6
    db $C6,$C6,$AF,$C6,$60,$C6,$C6,$00
    db $DA,$04,$DB,$08,$DE,$20,$18,$36
    db $60,$5D,$B4,$C6,$DA,$01,$10,$C7
    db $A3,$C6,$C6,$C6,$B3,$60,$C6,$C6
    db $DA,$04,$DB,$0C,$DE,$21,$1A,$37
    db $60,$5D,$AB,$C6,$DA,$01,$10,$C7
    db $C7,$A7,$C6,$C6,$C6,$60,$B7,$C6
    db $DA,$04,$DB,$0A,$DE,$22,$18,$36
    db $60,$5D,$A4,$C6,$DA,$01,$10,$C7
    db $C7,$C7,$AB,$C6,$C6,$60,$C6,$C6
    db $DA,$04,$DB,$0F,$10,$5D,$A4,$C7
    db $A4,$A2,$C7,$A2,$A1,$C7,$A1,$A0
    db $C7,$A0,$60,$9F,$9B,$C6,$DA,$0D
    db $DB,$0F,$10,$5D,$9C,$C7,$9C,$9C
    db $C7,$9C,$98,$C7,$98,$98,$C7,$98
    db $60,$97,$97,$C6,$DA,$08,$DB,$0A
    db $DE,$22,$19,$38,$10,$5D,$98,$C7
    db $98,$96,$C7,$96,$95,$C7,$95,$94
    db $C7,$94,$60,$93,$93,$C6
.end
    
    dw $0000                                ;               | Stop uploading data
    dw $0500
    
    db $E8,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00

DATA_03FDE0:
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
