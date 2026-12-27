ORG $018000

DATA_018000:
    db $80,$40,$20,$10,$08,$04,$02,$01

is_touching_obj_side_018008:
    LDA.w SpriteBlocked_1588,X              ;$018008 |
    AND.b #$03                              ;$01800B |
    RTS                                     ;$01800D |

is_on_ground_01800E:
    LDA.w SpriteBlocked_1588,X              ;$01800E |
    AND.b #$04                              ;$018011 |
    RTS                                     ;$018013 |

is_touching_ceiling_018014:
    LDA.w SpriteBlocked_1588,X              ;$018014 |
    AND.b #$08                              ;$018017 |
    RTS                                     ;$018019 |

update_y_no_gravity_01801A:
    PHB
    PHK                                     ;$01801B |
    PLB                                     ;$01801C |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01801D |
    PLB                                     ;$018020 |
    RTL                                     ;$018021 |

update_x_no_gravity_018022:
    PHB
    PHK                                     ;$018023 |
    PLB                                     ;$018024 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$018025 |
    PLB                                     ;$018028 |
    RTL                                     ;$018029 |

update_sprite_pos_01802A:
    PHB
    PHK                                     ;$01802B |
    PLB                                     ;$01802C |
    JSR update_sprite_pos_019032            ;$01802D |
    PLB                                     ;$018030 |
    RTL                                     ;$018031 |

sprite_sprite_interact_018032:
    PHB
    PHK                                     ;$018033 |
    PLB                                     ;$018034 |
    JSR subsprite_sprite_interact_01A40D    ;$018035 |
    PLB                                     ;$018038 |
    RTL                                     ;$018039 |

sprite_vs_sprite_or_mario_01803A:
    PHB
    PHK                                     ;$01803B |
    PLB                                     ;$01803C |
    JSR sprite_vs_sprite_or_mario_018FC1    ;$01803D |
    PLB                                     ;$018040 |
    RTL                                     ;$018041 |

generic_spr_gfx_rt_0_018042:
    PHB
    PHK                                     ;$018043 |
    PLB                                     ;$018044 |
    JSR draw_4_8x8_sprite_019CF3            ;$018045 |
    PLB                                     ;$018048 |
    RTL                                     ;$018049 |

invert_accumulator_01804A:
    EOR.b #$FF                              ;$01804A |
    INC A                                   ;$01804C |
    RTS                                     ;$01804D |

try_create_smoke_01804E:
    LDA.w SpriteBlocked_1588,X              ;$018051 |\
    BEQ return_018072                       ;$018051 |/ return if sprite is not blocked
    LDA.b Frame_13                          ;$018053 |
    AND.b #$03                              ;$018055 |\ if frame is not a multiple of 4
    ORA.b LevelIsSlippery_86                ;$018057 || or level is slippery
    BNE return_018072                       ;$018059 |/ return 
    LDA.b #$04                              ;$01805B |
    STA $00                                 ;$01805D |
    LDA.b #$0A                              ;$01805F |
    STA $01                                 ;$018061 |
; Input:
; $00: X offset for smoke spawn position
; $01: Y offset for smoke spawn position 
try_create_smoke_018063:
    JSR is_spr_offscreen_0180CB             ;$018063 |
    BNE return_018072                       ;$018066 | return if offscreen
    LDY.b #$03                              ;$018068 | Y: smoke sprite slot
-   LDA.w SmokeSprNumber_17C0,Y             ;$01806A |\
    BEQ create_feet_smoke_018073            ;$01806D || create smoke if found an empty slot
    DEY                                     ;$01806F ||
    BPL -                                   ;$018070 |/
return_018072:
    RTS                                     ;$018072 |

create_feet_smoke_018073:
    LDA.b #!FeetSmoke_03                    ;$018073 |
    STA.w SmokeSprNumber_17C0,Y             ;$018075 |
    LDA.b SpriteXPosLow_E4,X                ;$018078 |
    ADC $00                                 ;$01807A | apply X offset
    STA.w SmokeSprXPos_17C8,Y               ;$01807C |
    LDA.b SpriteYPosLow_D8,X                ;$01807F |
    ADC $01                                 ;$018081 | apply Y offset
    STA.w SmokeSprYPos_17C4,Y               ;$018083 |
    LDA.b #$13                              ;$018086 |
    STA.w SmokeSprTimer_17CC,Y              ;$018088 |
    RTS                                     ;$01808B |

standard_and_cluster_sprites_01808C:
    PHB
    PHK                                     ;$01808D |
    PLB                                     ;$01808E |
    LDA.w CarryingFlagMirror_148F           ;$01808F |\
    STA.w CarryingFlag_1470                 ;$018092 || Refresh/mirror some addresses:
    STZ.w CarryingFlagMirror_148F           ;$018095 || - Carrying something flag
    STZ.w OnSolidSprite_1471                ;$018098 || - Standing on top of a sprite flag
    STZ.w PlayerInCloud_18C2                ;$01809B || - Riding cloud flag
    LDA.w YoshiSlot_18DF                    ;$01809E || - Yoshi's sprite slot
    STA.w YoshiSlotMirror_18E2              ;$0180A1 ||
    STZ.w YoshiSlot_18DF                    ;$0180A4 |/
    LDX.b #$0B                              ;$0180A7 | X: current slot
-   STX.w CurrentSprite_15E9                ;$0180A9 |\
    JSR process_OAM_index_and_timers_0180D2 ;$0180AC ||
    JSR handle_sprite_018126                ;$0180AF ||
    DEX                                     ;$0180B2 ||
    BPL -                                   ;$0180B3 |/
    LDA.w RunClusterSprites_18B8            ;$0180B5 |\
    BEQ +                                   ;$0180B8 || flag for running Cluster Sprites
    JSL cluster_sprites_02F808              ;$0180BA |/
+   LDA.w YoshiSlot_18DF                    ;$0180BE |\
    BNE +                                   ;$0180C1 || Reset some Yoshi-related flags if no Yoshi exists anymore
    STZ.w RidingYoshi_187A                  ;$0180C3 ||
    STZ.w PlayerYOffset_188B                ;$0180C6 |/
+   PLB                                     ;$0180C9 |
    RTL                                     ;$0180CA |

; Returns Z flag: set if sprite is on-screen, clear if offscreen
; A: combined horizontal and vertical offscreen flags
is_spr_offscreen_0180CB:
    LDA.w SpriteOffscreenX_15A0,X           ;$0180CB |
    ORA.w SpriteOffscreenVert_186C,X        ;$0180CE |
    RTS                                     ;$0180D1 |

process_OAM_index_and_timers_0180D2:
    PHX
    TXA                                     ;$0180D3 |
    LDX.w SpriteMemorySetting_1692          ;$0180D4 |
    CLC                                     ;$0180D7 |
    ADC.l DATA_07F0B4,X                     ;$0180D8 |
    TAX                                     ;$0180DC |
    LDA.l DATA_07F000,X                     ;$0180DD |
    PLX                                     ;$0180E1 |
    STA.w SpriteOAMIndex_15EA,X             ;$0180E2 |
    LDA.w SpriteStatus_14C8,X               ;$0180E5 |
    BEQ .return_018126                      ;$0180E8 |
    LDA.b SpriteLock_9D                     ;$0180EA |\
    BNE .return_018126                      ;$0180EC || Decrement timers if:
    LDA.w SpriteStun_1540,X                 ;$0180EE || - animation/sprites not locked
    BEQ +                                   ;$0180F1 || - sprite status not zero
    DEC.w SpriteStun_1540,X                 ;$0180F3 || - timer not zero
+   LDA.w SpritePlayerContact_154C,X        ;$0180F6 ||
    BEQ +                                   ;$0180F9 ||
    DEC.w SpritePlayerContact_154C,X        ;$0180FB ||
+   LDA.w SpriteLava_1558,X                 ;$0180FE ||
    BEQ +                                   ;$018101 ||
    DEC.w SpriteLava_1558,X                 ;$018103 ||
+   LDA.w SpriteSprContact_1564,X           ;$018106 ||
    BEQ +                                   ;$018109 ||
    DEC.w SpriteSprContact_1564,X           ;$01810B ||
+   LDA.w SpriteDisableTimer_1FE2,X         ;$01810E ||
    BEQ +                                   ;$018111 ||
    DEC.w SpriteDisableTimer_1FE2,X         ;$018113 ||
+   LDA.w SpriteTurnTimer_15AC,X            ;$018116 ||
    BEQ +                                   ;$018119 ||
    DEC.w SpriteTurnTimer_15AC,X            ;$01811B ||
+   LDA.w Sprite_163E,X                     ;$01811E ||
    BEQ .return_018126                      ;$018121 ||
    DEC.w Sprite_163E,X                     ;$018123 |/
.return_018126:
    RTS                                     ;$018126 |

handle_sprite_018126:
    LDA.w SpriteStatus_14C8,X               ;$018127 |
    BEQ .erase_sprite_018151                ;$01812A |
    CMP.b #!StatusNormal_08                 ;$01812C |
    BNE +                                   ;$01812E |
    JMP call_sprite_main_0185C3             ;$018130 |

+   JSL execute_pointer_0086DF              ;$018133 |

.sprite_status_pointers:
    dw .erase_sprite_018151                 ;$018137 | 0 empty slot, unreachable
    dw initialize_sprite_018172             ;$018139 | 1
    dw handle_killed_sprite_falling_019AA2  ;$01813B | 2
    dw handle_smushed_sprite_019AE4         ;$01813D | 3
    dw handle_spin_killed_sprite_019A52     ;$01813F | 4
    dw handle_lava_killed_sprite_019A7B     ;$018141 | 5
    dw handle_sprite_level_end_01816D       ;$018143 | 6
    dw .return_018156                       ;$018145 | 7 inside Yoshi's mouth
    dw return_0185C2                        ;$018147 | 8 normal status, unreachable
    dw handle_carryable_sprite_01953C       ;$018149 | 9
    dw handle_kicked_sprite_019913          ;$01814B | A
    dw handle_carried_sprite_019F71         ;$01814D | B
    dw handle_goal_powerup_018157           ;$01814F | C

.erase_sprite_018151:
    LDA.b #!NoRespawn_FF                    ;$018151 | GLITCH: if the slot of an erased sprite is replaced immediately by another sprite
    STA.w SpriteLoadIndex_161A,X            ;$018153 |  then the load index is not erased
.return_018156:
    RTS                                     ;$018156 |

handle_goal_powerup_018157:
    JSR call_sprite_main_0185C3             ;$018157 |
    JSR handle_sprite_offscreen_01AC31      ;$01815A |
    JSR update_sprite_pos_019032            ;$01815D |
    DEC.b SpriteYSpeed_AA,X                 ;$018160 |
    DEC.b SpriteYSpeed_AA,X                 ;$018162 |
    JSR is_on_ground_01800E                 ;$018164 |
    BEQ +                                   ;$018167 |
    JSR set_some_y_speed_019A04             ;$018169 |
+   RTS                                     ;$01816C |

handle_sprite_level_end_01816D:
    JSL level_end_spr_coins_00FBAC          ;$01816D |
    RTS                                     ;$018171 |

initialize_sprite_018172:
    LDA.b #!StatusNormal_08                 ;$018172 |
    STA.w SpriteStatus_14C8,X               ;$018174 |
    LDA.b SpriteNumber_9E,X                 ;$018177 |
    JSL execute_pointer_0086DF              ;$018179 |

.sprite_init_pointers:
    dw init_standard_sprite_018575          ;$01817D | 00 Green Koopa Troopa without shell
    dw init_standard_sprite_018575          ;$01817F | 01 Red Koopa Troopa without shell
    dw init_standard_sprite_018575          ;$018181 | 02 Blue Koopa Troopa without shell
    dw init_standard_sprite_018575          ;$018183 | 03 Yellow Koopa Troopa without shell
    dw init_standard_sprite_018575          ;$018185 | 04 Green Koopa Troopa
    dw init_standard_sprite_018575          ;$018187 | 05 Red Koopa Troopa
    dw init_standard_sprite_018575          ;$018189 | 06 Blue Koopa Troopa
    dw init_standard_sprite_018575          ;$01818B | 07 Yellow Koopa Troopa
    dw init_standard_sprite_018575          ;$01818D | 08 Green Koopa Troopa flying left
    dw init_green_bounce_koopa_01856E       ;$01818F | 09 Green Koopa Troopa bouncing
    dw init_standard_sprite_018575          ;$018191 | 0A Red Koopa Troopa flying vertically
    dw init_standard_sprite_018575          ;$018193 | 0B Red Koopa Troopa flying horizontally
    dw init_standard_sprite_018575          ;$018195 | 0C Yellow Koopa Troopa with wings
    dw init_bomb_01855D                     ;$018197 | 0D Bob-Omb
    dw init_keyhole_01E1B8                  ;$018199 | 0E Keyhole
    dw init_standard_sprite_018575          ;$01819B | 0F Goomba
    dw init_standard_sprite_018575          ;$01819D | 10 Bouncing Goomba with wings
    dw init_standard_sprite_018575          ;$01819F | 11 Buzzy Beetle
    dw init_unused_01F875                   ;$0181A1 | 12 Unused
    dw init_standard_sprite_018575          ;$0181A3 | 13 Spiny
    dw init_standard_sprite_018575          ;$0181A5 | 14 Spiny falling
    dw return_01B011                        ;$0181A7 | 15 Cheep Cheep swimming horizontally
    dw init_vertical_fish_01B00B            ;$0181A9 | 16 Cheep Cheep swimming vertically
    dw init_fish_01B014                     ;$0181AB | 17 Cheep Cheep flying
    dw init_fish_01B014                     ;$0181AD | 18 Cheep Cheep jumping to surface
    dw init_message_side_exit_0183D9        ;$0181AF | 19 Display text from level message 1
    dw init_piranha_0185B0                  ;$0181B1 | 1A Classic Piranha Plant
    dw return_0185C2                        ;$0181B3 | 1B Bouncing Football in place.
    dw init_bullet_bill_0184DD              ;$0181B5 | 1C Bullet Bill
    dw init_standard_sprite_018575          ;$0181B7 | 1D Hopping flame
    dw init_lakitu_01846B                   ;$0181B9 | 1E Lakitu
    dw init_magikoopa_01BDB8                ;$0181BB | 1F Magikoopa
    dw return_018583                        ;$0181BD | 20 Magikoopa's magic
    dw face_mario_01857C                    ;$0181BF | 21 Moving coin
    dw init_vertical_net_koopa_01B948       ;$0181C1 | 22 Green vertical net Koopa
    dw init_vertical_net_koopa_01B948       ;$0181C3 | 23 Red vertical net Koopa
    dw init_horizontal_net_koopa_01B93A     ;$0181C5 | 24 Green horizontal net Koopa
    dw init_horizontal_net_koopa_01B93A     ;$0181C7 | 25 Red horizontal net Koopa
    dw init_thwomp_01AE96                   ;$0181C9 | 26 Thwomp
    dw return_01AEA2                        ;$0181CB | 27 Thwimp
    dw init_boo_big_boo_01F884              ;$0181CD | 28 Big Boo
    dw init_koopa_kid_01CD2F                ;$0181CF | 29 Koopa Kid
    dw init_down_piranha_01859A             ;$0181D1 | 2A Upside-down Piranha Plant
    dw return_0185C2                        ;$0181D3 | 2B Sumo Brother's lightning
    dw init_yoshi_egg_018339                ;$0181D5 | 2C Yoshi egg
    dw init_key_baby_yoshi_018434           ;$0181D7 | 2D Baby Yoshi
    dw init_spike_top_0183F2                ;$0181D9 | 2E Spike Top
    dw return_0185C2                        ;$0181DB | 2F Portable springboard
    dw face_mario_01857C                    ;$0181DD | 30 Dry Bones that throws bones
    dw face_mario_01857C                    ;$0181DF | 31 Bony Beetle
    dw face_mario_01857C                    ;$0181E1 | 32 Dry Bones that stays on ledges
    dw init_podoboo_01E04F                  ;$0181E3 | 33 Podoboo/vertical fireball
    dw return_0185C2                        ;$0181E5 | 34 Boss fireball
    dw init_yoshi_0183DF                    ;$0181E7 | 35 Yoshi
    dw return_0185C2                        ;$0181E9 | 36 Unused
    dw init_boo_big_boo_01F884              ;$0181EB | 37 Boo
    dw init_eerie_01F87C                    ;$0181ED | 38 Eerie that moves straight
    dw init_eerie_01F87C                    ;$0181EF | 39 Eerie that moves in a wave
    dw init_urchin_01841A                   ;$0181F1 | 3A Urchin that moves a fixed distance
    dw init_urchin_01841A                   ;$0181F3 | 3B Urchin that moves between walls
    dw init_urchin_follows_walls_018404     ;$0181F5 | 3C Urchin that follows walls
    dw init_rip_van_fish_018431             ;$0181F7 | 3D Rip Van Fish
    dw init_pswitch_01844D                  ;$0181F9 | 3E P-switch
    dw return_0185C2                        ;$0181FB | 3F Para-Goomba
    dw return_0185C2                        ;$0181FD | 40 Para-Bomb
    dw return_01843D                        ;$0181FF | 41 Dolphin that swims and jumps in one direction
    dw return_01843D                        ;$018201 | 42 Dolphin that swims and jumps back and forth
    dw return_01843D                        ;$018203 | 43 Dolphin that swims and jumps up and down
    dw return_01843D                        ;$018205 | 44 Torpedo Ted
    dw return_0185C2                        ;$018207 | 45 Directional coins
    dw init_diggin_chuck_018508             ;$018209 | 46 Diggin' Chuck
    dw return_0183EE                        ;$01820B | 47 Swimming/jumping fish
    dw return_0183EE                        ;$01820D | 48 Diggin' Chuck's rock
    dw init_growing_pipe_018381             ;$01820F | 49 Growing/shrinking pipe
    dw return_0183EE                        ;$018211 | 4A Goal Point Question Sphere
    dw init_piranha_0185B0                  ;$018213 | 4B Pipe-dwelling Lakitu
    dw init_exploding_block_0183A4          ;$018215 | 4C Exploding block
    dw init_monty_mole_0184CE               ;$018217 | 4D Monty Mole, ground-dwelling
    dw init_monty_mole_0184CE               ;$018219 | 4E Monty Mole, ledge-dwelling
    dw init_piranha_0185B0                  ;$01821B | 4F Jumping Piranha Plant
    dw init_piranha_0185B0                  ;$01821D | 50 Jumping Piranha Plant that spits fireballs
    dw face_mario_01857C                    ;$01821F | 51 Ninji
    dw init_moving_ledge_018890             ;$018221 | 52 Moving hole in ghost house ledge
    dw return_0185C2                        ;$018223 | 53 Throw block sprite
    dw init_climbing_door_01BA87            ;$018225 | 54 Revolving door for climbing net
    dw init_checkerboard_plat_01B25E        ;$018227 | 55 Checkerboard platform, horizontal
    dw return_01B25D                        ;$018229 | 56 Flying rock platform, horizontal
    dw init_checkerboard_plat_01B25E        ;$01822B | 57 Checkerboard platform, vertical
    dw return_01B25D                        ;$01822D | 58 Flying rock platform, vertical
    dw return_01B267                        ;$01822F | 59 Turn block bridge, horizontal and vertical
    dw return_01B267                        ;$018231 | 5A Turn block bridge, horizontal
    dw init_floating_plat_01B236            ;$018233 | 5B Floating brown platform
    dw init_falling_plat_01B22B             ;$018235 | 5C Floating checkerboard platform
    dw init_floating_plat_01B236            ;$018237 | 5D Small orange floating platform
    dw init_orange_plat_01B22E              ;$018239 | 5E Large orange floating platform
    dw init_brown_chain_plat_01C74A         ;$01823B | 5F Swinging brown platform
    dw return_01AE90                        ;$01823D | 60 Flat switch palace switch
    dw init_floating_skull_0187D9           ;$01823F | 61 Floating skulls
    dw init_line_brown_plat_01D711          ;$018241 | 62 Brown line-guided platform
    dw init_brown_check_line_plat_01D6D2    ;$018243 | 63 Brown/checkered line-guided platform
    dw init_line_rope_01D6C4                ;$018245 | 64 Line-guided rope mechanism
    dw init_line_guided_sprite_01D6ED       ;$018247 | 65 Chainsaw (line-guided)
    dw init_line_guided_sprite_01D6ED       ;$018249 | 66 Upside-down chainsaw (line-guided)
    dw init_line_guided_sprite_01D6ED       ;$01824B | 67 Grinder, line-guided
    dw init_line_guided_sprite_01D6ED       ;$01824D | 68 Fuzzy, line-guided
    dw return_01D6C3                        ;$01824F | 69 Unused
    dw return_0185C2                        ;$018251 | 6A Coin game cloud
    dw return_01843D                        ;$018253 | 6B Wall springboard (left wall)
    dw init_right_wall_springboard_01843E   ;$018255 | 6C Wall springboard (right wall)
    dw return_0185C2                        ;$018257 | 6D Invisible solid block
    dw init_dinos_018558                    ;$018259 | 6E Dino-Rhino
    dw init_dinos_018558                    ;$01825B | 6F Dino-Torch
    dw init_pokey_01854A                    ;$01825D | 70 Pokey
    dw init_super_koopa_018528              ;$01825F | 71 Super Koopa with red cape
    dw init_super_koopa_018528              ;$018261 | 72 Super Koopa with yellow cape
    dw init_super_koopa_feather_01852E      ;$018263 | 73 Super Koopa on the ground
    dw init_powerup_01858B                  ;$018265 | 74 Mushroom
    dw init_powerup_01858B                  ;$018267 | 75 Flower
    dw init_powerup_01858B                  ;$018269 | 76 Star
    dw init_powerup_01858B                  ;$01826B | 77 Feather
    dw init_powerup_01858B                  ;$01826D | 78 1-Up mushroom
    dw return_018583                        ;$01826F | 79 Growing vine
    dw return_018583                        ;$018271 | 7A Firework
    dw init_goal_tape_01C075                ;$018273 | 7B Goal tape
    dw return_0185C2                        ;$018275 | 7C Peach (after Bowser fight)
    dw return_0185C2                        ;$018277 | 7D P-Balloon
    dw return_0185C2                        ;$018279 | 7E Flying red coin / Yoshi Wings
    dw return_0185C2                        ;$01827B | 7F Flying golden mushroom
    dw init_key_baby_yoshi_018434           ;$01827D | 80 Key
    dw init_changing_item_01843B            ;$01827F | 81 Changing item
    dw init_bonus_game_01DDAC               ;$018281 | 82 Bonus game sprite
    dw init_flying_block_01AD59             ;$018283 | 83 Flying question block that flies left
    dw init_flying_block_01AD59             ;$018285 | 84 Flying question block that flies back and forth
    dw return_0185C2                        ;$018287 | 85 Unused
    dw init_wiggler_018829                  ;$018289 | 86 Wiggler
    dw return_0185C2                        ;$01828B | 87 Lakitu's cloud
    dw init_winged_cage_01886F              ;$01828D | 88 Winged cage (unused)
    dw return_01843D                        ;$01828F | 89 Layer 3 Smash
    dw return_0185C2                        ;$018291 | 8A Yoshi's House bird
    dw return_0185C2                        ;$018293 | 8B Puff of smoke from Yoshi's House
    dw init_message_side_exit_0183D9        ;$018295 | 8C Side exit enabler
    dw return_0185C2                        ;$018297 | 8D Ghost house exit sign and door
    dw return_0185C2                        ;$018299 | 8E Invisible "Warp Hole"
    dw init_scale_plats_0183B5              ;$01829B | 8F Scale platforms
    dw face_mario_01857C                    ;$01829D | 90 Large green gas bubble
    dw return_018869                        ;$01829F | 91 Chargin' Chuck
    dw init_chuck_018504                    ;$0182A1 | 92 Splittin' Chuck
    dw init_chuck_018504                    ;$0182A3 | 93 Bouncin' Chuck
    dw init_whistlin_chuck_018500           ;$0182A5 | 94 Whistlin' Chuck
    dw init_clappin_chuck_0184E9            ;$0182A7 | 95 Clappin' Chuck
    dw return_018869                        ;$0182A9 | 96 Unused
    dw init_puntin_chuck_0184FC             ;$0182AB | 97 Puntin' Chuck
    dw init_pitchin_chuck_0184ED            ;$0182AD | 98 Pitchin' Chuck
    dw return_0183EE                        ;$0182AF | 99 Volcano Lotus
    dw init_sumo_brother_018373             ;$0182B1 | 9A Sumo Brother
    dw init_hammer_brother_0187A7           ;$0182B3 | 9B Amazing Flying Hammer Brother
    dw return_0185C2                        ;$0182B5 | 9C Flying gray blocks for Hammer Brother
    dw init_bubble_spr_018564               ;$0182B7 | 9D Sprite in a bubble
    dw init_ball_n_chain_018396             ;$0182B9 | 9E Ball 'n' Chain
    dw init_banzai_018387                   ;$0182BB | 9F Banzai Bill
    dw init_bowser_scene_01836E             ;$0182BD | A0 Bowser battle activator
    dw return_0185C2                        ;$0182BF | A1 Bowser's "bowling ball"
    dw return_0185C2                        ;$0182C1 | A2 Mecha-Koopa
    dw init_grey_chain_plat_01839A          ;$0182C3 | A3 Rotating gray platform
    dw init_float_spk_ball_01B216           ;$0182C5 | A4 Floating spike ball
    dw init_fuzzy_sparky_hothead_01840B     ;$0182C7 | A5 Wall-following Sparky/Fuzzy
    dw init_fuzzy_sparky_hothead_01840B     ;$0182C9 | A6 Hothead
    dw return_0185C2                        ;$0182CB | A7 Iggy's ball projectile
    dw return_0185C2                        ;$0182CD | A8 Blargg
    dw init_reznor_018789                   ;$0182CF | A9 Reznor
    dw init_fishbone_01858E                 ;$0182D1 | AA Fishbone
    dw face_mario_01857C                    ;$0182D3 | AB Rex
    dw init_wood_spike_down_01835B          ;$0182D5 | AC Wooden spike pointing down
    dw init_wood_spike_up_01836B            ;$0182D7 | AD Wooden spike pointing up
    dw return_0185C2                        ;$0182D9 | AE Fishin' Boo
    dw return_0185C2                        ;$0182DB | AF Boo Block
    dw init_reflecting_spr_01834E           ;$0182DD | B0 Reflecting stream of Boo Buddies
    dw init_create_eat_block_0184D6         ;$0182DF | B1 Creating/eating block
    dw return_0185C2                        ;$0182E1 | B2 Falling spike
    dw init_bowsers_fire_018584             ;$0182E3 | B3 Bowser statue fireball
    dw face_mario_01857C                    ;$0182E5 | B4 Grinder that moves on the ground
    dw return_0185C2                        ;$0182E7 | B5 Unused
    dw init_reflecting_spr_01834E           ;$0182E9 | B6 Reflecting fireball
    dw return_0185C2                        ;$0182EB | B7 Carrot Top Lift, upper right
    dw return_0185C2                        ;$0182ED | B8 Carrot Top Lift, upper left
    dw return_0185C2                        ;$0182EF | B9 Info Box
    dw init_timed_lift_018326               ;$0182F1 | BA Timed Lift
    dw return_0185C2                        ;$0182F3 | BB Moving castle block
    dw init_bowser_statue_018314            ;$0182F5 | BC Bowser statue
    dw init_sliding_koopa_01837D            ;$0182F7 | BD Sliding Koopa
    dw return_0185C2                        ;$0182F9 | BE Swooper
    dw face_mario_01857C                    ;$0182FB | BF Mega Mole
    dw init_grey_lava_plat_01830F           ;$0182FD | C0 Sinking gray platform on lava
    dw init_monty_mole_0184CE               ;$0182FF | C1 Flying gray turn blocks
    dw face_mario_01857C                    ;$018301 | C2 Blurp
    dw face_mario_01857C                    ;$018303 | C3 Porcu-Puffer
    dw return_0185C2                        ;$018305 | C4 Gray platform that falls
    dw face_mario_01857C                    ;$018307 | C5 Big Boo Boss
    dw return_018313                        ;$018309 | C6 Spotlight/dark room sprite
    dw return_0185C2                        ;$01830B | C7 Invisible mushroom
    dw return_0185C2                        ;$01830D | C8 Light switch for dark room

init_grey_lava_plat_01830F:
    INC.b SpriteYPosLow_D8,X                ;$01830F |
    INC.b SpriteYPosLow_D8,X                ;$018311 |
return_018313:
    RTS                                     ;$018313 |

init_bowser_statue_018314:
    INC.w SpriteDir_157C,X                  ;$018314 |
    JSR init_exploding_block_0183A4         ;$018317 |
    STY.b SpritePhase_C2,X                  ;$01831A |
    CPY.b #$02                              ;$01831C |
    BNE +                                   ;$01831E |
    LDA.b #$01                              ;$018320 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$018322 |
+   RTS                                     ;$018325 |

init_timed_lift_018326:
    LDY.b #$3F                              ;$018326 |
    LDA.b SpriteXPosLow_E4,X                ;$018328 |
    AND.b #$10                              ;$01832A |
    BNE +                                   ;$01832C |
    LDY.b #$FF                              ;$01832E |
+   TYA                                     ;$018330 |
    STA.w SpriteAnimationTimer_1570,X       ;$018331 |
    RTS                                     ;$018334 |

yoshi_pal_018335:
    db $09,$07,$05,$07

init_yoshi_egg_018339:
    LDA.b SpriteXPosLow_E4,X                ;$018339 |
    LSR                                     ;$01833B |
    LSR                                     ;$01833C |
    LSR                                     ;$01833D |
    LSR                                     ;$01833E |
    AND.b #$03                              ;$01833F |
    TAY                                     ;$018341 |
    LDA.w yoshi_pal_018335,Y                ;$018342 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$018345 |
    INC.w SpriteMisc_187B,X                 ;$018348 |
    RTS                                     ;$01834B |

DATA_01834C:
    db $10,$F0

init_reflecting_spr_01834E:
    JSR face_mario_01857C                   ;$01834E |
    LDA.w DATA_01834C,Y                     ;$018351 |
    STA.b SpriteXSpeed_B6,X                 ;$018354 |
    LDA.b #$F0                              ;$018356 |
    STA.b SpriteYSpeed_AA,X                 ;$018358 |
    RTS                                     ;$01835A |

init_wood_spike_down_01835B:
    LDA.b SpriteYPosLow_D8,X                ;$01835B |
    SEC                                     ;$01835D |
    SBC.b #$40                              ;$01835E |
    STA.b SpriteYPosLow_D8,X                ;$018360 |
    LDA.w SpriteYPosHigh_14D4,X             ;$018362 |
    SBC.b #$00                              ;$018365 |
    STA.w SpriteYPosHigh_14D4,X             ;$018367 |
    RTS                                     ;$01836A |

init_wood_spike_up_01836B:
    JMP init_monty_mole_0184CE              ;$01836B |

init_bowser_scene_01836E:
    JSL init_bowser_scene_03A0F1            ;$01836E |
    RTS                                     ;$018372 |

init_sumo_brother_018373:
    LDA.b #$03                              ;$018373 |
    STA.b SpritePhase_C2,X                  ;$018375 |
    LDA.b #$70                              ;$018377 |
CODE_018379:
    STA.w SpriteStun_1540,X                 ;$018379 |
    RTS                                     ;$01837C |

init_sliding_koopa_01837D:
    LDA.b #$04                              ;$01837D |
    BRA CODE_018379                         ;$01837F |

init_growing_pipe_018381:
    LDA.b #$40                              ;$018381 |
    STA.w Sprite_1534,X                     ;$018383 |
    RTS                                     ;$018386 |

init_banzai_018387:
    JSR get_player_spr_relative_x_01AD30    ;$018387 |
    TYA                                     ;$01838A |
    BNE CODE_018390                         ;$01838B |
    JMP erase_sprite_offscreen_01AC80       ;$01838D |

CODE_018390:
    LDA.b #!SFXBulletBill_09                ;$018390 |
    STA.w SPCIO3_1DFC                       ;$018392 |
    RTS                                     ;$018395 |

init_ball_n_chain_018396:
    LDA.b #$38                              ;$018396 |
    BRA CODE_01839C                         ;$018398 |

init_grey_chain_plat_01839A:
    LDA.b #$30                              ;$01839A |
CODE_01839C:
    STA.w SpriteMisc_187B,X                 ;$01839C |
    RTS                                     ;$01839F |

exploding_blk_spr_0183A0:
    db $15,$0F,$00,$04

init_exploding_block_0183A4:
    LDA.b SpriteXPosLow_E4,X                ;$0183A4 |
    LSR                                     ;$0183A6 |
    LSR                                     ;$0183A7 |
    LSR                                     ;$0183A8 |
    LSR                                     ;$0183A9 |
    AND.b #$03                              ;$0183AA |
    TAY                                     ;$0183AC |
    LDA.w exploding_blk_spr_0183A0,Y        ;$0183AD |
    STA.b SpritePhase_C2,X                  ;$0183B0 |
    RTS                                     ;$0183B2 |

DATA_0183B3:
    db $80,$40

init_scale_plats_0183B5:
    LDA.b SpriteYPosLow_D8,X                ;$0183B5 |
    STA.w Sprite_1534,X                     ;$0183B7 |
    LDA.w SpriteYPosHigh_14D4,X             ;$0183BA |
    STA.w Sprite_151C,X                     ;$0183BD |
    LDA.b SpriteXPosLow_E4,X                ;$0183C0 |
    AND.b #$10                              ;$0183C2 |
    LSR                                     ;$0183C4 |
    LSR                                     ;$0183C5 |
    LSR                                     ;$0183C6 |
    LSR                                     ;$0183C7 |
    TAY                                     ;$0183C8 |
    LDA.b SpriteXPosLow_E4,X                ;$0183C9 |
    CLC                                     ;$0183CB |
    ADC.w DATA_0183B3,Y                     ;$0183CC |
    STA.b SpritePhase_C2,X                  ;$0183CF |
    LDA.w SpriteXPosHigh_14E0,X             ;$0183D1 |
    ADC.b #$00                              ;$0183D4 |
    STA.w SpriteAnimation_1602,X            ;$0183D6 |
    RTS                                     ;$0183D9 |

init_message_side_exit_0183D9:
    LDA.b #$28                              ;$0183DA |
    STA.w SpriteSprContact_1564,X           ;$0183DC |
    RTS                                     ;$0183DF |

init_yoshi_0183DF:
    DEC.w Sprite_160E,X                     ;$0183E0 |
    INC.w SpriteDir_157C,X                  ;$0183E3 |
    LDA.w CarryYoshiLevels_0DC1             ;$0183E6 |
    BEQ return_0183EE                       ;$0183E9 |\ return if Yoshi waits in the next room or OW
    STZ.w SpriteStatus_14C8,X               ;$0183EB |/
return_0183EE:
    RTS                                     ;$0183EE |

DATA_0183EF:
    db $08

DATA_0183F0:
    db $00,$08

init_spike_top_0183F2:
    JSR get_player_spr_relative_x_01AD30    ;$0183F2 |
    TYA                                     ;$0183F5 |
    EOR.b #$01                              ;$0183F6 |
    ASL                                     ;$0183F8 |
    ASL                                     ;$0183F9 |
    ASL                                     ;$0183FA |
    ASL                                     ;$0183FB |
    JSR CODE_01841D                         ;$0183FC |
    STZ.w SpriteInLiquid_164A,X             ;$0183FF |
    BRA CODE_01840E                         ;$018402 |

init_urchin_follows_walls_018404:
    INC.b SpriteYPosLow_D8,X                ;$018404 |
    BNE init_fuzzy_sparky_hothead_01840B    ;$018406 |\
    INC.w SpriteYPosHigh_14D4,X             ;$018408 |/
init_fuzzy_sparky_hothead_01840B:
    JSR init_urchin_01841A                  ;$01840B |
CODE_01840E:
    LDA.w Sprite_151C,X                     ;$01840E |
    EOR.b #$10                              ;$018411 |
    STA.w Sprite_151C,X                     ;$018413 |
    LSR                                     ;$018416 |
    LSR                                     ;$018417 |
    STA.b SpritePhase_C2,X                  ;$018418 |
    RTS                                     ;$01841A |

init_urchin_01841A:
    LDA.b SpriteXPosLow_E4,X                ;$01841B |
CODE_01841D:
    LDY.b #$00                              ;$01841D |
    AND.b #$10                              ;$01841F |
    STA.w Sprite_151C,X                     ;$018421 |
    BNE +                                   ;$018424 |
    INY                                     ;$018426 |
+   LDA.w DATA_0183EF,Y                     ;$018427 |
    STA.b SpriteXSpeed_B6,X                 ;$01842A |
    LDA.w DATA_0183F0,Y                     ;$01842C |
    STA.b SpriteYSpeed_AA,X                 ;$01842F |
init_rip_van_fish_018431:
    INC.w SpriteInLiquid_164A,X             ;$018431 |
    RTS                                     ;$018434 |

init_key_baby_yoshi_018434:
    LDA.b #!StatusCarryable_09              ;$018435 |
    STA.w SpriteStatus_14C8,X               ;$018437 |
    RTS                                     ;$01843A |

init_changing_item_01843B:
    INC.b SpritePhase_C2,X                  ;$01843B |
return_01843D:
    RTS                                     ;$01843D |

init_right_wall_springboard_01843E:
    LDA.b SpriteXPosLow_E4,X                ;$01843E |
    SEC                                     ;$018440 |
    SBC.b #$08                              ;$018441 |
    STA.b SpriteXPosLow_E4,X                ;$018443 |
    LDA.w SpriteXPosHigh_14E0,X             ;$018445 |
    SBC.b #$00                              ;$018448 |
    STA.w SpriteXPosHigh_14E0,X             ;$01844A |
    RTS                                     ;$01844D |

init_pswitch_01844D:
    LDA.b SpriteXPosLow_E4,X                ;$01844E |
    LSR                                     ;$018450 |
    LSR                                     ;$018451 |
    LSR                                     ;$018452 |
    LSR                                     ;$018453 |
    AND.b #$01                              ;$018454 |
    STA.w Sprite_151C,X                     ;$018456 |
    TAY                                     ;$018459 |
    LDA.w p_switch_pal_018466,Y             ;$01845A |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01845D |
    LDA.b #!StatusCarryable_09              ;$018460 |
    STA.w SpriteStatus_14C8,X               ;$018462 |
    RTS                                     ;$018465 |

p_switch_pal_018466:
    db $06,$02

erase_lakitu_018468:
    JMP erase_sprite_offscreen_01AC80       ;$018468 |

init_lakitu_01846B:
    LDY.b #$09                              ;$01846B |
-   CPY.w CurrentSprite_15E9                ;$01846D |\
    BEQ +                                   ;$018470 || If a Lakitu or Lakitu cloud already exists, don't allow a second one to spawn
    LDA.w SpriteStatus_14C8,Y               ;$018472 ||
    CMP.b #!StatusNormal_08                 ;$018475 ||
    BNE +                                   ;$018477 ||
    LDA.w SpriteNumber_9E,Y                 ;$018479 ||
    CMP.b #!LakituCloud_87                  ;$01847C ||
    BEQ erase_lakitu_018468                 ;$01847E ||
    CMP.b #!Lakitu_1E                       ;$018480 ||
    BEQ erase_lakitu_018468                 ;$018482 ||
+   DEY                                     ;$018484 ||
    BPL -                                   ;$018485 |/
    STZ.w SpriteRespawnTimer_18C0           ;$018487 |
    STZ.w SpriteWillAppear_18BF             ;$01848A |
    STZ.w CurrentGenerator_18B9             ;$01848D |
    LDA.b SpriteYPosLow_D8,X                ;$018490 |
    STA.w SpriteRespawnYPos_18C3            ;$018492 |
    LDA.w SpriteYPosHigh_14D4,X             ;$018495 |
    STA.w SpriteRespawnYPos_18C3+1          ;$018498 |
    JSL find_free_spr_slot_02A9E4           ;$01849B |
    BMI init_monty_mole_0184CE              ;$01849F |\ Find an empty slot for Lakitu's cloud
    STY.w LakituCloudSlot_18E1              ;$0184A1 || If there isn't one, let the Lakitu spawn anyway
    LDA.b #!LakituCloud_87                  ;$0184A4 ||
    STA.w SpriteNumber_9E,Y                 ;$0184A6 ||
    LDA.b #!StatusNormal_08                 ;$0184A9 ||
    STA.w SpriteStatus_14C8,Y               ;$0184AB ||
    LDA.b SpriteXPosLow_E4,X                ;$0184AE ||
    STA.w SpriteXPosLow_E4,Y                ;$0184B0 ||
    LDA.w SpriteXPosHigh_14E0,X             ;$0184B3 ||
    STA.w SpriteXPosHigh_14E0,Y             ;$0184B6 ||
    LDA.b SpriteYPosLow_D8,X                ;$0184B9 ||
    STA.w SpriteYPosLow_D8,Y                ;$0184BB ||
    LDA.w SpriteYPosHigh_14D4,X             ;$0184BE ||
    STA.w SpriteYPosHigh_14D4,Y             ;$0184C1 ||
    PHX                                     ;$0184C4 ||
    TYX                                     ;$0184C5 ||
    JSL init_sprite_tables_07F7D2           ;$0184C6 ||
    PLX                                     ;$0184CA ||
    STZ.w LakituCloudTimer_18E0             ;$0184CB |/
init_monty_mole_0184CE:
    LDA.b SpriteXPosLow_E4,X                ;$0184CE |
    AND.b #$10                              ;$0184D0 |
    STA.w Sprite_151C,X                     ;$0184D2 |
    RTS                                     ;$0184D5 |

init_create_eat_block_0184D6:
    LDA.b #$FF                              ;$0184D6 |
    STA.w BlockSnakeActive_1909             ;$0184D8 |
    BRA init_monty_mole_0184CE              ;$0184DB |

init_bullet_bill_0184DD:
    JSR get_player_spr_relative_x_01AD30    ;$0184DD |
    TYA                                     ;$0184E0 |
    STA.b SpritePhase_C2,X                  ;$0184E1 |
    LDA.b #$10                              ;$0184E3 |
    STA.w SpriteStun_1540,X                 ;$0184E5 |
    RTS                                     ;$0184E8 |

init_clappin_chuck_0184E9:
    LDA.b #$08                              ;$0184E9 |
    BRA CODE_01851A                         ;$0184EB |

init_pitchin_chuck_0184ED:
    LDA.b SpriteXPosLow_E4,X                ;$0184ED |
    AND.b #$30                              ;$0184EF |
    LSR                                     ;$0184F1 |
    LSR                                     ;$0184F2 |
    LSR                                     ;$0184F3 |
    LSR                                     ;$0184F4 |
    STA.w SpriteMisc_187B,X                 ;$0184F5 |
    LDA.b #$0A                              ;$0184F8 |
    BRA CODE_01851A                         ;$0184FA |

init_puntin_chuck_0184FC:
    LDA.b #$09                              ;$0184FC |
    BRA CODE_01851A                         ;$0184FE |

init_whistlin_chuck_018500:
    LDA.b #$0B                              ;$018500 |
    BRA CODE_01851A                         ;$018502 |

init_chuck_018504:
    LDA.b #$05                              ;$018504 |
    BRA CODE_01851A                         ;$018506 |

init_diggin_chuck_018508:
    LDA.b #$30                              ;$018508 |
    STA.w SpriteStun_1540,X                 ;$01850A |
    LDA.b SpriteXPosLow_E4,X                ;$01850D |
    AND.b #$10                              ;$01850F |
    LSR                                     ;$018511 |
    LSR                                     ;$018512 |
    LSR                                     ;$018513 |
    LSR                                     ;$018514 |
    STA.w SpriteDir_157C,X                  ;$018515 |
    LDA.b #$04                              ;$018518 |
CODE_01851A:
    STA.b SpritePhase_C2,X                  ;$01851A |
    JSR face_mario_01857C                   ;$01851C |
    LDA.w .DATA_018526,Y                    ;$01851F |
    STA.w Sprite_151C,X                     ;$018522 |
    RTS                                     ;$018525 |

.DATA_018526:
    db $00,$04

init_super_koopa_018528:
    LDA.b #$28                              ;$018528 |
    STA.b SpriteYSpeed_AA,X                 ;$01852A |
    BRA face_mario_01857C                   ;$01852C |

init_super_koopa_feather_01852E:
    JSR face_mario_01857C                   ;$01852E |
    LDA.b SpriteXPosLow_E4,X                ;$018531 |
    AND.b #$10                              ;$018533 |
    BEQ CODE_018547                         ;$018535 |
    LDA.b #$10                              ;$018537 |
    STA.w sSjJcccc_1656,X                   ;$018539 |
    LDA.b #$80                              ;$01853C |
    STA.w dscccccc_1662,X                   ;$01853E |
    LDA.b #$10                              ;$018541 |
    STA.w dnctswye_1686,X                   ;$018543 |
    RTS                                     ;$018546 |

CODE_018547:
    INC.w Sprite_1534,X                     ;$018547 |
    RTS                                     ;$01854A |

init_pokey_01854A:
    LDA.b #$1F                              ;$01854B |
    LDY.w RidingYoshi_187A                  ;$01854D |
    BNE +                                   ;$018550 |
    LDA.b #$07                              ;$018552 |
+   STA.b SpritePhase_C2,X                  ;$018554 |
    BRA face_mario_01857C                   ;$018556 |

init_dinos_018558:
    LDA.b #$04                              ;$018558 |
    STA.w Sprite_151C,X                     ;$01855A |
init_bomb_01855D:
    LDA.b #$FF                              ;$01855D |
    STA.w SpriteStun_1540,X                 ;$01855F |
    BRA face_mario_01857C                   ;$018562 |

init_bubble_spr_018564:
    JSR init_exploding_block_0183A4         ;$018564 |
    STY.b SpritePhase_C2,X                  ;$018567 |
    DEC.w Sprite_1534,X                     ;$018569 |
    BRA face_mario_01857C                   ;$01856C |

init_green_bounce_koopa_01856E:
    LDA.b SpriteYPosLow_D8,X                ;$01856E |
    AND.b #$10                              ;$018570 |
    STA.w Sprite_160E,X                     ;$018572 |
init_standard_sprite_018575:
    JSL get_RNG_01ACF7                      ;$018575 |
    STA.w SpriteAnimationTimer_1570,X       ;$018579 |
face_mario_01857C:
    JSR get_player_spr_relative_x_01AD30    ;$01857C |
    TYA                                     ;$01857F |
    STA.w SpriteDir_157C,X                  ;$018580 |
return_018583:
    RTS                                     ;$018583 |

init_bowsers_fire_018584:
    LDA.b #!SFXFireSpit_17                  ;$018584 |
    STA.w SPCIO3_1DFC                       ;$018586 |
    BRA face_mario_01857C                   ;$018589 |

init_powerup_01858B:
    INC.b SpritePhase_C2,X                  ;$01858B |
    RTS                                     ;$01858D |

init_fishbone_01858E:
    JSL get_RNG_01ACF7                      ;$01858E |
    AND.b #$1F                              ;$018592 |
    STA.w SpriteStun_1540,X                 ;$018594 |
    JMP face_mario_01857C                   ;$018597 |

init_down_piranha_01859A:
    ASL.w SpriteYXPPCCCT_15F6,X             ;$01859A |
    SEC                                     ;$01859D |
    ROR.w SpriteYXPPCCCT_15F6,X             ;$01859E |
    LDA.b SpriteYPosLow_D8,X                ;$0185A1 |
    SEC                                     ;$0185A3 |
    SBC.b #$10                              ;$0185A4 |
    STA.b SpriteYPosLow_D8,X                ;$0185A6 |
    LDA.w SpriteYPosHigh_14D4,X             ;$0185A8 |
    SBC.b #$00                              ;$0185AB |
    STA.w SpriteYPosHigh_14D4,X             ;$0185AD |
init_piranha_0185B0:
    LDA.b SpriteXPosLow_E4,X                ;$0185B0 |
    CLC                                     ;$0185B2 |
    ADC.b #$08                              ;$0185B3 |
    STA.b SpriteXPosLow_E4,X                ;$0185B5 |
    DEC.b SpriteYPosLow_D8,X                ;$0185B7 |
    LDA.b SpriteYPosLow_D8,X                ;$0185B9 |
    CMP.b #$FF                              ;$0185BB |
    BNE return_0185C2                       ;$0185BD |
    DEC.w SpriteYPosHigh_14D4,X             ;$0185BF |
return_0185C2:
    RTS                                     ;$0185C2 |

call_sprite_main_0185C3:
    STZ.w SpriteXMovement_1491              ;$0185C3 |
    LDA.b SpriteNumber_9E,X                 ;$0185C6 |
    JSL execute_pointer_0086DF              ;$0185C8 |

.sprite_main_pointers:
    dw main_shelless_koopas_018904          ;$0185CC | 00 Green Koopa Troopa without shell
    dw main_shelless_koopas_018904          ;$0185CE | 01 Red Koopa Troopa without shell
    dw main_shelless_koopas_018904          ;$0185D0 | 02 Blue Koopa Troopa without shell
    dw main_shelless_koopas_018904          ;$0185D2 | 03 Yellow Koopa Troopa without shell
    dw main_spr_0to13_start_018AFC          ;$0185D4 | 04 Green Koopa Troopa
    dw main_spr_0to13_start_018AFC          ;$0185D6 | 05 Red Koopa Troopa
    dw main_spr_0to13_start_018AFC          ;$0185D8 | 06 Blue Koopa Troopa
    dw main_spr_0to13_start_018AFC          ;$0185DA | 07 Yellow Koopa Troopa
    dw main_green_parakoopa_018C4D          ;$0185DC | 08 Green Koopa Troopa flying left
    dw main_green_parakoopa_018C4D          ;$0185DE | 09 Green Koopa Troopa bouncing
    dw main_red_vert_parakoopa_018CC3       ;$0185E0 | 0A Red Koopa Troopa flying vertically
    dw main_red_parakoopa_horz_018CBE       ;$0185E2 | 0B Red Koopa Troopa flying horizontally
    dw main_spr_0to13_start_018AFC          ;$0185E4 | 0C Yellow Koopa Troopa with wings
    dw main_bobomb_018AE5                   ;$0185E6 | 0D Bob-Omb
    dw main_keyhole_01E1C8                  ;$0185E8 | 0E Keyhole
    dw main_spr_0to13_start_018AFC          ;$0185EA | 0F Goomba
    dw main_winged_goomba_018D2D            ;$0185EC | 10 Bouncing Goomba with wings
    dw main_spr_0to13_start_018AFC          ;$0185EE | 11 Buzzy Beetle
    dw return_01F87B                        ;$0185F0 | 12 Unused
    dw main_spr_0to13_start_018AFC          ;$0185F2 | 13 Spiny
    dw main_spiny_egg_018C18                ;$0185F4 | 14 Spiny falling
    dw main_fish_01B033                     ;$0185F6 | 15 Cheep Cheep swimming horizontally
    dw main_fish_01B033                     ;$0185F8 | 16 Cheep Cheep swimming vertically
    dw main_generated_fish_01B192           ;$0185FA | 17 Cheep Cheep flying
    dw main_jumping_fish_01B1B3             ;$0185FC | 18 Cheep Cheep jumping to surface
    dw main_pswitch_level_message_01E75B    ;$0185FE | 19 Display text from level message 1
    dw main_classic_piranhas_018E76         ;$018600 | 1A Classic Piranha Plant
    dw bank3_spr_handler_01878E             ;$018602 | 1B Bouncing Football in place.
    dw main_bullet_bill_018FE7              ;$018604 | 1C Bullet Bill
    dw main_hopping_flame_018F0D            ;$018606 | 1D Hopping flame
    dw main_lakitu_018F97                   ;$018608 | 1E Lakitu
    dw main_magikoopa_01BDD6                ;$01860A | 1F Magikoopa
    dw main_magikoopas_magic_01BC38         ;$01860C | 20 Magikoopa's magic
    dw main_powerup_01C353                  ;$01860E | 21 Moving coin
    dw main_climbing_koopa_01B97F           ;$018610 | 22 Green vertical net Koopa
    dw main_climbing_koopa_01B97F           ;$018612 | 23 Red vertical net Koopa
    dw main_climbing_koopa_01B97F           ;$018614 | 24 Green horizontal net Koopa
    dw main_climbing_koopa_01B97F           ;$018616 | 25 Red horizontal net Koopa
    dw main_thwomp_01AEA3                   ;$018618 | 26 Thwomp
    dw main_thwimp_01AF9F                   ;$01861A | 27 Thwimp
    dw main_big_boo_01F8D5                  ;$01861C | 28 Big Boo
    dw main_koopa_kid_01FAC1                ;$01861E | 29 Koopa Kid
    dw main_classic_piranhas_018E76         ;$018620 | 2A Upside-down Piranha Plant
    dw main_sumo_lightning_0187B6           ;$018622 | 2B Sumo Brother's lightning
    dw main_yoshi_egg_01F764                ;$018624 | 2C Yoshi egg
    dw return_0185C2                        ;$018626 | 2D Baby Yoshi
    dw main_wall_followers_01885E           ;$018628 | 2E Spike Top
    dw main_springboard_01E623              ;$01862A | 2F Portable springboard
    dw main_dry_bones_and_beetle_01E42B     ;$01862C | 30 Dry Bones that throws bones
    dw main_dry_bones_and_beetle_01E42B     ;$01862E | 31 Bony Beetle
    dw main_dry_bones_and_beetle_01E42B     ;$018630 | 32 Dry Bones that stays on ledges
    dw main_podoboo_01E093                  ;$018632 | 33 Podoboo/vertical fireball
    dw main_boss_fireball_01D44E            ;$018634 | 34 Boss fireball
    dw main_yoshi_01EBCA                    ;$018636 | 35 Yoshi
    dw DATA_01E41F                          ;$018638 | 36 Unused / data
    dw main_boo_p_boo_block_01F8DC          ;$01863A | 37 Boo
    dw main_eerie_01F890                    ;$01863C | 38 Eerie that moves straight
    dw main_eerie_01F890                    ;$01863E | 39 Eerie that moves in a wave
    dw main_wall_followers_01885E           ;$018640 | 3A Urchin that moves a fixed distance
    dw main_wall_followers_01885E           ;$018642 | 3B Urchin that moves between walls
    dw main_wall_followers_01885E           ;$018644 | 3C Urchin that follows walls
    dw main_rip_van_fish_018853             ;$018646 | 3D Rip Van Fish
    dw main_pswitch_level_message_01E75B    ;$018648 | 3E P-switch
    dw main_parachute_sprites_01D4FB        ;$01864A | 3F Para-Goomba
    dw main_parachute_sprites_01D4FB        ;$01864C | 40 Para-Bomb
    dw main_dolphins_018885                 ;$01864E | 41 Dolphin that swims and jumps in one direction
    dw main_dolphins_018885                 ;$018650 | 42 Dolphin that swims and jumps back and forth
    dw main_dolphins_018885                 ;$018652 | 43 Dolphin that swims and jumps up and down
    dw main_torpedo_ted_018838              ;$018654 | 44 Torpedo Ted
    dw main_directional_coins_0187CA        ;$018656 | 45 Directional coins
    dw main_diggin_chuck_018806             ;$018658 | 46 Diggin' Chuck
    dw main_swim_jump_fish_01880B           ;$01865A | 47 Swimming/jumping fish
    dw main_diggin_chucks_rock_018810       ;$01865C | 48 Diggin' Chuck's rock
    dw main_growing_pipe_018815             ;$01865E | 49 Growing/shrinking pipe
    dw main_goal_sphere_018763              ;$018660 | 4A Goal Point Question Sphere
    dw main_pipe_lakitu_018801              ;$018662 | 4B Pipe-dwelling Lakitu
    dw main_exploding_block_0187CF          ;$018664 | 4C Exploding block
    dw main_monty_mole_01E2CF               ;$018666 | 4D Monty Mole, ground-dwelling
    dw main_monty_mole_01E2CF               ;$018668 | 4E Monty Mole, ledge-dwelling
    dw main_jumping_piranha_0187BA          ;$01866A | 4F Jumping Piranha Plant
    dw main_jumping_piranha_0187BA          ;$01866C | 50 Jumping Piranha Plant that spits fireballs
    dw bank3_spr_handler_01878E             ;$01866E | 51 Ninji
    dw main_moving_ledge_018893             ;$018670 | 52 Moving hole in ghost house ledge
    dw return_0185C2                        ;$018672 | 53 Throw block sprite
    dw main_climbing_door_01BACD            ;$018674 | 54 Revolving door for climbing net
    dw main_moving_platforms_01B26C         ;$018676 | 55 Checkerboard platform, horizontal
    dw main_moving_platforms_01B26C         ;$018678 | 56 Flying rock platform, horizontal
    dw main_moving_platforms_01B26C         ;$01867A | 57 Checkerboard platform, vertical
    dw main_moving_platforms_01B26C         ;$01867C | 58 Flying rock platform, vertical
    dw main_turn_block_bridge_01B6A5        ;$01867E | 59 Turn block bridge, horizontal and vertical
    dw main_horz_turn_block_bridge_01B6DA   ;$018680 | 5A Turn block bridge, horizontal
    dw main_floating_plats_01B563           ;$018682 | 5B Floating brown platform
    dw main_floating_plats_01B563           ;$018684 | 5C Floating checkerboard platform
    dw main_floating_plats_01B563           ;$018686 | 5D Small orange floating platform
    dw main_large_orange_plat_01B536        ;$018688 | 5E Large orange floating platform
    dw main_brown_chained_plat_01C773       ;$01868A | 5F Swinging brown platform
    dw main_palace_switch_01AE91            ;$01868C | 60 Flat switch palace switch
    dw main_floating_skulls_0187DE          ;$01868E | 61 Floating skulls
    dw main_line_platforms_fuzzy_01D74A     ;$018690 | 62 Brown line-guided platform
    dw main_line_platforms_fuzzy_01D74A     ;$018692 | 63 Brown/checkered line-guided platform
    dw main_line_rope_chainsaw_01D719       ;$018694 | 64 Line-guided rope mechanism
    dw main_line_rope_chainsaw_01D719       ;$018696 | 65 Chainsaw (line-guided)
    dw main_line_rope_chainsaw_01D719       ;$018698 | 66 Upside-down chainsaw (line-guided)
    dw main_line_grinder_01D73A             ;$01869A | 67 Grinder, line-guided
    dw main_line_platforms_fuzzy_01D74A     ;$01869C | 68 Fuzzy, line-guided
    dw return_01D6C3                        ;$01869E | 69 Unused
    dw main_coin_cloud_018833               ;$0186A0 | 6A Coin game cloud
    dw main_wall_springboard_018848         ;$0186A2 | 6B Wall springboard (left wall)
    dw main_wall_springboard_018848         ;$0186A4 | 6C Wall springboard (right wall)
    dw main_invis_block_and_dinos_01875E    ;$0186A6 | 6D Invisible solid block
    dw main_invis_block_and_dinos_01875E    ;$0186A8 | 6E Dino-Rhino
    dw main_invis_block_and_dinos_01875E    ;$0186AA | 6F Dino-Torch
    dw main_pokey_0187ED                    ;$0186AC | 70 Pokey
    dw main_red_super_koopa_0187F2          ;$0186AE | 71 Super Koopa with red cape
    dw main_yellow_super_koopa_0187F7       ;$0186B0 | 72 Super Koopa with yellow cape
    dw main_feather_super_koopa_0187FC      ;$0186B2 | 73 Super Koopa on the ground
    dw main_powerup_01C353                  ;$0186B4 | 74 Mushroom
    dw main_fireflower_01C349               ;$0186B6 | 75 Flower
    dw main_powerup_01C353                  ;$0186B8 | 76 Star
    dw main_feather_01C6ED                  ;$0186BA | 77 Feather
    dw main_powerup_01C353                  ;$0186BC | 78 1-Up mushroom
    dw main_growing_vine_01C183             ;$0186BE | 79 Growing vine
    dw bank3_spr_handler_01878E             ;$0186C0 | 7A Firework
    dw main_goal_tape_01C098                ;$0186C2 | 7B Goal tape
    dw bank3_spr_handler_01878E             ;$0186C4 | 7C Peach (after Bowser fight)
    dw main_balloon_key_fly_spr_01C1F2      ;$0186C6 | 7D P-Balloon
    dw main_balloon_key_fly_spr_01C1F2      ;$0186C8 | 7E Flying red coin / Yoshi Wings
    dw main_balloon_key_fly_spr_01C1F2      ;$0186CA | 7F Flying golden mushroom
    dw main_balloon_key_fly_spr_01C1F2      ;$0186CC | 80 Key
    dw main_changing_item_01C317            ;$0186CE | 81 Changing item
    dw main_bonus_game_01DE2A               ;$0186D0 | 82 Bonus game sprite
    dw main_flying_blocks_01AD6E            ;$0186D2 | 83 Flying question block that flies left
    dw main_flying_blocks_01AD6E            ;$0186D4 | 84 Flying question block that flies back and forth
    dw init_flying_block_01AD59             ;$0186D6 | 85 Unused
    dw main_wiggler_01882E                  ;$0186D8 | 86 Wiggler
    dw main_lakitu_cloud_01E7A4             ;$0186DA | 87 Lakitu's cloud
    dw main_winged_cage_01887A              ;$0186DC | 88 Winged cage (unused)
    dw main_layer3_smash_01883D             ;$0186DE | 89 Layer 3 Smash
    dw main_yoshi_house_birds_01881A        ;$0186E0 | 8A Yoshi's House bird
    dw main_yoshi_house_smoke_01881F        ;$0186E2 | 8B Puff of smoke from Yoshi's House
    dw main_side_exit_018824                ;$0186E4 | 8C Side exit enabler
    dw main_ghost_house_exit_0187E3         ;$0186E6 | 8D Ghost house exit sign and door
    dw main_invisible_warp_hole_0187E8      ;$0186E8 | 8E Invisible "Warp Hole"
    dw main_scale_platforms_0187D4          ;$0186EA | 8F Scale platforms
    dw main_gas_bubble_0187C0               ;$0186EC | 90 Large green gas bubble
    dw main_chucks_01886A                   ;$0186EE | 91 Chargin' Chuck
    dw main_chucks_01886A                   ;$0186F0 | 92 Splittin' Chuck
    dw main_chucks_01886A                   ;$0186F2 | 93 Bouncin' Chuck
    dw main_chucks_01886A                   ;$0186F4 | 94 Whistlin' Chuck
    dw main_chucks_01886A                   ;$0186F6 | 95 Clappin' Chuck
    dw main_chucks_01886A                   ;$0186F8 | 96 Unused
    dw main_chucks_01886A                   ;$0186FA | 97 Puntin' Chuck
    dw main_chucks_01886A                   ;$0186FC | 98 Pitchin' Chuck
    dw main_volcano_lotus_0187AC            ;$0186FE | 99 Volcano Lotus
    dw main_sumo_brother_0187B1             ;$018700 | 9A Sumo Brother
    dw main_hammer_brother_01879D           ;$018702 | 9B Amazing Flying Hammer Brother
    dw main_flying_hammer_plat_0187A2       ;$018704 | 9C Flying gray blocks for Hammer Brother
    dw main_bubble_with_sprite_018798       ;$018706 | 9D Sprite in a bubble
    dw main_banzai_ball_gray_plat_018793    ;$018708 | 9E Ball 'n' Chain
    dw main_banzai_ball_gray_plat_018793    ;$01870A | 9F Banzai Bill
    dw bank3_spr_handler_01878E             ;$01870C | A0 Bowser battle activator
    dw bank3_spr_handler_01878E             ;$01870E | A1 Bowser's "bowling ball"
    dw bank3_spr_handler_01878E             ;$018710 | A2 Mecha-Koopa
    dw main_banzai_ball_gray_plat_018793    ;$018712 | A3 Rotating gray platform
    dw main_floating_spike_ball_01B558      ;$018714 | A4 Floating spike ball
    dw main_wall_followers_01885E           ;$018716 | A5 Wall-following Sparky/Fuzzy
    dw main_wall_followers_01885E           ;$018718 | A6 Hothead
    dw main_iggys_ball_01FA58               ;$01871A | A7 Iggy's ball projectile
    dw bank3_spr_handler_01878E             ;$01871C | A8 Blargg
    dw bank3_spr_handler_01878E             ;$01871E | A9 Reznor
    dw bank3_spr_handler_01878E             ;$018720 | AA Fishbone
    dw bank3_spr_handler_01878E             ;$018722 | AB Rex
    dw bank3_spr_handler_01878E             ;$018724 | AC Wooden spike pointing down
    dw bank3_spr_handler_01878E             ;$018726 | AD Wooden spike pointing up
    dw bank3_spr_handler_01878E             ;$018728 | AE Fishin' Boo
    dw main_boo_p_boo_block_01F8DC          ;$01872A | AF Boo Block
    dw bank3_spr_handler_01878E             ;$01872C | B0 Reflecting stream of Boo Buddies
    dw bank3_spr_handler_01878E             ;$01872E | B1 Creating/eating block
    dw bank3_spr_handler_01878E             ;$018730 | B2 Falling spike
    dw bank3_spr_handler_01878E             ;$018732 | B3 Bowser statue fireball
    dw main_grinder_01DB5C                  ;$018734 | B4 Grinder that moves on the ground
    dw main_podoboo_01E093                  ;$018736 | B5 Unused
    dw bank3_spr_handler_01878E             ;$018738 | B6 Reflecting fireball
    dw bank3_spr_handler_01878E             ;$01873A | B7 Carrot Top Lift, upper right
    dw bank3_spr_handler_01878E             ;$01873C | B8 Carrot Top Lift, upper left
    dw bank3_spr_handler_01878E             ;$01873E | B9 Info Box
    dw bank3_spr_handler_01878E             ;$018740 | BA Timed Lift
    dw bank3_spr_handler_01878E             ;$018742 | BB Moving castle block
    dw bank3_spr_handler_01878E             ;$018744 | BC Bowser statue
    dw bank3_spr_handler_01878E             ;$018746 | BD Sliding Koopa
    dw bank3_spr_handler_01878E             ;$018748 | BE Swooper
    dw bank3_spr_handler_01878E             ;$01874A | BF Mega Mole
    dw bank3_spr_handler_01878E             ;$01874C | C0 Sinking gray platform on lava
    dw bank3_spr_handler_01878E             ;$01874E | C1 Flying gray turn blocks
    dw bank3_spr_handler_01878E             ;$018750 | C2 Blurp
    dw bank3_spr_handler_01878E             ;$018752 | C3 Porcu-Puffer
    dw bank3_spr_handler_01878E             ;$018754 | C4 Gray platform that falls
    dw bank3_spr_handler_01878E             ;$018756 | C5 Big Boo Boss
    dw bank3_spr_handler_01878E             ;$018758 | C6 Spotlight/dark room sprite
    dw bank3_spr_handler_01878E             ;$01875A | C7 Invisible mushroom
    dw bank3_spr_handler_01878E             ;$01875C | C8 Light switch for dark room

main_invis_block_and_dinos_01875E:
    JSL invis_blk_p_dinos_main_039C34       ;$01875E |
    RTS                                     ;$018762 |

main_goal_sphere_018763:
    JSR draw_16x16_sprite_019F0D            ;$018763 |
    LDA.b SpriteLock_9D                     ;$018766 |
    BNE +                                   ;$018768 |
    LDA.b Frame_13                          ;$01876A |
    AND.b #$1F                              ;$01876C |
    ORA.b SpriteLock_9D                     ;$01876E |
    JSR try_create_sparkle_01B152           ;$018770 |
    JSR mario_sprite_interact_01A7E4        ;$018773 |
    BCC +                                   ;$018776 |\
    STZ.w SpriteStatus_14C8,X               ;$018778 || if Mario touched the sphere
    LDA.b #$FF                              ;$01877B || end level
    STA.w EndLevelTimer_1493                ;$01877D ||
    STA.w MusicBackup_0DDA                  ;$018780 ||
    LDA.b #!MusicBossClear_0B               ;$018783 ||
    STA.w SPCIO2_1DFB                       ;$018785 ||
+   RTS                                     ;$018788 |/

init_reznor_018789:
    JSL reznor_init_039872                  ;$018789 |
    RTS                                     ;$01878D |

bank3_spr_handler_01878E:
    JSL bnk_3_call_spr_main_03A118          ;$01878E |
    RTS                                     ;$018792 |

main_banzai_ball_gray_plat_018793:
    JSL banzai_p_rotating_02D617            ;$018793 |
    RTS                                     ;$018797 |

main_bubble_with_sprite_018798:
    JSL bubble_sprite_main_02D8AD           ;$018798 |
    RTS                                     ;$01879C |

main_hammer_brother_01879D:
    JSL hammer_brother_main_02DA52          ;$01879D |
    RTS                                     ;$0187A1 |

main_flying_hammer_plat_0187A2:
    JSL flying_platform_main_02DB4C         ;$0187A2 |
    RTS                                     ;$0187A6 |

init_hammer_brother_0187A7:
    JSL return_02DA59                       ;$0187A7 |
    RTS                                     ;$0187AB |

main_volcano_lotus_0187AC:
    JSL volcano_lotus_main_02DF8B           ;$0187AC |
    RTS                                     ;$0187B0 |

main_sumo_brother_0187B1:
    JSL sumo_brother_main_02DCAF            ;$0187B1 |
    RTS                                     ;$0187B5 |

main_sumo_lightning_0187B6:
    JSL sumos_lightning_main_02DEA8         ;$0187B6 |
    RTS                                     ;$0187BA |

main_jumping_piranha_0187BA:
    JSL jumping_piranha_main_02E0C5         ;$0187BB |
    RTS                                     ;$0187BF |

main_gas_bubble_0187C0:
    JSL gas_bubble_main_02E303              ;$0187C0 |
    RTS                                     ;$0187C4 |

.unused_0187C5:
    JSL sumo_brother_main_02DCAF            ;$0187C5 |
    RTS                                     ;$0187C9 |

main_directional_coins_0187CA:
    JSL direction_coins_main_02E215         ;$0187CA |
    RTS                                     ;$0187CE |

main_exploding_block_0187CF:
    JSL exploding_blk_main_02E417           ;$0187CF |
    RTS                                     ;$0187D3 |

main_scale_platforms_0187D4:
    JSL scale_platform_main_02E495          ;$0187D4 |
    RTS                                     ;$0187D8 |

init_floating_skull_0187D9:
    JSL floating_skull_init_02ED82          ;$0187D9 |
    RTS                                     ;$0187DD |

main_floating_skulls_0187DE:
    JSL floating_skull_main_02EDD0          ;$0187DE |
    RTS                                     ;$0187E2 |

main_ghost_house_exit_0187E3:
    JSL ghost_exit_main_02F594              ;$0187E3 |
    RTS                                     ;$0187E7 |

main_invisible_warp_hole_0187E8:
    JSL warp_blocks_main_02EAD2             ;$0187E8 |
    RTS                                     ;$0187EC |

main_pokey_0187ED:
    JSL pokey_main_02B636                   ;$0187ED |
    RTS                                     ;$0187F1 |

main_red_super_koopa_0187F2:
    JSL super_koopa_main_02EB27             ;$0187F2 |
    RTS                                     ;$0187F6 |

main_yellow_super_koopa_0187F7:
    JSL super_koopa_main_02EB27             ;$0187F7 |
    RTS                                     ;$0187FB |

main_feather_super_koopa_0187FC:
    JSL super_koopa_main_02EB27             ;$0187FC |
    RTS                                     ;$018800 |

main_pipe_lakitu_018801:
    JSL pipe_lakitu_main_02E935             ;$018801 |
    RTS                                     ;$018805 |

main_diggin_chuck_018806:
    JSL chucks_main_02C1F5                  ;$018806 |
    RTS                                     ;$01880A |

main_swim_jump_fish_01880B:
    JSL swim_jump_fish_main_02E71F          ;$01880B |
    RTS                                     ;$01880F |

main_diggin_chucks_rock_018810:
    JSL chucks_rock_main_02E7B5             ;$018810 |
    RTS                                     ;$018814 |

main_growing_pipe_018815:
    JSL growing_pipe_main_02E82D            ;$018815 |
    RTS                                     ;$018819 |

main_yoshi_house_birds_01881A:
    JSL birds_main_02F30F                   ;$01881A |
    RTS                                     ;$01881E |

main_yoshi_house_smoke_01881F:
    JSL smoke_main_02F42C                   ;$01881F |
    RTS                                     ;$018823 |

main_side_exit_018824:
    JSL side_exit_main_02F4CD               ;$018824 |
    RTS                                     ;$018828 |

init_wiggler_018829:
    JSL wiggler_init_02EFF2                 ;$018829 |
    RTS                                     ;$01882D |

main_wiggler_01882E:
    JSL wiggler_main_02F029                 ;$01882E |
    RTS                                     ;$018832 |

main_coin_cloud_018833:
    JSL coin_cloud_main_02EEA9              ;$018833 |
    RTS                                     ;$018837 |

main_torpedo_ted_018838:
    JSL torpedo_ted_main_02B882             ;$018838 |
    RTS                                     ;$01883C |

main_layer3_smash_01883D:
    PHB
    LDA.b #$02                              ;$01883E |
    PHA                                     ;$018840 |
    PLB                                     ;$018841 |
    JSL layer3_smash_main_02D3EA            ;$018842 |
    PLB                                     ;$018846 |
    RTS                                     ;$018847 |

main_wall_springboard_018848:
    PHB
    LDA.b #$02                              ;$018849 |
    PHA                                     ;$01884B |
    PLB                                     ;$01884C |
    JSL pea_bouncer_main_02CDCB             ;$01884D |
    PLB                                     ;$018851 |
    RTS                                     ;$018852 |

main_rip_van_fish_018853:
    PHB
    LDA.b #$02                              ;$018854 |
    PHA                                     ;$018856 |
    PLB                                     ;$018857 |
    JSL rip_van_fish_main_02BFCD            ;$018858 |
    PLB                                     ;$01885C |
    RTS                                     ;$01885D |

main_wall_followers_01885E:
    PHB
    LDA.b #$02                              ;$01885F |
    PHA                                     ;$018861 |
    PLB                                     ;$018862 |
    JSL wall_followers_main_02BCDB          ;$018863 |
    PLB                                     ;$018867 |
    RTS                                     ;$018868 |

return_018869:
    RTS                                     ;$018869 |

main_chucks_01886A:
    JSL chucks_main_02C1F5                  ;$01886A |
    RTS                                     ;$01886E |

init_winged_cage_01886F:
    PHB
    LDA.b #$02                              ;$018870 |
    PHA                                     ;$018872 |
    PLB                                     ;$018873 |
    JSL return_02CBFD                       ;$018874 |
    PLB                                     ;$018878 |
    RTS                                     ;$018879 |

main_winged_cage_01887A:
    PHB
    LDA.b #$02                              ;$01887B |
    PHA                                     ;$01887D |
    PLB                                     ;$01887E |
    JSL winged_cage_main_02CBFE             ;$01887F |
    PLB                                     ;$018883 |
    RTS                                     ;$018884 |

main_dolphins_018885:
    PHB
    LDA.b #$02                              ;$018886 |
    PHA                                     ;$018888 |
    PLB                                     ;$018889 |
    JSL dolphin_main_02BB94                 ;$01888A |
    PLB                                     ;$01888E |
    RTS                                     ;$01888F |

init_moving_ledge_018890:
    DEC.b SpriteYPosLow_D8,X                ;$018890 |
    RTS                                     ;$018892 |

main_moving_ledge_018893:
    JSL moving_ledge_main_02E5B4            ;$018893 |
    RTS                                     ;$018897 |

jump_over_shells_018898:
    TXA                                     ;$018898 |
    EOR.b Frame_13                          ;$018899 |
    AND.b #$03                              ;$01889B |
    BNE +                                   ;$01889D |
    LDY.b #$09                              ;$01889F |
-   LDA.w SpriteStatus_14C8,Y               ;$0188A1 |\
    CMP.b #!StatusKicked_0A                 ;$0188A4 ||
    BEQ .handle_jump_over_0188AC            ;$0188A6 ||
.JumpLoopNext_0188A8:                       ;        ||
    DEY                                     ;$0188A8 ||
    BPL -                                   ;$0188A9 |/
+   RTS                                     ;$0188AB |

.handle_jump_over_0188AC:
    LDA.w SpriteXPosLow_E4,Y                ;$0188AC |
    SEC                                     ;$0188AF |
    SBC.b #$1A                              ;$0188B0 |
    STA $00                                 ;$0188B2 |
    LDA.w SpriteXPosHigh_14E0,Y             ;$0188B4 |
    SBC.b #$00                              ;$0188B7 |
    STA $08                                 ;$0188B9 |
    LDA.b #$44                              ;$0188BB |
    STA $02                                 ;$0188BD |
    LDA.w SpriteYPosLow_D8,Y                ;$0188BF |
    STA $01                                 ;$0188C2 |
    LDA.w SpriteYPosHigh_14D4,Y             ;$0188C4 |
    STA $09                                 ;$0188C7 |
    LDA.b #$10                              ;$0188C9 |
    STA $03                                 ;$0188CB |
    JSL get_1st_sprite_hitbox_03B69F        ;$0188CD |
    JSL check_for_contact_03B72B            ;$0188D1 |
    BCC .JumpLoopNext_0188A8                ;$0188D5 |
    JSR is_on_ground_01800E                 ;$0188D7 |
    BEQ .JumpLoopNext_0188A8                ;$0188DA |
    LDA.w SpriteDir_157C,Y                  ;$0188DC |
    CMP.w SpriteDir_157C,X                  ;$0188DF |
    BEQ +                                   ;$0188E2 |
    LDA.b #$C0                              ;$0188E4 |
    STA.b SpriteYSpeed_AA,X                 ;$0188E6 |
    STZ.w Sprite_163E,X                     ;$0188E8 |
+   RTS                                     ;$0188EB |

spr_0_to_13_speed_x_0188EC:
    db $08,$F8,$0C,$F4

spr_0_to_13_prop_0188F0:
    db $00,$02,$03,$0D,$40,$42,$43,$45
    db $50,$50,$50,$5C,$DD,$05,$00,$20
    db $20,$00,$00,$00

main_shelless_koopas_018904:
    LDA.b SpriteLock_9D                     ;$018904 |
    BEQ animated_shelless_koopa_018952      ;$018906 |
handle_frozen_koopa_018908:
    LDA.w Sprite_163E,X                     ;$018908 |
    CMP.b #$80                              ;$01890B |
    BCC CODE_01891F                         ;$01890D |
    LDA.b SpriteLock_9D                     ;$01890F |
    BNE CODE_01891F                         ;$018911 |
set_koopa_animation_018913:
    JSR set_animation_frame_018E5F          ;$018913 |
    LDA.w SpriteAnimation_1602,X            ;$018916 |
    CLC                                     ;$018919 |
    ADC.b #$05                              ;$01891A |
    STA.w SpriteAnimation_1602,X            ;$01891C |
CODE_01891F:
    JSR CODE_018931                         ;$01891F |
    JSR update_sprite_pos_019032            ;$018922 |
    STZ.b SpriteXSpeed_B6,X                 ;$018925 |
    JSR is_on_ground_01800E                 ;$018927 |
    BEQ .CODE_01892E                        ;$01892A |
    STZ.b SpriteYSpeed_AA,X                 ;$01892C |
.CODE_01892E:
    JMP CODE_018B03                         ;$01892E |

CODE_018931:
    LDA.b SpriteNumber_9E,X                 ;$018931 |
    CMP.b #!BlueKoopa_02                    ;$018933 |
    BNE .CODE_01893C                        ;$018935 |
    JSR mario_sprite_interact_01A7E4        ;$018937 |
    BRA .return_018951                      ;$01893A |

.CODE_01893C:
    ASL.w dpmksPiS_167A,X                   ;$01893C |
    SEC                                     ;$01893F |
    ROR.w dpmksPiS_167A,X                   ;$018940 |
    JSR mario_sprite_interact_01A7E4        ;$018943 |
    BCC +                                   ;$018946 |
    JSR kick_kill_sprite_01B12A             ;$018948 |
+   ASL.w dpmksPiS_167A,X                   ;$01894B |
    LSR.w dpmksPiS_167A,X                   ;$01894E |
.return_018951:
    RTS                                     ;$018951 |

animated_shelless_koopa_018952:
    LDA.w Sprite_163E,X                     ;$018952 |
    BEQ .not_knocked_or_kicking_0189B4      ;$018955 |
    CMP.b #$80                              ;$018957 |
    BNE .kick_timer_01896B                  ;$018959 |\
    JSR face_mario_01857C                   ;$01895B || if $163E is 0x80:
    LDA.b SpriteNumber_9E,X                 ;$01895E ||
    CMP.b #!BlueKoopa_02                    ;$018960 ||
    BEQ +                                   ;$018962 ||\
    LDA.b #$E0                              ;$018964 ||| if not a blue koopa, do a little jump
    STA.b SpriteYSpeed_AA,X                 ;$018966 ||/
+   STZ.w Sprite_163E,X                     ;$018968 |/ cancel stunned/kick timer
.kick_timer_01896B:                         ;        |
    CMP.b #$01                              ;$01896B |
    BNE handle_frozen_koopa_018908          ;$01896D |
    LDY.w Sprite_160E,X                     ;$01896F | if kick timer is 1, try to kick Y if:
    LDA.w SpriteStatus_14C8,Y               ;$018972 | - it's carryable
    CMP.b #!StatusCarryable_09              ;$018975 | - it's in close horizontal proximity with the koopa
    BNE handle_frozen_koopa_018908          ;$018977 |
    LDA.b SpriteXPosLow_E4,X                ;$018979 |
    SEC                                     ;$01897B |
    SBC.w SpriteXPosLow_E4,Y                ;$01897C |
    CLC                                     ;$01897F |
    ADC.b #$12                              ;$018980 |
    CMP.b #$24                              ;$018982 |
    BCS handle_frozen_koopa_018908          ;$018984 |\
    JSR play_kick_sfx_01A728                ;$018986 || kick sprite Y
    JSR set_kicking_timers_01A755           ;$018989 ||
    LDY.w SpriteDir_157C,X                  ;$01898C ||
    LDA.w kick_x_speeds_01A6D7,Y            ;$01898F ||
    LDY.w Sprite_160E,X                     ;$018992 ||
    STA.w SpriteXSpeed_B6,Y                 ;$018995 ||
    LDA.b #!StatusKicked_0A                 ;$018998 ||
    STA.w SpriteStatus_14C8,Y               ;$01899A ||
    LDA.w SpriteStun_1540,Y                 ;$01899D ||
    STA.w SpritePhase_C2,Y                  ;$0189A0 ||
    LDA.b #$08                              ;$0189A3 ||
    STA.w SpriteSprContact_1564,Y           ;$0189A5 ||
    LDA.w dpmksPiS_167A,Y                   ;$0189A8 ||
    AND.b #$10                              ;$0189AB ||
    BEQ .not_knocked_or_kicking_0189B4      ;$0189AD ||
    LDA.b #$E0                              ;$0189AF ||
    STA.w SpriteYSpeed_AA,Y                 ;$0189B1 |/
.not_knocked_or_kicking_0189B4:
    LDA.w Sprite_1528,X                     ;$0189B4 |
    BEQ .not_sliding_018A15                 ;$0189B7 |
    JSR is_touching_obj_side_018008         ;$0189B9 |
    BEQ +                                   ;$0189BC |
    STZ.b SpriteXSpeed_B6,X                 ;$0189BE |
+   JSR is_on_ground_01800E                 ;$0189C0 |
    BEQ .CODE_0189E6                        ;$0189C3 |\
    LDA.b LevelIsSlippery_86                ;$0189C5 || handle shell and sprite sliding together
    CMP.b #$01                              ;$0189C7 ||
    LDA.b #$02                              ;$0189C9 ||
    BCC +                                   ;$0189CB ||
    LSR                                     ;$0189CD ||
+   STA $00                                 ;$0189CE ||
    LDA.b SpriteXSpeed_B6,X                 ;$0189D0 ||
    CMP.b #$02                              ;$0189D2 ||
    BCC .sliding_is_over_0189FD             ;$0189D4 ||
    BPL +                                   ;$0189D6 ||
    CLC                                     ;$0189D8 ||
    ADC $00                                 ;$0189D9 ||
    CLC                                     ;$0189DB ||
    ADC $00                                 ;$0189DC ||
+   SEC                                     ;$0189DE ||
    SBC $00                                 ;$0189DF ||
    STA.b SpriteXSpeed_B6,X                 ;$0189E1 ||
    JSR try_create_smoke_01804E             ;$0189E3 |/
.CODE_0189E6:
    STZ.w SpriteAnimationTimer_1570,X       ;$0189E6 |
    JSR CODE_018B43                         ;$0189E9 |
    LDA.b #$E6                              ;$0189EC |
    LDY.b SpriteNumber_9E,X                 ;$0189EE |
    CPY.b #!BlueKoopa_02                    ;$0189F0 |
    BEQ +                                   ;$0189F2 |
    LDA.b #$86                              ;$0189F4 |
+   LDY.w SpriteOAMIndex_15EA,X             ;$0189F6 |
    STA.w $0302,Y                           ;$0189F9 |
    RTS                                     ;$0189FC |

.sliding_is_over_0189FD:
    JSR is_on_ground_01800E                 ;$0189FD |
    BEQ ++                                  ;$018A00 |\
    LDA.b #$FF                              ;$018A02 ||
    LDY.b SpriteNumber_9E,X                 ;$018A04 ||
    CPY.b #!BlueKoopa_02                    ;$018A06 ||
    BNE +                                   ;$018A08 ||
    LDA.b #$A0                              ;$018A0A ||
+   STA.w Sprite_163E,X                     ;$018A0C |/ set some stun timer
++  STZ.w Sprite_1528,X                     ;$018A0F | remove koopa sliding flag
    JMP set_koopa_animation_018913          ;$018A12 |

.not_sliding_018A15:
    LDA.w Sprite_1534,X                     ;$018A15 |
    BEQ .not_pushed_by_shell_018A88         ;$018A18 |
    LDY.w Sprite_160E,X                     ;$018A1A | pushed by a shell:
    LDA.w SpriteStatus_14C8,Y               ;$018A1D |
    CMP.b #!StatusKicked_0A                 ;$018A20 |
    BEQ .CODE_018A29                        ;$018A22 |
    STZ.w Sprite_1534,X                     ;$018A24 |
    BRA .CODE_018A62                        ;$018A27 |

.CODE_018A29:
    STA.w Sprite_1528,Y                     ;$018A29 |
    JSR is_touching_obj_side_018008         ;$018A2C |
    BEQ ..CODE_018A38                       ;$018A2F |
    LDA.b #$00                              ;$018A31 |
    STA.w SpriteXSpeed_B6,Y                 ;$018A33 |
    STA.b SpriteXSpeed_B6,X                 ;$018A36 |
..CODE_018A38:
    JSR is_on_ground_01800E                 ;$018A38 |
    BEQ .CODE_018A62                        ;$018A3B |
    LDA.b LevelIsSlippery_86                ;$018A3D |
    CMP.b #$01                              ;$018A3F |
    LDA.b #$02                              ;$018A41 |
    BCC ..CODE_018A46                       ;$018A43 |
    LSR                                     ;$018A45 |
..CODE_018A46:
    STA $00                                 ;$018A46 |
    LDA.w SpriteXSpeed_B6,Y                 ;$018A48 |
    CMP.b #$02                              ;$018A4B |
    BCC .CODE_018A69                        ;$018A4D |
    BPL ..CODE_018A57                       ;$018A4F |
    CLC                                     ;$018A51 |
    ADC $00                                 ;$018A52 |
    CLC                                     ;$018A54 |
    ADC $00                                 ;$018A55 |
..CODE_018A57:
    SEC                                     ;$018A57 |
    SBC $00                                 ;$018A58 |
    STA.w SpriteXSpeed_B6,Y                 ;$018A5A |
    STA.b SpriteXSpeed_B6,X                 ;$018A5D |
    JSR try_create_smoke_01804E             ;$018A5F |
.CODE_018A62:
    STZ.w SpriteAnimationTimer_1570,X       ;$018A62 |
    JSR CODE_018B43                         ;$018A65 |
    RTS                                     ;$018A68 |

.CODE_018A69:
    LDA.b #$00                              ;$018A69 |
    STA.b SpriteXSpeed_B6,X                 ;$018A6B |
    STA.w SpriteXSpeed_B6,Y                 ;$018A6D |
    STZ.w Sprite_1534,X                     ;$018A70 |
    LDA.b #!StatusCarryable_09              ;$018A73 |
    STA.w SpriteStatus_14C8,Y               ;$018A75 |
    PHX                                     ;$018A78 |
    TYX                                     ;$018A79 |
    JSR make_carryable_or_stunned_01AA0B    ;$018A7A |
    LDA.w SpriteStun_1540,X                 ;$018A7D |
    BEQ ..CODE_018A87                       ;$018A80 |
    LDA.b #$FF                              ;$018A82 |
    STA.w SpriteStun_1540,X                 ;$018A84 |
..CODE_018A87:
    PLX
.not_pushed_by_shell_018A88:
    LDA.b SpritePhase_C2,X                  ;$018A88 |
    BEQ .not_flipping_shell_018A9B          ;$018A8A |
    DEC.b SpritePhase_C2,X                  ;$018A8C | flipping shell:
    CMP.b #$08                              ;$018A8E |
    LDA.b #$04                              ;$018A90 |
    BCS ..CODE_018A96                       ;$018A92 |
    LDA.b #$00                              ;$018A94 |
..CODE_018A96:
    STA.w SpriteAnimation_1602,X            ;$018A96 |
    BRA CODE_018B00                         ;$018A99 | mario and sprite interactions

.not_flipping_shell_018A9B:
    LDA.w SpriteLava_1558,X                 ;$018A9B |
    CMP.b #$01                              ;$018A9E |
    BNE spr_0_to_13_main_018B0A             ;$018AA0 |
    LDY.w Sprite_1594,X                     ;$018AA2 |
    LDA.w SpriteStatus_14C8,Y               ;$018AA5 |
    CMP.b #!StatusNormal_08                 ;$018AA8 |
    BCC +                                   ;$018AAA |
    LDA.w SpriteYSpeed_AA,Y                 ;$018AAC |
    BMI +                                   ;$018AAF |
    LDA.w SpriteNumber_9E,Y                 ;$018AB1 |
    CMP.b #!Coin_21                         ;$018AB4 |
    BEQ +                                   ;$018AB6 |
    JSL get_1st_sprite_hitbox_03B69F        ;$018AB8 |
    PHX                                     ;$018ABC |
    TYX                                     ;$018ABD |
    JSL get_2nd_sprite_hitbox_03B6E5        ;$018ABE |
    PLX                                     ;$018AC2 |
    JSL check_for_contact_03B72B            ;$018AC3 |
    BCC +                                   ;$018AC7 |
    JSR erase_sprite_offscreen_01AC80       ;$018AC9 |
    LDY.w Sprite_1594,X                     ;$018ACC |
    LDA.b #$10                              ;$018ACF |
    STA.w SpriteLava_1558,Y                 ;$018AD1 |
    LDA.b SpriteNumber_9E,X                 ;$018AD4 |
    STA.w Sprite_160E,Y                     ;$018AD6 |
+   RTS                                     ;$018AD9 |

explode_bomb_018ADA:
    PHB
    LDA.b #$02                              ;$018ADB |
    PHA                                     ;$018ADD |
    PLB                                     ;$018ADE |
    JSL explode_bomb_028086                 ;$018ADF |
    PLB                                     ;$018AE3 |
    RTS                                     ;$018AE4 |

main_bobomb_018AE5:
    LDA.w Sprite_1534,X                     ;$018AE5 |
    BNE explode_bomb_018ADA                 ;$018AE8 |
    LDA.w SpriteStun_1540,X                 ;$018AEA |
    BNE main_spr_0to13_start_018AFC         ;$018AED |
    LDA.b #!StatusCarryable_09              ;$018AEF |
    STA.w SpriteStatus_14C8,X               ;$018AF1 |
    LDA.b #$40                              ;$018AF4 |
    STA.w SpriteStun_1540,X                 ;$018AF6 |
    JMP draw_16x16_sprite_019F0D            ;$018AF9 |

main_spr_0to13_start_018AFC:
    LDA.b SpriteLock_9D                     ;$018AFC |
    BEQ spr_0_to_13_main_018B0A             ;$018AFE |
CODE_018B00:
    JSR mario_sprite_interact_01A7E4        ;$018B00 |
CODE_018B03:
    JSR subsprite_sprite_interact_01A40D    ;$018B03 |
    JSR spr_0_to_13_gfx_018BC3              ;$018B06 |
    RTS                                     ;$018B09 |

spr_0_to_13_main_018B0A:
    JSR is_on_ground_01800E                 ;$018B0A |
    BEQ .CODE_018B2E                        ;$018B0D |
    LDY.b SpriteNumber_9E,X                 ;$018B0F |
    LDA.w spr_0_to_13_prop_0188F0,Y         ;$018B11 |
    LSR                                     ;$018B14 |
    LDY.w SpriteDir_157C,X                  ;$018B15 |
    BCC +                                   ;$018B18 |
    INY                                     ;$018B1A |
    INY                                     ;$018B1B |
+   LDA.w spr_0_to_13_speed_x_0188EC,Y      ;$018B1C |
    EOR.w SpriteSlope_15B8,X                ;$018B1F |
    ASL                                     ;$018B22 |
    LDA.w spr_0_to_13_speed_x_0188EC,Y      ;$018B23 |
    BCC +                                   ;$018B26 |
    CLC                                     ;$018B28 |
    ADC.w SpriteSlope_15B8,X                ;$018B29 |
+   STA.b SpriteXSpeed_B6,X                 ;$018B2C |
.CODE_018B2E:
    LDY.w SpriteDir_157C,X                  ;$018B2E |
    TYA                                     ;$018B31 |
    INC A                                   ;$018B32 |
    AND.w SpriteBlocked_1588,X              ;$018B33 |
    AND.b #$03                              ;$018B36 |
    BEQ +                                   ;$018B38 |
    STZ.b SpriteXSpeed_B6,X                 ;$018B3A |
+   JSR is_touching_ceiling_018014          ;$018B3C |
    BEQ CODE_018B43                         ;$018B3F |
    STZ.b SpriteYSpeed_AA,X                 ;$018B41 |
CODE_018B43:
    JSR handle_sprite_offscreen_01AC31      ;$018B43 |
    JSR update_sprite_pos_019032            ;$018B46 |
    JSR set_animation_frame_018E5F          ;$018B49 |
    JSR is_on_ground_01800E                 ;$018B4C |
    BEQ .SpriteInAir                        ;$018B4F |
.SpriteOnGround:
    JSR set_some_y_speed_019A04             ;$018B51 |
    STZ.w Sprite_151C,X                     ;$018B54 |
    LDY.b SpriteNumber_9E,X                 ;$018B57 |
    LDA.w spr_0_to_13_prop_0188F0,Y         ;$018B59 |
    PHA                                     ;$018B5C |
    AND.b #$04                              ;$018B5D |
    BEQ .DontFollowMario                    ;$018B5F |
    LDA.w SpriteAnimationTimer_1570,X       ;$018B61 |
    AND.b #$7F                              ;$018B64 |
    BNE .DontFollowMario                    ;$018B66 |
    LDA.w SpriteDir_157C,X                  ;$018B68 |
    PHA                                     ;$018B6B |
    JSR face_mario_01857C                   ;$018B6C |
    PLA                                     ;$018B6F |
    CMP.w SpriteDir_157C,X                  ;$018B70 |
    BEQ .DontFollowMario                    ;$018B73 |
    LDA.b #$08                              ;$018B75 |
    STA.w SpriteTurnTimer_15AC,X            ;$018B77 |
.DontFollowMario:
    PLA
    AND.b #$08                              ;$018B7B |
    BEQ +                                   ;$018B7D |
    JSR jump_over_shells_018898             ;$018B7F |
+   BRA .CODE_018BB0                        ;$018B82 |

.SpriteInAir:
    LDY.b SpriteNumber_9E,X                 ;$018B84 |
    LDA.w spr_0_to_13_prop_0188F0,Y         ;$018B86 |
    BPL .CODE_018B90                        ;$018B89 |
    JSR set_animation_frame_018E5F          ;$018B8B |
    BRA .CODE_018B93                        ;$018B8E |

.CODE_018B90:
    STZ.w SpriteAnimationTimer_1570,X       ;$018B90 |
.CODE_018B93:
    LDA.w spr_0_to_13_prop_0188F0,Y         ;$018B93 |
    AND.b #$02                              ;$018B96 |
    BEQ .CODE_018BB0                        ;$018B98 |
    LDA.w Sprite_151C,X                     ;$018B9A |
    ORA.w SpriteLava_1558,X                 ;$018B9D |
    ORA.w Sprite_1528,X                     ;$018BA0 |
    ORA.w Sprite_1534,X                     ;$018BA3 |
    BNE .CODE_018BB0                        ;$018BA6 |
    JSR flip_sprite_dir_019098              ;$018BA8 |
    LDA.b #$01                              ;$018BAB |
    STA.w Sprite_151C,X                     ;$018BAD |
.CODE_018BB0:
    LDA.w Sprite_1528,X                     ;$018BB0 |
    BEQ .CODE_018BBA                        ;$018BB3 |
    JSR CODE_018931                         ;$018BB5 |
    BRA .CODE_018BBD                        ;$018BB8 |

.CODE_018BBA:
    JSR mario_sprite_interact_01A7E4        ;$018BBA |
.CODE_018BBD:
    JSR subsprite_sprite_interact_01A40D    ;$018BBD |
    JSR flip_if_touching_obj_019089         ;$018BC0 |
spr_0_to_13_gfx_018BC3:
    LDA.w SpriteDir_157C,X                  ;$018BC3 |
    PHA                                     ;$018BC6 |
    LDY.w SpriteTurnTimer_15AC,X            ;$018BC7 |
    BEQ .CODE_018BDE                        ;$018BCA |
    LDA.b #$02                              ;$018BCC |
    STA.w SpriteAnimation_1602,X            ;$018BCE |
    LDA.b #$00                              ;$018BD1 |
    CPY.b #$05                              ;$018BD3 |
    BCC +                                   ;$018BD5 |
    INC A                                   ;$018BD7 |
+   EOR.w SpriteDir_157C,X                  ;$018BD8 |
    STA.w SpriteDir_157C,X                  ;$018BDB |
.CODE_018BDE:
    LDY.b SpriteNumber_9E,X                 ;$018BDE |
    LDA.w spr_0_to_13_prop_0188F0,Y         ;$018BE0 |
    AND.b #$40                              ;$018BE3 |
    BNE .CODE_018BEC                        ;$018BE5 |
    JSR draw_16x16_sprite_019F0D            ;$018BE7 |
    BRA .DoneWithSprite                     ;$018BEA |

.CODE_018BEC:
    LDA.w SpriteAnimation_1602,X            ;$018BEC |
    LSR                                     ;$018BEF |
    LDA.b SpriteYPosLow_D8,X                ;$018BF0 |
    PHA                                     ;$018BF2 |
    SBC.b #$0F                              ;$018BF3 |
    STA.b SpriteYPosLow_D8,X                ;$018BF5 |
    LDA.w SpriteYPosHigh_14D4,X             ;$018BF7 |
    PHA                                     ;$018BFA |
    SBC.b #$00                              ;$018BFB |
    STA.w SpriteYPosHigh_14D4,X             ;$018BFD |
    JSR draw_2_16x16_sprite_019D67          ;$018C00 |
    PLA                                     ;$018C03 |
    STA.w SpriteYPosHigh_14D4,X             ;$018C04 |
    PLA                                     ;$018C07 |
    STA.b SpriteYPosLow_D8,X                ;$018C08 |
    LDA.b SpriteNumber_9E,X                 ;$018C0A |
    CMP.b #!GreenShellFly_08                ;$018C0C |
    BCC .DoneWithSprite                     ;$018C0E |
    JSR koopa_wing_gfx_rt_019E28            ;$018C10 |
.DoneWithSprite:
    PLA
    STA.w SpriteDir_157C,X                  ;$018C14 |
    RTS                                     ;$018C17 |

main_spiny_egg_018C18:
    LDA.b SpriteLock_9D                     ;$018C18 |
    BNE .CODE_018C44                        ;$018C1A |
    LDA.w SpriteStatus_14C8,X               ;$018C1C |
    CMP.b #!StatusNormal_08                 ;$018C1F |
    BNE .CODE_018C44                        ;$018C21 |
    JSR set_animation_frame_018E5F          ;$018C23 |
    JSR update_sprite_pos_019032            ;$018C26 |
    DEC.b SpriteYSpeed_AA,X                 ;$018C29 |
    JSR is_on_ground_01800E                 ;$018C2B |
    BEQ +                                   ;$018C2E |
    LDA.b #$13                              ;$018C30 |
    STA.b SpriteNumber_9E,X                 ;$018C32 |
    JSL init_sprite_tables_07F7D2           ;$018C34 |
    JSR face_mario_01857C                   ;$018C38 |
    JSR CODE_0197D5                         ;$018C3B |
+   JSR flip_if_touching_obj_019089         ;$018C3E |
    JSR sprite_vs_sprite_or_mario_018FC1    ;$018C41 |
.CODE_018C44:
    JSR handle_sprite_offscreen_01AC31      ;$018C44 |
    LDA.b #$02                              ;$018C47 |
    JSR draw_4_8x8_sprite_019CF3            ;$018C49 |
    RTS                                     ;$018C4C |

main_green_parakoopa_018C4D:
    LDA.b SpriteLock_9D                     ;$018C4D |
    BNE CODE_018CB7                         ;$018C4F |
    LDY.w SpriteDir_157C,X                  ;$018C51 |
    LDA.w spr_0_to_13_speed_x_0188EC,Y      ;$018C54 |
    EOR.w SpriteSlope_15B8,X                ;$018C57 |
    ASL                                     ;$018C5A |
    LDA.w spr_0_to_13_speed_x_0188EC,Y      ;$018C5B |
    BCC +                                   ;$018C5E |
    CLC                                     ;$018C60 |
    ADC.w SpriteSlope_15B8,X                ;$018C61 |
+   STA.b SpriteXSpeed_B6,X                 ;$018C64 |
    TYA                                     ;$018C66 |
    INC A                                   ;$018C67 |
    AND.w SpriteBlocked_1588,X              ;$018C68 |
    AND.b #$03                              ;$018C6B |
    BEQ .CODE_018C71                        ;$018C6D |
    STZ.b SpriteXSpeed_B6,X                 ;$018C6F |
.CODE_018C71:
    LDA.b SpriteNumber_9E,X                 ;$018C71 |
    CMP.b #!GreenShellFly_08                ;$018C73 |
    BNE .CODE_018C8C                        ;$018C75 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$018C77 |
    LDY.b #$FC                              ;$018C7A |
    LDA.w SpriteAnimationTimer_1570,X       ;$018C7C |
    AND.b #$20                              ;$018C7F |
    BEQ +                                   ;$018C81 |
    LDY.b #$04                              ;$018C83 |
+   STY.b SpriteYSpeed_AA,X                 ;$018C85 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$018C87 |
    BRA .CODE_018C91                        ;$018C8A |

.CODE_018C8C:
    JSR update_sprite_pos_019032            ;$018C8C |
    DEC.b SpriteYSpeed_AA,X                 ;$018C8F |
.CODE_018C91:
    JSR sprite_vs_sprite_or_mario_018FC1    ;$018C91 |
    JSR is_touching_ceiling_018014          ;$018C94 |
    BEQ +                                   ;$018C97 |
    STZ.b SpriteYSpeed_AA,X                 ;$018C99 |
+   JSR is_on_ground_01800E                 ;$018C9B |
    BEQ .CODE_018CAE                        ;$018C9E |
    JSR set_some_y_speed_019A04             ;$018CA0 |
    LDA.b #$D0                              ;$018CA3 |
    LDY.w Sprite_160E,X                     ;$018CA5 |
    BNE +                                   ;$018CA8 |
    LDA.b #$B0                              ;$018CAA |
+   STA.b SpriteYSpeed_AA,X                 ;$018CAC |
.CODE_018CAE:
    JSR flip_if_touching_obj_019089         ;$018CAE |
    JSR set_animation_frame_018E5F          ;$018CB1 |
    JSR handle_sprite_offscreen_01AC31      ;$018CB4 |
CODE_018CB7:
    JMP spr_0_to_13_gfx_018BC3              ;$018CB7 |

DATA_018CBA:
    db $FF,$01

DATA_018CBC:
    db $F0,$10

main_red_parakoopa_horz_018CBE:
    JSR handle_special_spr_offscreen_01AC2B ;$018CBE |
    BRA CODE_018CC6                         ;$018CC1 |

main_red_vert_parakoopa_018CC3:
    JSR handle_sprite_offscreen_01AC31      ;$018CC3 |
CODE_018CC6:
    LDA.b SpriteLock_9D                     ;$018CC6 |
    BNE .CODE_018D2A                        ;$018CC8 |
    LDA.w SpriteDir_157C,X                  ;$018CCA |
    PHA                                     ;$018CCD |
    JSR update_direction_019A15             ;$018CCE |
    PLA                                     ;$018CD1 |
    CMP.w SpriteDir_157C,X                  ;$018CD2 |
    BEQ +                                   ;$018CD5 |
    LDA.b #$08                              ;$018CD7 |
    STA.w SpriteTurnTimer_15AC,X            ;$018CD9 |
+   JSR set_animation_frame_018E5F          ;$018CDC |
    LDA.b SpriteNumber_9E,X                 ;$018CDF |
    CMP.b #!RedShellFlyV_0A                 ;$018CE1 |
    BNE .CODE_018CEA                        ;$018CE3 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$018CE5 |
    BRA .CODE_018CFD                        ;$018CE8 |

.CODE_018CEA:
    LDY.b #$FC                              ;$018CEA |
    LDA.w SpriteAnimationTimer_1570,X       ;$018CEC |
    AND.b #$20                              ;$018CEF |
    BEQ .CODE_018CF5                        ;$018CF1 |
    LDY.b #$04                              ;$018CF3 |
.CODE_018CF5:
    STY.b SpriteYSpeed_AA,X                 ;$018CF5 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$018CF7 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$018CFA |
.CODE_018CFD:
    LDA.w SpriteStun_1540,X                 ;$018CFD |
    BNE .CODE_018D27                        ;$018D00 |
    INC.b SpritePhase_C2,X                  ;$018D02 |
    LDA.b SpritePhase_C2,X                  ;$018D04 |
    AND.b #$03                              ;$018D06 |
    BNE .CODE_018D27                        ;$018D08 |
    LDA.w Sprite_151C,X                     ;$018D0A |
    AND.b #$01                              ;$018D0D |
    TAY                                     ;$018D0F |
    LDA.b SpriteXSpeed_B6,X                 ;$018D10 |
    CLC                                     ;$018D12 |
    ADC.w DATA_018CBA,Y                     ;$018D13 |
    STA.b SpriteYSpeed_AA,X                 ;$018D16 |
    STA.b SpriteXSpeed_B6,X                 ;$018D18 |
    CMP.w DATA_018CBC,Y                     ;$018D1A |
    BNE .CODE_018D27                        ;$018D1D |
    INC.w Sprite_151C,X                     ;$018D1F |
    LDA.b #$30                              ;$018D22 |
    STA.w SpriteStun_1540,X                 ;$018D24 |
.CODE_018D27:
    JSR sprite_vs_sprite_or_mario_018FC1    ;$018D27 |
.CODE_018D2A:
    JSR CODE_018CB7                         ;$018D2A |
    RTS                                     ;$018D2D |

main_winged_goomba_018D2D:
    JSR handle_sprite_offscreen_01AC31      ;$018D2E |
    LDA.b SpriteLock_9D                     ;$018D31 |
    BEQ .CODE_018D39                        ;$018D33 |
    JSR CODE_018DAC                         ;$018D35 |
    RTS                                     ;$018D38 |

.CODE_018D39:
    JSR CODE_018DBB                         ;$018D39 |
    JSR update_sprite_pos_019032            ;$018D3C |
    DEC.b SpriteYSpeed_AA,X                 ;$018D3F |
    LDA.b SpritePhase_C2,X                  ;$018D41 |
    LSR                                     ;$018D43 |
    LSR                                     ;$018D44 |
    LSR                                     ;$018D45 |
    AND.b #$01                              ;$018D46 |
    STA.w SpriteAnimation_1602,X            ;$018D48 |
    JSR CODE_018DAC                         ;$018D4B |
    INC.b SpritePhase_C2,X                  ;$018D4E |
    LDA.w Sprite_151C,X                     ;$018D50 |
    BNE +                                   ;$018D53 |
    LDA.b SpriteYSpeed_AA,X                 ;$018D55 |
    BPL +                                   ;$018D57 |
    INC.w SpriteAnimationTimer_1570,X       ;$018D59 |
    INC.w SpriteAnimationTimer_1570,X       ;$018D5C |
+   INC.w SpriteAnimationTimer_1570,X       ;$018D5F |
    JSR is_touching_ceiling_018014          ;$018D62 |
    BEQ +                                   ;$018D65 |
    STZ.b SpriteYSpeed_AA,X                 ;$018D67 |
+   JSR is_on_ground_01800E                 ;$018D69 |
    BEQ .CODE_018DA5                        ;$018D6C |
    LDA.b SpritePhase_C2,X                  ;$018D6E |
    AND.b #$3F                              ;$018D70 |
    BNE +                                   ;$018D72 |
    JSR face_mario_01857C                   ;$018D74 |
+   JSR set_some_y_speed_019A04             ;$018D77 |
    LDA.w Sprite_151C,X                     ;$018D7A |
    BNE +                                   ;$018D7D |
    STZ.w SpriteAnimationTimer_1570,X       ;$018D7F |
+   LDA.w SpriteStun_1540,X                 ;$018D82 |
    BNE .CODE_018DA5                        ;$018D85 |
    INC.w Sprite_151C,X                     ;$018D87 |
    LDY.b #$F0                              ;$018D8A |
    LDA.w Sprite_151C,X                     ;$018D8C |
    CMP.b #$04                              ;$018D8F |
    BNE +                                   ;$018D91 |
    STZ.w Sprite_151C,X                     ;$018D93 |
    JSL get_RNG_01ACF7                      ;$018D96 |
    AND.b #$3F                              ;$018D9A |
    ORA.b #$50                              ;$018D9C |
    STA.w SpriteStun_1540,X                 ;$018D9E |
    LDY.b #$D0                              ;$018DA1 |
+   STY.b SpriteYSpeed_AA,X                 ;$018DA3 |
.CODE_018DA5:
    JSR flip_if_touching_obj_019089         ;$018DA5 |
    JSR sprite_vs_sprite_or_mario_018FC1    ;$018DA8 |
    RTS                                     ;$018DAB |

CODE_018DAC:
    JSR goomba_wing_gfx_rt_018DE9           ;$018DAC |
    LDA.w SpriteOAMIndex_15EA,X             ;$018DAF |
    CLC                                     ;$018DB2 |
    ADC.b #$04                              ;$018DB3 |
    STA.w SpriteOAMIndex_15EA,X             ;$018DB5 |
    JMP draw_16x16_sprite_019F0D            ;$018DB8 |

CODE_018DBB:
    LDA.b #$F8                              ;$018DBB |
    LDY.w SpriteDir_157C,X                  ;$018DBD |
    BNE +                                   ;$018DC0 |
    LDA.b #$08                              ;$018DC2 |
+   STA.b SpriteXSpeed_B6,X                 ;$018DC4 |
    RTS                                     ;$018DC6 |

DATA_018DC7:
    db $F7,$0B,$F6,$0D,$FD,$0C,$FC,$0D
    db $0B,$F5,$0A,$F3,$0B,$FC,$0C,$FB
DATA_018DD7:
    db $F7,$F7,$F8,$F8,$01,$01,$02,$02
goomba_wing_gfx_prop_018DDF:
    db $46,$06

goomba_wing_tiles_018DE1:
    db $C6,$C6,$5D,$5D

goomba_wing_tile_size_018DE5:
    db $02,$02,$00,$00

goomba_wing_gfx_rt_018DE9:
    JSR get_draw_info_bnk1_01A365           ;$018DE9 |
    LDA.w SpriteAnimationTimer_1570,X       ;$018DEC |
    LSR                                     ;$018DEF |
    LSR                                     ;$018DF0 |
    AND.b #$02                              ;$018DF1 |
    CLC                                     ;$018DF3 |
    ADC.w SpriteAnimation_1602,X            ;$018DF4 |
    STA $05                                 ;$018DF7 |
    ASL                                     ;$018DF9 |
    STA $02                                 ;$018DFA |
    LDA.w SpriteDir_157C,X                  ;$018DFC |
    STA $04                                 ;$018DFF |
    LDY.w SpriteOAMIndex_15EA,X             ;$018E01 |
    PHX                                     ;$018E04 |
    LDX.b #$01                              ;$018E05 |
.repeat_018E07:
    STX $03                                 ;$018E07 |
    TXA                                     ;$018E09 |
    CLC                                     ;$018E0A |
    ADC $02                                 ;$018E0B |
    PHA                                     ;$018E0D |
    LDX $04                                 ;$018E0E |
    BNE +                                   ;$018E10 |
    CLC                                     ;$018E12 |
    ADC.b #$08                              ;$018E13 |
+   TAX                                     ;$018E15 |
    LDA $00                                 ;$018E16 |
    CLC                                     ;$018E18 |
    ADC.w DATA_018DC7,X                     ;$018E19 |
    STA.w $0300,Y                           ;$018E1C |
    PLX                                     ;$018E1F |
    LDA $01                                 ;$018E20 |
    CLC                                     ;$018E22 |
    ADC.w DATA_018DD7,X                     ;$018E23 |
    STA.w $0301,Y                           ;$018E26 |
    LDX $05                                 ;$018E29 |
    LDA.w goomba_wing_tiles_018DE1,X        ;$018E2B |
    STA.w $0302,Y                           ;$018E2E |
    PHY                                     ;$018E31 |
    TYA                                     ;$018E32 |
    LSR                                     ;$018E33 |
    LSR                                     ;$018E34 |
    TAY                                     ;$018E35 |
    LDA.w goomba_wing_tile_size_018DE5,X    ;$018E36 |
    STA.w OAMTileSize_0420+$40,Y            ;$018E39 | $0460,Y
    PLY                                     ;$018E3C |
    LDX $03                                 ;$018E3D |
    LDA $04                                 ;$018E3F |
    LSR                                     ;$018E41 |
    LDA.w goomba_wing_gfx_prop_018DDF,X     ;$018E42 |
    BCS +                                   ;$018E45 |
    EOR.b #$40                              ;$018E47 |
+   ORA.b SpriteYXPPCCCT_64                 ;$018E49 |
    STA.w $0303,Y                           ;$018E4B |
    TYA                                     ;$018E4E |
    CLC                                     ;$018E4F |
    ADC.b #$08                              ;$018E50 |
    TAY                                     ;$018E52 |
    DEX                                     ;$018E53 |
    BPL .repeat_018E07                      ;$018E54 |
    PLX                                     ;$018E56 |
    LDY.b #$FF                              ;$018E57 |
    LDA.b #$02                              ;$018E59 |
    JSR finish_OAM_write_01B7BB             ;$018E5B |
    RTS                                     ;$018E5E |

set_animation_frame_018E5F:
    INC.w SpriteAnimationTimer_1570,X       ;$018E5F |
    LDA.w SpriteAnimationTimer_1570,X       ;$018E62 |
    LSR                                     ;$018E65 |
    LSR                                     ;$018E66 |
    LSR                                     ;$018E67 |
    AND.b #$01                              ;$018E68 |
    STA.w SpriteAnimation_1602,X            ;$018E6A |
    RTS                                     ;$018E6D |

piranha_speed_018E6E:
    db $00,$F0,$00,$10

piran_time_in_state_018E72:
    db $20,$30,$20,$30

main_classic_piranhas_018E76:
    LDA.w Sprite_1594,X                     ;$018E76 |
    BNE .CODE_018E9A                        ;$018E79 |
    LDA.b SpriteYXPPCCCT_64                 ;$018E7B |
    PHA                                     ;$018E7D |
    LDA.w SpriteOnTongue_15D0,X             ;$018E7E |
    BNE +                                   ;$018E81 |
    LDA.b #!Priority1_10                    ;$018E83 |
    STA.b SpriteYXPPCCCT_64                 ;$018E85 |
+   JSR draw_2_16x16_sprite_019D67          ;$018E87 |
    LDY.w SpriteOAMIndex_15EA,X             ;$018E8A |
    LDA.w $030B,Y                           ;$018E8D |
    AND.b #$F1                              ;$018E90 |
    ORA.b #$0B                              ;$018E92 |
    STA.w $030B,Y                           ;$018E94 |
    PLA                                     ;$018E97 |
    STA.b SpriteYXPPCCCT_64                 ;$018E98 |
.CODE_018E9A:
    JSR handle_sprite_offscreen_01AC31      ;$018E9A |
    LDA.b SpriteLock_9D                     ;$018E9D |
    BNE return_018EC7                       ;$018E9F |
    JSR set_animation_frame_018E5F          ;$018EA1 |
    LDA.w Sprite_1594,X                     ;$018EA4 |
    BNE +                                   ;$018EA7 |
    JSR sprite_vs_sprite_or_mario_018FC1    ;$018EA9 |
+   LDA.b SpritePhase_C2,X                  ;$018EAC|
    AND.b #$03                              ;$018EAE |
    TAY                                     ;$018EB0 |
    LDA.w SpriteStun_1540,X                 ;$018EB1 |
    BEQ change_piranha_state_018EC8         ;$018EB4 |
    LDA.w piranha_speed_018E6E,Y            ;$018EB6 |
    LDY.b SpriteNumber_9E,X                 ;$018EB9 |
    CPY.b #!DownPiranhaPlant_2A             ;$018EBB |
    BNE +                                   ;$018EBD |\
    EOR.b #$FF                              ;$018EBF ||
    INC A                                   ;$018EC1 |/
+   STA.b SpriteYSpeed_AA,X                 ;$018EC2 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$018EC4 |
return_018EC7:
    RTS                                     ;$018EC7 |

change_piranha_state_018EC8:
    LDA.b SpritePhase_C2,X                  ;$018EC8 |
    AND.b #$03                              ;$018ECA |
    STA $00                                 ;$018ECC |
    BNE +                                   ;$018ECE |
    JSR get_player_spr_relative_x_01AD30    ;$018ED0 |
    LDA $0F                                 ;$018ED3 |
    CLC                                     ;$018ED5 |
    ADC.b #$1B                              ;$018ED6 |
    CMP.b #$37                              ;$018ED8 |
    LDA.b #$01                              ;$018EDA |
    STA.w Sprite_1594,X                     ;$018EDC |
    BCC .return_018EEE                      ;$018EDF |
+   STZ.w Sprite_1594,X                     ;$018EE1 |
    LDY $00                                 ;$018EE4 |
    LDA.w piran_time_in_state_018E72,Y      ;$018EE6 |
    STA.w SpriteStun_1540,X                 ;$018EE9 |
    INC.b SpritePhase_C2,X                  ;$018EEC |
.return_018EEE:
    RTS                                     ;$018EEE |

CODE_018EEF:
    LDY.b #$07                              ;$018EEF |
-   LDA.w ExtSprNumber_170B,Y               ;$018EF1 |
    BEQ .CODE_018F07                        ;$018EF4 |
    DEY                                     ;$018EF6 |
    BPL -                                   ;$018EF7 |
    DEC.w ExtSpriteSlotIdx_18FC             ;$018EF9 |
    BPL +                                   ;$018EFC |
    LDA.b #$07                              ;$018EFE |
    STA.w ExtSpriteSlotIdx_18FC             ;$018F00 |
+   LDY.w ExtSpriteSlotIdx_18FC             ;$018F03 |
.return_018F06:
    RTS                                     ;$018F06 |

.CODE_018F07:
    LDA.w SpriteOffscreenX_15A0,X           ;$018F07 |
    BNE .return_018F06                      ;$018F0A |
    RTS                                     ;$018F0C |

main_hopping_flame_018F0D:
    LDA.b SpriteLock_9D                     ;$018F0D |
    BNE .CODE_018F49                        ;$018F0F |
    INC.w SpriteAnimation_1602,X            ;$018F11 |
    JSR set_animation_frame_018E5F          ;$018F14 |
    JSR update_sprite_pos_019032            ;$018F17 |
    DEC.b SpriteYSpeed_AA,X                 ;$018F1A |
    JSR CODE_018DBB                         ;$018F1C |
    ASL.b SpriteXSpeed_B6,X                 ;$018F1F |
    JSR is_on_ground_01800E                 ;$018F21 |
    BEQ .CODE_018F43                        ;$018F24 |
    STZ.b SpriteXSpeed_B6,X                 ;$018F26 |
    JSR set_some_y_speed_019A04             ;$018F28 |
    LDA.w SpriteStun_1540,X                 ;$018F2B |
    BEQ .CODE_018F38                        ;$018F2E |
    DEC A                                   ;$018F30 |
    BNE .CODE_018F43                        ;$018F31 |
    JSR CODE_018F50                         ;$018F33 |
    BRA .CODE_018F43                        ;$018F36 |

.CODE_018F38:
    JSL get_RNG_01ACF7                      ;$018F38 |
    AND.b #$1F                              ;$018F3C |
    ORA.b #$20                              ;$018F3E |
    STA.w SpriteStun_1540,X                 ;$018F40 |
.CODE_018F43:
    JSR flip_if_touching_obj_019089         ;$018F43 |
    JSR mario_sprite_interact_01A7E4        ;$018F46 |
.CODE_018F49:
    JSR handle_sprite_offscreen_01AC31      ;$018F49 |
    JSR draw_16x16_sprite_019F0D            ;$018F4C |
    RTS                                     ;$018F4F |

CODE_018F50:
    JSL get_RNG_01ACF7                      ;$018F50 |
    AND.b #$0F                              ;$018F54 |
    ORA.b #$D0                              ;$018F56 |
    STA.b SpriteYSpeed_AA,X                 ;$018F58 |
    LDA.w RandomNumber_148D                 ;$018F5A |
    AND.b #$03                              ;$018F5D |
    BNE +                                   ;$018F5F |
    JSR face_mario_01857C                   ;$018F61 |
+   JSR is_spr_offscreen_0180CB             ;$018F64 |
    BNE +                                   ;$018F67 |
    JSR CODE_018EEF                         ;$018F69 |
    LDA.b SpriteXPosLow_E4,X                ;$018F6C |
    CLC                                     ;$018F6E |
    ADC.b #$04                              ;$018F6F |
    STA.w ExtSprXPosLow_171F,Y              ;$018F71 |
    LDA.w SpriteXPosHigh_14E0,X             ;$018F74 |
    ADC.b #$00                              ;$018F77 |
    STA.w ExtSprXPosHigh_1733,Y             ;$018F79 |
    LDA.b SpriteYPosLow_D8,X                ;$018F7C |
    CLC                                     ;$018F7E |
    ADC.b #$08                              ;$018F7F |
    STA.w ExtSprYPosLow_1715,Y              ;$018F81 |
    LDA.w SpriteYPosHigh_14D4,X             ;$018F84 |
    ADC.b #$00                              ;$018F87 |
    STA.w ExtSprYPosHigh_1729,Y             ;$018F89 |
    LDA.b #$03                              ;$018F8C |
    STA.w ExtSprNumber_170B,Y               ;$018F8E |
    LDA.b #$FF                              ;$018F91 |
    STA.w ExtSprTimer_176F,Y                ;$018F93 |
+   RTS                                     ;$018F96 |

main_lakitu_018F97:
    LDY.b #$00                              ;$018F97 |
    LDA.w SpriteLava_1558,X                 ;$018F99 |
    BEQ +                                   ;$018F9C |
    LDY.b #$02                              ;$018F9E |
+   TYA                                     ;$018FA0 |
    STA.w SpriteAnimation_1602,X            ;$018FA1 |
    JSR draw_2_16x16_sprite_019D67          ;$018FA4 |
    LDA.w SpriteLava_1558,X                 ;$018FA7 |
    BEQ +                                   ;$018FAA |
    LDY.w SpriteOAMIndex_15EA,X             ;$018FAC |
    LDA.w $0305,Y                           ;$018FAF |
    SEC                                     ;$018FB2 |
    SBC.b #$03                              ;$018FB3 |
    STA.w $0305,Y                           ;$018FB5 |
+   LDA.w Sprite_151C,X                     ;$018FB8 |
    BEQ sprite_vs_sprite_or_mario_018FC1    ;$018FBB |\ skip if Lakitu is not fishing
    JSL fishing_lakitu_02E672               ;$018FBD |/
sprite_vs_sprite_or_mario_018FC1:           ;        |
    JSR subsprite_sprite_interact_01A40D    ;$018FC1 |
    JMP mario_sprite_interact_01A7E4        ;$018FC4 |

bullet_gfx_prop_018FC7:
    db $42,$02,$03,$83,$03,$43,$03,$43
DATA_018FCF:
    db $00,$00,$01,$01,$02,$03,$03,$02
bullet_speed_x_018FD7:
    db $20,$E0,$00,$00,$18,$18,$E8,$E8
bullet_speed_y_018FDF:
    db $00,$00,$E0,$20,$E8,$18,$18,$E8

main_bullet_bill_018FE7:
    LDA.b #$01                              ;$018FE7 |
    STA.w SpriteDir_157C,X                  ;$018FE9 |
    LDA.b SpriteLock_9D                     ;$018FEC |
    BNE +                                   ;$018FEE |
    LDY.b SpritePhase_C2,X                  ;$018FF0 |
    LDA.w bullet_gfx_prop_018FC7,Y          ;$018FF2 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$018FF5 |
    LDA.w DATA_018FCF,Y                     ;$018FF8 |
    STA.w SpriteAnimation_1602,X            ;$018FFB |
    LDA.w bullet_speed_x_018FD7,Y           ;$018FFE |
    STA.b SpriteXSpeed_B6,X                 ;$019001 |
    LDA.w bullet_speed_y_018FDF,Y           ;$019003 |
    STA.b SpriteYSpeed_AA,X                 ;$019006 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$019008 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01900B |
    JSR sprite_layers_interaction_019140    ;$01900E |
    JSR sprite_vs_sprite_or_mario_018FC1    ;$019011 |
+   JSR handle_sprite_offscreen_01AC31      ;$019014 |
    LDA.b SpriteYPosLow_D8,X                ;$019017 |
    SEC                                     ;$019019 |
    SBC.b Layer1YPos_1C                     ;$01901A |
    CMP.b #$F0                              ;$01901C |
    BCC +                                   ;$01901E |
    STZ.w SpriteStatus_14C8,X               ;$019020 |
+   LDA.w SpriteStun_1540,X                 ;$019023 |
    BEQ .CODE_01902B                        ;$019026 |
    JMP CODE_019546                         ;$019028 |

.CODE_01902B:
    JMP draw_16x16_sprite_019F0D            ;$01902B |

DATA_01902E:
    db $40,$10

DATA_019030:
    db $03,$01

update_sprite_pos_019032:
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$019032 |
    LDY.b #$00                              ;$019035 |
    LDA.w SpriteInLiquid_164A,X             ;$019037 |
    BEQ +                                   ;$01903A |
    INY                                     ;$01903C |
    LDA.b SpriteYSpeed_AA,X                 ;$01903D |
    BPL +                                   ;$01903F |
    CMP.b #$E8                              ;$019041 |
    BCS +                                   ;$019043 |
    LDA.b #$E8                              ;$019045 |
    STA.b SpriteYSpeed_AA,X                 ;$019047 |
+   LDA.b SpriteYSpeed_AA,X                 ;$01904B |
    CLC                                     ;$01904B |
    ADC.w DATA_019030,Y                     ;$01904C |
    STA.b SpriteYSpeed_AA,X                 ;$01904F |
    BMI +                                   ;$019051 |
    CMP.w DATA_01902E,Y                     ;$019053 |
    BCC +                                   ;$019056 |
    LDA.w DATA_01902E,Y                     ;$019058 |
    STA.b SpriteYSpeed_AA,X                 ;$01905B |
+   LDA.b SpriteXSpeed_B6,X                 ;$01905D |
    PHA                                     ;$01905F |
    LDY.w SpriteInLiquid_164A,X             ;$019060 |
    BEQ +                                   ;$019063 |
    ASL                                     ;$019065 |
    ROR.b SpriteXSpeed_B6,X                 ;$019066 |
    LDA.b SpriteXSpeed_B6,X                 ;$019068 |
    PHA                                     ;$01906A |
    STA $00                                 ;$01906B |
    ASL                                     ;$01906D |
    ROR $00                                 ;$01906E |
    PLA                                     ;$019070 |
    CLC                                     ;$019071 |
    ADC $00                                 ;$019072 |
    STA.b SpriteXSpeed_B6,X                 ;$019074 |
+   JSR sub_spr_x_pos_no_grvty_01ABCC       ;$019076 |
    PLA                                     ;$019079 |
    STA.b SpriteXSpeed_B6,X                 ;$01907A |
    LDA.w SpriteDisableObjInt_15DC,X        ;$01907C |
    BNE +                                   ;$01907F |
    JSR sprite_layers_interaction_019140    ;$019081 |
    RTS                                     ;$019084 |

+   STZ.w SpriteBlocked_1588,X              ;$019085 |
    RTS                                     ;$019088 |

flip_if_touching_obj_019089:
    LDA.w SpriteDir_157C,X                  ;$019089 |
    INC A                                   ;$01908C |
    AND.w SpriteBlocked_1588,X              ;$01908D |
    AND.b #$03                              ;$019090 |
    BEQ +                                   ;$019092 |
    JSR flip_sprite_dir_019098              ;$019094 |
+   RTS                                     ;$019097 |

flip_sprite_dir_019098:
    LDA.w SpriteTurnTimer_15AC,X            ;$019098 |
    BNE +                                   ;$01909B |
    LDA.b #$08                              ;$01909D |
    STA.w SpriteTurnTimer_15AC,X            ;$01909F |
flip_sprite_dir_0190A2:
    LDA.b SpriteXSpeed_B6,X                 ;$0190A2 |
    EOR.b #$FF                              ;$0190A4 |
    INC A                                   ;$0190A6 |
    STA.b SpriteXSpeed_B6,X                 ;$0190A7 |
    LDA.w SpriteDir_157C,X                  ;$0190A9 |
    EOR.b #$01                              ;$0190AC |
    STA.w SpriteDir_157C,X                  ;$0190AE |
+   RTS                                     ;$0190B1 |

generic_spr_gfx_rt_2_0190B2:
    PHB
    PHK                                     ;$0190B3 |
    PLB                                     ;$0190B4 |
    JSR draw_16x16_sprite_019F0D            ;$0190B5 |
    PLB                                     ;$0190B8 |
    RTL                                     ;$0190B9 |

sprite_obj_clipping_x_0190BA:
    db $0E,$02,$08,$08,$0E,$02,$07,$07
    db $07,$07,$07,$07,$0E,$02,$08,$08
    db $10,$00,$08,$08,$0D,$02,$08,$08
    db $07,$00,$04,$04,$1F,$01,$10,$10
    db $0F,$00,$08,$08,$10,$00,$08,$08
    db $0D,$02,$08,$08,$0E,$02,$08,$08
    db $0D,$02,$08,$08,$10,$00,$08,$08
    db $1F,$00,$10,$10,$08

sprite_obj_clipping_y_0190F7:
    db $08,$08,$10,$02,$12,$12,$20,$02
    db $07,$07,$07,$07,$10,$10,$20,$0B
    db $12,$12,$20,$02,$18,$18,$20,$10
    db $04,$04,$08,$00,$10,$10,$1F,$01
    db $08,$08,$0F,$00,$08,$08,$10,$00
    db $48,$48,$50,$42,$04,$04,$08,$00
    db $00,$00,$00,$00,$08,$08,$10,$00
    db $08,$08,$10,$00,$04

sprite_block_bits_019134:
    db $01,$02,$04,$08

sprite_layers_interaction_019138:           ;------- | Sprite-object interaction routine
    PHB                                     ;$019138 | Note that while it sets the blocked bits, it does not handle them,
    PHK                                     ;$019139 | except for sprites set to "not get stuck in walls".
    PLB                                     ;$01913A | The bits should be handled from within the sprite instead
    JSR sprite_layers_interaction_019140    ;$01913B |
    PLB                                     ;$01913E |
    RTL                                     ;$01913F |

sprite_layers_interaction_019140:
    STZ.w SpriteBlockOffset_1694            ;$019140 | Clear blocked bits,
    STZ.w SpriteBlocked_1588,X              ;$019143 |  slope offset
    STZ.w SpriteSlope_15B8,X                ;$019146 |  and layer being interacted with
    STZ.w SpriteLayer_185E                  ;$019149 |
    LDA.w SpriteInLiquid_164A,X             ;$01914C | preserve in-water flag
    STA.w SpriteInterIndex_1695             ;$01914F |
    STZ.w SpriteInLiquid_164A,X             ;$019152 |
    JSR sprite_interaction_layer_019211     ;$019155 | Handle object interaction for Layer 1
    LDA.b ScreenMode_5B                     ;$019158 |\ Branch down if not set to interact with Layer 2/3
    BPL .skip_layer23_0191BE                ;$01915A |/
    INC.w SpriteLayer_185E                  ;$01915C |
    LDA.b SpriteXPosLow_E4,X                ;$01915F |
    CLC                                     ;$019161 |
    ADC.b LayerXDiff_26                     ;$019162 |
    STA.b SpriteXPosLow_E4,X                ;$019164 |
    LDA.w SpriteXPosHigh_14E0,X             ;$019166 |
    ADC.b LayerXDiff_26+1                   ;$019169 |
    STA.w SpriteXPosHigh_14E0,X             ;$01916B |
    LDA.b SpriteYPosLow_D8,X                ;$01916E |
    CLC                                     ;$019170 |
    ADC.b LayerYDiff_28                     ;$019171 |
    STA.b SpriteYPosLow_D8,X                ;$019173 |
    LDA.w SpriteYPosHigh_14D4,X             ;$019175 |
    ADC.b LayerYDiff_28+1                   ;$019178 |
    STA.w SpriteYPosHigh_14D4,X             ;$01917A |
    JSR sprite_interaction_layer_019211     ;$01917D | Handle object interaction for Layer 2/3
    LDA.b SpriteXPosLow_E4,X                ;$019180 |
    SEC                                     ;$019182 |
    SBC.b LayerXDiff_26                     ;$019183 |
    STA.b SpriteXPosLow_E4,X                ;$019185 |
    LDA.w SpriteXPosHigh_14E0,X             ;$019187 |
    SBC.b LayerXDiff_26+1                   ;$01918A |
    STA.w SpriteXPosHigh_14E0,X             ;$01918C |
    LDA.b SpriteYPosLow_D8,X                ;$01918F |
    SEC                                     ;$019191 |
    SBC.b LayerYDiff_28                     ;$019192 |
    STA.b SpriteYPosLow_D8,X                ;$019194 |
    LDA.w SpriteYPosHigh_14D4,X             ;$019196 |
    SBC.b LayerYDiff_28+1                   ;$019199 |
    STA.w SpriteYPosHigh_14D4,X             ;$01919B |
    LDA.w SpriteBlocked_1588,X              ;$01919E |
    BPL .skip_layer23_0191BE                ;$0191A1 |
    AND.b #$03                              ;$0191A3 |
    BNE .skip_layer23_0191BE                ;$0191A5 |
    LDY.b #$00                              ;$0191A7 |
    LDA.w Layer2DXPos_17BF                  ;$0191A9 |
    EOR.b #$FF                              ;$0191AC |
    INC A                                   ;$0191AE |
    BPL +                                   ;$0191AF |
    DEY                                     ;$0191B1 |
+   CLC                                     ;$0191B2 |
    ADC.b SpriteXPosLow_E4,X                ;$0191B3 |
    STA.b SpriteXPosLow_E4,X                ;$0191B5 |
    TYA                                     ;$0191B7 |
    ADC.w SpriteXPosHigh_14E0,X             ;$0191B8 |
    STA.w SpriteXPosHigh_14E0,X             ;$0191BB |
.skip_layer23_0191BE:
    LDA.w wcdj5sDp_190F,X                   ;$0191BE | get Don't get stuck in walls
    BPL +                                   ;$0191C1 |\
    LDA.w SpriteBlocked_1588,X              ;$0191C3 ||
    AND.b #$03                              ;$0191C6 ||Skip sprite if 
    BEQ +                                   ;$0191C8 ||- not set to avoid getting stuck in walls
    TAY                                     ;$0191CA ||- not blocked on a side
    LDA.w SpriteOnTongue_15D0,X             ;$0191CB ||- being eaten by Yoshi
    BNE +                                   ;$0191CE ||
    LDA.b SpriteXPosLow_E4,X                ;$0191D0 ||
    CLC                                     ;$0191D2 ||
    ADC.w DATA_019284-1,Y                   ;$0191D3 ||
    STA.b SpriteXPosLow_E4,X                ;$0191D6 ||
    LDA.w SpriteXPosHigh_14E0,X             ;$0191D8 ||
    ADC.w DATA_019284+1,Y                   ;$0191DB ||
    STA.w SpriteXPosHigh_14E0,X             ;$0191DE ||
    LDA.b SpriteXSpeed_B6,X                 ;$0191E1 ||
    BNE +                                   ;$0191E3 ||
    LDA.w SpriteBlocked_1588,X              ;$0191E5 ||
    AND.b #$FC                              ;$0191E8 ||
    STA.w SpriteBlocked_1588,X              ;$0191EA |/
+   LDA.w SpriteInLiquid_164A,X             ;$0191ED |
    EOR.w SpriteInterIndex_1695             ;$0191F0 |
    BEQ return_019210                       ;$0191F3 |
    ASL                                     ;$0191F5 |
    LDA.w lwcfpppg_166E,X                   ;$0191F6 |
    AND.b #$40                              ;$0191F9 | tweaker Disable water splash
    ORA.w SpriteDisableTimer_1FE2,X         ;$0191FB |
    BNE return_019210                       ;$0191FE |
    BCS .CODE_01920C                        ;$019200 |
    BIT.w IRQNMICommand_0D9B                ;$019202 |
    BMI .CODE_01920C                        ;$019205 |
    JSL handle_sprite_water_splash_0284C0   ;$019207 |
    RTS                                     ;$01920B |

.CODE_01920C:
    JSL try_spawn_5_lava_splashes_028528    ;$01920C |
return_019210:
    RTS                                     ;$019210 |

sprite_interaction_layer_019211:
    LDA.w SpriteBuoyancy_190E               ;$019211 |
    BEQ .no_buoyancy_01925B                 ;$019214 |
    LDA.b LevelIsWater_85                   ;$019216 |
    BNE .CODE_019258                        ;$019218 |
    LDY.b #$3C                              ;$01921A |
    JSR get_map16_without_clipping_019441   ;$01921C |
    BEQ .skip_page0_019233                  ;$01921F |\ skip if page 0
    LDA.w Map16_1693                        ;$019221 ||
    CMP.b #!Map16SlopeLow_6E                ;$019224 ||
    BCC .no_buoyancy_01925B                 ;$019226 || branch if 100..16D
    JSL is_page_1_water_00F04D              ;$019228 ||
    LDA.w Map16_1693                        ;$01922C ||
    BCC .no_buoyancy_01925B                 ;$01922F || branch if not a water tile
    BCS +                                   ;$019231 |/ branch otherwise
.skip_page0_019233                          ;        |
    LDA.w Map16_1693                        ;$019233 |
    CMP.b #!Map16VineLow_06                 ;$019236 |
    BCS .no_buoyancy_01925B                 ;$019238 | if this is a water/lava tile:
+   TAY                                     ;$01923A | This is a water tile:
    LDA.w SpriteInLiquid_164A,X             ;$01923B |
    ORA.b #$01                              ;$01923E |
    CPY.b #$04                              ;$019240 |
    BNE .CODE_019258                        ;$019242 |\
    PHA                                     ;$019244 ||
    LDA.b SpriteNumber_9E,X                 ;$019245 ||
    CMP.b #!Yoshi_35                        ;$019247 ||
    BEQ .CODE_019252                        ;$019249 ||
    LDA.w dpmksPiS_167A,X                   ;$01924B ||
    AND.b #$02                              ;$01924E || Invincible to star/cape/fire/bouncing bricks
    BNE +                                   ;$019250 ||\
.CODE_019252:                               ;        |||
    JSR kill_sprite_in_lava_019330          ;$019252 ||/
+   PLA                                     ;$019255 ||
    ORA.b #$80                              ;$019256 |/
.CODE_019258:                               ;        |
    STA.w SpriteInLiquid_164A,X             ;$019258 |
.no_buoyancy_01925B:                        ;        |
    LDA.w dnctswye_1686,X                   ;$01925B |
    BMI return_019210                       ;$01925E | return if Don't interact with objects
    LDA.w SpriteLayer_185E                  ;$019260 |
    BEQ +                                   ;$019263 |\
    BIT.w SpriteBuoyancy_190E               ;$019265 ||
    BVS return_0192C0                       ;$019268 ||
    LDA.w lwcfpppg_166E,X                   ;$01926A ||
    BMI return_0192C0                       ;$01926D |/ return if Don't interact with layer 2 (or layer 3 tides)
+   JSR sprite_vertical_block_0192C9        ;$01926F |
    LDA.w wcdj5sDp_190F,X                   ;$019272 |
    BPL sprite_horizontal_block_019288      ;$019275 | branch if Don't get stuck in walls
    LDA.b SpriteXSpeed_B6,X                 ;$019277 |
    ORA.w SpriteTurnTimer_15AC,X            ;$019279 |
    BNE sprite_horizontal_block_019288      ;$01927C |
    LDA.b Frame_13                          ;$01927E |
    JSR stationary_sprite_horizontal_01928E ;$019280 |
return_019283:
    RTS                                     ;$019283 |

DATA_019284:
    db $FC,$04,$FF,$00

sprite_horizontal_block_019288:
    LDA.b SpriteXSpeed_B6,X                 ;$019288 |
    BEQ return_0192C0                       ;$01928A | If not moving horizontally, return.
    ASL                                     ;$01928C |
    ROL                                     ;$01928D |
stationary_sprite_horizontal_01928E:
    AND.b #$01                              ;$01928E |
    TAY                                     ;$019290 |
    JSR get_map16_sprite_019441             ;$019291 |
    STA.w SprMap16TouchHorizHigh_1862       ;$019294 |
    BEQ +                                   ;$019297 |\ branch if point is on a page 0 tile
    LDA.w Map16_1693                        ;$019299 ||
    CMP.b #!Map16NoteItemLow_11             ;$01929C ||
    BCC +                                   ;$01929E || branch if 100..110 or 16E..1FF
    CMP.b #!Map16SlopeLow_6E                ;$0192A0 ||
    BCS +                                   ;$0192A2 || if 111..16D (solid blocks):
    JSR set_point_and_blocked_status_019425 ;$0192A4 ||
    LDA.w Map16_1693                        ;$0192A7 ||
    STA.w Map16TileDestroy_18A7             ;$0192AA ||
    LDA.w SpriteLayer_185E                  ;$0192AD ||
    BEQ +                                   ;$0192B0 ||\
    LDA.w SpriteBlocked_1588,X              ;$0192B2 ||| set blocked status
    ORA.b #$40                              ;$0192B5 ||/
    STA.w SpriteBlocked_1588,X              ;$0192B7 |/
+   LDA.w Map16_1693                        ;$0192BA |
    STA.w SprMap16TouchHorizLow_1860        ;$0192BD |
return_0192C0:
    RTS                                     ;$0192C0 |

DATA_0192C1:
    db $FE,$02,$FF,$00

DATA_0192C5:
    db $01,$FF

DATA_0192C7:
    db $00,$FF

sprite_vertical_block_0192C9:
    LDY.b #$02                              ;$0192C9 | Y: 2 = down, 3 = up (or stationary)
    LDA.b SpriteYSpeed_AA,X                 ;$0192CB |
    BPL +                                   ;$0192CD |\ increment parameter if not moving down
    INY                                     ;$0192CF |/
+   JSR get_map16_sprite_019441             ;$0192D0 |
    STA.w SprMap16TouchVertHigh_18D7        ;$0192D3 | preserve the high byte of the tile the sprite is touching vertically
    PHP                                     ;$0192D6 |
    LDA.w Map16_1693                        ;$0192D7 |
    STA.w SprMap16TouchVertLow_185F         ;$0192DA |
    PLP                                     ;$0192DD |
    BEQ .return_01930F                      ;$0192DE |\
    LDA.w Map16_1693                        ;$0192E0 ||
    CPY.b #$02                              ;$0192E3 ||
    BEQ .CODE_019310                        ;$0192E5 ||
    CMP.b #!Map16NoteItemLow_11             ;$0192E7 ||
    BCC .return_01930F                      ;$0192E9 || return if 100..110
    CMP.b #!Map16SlopeLow_6E                ;$0192EB ||
    BCC +                                   ;$0192ED ||\ branch if 16E..1FF
    CMP.w SolidTileStart_1430               ;$0192EF |||
    BCC .return_01930F                      ;$0192F2 |||
    CMP.w SolidTileEnd_1431                 ;$0192F4 |||
    BCS .return_01930F                      ;$0192F7 ||/
+   JSR set_point_and_blocked_status_019425 ;$0192F9 ||
    LDA.w Map16_1693                        ;$0192FC ||
    STA.w Map16MirrorHittable_1868          ;$0192FF ||
    LDA.w SpriteLayer_185E                  ;$019302 ||
    BEQ .return_01930F                      ;$019305 ||\
    LDA.w SpriteBlocked_1588,X              ;$019307 |||
    ORA.b #$20                              ;$01930A ||| set blocked status
    STA.w SpriteBlocked_1588,X              ;$01930C |/
.return_01930F
    RTS                                     ;$01930F |

.CODE_019310:
    CMP.b #!Map16LavaSpecificLow_59         ;$019310 |
    BCC check_non_lava_tile_01933B          ;$019312 |\
    CMP.b #$5C                              ;$019314 || branch if not 159..15B (lava tiles)
    BCS check_non_lava_tile_01933B          ;$019316 |/
    LDY.w ObjectTileset_1931                ;$019318 |
    CPY.b #!TilesetUnderground2_0E          ;$01931B |
    BEQ +                                   ;$01931D |\
    CPY.b #!TilesetUnderground1_03          ;$01931F || branch if not the tileset-specific lava
    BNE check_non_lava_tile_01933B          ;$019321 |/
+   LDA.b SpriteNumber_9E,X                 ;$019323 |
    CMP.b #!Yoshi_35                        ;$019325 |
    BEQ kill_sprite_in_lava_019330          ;$019327 |\ skip if Yoshi
    LDA.w dpmksPiS_167A,X                   ;$019329 ||
    AND.b #$02                              ;$01932C ||
    BNE check_non_lava_tile_01933B          ;$01932E |/ branch if Invincible to star/cape/fire/bouncing bricks
kill_sprite_in_lava_019330:
    LDA.b #!StatusLava_05                   ;$019330 |
    STA.w SpriteStatus_14C8,X               ;$019332 |
    LDA.b #$40                              ;$019335 |
    STA.w SpriteLava_1558,X                 ;$019337 | set the sinking timer
    RTS                                     ;$01933A |

check_non_lava_tile_01933B:                 ;        | Touching a non-lava tile
    CMP.b #!Map16NoteItemLow_11             ;$01933B |\
    BCC .CODE_0193B0                        ;$01933D || branch if 100..110 (touching a ledge)
    CMP.b #!Map16SlopeLow_6E                ;$01933F ||
    BCC .CODE_0193B8                        ;$019341 || branch if 111..16D (solid blocks)
    CMP.b #!Map16SlopeAssistLow_D8          ;$019343 ||
    BCS .CODE_019386                        ;$019345 |/ branch if 1D8..1FF (non-slope tile)
    JSL get_slope_interaction_offset_00FA19 ;$019347 | handle 16E..1D7 (slopes):
    LDA [$05],Y                             ;$01934B | get the slope boundary value at the interaction point
    CMP.b #$10                              ;$01934D |
    BEQ .return_0193AF                      ;$01934F |\
    BCS .CODE_019386                        ;$019351 |/
    LDA $00                                 ;$019353 |
    CMP.b #$0C                              ;$019355 |
    BCS +                                   ;$019357 |\
    CMP [$05],Y                             ;$019359 ||
    BCC .return_0193AF                      ;$01935B |/
+   LDA [$05],Y                             ;$01935D |
    STA.w SpriteBlockOffset_1694            ;$01935F |
    PHX                                     ;$019362 |
    LDX $08                                 ;$019363 |
    LDA.l slope_type_00E53D,X               ;$019365 |
    PLX                                     ;$019369 |
    STA.w SpriteSlope_15B8,X                ;$01936A |
    CMP.b #$04                              ;$01936D |
    BEQ +                                   ;$01936F |\
    CMP.b #$FC                              ;$019371 ||
    BNE .CODE_019384                        ;$019373 |/
+   EOR.b SpriteXSpeed_B6,X                 ;$019375 |
    BPL +                                   ;$019377 |\
    LDA.b SpriteXSpeed_B6,X                 ;$019379 ||
    BEQ +                                   ;$01937B ||
    JSR flip_sprite_dir_019098              ;$01937D |/
+   JSL CODE_03C1CA                         ;$019380 |
.CODE_019384
    BRA .CODE_0193B8                        ;$019384 |

.CODE_019386
    LDA $0C                                 ;$019386 |
    AND.b #$0F                              ;$019388 |
    CMP.b #$05                              ;$01938A |
    BCS .return_0193AF                      ;$01938C |
    LDA.w SpriteStatus_14C8,X               ;$01938E |
    CMP.b #!StatusFall_02                   ;$019391 |
    BEQ .return_0193AF                      ;$019393 |
    CMP.b #$05                              ;$019395 |
    BEQ .return_0193AF                      ;$019397 |
    CMP.b #$0B                              ;$019399 |
    BEQ .return_0193AF                      ;$01939B |
    LDA.b SpriteYPosLow_D8,X                ;$01939D |
    SEC                                     ;$01939F |
    SBC.b #$01                              ;$0193A0 |
    STA.b SpriteYPosLow_D8,X                ;$0193A2 |
    LDA.w SpriteYPosHigh_14D4,X             ;$0193A4 |
    SBC.b #$00                              ;$0193A7 |
    STA.w SpriteYPosHigh_14D4,X             ;$0193A9 |
    JSR sprite_vertical_block_0192C9        ;$0193AC |
.return_0193AF:
    RTS                                     ;$0193AF |

.CODE_0193B0                                ;        |
    LDA $0C                                 ;$0193B0 |
    AND.b #$0F                              ;$0193B2 |
    CMP.b #$05                              ;$0193B4 |
    BCS .return_019424                      ;$0193B6 |
.CODE_0193B8                                ;        |
    LDA.w dnctswye_1686,X                   ;$0193B8 |
    AND.b #$04                              ;$0193BB |
    BNE .CODE_019414                        ;$0193BD |
    LDA.w SpriteStatus_14C8,X               ;$0193BF |
    CMP.b #!StatusFall_02                   ;$0193C2 |
    BEQ .return_019424                      ;$0193C4 |
    CMP.b #$05                              ;$0193C6 |
    BEQ .return_019424                      ;$0193C8 |
    CMP.b #$0B                              ;$0193CA |
    BEQ .return_019424                      ;$0193CC |
    LDY.w Map16_1693                        ;$0193CE |
    CPY.b #$0C                              ;$0193D1 |
    BEQ +                                   ;$0193D3 |\
    CPY.b #$0D                              ;$0193D5 ||
    BNE .CODE_019405                        ;$0193D7 |/
+   LDA.b Frame_13                          ;$0193D9 |
    AND.b #$03                              ;$0193DB |
    BNE .CODE_019405                        ;$0193DD |
    JSR is_touching_obj_side_018008         ;$0193DF |
    BNE .CODE_019405                        ;$0193E2 |
    LDA.w ObjectTileset_1931                ;$0193E4 |
    CMP.b #!TilesetRope1_02                 ;$0193E7 |
    BEQ +                                   ;$0193E9 |\
    CMP.b #!TilesetRope3_08                 ;$0193EB ||
    BNE .CODE_019405                        ;$0193ED |/
+   TYA                                     ;$0193EF |
    SEC                                     ;$0193F0 |
    SBC.b #$0C                              ;$0193F1 |
    TAY                                     ;$0193F3 |
    LDA.b SpriteXPosLow_E4,X                ;$0193F4 |
    CLC                                     ;$0193F6 |
    ADC.w DATA_0192C5,Y                     ;$0193F7 |
    STA.b SpriteXPosLow_E4,X                ;$0193FA |
    LDA.w SpriteXPosHigh_14E0,X             ;$0193FC |
    ADC.w DATA_0192C7,Y                     ;$0193FF |
    STA.w SpriteXPosHigh_14E0,X             ;$019402 |
.CODE_019405                                ;        |
    LDA.w SpriteOnTongue_15D0,X             ;$019405 |
    BNE .CODE_019414                        ;$019408 |
    LDA.b SpriteYPosLow_D8,X                ;$01940A |
    AND.b #$F0                              ;$01940C |
    CLC                                     ;$01940E |
    ADC.w SpriteBlockOffset_1694            ;$01940F |
    STA.b SpriteYPosLow_D8,X                ;$019412 |
.CODE_019414                                ;        |
    JSR set_spr_blocked_side_019435         ;        |
    LDA.w SpriteLayer_185E                  ;$019417 |
    BEQ .return_019424                      ;$01941A |
    LDA.w SpriteBlocked_1588,X              ;$01941C |
    ORA.b #$80                              ;$01941F |
    STA.w SpriteBlocked_1588,X              ;$019421 |
.return_019424
    RTS                                     ;$019424 |

set_point_and_blocked_status_019425:
    LDA $0A                                 ;$019425 |
    STA.b InteractionPtXPos_9A              ;$019427 |
    LDA $0B                                 ;$019429 |
    STA.b InteractionPtXPos_9A+1            ;$01942B |
    LDA $0C                                 ;$01942D |
    STA.b InteractionPtYPos_98              ;$01942F |
    LDA $0D                                 ;$019431 |
    STA.b InteractionPtYPos_98+1            ;$019433 |
set_spr_blocked_side_019435:
    LDY $0F                                 ;$019435 |
    LDA.w SpriteBlocked_1588,X              ;$019437 |
    ORA.w sprite_block_bits_019134,Y        ;$01943A |
    STA.w SpriteBlocked_1588,X              ;$01943D |
    RTS                                     ;$019440 |

; Subroutine to find the Map16 number a sprite is touching. Returns the high byte in A, and the low in $1693
; Input:
; Y - Interaction point being tested (0 = right, 1 = left, 2 = down, 3 = up)
; Scratch RAM returns:
;  $00 - Block position for clipping, in the format #$YX
;  $01 - Temporary duplicate of $0A
;  $0A - Clipping X position, low
;  $0B - Clipping X position, high
;  $0C - Clipping Y position, low
;  $0D - Clipping Y position, high
;  $0F - Side being touched. 0 = right, 1 = left, 2 = down, 3 = up
get_map16_sprite_019441:
    STY $0F                                 ;$019441 |
    LDA.w sSjJcccc_1656,X                   ;$019443 |
    AND.b #$0F                              ;$019446 | get cccc clipping property
    ASL                                     ;$019448 |
    ASL                                     ;$019449 |
    ADC $0F                                 ;$01944A |
    TAY                                     ;$01944C | Usage: side in Y. 0 = right, 1 = left, 2 = down, 3 = up
get_map16_without_clipping_019441:          ;        | Routine to use a specified clipping index (in Y) instead of the one from $1656
    LDA.w SpriteLayer_185E                  ;$01944D |
    INC A                                   ;$019450 |
    AND.b ScreenMode_5B                     ;$019451 |
    BEQ .horizontal_level_0194BF            ;$019453 | branch if horizontal level
    LDA.b SpriteYPosLow_D8,X                ;$019455 | if vertical level:
    CLC                                     ;$019457 |
    ADC.w sprite_obj_clipping_y_0190F7,Y    ;$019458 |
    STA $0C                                 ;$01945B |
    AND.b #$F0                              ;$01945D |
    STA $00                                 ;$01945F |
    LDA.w SpriteYPosHigh_14D4,X             ;$019461 |
    ADC.b #$00                              ;$019464 |
    CMP.b LevelScreens_5D                   ;$019466 |
    BCS .point_outside_level_0194B4         ;$019468 |
    STA $0D                                 ;$01946A |
    LDA.b SpriteXPosLow_E4,X                ;$01946C |
    CLC                                     ;$01946E |
    ADC.w sprite_obj_clipping_x_0190BA,Y    ;$01946F |
    STA $0A                                 ;$019472 |
    STA $01                                 ;$019474 |
    LDA.w SpriteXPosHigh_14E0,X             ;$019476 |
    ADC.b #$00                              ;$019479 |
    CMP.b #$02                              ;$01947B |
    BCS .point_outside_level_0194B4         ;$01947D |
    STA $0B                                 ;$01947F |
    LDA $01                                 ;$019481 |
    LSR                                     ;$019483 |
    LSR                                     ;$019484 |
    LSR                                     ;$019485 |
    LSR                                     ;$019486 |
    ORA $00                                 ;$019487 |
    STA $00                                 ;$019489 |
    LDX $0D                                 ;$01948B |
    LDA.l DATA_00BA80,X                     ;$01948D |
    LDY.w SpriteLayer_185E                  ;$019491 |
    BEQ +                                   ;$019494 |\
    LDA.l DATA_00BA8E,X                     ;$019496 |/
+   CLC                                     ;$01949A |
    ADC $00                                 ;$01949B |
    STA $05                                 ;$01949D |
    LDA.l DATA_00BABC,X                     ;$01949F |
    LDY.w SpriteLayer_185E                  ;$0194A3 |
    BEQ +                                   ;$0194A6 |\
    LDA.l DATA_00BACA,X                     ;$0194A8 |/
+   ADC $0B                                 ;$0194AC |
    STA $06                                 ;$0194AE |
    JSR process_map16_019523                ;$0194B0 |
    RTS                                     ;$0194B3 |

.point_outside_level_0194B4
    LDY $0F                                 ;$0194B4 | Scratch address is uninitialized sometimes
    LDA.b #!Map16WaterSurfaceLow_00         ;$0194B6 |
    STA.w Map16_1693                        ;$0194B8 | For sprites, X/Y outside the level, vertical or horizontal = $00
    STA.w SpriteBlockOffset_1694            ;$0194BB |
    RTS                                     ;$0194BE |

.horizontal_level_0194BF
    LDA.b SpriteYPosLow_D8,X                ;$0194BF |
    CLC                                     ;$0194C1 |
    ADC.w sprite_obj_clipping_y_0190F7,Y    ;$0194C2 |
    STA $0C                                 ;$0194C5 | $0A: interaction Y position
    AND.b #$F0                              ;$0194C7 |
    STA $00                                 ;$0194C9 |
    LDA.w SpriteYPosHigh_14D4,X             ;$0194CB |
    ADC.b #$00                              ;$0194CE |
    STA $0D                                 ;$0194D0 |
    REP #$20                                ;$0194D2 | A->16
    LDA $0C                                 ;$0194D4 |
    CMP.w #$01B0                            ;$0194D6 |
    SEP #$20                                ;$0194D9 | A->8
    BCS .point_outside_level_0194B4         ;$0194DB |
    LDA.b SpriteXPosLow_E4,X                ;$0194DD |
    CLC                                     ;$0194DF |
    ADC.w sprite_obj_clipping_x_0190BA,Y    ;$0194E0 |
    STA $0A                                 ;$0194E3 | $0A: interaction X position
    STA $01                                 ;$0194E5 |
    LDA.w SpriteXPosHigh_14E0,X             ;$0194E7 |
    ADC.b #$00                              ;$0194EA |
    STA $0B                                 ;$0194EC |
    BMI .point_outside_level_0194B4         ;$0194EE |
    CMP.b LevelScreens_5D                   ;$0194F0 |
    BCS .point_outside_level_0194B4         ;$0194F2 |
    LDA $01                                 ;$0194F4 |
    LSR                                     ;$0194F6 |
    LSR                                     ;$0194F7 |
    LSR                                     ;$0194F8 |
    LSR                                     ;$0194F9 |
    ORA $00                                 ;$0194FA |
    STA $00                                 ;$0194FC |
    LDX $0B                                 ;$0194FE |
    LDA.l DATA_00BA60,X                     ;$019500 |
    LDY.w SpriteLayer_185E                  ;$019504 |
    BEQ +                                   ;$019507 |\
    LDA.l DATA_00BA70,X                     ;$019509 |/
+   CLC                                     ;$01950D |
    ADC $00                                 ;$01950E |
    STA $05                                 ;$019510 |
    LDA.l DATA_00BA9C,X                     ;$019512 |
    LDY.w SpriteLayer_185E                  ;$019516 |
    BEQ +                                   ;$019519 |\
    LDA.l DATA_00BAAC,X                     ;$01951B |/
+   ADC $0D                                 ;$01951F |
    STA $06                                 ;$019521 |
process_map16_019523:
    LDA.b #!Bank_7E                         ;$019523 |
    STA $07                                 ;$019525 |
    LDX.w CurrentSprite_15E9                ;$019527 |
    LDA [$05]                               ;$01952A |
    STA.w Map16_1693                        ;$01952C | For sprites, X/Y outside the level, vertical or horizontal
    INC $07                                 ;$01952F | bank $7F
    LDA [$05]                               ;$019531 |
    JSL conditional_map16_00F545            ;$019533 |
    LDY $0F                                 ;$019537 | Scratch address is uninitialized sometimes
    CMP.b #$00                              ;$019539 |
    RTS                                     ;$01953B |

handle_carryable_sprite_01953C:
    LDA.b SpriteNumber_9E,X                 ;$01953C |
    CMP.b #!YoshiEgg_2C                     ;$01953E |
    BNE carryable_non_yoshi_egg_019554      ;$019540 |
    LDA.b SpritePhase_C2,X                  ;$019542 |
    BEQ most_carryable_sprites_01956A       ;$019544 |
CODE_019546:
    LDA.b SpriteYXPPCCCT_64                 ;$019546 |
    PHA                                     ;$019548 |
    LDA.b #!Priority1_10                    ;$019549 |
    STA.b SpriteYXPPCCCT_64                 ;$01954B |
    JSR draw_16x16_sprite_019F0D            ;$01954D |
    PLA                                     ;$019550 |
    STA.b SpriteYXPPCCCT_64                 ;$019551 |
    RTS                                     ;$019553 |

carryable_non_yoshi_egg_019554:
    CMP.b #!Springboard_2F                  ;$019554 |
    BEQ +                                   ;$019556 |
    CMP.b #!Unused_85                       ;$019558 |
    BEQ +                                   ;$01955A |
    CMP.b #!PBalloon_7D                     ;$01955C |
    BNE most_carryable_sprites_01956A       ;$01955E |\
    STZ.b SpriteYSpeed_AA,X                 ;$019560 ||
set_normal_status_019562:                   ;        ||
+   LDA.b #!StatusNormal_08                 ;$019562 ||
    STA.w SpriteStatus_14C8,X               ;$019564 ||
    JMP specific_carryable_sprite_01A187    ;$019567 |/

most_carryable_sprites_01956A:
    LDA.b SpriteLock_9D                     ;$01956A |
    BEQ .not_frozen_019571                  ;$01956C |
    JMP .CODE_0195F5                        ;$01956E |

.not_frozen_019571:
    JSR CODE_019624                         ;$019571 |
    JSR update_sprite_pos_019032            ;$019574 |
    JSR is_on_ground_01800E                 ;$019577 |
    BEQ .CODE_019598                        ;$01957A |
    JSR CODE_0197D5                         ;$01957C |
    LDA.b SpriteNumber_9E,X                 ;$01957F |
    CMP.b #!FishV_16                        ;$019581 |
    BEQ +                                   ;$019583 |
    CMP.b #!FishH_15                        ;$019585 |
    BNE .non_fish_01958C                    ;$019587 |
+   JMP set_normal_status_019562            ;$019589 |

.non_fish_01958C:
    CMP.b #!YoshiEgg_2C                     ;$01958C |
    BNE .CODE_019598                        ;$01958E |\
    LDA.b #$F0                              ;$019590 ||
    STA.b SpriteYSpeed_AA,X                 ;$019592 ||
    JSL normalize_yoshi_egg_01F74C          ;$019594 |/
.CODE_019598:
    JSR is_touching_ceiling_018014          ;$019598 |
    BEQ +                                   ;$01959B |
    LDA.b #$10                              ;$01959D |
    STA.b SpriteYSpeed_AA,X                 ;$01959F |
    JSR is_touching_obj_side_018008         ;$0195A1 |
    BNE +                                   ;$0195A4 |\
    LDA.b SpriteXPosLow_E4,X                ;$0195A6 ||
    CLC                                     ;$0195A8 ||
    ADC.b #$08                              ;$0195A9 ||
    STA.b InteractionPtXPos_9A              ;$0195AB ||
    LDA.w SpriteXPosHigh_14E0,X             ;$0195AD ||
    ADC.b #$00                              ;$0195B0 ||
    STA.b InteractionPtXPos_9A+1            ;$0195B2 ||
    LDA.b SpriteYPosLow_D8,X                ;$0195B4 ||
    AND.b #$F0                              ;$0195B6 ||
    STA.b InteractionPtYPos_98              ;$0195B8 ||
    LDA.w SpriteYPosHigh_14D4,X             ;$0195BA ||
    STA.b InteractionPtYPos_98+1            ;$0195BD ||
    LDA.w SpriteBlocked_1588,X              ;$0195BF ||
    AND.b #$20                              ;$0195C2 ||
    ASL                                     ;$0195C4 ||
    ASL                                     ;$0195C5 ||
    ASL                                     ;$0195C6 ||
    ROL                                     ;$0195C7 ||
    AND.b #$01                              ;$0195C8 ||
    STA.w LayerProcessing_1933              ;$0195CA || set layer 2 if hitting the side of a layer 2 block
    LDY.b #$00                              ;$0195CD ||
    LDA.w Map16MirrorHittable_1868          ;$0195CF ||
    JSL handle_non_spike_tile_00F160        ;$0195D2 ||
    LDA.b #$08                              ;$0195D6 ||
    STA.w SpriteDisableTimer_1FE2,X         ;$0195D8 |/
+   JSR is_touching_obj_side_018008         ;$0195DB |
    BEQ .CODE_0195F2                        ;$0195DE |
    LDA.b SpriteNumber_9E,X                 ;$0195E0 |
    CMP.b #!BobOmb_0D                       ;$0195E2 |
    BCC +                                   ;$0195E4 |\
    JSR CODE_01999E                         ;$0195E6 |/
+   LDA.b SpriteXSpeed_B6,X                 ;$0195E9 |
    ASL                                     ;$0195EB |
    PHP                                     ;$0195EC |
    ROR.b SpriteXSpeed_B6,X                 ;$0195ED |
    PLP                                     ;$0195EF |
    ROR.b SpriteXSpeed_B6,X                 ;$0195F0 |
.CODE_0195F2:
    JSR sprite_vs_sprite_or_mario_018FC1    ;$0195F2 |
.CODE_0195F5:
    JSR specific_carryable_sprite_01A187    ;$0195F5 |
    JSR handle_sprite_offscreen_01AC31      ;$0195F8 |
    RTS                                     ;$0195FB |

.Unused0195FC:
    db $00,$00,$00,$00,$04,$05,$06,$07
    db $00,$00,$00,$00,$04,$05,$06,$07
    db $00,$00,$00,$00,$04,$05,$06,$07
    db $00,$00,$00,$00,$04,$05,$06,$07
sprite_koopas_spawn_01961C:
    db $00,$00,$00,$00,$00,$01,$02,$03

CODE_019624:
    LDA.b SpriteNumber_9E,X                 ;$019624 |
    CMP.b #!BobOmb_0D                       ;$019626 |
    BNE .normalize_or_unstun_sprite_01965C  ;$019628 |
    LDA.w SpriteStun_1540,X                 ;$01962A |
    CMP.b #$01                              ;$01962D |
    BNE .process_bomb_color_01964E          ;$01962F |\
    LDA.b #!SFXBulletBill_09                ;$019631 || Explode Bob-Omb
    STA.w SPCIO3_1DFC                       ;$019633 ||
    LDA.b #$01                              ;$019636 ||
    STA.w Sprite_1534,X                     ;$019638 ||
    LDA.b #$40                              ;$01963B ||
    STA.w SpriteStun_1540,X                 ;$01963D ||
    LDA.b #!StatusNormal_08                 ;$019640 ||
    STA.w SpriteStatus_14C8,X               ;$019642 ||
    LDA.w dnctswye_1686,X                   ;$019645 ||
    AND.b #$F7                              ;$019648 ||
    STA.w dnctswye_1686,X                   ;$01964A ||
    RTS                                     ;$01964D |/

.process_bomb_color_01964E:
    CMP.b #$40                              ;$01964E |
    BCS +                                   ;$019650 |
    ASL                                     ;$019652 |
    AND.b #$0E                              ;$019653 |
    EOR.w SpriteYXPPCCCT_15F6,X             ;$019655 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$019658 |
+   RTS                                     ;$01965B |

.normalize_or_unstun_sprite_01965C:
    LDA.w SpriteStun_1540,X                 ;$01965C | try to normalize (Status 08) or unstun the sprite
    ORA.w SpriteLava_1558,X                 ;$01965F |
    STA.b SpritePhase_C2,X                  ;$019662 |
    LDA.w SpriteLava_1558,X                 ;$019664 |
    BEQ .unstun_sprite_01969C               ;$019667 |
    CMP.b #$01                              ;$019669 |
    BNE .unstun_sprite_01969C               ;$01966B | if $1558 != 1, branch
    LDY.w Sprite_1594,X                     ;$01966D | get the ID of the Koopa that hopped into the sprite
    LDA.w SpriteOnTongue_15D0,Y             ;$019670 | check whether the Koopa is being licked by Yoshi
    BNE .unstun_sprite_01969C               ;$019673 | if being licked by Yoshi, branch
    JSL load_sprite_tables_07F78B           ;$019675 | otherwise, normalize the sprite (convert to Status 08)
    JSR face_mario_01857C                   ;$019679 |
    ASL.w SpriteYXPPCCCT_15F6,X             ;$01967C |
    LSR.w SpriteYXPPCCCT_15F6,X             ;$01967F | clear bit 0
    LDY.w Sprite_160E,X                     ;$019682 | get the ID of the Koopa that hopped into the sprite
    LDA.b #!StatusNormal_08                 ;$019685 | default Status
    CPY.b #$03                              ;$019687 |
    BNE +                                   ;$019689 | not Yellow Koopa: skip Disco Shell conversion
    INC.w SpriteMisc_187B,X                 ;$01968B | Yellow Koopa: transform into a Disco Shell
    LDA.w lwcfpppg_166E,X                   ;$01968E |
    ORA.b #$30                              ;$019691 | disable cape/fireball killing tweakers
    STA.w lwcfpppg_166E,X                   ;$019693 |
    LDA.b #!StatusKicked_0A                 ;$019696 |
+   STA.w SpriteStatus_14C8,X               ;$019698 |
.return_01969B:
    RTS                                     ;$01969B |

.unstun_sprite_01969C:
    LDA.w SpriteStun_1540,X                 ;$01969C |
    BEQ .return_01969B                      ;$01969F |
    CMP.b #$03                              ;$0196A1 |
    BEQ +                                   ;$0196A3 |
    CMP.b #$01                              ;$0196A5 |
    BNE .try_increment_stun_timer_0196D7    ;$0196A7 |
+   LDA.b SpriteNumber_9E,X                 ;$0196A9 |
    CMP.b #!BuzzyBeetle_11                  ;$0196AB |\
    BEQ .set_normal_status_0196CB           ;$0196AD ||
    CMP.b #!SpikeTop_2E                     ;$0196AF ||
    BEQ .set_normal_status_0196CB           ;$0196B1 ||
    CMP.b #!BabyYoshi_2D                    ;$0196B3 ||
    BEQ .return_0196CA                      ;$0196B5 ||
    CMP.b #!MechaKoopa_A2                   ;$0196B7 ||
    BEQ .set_normal_status_0196CB           ;$0196B9 ||
    CMP.b #!Goomba_0F                       ;$0196BB ||
    BEQ .set_normal_status_0196CB           ;$0196BD ||
    CMP.b #!YoshiEgg_2C                     ;$0196BF ||
    BEQ .return_0196CA                      ;$0196C1 ||
    CMP.b #!Throwblock_53                   ;$0196C3 ||
    BNE .spawn_new_sprite_if_free_0196E1    ;$0196C5 |/ intended for stunned Shells, but applies to any other IDs
    JSR spin_kill_sprite_019ACB             ;$0196C7 | GLITCH: Mario can spinjump off of throwblocks on the frame they turn into a cloud puff from their timer running out
.return_0196CA:
    RTS                                     ;$0196CA |

.set_normal_status_0196CB:
    LDA.b #!StatusNormal_08                 ;$0196CB |
    STA.w SpriteStatus_14C8,X               ;$0196CD |
    ASL.w SpriteYXPPCCCT_15F6,X             ;$0196D0 |
    LSR.w SpriteYXPPCCCT_15F6,X             ;$0196D3 |
    RTS                                     ;$0196D6 |

.try_increment_stun_timer_0196D7:
    LDA.b Frame_13                          ;$0196D7 |
    AND.b #$01                              ;$0196D9 |
    BNE +                                   ;$0196DB |
    INC.w SpriteStun_1540,X                 ;$0196DD |
+   RTS                                     ;$0196E0 |

.spawn_new_sprite_if_free_0196E1:
    JSL find_free_spr_slot_02A9E4           ;$0196E1 |
    BMI .return_0196CA                      ;$0196E5 |
    LDA.b #!StatusNormal_08                 ;$0196E7 |
    STA.w SpriteStatus_14C8,Y               ;$0196E9 |
    LDA.b SpriteNumber_9E,X                 ;$0196EC |
    TAX                                     ;$0196EE |
    LDA.w sprite_koopas_spawn_01961C,X      ;$0196EF |
    STA.w SpriteNumber_9E,Y                 ;$0196F2 |
    TYX                                     ;$0196F5 |
    JSL init_sprite_tables_07F7D2           ;$0196F6 |
    LDX.w CurrentSprite_15E9                ;$0196FA |
    LDA.b SpriteXPosLow_E4,X                ;$0196FD |
    STA.w SpriteXPosLow_E4,Y                ;$0196FF |
    LDA.w SpriteXPosHigh_14E0,X             ;$019702 |
    STA.w SpriteXPosHigh_14E0,Y             ;$019705 |
    LDA.b SpriteYPosLow_D8,X                ;$019708 |
    STA.w SpriteYPosLow_D8,Y                ;$01970A |
    LDA.w SpriteYPosHigh_14D4,X             ;$01970D |
    STA.w SpriteYPosHigh_14D4,Y             ;$019710 |
    LDA.b #$00                              ;$019713 |
    STA.w SpriteDir_157C,Y                  ;$019715 |
    LDA.b #$10                              ;$019718 |
    STA.w SpriteSprContact_1564,Y           ;$01971A |
    LDA.w SpriteInLiquid_164A,X             ;$01971D |
    STA.w SpriteInLiquid_164A,Y             ;$019720 |
    LDA.w SpriteStun_1540,X                 ;$019723 |
    STZ.w SpriteStun_1540,X                 ;$019726 |
    CMP.b #$01                              ;$019729 |\
    BEQ .release_sprite_sliding_019747      ;$01972B ||
    LDA.b #$D0                              ;$01972D ||
    STA.w SpriteYSpeed_AA,Y                 ;$01972F || do a little jump
    PHY                                     ;$019732 ||
    JSR get_player_spr_relative_x_01AD30    ;$019733 ||
    TYA                                     ;$019736 ||
    EOR.b #$01                              ;$019737 ||
    PLY                                     ;$019739 ||
    STA.w SpriteDir_157C,Y                  ;$01973A ||
    PHX                                     ;$01973D ||
    TAX                                     ;$01973E ||
    LDA.w spr_0_to_13_speed_x_0188EC,X      ;$01973F ||
    STA.w SpriteXSpeed_B6,Y                 ;$019742 ||
    PLX                                     ;$019745 ||
    RTS                                     ;$019746 |/

.release_sprite_sliding_019747:
    PHY
    JSR get_player_spr_relative_x_01AD30    ;$019748 |
    LDA.w .sliding_x_speeds_0197AD,Y        ;$01974B |
    STY $00                                 ;$01974E |
    PLY                                     ;$019750 |
    STA.w SpriteXSpeed_B6,Y                 ;$019751 |
    LDA $00                                 ;$019754 |
    EOR.b #$01                              ;$019756 |
    STA.w SpriteDir_157C,Y                  ;$019758 |
    STA $01                                 ;$01975B |
    LDA.b #$10                              ;$01975D |
    STA.w SpritePlayerContact_154C,Y        ;$01975F |
    STA.w Sprite_1528,Y                     ;$019762 | for shells, set sliding flag
    LDA.b SpriteNumber_9E,X                 ;$019765 |
    CMP.b #!YellowShell_07                  ;$019767 |
    BNE +                                   ;$019769 |\
    LDY.b #$08                              ;$01976B || for Yellow Shell
-   LDA.w SpriteStatus_14C8,Y               ;$01976D || try to generate a coin in an empty slot
    BEQ ..spawn_moving_coin_019776          ;$019770 || from 8 to 0
    DEY                                     ;$019772 ||
    BPL -                                   ;$019773 ||
+   RTS                                     ;$019775 |/

..spawn_moving_coin_019776:
    LDA.b #!StatusNormal_08                 ;$019776 |
    STA.w SpriteStatus_14C8,Y               ;$019778 |
    LDA.b #!Coin_21                         ;$01977B |
    STA.w SpriteNumber_9E,Y                 ;$01977D |
    LDA.b SpriteXPosLow_E4,X                ;$019780 |
    STA.w SpriteXPosLow_E4,Y                ;$019782 |
    LDA.w SpriteXPosHigh_14E0,X             ;$019785 |
    STA.w SpriteXPosHigh_14E0,Y             ;$019788 |
    LDA.b SpriteYPosLow_D8,X                ;$01978B |
    STA.w SpriteYPosLow_D8,Y                ;$01978D |
    LDA.w SpriteYPosHigh_14D4,X             ;$019790 |
    STA.w SpriteYPosHigh_14D4,Y             ;$019793 |
    PHX                                     ;$019796 |
    TYX                                     ;$019797 |
    JSL init_sprite_tables_07F7D2           ;$019798 |
    PLX                                     ;$01979C |
    LDA.b #$D0                              ;$01979D |
    STA.w SpriteYSpeed_AA,Y                 ;$01979F |
    LDA $01                                 ;$0197A2 |
    STA.w SpriteDir_157C,Y                  ;$0197A4 |
    LDA.b #$20                              ;$0197A7 |
    STA.w SpritePlayerContact_154C,Y        ;$0197A9 |
    RTS                                     ;$0197AC |

.sliding_x_speeds_0197AD:
    db $C0,$40

DATA_0197AF:
    db $00,$00,$00,$F8,$F8,$F8,$F8,$F8
    db $F8,$F7,$F6,$F5,$F4,$F3,$F2,$E8
    db $E8,$E8,$E8,$00,$00,$00,$00,$FE
    db $FC,$F8,$EC,$EC,$EC,$E8,$E4,$E0
    db $DC,$D8,$D4,$D0,$CC,$C8

CODE_0197D5:
    LDA.b SpriteXSpeed_B6,X                 ;$0197D5 |
    PHP                                     ;$0197D7 |
    BPL CODE_0197DD                         ;$0197D8 |
    JSR invert_accumulator_01804A           ;$0197DA |
CODE_0197DD:
    LSR                                     ;$0197DD |
    PLP                                     ;$0197DE |
    BPL CODE_0197E4                         ;$0197DF |
    JSR invert_accumulator_01804A           ;$0197E1 |
CODE_0197E4:
    STA.b SpriteXSpeed_B6,X                 ;$0197E4 |
    LDA.b SpriteYSpeed_AA,X                 ;$0197E6 |
    PHA                                     ;$0197E8 |
    JSR set_some_y_speed_019A04             ;$0197E9 |
    PLA                                     ;$0197EC |
    LSR                                     ;$0197ED |
    LSR                                     ;$0197EE |
    TAY                                     ;$0197EF |
    LDA.b SpriteNumber_9E,X                 ;$0197F0 |
    CMP.b #!Goomba_0F                       ;$0197F2 |
    BNE CODE_0197FB                         ;$0197F4 |
    TYA                                     ;$0197F6 |
    CLC                                     ;$0197F7 |
    ADC.b #$13                              ;$0197F8 |
    TAY                                     ;$0197FA |
CODE_0197FB:
    LDA.w DATA_0197AF,Y                     ;$0197FB |
    LDY.w SpriteBlocked_1588,X              ;$0197FE |
    BMI return_019805                       ;$019801 |
    STA.b SpriteYSpeed_AA,X                 ;$019803 |
return_019805:
    RTS                                     ;$019805 |

carryable_shell_019806:
    LDA.b #$06                              ;$019806 |
    LDY.w SpriteOAMIndex_15EA,X             ;$019808 |
    BNE CODE_01980F                         ;$01980B |
    LDA.b #$08                              ;$01980D |
CODE_01980F:
    STA.w SpriteAnimation_1602,X            ;$01980F |
    LDA.w SpriteOAMIndex_15EA,X             ;$019812 |
    PHA                                     ;$019815 |
    BEQ +                                   ;$019816 |
    CLC                                     ;$019818 |
    ADC.b #$08                              ;$019819 |
+   STA.w SpriteOAMIndex_15EA,X             ;$01981B |
    JSR draw_16x16_sprite_019F0D            ;$01981E |
    PLA                                     ;$019821 |
    STA.w SpriteOAMIndex_15EA,X             ;$019822 |
    LDA.w OWLevelSettings_1EA2+$49          ;$019825 |
    BMI return_0198A6                       ;$019828 |
    LDA.w SpriteAnimation_1602,X            ;$01982A |
    CMP.b #$06                              ;$01982D |
    BNE return_0198A6                       ;$01982F |
    LDY.w SpriteOAMIndex_15EA,X             ;$019831 |
    LDA.w SpriteLava_1558,X                 ;$019834 |
    BNE .stunned_019842                     ;$019837 |\
    LDA.w SpriteStun_1540,X                 ;$019839 ||
    BEQ return_0198A6                       ;$01983C ||
    CMP.b #$30                              ;$01983E ||
    BCS +                                   ;$019840 ||
.stunned_019842:                            ;        |/
    LSR                                     ;$019842 |
    LDA.w $0308,Y                           ;$019843 |
    ADC.b #$00                              ;$019846 |
    BCS +                                   ;$019848 |
    STA.w $0308,Y                           ;$01984A |
+   LDA.b SpriteNumber_9E,X                 ;$01984D |
    CMP.b #!BuzzyBeetle_11                  ;$01984F |
    BEQ return_0198A6                       ;$019851 |
    JSR is_spr_offscreen_0180CB             ;$019853 |
    BNE return_0198A6                       ;$019856 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$019858 |
    ASL                                     ;$01985B |
    LDA.b #$08                              ;$01985C |
    BCC +                                   ;$01985E |
    LDA.b #$00                              ;$019860 |
+   STA $00                                 ;$019862 |
    LDA.w $0308,Y                           ;$019864 |
    CLC                                     ;$019867 |
    ADC.b #$02                              ;$019868 |
    STA.w $0300,Y                           ;$01986A |
    CLC                                     ;$01986D |
    ADC.b #$04                              ;$01986E |
    STA.w $0304,Y                           ;$019870 |
    LDA.w $0309,Y                           ;$019873 |
    CLC                                     ;$019876 |
    ADC $00                                 ;$019877 |
    STA.w $0301,Y                           ;$019879 |
    STA.w $0305,Y                           ;$01987C |
    PHY                                     ;$01987F |
    LDY.b #$64                              ;$019880 |
    LDA.b Frame_14                          ;$019882 |
    AND.b #$F8                              ;$019884 |
    BNE +                                   ;$019886 |
    LDY.b #$4D                              ;$019888 |
+   TYA                                     ;$01988A |
    PLY                                     ;$01988B |
    STA.w $0302,Y                           ;$01988C |
    STA.w $0306,Y                           ;$01988F |
    LDA.b SpriteYXPPCCCT_64                 ;$019892 |
    STA.w $0303,Y                           ;$019894 |
    STA.w $0307,Y                           ;$019897 |
    TYA                                     ;$01989A |
    LSR                                     ;$01989B |
    LSR                                     ;$01989C |
    TAY                                     ;$01989D |
    LDA.b #$00                              ;$01989E |
    STA.w OAMTileSize_0420+$40,Y            ;$0198A0 | $0460,Y
    STA.w OAMTileSize_0420+$41,Y            ;$0198A3 | $0461,Y
return_0198A6:
    RTS                                     ;$0198A6 |

DATA_0198A7:
    db $E0,$20

disco_shell_0198A9:
    LDA.b SpriteLock_9D                     ;$0198A9 |
    BEQ .CODE_0198B0                        ;$0198AB |
    JMP CODE_019A2A                         ;$0198AD |

.CODE_0198B0:
    JSR update_sprite_pos_019032            ;$0198B0 |
    LDA.w Sprite_151C,X                     ;$0198B3 |
    AND.b #$1F                              ;$0198B6 |
    BNE .CODE_0198BD                        ;$0198B8 |
    JSR face_mario_01857C                   ;$0198BA |
.CODE_0198BD:
    LDA.b SpriteXSpeed_B6,X                 ;$0198BD |
    LDY.w SpriteDir_157C,X                  ;$0198BF |
    CPY.b #$00                              ;$0198C2 |
    BNE .CODE_0198D0                        ;$0198C4 |
    CMP.b #$20                              ;$0198C6 |
    BPL .CODE_0198D8                        ;$0198C8 |
    INC.b SpriteXSpeed_B6,X                 ;$0198CA |
    INC.b SpriteXSpeed_B6,X                 ;$0198CC |
    BRA .CODE_0198D8                        ;$0198CE |

.CODE_0198D0:
    CMP.b #$E0                              ;$0198D0 |
    BMI .CODE_0198D8                        ;$0198D2 |
    DEC.b SpriteXSpeed_B6,X                 ;$0198D4 |
    DEC.b SpriteXSpeed_B6,X                 ;$0198D6 |
.CODE_0198D8:
    JSR is_touching_obj_side_018008         ;$0198D8 |
    BEQ .CODE_0198EA                        ;$0198DB |
    PHA                                     ;$0198DD |
    JSR CODE_01999E                         ;$0198DE |
    PLA                                     ;$0198E1 |
    AND.b #$03                              ;$0198E2 |
    TAY                                     ;$0198E4 |
    LDA.w return_0198A6,Y                   ;$0198E5 |
    STA.b SpriteXSpeed_B6,X                 ;$0198E8 |
.CODE_0198EA:
    JSR is_on_ground_01800E                 ;$0198EA |
    BEQ .CODE_0198F6                        ;$0198ED |
    JSR set_some_y_speed_019A04             ;$0198EF |
    LDA.b #$10                              ;$0198F2 |
    STA.b SpriteYSpeed_AA,X                 ;$0198F4 |
.CODE_0198F6:
    JSR is_touching_ceiling_018014          ;$0198F6 |
    BEQ .CODE_0198FD                        ;$0198F9 |
    STZ.b SpriteYSpeed_AA,X                 ;$0198FB |
.CODE_0198FD:
    LDA.b Frame_13                          ;$0198FD |
    AND.b #$01                              ;$0198FF |
    BNE .CODE_01990D                        ;$019901 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$019903 |
    INC A                                   ;$019906 |
    INC A                                   ;$019907 |
    AND.b #$CF                              ;$019908 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01990A |
.CODE_01990D:
    JMP CODE_01998C                         ;$01990D |

DATA_019910:
    db $F0,$EE,$EC

handle_kicked_sprite_019913:
    LDA.w SpriteMisc_187B,X                 ;$019913 |
    BEQ .non_disco_shell_01991B             ;$019916 |
    JMP disco_shell_0198A9                  ;$019918 |

.non_disco_shell_01991B:
    LDA.w dpmksPiS_167A,X                   ;$01991B |
    AND.b #$10                              ;$01991E |
    BEQ .can_be_kicked_019928               ;$019920 |\ branch if can be kicked like a shell
    JSR make_carryable_or_stunned_01AA0B    ;$019922 ||
    JMP specific_carryable_sprite_01A187    ;$019925 |/

.can_be_kicked_019928:
    LDA.w Sprite_1528,X                     ;$019928 |
    BNE +                                   ;$01992B |
    LDA.b SpriteXSpeed_B6,X                 ;$01992D |
    CLC                                     ;$01992F |
    ADC.b #$20                              ;$019930 |
    CMP.b #$40                              ;$019932 |
    BCS +                                   ;$019934 |
    JSR make_carryable_or_stunned_01AA0B    ;$019936 |
+   STZ.w Sprite_1528,X                     ;$019939 |
    LDA.b SpriteLock_9D                     ;$01993C |
    ORA.w Sprite_163E,X                     ;$01993E |
    BEQ .CODE_019946                        ;$019941 |
    JMP CODE_01998F                         ;$019943 |

.CODE_019946:
    JSR update_direction_019A15             ;$019946 |
    LDA.w SpriteSlope_15B8,X                ;$019949 |
    PHA                                     ;$01994C |
    JSR update_sprite_pos_019032            ;$01994D |
    PLA                                     ;$019950 |
    BEQ .CODE_019969                        ;$019951 |
    STA $00                                 ;$019953 |
    LDY.w SpriteInLiquid_164A,X             ;$019955 |
    BNE .CODE_019969                        ;$019958 |
    CMP.w SpriteSlope_15B8,X                ;$01995A |
    BEQ .CODE_019969                        ;$01995D |
    EOR.b SpriteXSpeed_B6,X                 ;$01995F |
    BMI .CODE_019969                        ;$019961 |
    LDA.b #$F8                              ;$019963 |
    STA.b SpriteYSpeed_AA,X                 ;$019965 |
    BRA .CODE_019975                        ;$019967 |

.CODE_019969:
    JSR is_on_ground_01800E                 ;$019969 |
    BEQ .CODE_019984                        ;$01996C |
    JSR set_some_y_speed_019A04             ;$01996E |
    LDA.b #$10                              ;$019971 |
    STA.b SpriteYSpeed_AA,X                 ;$019973 |
.CODE_019975:
    LDA.w SprMap16TouchHorizLow_1860        ;$019975 |
    CMP.b #$B5                              ;$019978 |
    BEQ ..CODE_019980                       ;$01997A |
    CMP.b #$B4                              ;$01997C |
    BNE .CODE_019984                        ;$01997E |
..CODE_019980:
    LDA.b #$B8                              ;$019980 |
    STA.b SpriteYSpeed_AA,X                 ;$019982 |
.CODE_019984:
    JSR is_touching_obj_side_018008         ;$019984 |
    BEQ CODE_01998C                         ;$019987 |
    JSR CODE_01999E                         ;$019989 |
CODE_01998C:
    JSR sprite_vs_sprite_or_mario_018FC1    ;$01998C |
CODE_01998F:
    JSR handle_sprite_offscreen_01AC31      ;$01998F |
    LDA.b SpriteNumber_9E,X                 ;$019992 |
    CMP.b #!Throwblock_53                   ;$019994 |
    BEQ .CODE_01999B                        ;$019996 |
    JMP CODE_019A2A                         ;$019998 |

.CODE_01999B:
    JMP stun_throw_block_01A1D4             ;$01999B |

CODE_01999E:
    LDA.b #!SFXHitHead_01                   ;$01999E |
    STA.w SPCIO0_1DF9                       ;$0199A0 |
    JSR flip_sprite_dir_0190A2              ;$0199A3 |
    LDA.w SpriteOffscreenX_15A0,X           ;$0199A6 |
    BNE +                                   ;$0199A9 |
    LDA.b SpriteXPosLow_E4,X                ;$0199AB |
    SEC                                     ;$0199AD |
    SBC.b Layer1XPos_1A                     ;$0199AE |
    CLC                                     ;$0199B0 |
    ADC.b #$14                              ;$0199B1 |
    CMP.b #$1C                              ;$0199B3 |
    BCC +                                   ;$0199B5 |
    LDA.w SpriteBlocked_1588,X              ;$0199B7 |
    AND.b #$40                              ;$0199BA |
    ASL                                     ;$0199BC |
    ASL                                     ;$0199BD |
    ROL                                     ;$0199BE |
    AND.b #$01                              ;$0199BF |
    STA.w LayerProcessing_1933              ;$0199C1 | set layer 2 if hitting the bottom of a layer 2 block
    LDY.b #$00                              ;$0199C4 |
    LDA.w Map16TileDestroy_18A7             ;$0199C6 |
    JSL handle_non_spike_tile_00F160        ;$0199C9 |
    LDA.b #$05                              ;$0199CD |
    STA.w SpriteDisableTimer_1FE2,X         ;$0199CF |
+   LDA.b SpriteNumber_9E,X                 ;$0199D4 |
    CMP.b #!Throwblock_53                   ;$0199D4 |
    BNE +                                   ;$0199D6 |
    JSR break_throw_block_0199DC            ;$0199D8 |
+   RTS                                     ;$0199DB |

break_throw_block_0199DC:
    STZ.w SpriteStatus_14C8,X               ;$0199DC |
    LDY.b #$FF                              ;$0199DF |
CODE_0199E1:
    JSR is_spr_offscreen_0180CB             ;$0199E1 |
    BNE +                                   ;$0199E4 |
    LDA.b SpriteXPosLow_E4,X                ;$0199E6 |
    STA.b InteractionPtXPos_9A              ;$0199E8 |
    LDA.w SpriteXPosHigh_14E0,X             ;$0199EA |
    STA.b InteractionPtXPos_9A+1            ;$0199ED |
    LDA.b SpriteYPosLow_D8,X                ;$0199EF |
    STA.b InteractionPtYPos_98              ;$0199F1 |
    LDA.w SpriteYPosHigh_14D4,X             ;$0199F3 |
    STA.b InteractionPtYPos_98+1            ;$0199F6 |
    PHB                                     ;$0199F8 |
    LDA.b #$02                              ;$0199F9 |
    PHA                                     ;$0199FB |
    PLB                                     ;$0199FC |
    TYA                                     ;$0199FD |
    JSL shatter_block_028663                ;$0199FE |
    PLB                                     ;$019A02 |
+   RTS                                     ;$019A03 |

set_some_y_speed_019A04:
    LDA.w SpriteBlocked_1588,X              ;$019A04 |
    BMI +                                   ;$019A07 |\ branch if blocked by Layer 2 above
    LDA.b #$00                              ;$019A09 ||
    LDY.w SpriteSlope_15B8,X                ;$019A0B ||\ branch if on flat ground
    BEQ ++                                  ;$019A0E ||/
+   LDA.b #$18                              ;$019A10 |/
++  STA.b SpriteYSpeed_AA,X                 ;$019A11 |
    RTS                                     ;$019A14 |

update_direction_019A15:
    LDA.b #$00                              ;$019A15 |
    LDY.b SpriteXSpeed_B6,X                 ;$019A17 |
    BEQ ++                                  ;$019A19 |\
    BPL +                                   ;$019A1B ||\
    INC A                                   ;$019A1D |||
+   STA.w SpriteDir_157C,X                  ;$019A1E ||/
++  RTS                                     ;$019A21 |/

shell_ani_tiles_019A22:
    db $06,$07,$08,$07

shell_gfx_prop_019A26:
    db $00,$00,$00,$40

CODE_019A2A:
    LDA.b SpritePhase_C2,X                  ;$019A2A |
    STA.w SpriteLava_1558,X                 ;$019A2C |
    LDA.b Frame_14                          ;$019A2F |
    LSR                                     ;$019A31 |
    LSR                                     ;$019A32 |
    AND.b #$03                              ;$019A33 |
    TAY                                     ;$019A35 |
    PHY                                     ;$019A36 |
    LDA.w shell_ani_tiles_019A22,Y          ;$019A37 |
    JSR CODE_01980F                         ;$019A3A |
    STZ.w SpriteLava_1558,X                 ;$019A3D |
    PLY                                     ;$019A40 |
    LDA.w shell_gfx_prop_019A26,Y           ;$019A41 |
    LDY.w SpriteOAMIndex_15EA,X             ;$019A44 |
    EOR.w $030B,Y                           ;$019A47 |
    STA.w $030B,Y                           ;$019A4A |
    RTS                                     ;$019A4D |

spin_jump_smoke_tiles_019A4E:
    db $64,$62,$60,$62

handle_spin_killed_sprite_019A52:
    LDA.w SpriteStun_1540,X                 ;$019A52 |
    BEQ spin_jump_erase_spr_019A77          ;$019A55 |
    JSR draw_16x16_sprite_019F0D            ;$019A57 |
    LDY.w SpriteOAMIndex_15EA,X             ;$019A5A |
    LDA.w SpriteStun_1540,X                 ;$019A5D |
    LSR                                     ;$019A60 |
    LSR                                     ;$019A61 |
    LSR                                     ;$019A62 |
    AND.b #$03                              ;$019A63 |
    PHX                                     ;$019A65 |
    TAX                                     ;$019A66 |
    LDA.w spin_jump_smoke_tiles_019A4E,X    ;$019A67 |
    PLX                                     ;$019A6A |
    STA.w $0302,Y                           ;$019A6B |
    STA.w $0303,Y                           ;$019A6E |
    AND.b #$30                              ;$019A71 |
    STA.w $0303,Y                           ;$019A73 |
    RTS                                     ;$019A76 |

spin_jump_erase_spr_019A77:
    JSR erase_sprite_offscreen_01AC80       ;$019A77 |
    RTS                                     ;$019A7A |

handle_lava_killed_sprite_019A7B:
    LDA.w SpriteLava_1558,X                 ;$019A7B |
    BEQ spin_jump_erase_spr_019A77          ;$019A7E |
    LDA.b #$04                              ;$019A80 |
    STA.b SpriteYSpeed_AA,X                 ;$019A82 |
    ASL.w wcdj5sDp_190F,X                   ;$019A84 |
    LSR.w wcdj5sDp_190F,X                   ;$019A87 |
    LDA.b SpriteXSpeed_B6,X                 ;$019A8A |
    BEQ .put_behind_scene_019A9D            ;$019A8C |\ branch if zero X speed
    BPL .moving_right_019A94                ;$019A8E || branch if moving right
    INC.b SpriteXSpeed_B6,X                 ;$019A90 || moving left: decrement X speed
    BRA .put_behind_scene_019A9D            ;$019A92 |/

.moving_right_019A94
    DEC.b SpriteXSpeed_B6,X                 ;$019A94 |
    JSR is_touching_obj_side_018008         ;$019A96 |
    BEQ .put_behind_scene_019A9D            ;$019A99 |\ if moving right and touching the sides of a block
    STZ.b SpriteXSpeed_B6,X                 ;$019A9B |/ zero X speed
.put_behind_scene_019A9D
    LDA.b #$01                              ;$019A9D |
    STA.w SpriteBehindScene_1632,X          ;$019A9F |
handle_killed_sprite_falling_019AA2:
    LDA.b SpriteNumber_9E,X                 ;$019AA2 |
    CMP.b #!Wiggler_86                      ;$019AA4 |
    BNE .skip_wiggler_019AAB                ;$019AA6 |\ branch if not Wiggler
    JMP call_sprite_main_0185C3             ;$019AA8 |/

.skip_wiggler_019AAB
    CMP.b #!Lakitu_1E                       ;$019AAB |
    BNE +                                   ;$019AAD |\ skip if not Lakitu
    LDY.b #$FF                              ;$019AAF ||
    STY.w LakituCloudTimer_18E0             ;$019AB1 |/
+   CMP.b #!Throwblock_53                   ;$019AB4 |
    BNE +                                   ;$019AB6 |\ branch if not Throw Block
    JSR break_throw_block_0199DC            ;$019AB8 ||
    RTS                                     ;$019ABB |/

+   CMP.b #!ExplodingBlock_4C               ;$019ABC |
    BNE +                                   ;$019ABE |\ skip if not Exploding Block
    JSL explode_block_into_sprite_02E463    ;$019AC0 |/
+   LDA.w sSjJcccc_1656,X                   ;$019AC4 |
    AND.b #$80                              ;$019AC7 |\ get Disappear in cloud of smoke tweaker
    BEQ doesnt_disappear_in_smoke_019AD6    ;$019AC9 |/ branch if tweaker is clear
spin_kill_sprite_019ACB:
    LDA.b #!StatusSpinkill_04               ;$019ACB |
    STA.w SpriteStatus_14C8,X               ;$019ACD |
    LDA.b #$1F                              ;$019AD0 |
    STA.w SpriteStun_1540,X                 ;$019AD2 |
    RTS                                     ;$019AD5 |

doesnt_disappear_in_smoke_019AD6:
    LDA.b SpriteLock_9D                     ;$019AD6 |
    BNE +                                   ;$019AD8 |\ skip if sprites locked
    JSR update_sprite_pos_019032            ;$019ADA |/
+   JSR handle_sprite_offscreen_01AC31      ;$019ADD |
    JSR handle_sprite_death_019B13          ;$019AE0 |
    RTS                                     ;$019AE3 |

handle_smushed_sprite_019AE4:
    LDA.b SpriteLock_9D                     ;$019AE4 |
    BNE CODE_019AFE                         ;$019AE6 |
    LDA.w SpriteStun_1540,X                 ;$019AE8 |
    BNE show_smushed_gfx_019AF1             ;$019AEB |
    STZ.w SpriteStatus_14C8,X               ;$019AED |
    RTS                                     ;$019AF0 |

show_smushed_gfx_019AF1:
    JSR update_sprite_pos_019032            ;$019AF1 |
    JSR is_on_ground_01800E                 ;$019AF4 |
    BEQ CODE_019AFE                         ;$019AF7 |
    JSR set_some_y_speed_019A04             ;$019AF9 |
    STZ.b SpriteXSpeed_B6,X                 ;$019AFC |
CODE_019AFE:
    LDA.b SpriteNumber_9E,X                 ;$019AFE |
    CMP.b #!DinoTorch_6F                    ;$019B00 |
    BNE CODE_019B10                         ;$019B02 |
    JSR draw_16x16_sprite_019F0D            ;$019B04 |
    LDY.w SpriteOAMIndex_15EA,X             ;$019B07 |
    LDA.b #$AC                              ;$019B0A |
    STA.w $0302,Y                           ;$019B0C |
    RTS                                     ;$019B0F |

CODE_019B10:
    JMP smushed_gfx_rt_01E700               ;$019B10 |

handle_sprite_death_019B13:
    LDA.w dpmksPiS_167A,X                   ;$019B13 |
    AND.b #$01                              ;$019B16 |
    BEQ .CODE_019B1D                        ;$019B18 |
    JMP call_sprite_main_0185C3             ;$019B1A | if Don't disable clipping when killed with star

.CODE_019B1D:
    STZ.w SpriteAnimation_1602,X            ;$019B1D |
    LDA.w wcdj5sDp_190F,X                   ;$019B20 |
    AND.b #$20                              ;$019B23 |
    BEQ CODE_019B64                         ;$019B25 |
    LDA.w dscccccc_1662,X                   ;$019B27 |
    AND.b #$40                              ;$019B2A |
    BNE CODE_019B5F                         ;$019B2C |
    LDA.b SpriteNumber_9E,X                 ;$019B2E |
    CMP.b #!Lakitu_1E                       ;$019B30 |
    BEQ .CODE_019B3D                        ;$019B32 |
    CMP.b #!PipeLakitu_4B                   ;$019B34 |
    BNE CODE_019B44                         ;$019B36 |
    LDA.b #$01                              ;$019B38 |
    STA.w SpriteBehindScene_1632,X          ;$019B3A |
.CODE_019B3D:
    LDA.b #$01                              ;$019B3D |
    STA.w SpriteAnimation_1602,X            ;$019B3F |
    BRA CODE_019B4C                         ;$019B42 |

CODE_019B44:
    LDA.w SpriteYXPPCCCT_15F6,X             ;$019B44 |
    ORA.b #$80                              ;$019B47 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$019B49 |
CODE_019B4C:
    LDA.b SpriteYXPPCCCT_64                 ;$019B4C |
    PHA                                     ;$019B4E |
    LDY.w SpriteBehindScene_1632,X          ;$019B4F |
    BEQ CODE_019B56                         ;$019B52 |
    LDA.b #!Priority1_10                    ;$019B54 |
CODE_019B56:
    STA.b SpriteYXPPCCCT_64                 ;$019B56 |
    JSR draw_2_16x16_sprite_019D67          ;$019B58 |
    PLA                                     ;$019B5B |
    STA.b SpriteYXPPCCCT_64                 ;$019B5C |
    RTS                                     ;$019B5E |

CODE_019B5F:
    LDA.b #$06                              ;$019B5F |
    STA.w SpriteAnimation_1602,X            ;$019B61 |
CODE_019B64:
    LDA.b #$00                              ;$019B64 |
    CPY.b #$1C                              ;$019B66 |
    BEQ CODE_019B6C                         ;$019B68 |
    LDA.b #$80                              ;$019B6A |
CODE_019B6C:
    STA $00                                 ;$019B6C |
    LDA.b SpriteYXPPCCCT_64                 ;$019B6E |
    PHA                                     ;$019B70 |
    LDY.w SpriteBehindScene_1632,X          ;$019B71 |
    BEQ CODE_019B78                         ;$019B74 |
    LDA.b #!Priority1_10                    ;$019B76 |
CODE_019B78:
    STA.b SpriteYXPPCCCT_64                 ;$019B78 |
    LDA $00                                 ;$019B7A |
    JSR draw_16x16_sprite_019F09            ;$019B7C |
    PLA                                     ;$019B7F |
    STA.b SpriteYXPPCCCT_64                 ;$019B80 |
    RTS                                     ;$019B82 |

spr_tilemap_019B83:
    db $82,$A0,$82,$A2,$84,$A4,$8C,$8A
    db $8E,$C8,$CA,$CA,$CE,$CC,$86,$4E
    db $E0,$E2,$E2,$CE,$E4,$E0,$E0,$A3
    db $A3,$B3,$B3,$E9,$E8,$F9,$F8,$E8
    db $E9,$F8,$F9,$E2,$E6,$AA,$A8,$A8
    db $AA,$A2,$A2,$B2,$B2,$C3,$C2,$D3
    db $D2,$C2,$C3,$D2,$D3,$E2,$E6,$CA
    db $CC,$CA,$AC,$CE,$AE,$CE,$83,$83
    db $C4,$C4,$83,$83,$C5,$C5,$8A,$A6
    db $A4,$A6,$A8,$80,$82,$80,$84,$84
    db $84,$84,$94,$94,$94,$94,$A0,$B0
    db $A0,$D0,$82,$80,$82,$00,$00,$00
    db $86,$84,$88,$EC,$8C,$A8,$AA,$8E
    db $AC,$AE,$8E,$EC,$EE,$CE,$EE,$A8
    db $EE,$40,$40,$A0,$C0,$A0,$C0,$A4
    db $C4,$A4,$C4,$A0,$C0,$A0,$C0,$40
    db $07,$27,$4C,$29,$4E,$2B,$82,$A0
    db $84,$A4,$67,$69,$88,$CE,$8E,$AE
    db $A2,$A2,$B2,$B2,$00,$40,$44,$42
    db $2C,$42,$28,$28,$28,$28,$4C,$4C
    db $4C,$4C,$83,$83,$6F,$6F,$AC,$BC
    db $AC,$A6,$8C,$AA,$86,$84,$DC,$EC
    db $DE,$EE,$06,$06,$16,$16,$07,$07
    db $17,$17,$16,$16,$06,$06,$17,$17
    db $07,$07,$84,$86,$00,$00,$00,$0E
    db $2A,$24,$02,$06,$0A,$20,$22,$28
    db $26,$2E,$40,$42,$0C,$04,$2B,$6A
    db $ED,$88,$8C,$A8,$8E,$AA,$AE,$8C
    db $88,$A8,$AE,$AC,$8C,$8E,$CE,$EE
    db $C4,$C6,$82,$84,$86,$8C,$CE,$CE
    db $88,$89,$CE,$CE,$89,$88,$F3,$CE
    db $F3,$CE,$A7,$A9

spr_tilemap_offset_019C7F:
    db $09,$09,$10,$09,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$37,$00,$25
    db $25,$5A,$00,$4B,$4E,$8A,$8A,$8A
    db $8A,$56,$3A,$46,$47,$69,$6B,$73
    db $00,$00,$80,$80,$80,$80,$8E,$90
    db $00,$00,$3A,$F6,$94,$95,$63,$9A
    db $A6,$AA,$AE,$B2,$C2,$C4,$D5,$D9
    db $D7,$D7,$E6,$E6,$E6,$E2,$99,$17
    db $29,$E6,$E6,$E6,$00,$E8,$00,$8A
    db $E8,$00,$ED,$EA,$7F,$EA,$EA,$3A
    db $3A,$FA,$71,$7F

general_spr_disp_x_019CD3:
    db $00,$08,$00,$08

general_spr_disp_y_019CD7:
    db $00,$00,$08,$08

general_spr_gfx_prop_019CDB:
    db $00,$00,$00,$00,$00,$40,$00,$40
    db $00,$40,$80,$C0,$40,$40,$00,$00
    db $40,$00,$C0,$80,$40,$40,$40,$40

draw_4_8x8_sprite_019CF3:
    LDY.b #$00                              ;$019CF3 |
draw_4_8x8_sprite_019CF5:
    STA $05                                 ;$019CF5 |
    STY $0F                                 ;$019CF7 |
    JSR get_draw_info_bnk1_01A365           ;$019CF9 |
    LDY $0F                                 ;$019CFC |
    TYA                                     ;$019CFE |
    CLC                                     ;$019CFF |
    ADC $01                                 ;$019D00 |
    STA $01                                 ;$019D02 |
    LDY.b SpriteNumber_9E,X                 ;$019D04 |
    LDA.w SpriteAnimation_1602,X            ;$019D06 |
    ASL                                     ;$019D09 |
    ASL                                     ;$019D0A |
    ADC.w spr_tilemap_offset_019C7F,Y       ;$019D0B |
    STA $02                                 ;$019D0E |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$019D10 |
    ORA.b SpriteYXPPCCCT_64                 ;$019D13 |
    STA $03                                 ;$019D15 |
    LDY.w SpriteOAMIndex_15EA,X             ;$019D17 |
    LDA.b #$03                              ;$019D1A |
    STA $04                                 ;$019D1C | $04: loop counter
    PHX                                     ;$019D1E |
-   LDX $04                                 ;$019D1F |\
    LDA $00                                 ;$019D21 ||
    CLC                                     ;$019D23 ||
    ADC.w general_spr_disp_x_019CD3,X       ;$019D24 ||
    STA.w $0300,Y                           ;$019D27 ||
    LDA $01                                 ;$019D2A ||
    CLC                                     ;$019D2C ||
    ADC.w general_spr_disp_y_019CD7,X       ;$019D2D ||
    STA.w $0301,Y                           ;$019D30 ||
    LDA $02                                 ;$019D33 ||
    CLC                                     ;$019D35 ||
    ADC $04                                 ;$019D36 ||
    TAX                                     ;$019D38 ||
    LDA.w spr_tilemap_019B83,X              ;$019D39 ||
    STA.w $0302,Y                           ;$019D3C ||
    LDA $05                                 ;$019D3F ||
    ASL                                     ;$019D41 ||
    ASL                                     ;$019D42 ||
    ADC $04                                 ;$019D43 ||
    TAX                                     ;$019D45 ||
    LDA.w general_spr_gfx_prop_019CDB,X     ;$019D46 ||
    ORA $03                                 ;$019D49 ||
    STA.w $0303,Y                           ;$019D4B ||
    INY                                     ;$019D4E ||
    INY                                     ;$019D4F ||
    INY                                     ;$019D50 ||
    INY                                     ;$019D51 ||
    DEC $04                                 ;$019D52 ||
    BPL -                                   ;$019D54 |/
    PLX                                     ;$019D56 |
    LDA.b #$03                              ;$019D57 |
    LDY.b #$00                              ;$019D59 |
    JSR finish_OAM_write_01B7BB             ;$019D5B |
    RTS                                     ;$019D5E |

generic_spr_gfx_rt_1_019D5F:
    PHB
    PHK                                     ;$019D60 |
    PLB                                     ;$019D61 |
    JSR draw_2_16x16_sprite_019D67          ;$019D62 |
    PLB                                     ;$019D65 |
    RTL                                     ;$019D66 |

draw_2_16x16_sprite_019D67:
    LDA.w SpriteYXPPCCCT_15F6,X             ;$019D67 |
    BPL .not_vert_flipped_019D70            ;$019D6A |
    JSR dra_sprite_vert_flipped_019DD9      ;$019D6C |
    RTS                                     ;$019D6F |

.not_vert_flipped_019D70
    JSR get_draw_info_bnk1_01A365           ;$019D70 |
    LDA.w SpriteDir_157C,X                  ;$019D73 |
    STA $02                                 ;$019D76 |
    TYA                                     ;$019D78 |
    LDY.b SpriteNumber_9E,X                 ;$019D79 |
    CPY.b #!Goomba_0F                       ;$019D7B |
    BCS +                                   ;$019D7D |\
    ADC.b #$04                              ;$019D7F |/
+   TAY                                     ;$019D81 |
    PHY                                     ;$019D82 |
    LDY.b SpriteNumber_9E,X                 ;$019D83 |
    LDA.w SpriteAnimation_1602,X            ;$019D85 |
    ASL                                     ;$019D88 |
    CLC                                     ;$019D89 |
    ADC.w spr_tilemap_offset_019C7F,Y       ;$019D8A |
    TAX                                     ;$019D8D |
    PLY                                     ;$019D8E |
    LDA.w spr_tilemap_019B83,X              ;$019D8F |
    STA.w $0302,Y                           ;$019D92 |
    LDA.w spr_tilemap_019B83+1,X            ;$019D95 |
    STA.w $0306,Y                           ;$019D98 |
    LDX.w CurrentSprite_15E9                ;$019D9B |
    LDA $01                                 ;$019D9E |
    STA.w $0301,Y                           ;$019DA0 |
    CLC                                     ;$019DA3 |
    ADC.b #$10                              ;$019DA4 |
    STA.w $0305,Y                           ;$019DA6 |
CODE_019DA9:
    LDA $00                                 ;$019DA9 |
    STA.w $0300,Y                           ;$019DAB |
    STA.w $0304,Y                           ;$019DAE |
    LDA.w SpriteDir_157C,X                  ;$019DB1 |
    LSR                                     ;$019DB4 |
    LDA.b #$00                              ;$019DB5 |
    ORA.w SpriteYXPPCCCT_15F6,X             ;$019DB7 |
    BCS +                                   ;$019DBA |\
    ORA.b #$40                              ;$019DBC |/
+   ORA.b SpriteYXPPCCCT_64                 ;$019DBE |
    STA.w $0303,Y                           ;$019DC0 |
    STA.w $0307,Y                           ;$019DC3 |
    TYA                                     ;$019DC6 |
    LSR                                     ;$019DC7 |
    LSR                                     ;$019DC8 |
    TAY                                     ;$019DC9 |
    LDA.b #$02                              ;$019DCA |
    ORA.w SpriteOffscreenX_15A0,X           ;$019DCC |
    STA.w OAMTileSize_0420+$40,Y            ;$019DCF | $0460,Y
    STA.w OAMTileSize_0420+$41,Y            ;$019DD2 | $0461,Y
    JSR draw_tiles_if_onscreen_01A3DF       ;$019DD5 |
    RTS                                     ;$019DD8 |

dra_sprite_vert_flipped_019DD9:
    JSR get_draw_info_bnk1_01A365           ;$019DD9 |
    LDA.w SpriteDir_157C,X                  ;$019DDC |
    STA $02                                 ;$019DDF |
    TYA                                     ;$019DE1 |
    CLC                                     ;$019DE2 |
    ADC.b #$08                              ;$019DE3 |
    TAY                                     ;$019DE5 |
    PHY                                     ;$019DE6 |
    LDY.b SpriteNumber_9E,X                 ;$019DE7 |
    LDA.w SpriteAnimation_1602,X            ;$019DE9 |
    ASL                                     ;$019DEC |
    CLC                                     ;$019DED |
    ADC.w spr_tilemap_offset_019C7F,Y       ;$019DEE |
    TAX                                     ;$019DF1 |
    PLY                                     ;$019DF2 |
    LDA.w spr_tilemap_019B83,X              ;$019DF3 |
    STA.w $0306,Y                           ;$019DF6 |
    LDA.w spr_tilemap_019B83+1,X            ;$019DF9 |
    STA.w $0302,Y                           ;$019DFC |
    LDX.w CurrentSprite_15E9                ;$019DFF |
    LDA $01                                 ;$019E02 |
    STA.w $0301,Y                           ;$019E04 |
    CLC                                     ;$019E07 |
    ADC.b #$10                              ;$019E08 |
    STA.w $0305,Y                           ;$019E0A |
    JMP CODE_019DA9                         ;$019E0D |

koopa_wing_disp_x_lo_019E10:
    db $FF,$F7,$09,$09

koopa_wing_disp_x_hi_019E14:
    db $FF,$FF,$00,$00

koopa_wing_disp_y_019E18:
    db $FC,$F4,$FC,$F4

koopa_wing_tiles_019E1C:
    db $5D,$C6,$5D,$C6

koopa_wing_gfx_prop_019E20:
    db $46,$46,$06,$06

koopa_wing_tile_size_019E24:
    db $00,$02,$00,$02

koopa_wing_gfx_rt_019E28:
    LDY.b #$00                              ;$019E28 |
    JSR is_on_ground_01800E                 ;$019E2A |
    BNE CODE_019E35                         ;$019E2D |
    LDA.w SpriteAnimation_1602,X            ;$019E2F |
    AND.b #$01                              ;$019E32 |
    TAY                                     ;$019E34 |
CODE_019E35:
    STY $02                                 ;$019E35 |
CODE_019E37:
    LDA.w SpriteOffscreenVert_186C,X        ;$019E37 |\
    BNE .return_019E94                      ;$019E3A |/
    LDA.b SpriteXPosLow_E4,X                ;$019E3C |
    STA $00                                 ;$019E3E |
    LDA.w SpriteXPosHigh_14E0,X             ;$019E40 |
    STA $04                                 ;$019E43 |
    LDA.b SpriteYPosLow_D8,X                ;$019E45 |
    STA $01                                 ;$019E47 |
    LDY.w SpriteOAMIndex_15EA,X             ;$019E49 |
    PHX                                     ;$019E4C |
    LDA.w SpriteDir_157C,X                  ;$019E4D |
    ASL                                     ;$019E50 |
    ADC $02                                 ;$019E51 |
    TAX                                     ;$019E53 |
    LDA $00                                 ;$019E54 |
    CLC                                     ;$019E56 |
    ADC.w koopa_wing_disp_x_lo_019E10,X     ;$019E57 |
    STA $00                                 ;$019E5A |
    LDA $04                                 ;$019E5C |
    ADC.w koopa_wing_disp_x_hi_019E14,X     ;$019E5E |
    PHA                                     ;$019E61 |
    LDA $00                                 ;$019E62 |
    SEC                                     ;$019E64 |
    SBC.b Layer1XPos_1A                     ;$019E65 |
    STA.w $0300,Y                           ;$019E67 |
    PLA                                     ;$019E6A |
    SBC.b Layer1XPos_1A+1                   ;$019E6B |
    BNE +                                   ;$019E6D |\
    LDA $01                                 ;$019E6F ||
    SEC                                     ;$019E71 ||
    SBC.b Layer1YPos_1C                     ;$019E72 ||
    CLC                                     ;$019E74 ||
    ADC.w koopa_wing_disp_y_019E18,X        ;$019E75 ||
    STA.w $0301,Y                           ;$019E78 ||
    LDA.w koopa_wing_tiles_019E1C,X         ;$019E7B ||
    STA.w $0302,Y                           ;$019E7E ||
    LDA.b SpriteYXPPCCCT_64                 ;$019E81 ||
    ORA.w koopa_wing_gfx_prop_019E20,X      ;$019E83 ||
    STA.w $0303,Y                           ;$019E86 ||
    TYA                                     ;$019E89 ||
    LSR                                     ;$019E8A ||
    LSR                                     ;$019E8B ||
    TAY                                     ;$019E8C ||
    LDA.w koopa_wing_tile_size_019E24,X     ;$019E8D ||
    STA.w OAMTileSize_0420+$40,Y            ;$019E90 |/ $0460,Y
+   PLX                                     ;$019E93 |
.return_019E94
    RTS                                     ;$019E94 |

CODE_019E95:
    LDA.b SpriteYPosLow_D8,X                ;$019E95 |
    PHA                                     ;$019E97 |
    CLC                                     ;$019E98 |
    ADC.b #$02                              ;$019E99 |
    STA.b SpriteYPosLow_D8,X                ;$019E9B |
    LDA.w SpriteYPosHigh_14D4,X             ;$019E9D |
    PHA                                     ;$019EA0 |
    ADC.b #$00                              ;$019EA1 |
    STA.w SpriteYPosHigh_14D4,X             ;$019EA3 |
    LDA.b SpriteXPosLow_E4,X                ;$019EA6 |
    PHA                                     ;$019EA8 |
    SEC                                     ;$019EA9 |
    SBC.b #$02                              ;$019EAA |
    STA.b SpriteXPosLow_E4,X                ;$019EAC |
    LDA.w SpriteXPosHigh_14E0,X             ;$019EAE |
    PHA                                     ;$019EB1 |
    SBC.b #$00                              ;$019EB2 |
    STA.w SpriteXPosHigh_14E0,X             ;$019EB4 |
    LDA.w SpriteOAMIndex_15EA,X             ;$019EB7 |
    PHA                                     ;$019EBA |
    CLC                                     ;$019EBB |
    ADC.b #$04                              ;$019EBC |
    STA.w SpriteOAMIndex_15EA,X             ;$019EBE |
    LDA.w SpriteDir_157C,X                  ;$019EC1 |
    PHA                                     ;$019EC4 |
    STZ.w SpriteDir_157C,X                  ;$019EC5 |
    LDA.w SpriteAnimationTimer_1570,X       ;$019EC8 |
    LSR                                     ;$019ECB |
    LSR                                     ;$019ECC |
    LSR                                     ;$019ECD |
    AND.b #$01                              ;$019ECE |
    TAY                                     ;$019ED0 |
    JSR CODE_019E35                         ;$019ED1 |
    LDA.b SpriteXPosLow_E4,X                ;$019ED4 |
    CLC                                     ;$019ED6 |
    ADC.b #$04                              ;$019ED7 |
    STA.b SpriteXPosLow_E4,X                ;$019ED9 |
    LDA.w SpriteXPosHigh_14E0,X             ;$019EDB |
    ADC.b #$00                              ;$019EDE |
    STA.w SpriteXPosHigh_14E0,X             ;$019EE0 |
    LDA.w SpriteOAMIndex_15EA,X             ;$019EE3 |
    CLC                                     ;$019EE6 |
    ADC.b #$04                              ;$019EE7 |
    STA.w SpriteOAMIndex_15EA,X             ;$019EE9 |
    INC.w SpriteDir_157C,X                  ;$019EEC |
    JSR CODE_019E37                         ;$019EEF |
    PLA                                     ;$019EF2 |
    STA.w SpriteDir_157C,X                  ;$019EF3 |
    PLA                                     ;$019EF6 |
    STA.w SpriteOAMIndex_15EA,X             ;$019EF7 |
    PLA                                     ;$019EFA |
    STA.w SpriteXPosHigh_14E0,X             ;$019EFB |
    PLA                                     ;$019EFE |
    STA.b SpriteXPosLow_E4,X                ;$019EFF |
    PLA                                     ;$019F01 |
    STA.w SpriteYPosHigh_14D4,X             ;$019F02 |
    PLA                                     ;$019F05 |
    STA.b SpriteYPosLow_D8,X                ;$019F06 |
    RTS                                     ;$019F08 |

draw_16x16_sprite_019F09:
    STA $04                                 ;$019F09 |
    BRA CODE_019F0F                         ;$019F0B |

; Just writes some OAM tables and sets offscreen properties
draw_16x16_sprite_019F0D:
    STZ $04                                 ;$019F0D |
CODE_019F0F:
    JSR get_draw_info_bnk1_01A365           ;$019F0F |
    LDA.w SpriteDir_157C,X                  ;$019F12 |
    STA $02                                 ;$019F15 |
    LDY.b SpriteNumber_9E,X                 ;$019F17 |
    LDA.w SpriteAnimation_1602,X            ;$019F19 |
    CLC                                     ;$019F1C |
    ADC.w spr_tilemap_offset_019C7F,Y       ;$019F1D |
    LDY.w SpriteOAMIndex_15EA,X             ;$019F20 | Y = Index into sprite OAM
    TAX                                     ;$019F23 |
    LDA.w spr_tilemap_019B83,X              ;$019F24 |
    STA.w $0302,Y                           ;$019F27 |
    LDX.w CurrentSprite_15E9                ;$019F2A | X = Sprite index
    LDA $00                                 ;$019F2D |
    STA.w $0300,Y                           ;$019F2F |
    LDA $01                                 ;$019F32 |
    STA.w $0301,Y                           ;$019F34 |
    LDA.w SpriteDir_157C,X                  ;$019F37 |
    LSR                                     ;$019F3A |
    LDA.b #$00                              ;$019F3B |
    ORA.w SpriteYXPPCCCT_15F6,X             ;$019F3D |
    BCS +                                   ;$019F40 |
    EOR.b #$40                              ;$019F42 |
+   ORA $04                                 ;$019F44 |
    ORA.b SpriteYXPPCCCT_64                 ;$019F46 |
    STA.w $0303,Y                           ;$019F48 |
    TYA                                     ;$019F4B |
    LSR                                     ;$019F4C |
    LSR                                     ;$019F4D |
    TAY                                     ;$019F4E |
    LDA.b #$02                              ;$019F4F |
    ORA.w SpriteOffscreenX_15A0,X           ;$019F51 |
    STA.w OAMTileSize_0420+$40,Y            ;$019F54 | $0460,Y
    JSR draw_tiles_if_onscreen_01A3DF       ;$019F57 |
    RTS                                     ;$019F5A |

DATA_019F5B:
    db $0B,$F5,$04,$FC,$04,$00

DATA_019F61:
    db $00,$FF,$00,$FF,$00,$00

DATA_019F67:
    db $F3,$0D

DATA_019F69:
    db $FF,$00

shell_speed_x_019F6B:
    db $D2,$2E,$CC,$34,$00,$10

handle_carried_sprite_019F71:
    JSR handle_carryable_sprite_019F9B      ;$019F71 |
    LDA.w PlayerTurningPose_13DD            ;$019F74 |
    BNE +                                   ;$019F77 |
    LDA.w SpriteInPipeMode_1419             ;$019F79 |
    BNE +                                   ;$019F7C |
    LDA.w FaceScreenTimer_1499              ;$019F7E |
    BEQ ++                                  ;$019F81 |
+   STZ.w SpriteOAMIndex_15EA,X             ;$019F83 |
++  LDA.b SpriteYXPPCCCT_64                 ;$019F86 |
    PHA                                     ;$019F88 |
    LDA.w SpriteInPipeMode_1419             ;$019F89 |
    BEQ +                                   ;$019F8C |
    LDA.b #!Priority1_10                    ;$019F8E |
    STA.b SpriteYXPPCCCT_64                 ;$019F90 |
+   JSR specific_carryable_sprite_01A187    ;$019F92 |
    PLA                                     ;$019F95 |
    STA.b SpriteYXPPCCCT_64                 ;$019F96 |
    RTS                                     ;$019F98 |

DATA_019F99:
    db $FC,$04

handle_carryable_sprite_019F9B:
    LDA.b SpriteNumber_9E,X                 ;$019F9B |
    CMP.b #!PBalloon_7D                     ;$019F9D |
    BNE .non_pballoon_019FE0                ;$019F9F |
    LDA.b Frame_13                          ;$019FA1 | P Balloon:
    AND.b #$03                              ;$019FA3 |
    BNE .CODE_019FBE                        ;$019FA5 |\
    DEC.w PBalloonTimer_1891                ;$019FA7 ||
    BEQ .erase_balloon_019FC4               ;$019FAA ||
    LDA.w PBalloonTimer_1891                ;$019FAC ||
    CMP.b #$30                              ;$019FAF ||
    BCS .CODE_019FBE                        ;$019FB1 ||
    LDY.b #$01                              ;$019FB3 ||
    AND.b #$04                              ;$019FB5 ||
    BEQ +                                   ;$019FB7 ||\ 
    LDY.b #$09                              ;$019FB9 ||/ set deflation animation
+   STY.w PBalloonFlag_13F3                 ;$019FBB |/
.CODE_019FBE:                               ;        |
    LDA.b PlayerAnimation_71                ;$019FBE |
    CMP.b #!AniHurt_01                      ;$019FC0 |
    BCC .handle_pballoon_019FCA             ;$019FC2 |
.erase_balloon_019FC4:
    STZ.w PBalloonFlag_13F3                 ;$019FC4 |
    JMP erase_sprite_offscreen_01AC80       ;$019FC7 |

.handle_pballoon_019FCA:
    PHB
    LDA.b #$02                              ;$019FCB |
    PHA                                     ;$019FCD |
    PLB                                     ;$019FCE |
    JSL rideable_flight_controller_02D214   ;$019FCF |
    PLB                                     ;$019FD3 |
    JSR CODE_01A0B1                         ;$019FD4 |
    LDY.w SpriteOAMIndex_15EA,X             ;$019FD7 |
    LDA.b #$F0                              ;$019FDA |
    STA.w $0301,Y                           ;$019FDC |
    RTS                                     ;$019FDF |

.non_pballoon_019FE0:
    JSR sprite_layers_interaction_019140    ;$019FE0 |
    LDA.b PlayerAnimation_71                ;$019FE3 |
    CMP.b #!AniHurt_01                      ;$019FE5 |
    BCC .CODE_019FF4                        ;$019FE7 |
    LDA.w SpriteInPipeMode_1419             ;$019FE9 |
    BNE .CODE_019FF4                        ;$019FEC |
    LDA.b #!StatusCarryable_09              ;$019FEE |
    STA.w SpriteStatus_14C8,X               ;$019FF0 |
    RTS                                     ;$019FF3 |

.CODE_019FF4:
    LDA.w SpriteStatus_14C8,X               ;$019FF4 |
    CMP.b #!StatusNormal_08                 ;$019FF7 |
    BEQ .return_01A014                      ;$019FF9 |
    LDA.b SpriteLock_9D                     ;$019FFB |
    BEQ .CODE_01A002                        ;$019FFD |
    JMP CODE_01A0B1                         ;$019FFF |

.CODE_01A002:
    JSR CODE_019624                         ;$01A002 |
    JSR subsprite_sprite_interact_01A40D    ;$01A005 |
    LDA.w SpriteInPipeMode_1419             ;$01A008 |
    BNE .CODE_01A011                        ;$01A00B |
    BIT.b byetudlrHold_15                   ;$01A00D |
    BVC .release_carried_item_01A015        ;$01A00F | if releasing Y/X
.CODE_01A011:
    JSR CODE_01A0B1                         ;$01A011 |
.return_01A014:
    RTS                                     ;$01A014 |

.release_carried_item_01A015:
    STZ.w SpriteKill_1626,X                 ;$01A015 |
    LDY.b #$00                              ;$01A018 |
    LDA.b SpriteNumber_9E,X                 ;$01A01A |
    CMP.b #!Goomba_0F                       ;$01A01C |
    BNE +                                   ;$01A01E |\
    LDA.b PlayerInAir_72                    ;$01A020 || If kicking a Goomba on the ground, punt it slightly into the air
    BNE +                                   ;$01A022 ||
    LDY.b #$EC                              ;$01A024 |/
+   STY.b SpriteYSpeed_AA,X                 ;$01A026 |
    LDA.b #!StatusCarryable_09              ;$01A028 |
    STA.w SpriteStatus_14C8,X               ;$01A02A |
    LDA.b byetudlrHold_15                   ;$01A02D |
    AND.b #!HeldUp_08                       ;$01A02F | branch if holding Up
    BNE .throw_upward_01A068                ;$01A031 |\
    LDA.b SpriteNumber_9E,X                 ;$01A033 ||
    CMP.b #!FishH_15                        ;$01A035 ||
    BCS .fish_or_higher_01A041              ;$01A037 || branch if ID >= $15
    LDA.b byetudlrHold_15                   ;$01A039 ||
    AND.b #!HeldDown_04                     ;$01A03B || NOTE:
    BEQ .kick_sideways_01A079               ;$01A03D ||  - for lower sprite numbers, releasing occurs iff holding Down
    BRA .release_01A047                     ;$01A03F |/  - kicking does not require holding a side direction

.fish_or_higher_01A041:
    LDA.b byetudlrHold_15                   ;$01A041 | NOTE:
    AND.b #!HeldSides_03                    ;$01A043 |  - for higher sprite numbers, kicking occurs iff holding a side
    BNE .kick_sideways_01A079               ;$01A045 |  - releasing does not require Down
.release_01A047:
    LDY.b PlayerDir_76                      ;$01A047 |
    LDA.b PlayerXPosMirror_D1               ;$01A049 |
    CLC                                     ;$01A04B |
    ADC.w DATA_019F67,Y                     ;$01A04C |
    STA.b SpriteXPosLow_E4,X                ;$01A04F |
    LDA.b PlayerXPosMirror_D1+1             ;$01A051 |
    ADC.w DATA_019F69,Y                     ;$01A053 |
    STA.w SpriteXPosHigh_14E0,X             ;$01A056 |
    JSR get_player_spr_relative_x_01AD30    ;$01A059 |
    LDA.w DATA_019F99,Y                     ;$01A05C |
    CLC                                     ;$01A05F |
    ADC.b PlayerXSpeed_7B                   ;$01A060 |
    STA.b SpriteXSpeed_B6,X                 ;$01A062 |
    STZ.b SpriteYSpeed_AA,X                 ;$01A064 |
    BRA .CODE_01A0A6                        ;$01A066 |

.throw_upward_01A068:
    JSL kick_sfx_smoke_effect_01AB6F        ;$01A068 |
    LDA.b #$90                              ;$01A06C |
    STA.b SpriteYSpeed_AA,X                 ;$01A06E |
    LDA.b PlayerXSpeed_7B                   ;$01A070 |
    STA.b SpriteXSpeed_B6,X                 ;$01A072 |
    ASL                                     ;$01A074 |
    ROR.b SpriteXSpeed_B6,X                 ;$01A075 |
    BRA .CODE_01A0A6                        ;$01A077 |

.kick_sideways_01A079:
    JSL kick_sfx_smoke_effect_01AB6F        ;$01A079 |
    LDA.w SpriteStun_1540,X                 ;$01A07D |
    STA.b SpritePhase_C2,X                  ;$01A080 |
    LDA.b #!StatusKicked_0A                 ;$01A082 |
    STA.w SpriteStatus_14C8,X               ;$01A084 |
    LDY.b PlayerDir_76                      ;$01A087 |
    LDA.w RidingYoshi_187A                  ;$01A089 |
    BEQ +                                   ;$01A08C |
    INY                                     ;$01A08E |
    INY                                     ;$01A08F |
+   LDA.w shell_speed_x_019F6B,Y            ;$01A090 |
    STA.b SpriteXSpeed_B6,X                 ;$01A093 |
    EOR.b PlayerXSpeed_7B                   ;$01A095 |
    BMI .CODE_01A0A6                        ;$01A097 |
    LDA.b PlayerXSpeed_7B                   ;$01A099 |
    STA $00                                 ;$01A09B |
    ASL $00                                 ;$01A09D |
    ROR                                     ;$01A09F |
    CLC                                     ;$01A0A0 |
    ADC.w shell_speed_x_019F6B,Y            ;$01A0A1 |
    STA.b SpriteXSpeed_B6,X                 ;$01A0A4 |
.CODE_01A0A6:
    LDA.b #$10                              ;$01A0A6 |
    STA.w SpritePlayerContact_154C,X        ;$01A0A8 |
    LDA.b #$0C                              ;$01A0AB |
    STA.w KickTimer_149A                    ;$01A0AD |
    RTS                                     ;$01A0B0 |

CODE_01A0B1:
    LDY.b #$00                              ;$01A0B1 |
    LDA.b PlayerDir_76                      ;$01A0B3 |
    BNE CODE_01A0B8                         ;$01A0B5 |
    INY                                     ;$01A0B7 |
CODE_01A0B8:
    LDA.w FaceScreenTimer_1499              ;$01A0B8 |
    BEQ CODE_01A0C4                         ;$01A0BB |
    INY                                     ;$01A0BD |
    INY                                     ;$01A0BE |
    CMP.b #$05                              ;$01A0BF |
    BCC CODE_01A0C4                         ;$01A0C1 |
    INY                                     ;$01A0C3 |
CODE_01A0C4:
    LDA.w SpriteInPipeMode_1419             ;$01A0C4 |
    BEQ CODE_01A0CD                         ;$01A0C7 |
    CMP.b #$02                              ;$01A0C9 |
    BEQ CODE_01A0D4                         ;$01A0CB |
CODE_01A0CD:
    LDA.w PlayerTurningPose_13DD            ;$01A0CD |
    ORA.b PlayerClimb_74                    ;$01A0D0 |
    BEQ CODE_01A0D6                         ;$01A0D2 |
CODE_01A0D4:
    LDY.b #$05                              ;$01A0D4 |
CODE_01A0D6:
    PHY
    LDY.b #$00                              ;$01A0D7 |
    LDA.w OnSolidSprite_1471                ;$01A0D9 |
    CMP.b #$03                              ;$01A0DC |
    BEQ CODE_01A0E2                         ;$01A0DE |
    LDY.b #$3D                              ;$01A0E0 |
CODE_01A0E2:
    LDA.w PlayerXPos_94,Y                   ;$01A0E2 |
    STA $00                                 ;$01A0E5 |
    LDA.w PlayerXPos_94+1,Y                 ;$01A0E7 |
    STA $01                                 ;$01A0EA |
    LDA.w PlayerYPos_96,Y                   ;$01A0EC |
    STA $02                                 ;$01A0EF |
    LDA.w PlayerYPos_96+1,Y                 ;$01A0F1 |
    STA $03                                 ;$01A0F4 |
    PLY                                     ;$01A0F6 |
    LDA $00                                 ;$01A0F7 |
    CLC                                     ;$01A0F9 |
    ADC.w DATA_019F5B,Y                     ;$01A0FA |
    STA.b SpriteXPosLow_E4,X                ;$01A0FD |
    LDA $01                                 ;$01A0FF |
    ADC.w DATA_019F61,Y                     ;$01A101 |
    STA.w SpriteXPosHigh_14E0,X             ;$01A104 |
    LDA.b #$0D                              ;$01A107 |
    LDY.b PlayerIsDucking_73                ;$01A109 |
    BNE CODE_01A111                         ;$01A10B |
    LDY.b Powerup_19                        ;$01A10D |
    BNE CODE_01A113                         ;$01A10F |
CODE_01A111:
    LDA.b #$0F                              ;$01A111 |
CODE_01A113:
    LDY.w PickUpItemTimer_1498              ;$01A113 |
    BEQ CODE_01A11A                         ;$01A116 |
    LDA.b #$0F                              ;$01A118 |
CODE_01A11A:
    CLC                                     ;$01A11A |
    ADC $02                                 ;$01A11B |
    STA.b SpriteYPosLow_D8,X                ;$01A11D |
    LDA $03                                 ;$01A11F |
    ADC.b #$00                              ;$01A121 |
    STA.w SpriteYPosHigh_14D4,X             ;$01A123 |
    LDA.b #$01                              ;$01A126 |
    STA.w CarryingFlagMirror_148F           ;$01A128 |
    STA.w CarryingFlag_1470                 ;$01A12B |
    RTS                                     ;$01A12E |

stun_goomba_01A12F:
    LDA.b Frame_14                          ;$01A12F |
    LSR                                     ;$01A131 |
    LSR                                     ;$01A132 |
    LDY.w SpriteStun_1540,X                 ;$01A133 |
    CPY.b #$30                              ;$01A136 |
    BCC CODE_01A13B                         ;$01A138 |
    LSR                                     ;$01A13A |
CODE_01A13B:
    AND.b #$01                              ;$01A13B |
    STA.w SpriteAnimation_1602,X            ;$01A13D |
    CPY.b #$08                              ;$01A140 |
    BNE CODE_01A14D                         ;$01A142 |
    JSR is_on_ground_01800E                 ;$01A144 |
    BEQ CODE_01A14D                         ;$01A147 |
    LDA.b #$D8                              ;$01A149 |
    STA.b SpriteYSpeed_AA,X                 ;$01A14B |
CODE_01A14D:
    LDA.b #$80                              ;$01A14D |
    JMP draw_16x16_sprite_019F09            ;$01A14F |

stun_mecha_koopa_01A152:
    LDA.b Layer1XPos_1A                     ;$01A152 |
    PHA                                     ;$01A154 |
    LDA.w SpriteStun_1540,X                 ;$01A155 |
    CMP.b #$30                              ;$01A158 |
    BCS CODE_01A162                         ;$01A15A |
    AND.b #$01                              ;$01A15C |
    EOR.b Layer1XPos_1A                     ;$01A15E |
    STA.b Layer1XPos_1A                     ;$01A160 |
CODE_01A162:
    JSL CODE_03B307                         ;$01A162 |
    PLA                                     ;$01A166 |
    STA.b Layer1XPos_1A                     ;$01A167 |
CODE_01A169:
    LDA.w SpriteStatus_14C8,X               ;$01A169 |
    CMP.b #!StatusCarried_0B                ;$01A16C |
    BNE return_01A177                       ;$01A16E |\ return if not normal status
    LDA.b PlayerDir_76                      ;$01A170 ||
    EOR.b #$01                              ;$01A172 ||
    STA.w SpriteDir_157C,X                  ;$01A174 |/
return_01A177:
    RTS                                     ;$01A177 |

stun_fish_01A178:
    JSR set_animation_frame_018E5F          ;$01A178 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01A17B |
    ORA.b #$80                              ;$01A17E |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01A180 |
    JSR draw_16x16_sprite_019F0D            ;$01A183 |
    RTS                                     ;$01A186 |

; Routine to handle graphics for stunned sprites, as well as basic routines for some sprites
specific_carryable_sprite_01A187:
    LDA.w dpmksPiS_167A,X                   ;$01A187 |
    AND.b #$08                              ;$01A18A |
    BEQ .other_sprites_01A1D0               ;$01A18C |
    LDA.b SpriteNumber_9E,X                 ;$01A18E |
    CMP.b #!MechaKoopa_A2                   ;$01A190 |
    BEQ stun_mecha_koopa_01A152             ;$01A192 |
    CMP.b #!FishH_15                        ;$01A194 |
    BEQ stun_fish_01A178                    ;$01A196 |
    CMP.b #!FishV_16                        ;$01A198 |
    BEQ stun_fish_01A178                    ;$01A19A |
    CMP.b #!Goomba_0F                       ;$01A19C |
    BEQ stun_goomba_01A12F                  ;$01A19E |
    CMP.b #!Throwblock_53                   ;$01A1A0 |
    BEQ stun_throw_block_01A1D4             ;$01A1A2 |
    CMP.b #!YoshiEgg_2C                     ;$01A1A4 |
    BEQ stun_yoshi_egg_01A1E8               ;$01A1A6 |
    CMP.b #!Key_80                          ;$01A1A8 |
    BEQ stun_key_01A1F3                     ;$01A1AA |
    CMP.b #!PBalloon_7D                     ;$01A1AC | do nothing for P Balloon
    BEQ .return_01A1D3                      ;$01A1AE |
    CMP.b #!PSwitch_3E                      ;$01A1B0 |
    BEQ stun_pow_01A1FD                     ;$01A1B2 |
    CMP.b #!Springboard_2F                  ;$01A1B4 |
    BEQ stun_spring_board_01A229            ;$01A1B6 |
    CMP.b #!BobOmb_0D                       ;$01A1B8 |
    BEQ stun_bomb_01A1EC                    ;$01A1BA |
    CMP.b #!BabyYoshi_2D                    ;$01A1BC |
    BEQ stun_baby_yoshi_01A22C              ;$01A1BE |
    CMP.b #!Unused_85                       ;$01A1C0 |
    BNE .other_sprites_01A1D0               ;$01A1C2 |
    JSR draw_16x16_sprite_019F0D            ;$01A1C4 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01A1C7 |
    LDA.b #$47                              ;$01A1CA |
    STA.w $0302,Y                           ;$01A1CC |
    RTS                                     ;$01A1CF |

.other_sprites_01A1D0:
    JSR carryable_shell_019806              ;$01A1D0 |
.return_01A1D3:
    RTS                                     ;$01A1D3 |

stun_throw_block_01A1D4:
    LDA.w SpriteStun_1540,X                 ;$01A1D4 |
    CMP.b #$40                              ;$01A1D7 |
    BCS CODE_01A1DE                         ;$01A1D9 |
    LSR                                     ;$01A1DB |
    BCS stun_yoshi_egg_01A1E8               ;$01A1DC |
CODE_01A1DE:
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01A1DE |
    INC A                                   ;$01A1E1 |
    INC A                                   ;$01A1E2 |
    AND.b #$0F                              ;$01A1E3 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01A1E5 |
stun_yoshi_egg_01A1E8:
    JSR draw_16x16_sprite_019F0D            ;$01A1E8 |
    RTS                                     ;$01A1EB |

stun_bomb_01A1EC:
    JSR draw_16x16_sprite_019F0D            ;$01A1EC |
    LDA.b #$CA                              ;$01A1EF |
    BRA CODE_01A222                         ;$01A1F1 |

stun_key_01A1F3:
    JSR CODE_01A169                         ;$01A1F3 |
    JSR draw_16x16_sprite_019F0D            ;$01A1F6 |
    LDA.b #$EC                              ;$01A1F9 |
    BRA CODE_01A222                         ;$01A1FB |

stun_pow_01A1FD:
    LDY.w Sprite_163E,X                     ;$01A1FD |
    BEQ .CODE_01A218                        ;$01A200 |
    CPY.b #$01                              ;$01A202 |
    BNE .CODE_01A209                        ;$01A204 |
    JMP spin_kill_sprite_019ACB             ;$01A206 |

.CODE_01A209:
    JSR smushed_gfx_rt_01E700               ;$01A209 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01A20C |
    LDA.w $0303,Y                           ;$01A20F |
    AND.b #$FE                              ;$01A212 |
    STA.w $0303,Y                           ;$01A214 |
    RTS                                     ;$01A217 |

.CODE_01A218:
    LDA.b #$01                              ;$01A218 |
    STA.w SpriteDir_157C,X                  ;$01A21A |
    JSR draw_16x16_sprite_019F0D            ;$01A21D |
    LDA.b #$42                              ;$01A220 |
CODE_01A222:
    LDY.w SpriteOAMIndex_15EA,X             ;$01A222 |
    STA.w $0302,Y                           ;$01A225 |
    RTS                                     ;$01A228 |

stun_spring_board_01A229:
    JMP draw_springboard_01E6F0             ;$01A229 |

stun_baby_yoshi_01A22C:
    LDA.b SpriteLock_9D                     ;$01A22C |
    BNE .CODE_01A27B                        ;$01A22E |
    LDA.b SpriteXPosLow_E4,X                ;$01A230 |
    CLC                                     ;$01A232 |
    ADC.b #$08                              ;$01A233 |
    STA $00                                 ;$01A235 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01A237 |
    ADC.b #$00                              ;$01A23A |
    STA $08                                 ;$01A23C |
    LDA.b SpriteYPosLow_D8,X                ;$01A23E |
    CLC                                     ;$01A240 |
    ADC.b #$08                              ;$01A241 |
    STA $01                                 ;$01A243 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01A245 |
    ADC.b #$00                              ;$01A248 |
    STA $09                                 ;$01A24A |
    JSL try_lick_berry_02B9FA               ;$01A24C |
    JSL baby_yoshi_try_eat_sprites_02EA4E   ;$01A250 |
    LDA.w Sprite_163E,X                     ;$01A254 |
    BNE .CODE_01A27E                        ;$01A257 |
    DEC A                                   ;$01A259 |
    STA.w Sprite_160E,X                     ;$01A25A |
    LDA.w SpriteStatus_14C8,X               ;$01A25D |
    CMP.b #!StatusCarryable_09              ;$01A260 |
    BNE +                                   ;$01A262 |
    JSR is_on_ground_01800E                 ;$01A264 |
    BEQ +                                   ;$01A267 |
    LDA.b #$F0                              ;$01A269 |
    STA.b SpriteYSpeed_AA,X                 ;$01A26B |
+   LDY.b #$00                              ;$01A26D |
    LDA.b Frame_14                          ;$01A26F |
    AND.b #$18                              ;$01A271 |
    BNE +                                   ;$01A273 |
    LDY.b #$03                              ;$01A275 |
+   TYA                                     ;$01A277 |
    STA.w SpriteAnimation_1602,X            ;$01A278 |
.CODE_01A27B:
    JMP CODE_01A34F                         ;$01A27B |

.CODE_01A27E:
    STZ.w SpriteOAMIndex_15EA,X             ;$01A27E |
    CMP.b #$20                              ;$01A281 |
    BEQ .CODE_01A288                        ;$01A283 |
    JMP CODE_01A30A                         ;$01A285 |

.CODE_01A288:
    LDY.w Sprite_160E,X                     ;$01A288 |
    LDA.b #!StatusEmpty_00                  ;$01A28B |
    STA.w SpriteStatus_14C8,Y               ;$01A28D |
    LDA.b #!SFXYoshiGulp_06                 ;$01A290 |
    STA.w SPCIO0_1DF9                       ;$01A292 |
    LDA.w Sprite_160E,Y                     ;$01A295 |
    BNE CODE_01A2F4                         ;$01A298 |
    LDA.w SpriteNumber_9E,Y                 ;$01A29A |
    CMP.b #!ChangingItem_81                 ;$01A29D |
    BNE +                                   ;$01A29F |
    LDA.b Frame_14                          ;$01A2A1 |
    LSR                                     ;$01A2A3 |
    LSR                                     ;$01A2A4 |
    LSR                                     ;$01A2A5 |
    LSR                                     ;$01A2A6 |
    AND.b #$03                              ;$01A2A7 |
    TAY                                     ;$01A2A9 |
    LDA.w changing_item_sprite_01C313,Y     ;$01A2AA |
+   CMP.b #!Mushroom_74                     ;$01A2AD |
    BCC CODE_01A2F4                         ;$01A2AF |\
    CMP.b #!1Up_78                          ;$01A2B1 ||
    BCS CODE_01A2F4                         ;$01A2B3 |/
transform_into_yoshi_01A2B5:
    STZ.w YoshiSwallowTimer_18AC            ;$01A2B5 |
    STZ.w YoshiHasWings_141E                ;$01A2B8 |
    LDA.b #!Yoshi_35                        ;$01A2BB |
    STA.w SpriteNumber_9E,X                 ;$01A2BD |
    LDA.b #!StatusNormal_08                 ;$01A2C0 |
    STA.w SpriteStatus_14C8,X               ;$01A2C2 |
    LDA.b #!SFXMountYoshi_1F                ;$01A2C5 |
    STA.w SPCIO3_1DFC                       ;$01A2C7 |
    LDA.b SpriteYPosLow_D8,X                ;$01A2CA |
    SBC.b #$10                              ;$01A2CC |
    STA.b SpriteYPosLow_D8,X                ;$01A2CE |
    LDA.w SpriteYPosHigh_14D4,X             ;$01A2D0 |
    SBC.b #$00                              ;$01A2D3 |
    STA.w SpriteYPosHigh_14D4,X             ;$01A2D5 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01A2D8 |
    PHA                                     ;$01A2DB |
    JSL init_sprite_tables_07F7D2           ;$01A2DC |
    PLA                                     ;$01A2E0 |
    AND.b #$FE                              ;$01A2E1 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01A2E3 |
    LDA.b #$0C                              ;$01A2E6 |
    STA.w SpriteAnimation_1602,X            ;$01A2E8 |
    DEC.w Sprite_160E,X                     ;$01A2EB |
    LDA.b #$40                              ;$01A2EE |
    STA.w YoshiGrowingTimer_18E8            ;$01A2F0 |
    RTS                                     ;$01A2F3 |

CODE_01A2F4:
    INC.w SpriteAnimationTimer_1570,X       ;$01A2F4 |
    LDA.w SpriteAnimationTimer_1570,X       ;$01A2F7 |
    CMP.b #$05                              ;$01A2FA |
    BNE +                                   ;$01A2FC |\
    BRA transform_into_yoshi_01A2B5         ;$01A2FE |/

+   JSL collect_1_coin_05B34A               ;$01A300 |
    LDA.b #$01                              ;$01A304 |
    JSL give_points_02ACE5                  ;$01A306 |
CODE_01A30A:
    LDA.w Sprite_163E,X                     ;$01A30A |
    LSR                                     ;$01A30D |
    LSR                                     ;$01A30E |
    LSR                                     ;$01A30F |
    TAY                                     ;$01A310 |
    LDA.w DATA_01A35A,Y                     ;$01A311 |
    STA.w SpriteAnimation_1602,X            ;$01A314 |
    STZ $01                                 ;$01A317 |
    LDA.w Sprite_163E,X                     ;$01A319 |
    CMP.b #$20                              ;$01A31C |
    BCC CODE_01A34F                         ;$01A31E |
    SBC.b #$10                              ;$01A320 |
    LSR                                     ;$01A322 |
    LSR                                     ;$01A323 |
    LDY.w SpriteDir_157C,X                  ;$01A324 |
    BEQ +                                   ;$01A327 |
    EOR.b #$FF                              ;$01A329 |
    INC A                                   ;$01A32B |
    DEC $01                                 ;$01A32C |
+   LDY.w Sprite_160E,X                     ;$01A32E |
    CLC                                     ;$01A331 |
    ADC.b SpriteXPosLow_E4,X                ;$01A332 |
    STA.w SpriteXPosLow_E4,Y                ;$01A334 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01A337 |
    ADC $01                                 ;$01A33A |
    STA.w SpriteXPosHigh_14E0,Y             ;$01A33C |
    LDA.b SpriteYPosLow_D8,X                ;$01A33F |
    SEC                                     ;$01A341 |
    SBC.b #$02                              ;$01A342 |
    STA.w SpriteYPosLow_D8,Y                ;$01A344 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01A347 |
    SBC.b #$00                              ;$01A34A |
    STA.w SpriteYPosHigh_14D4,Y             ;$01A34C |
CODE_01A34F:
    JSR CODE_01A169                         ;$01A34F |
    JSR draw_16x16_sprite_019F0D            ;$01A352 |
    JSL setup_baby_yoshi_DMA_upload_02EA25  ;$01A355 |
    RTS                                     ;$01A359 |

DATA_01A35A:
    db $00,$03,$02,$02,$01,$01,$01

DATA_01A361:
    db $10,$20

DATA_01A363:
    db $01,$02

; sets offscreen flags and more than 4 tiles horizontally offscreen flag
; Returns:
;  $00: sprite X position relative to Layer 1
;  $01: sprite Y position relative to Layer 1
get_draw_info_bnk1_01A365:
    STZ.w SpriteOffscreenVert_186C,X        ;$01A365 |
    STZ.w SpriteOffscreenX_15A0,X           ;$01A368 | reset offscreen flags
    LDA.b SpriteXPosLow_E4,X                ;$01A36B |
    CMP.b Layer1XPos_1A                     ;$01A36D |
    LDA.w SpriteXPosHigh_14E0,X             ;$01A36F |
    SBC.b Layer1XPos_1A+1                   ;$01A372 |
    BEQ +                                   ;$01A374 |
    INC.w SpriteOffscreenX_15A0,X           ;$01A376 |
+   LDA.w SpriteXPosHigh_14E0,X             ;$01A379 |
    XBA                                     ;$01A37C |
    LDA.b SpriteXPosLow_E4,X                ;$01A37D |
    REP #$20                                ;$01A37F | A->16
    SEC                                     ;$01A381 |
    SBC.b Layer1XPos_1A                     ;$01A382 |
    CLC                                     ;$01A384 |
    ADC.w #$0040                            ;$01A385 |
    CMP.w #$0180                            ;$01A388 |
    SEP #$20                                ;$01A38B | A->8
    ROL                                     ;$01A38D |
    AND.b #$01                              ;$01A38E |
    STA.w SpriteWayOffscreenX_15C4,X        ;$01A390 |
    BNE .CODE_01A3CB                        ;$01A393 |
    LDY.b #$00                              ;$01A395 | loop controller (0 or 1)
    LDA.w SpriteStatus_14C8,X               ;$01A397 |
    CMP.b #!StatusCarryable_09              ;$01A39A |
    BEQ .loop_01A3A6                        ;$01A39C |
    LDA.w wcdj5sDp_190F,X                   ;$01A39E |
    AND.b #$20                              ;$01A3A1 |
    BEQ .loop_01A3A6                        ;$01A3A3 |
    INY                                     ;$01A3A5 | loop once if not carriable and not death frame 2 tiles high
.loop_01A3A6:
    LDA.b SpriteYPosLow_D8,X                ;$01A3A6 |
    CLC                                     ;$01A3A8 |
    ADC.w DATA_01A361,Y                     ;$01A3A9 |
    PHP                                     ;$01A3AC |
    CMP.b Layer1YPos_1C                     ;$01A3AD |
    ROL $00                                 ;$01A3AF |
    PLP                                     ;$01A3B1 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01A3B2 |
    ADC.b #$00                              ;$01A3B5 |
    LSR $00                                 ;$01A3B7 |
    SBC.b Layer1YPos_1C+1                   ;$01A3B9 |
    BEQ +                                   ;$01A3BB |\
    LDA.w SpriteOffscreenVert_186C,X        ;$01A3BD ||
    ORA.w DATA_01A363,Y                     ;$01A3C0 || set vertical offscreen flag
    STA.w SpriteOffscreenVert_186C,X        ;$01A3C3 |/
+   DEY                                     ;$01A3C7 |
    BPL .loop_01A3A6                        ;$01A3C7 |
    BRA .CODE_01A3CD                        ;$01A3C9 |

.CODE_01A3CB:
    PLA
    PLA                                     ;$01A3CC |
.CODE_01A3CD:
    LDY.w SpriteOAMIndex_15EA,X             ;$01A3CD |
    LDA.b SpriteXPosLow_E4,X                ;$01A3D0 |
    SEC                                     ;$01A3D2 |
    SBC.b Layer1XPos_1A                     ;$01A3D3 |
    STA $00                                 ;$01A3D5 |
    LDA.b SpriteYPosLow_D8,X                ;$01A3D7 |
    SEC                                     ;$01A3D9 |
    SBC.b Layer1YPos_1C                     ;$01A3DA |
    STA $01                                 ;$01A3DC |
    RTS                                     ;$01A3DE |

; Just writes some OAM tables
draw_tiles_if_onscreen_01A3DF:
    LDA.w SpriteOffscreenVert_186C,X        ;$01A3DF |\
    BEQ return_01A40A                       ;$01A3E2 |/ if vertically offscreen, return
    PHX                                     ;$01A3E4 |
    LSR                                     ;$01A3E5 |
    BCC +                                   ;$01A3E6 |\
    PHA                                     ;$01A3E8 ||
    LDA.b #$01                              ;$01A3E9 ||
    STA.w OAMTileSize_0420+$40,Y            ;$01A3EB || $0460,Y
    TYA                                     ;$01A3EE ||
    ASL                                     ;$01A3EF ||
    ASL                                     ;$01A3F0 ||
    TAX                                     ;$01A3F1 ||
    LDA.b #$80                              ;$01A3F2 ||
    STA.w $0300,X                           ;$01A3F4 ||
    PLA                                     ;$01A3F7 |/
+   LSR                                     ;$01A3F8 |
    BCC +                                   ;$01A3F9 |\
    LDA.b #$01                              ;$01A3FB ||
    STA.w OAMTileSize_0420+$41,Y            ;$01A3FD || $0461,Y
    TYA                                     ;$01A400 ||
    ASL                                     ;$01A401 ||
    ASL                                     ;$01A402 ||
    TAX                                     ;$01A403 ||
    LDA.b #$80                              ;$01A404 ||
    STA.w $0304,X                           ;$01A406 |/
+   PLX                                     ;$01A409 |
return_01A40A:
    RTS                                     ;$01A40A |

DATA_01A40B:
    db $02,$0A

subsprite_sprite_interact_01A40D:
    TXA                                     ;$01A40D |
    BEQ return_01A40A                       ;$01A40E |
    TAY                                     ;$01A410 |
    EOR.b Frame_13                          ;$01A411 |
    LSR                                     ;$01A413 |
    BCC return_01A40A                       ;$01A414 |
    DEX                                     ;$01A416 | Y: original sprite slot, X: 2nd sprite slot, lower
.loop_01A417:
    LDA.w SpriteStatus_14C8,X               ;$01A417 |
    CMP.b #!StatusNormal_08                 ;$01A41A |
    BCS +                                   ;$01A41C |
    JMP .continue_01A4B0                    ;$01A41E |

+   LDA.w dnctswye_1686,X                   ;$01A421 |
    ORA.w dnctswye_1686,Y                   ;$01A424 |
    AND.b #$08                              ;$01A427 |
    ORA.w SpriteSprContact_1564,X           ;$01A429 |
    ORA.w SpriteSprContact_1564,Y           ;$01A42C |
    ORA.w SpriteOnTongue_15D0,X             ;$01A42F |
    ORA.w SpriteBehindScene_1632,X          ;$01A432 |
    EOR.w SpriteBehindScene_1632,Y          ;$01A435 |
    BNE .continue_01A4B0                    ;$01A438 |
    STX.w SpriteInterIndex_1695             ;$01A43A |
    LDA.b SpriteXPosLow_E4,X                ;$01A43D |
    STA $00                                 ;$01A43F |
    LDA.w SpriteXPosHigh_14E0,X             ;$01A441 |
    STA $01                                 ;$01A444 |
    LDA.w SpriteXPosLow_E4,Y                ;$01A446 |
    STA $02                                 ;$01A449 |
    LDA.w SpriteXPosHigh_14E0,Y             ;$01A44B |
    STA $03                                 ;$01A44E |
    REP #$20                                ;$01A450 | A->16
    LDA $00                                 ;$01A452 |
    SEC                                     ;$01A454 |
    SBC $02                                 ;$01A455 |
    CLC                                     ;$01A457 |
    ADC.w #$0010                            ;$01A458 |
    CMP.w #$0020                            ;$01A45B |
    SEP #$20                                ;$01A45E | A->8
    BCS .continue_01A4B0                    ;$01A460 |
    LDY.b #$00                              ;$01A462 |
    LDA.w dscccccc_1662,X                   ;$01A464 |
    AND.b #$0F                              ;$01A467 |
    BEQ +                                   ;$01A469 |
    INY                                     ;$01A46B |
+   LDA.b SpriteYPosLow_D8,X                ;$01A46C |
    CLC                                     ;$01A46E |
    ADC.w DATA_01A40B,Y                     ;$01A46F |
    STA $00                                 ;$01A472 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01A474 |
    ADC.b #$00                              ;$01A477 |
    STA $01                                 ;$01A479 |
    LDY.w CurrentSprite_15E9                ;$01A47B |
    LDX.b #$00                              ;$01A47E |
    LDA.w dscccccc_1662,Y                   ;$01A480 |
    AND.b #$0F                              ;$01A483 |
    BEQ +                                   ;$01A485 |
    INX                                     ;$01A487 |
+   LDA.w SpriteYPosLow_D8,Y                ;$01A488 |
    CLC                                     ;$01A48B |
    ADC.w DATA_01A40B,X                     ;$01A48C |
    STA $02                                 ;$01A48F |
    LDA.w SpriteYPosHigh_14D4,Y             ;$01A491 |
    ADC.b #$00                              ;$01A494 |
    STA $03                                 ;$01A496 |
    LDX.w SpriteInterIndex_1695             ;$01A498 |
    REP #$20                                ;$01A49B | A->16
    LDA $00                                 ;$01A49D |
    SEC                                     ;$01A49F |
    SBC $02                                 ;$01A4A0 |
    CLC                                     ;$01A4A2 |
    ADC.w #$000C                            ;$01A4A3 |
    CMP.w #$0018                            ;$01A4A6 |
    SEP #$20                                ;$01A4A9 | A->8
    BCS .continue_01A4B0                    ;$01A4AB |
    JSR sprites_are_colliding_01A4BA        ;$01A4AD |
.continue_01A4B0:
    DEX                                     ;$01A4B0 |
    BMI .CODE_01A4B6                        ;$01A4B1 |
    JMP .loop_01A417                        ;$01A4B3 |

.CODE_01A4B6:
    LDX.w CurrentSprite_15E9                ;$01A4B6 |
    RTS                                     ;$01A4B9 |

; Sprites are touching; the below blocks use a series of branches to determine code to run
sprites_are_colliding_01A4BA:
    LDA.w SpriteStatus_14C8,Y               ;$01A4BA |
    CMP.b #!StatusNormal_08                 ;$01A4BD |
    BEQ .normal_01A4CE                      ;$01A4BF |
    CMP.b #!StatusCarryable_09              ;$01A4C1 |
    BEQ .carryable_01A4E2                   ;$01A4C3 |
    CMP.b #!StatusKicked_0A                 ;$01A4C5 |
    BEQ .kicked_01A506                      ;$01A4C7 |
    CMP.b #!StatusCarried_0B                ;$01A4C9 |
    BEQ .carried_01A51A                     ;$01A4CB |
    RTS                                     ;$01A4CD |

.normal_01A4CE: ; Sprite A is in normal status (08)
    LDA.w SpriteStatus_14C8,X               ;$01A4CE |
    CMP.b #!StatusNormal_08                 ;$01A4D1 |
    BEQ .normal_normal_01A53D               ;$01A4D3 |
    CMP.b #!StatusCarryable_09              ;$01A4D5 |
    BEQ .normal_carryable_01A540            ;$01A4D7 |
    CMP.b #!StatusKicked_0A                 ;$01A4D9 |
    BEQ .normal_kicked_01A537               ;$01A4DB |
    CMP.b #!StatusCarried_0B                ;$01A4DD |
    BEQ .vs_carried_01A534                  ;$01A4DF |
    RTS                                     ;$01A4E1 |

.carryable_01A4E2: ; Sprite A is in carryable status (09)
    LDA.w SpriteBlocked_1588,Y              ;$01A4E2 |
    AND.b #$04                              ;$01A4E5 |
    BNE .resting_01A4F2                     ;$01A4E7 |
    LDA.w SpriteNumber_9E,Y                 ;$01A4E9 |
    CMP.b #!Goomba_0F                       ;$01A4EC |
    BEQ .vs_carried_01A534                  ;$01A4EE |
    BRA .kicked_01A506                      ;$01A4F0 |

.resting_01A4F2: ; Sprite A is carryable and on the ground
    LDA.w SpriteStatus_14C8,X               ;$01A4F2 |
    CMP.b #!StatusNormal_08                 ;$01A4F5 |
    BEQ .normal_carryable_01A540            ;$01A4F7 |
    CMP.b #!StatusCarryable_09              ;$01A4F9 |
    BEQ .resting_carryable                  ;$01A4FB |
    CMP.b #!StatusKicked_0A                 ;$01A4FD |
    BEQ .resting_kicked                     ;$01A4FF |
    CMP.b #!StatusCarried_0B                ;$01A501 |
    BEQ .vs_carried_01A534                  ;$01A503 |
    RTS                                     ;$01A505 |

.kicked_01A506: ; Sprite A is in thrown status (0A), or carryable and in the air (and not a Goomba)
    LDA.w SpriteStatus_14C8,X               ;$01A506 |
    CMP.b #!StatusNormal_08                 ;$01A509 |
    BEQ .kicked_normal_01A52E               ;$01A50B |
    CMP.b #!StatusCarryable_09              ;$01A50D |
    BEQ .kicked_carryable_01A531            ;$01A50F |
    CMP.b #!StatusKicked_0A                 ;$01A511 |
    BEQ .vs_carried_01A534                  ;$01A513 |
    CMP.b #!StatusCarried_0B                ;$01A515 |
    BEQ .vs_carried_01A534                  ;$01A517 |
    RTS                                     ;$01A519 |

.carried_01A51A: ; Sprite A is in carried status (0B)
    LDA.w SpriteStatus_14C8,X               ;$01A51A |
    CMP.b #!StatusNormal_08                 ;$01A51D |
    BEQ .vs_carried_01A534                  ;$01A51F |
    CMP.b #!StatusCarryable_09              ;$01A521 |
    BEQ .vs_carried_01A534                  ;$01A523 |
    CMP.b #!StatusKicked_0A                 ;$01A525 |
    BEQ .vs_carried_01A534                  ;$01A527 |
    CMP.b #!StatusCarried_0B                ;$01A529 |
    BEQ .vs_carried_01A534                  ;$01A52B |
    RTS                                     ;$01A52D |

.kicked_normal_01A52E:
    JMP CODE_01A625                         ;$01A52E |

.kicked_carryable_01A531:
    JMP CODE_01A642                         ;$01A531 |

.vs_carried_01A534:
    JMP sprite_vs_carried_01A685            ;$01A534 |

.normal_kicked_01A537:
    JMP .CODE_01A5C4                        ;$01A537 |

.resting_kicked:
    JMP .CODE_01A5C4                        ;$01A53A |

.normal_normal_01A53D:
    JMP .try_turn_sprites_around_01A56D     ;$01A53D |

.normal_carryable_01A540:
    JSR try_hop_kick_sprite_01A6D9          ;$01A540 |
    PHX                                     ;$01A543 |
    PHY                                     ;$01A544 |
    TYA                                     ;$01A545 |
    TXY                                     ;$01A546 |
    TAX                                     ;$01A547 |
    JSR try_hop_kick_sprite_01A6D9          ;$01A548 | invert order of sprites
    PLY                                     ;$01A54B |
    PLX                                     ;$01A54C |
    LDA.w SpriteLava_1558,X                 ;$01A54D | return if either sprite is hopping/being jumped
    ORA.w SpriteLava_1558,Y                 ;$01A550 |
    BNE .return_01A5C3                      ;$01A553 |
.resting_carryable:
    LDA.w SpriteStatus_14C8,X               ;$01A555 |
    CMP.b #!StatusCarryable_09              ;$01A558 |
    BNE .try_turn_sprites_around_01A56D     ;$01A55A |
    JSR is_on_ground_01800E                 ;$01A55C |
    BNE .try_turn_sprites_around_01A56D     ;$01A55F |
    LDA.b SpriteNumber_9E,X                 ;$01A561 |
    CMP.b #!Goomba_0F                       ;$01A563 |
    BNE +                                   ;$01A565 |
    JMP sprite_vs_carried_01A685            ;$01A567 |

+   JMP .CODE_01A5C4                        ;$01A56A |

.try_turn_sprites_around_01A56D:
    LDA.b SpriteXPosLow_E4,X                ;$01A56D |
    SEC                                     ;$01A56F |
    SBC.w SpriteXPosLow_E4,Y                ;$01A570 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01A573 |
    SBC.w SpriteXPosHigh_14E0,Y             ;$01A576 |
    ROL                                     ;$01A579 |
    AND.b #$01                              ;$01A57A |
    STA $00                                 ;$01A57C |
    LDA.w dnctswye_1686,Y                   ;$01A57E |
    AND.b #$10                              ;$01A581 | if 2nd sprite has tweaker Change direction if touched
    BNE +                                   ;$01A583 |\
    LDY.w CurrentSprite_15E9                ;$01A585 || turn 2nd sprite around
    LDA.w SpriteDir_157C,Y                  ;$01A588 ||
    PHA                                     ;$01A58B ||
    LDA $00                                 ;$01A58C ||
    STA.w SpriteDir_157C,Y                  ;$01A58E ||
    PLA                                     ;$01A591 ||
    CMP.w SpriteDir_157C,Y                  ;$01A592 ||
    BEQ +                                   ;$01A595 ||
    LDA.w SpriteTurnTimer_15AC,Y            ;$01A597 ||
    BNE +                                   ;$01A59A ||
    LDA.b #$08                              ;$01A59C ||
    STA.w SpriteTurnTimer_15AC,Y            ;$01A59E |/
+   LDA.w dnctswye_1686,X                   ;$01A5A1 |
    AND.b #$10                              ;$01A5A4 | if 1st sprite has tweaker Change direction if touched
    BNE .return_01A5C3                      ;$01A5A6 |\
    LDA.w SpriteDir_157C,X                  ;$01A5A8 || turn 1st sprite around
    PHA                                     ;$01A5AB ||
    LDA $00                                 ;$01A5AC ||
    EOR.b #$01                              ;$01A5AE ||
    STA.w SpriteDir_157C,X                  ;$01A5B0 ||
    PLA                                     ;$01A5B3 ||
    CMP.w SpriteDir_157C,X                  ;$01A5B4 ||
    BEQ .return_01A5C3                      ;$01A5B7 ||
    LDA.w SpriteTurnTimer_15AC,X            ;$01A5B9 ||
    BNE .return_01A5C3                      ;$01A5BC ||
    LDA.b #$08                              ;$01A5BE ||
    STA.w SpriteTurnTimer_15AC,X            ;$01A5C0 |/
.return_01A5C3:
    RTS                                     ;$01A5C3 |

.CODE_01A5C4:
    LDA.w SpriteNumber_9E,Y                 ;$01A5C4 |
    SEC                                     ;$01A5C7 |
    SBC.b #!FlyingBlockL_83                 ;$01A5C8 |
    CMP.b #$02                              ;$01A5CA |
    BCS CODE_01A5DA                         ;$01A5CC |\
    JSR flip_sprite_dir_019098              ;$01A5CE || If 1st sprite is a flying ? block, set misc RAM to mark as hit and clear sprite B's Y speed.
    STZ.b SpriteYSpeed_AA,X                 ;$01A5D1 |/
CODE_01A5D3:
    PHX
    TYX                                     ;$01A5D4 |
    JSR hit_flying_block_01B4E2             ;$01A5D5 |
    PLX                                     ;$01A5D8 |
    RTS                                     ;$01A5D9 |

CODE_01A5DA:
    LDX.w CurrentSprite_15E9                ;$01A5DA |
    LDY.w SpriteInterIndex_1695             ;$01A5DD |
    JSR CODE_01A77C                         ;$01A5E0 |
    LDA.b #!StatusFall_02                   ;$01A5E3 |
    STA.w SpriteStatus_14C8,Y               ;$01A5E5 |
    PHX                                     ;$01A5E8 |
    TYX                                     ;$01A5E9 |
    JSL try_create_contact_smoke_01AB72     ;$01A5EA |
    PLX                                     ;$01A5EE |
    LDA.b SpriteXSpeed_B6,X                 ;$01A5EF |
    ASL                                     ;$01A5F1 |
    LDA.b #$10                              ;$01A5F2 |
    BCC .CODE_01A5F8                        ;$01A5F4 |
    LDA.b #$F0                              ;$01A5F6 |
.CODE_01A5F8
    STA.w SpriteXSpeed_B6,Y                 ;$01A5F8 |
    LDA.b #$D0                              ;$01A5FB |
    STA.w SpriteYSpeed_AA,Y                 ;$01A5FD |
    PHY                                     ;$01A600 |
    INC.w SpriteKill_1626,X                 ;$01A601 |
    LDY.w SpriteKill_1626,X                 ;$01A604 |
    CPY.b #$08                              ;$01A607 |
    BCS .CODE_01A611                        ;$01A609 |
    LDA.w kill_count_sfx_01A61E-1,Y         ;$01A60B |
    STA.w SPCIO0_1DF9                       ;$01A60E |
.CODE_01A611
    TYA                                     ;$01A611 |
    CMP.b #$08                              ;$01A612 |
    BCC .CODE_01A618                        ;$01A614 |
    LDA.b #$08                              ;$01A616 |
.CODE_01A618
    PLY
    JSL give_points_param_02ACE1            ;$01A619 |
    RTS                                     ;$01A61D |

kill_count_sfx_01A61E:
    db !SFXEnemyStomp1_13
    db !SFXEnemyStomp2_14
    db !SFXEnemyStomp3_15
    db !SFXEnemyStomp4_16
    db !SFXEnemyStomp5_17
    db !SFXEnemyStomp6_18
    db !SFXEnemyStomp7_19

CODE_01A625:
    LDA.b SpriteNumber_9E,X                 ;$01A625 |
    SEC                                     ;$01A627 |
    SBC.b #!FlyingBlockL_83                 ;$01A628 |
    CMP.b #$02                              ;$01A62A |
    BCS CODE_01A63D                         ;$01A62C |\
    PHX                                     ;$01A62E || hit Flying Block
    TYX                                     ;$01A62F ||
    JSR flip_sprite_dir_019098              ;$01A630 ||
    PLX                                     ;$01A633 ||
    LDA.b #$00                              ;$01A634 ||
    STA.w SpriteYSpeed_AA,Y                 ;$01A636 ||
    JSR hit_flying_block_01B4E2             ;$01A639 ||
    RTS                                     ;$01A63C |/

CODE_01A63D:
    JSR CODE_01A77C                         ;$01A63D |
    BRA CODE_01A64A                         ;$01A640 |

CODE_01A642:
    JSR is_on_ground_01800E                 ;$01A642 |
    BNE CODE_01A64A                         ;$01A645 |
    JMP sprite_vs_carried_01A685            ;$01A647 |

CODE_01A64A:
    PHX
    LDA.w SpriteKill_1626,Y                 ;$01A64B |
    INC A                                   ;$01A64E |
    STA.w SpriteKill_1626,Y                 ;$01A64F |
    LDX.w SpriteKill_1626,Y                 ;$01A652 |
    CPX.b #$08                              ;$01A655 |
    BCS CODE_01A65F                         ;$01A657 |
    LDA.w kill_count_sfx_01A61E-1,X         ;$01A659 |
    STA.w SPCIO0_1DF9                       ;$01A65C |
CODE_01A65F:
    TXA                                     ;$01A65F |
    CMP.b #$08                              ;$01A660 |
    BCC CODE_01A666                         ;$01A662 |
    LDA.b #$08                              ;$01A664 |
CODE_01A666:
    PLX
    JSL give_points_02ACE5                  ;$01A667 |
    LDA.b #!StatusFall_02                   ;$01A66B |
    STA.w SpriteStatus_14C8,X               ;$01A66D |
    JSL try_create_contact_smoke_01AB72     ;$01A670 |
    LDA.w SpriteXSpeed_B6,Y                 ;$01A674 |
    ASL                                     ;$01A677 |
    LDA.b #$10                              ;$01A678 |
    BCC CODE_01A67E                         ;$01A67A |
    LDA.b #$F0                              ;$01A67C |
CODE_01A67E:
    STA.b SpriteXSpeed_B6,X                 ;$01A67E |
    LDA.b #$D0                              ;$01A680 |
    STA.b SpriteYSpeed_AA,X                 ;$01A682 |
    RTS                                     ;$01A684 |

sprite_vs_carried_01A685:
    LDA.b SpriteNumber_9E,X                 ;$01A685 |
    CMP.b #!FlyingBlockL_83                 ;$01A687 |
    BEQ .ADDR_01A69A                        ;$01A689 |
    CMP.b #!FlyingBlockLR_84                ;$01A68B |
    BEQ .ADDR_01A69A                        ;$01A68D |
    LDA.b #!StatusFall_02                   ;$01A68F |
    STA.w SpriteStatus_14C8,X               ;$01A691 |
    LDA.b #$D0                              ;$01A694 |
    STA.b SpriteYSpeed_AA,X                 ;$01A696 |
    BRA .CODE_01A69D                        ;$01A698 |

.ADDR_01A69A:
    JSR hit_flying_block_01B4E2             ;$01A69A |
.CODE_01A69D:
    LDA.w SpriteNumber_9E,Y                 ;$01A69D |
    CMP.b #!Key_80                          ;$01A6A0 |
    BEQ .CODE_01A6BB                        ;$01A6A2 |
    CMP.b #!FlyingBlockL_83                 ;$01A6A4 |
    BEQ .ADDR_01A6B8                        ;$01A6A6 |
    CMP.b #!FlyingBlockLR_84                ;$01A6A8 |
    BEQ .ADDR_01A6B8                        ;$01A6AA |
    LDA.b #!StatusFall_02                   ;$01A6AC |
    STA.w SpriteStatus_14C8,Y               ;$01A6AE |
    LDA.b #$D0                              ;$01A6B1 |
    STA.w SpriteYSpeed_AA,Y                 ;$01A6B3 |
    BRA .CODE_01A6BB                        ;$01A6B6 |

.ADDR_01A6B8:
    JSR CODE_01A5D3                         ;$01A6B8 |
.CODE_01A6BB:
    JSL kick_sfx_smoke_effect_01AB6F        ;$01A6BB |
    LDA.b #$04                              ;$01A6BF |
    JSL give_points_02ACE5                  ;$01A6C1 |
    LDA.b SpriteXSpeed_B6,X                 ;$01A6C5 |
    ASL                                     ;$01A6C7 |
    LDA.b #$10                              ;$01A6C8 |
    BCS +                                   ;$01A6CA |
    LDA.b #$F0                              ;$01A6CC |
+   STA.b SpriteXSpeed_B6,X                 ;$01A6CE |
    EOR.b #$FF                              ;$01A6D0 |
    INC A                                   ;$01A6D2 |
    STA.w SpriteXSpeed_B6,Y                 ;$01A6D3 |
    RTS                                     ;$01A6D6 |

kick_x_speeds_01A6D7:
    db $30,$D0

try_hop_kick_sprite_01A6D9:
    STY $00                                 ;$01A6D9 |
    JSR is_on_ground_01800E                 ;$01A6DB |
    BEQ return_01A72D                       ;$01A6DE |
    LDA.w SpriteBlocked_1588,Y              ;$01A6E0 |
    AND.b #$04                              ;$01A6E3 |
    BEQ return_01A72D                       ;$01A6E5 | return if either sprite isn't grounded
    LDA.w sSjJcccc_1656,X                   ;$01A6E7 |
    AND.b #$40                              ;$01A6EA |
    BEQ return_01A72D                       ;$01A6EC | return if 1st sprite does not have the Hop in/kick shells tweaker
    LDA.w SpriteLava_1558,Y                 ;$01A6EE |
    ORA.w SpriteLava_1558,X                 ;$01A6F1 |
    BNE return_01A72D                       ;$01A6F4 | return if either sprite already has a hopping timer set
    STZ $02                                 ;$01A6F6 |\
    LDA.b SpriteXPosLow_E4,X                ;$01A6F8 || Return if the sprites aren't within half a tile of each other
    SEC                                     ;$01A6FA || or if the Koopa is walking away from the shell.
    SBC.w SpriteXPosLow_E4,Y                ;$01A6FB ||
    BMI +                                   ;$01A6FE ||
    INC $02                                 ;$01A700 ||
+   CLC                                     ;$01A702 ||
    ADC.b #$08                              ;$01A703 ||
    CMP.b #$10                              ;$01A705 ||
    BCC return_01A72D                       ;$01A707 ||
    LDA.w SpriteDir_157C,X                  ;$01A709 ||
    CMP $02                                 ;$01A70C |/
    BNE return_01A72D                       ;$01A70E |
    LDA.b SpriteNumber_9E,X                 ;$01A710 |
    CMP.b #!BlueKoopa_02                    ;$01A712 |
    BNE try_hop_into_shell_01A72E           ;$01A714 |\ if a Blue Koopa, start the kicking process:
    LDA.b #$20                              ;$01A716 ||
    STA.w Sprite_163E,X                     ;$01A718 || set timer to kick
    STA.w SpriteLava_1558,X                 ;$01A71B || same timer for jumping into shell
    LDA.b #$23                              ;$01A71E || and extra invincibility
    STA.w SpriteSprContact_1564,X           ;$01A720 ||
    TYA                                     ;$01A723 ||
    STA.w Sprite_160E,X                     ;$01A724 || save slot of sprite being kicked for later
    RTS                                     ;$01A727 |/

play_kick_sfx_01A728:
    LDA.b #!SFXKickShell_03                 ;$01A728 |
    STA.w SPCIO0_1DF9                       ;$01A72A |
return_01A72D:
    RTS                                     ;$01A72D |

try_hop_into_shell_01A72E:
    LDA.w SpriteStun_1540,Y                 ;$01A72E |
    BNE return_01A777                       ;$01A731 |\ Return if 2nd sprite:
    LDA.w SpriteNumber_9E,Y                 ;$01A733 || - has a stun timer
    CMP.b #!Goomba_0F                       ;$01A736 || - is not a Koopa, shell or Bob-Omb
    BCS return_01A777                       ;$01A738 || - is not on the ground
    LDA.w SpriteBlocked_1588,Y              ;$01A73A ||
    AND.b #$04                              ;$01A73D ||
    BEQ return_01A777                       ;$01A73F |/
    LDA.w SpriteYXPPCCCT_15F6,Y             ;$01A741 |
    BPL hop_into_shell_01A75D               ;$01A744 ||\ if 2nd sprite is Y-inverted:
    AND.b #$7F                              ;$01A746 ||| make it right-side up
    STA.w SpriteYXPPCCCT_15F6,Y             ;$01A748 |||
    LDA.b #$E0                              ;$01A74B ||| give it some upward speed
    STA.w SpriteYSpeed_AA,Y                 ;$01A74D ||| and disable sprite contact
    LDA.b #$20                              ;$01A750 ||/
    STA.w SpriteSprContact_1564,Y           ;$01A752 |/
set_kicking_timers_01A755:
    LDA.b #$20                              ;$01A755 |
    STA.b SpritePhase_C2,X                  ;$01A757 | timer for koopa to stop walking, which prevents hopping into shell
    STA.w SpriteLava_1558,X                 ;$01A759 | timer for kicking/hopping/flipping
    RTS                                     ;$01A75C |

hop_into_shell_01A75D:
    LDA.b #$E0                              ;$01A75D |
    STA.b SpriteYSpeed_AA,X                 ;$01A75F |
    LDA.w SpriteInLiquid_164A,X             ;$01A761 |
    CMP.b #$01                              ;$01A764 |
    LDA.b #$18                              ;$01A766 |
    BCC +                                   ;$01A768 |
    LDA.b #$2C                              ;$01A76A |
+   STA.w SpriteLava_1558,X                 ;$01A76C | timer for hopping into shell
    TXA                                     ;$01A76F |
    STA.w Sprite_1594,Y                     ;$01A770 | save slot of koopa jumping into for later
    TYA                                     ;$01A773 |
    STA.w Sprite_1594,X                     ;$01A774 | save slot of shell being jumped to for later
return_01A777:
    RTS                                     ;$01A777 |

DATA_01A778:
    db $10,$F0

DATA_01A77A:
    db $00,$FF

CODE_01A77C:
    LDA.b SpriteNumber_9E,X                 ;$01A77C |
    CMP.b #!BlueKoopa_02                    ;$01A77E |
    BNE CODE_01A7C2                         ;$01A780 |
    LDA.w SpriteMisc_187B,Y                 ;$01A782 |
    BNE CODE_01A7C2                         ;$01A785 |
    LDA.w SpriteDir_157C,X                  ;$01A787 |
    CMP.w SpriteDir_157C,Y                  ;$01A78A |
    BEQ CODE_01A7C2                         ;$01A78D |
    STY $01                                 ;$01A78F |
    LDY.w Sprite_1534,X                     ;$01A791 |
    BNE CODE_01A7C0                         ;$01A794 |
    STZ.w Sprite_1528,X                     ;$01A796 |
    STZ.w Sprite_163E,X                     ;$01A799 |
    TAY                                     ;$01A79C |
    STY $00                                 ;$01A79D |
    LDA.b SpriteXPosLow_E4,X                ;$01A79F |
    CLC                                     ;$01A7A1 |
    ADC.w DATA_01A778,Y                     ;$01A7A2 |
    LDY $01                                 ;$01A7A5 |
    STA.w SpriteXPosLow_E4,Y                ;$01A7A7 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01A7AA |
    LDY $00                                 ;$01A7AD |
    ADC.w DATA_01A77A,Y                     ;$01A7AF |
    LDY $01                                 ;$01A7B2 |
    STA.w SpriteXPosHigh_14E0,Y             ;$01A7B4 |
    TYA                                     ;$01A7B7 |
    STA.w Sprite_160E,X                     ;$01A7B8 |
    LDA.b #$01                              ;$01A7BB |
    STA.w Sprite_1534,X                     ;$01A7BD |
CODE_01A7C0:
    PLA
    PLA                                     ;$01A7C1 |
CODE_01A7C2:
    LDX.w SpriteInterIndex_1695             ;$01A7C2 |
    LDY.w CurrentSprite_15E9                ;$01A7C5 |
    RTS                                     ;$01A7C8 |

sprite_to_spawn_01A7C9:
    db $00,$01,$02,$03,$04,$05,$06,$07
    db $04,$04,$05,$05,$07,$00,$00,$0F
    db $0F,$0F,$0D

; Returns: carry set if player-sprite contact, clear otherwise
mario_sprite_interact_01A7DC:
    PHB
    PHK                                     ;$01A7DD |
    PLB                                     ;$01A7DE |
    JSR mario_sprite_interact_01A7E4        ;$01A7DF |
    PLB                                     ;$01A7E2 |
    RTL                                     ;$01A7E3 |

; Returns: carry set if player-sprite contact, clear otherwise
mario_sprite_interact_01A7E4:
    LDA.w dpmksPiS_167A,X                   ;$01A7E4 |
    AND.b #$20                              ;$01A7E7 | get Process interaction with player every frame tweaker
    BNE try_player_spr_collision_01A7F7     ;$01A7E9 |\ branch if tweaker is set
    TXA                                     ;$01A7EB ||
    EOR.b Frame_13                          ;$01A7EC ||
    AND.b #$01                              ;$01A7EE || get parity of slot + frame
    ORA.w SpriteOffscreenX_15A0,X           ;$01A7F0 || include sprite's horizontal offscreen status
    BEQ try_player_spr_collision_01A7F7     ;$01A7F3 |/ branch if slot + frame is even and sprite is on-screen
return_no_contact_01A7F5:                   ;        |
    CLC                                     ;$01A7F5 | return no contact
    RTS                                     ;$01A7F6 |

; Returns: carry set if player-sprite contact, clear otherwise
try_player_spr_collision_01A7F7:
    JSR get_player_spr_relative_x_01AD30    ;$01A7F7 |
    LDA $0F                                 ;$01A7FA | $0F: Low byte of player-sprite X difference
    CLC                                     ;$01A7FC |
    ADC.b #$50                              ;$01A7FD |\
    CMP.b #$A0                              ;$01A7FF |/ return if horizontal distance is outside -80..79 pixels
    BCS return_no_contact_01A7F5            ;$01A801 |
    JSR CODE_01AD42                         ;$01A803 |
    LDA $0E                                 ;$01A806 | $0E: Low byte of player-sprite Y difference
    CLC                                     ;$01A808 |
    ADC.b #$60                              ;$01A809 |\
    CMP.b #$C0                              ;$01A80B |/ return if vertical distance is outside -96..95 pixels
    BCS return_no_contact_01A7F5            ;$01A80D |
check_player_spr_collision_01A80F:          ;        | Returns: carry set if player-sprite contact, clear otherwise
    LDA.b PlayerAnimation_71                ;$01A80F |
    CMP.b #!AniHurt_01                      ;$01A811 |\
    BCS return_no_contact_01A7F5            ;$01A813 |/ return if not default animation
    LDA.b #!IRQNMIStandard_00               ;$01A815 |
    BIT.w IRQNMICommand_0D9B                ;$01A817 |
    BVS +                                   ;$01A81A |\ skip if in Reznor, Morton, Roy or Bowser fight
    LDA.w PlayerBehindNet_13F9              ;$01A81C ||
    EOR.w SpriteBehindScene_1632,X          ;$01A81F |/
+   BNE return_no_contact_01A87C            ;$01A822 |\ return if sprite is not in the player's scene
    JSL get_mario_hitbox_03B664             ;$01A824 |/  AND not in Reznor, Morton, Roy or Bowser fight
    JSL get_1st_sprite_hitbox_03B69F        ;$01A828 |
    JSL check_for_contact_03B72B            ;$01A82C |
    BCC return_no_contact_01A87C            ;$01A830 |\ return if there is no contact
    LDA.w dpmksPiS_167A,X                   ;$01A832 || get Don't use default interaction with player tweaker
    BPL process_default_interact_01A83B     ;$01A835 ||\ branch if tweaker is clear
    SEC                                     ;$01A837 |||
    RTS                                     ;$01A838 ||| return contact

death_X_speed_01A839:
    db $F0,$10

; handle the default interaction between the player and a sprite
; used only when Don't use default interaction with player is clear
process_default_interact_01A83B:
    LDA.w StarTimer_1490                    ;$01A83B |
    BEQ interaction_without_star_01A87E     ;$01A83E | branch if no Starman
    LDA.w dpmksPiS_167A,X                   ;$01A840 | Starman:
    AND.b #$02                              ;$01A843 | get Invincible to star/cape/fire/bouncing bricks tweaker
    BNE interaction_without_star_01A87E     ;$01A845 | branch if sprite cannot be killed by star
starman_or_slide_death_01A847:
    JSL kick_sfx_smoke_effect_01AB6F        ;$01A847 |
    INC.w StarKillCounter_18D2              ;$01A84B |
    LDA.w StarKillCounter_18D2              ;$01A84E |
    CMP.b #$08                              ;$01A851 |
    BCC +                                   ;$01A853 |\ skip if kill counter < 8
    LDA.b #$08                              ;$01A855 || otherwise, set it as 8
    STA.w StarKillCounter_18D2              ;$01A857 |/
+   JSL give_points_02ACE5                  ;$01A85A |
    LDY.w StarKillCounter_18D2              ;$01A85E |
    CPY.b #$08                              ;$01A861 |
    BCS +                                   ;$01A863 |\ skip if kill counter is 8
    LDA.w kill_count_sfx_01A61E-1,Y         ;$01A865 || play the SFX according to kill count
    STA.w SPCIO0_1DF9                       ;$01A868 |/
+   LDA.b #!StatusFall_02                   ;$01A86B |
    STA.w SpriteStatus_14C8,X               ;$01A86D | kill sprite
    LDA.b #$D0                              ;$01A870 |
    STA.b SpriteYSpeed_AA,X                 ;$01A872 | set some Y speed
    JSR get_player_spr_relative_x_01AD30    ;$01A874 |
    LDA.w death_X_speed_01A839,Y            ;$01A877 |
    STA.b SpriteXSpeed_B6,X                 ;$01A87A |
return_no_contact_01A87C:
    CLC                                     ;$01A87C | return no contact
    RTS                                     ;$01A87D |

interaction_without_star_01A87E:
    STZ.w StarKillCounter_18D2              ;$01A87E |
    LDA.w SpritePlayerContact_154C,X        ;$01A881 |
    BNE +                                   ;$01A884 |\ skip if timer to disable contact if on
    LDA.b #$08                              ;$01A886 || otherwise, set this timer
    STA.w SpritePlayerContact_154C,X        ;$01A888 || to prevent consecutive bumps
    LDA.w SpriteStatus_14C8,X               ;$01A88B ||
    CMP.b #!StatusCarryable_09              ;$01A88E ||
    BNE .not_carryable_01A897               ;$01A890 || branch if sprite is not carryable
    JSR player_vs_carryable_01AA42          ;$01A892 |/
+   CLC                                     ;$01A895 |
    RTS                                     ;$01A896 | return contact

.not_carryable_01A897:
    LDA.b #$14                              ;$01A897 |
    STA $01                                 ;$01A899 | $01: Y offset
    LDA $05                                 ;$01A89B | $05: Hitbox top Y position (low byte)
    SEC                                     ;$01A89D |
    SBC $01                                 ;$01A89E | Subtract Y offset
    ROL $00                                 ;$01A8A0 | $00: Preserve subtraction carry
    CMP.b PlayerYPosMirror_D3               ;$01A8A2 |
    PHP                                     ;$01A8A4 |
    LSR $00                                 ;$01A8A5 | Restore subtraction carry
    LDA $0B                                 ;$01A8A7 | $0B: Hitbox top Y position (high byte)
    SBC.b #$00                              ;$01A8A9 | Subtract borrow from high byte
    PLP                                     ;$01A8AB | Restore comparison flags
    SBC.b PlayerYPosMirror_D3+1             ;$01A8AC |\ compare the relative vertical positions between player and sprite
    BMI lateral_contact_01A8E6              ;$01A8AE |/ branch if player is below enough
    LDA.b PlayerYSpeed_7D                   ;$01A8B0 | player is high enough:
    BPL +                                   ;$01A8B2 |\ skip if player is not going up
    LDA.w wcdj5sDp_190F,X                   ;$01A8B4 ||
    AND.b #$10                              ;$01A8B7 || get Can be jumped on with upward Y speed tweaker
    BNE +                                   ;$01A8B9 || branch if can be jumped with player going upward
    LDA.w SpriteStompCounter_1697           ;$01A8BB || NOTE: by having stomped a sprite before, the player can stomp others without this tweaker
    BEQ lateral_contact_01A8E6              ;$01A8BE |/ branch if have not stomped before
+   JSR is_on_ground_01800E                 ;$01A8C0 |
    BEQ +                                   ;$01A8C3 |\ skip if sprite is airborne
    LDA.b PlayerInAir_72                    ;$01A8C5 ||
    BEQ lateral_contact_01A8E6              ;$01A8C7 |/ branch if player is not airborne
+   LDA.w sSjJcccc_1656,X                   ;$01A8C9 | player is upon sprite:
    AND.b #$10                              ;$01A8CC | get Can be jumped on tweaker
    BNE player_jumping_on_sprite_01A91C     ;$01A8CE | branch if Can be jumped on
    LDA.w SpinJumpFlag_140D                 ;$01A8D0 |
    ORA.w RidingYoshi_187A                  ;$01A8D3 |
    BEQ lateral_contact_01A8E6              ;$01A8D6 | branch if player is landing without spin/Yoshi
bounce_off_enemy_01A8D8:
    LDA.b #!SFXSpinJumpSpiky_02             ;$01A8D8 |
    STA.w SPCIO0_1DF9                       ;$01A8DA | play Spin jump Contact SFX
    JSL boost_mario_speed_01AA33            ;$01A8DD |
    JSL display_contact_gfx_01AB99          ;$01A8E1 |
    RTS                                     ;$01A8E5 |

lateral_contact_01A8E6:
    LDA.w PlayerSlopePose_13ED              ;$01A8E6 |
    BEQ .try_bump_01A8F9                    ;$01A8E9 |\ branch if player is not slope/cape sliding
    LDA.w wcdj5sDp_190F,X                   ;$01A8EB ||
    AND.b #$04                              ;$01A8EE || get Can't be killed by sliding tweaker
    BNE .try_bump_01A8F9                    ;$01A8F0 ||\ branch if cannot be killed by sliding
    JSR play_kick_sfx_01A728                ;$01A8F2 ||| can be killed:
    JSR starman_or_slide_death_01A847       ;$01A8F5 |||
    RTS                                     ;$01A8F8 ||/

.try_bump_01A8F9:
    LDA.w FlashingTimer_1497                ;$01A8F9 |
    BNE ++                                  ;$01A8FC | return if player is flashing
    LDA.w RidingYoshi_187A                  ;$01A8FE |
    BNE ++                                  ;$01A901 | return if player is riding Yoshi
    LDA.w dnctswye_1686,X                   ;$01A903 |
    AND.b #$10                              ;$01A906 | get Don't change direction if touched tweaker
    BNE +                                   ;$01A908 |\ branch should not change direction
    JSR get_player_spr_relative_x_01AD30    ;$01A90A ||
    TYA                                     ;$01A90D ||
    STA.w SpriteDir_157C,X                  ;$01A90E |/
+   LDA.b SpriteNumber_9E,X                 ;$01A911 |
    CMP.b #!Throwblock_53                   ;$01A913 |
    BEQ ++                                  ;$01A915 |\ return if sprite is a Throw Block
    JSL hurt_mario_00F5B7                   ;$01A917 |/ otherwise, hurt the player
++  RTS                                     ;$01A91B |

player_jumping_on_sprite_01A91C:
    LDA.w SpinJumpFlag_140D                 ;$01A91C |
    ORA.w RidingYoshi_187A                  ;$01A91F |
    BEQ normal_jump_on_sprite_01A947        ;$01A922 |
spin_kill_sprite_effects_01A924:
    JSL display_contact_gfx_01AB99          ;$01A924 |
    LDA.b #$F8                              ;$01A928 | Hurt sprite with spinjump or Yoshi stomp
    STA.b PlayerYSpeed_7D                   ;$01A92A |
    LDA.w RidingYoshi_187A                  ;$01A92C |
    BEQ +                                   ;$01A92F |\
    JSL boost_mario_speed_01AA33            ;$01A931 |/
+   JSR spin_kill_sprite_019ACB             ;$01A935 |
    JSL create_4_spinjump_stars_07FC3B      ;$01A938 |
    JSR handle_new_spr_stomp_counter_01AB46 ;$01A93C |
    LDA.b #!SFXSpinJumpKill_08              ;$01A93F |
    STA.w SPCIO0_1DF9                       ;$01A941 | play Kill enemy with a spin jump SFX
    JMP kill_lakitu_cloud_01A9F2            ;$01A944 |

normal_jump_on_sprite_01A947:
    JSR bounce_off_enemy_01A8D8             ;$01A947 |
    LDA.w SpriteMisc_187B,X                 ;$01A94A | get stomp immunity flag
    BEQ .stomp_vulnerable_spr_01A95D        ;$01A94D |\ branch if does not act like a Disco Shell
    JSR get_player_spr_relative_x_01AD30    ;$01A94F || act like a Disco Shell:
    LDA.b #$18                              ;$01A952 ||
    CPY.b #$00                              ;$01A954 ||
    BEQ +                                   ;$01A956 ||\ player is at or to the right of the sprite
    LDA.b #$E8                              ;$01A958 ||/
+   STA.b PlayerXSpeed_7B                   ;$01A95A || give speed -32 or 32
    RTS                                     ;$01A95C |/

.stomp_vulnerable_spr_01A95D
    JSR handle_new_spr_stomp_counter_01AB46 ;$01A95D |
    LDY.b SpriteNumber_9E,X                 ;$01A960 |
    LDA.w dnctswye_1686,X                   ;$01A962 |
    AND.b #$40                              ;$01A965 | get Spawns a new sprite tweaker
    BEQ .no_new_sprite_01A9BE               ;$01A967 |\ branch if not Spawns a new sprite
    CPY.b #!SuperKoopaYellow_72             ;$01A969 ||
    BCC .test_dino_01A979                   ;$01A96B ||\ branch if ID < 0x72
    PHX                                     ;$01A96D ||| if ID >= 0x72, turn into a Blue Koopa and spawn a Feather
    PHY                                     ;$01A96E |||
    JSL spawn_feather_from_spr_02EAF2       ;$01A96F |||
    PLY                                     ;$01A973 |||
    PLX                                     ;$01A974 |||
    LDA.b #!BlueKoopa_02                    ;$01A975 |||
    BRA .become_new_sprite_01A99B           ;$01A977 ||/

.test_dino_01A979
    CPY.b #!DinoRhino_6E                    ;$01A979 |
    BNE .test_paragoomba_01A98A             ;$01A97B |\
    LDA.b #$02                              ;$01A97D || if ID = 6E (Dino Rhino)
    STA.b SpritePhase_C2,X                  ;$01A97F || then spawn a Dino Torch
    LDA.b #$FF                              ;$01A981 ||
    STA.w SpriteStun_1540,X                 ;$01A983 ||
    LDA.b #!DinoTorch_6F                    ;$01A986 ||
    BRA .become_new_sprite_01A99B           ;$01A988 |/

.test_paragoomba_01A98A
    CPY.b #!ParaGoomba_3F                   ;$01A98A |
    BCC .query_sprite_number_01A998         ;$01A98C |\ branch if sprite < 3F
    LDA.b #$80                              ;$01A98E || if 3F <= ID < 72 and ID != 6E
    STA.w SpriteStun_1540,X                 ;$01A990 || then turn into a strange object
    LDA.w sprite_to_spawn_01A7C9-$2E,Y      ;$01A993 || this was only meant to occur for the Parachute sprites
    BRA .become_new_sprite_01A99B           ;$01A996 |/

.query_sprite_number_01A998
    LDA.w sprite_to_spawn_01A7C9,Y          ;$01A998 |
.become_new_sprite_01A99B
    STA.b SpriteNumber_9E,X                 ;$01A99B |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01A99D |
    AND.b #$0E                              ;$01A9A0 |
    STA $0F                                 ;$01A9A2 |
    JSL load_sprite_tables_07F78B           ;$01A9A4 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01A9A8 |
    AND.b #$F1                              ;$01A9AB |
    ORA $0F                                 ;$01A9AD |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01A9AF |
    STZ.b SpriteYSpeed_AA,X                 ;$01A9B2 |
    LDA.b SpriteNumber_9E,X                 ;$01A9B4 |
    CMP.b #!BlueKoopa_02                    ;$01A9B6 |
    BNE +                                   ;$01A9B8 |
    INC.w Sprite_151C,X                     ;$01A9BA |
+   RTS                                     ;$01A9BD |

.no_new_sprite_01A9BE:
    LDA.b SpriteNumber_9E,X                 ;$01A9BE |
    SEC                                     ;$01A9C0 |\
    SBC.b #!GreenShell_04                   ;$01A9C1 || for IDs between 4 and $10
    CMP.b #!BobOmb_0D                       ;$01A9C3 ||
    BCS +                                   ;$01A9C5 ||
    LDA.w FlightPhase_1407                  ;$01A9C7 || smush sprite if flying
    BNE ..smush_sprite_01A9D3               ;$01A9CA |/
+   LDA.w sSjJcccc_1656,X                   ;$01A9CC |
    AND.b #$20                              ;$01A9CF |
    BEQ .CODE_01A9E2                        ;$01A9D1 | branch if not Dies when jumped on
..smush_sprite_01A9D3:
    LDA.b #!StatusSmush_03                  ;$01A9D3 |
    STA.w SpriteStatus_14C8,X               ;$01A9D5 |
    LDA.b #$20                              ;$01A9D8 |
    STA.w SpriteStun_1540,X                 ;$01A9DA |
    STZ.b SpriteXSpeed_B6,X                 ;$01A9DD |
    STZ.b SpriteYSpeed_AA,X                 ;$01A9DF |
    RTS                                     ;$01A9E1 |

.CODE_01A9E2:
    LDA.w dscccccc_1662,X                   ;$01A9E2 |
    AND.b #$80                              ;$01A9E5 | Hurt sprite from player jumping on it
    BEQ doesnt_fall_when_killed_01AA01      ;$01A9E7 | branch if not Falls straight down when killed
    LDA.b #!StatusFall_02                   ;$01A9E9 | fall off screen
    STA.w SpriteStatus_14C8,X               ;$01A9EB |
    STZ.b SpriteXSpeed_B6,X                 ;$01A9EE |
    STZ.b SpriteYSpeed_AA,X                 ;$01A9F0 |
kill_lakitu_cloud_01A9F2:
    LDA.b SpriteNumber_9E,X                 ;$01A9F2 |
    CMP.b #!Lakitu_1E                       ;$01A9F4 |
    BNE +                                   ;$01A9F6 |\
    LDY.w LakituCloudSlot_18E1              ;$01A9F8 || GLITCH: if Lakitu spawns without its cloud, killing it by jumping
    LDA.b #$1F                              ;$01A9FB ||  on top of it will cause whatever sprite is in slot 0 to have its stun timer set to 31.
    STA.w SpriteStun_1540,Y                 ;$01A9FD ||  If Lakitu has already spawned previously in the level, it will instead 
+   RTS                                     ;$01AA00 |/  stun whatever slot Lakitu's cloud was last in

doesnt_fall_when_killed_01AA01:
    LDY.w SpriteStatus_14C8,X               ;$01AA01 |
    STZ.w SpriteKill_1626,X                 ;$01AA04 |
    CPY.b #!StatusNormal_08                 ;$01AA07 |
    BEQ make_stunned_01AA14                 ;$01AA09 |
make_carryable_or_stunned_01AA0B:
    LDA.b SpritePhase_C2,X                  ;$01AA0B | if $C2 is zero, make stunned
    BNE make_stunned_01AA14                 ;$01AA0D |\
    STZ.w SpriteStun_1540,X                 ;$01AA0F || otherwise, make only carryable
    BRA make_carryable_01AA2D               ;$01AA12 |/

make_stunned_01AA14:
    LDA.b #$02                              ;$01AA14 |
    LDY.b SpriteNumber_9E,X                 ;$01AA16 |
    CPY.b #!Goomba_0F                       ;$01AA18 |
    BEQ +                                   ;$01AA1A |\
    CPY.b #!BuzzyBeetle_11                  ;$01AA1C ||
    BEQ +                                   ;$01AA1E ||
    CPY.b #!MechaKoopa_A2                   ;$01AA20 ||
    BEQ +                                   ;$01AA22 ||
    CPY.b #!BobOmb_0D                       ;$01AA24 ||
    BNE ++                                  ;$01AA26 ||
+   LDA.b #$FF                              ;$01AA28 ||
++  STA.w SpriteStun_1540,X                 ;$01AA2A |/
make_carryable_01AA2D:
    LDA.b #!StatusCarryable_09              ;$01AA2D |
    STA.w SpriteStatus_14C8,X               ;$01AA2F |
    RTS                                     ;$01AA32 |

boost_mario_speed_01AA33:
    LDA.b PlayerClimb_74                    ;$01AA33 |
    BNE .return_01AA41                      ;$01AA35 |
    LDA.b #$D0                              ;$01AA37 |
    BIT.b byetudlrHold_15                   ;$01AA39 |
    BPL +                                   ;$01AA3B |
    LDA.b #$A8                              ;$01AA3D |
+   STA.b PlayerYSpeed_7D                   ;$01AA3F |
.return_01AA41:
    RTL                                     ;$01AA41 |

; TODO: Subroutine to handle Mario touching a carryable sprite.
player_vs_carryable_01AA42:
    LDA.w SpinJumpFlag_140D                 ;$01AA42 |
    ORA.w RidingYoshi_187A                  ;$01AA45 |
    BEQ .try_hold_sprite_01AA58             ;$01AA48 |\
    LDA.b PlayerYSpeed_7D                   ;$01AA4A || Spinkill sprite if:
    BMI .try_hold_sprite_01AA58             ;$01AA4C || - player is spinjumping or on Yoshi 
    LDA.w sSjJcccc_1656,X                   ;$01AA4E || - player is moving downward
    AND.b #$10                              ;$01AA51 || - and sprite Can be jumped on
    BEQ .try_hold_sprite_01AA58             ;$01AA53 ||
    JMP spin_kill_sprite_effects_01A924     ;$01AA55 |/

.try_hold_sprite_01AA58:
    LDA.b byetudlrHold_15                   ;$01AA58 |
    AND.b #!HeldXorY_40                     ;$01AA5A | if holding X/Y
    BEQ .doesnt_hold_01AA74                 ;$01AA5C | 
    LDA.w CarryingFlag_1470                 ;$01AA5E | not holding something yet
    ORA.w RidingYoshi_187A                  ;$01AA61 | not on Yoshi
    BNE .doesnt_hold_01AA74                 ;$01AA64 |\ then hold sprite
    LDA.b #!StatusCarried_0B                ;$01AA66 ||
    STA.w SpriteStatus_14C8,X               ;$01AA68 ||
    INC.w CarryingFlag_1470                 ;$01AA6B ||
    LDA.b #$08                              ;$01AA6E ||
    STA.w PickUpItemTimer_1498              ;$01AA70 ||
    RTS                                     ;$01AA73 |/

.doesnt_hold_01AA74:
    LDA.b SpriteNumber_9E,X                 ;$01AA74 |
    CMP.b #!Key_80                          ;$01AA76 | If:
    BEQ .touch_key_01AAB7                   ;$01AA78 |  - sprite 0D (Bob-Omb): kick it
    CMP.b #!PSwitch_3E                      ;$01AA7A |  - sprite 0F (Goomba): kick it, upwards slightly.
    BEQ .touch_pswitch_01AAB2               ;$01AA7C |  - sprite 2D (baby Yoshi): kick it
    CMP.b #!BobOmb_0D                       ;$01AA7E |  - sprite 3E (P-switch): make solid, handle pressing
    BEQ .kick_sprite_01AA97                 ;$01AA80 |  - sprite 80 (key): make solid
    CMP.b #!BabyYoshi_2D                    ;$01AA82 |  - sprite A2 (MechaKoopa): kick it
    BEQ .kick_sprite_01AA97                 ;$01AA84 |  - others (shells): kick it and give points
    CMP.b #!MechaKoopa_A2                   ;$01AA86 |
    BEQ .kick_sprite_01AA97                 ;$01AA88 |
    CMP.b #!Goomba_0F                       ;$01AA8A |
    BNE .other_sprites_01AA94               ;$01AA8C |\
    LDA.b #$F0                              ;$01AA8E || Give Goomba some Y speed
    STA.b SpriteYSpeed_AA,X                 ;$01AA90 ||
    BRA .kick_sprite_01AA97                 ;$01AA92 |/

.other_sprites_01AA94:
    JSR handle_new_spr_stomp_counter_01AB46 ;$01AA94 |
.kick_sprite_01AA97:
    JSR play_kick_sfx_01A728                ;$01AA97 |
    LDA.w SpriteStun_1540,X                 ;$01AA9A |
    STA.b SpritePhase_C2,X                  ;$01AA9D |
    LDA.b #!StatusKicked_0A                 ;$01AA9F |
    STA.w SpriteStatus_14C8,X               ;$01AAA1 |
    LDA.b #$10                              ;$01AAA4 |
    STA.w SpritePlayerContact_154C,X        ;$01AAA6 |
    JSR get_player_spr_relative_x_01AD30    ;$01AAA9 |
    LDA.w shell_speed_x_019F6B,Y            ;$01AAAC |
    STA.b SpriteXSpeed_B6,X                 ;$01AAAF |
    RTS                                     ;$01AAB1 |

.touch_pswitch_01AAB2:
    LDA.w Sprite_163E,X                     ;$01AAB2 |
    BNE .return_01AB2C                      ;$01AAB5 | return if erasing P-Switch
.touch_key_01AAB7:
    STZ.w SpritePlayerContact_154C,X        ;$01AAB7 |
    LDA.b SpriteYPosLow_D8,X                ;$01AABA |
    SEC                                     ;$01AABC |
    SBC.b PlayerYPosMirror_D3               ;$01AABD | If player's touching the bottom 8 pixels of the key, then he's hitting the side and should be pushed out (branch).
    CLC                                     ;$01AABF | If he's any higher, then he's hitting the top and should be pushed up (branch).
    ADC.b #$08                              ;$01AAC0 | Otherwise, just his head is inside and he should be pushed down.
    CMP.b #$20                              ;$01AAC2 |
    BCC touch_side_key_pow_spring_01AB31    ;$01AAC4 |\
    BPL .step_on_key_pow_01AACD             ;$01AAC6 ||
    LDA.b #$10                              ;$01AAC8 || Give player downward speed
    STA.b PlayerYSpeed_7D                   ;$01AACA ||
    RTS                                     ;$01AACC |/

.step_on_key_pow_01AACD:
    LDA.b PlayerYSpeed_7D                   ;$01AACD |
    BMI .return_01AB2C                      ;$01AACF | return if going upwards
    STZ.b PlayerYSpeed_7D                   ;$01AAD1 |
    STZ.b PlayerInAir_72                    ;$01AAD3 |
    INC.w OnSolidSprite_1471                ;$01AAD5 |
    LDA.b #$1F                              ;$01AAD8 |
    LDY.w RidingYoshi_187A                  ;$01AADA |
    BEQ +                                   ;$01AADD |\
    LDA.b #$2F                              ;$01AADF |/
+   STA $00                                 ;$01AAE1 |
    LDA.b SpriteYPosLow_D8,X                ;$01AAE3 |
    SEC                                     ;$01AAE5 |
    SBC $00                                 ;$01AAE6 |
    STA.b PlayerYPos_96                     ;$01AAE8 | Push Mario on top of the sprite
    LDA.w SpriteYPosHigh_14D4,X             ;$01AAEA |
    SBC.b #$00                              ;$01AAED |
    STA.b PlayerYPos_96+1                   ;$01AAEF |
    LDA.b SpriteNumber_9E,X                 ;$01AAF1 |
    CMP.b #!PSwitch_3E                      ;$01AAF3 |
    BNE .return_01AB2C                      ;$01AAF5 | return if a Key
..process_pressing_pswitch:
    ASL.w dpmksPiS_167A,X                   ;$01AAF7 |
    LSR.w dpmksPiS_167A,X                   ;$01AAFA | disable default Mario interaction for the switch
    LDA.b #!SFXOnOffSwitch_0B               ;$01AAFD |
    STA.w SPCIO0_1DF9                       ;$01AAFF | SFX for pressing a P-switch
    LDA.w MusicBackup_0DDA                  ;$01AB02 |
    BMI +                                   ;$01AB05 |\
    LDA.b #!MusicPSwitch_0E                 ;$01AB07 || Don't change the music if it's already changed
    STA.w SPCIO2_1DFB                       ;$01AB09 |/
+   LDA.b #$20                              ;$01AB0C |
    STA.w Sprite_163E,X                     ;$01AB0E | Set the P-switch to erase itself
    LSR.w SpriteYXPPCCCT_15F6,X             ;$01AB11 | GLITCH: If a pressed P-switch despawns before it disappears in a cloud of smoke, then the switch will respawn as if it was not pressed.
    ASL.w SpriteYXPPCCCT_15F6,X             ;$01AB14 |
    LDY.w Sprite_151C,X                     ;$01AB17 | gets the address of timer to set (Blue/Silver/glitched)
    LDA.b #$B0                              ;$01AB1A |
    STA.w TimersStart_14AD,Y                ;$01AB1C |
    LDA.b #$20                              ;$01AB1F |
    STA.w ScreenShakeTimer_1887             ;$01AB21 | How long Layer 1 shakes after hitting the switch
    CPY.b #$01                              ;$01AB24 |
    BNE .return_01AB2C                      ;$01AB26 |\ If hitting a silver P-switch, turn all sprites into coins
    JSL sprites_into_coins_02B9BD           ;$01AB28 |/
.return_01AB2C:
    RTS                                     ;$01AB2C |

DATA_01AB2D:
    db $01,$00,$FF,$FF

touch_side_key_pow_spring_01AB31:
    STZ.b PlayerXSpeed_7B                   ;$01AB31 |
    JSR get_player_spr_relative_x_01AD30    ;$01AB33 |
    TYA                                     ;$01AB36 |
    ASL                                     ;$01AB37 |
    TAY                                     ;$01AB38 |
    REP #$20                                ;$01AB39 | A->16
    LDA.b PlayerXPos_94                     ;$01AB3B |
    CLC                                     ;$01AB3D |
    ADC.w DATA_01AB2D,Y                     ;$01AB3E |
    STA.b PlayerXPos_94                     ;$01AB41 |
    SEP #$20                                ;$01AB43 | A->8
    RTS                                     ;$01AB45 |

; Handle points/SFX for bouncing off enemies or when bump-kicking shells
handle_new_spr_stomp_counter_01AB46:
    PHY
    LDA.w SpriteStompCounter_1697           ;$01AB47 |
    CLC                                     ;$01AB4A |
    ADC.w SpriteKill_1626,X                 ;$01AB4B |
    INC.w SpriteStompCounter_1697           ;$01AB4E |
    TAY                                     ;$01AB51 |
    INY                                     ;$01AB52 | increase player's bounce counter
    CPY.b #$08                              ;$01AB53 |
    BCS +                                   ;$01AB55 |\
    LDA.w kill_count_sfx_01A61E-1,Y         ;$01AB57 || and play bounce SFX
    STA.w SPCIO0_1DF9                       ;$01AB5A |/
+   TYA                                     ;$01AB5D |
    CMP.b #$08                              ;$01AB5E |
    BCC +                                   ;$01AB60 |\
    LDA.b #$08                              ;$01AB62 |/
+   JSL give_points_02ACE5                  ;$01AB64 |
    PLY                                     ;$01AB68 |
    RTS                                     ;$01AB69 |

DATA_01AB6A:
    db $0C,$FC,$EC,$DC,$CC

kick_sfx_smoke_effect_01AB6F:
    JSR play_kick_sfx_01A728                ;$01AB6F |
try_create_contact_smoke_01AB72:
    JSR is_spr_offscreen_0180CB             ;$01AB72 |
    BNE .return_01AB98                      ;$01AB75 |
    PHY                                     ;$01AB77 |
    LDY.b #$03                              ;$01AB78 |
-   LDA.w SmokeSprNumber_17C0,Y             ;$01AB7A |\
    BEQ +                                   ;$01AB7D || get some empty smoke sprite slot
    DEY                                     ;$01AB7F ||
    BPL -                                   ;$01AB80 ||
    INY                                     ;$01AB82 |/ or fallback to slot 0
+   LDA.b #$02                              ;$01AB83 | create Contact graphic
    STA.w SmokeSprNumber_17C0,Y             ;$01AB85 |
    LDA.b SpriteXPosLow_E4,X                ;$01AB88 |
    STA.w SmokeSprXPos_17C8,Y               ;$01AB8A |
    LDA.b SpriteYPosLow_D8,X                ;$01AB8D |
    STA.w SmokeSprYPos_17C4,Y               ;$01AB8F |
    LDA.b #$08                              ;$01AB92 |
    STA.w SmokeSprTimer_17CC,Y              ;$01AB94 |
    PLY                                     ;$01AB97 |
.return_01AB98:
    RTL                                     ;$01AB98 |

display_contact_gfx_01AB99:
    JSR is_spr_offscreen_0180CB             ;$01AB99 |
    BNE return_01ABCB                       ;$01AB9C |
    PHY                                     ;$01AB9E |
    LDY.b #$03                              ;$01AB9F |
CODE_01ABA1:
    LDA.w SmokeSprNumber_17C0,Y             ;$01ABA1 |
    BEQ CODE_01ABAA                         ;$01ABA4 |
    DEY                                     ;$01ABA6 |
    BPL CODE_01ABA1                         ;$01ABA7 |
    INY                                     ;$01ABA9 |
CODE_01ABAA:
    LDA.b #$02                              ;$01ABAA |
    STA.w SmokeSprNumber_17C0,Y             ;$01ABAC |
    LDA.b PlayerXPos_94                     ;$01ABAF |
    STA.w SmokeSprXPos_17C8,Y               ;$01ABB1 |
    LDA.w RidingYoshi_187A                  ;$01ABB4 |
    CMP.b #$01                              ;$01ABB7 |
    LDA.b #$14                              ;$01ABB9 |
    BCC CODE_01ABBF                         ;$01ABBB |
    LDA.b #$1E                              ;$01ABBD |
CODE_01ABBF:
    CLC                                     ;$01ABBF |
    ADC.b PlayerYPos_96                     ;$01ABC0 |
    STA.w SmokeSprYPos_17C4,Y               ;$01ABC2 |
    LDA.b #$08                              ;$01ABC5 |
    STA.w SmokeSprTimer_17CC,Y              ;$01ABC7 |
    PLY                                     ;$01ABCA |
return_01ABCB:
    RTL                                     ;$01ABCB |

sub_spr_x_pos_no_grvty_01ABCC:
    TXA                                     ;$01ABCC |
    CLC                                     ;$01ABCD |
    ADC.b #$0C                              ;$01ABCE |
    TAX                                     ;$01ABD0 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01ABD1 |
    LDX.w CurrentSprite_15E9                ;$01ABD4 |
    RTS                                     ;$01ABD7 |

sub_spr_y_pos_no_grvty_01ABD8:
    LDA.b SpriteYSpeed_AA,X                 ;$01ABD8 |
    BEQ CODE_01AC09                         ;$01ABDA |
    ASL                                     ;$01ABDC |
    ASL                                     ;$01ABDD |
    ASL                                     ;$01ABDE |
    ASL                                     ;$01ABDF |
    CLC                                     ;$01ABE0 |
    ADC.w SpriteYPosSpx_14EC,X              ;$01ABE1 |
    STA.w SpriteYPosSpx_14EC,X              ;$01ABE4 |
    PHP                                     ;$01ABE7 |
    PHP                                     ;$01ABE8 |
    LDY.b #$00                              ;$01ABE9 |
    LDA.b SpriteYSpeed_AA,X                 ;$01ABEB |
    LSR                                     ;$01ABED |
    LSR                                     ;$01ABEE |
    LSR                                     ;$01ABEF |
    LSR                                     ;$01ABF0 |
    CMP.b #$08                              ;$01ABF1 |
    BCC CODE_01ABF8                         ;$01ABF3 |
    ORA.b #$F0                              ;$01ABF5 |
    DEY                                     ;$01ABF7 |
CODE_01ABF8:
    PLP
    PHA                                     ;$01ABF9 |
    ADC.b SpriteYPosLow_D8,X                ;$01ABFA |
    STA.b SpriteYPosLow_D8,X                ;$01ABFC |
    TYA                                     ;$01ABFE |
    ADC.w SpriteYPosHigh_14D4,X             ;$01ABFF |
    STA.w SpriteYPosHigh_14D4,X             ;$01AC02 |
    PLA                                     ;$01AC05 |
    PLP                                     ;$01AC06 |
    ADC.b #$00                              ;$01AC07 |
CODE_01AC09:
    STA.w SpriteXMovement_1491              ;$01AC09 |
    RTS                                     ;$01AC0C |

vert_offscreen_Y_low_01AC0D:
    db $40,$B0

vert_offscreen_Y_high_01AC0F:
    db $01,$FF

horiz_offscreen_X_low_01AC11:
    db $30,$C0,$A0,$C0,$A0,$F0,$60,$90

horiz_offscreen_X_high_01AC19:
    db $01,$FF,$01,$FF,$01,$FF,$01,$FF

handle_eerie_offscreen_01AC21:
    LDA.b #$06                              ;$01AC21 |
    STA $03                                 ;$01AC23 |
    BRA set_boundary_preset_01AC2D          ;$01AC25 |

handle_brown_plat_offscreen_01AC27:
    LDA.b #$04                              ;$01AC27 |
    BRA set_boundary_preset_01AC2D          ;$01AC29 |

; Special boundary configuration for sprites that must despawn farther off-screen
handle_special_spr_offscreen_01AC2B:
    LDA.b #$02                              ;$01AC2B |
set_boundary_preset_01AC2D:
    STA $03                                 ;$01AC2D |
    BRA handle_sprite_offscreen_sub_01AC33  ;$01AC2F |

; Input:
;     X: Sprite index
;   $03: Horizontal off-screen boundary preset (0, 2, 4, or 6)
handle_sprite_offscreen_01AC31:
    STZ $03                                 ;$01AC31 | select preset 0
handle_sprite_offscreen_sub_01AC33:
    JSR is_spr_offscreen_0180CB             ;$01AC33 |\
    BEQ return_01ACA4                       ;$01AC36 |/ return if sprite is on screen
    LDA.b ScreenMode_5B                     ;$01AC38 |
    AND.b #!Layer1Vert_01                   ;$01AC3A |\
    BNE vertical_level_01ACA5               ;$01AC3C |/ branch if vertical level
    LDA.b SpriteYPosLow_D8,X                ;$01AC3E | horizontal level:
    CLC                                     ;$01AC40 | check if sprite at or below 432 (0x1B0)
    ADC.b #$50                              ;$01AC41 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01AC43 |
    ADC.b #$00                              ;$01AC46 |
    CMP.b #$02                              ;$01AC48 |
    BPL erase_sprite_offscreen_01AC80       ;$01AC4A |\ erase if sprite is below vertical despawn threshold
    LDA.w dpmksPiS_167A,X                   ;$01AC4C || sprite is above death threshold:
    AND.b #$04                              ;$01AC4F ||\ get Process while off screen tweaker
    BNE return_01ACA4                       ;$01AC51 ||/ return if tweaker is set
    LDA.b Frame_13                          ;$01AC53 ||
    AND.b #$01                              ;$01AC55 || A: 00 (even), 01 (odd)
    ORA $03                                 ;$01AC57 || A: selected horizontal boundary index (0–7)
    STA $01                                 ;$01AC59 || $01: horizontal boundary index
    TAY                                     ;$01AC5B || Y: horizontal boundary index
    LDA.b Layer1XPos_1A                     ;$01AC5C ||
    CLC                                     ;$01AC5E ||
    ADC.w horiz_offscreen_X_low_01AC11,Y    ;$01AC5F ||
    ROL $00                                 ;$01AC62 || $00: saves low-byte addition carry
    CMP.b SpriteXPosLow_E4,X                ;$01AC64 ||
    PHP                                     ;$01AC66 ||
    LDA.b Layer1XPos_1A+1                   ;$01AC67 ||
    LSR $00                                 ;$01AC69 ||
    ADC.w horiz_offscreen_X_high_01AC19,Y   ;$01AC6B ||
    PLP                                     ;$01AC6E ||
    SBC.w SpriteXPosHigh_14E0,X             ;$01AC6F ||
    STA $00                                 ;$01AC72 || $00: high byte of positional difference
    LSR $01                                 ;$01AC74 ||
    BCC +                                   ;$01AC76 ||\ skip if checking the right boundary
    EOR.b #$80                              ;$01AC78 |||
    STA $00                                 ;$01AC7A ||/
+   LDA $00                                 ;$01AC7C ||\
    BPL return_01ACA4                       ;$01AC7E |// return if sprite is within the horizontal offscreen boundary
erase_sprite_offscreen_01AC80:
    LDA.b SpriteNumber_9E,X                 ;$01AC80 |
    CMP.b #!Magikoopa_1F                    ;$01AC82 |
    BNE +                                   ;$01AC84 |\ skip if not a Magikoopa
    STA.w SpriteRespawnNumber_18C1          ;$01AC86 || set Magikoopa to respawn
    LDA.b #$FF                              ;$01AC89 ||
    STA.w SpriteRespawnTimer_18C0           ;$01AC8B |/
+   LDA.w SpriteStatus_14C8,X               ;$01AC8E |
    CMP.b #!StatusNormal_08                 ;$01AC91 |
    BCC +                                   ;$01AC93 |\ skip if status < 8
    LDY.w SpriteLoadIndex_161A,X            ;$01AC95 ||
    CPY.b #!NoRespawn_FF                    ;$01AC98 ||
    BEQ +                                   ;$01AC9A || if sprite was loaded from the level
    LDA.b #!Respawn_00                      ;$01AC9C ||  make it able to respawn
    STA.w SpriteLoadStatus_1938,Y           ;$01AC9E |/
+   STZ.w SpriteStatus_14C8,X               ;$01ACA1 | erase sprite
return_01ACA4:
    RTS                                     ;$01ACA4 |

vertical_level_01ACA5:
    LDA.w dpmksPiS_167A,X                   ;$01ACA5 |
    AND.b #$04                              ;$01ACA8 |\ get Process while off screen tweaker
    BNE return_01ACA4                       ;$01ACAA |/ return if flag is set
    LDA.b Frame_13                          ;$01ACAC |
    LSR                                     ;$01ACAE |\
    BCS return_01ACA4                       ;$01ACAF |/ return if frame is odd
    LDA.b SpriteXPosLow_E4,X                ;$01ACB1 | check if sprite is horizontally on screen
    CMP.b #$00                              ;$01ACB3 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01ACB5 |
    SBC.b #$00                              ;$01ACB8 |
    CMP.b #$02                              ;$01ACBA |
    BCS erase_sprite_offscreen_01AC80       ;$01ACBC | branch if sprite X position is not in 0..1FF
    LDA.b Frame_13                          ;$01ACBE |
    LSR                                     ;$01ACC0 |
    AND.b #$01                              ;$01ACC1 | A: 00 or 01 (vertical boundary index)
    STA $01                                 ;$01ACC3 | $01: selected vertical boundary index
    TAY                                     ;$01ACC5 | Y: vertical boundary index
    BEQ +                                   ;$01ACC6 |\ skip if checking the lower boundary
    LDA.b SpriteNumber_9E,X                 ;$01ACC8 ||
    CMP.b #!GreenVNetKoopa_22               ;$01ACCA ||
    BEQ return_01ACA4                       ;$01ACCC || return if sprite is a green vertical net Koopa
    CMP.b #!GreenHNetKoopa_24               ;$01ACCE ||
    BEQ return_01ACA4                       ;$01ACD0 |/ return if sprite is a green horizontal net Koopa
+   LDA.b Layer1YPos_1C                     ;$01ACD2 |
    CLC                                     ;$01ACD4 |
    ADC.w vert_offscreen_Y_low_01AC0D,Y     ;$01ACD5 |
    ROL $00                                 ;$01ACD8 | $00: saves low-byte addition carry
    CMP.b SpriteYPosLow_D8,X                ;$01ACDA |
    PHP                                     ;$01ACDC |
    LDA.w Layer1YPos_1C+1                   ;$01ACDD |
    LSR $00                                 ;$01ACE0 |
    ADC.w vert_offscreen_Y_high_01AC0F,Y    ;$01ACE2 |
    PLP                                     ;$01ACE5 |
    SBC.w SpriteYPosHigh_14D4,X             ;$01ACE6 |
    STA $00                                 ;$01ACE9 | $00: high byte of positional difference
    LDY $01                                 ;$01ACEB |
    BEQ +                                   ;$01ACED |\ skip if checking the lower boundary
    EOR.b #$80                              ;$01ACEF ||
    STA $00                                 ;$01ACF1 |/
+   LDA $00                                 ;$01ACF3 |
    BPL return_01ACA4                       ;$01ACF5 |\ return if sprite is within the vertical offscreen boundary
    BMI erase_sprite_offscreen_01AC80       ;$01ACF7 |/ erase sprite otherwise, no fallthrough

; Advances the RNG state twice and refreshes both random-number bytes
; Output:
; A: newly generated value stored at RandomNumber_148D
; Updates RNGCalc_148B and RandomNumber_148D
get_RNG_01ACF7:
    PHY
    LDY.b #$01                              ;$01ACFA |
    JSL .set_rng_01AD07                     ;$01ACFC |
    DEY                                     ;$01AD00 |
    JSL .set_rng_01AD07                     ;$01AD01 |
    PLY                                     ;$01AD05 |
    RTL                                     ;$01AD06 |

.set_rng_01AD07:
    LDA.w RNGCalc_148B                      ;$01AD07 |
    ASL                                     ;$01AD0A |
    ASL                                     ;$01AD0B |
    SEC                                     ;$01AD0C |
    ADC.w RNGCalc_148B                      ;$01AD0D |
    STA.w RNGCalc_148B                      ;$01AD10 |
    ASL.w RNGCalc_148B+1                    ;$01AD13 |
    LDA.b #$20                              ;$01AD16 |
    BIT.w RNGCalc_148B+1                    ;$01AD18 |
    BCC +                                   ;$01AD1B |\
    BEQ +++                                 ;$01AD1D ||
    BNE ++                                  ;$01AD1F ||
+   BNE +++                                 ;$01AD21 ||
++  INC.w RNGCalc_148B+1                    ;$01AD23 ||
+++ LDA.w RNGCalc_148B+1                    ;$01AD26 |/
    EOR.w RNGCalc_148B                      ;$01AD29 |
    STA.w RandomNumber_148D,Y               ;$01AD2C |
    RTL                                     ;$01AD2F |

; Output:
; $0F: absolute horizontal distance between the player and sprite (low byte)
; Y: 00 = player is at or to the right of the sprite
;    01 = player is to the left of the sprite
get_player_spr_relative_x_01AD30:
    LDY.b #$00                              ;$01AD30 |
    LDA.b PlayerXPosMirror_D1               ;$01AD32 | NOTE: this uses the mirror $D1 position instead of $94
    SEC                                     ;$01AD34 |
    SBC.b SpriteXPosLow_E4,X                ;$01AD35 |
    STA $0F                                 ;$01AD37 | $0F: Low byte of player-sprite X difference
    LDA.b PlayerXPosMirror_D1+1             ;$01AD39 |
    SBC.w SpriteXPosHigh_14E0,X             ;$01AD3B |
    BPL +                                   ;$01AD3E |\ skip if horizontal difference is nonnegative
    INY                                     ;$01AD40 |/
+   RTS                                     ;$01AD41 |

CODE_01AD42:
    LDY.b #$00                              ;$01AD42 |
    LDA.b PlayerYPosMirror_D3               ;$01AD44 |
    SEC                                     ;$01AD46 |
    SBC.b SpriteYPosLow_D8,X                ;$01AD47 |
    STA $0E                                 ;$01AD49 |
    LDA.b PlayerYPosMirror_D3+1             ;$01AD4B |
    SBC.w SpriteYPosHigh_14D4,X             ;$01AD4D |
    BPL return_01AD53                       ;$01AD50 |
    INY                                     ;$01AD52 |
return_01AD53:
    RTS                                     ;$01AD53 |

DATA_01AD54:
    db $FF,$FF,$FF,$FF,$FF

init_flying_block_01AD59:
    LDA.b SpriteXPosLow_E4,X                ;$01AD59 |
    LSR                                     ;$01AD5B |
    LSR                                     ;$01AD5C |
    LSR                                     ;$01AD5D |
    LSR                                     ;$01AD5E |
    AND.b #$03                              ;$01AD5F |
    STA.w Sprite_151C,X                     ;$01AD61 |
    INC.w SpriteDir_157C,X                  ;$01AD64 |
    RTS                                     ;$01AD67 |

DATA_01AD68:
    db $FF,$01

DATA_01AD6A:
    db $F4,$0C

DATA_01AD6C:
    db $F0,$10

main_flying_blocks_01AD6E:
    LDA.w Sprite_163E,X                     ;$01AD6E |
    BEQ +                                   ;$01AD71 |\
    STZ.w SpriteOAMIndex_15EA,X             ;$01AD73 ||
    LDA.w RidingYoshi_187A                  ;$01AD76 ||
    BNE +                                   ;$01AD79 ||
    LDA.b #$04                              ;$01AD7B ||
    STA.w SpriteOAMIndex_15EA,X             ;$01AD7D |/
+   JSR draw_16x16_sprite_019F0D            ;$01AD80 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01AD83 |
    LDA.w $0301,Y                           ;$01AD86 |
    DEC A                                   ;$01AD89 |
    STA.w $0301,Y                           ;$01AD8A |
    STZ.w Sprite_1528,X                     ;$01AD8D |
    LDA.b SpritePhase_C2,X                  ;$01AD90 |
    BNE .CODE_01ADF8                        ;$01AD92 |
    JSR CODE_019E95                         ;$01AD94 |
    LDA.b SpriteLock_9D                     ;$01AD97 |
    BNE .CODE_01ADF8                        ;$01AD99 |
    LDA.b Frame_13                          ;$01AD9B |
    AND.b #$01                              ;$01AD9D |
    BNE +                                   ;$01AD9F |\
    LDA.w Sprite_1594,X                     ;$01ADA1 ||
    AND.b #$01                              ;$01ADA4 ||
    TAY                                     ;$01ADA6 ||
    LDA.b SpriteYSpeed_AA,X                 ;$01ADA7 ||
    CLC                                     ;$01ADA9 ||
    ADC.w DATA_01AD68,Y                     ;$01ADAA ||
    STA.b SpriteYSpeed_AA,X                 ;$01ADAD ||
    CMP.w DATA_01AD6A,Y                     ;$01ADAF ||
    BNE +                                   ;$01ADB2 ||
    INC.w Sprite_1594,X                     ;$01ADB4 |/
+   JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01ADB7 |
    LDA.b SpriteNumber_9E,X                 ;$01ADBA |
    CMP.b #!FlyingBlockL_83                 ;$01ADBC |\ branch if only flies left
    BEQ .fly_left_01ADE8                    ;$01ADBE |/
    LDA.w SpriteStun_1540,X                 ;$01ADC0 | timer for waiting between horizontal accelerations
    BNE +                                   ;$01ADC3 |\
    LDA.b Frame_13                          ;$01ADC5 ||
    AND.b #$03                              ;$01ADC7 ||
    BNE +                                   ;$01ADC9 ||
    LDA.w Sprite_1534,X                     ;$01ADCB ||
    AND.b #$01                              ;$01ADCE ||
    TAY                                     ;$01ADD0 ||
    LDA.b SpriteXSpeed_B6,X                 ;$01ADD1 ||
    CLC                                     ;$01ADD3 ||
    ADC.w DATA_01AD68,Y                     ;$01ADD4 ||
    STA.b SpriteXSpeed_B6,X                 ;$01ADD7 ||
    CMP.w DATA_01AD6C,Y                     ;$01ADD9 ||
    BNE +                                   ;$01ADDC ||\
    INC.w Sprite_1534,X                     ;$01ADDE |||
    LDA.b #$20                              ;$01ADE1 |||
    STA.w SpriteStun_1540,X                 ;$01ADE3 |/
+   BRA .skip_forcing_fly_left_01ADEC       ;$01ADE6 |

.fly_left_01ADE8:
    LDA.b #$F4                              ;$01ADE8 |
    STA.b SpriteXSpeed_B6,X                 ;$01ADEA |
.skip_forcing_fly_left_01ADEC:
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01ADEC |
    LDA.w SpriteXMovement_1491              ;$01ADEF |
    STA.w Sprite_1528,X                     ;$01ADF2 |
    INC.w SpriteAnimationTimer_1570,X       ;$01ADF5 |
.CODE_01ADF8:
    JSR subsprite_sprite_interact_01A40D    ;$01ADF8 |
    JSR player_solid_spr_interact_01B457    ;$01ADFB |
    JSR handle_sprite_offscreen_01AC31      ;$01ADFE |
    LDA.w SpriteLava_1558,X                 ;$01AE01 |
    CMP.b #$08                              ;$01AE04 |
    BNE .skip_spawning_item_01AE5E          ;$01AE06 |\ branch if timer set when hit from below is not 8
    LDY.b SpritePhase_C2,X                  ;$01AE08 || Set to 1 when first hit, and to 2 when the sprite is spawned
    CPY.b #$02                              ;$01AE0A ||
    BEQ .skip_spawning_item_01AE5E          ;$01AE0C || skip if sprite already spawned
    PHA                                     ;$01AE0E ||
    INC.b SpritePhase_C2,X                  ;$01AE0F || set sprite as spawned
    LDA.b #$50                              ;$01AE11 ||
    STA.w Sprite_163E,X                     ;$01AE13 ||
    LDA.b SpriteXPosLow_E4,X                ;$01AE16 ||
    STA.b InteractionPtXPos_9A              ;$01AE18 ||
    LDA.w SpriteXPosHigh_14E0,X             ;$01AE1A ||
    STA.b InteractionPtXPos_9A+1            ;$01AE1D ||
    LDA.b SpriteYPosLow_D8,X                ;$01AE1F ||
    STA.b InteractionPtYPos_98              ;$01AE21 ||
    LDA.w SpriteYPosHigh_14D4,X             ;$01AE23 ||
    STA.b InteractionPtYPos_98+1            ;$01AE26 ||
    LDA.b #!NoRespawn_FF                    ;$01AE28 ||
    STA.w SpriteLoadIndex_161A,X            ;$01AE2A || "kill" Flying Block
    LDY.w Sprite_151C,X                     ;$01AE2D || load index to which sprite to spawn
    LDA.b Powerup_19                        ;$01AE30 ||
    BNE +                                   ;$01AE32 ||\ and sum 4 if Mario is small
    INY                                     ;$01AE34 |||  to prevent spawning Feather/Flower
    INY                                     ;$01AE35 |||
    INY                                     ;$01AE36 |||
    INY                                     ;$01AE37 ||/
+   LDA.w .object_in_flying_block_01AE88,Y  ;$01AE38 ||
    STA $05                                 ;$01AE3B || $05: type of block to trigger
    PHB                                     ;$01AE3D ||
    LDA.b #$02                              ;$01AE3E ||
    PHA                                     ;$01AE40 ||
    PLB                                     ;$01AE41 ||
    PHX                                     ;$01AE42 ||
    JSL create_sprite_or_coin_block_02887D  ;$01AE43 ||
    PLX                                     ;$01AE47 ||
    LDY.w FlyingBlock_185E                  ;$01AE48 || GLITCH: $2887D does not always set $185E
    LDA.b #$01                              ;$01AE4B ||  this leads the following to use the last $185E as the slot
    STA.w Sprite_1528,Y                     ;$01AE4D || Used as a flag to prevent appearing behind tiles while rising out of a ? block
    LDA.w SpriteNumber_9E,Y                 ;$01AE50 ||
    CMP.b #!Flower_75                       ;$01AE53 ||
    BNE +                                   ;$01AE55 ||\ if a Fireflower:
    LDA.b #$FF                              ;$01AE57 |||  set flag to remain locked in place permanently
    STA.w SpritePhase_C2,Y                  ;$01AE59 ||/
+   PLB                                     ;$01AE5C ||
    PLA                                     ;$01AE5D |/
.skip_spawning_item_01AE5E:
    LSR                                     ;$01AE5E |
    TAY                                     ;$01AE5F |
    LDA.w ..DATA_01AE7F,Y                   ;$01AE60 |
    STA $00                                 ;$01AE63 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01AE65 |
    LDA.w $0301,Y                           ;$01AE68 |
    SEC                                     ;$01AE6B |
    SBC $00                                 ;$01AE6C |
    STA.w $0301,Y                           ;$01AE6E |
    LDA.b SpritePhase_C2,X                  ;$01AE71 |
    CMP.b #$01                              ;$01AE73 |
    LDA.b #$2A                              ;$01AE75 |
    BCC +                                   ;$01AE77 |\
    LDA.b #$2E                              ;$01AE79 |/
+   STA.w $0302,Y                           ;$01AE7B |
    RTS                                     ;$01AE7E |

..DATA_01AE7F:
    db $00,$03,$05,$07,$08,$08,$07,$05
    db $03

.object_in_flying_block_01AE88:
    db !BlockObjSingleCoin_06               ;$01AE88 | 0
    db !BlockObjFlower_02                   ;$01AE89 | 1
    db !BlockObjFeather_04                  ;$01AE8A | 2
    db !BlockObj1Up_05                      ;$01AE8B | 3
    db !BlockObjSingleCoin_06               ;$01AE8C | 4
    db !BlockObjMushroom_01                 ;$01AE8D | 5
    db !BlockObjMushroom_01                 ;$01AE8E | 6
    db !BlockObj1Up_05                      ;$01AE8F | 7

return_01AE90:
    RTS                                     ;$01AE90 |

main_palace_switch_01AE91:
    JSL palace_switch_02CD2D                ;$01AE91 |
    RTS                                     ;$01AE95 |

init_thwomp_01AE96:
    LDA.b SpriteYPosLow_D8,X                ;$01AE96 |
    STA.w Sprite_151C,X                     ;$01AE98 |
    LDA.b SpriteXPosLow_E4,X                ;$01AE9B |
    CLC                                     ;$01AE9D |
    ADC.b #$08                              ;$01AE9E |
    STA.b SpriteXPosLow_E4,X                ;$01AEA0 |
return_01AEA2:
    RTS                                     ;$01AEA2 |

main_thwomp_01AEA3:
    JSR thwomp_gfx_01AF54                   ;$01AEA3 |
    LDA.w SpriteStatus_14C8,X               ;$01AEA6 |
    CMP.b #!StatusNormal_08                 ;$01AEA9 |
    BNE return_01AEA2                       ;$01AEAB |
    LDA.b SpriteLock_9D                     ;$01AEAD |
    BNE return_01AEA2                       ;$01AEAF |
    JSR handle_sprite_offscreen_01AC31      ;$01AEB1 |
    JSR mario_sprite_interact_01A7E4        ;$01AEB4 |
    LDA.b SpritePhase_C2,X                  ;$01AEB7 |
    JSL execute_pointer_0086DF              ;$01AEB9 |

.ThwompStatePtrs:
    dw thwomp_waiting_01AEC3                ;$01AEBD | 0 waiting for Mario
    dw thwomp_falling_01AEFA                ;$01AEBF | 1 falling
    dw thwomp_rising_01AF24                 ;$01AEC1 | 2 on ground/rising

thwomp_waiting_01AEC3:
    LDA.w SpriteOffscreenVert_186C,X        ;$01AEC3 |
    BNE .CODE_01AEEE                        ;$01AEC6 |
    LDA.w SpriteOffscreenX_15A0,X           ;$01AEC8 |
    BNE .return_01AEF9                      ;$01AECB |
    JSR get_player_spr_relative_x_01AD30    ;$01AECD |
    TYA                                     ;$01AED0 |
    STA.w SpriteDir_157C,X                  ;$01AED1 |
    STZ.w Sprite_1528,X                     ;$01AED4 |
    LDA $0F                                 ;$01AED7 |
    CLC                                     ;$01AED9 |
    ADC.b #$40                              ;$01AEDA |
    CMP.b #$80                              ;$01AEDC |
    BCS +                                   ;$01AEDE |\
    LDA.b #$01                              ;$01AEE0 ||
    STA.w Sprite_1528,X                     ;$01AEE2 |/
+   LDA $0F                                 ;$01AEE5 |
    CLC                                     ;$01AEE7 |
    ADC.b #$24                              ;$01AEE8 |
    CMP.b #$50                              ;$01AEEA |
    BCS .return_01AEF9                      ;$01AEEC |
.CODE_01AEEE:
    LDA.b #$02                              ;$01AEEE |
    STA.w Sprite_1528,X                     ;$01AEF0 |
    INC.b SpritePhase_C2,X                  ;$01AEF3 |
    LDA.b #$00                              ;$01AEF5 |
    STA.b SpriteYSpeed_AA,X                 ;$01AEF7 |
.return_01AEF9:
    RTS                                     ;$01AEF9 |

thwomp_falling_01AEFA:
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01AEFA |
    LDA.b SpriteYSpeed_AA,X                 ;$01AEFD |
    CMP.b #$3E                              ;$01AEFF |
    BCS +                                   ;$01AF01 |\
    ADC.b #$04                              ;$01AF03 ||
    STA.b SpriteYSpeed_AA,X                 ;$01AF05 |/
+   JSR sprite_layers_interaction_019140    ;$01AF07 |
    JSR is_on_ground_01800E                 ;$01AF0A |
    BEQ +                                   ;$01AF0D |\
    JSR set_some_y_speed_019A04             ;$01AF0F ||
    LDA.b #$18                              ;$01AF12 ||
    STA.w ScreenShakeTimer_1887             ;$01AF14 ||
    LDA.b #!SFXBulletBill_09                ;$01AF17 ||
    STA.w SPCIO3_1DFC                       ;$01AF19 ||
    LDA.b #$40                              ;$01AF1C ||
    STA.w SpriteStun_1540,X                 ;$01AF1E ||
    INC.b SpritePhase_C2,X                  ;$01AF21 |/
+   RTS                                     ;$01AF23 |

thwomp_rising_01AF24:
    LDA.w SpriteStun_1540,X                 ;$01AF24 |
    BNE .return_01AF3F                      ;$01AF27 |
    STZ.w Sprite_1528,X                     ;$01AF29 |
    LDA.b SpriteYPosLow_D8,X                ;$01AF2C |
    CMP.w Sprite_151C,X                     ;$01AF2E |
    BNE .CODE_01AF38                        ;$01AF31 |
    LDA.b #$00                              ;$01AF33 |
    STA.b SpritePhase_C2,X                  ;$01AF35 |
    RTS                                     ;$01AF37 |

.CODE_01AF38:
    LDA.b #$F0                              ;$01AF38 |
    STA.b SpriteYSpeed_AA,X                 ;$01AF3A |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01AF3C |
.return_01AF3F:
    RTS                                     ;$01AF3F |

thwomp_disp_x_01AF40:
    db $FC,$04,$FC,$04,$00

thwomp_disp_y_01AF45:
    db $00,$00,$10,$10,$08

thwomp_tiles_01AF4A:
    db $8E,$8E,$AE,$AE,$C8

thwomp_gfx_prop_01AF4F:
    db $03,$43,$03,$43,$03

thwomp_gfx_01AF54:
    JSR get_draw_info_bnk1_01A365           ;$01AF54 |
    LDA.w Sprite_1528,X                     ;$01AF57 |
    STA $02                                 ;$01AF5A |
    PHX                                     ;$01AF5C |
    LDX.b #$03                              ;$01AF5D |
    CMP.b #$00                              ;$01AF5F |
    BEQ .loop_01AF64                        ;$01AF61 |
    INX                                     ;$01AF63 |
.loop_01AF64:
    LDA $00                                 ;$01AF64 |
    CLC                                     ;$01AF66 |
    ADC.w thwomp_disp_x_01AF40,X            ;$01AF67 |
    STA.w $0300,Y                           ;$01AF6A |
    LDA $01                                 ;$01AF6D |
    CLC                                     ;$01AF6F |
    ADC.w thwomp_disp_y_01AF45,X            ;$01AF70 |
    STA.w $0301,Y                           ;$01AF73 |
    LDA.w thwomp_gfx_prop_01AF4F,X          ;$01AF76 |
    ORA.b SpriteYXPPCCCT_64                 ;$01AF79 |
    STA.w $0303,Y                           ;$01AF7B |
    LDA.w thwomp_tiles_01AF4A,X             ;$01AF7E |
    CPX.b #$04                              ;$01AF81 |
    BNE .CODE_01AF8F                        ;$01AF83 |\
    PHX                                     ;$01AF85 ||
    LDX $02                                 ;$01AF86 ||
    CPX.b #$02                              ;$01AF88 ||
    BNE +                                   ;$01AF8A ||\
    LDA.b #$CA                              ;$01AF8C ||/
+   PLX                                     ;$01AF8E |/
.CODE_01AF8F:                               ;        |
    STA.w $0302,Y                           ;$01AF92 |
    INY                                     ;$01AF92 |
    INY                                     ;$01AF93 |
    INY                                     ;$01AF94 |
    INY                                     ;$01AF95 |
    DEX                                     ;$01AF96 |
    BPL .loop_01AF64                        ;$01AF97 |
    PLX                                     ;$01AF99 |
    LDA.b #$04                              ;$01AF9A |
    JMP CODE_01B37E                         ;$01AF9C |

main_thwimp_01AF9F:
    LDA.w SpriteStatus_14C8,X               ;$01AF9F |
    CMP.b #!StatusNormal_08                 ;$01AFA2 |
    BNE .CODE_01B006                        ;$01AFA4 |
    LDA.b SpriteLock_9D                     ;$01AFA6 |
    BNE .CODE_01B006                        ;$01AFA8 |
    JSR handle_sprite_offscreen_01AC31      ;$01AFAA |
    JSR mario_sprite_interact_01A7E4        ;$01AFAD |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01AFB0 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01AFB3 |
    JSR sprite_layers_interaction_019140    ;$01AFB6 |
    LDA.b SpriteYSpeed_AA,X                 ;$01AFB9 |
    BMI +                                   ;$01AFBB |\
    CMP.b #$40                              ;$01AFBD ||
    BCS .CODE_01AFC8                        ;$01AFBF ||
    ADC.b #$05                              ;$01AFC1 |/
+   CLC                                     ;$01AFC3 |
    ADC.b #$03                              ;$01AFC4 |
    BRA .CODE_01AFCA                        ;$01AFC6 |

.CODE_01AFC8:
    LDA.b #$40                              ;$01AFC8 |
.CODE_01AFCA:
    STA.b SpriteYSpeed_AA,X                 ;$01AFCA |
    JSR is_touching_ceiling_018014          ;$01AFCC |
    BEQ +                                   ;$01AFCF |\
    LDA.b #$10                              ;$01AFD1 ||
    STA.b SpriteYSpeed_AA,X                 ;$01AFD3 |/
+   JSR is_on_ground_01800E                 ;$01AFD5 |
    BEQ .CODE_01B006                        ;$01AFD8 |
    JSR set_some_y_speed_019A04             ;$01AFDA |
    STZ.b SpriteXSpeed_B6,X                 ;$01AFDD |
    STZ.b SpriteYSpeed_AA,X                 ;$01AFDF |
    LDA.w SpriteStun_1540,X                 ;$01AFE1 |
    BEQ .CODE_01AFFC                        ;$01AFE4 |
    DEC A                                   ;$01AFE6 |
    BNE .CODE_01B006                        ;$01AFE7 |
    LDA.b #$A0                              ;$01AFE9 |
    STA.b SpriteYSpeed_AA,X                 ;$01AFEB |
    INC.b SpritePhase_C2,X                  ;$01AFED |
    LDA.b SpritePhase_C2,X                  ;$01AFEF |
    LSR                                     ;$01AFF1 |
    LDA.b #$10                              ;$01AFF2 |
    BCC +                                   ;$01AFF4 |\
    LDA.b #$F0                              ;$01AFF6 |/
+   STA.b SpriteXSpeed_B6,X                 ;$01AFF8 |
    BRA .CODE_01B006                        ;$01AFFA |

.CODE_01AFFC:
    LDA.b #!SFXHitHead_01                   ;$01AFFC |
    STA.w SPCIO0_1DF9                       ;$01AFFE |
    LDA.b #$40                              ;$01B001 |
    STA.w SpriteStun_1540,X                 ;$01B003 |
.CODE_01B006:
    LDA.b #$01                              ;$01B006 |
    JMP draw_4_8x8_sprite_019CF3            ;$01B008 |

init_vertical_fish_01B00B:
    JSR face_mario_01857C                   ;$01B00B |
    INC.w Sprite_151C,X                     ;$01B00E |
return_01B011:
    RTS                                     ;$01B011 |

DATA_01B012:
    db $10,$F0

init_fish_01B014:
    JSR get_player_spr_relative_x_01AD30    ;$01B014 |
    LDA.w DATA_01B012,Y                     ;$01B017 |
    STA.b SpriteXSpeed_B6,X                 ;$01B01A |
    RTS                                     ;$01B01C |

DATA_01B01D:
    db $08,$F8

DATA_01B01F:
    db $00,$00,$08,$F8

DATA_01B023:
    db $F0,$10

DATA_01B025:
    db $E0,$E8,$D0,$D8

DATA_01B029:
    db $08,$F8,$10,$F0,$04,$FC,$14,$EC
DATA_01B031:
    db $03,$0C

main_fish_01B033:
    LDA.w SpriteStatus_14C8,X               ;$01B033 |
    CMP.b #!StatusNormal_08                 ;$01B036 |
    BNE .CODE_01B03E                        ;$01B038 |
    LDA.b SpriteLock_9D                     ;$01B03A |
    BEQ .CODE_01B041                        ;$01B03C |
.CODE_01B03E
    JMP CODE_01B10A                         ;$01B03E |

.CODE_01B041
    JSR set_animation_frame_018E5F          ;$01B041 |
    LDA.w SpriteInLiquid_164A,X             ;$01B044 |
    BNE CODE_01B0A7                         ;$01B047 |
    JSR update_sprite_pos_019032            ;$01B049 |
    JSR is_touching_obj_side_018008         ;$01B04C |
    BEQ .CODE_01B054                        ;$01B04F |
    JSR flip_sprite_dir_019098              ;$01B051 |
.CODE_01B054
    JSR is_on_ground_01800E                 ;$01B054 |
    BEQ .CODE_01B09C                        ;$01B057 |
    LDA.w SpriteBuoyancy_190E               ;$01B059 |
    BEQ .CODE_01B062                        ;$01B05C |
    JSL handle_fish_water_splash_0284BC     ;$01B05E |
.CODE_01B062
    JSL get_RNG_01ACF7                      ;$01B062 |
    ADC.b Frame_13                          ;$01B066 |
    AND.b #$07                              ;$01B068 |
    TAY                                     ;$01B06A |
    LDA.w DATA_01B029,Y                     ;$01B06B |
    STA.b SpriteXSpeed_B6,X                 ;$01B06E |
    JSL get_RNG_01ACF7                      ;$01B070 |
    LDA.w RandomNumber_148D+1               ;$01B074 |
    AND.b #$03                              ;$01B077 |
    TAY                                     ;$01B079 |
    LDA.w DATA_01B025,Y                     ;$01B07A |
    STA.b SpriteYSpeed_AA,X                 ;$01B07D |
    LDA.w RandomNumber_148D                 ;$01B07F |
    AND.b #$40                              ;$01B082 |
    BNE .CODE_01B08E                        ;$01B084 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01B086 |
    EOR.b #$80                              ;$01B089 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01B08B |
.CODE_01B08E
    JSL get_RNG_01ACF7                      ;$01B08E |
    LDA.w RandomNumber_148D                 ;$01B092 |
    AND.b #$80                              ;$01B095 |
    BNE .CODE_01B09C                        ;$01B097 |
    JSR update_direction_019A15             ;$01B099 |
.CODE_01B09C
    LDA.w SpriteAnimation_1602,X            ;$01B09C |
    CLC                                     ;$01B09F |
    ADC.b #$02                              ;$01B0A0 |
    STA.w SpriteAnimation_1602,X            ;$01B0A2 |
    BRA CODE_01B0EA                         ;$01B0A5 |

CODE_01B0A7:
    JSR sprite_layers_interaction_019140    ;$01B0A7 |
    JSR update_direction_019A15             ;$01B0AA |
    ASL.w SpriteYXPPCCCT_15F6,X             ;$01B0AD |
    LSR.w SpriteYXPPCCCT_15F6,X             ;$01B0B0 |
    LDA.w SpriteBlocked_1588,X              ;$01B0B3 |
    LDY.w Sprite_151C,X                     ;$01B0B6 |
    AND.w DATA_01B031,Y                     ;$01B0B9 |
    BNE CODE_01B0C3                         ;$01B0BC |
    LDA.w SpriteStun_1540,X                 ;$01B0BE |
    BNE CODE_01B0CA                         ;$01B0C1 |
CODE_01B0C3:
    LDA.b #$80                              ;$01B0C3 |
    STA.w SpriteStun_1540,X                 ;$01B0C5 |
    INC.b SpritePhase_C2,X                  ;$01B0C8 |
CODE_01B0CA:
    LDA.b SpritePhase_C2,X                  ;$01B0CA |
    AND.b #$01                              ;$01B0CC |
    TAY                                     ;$01B0CE |
    LDA.w Sprite_151C,X                     ;$01B0CF |
    BEQ CODE_01B0D6                         ;$01B0D2 |
    INY                                     ;$01B0D4 |
    INY                                     ;$01B0D5 |
CODE_01B0D6:
    LDA.w DATA_01B01D,Y                     ;$01B0D6 |
    STA.b SpriteXSpeed_B6,X                 ;$01B0D9 |
    LDA.w DATA_01B01F,Y                     ;$01B0DB |
    STA.b SpriteYSpeed_AA,X                 ;$01B0DE |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01B0E0 |
    AND.b #$0C                              ;$01B0E3 |
    BNE CODE_01B0EA                         ;$01B0E5 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01B0E7 |
CODE_01B0EA:
    JSR subsprite_sprite_interact_01A40D    ;$01B0EA |
    JSR mario_sprite_interact_01A7E4        ;$01B0ED |
    BCC CODE_01B10A                         ;$01B0F0 |
    LDA.w SpriteInLiquid_164A,X             ;$01B0F2 |
    BEQ CODE_01B107                         ;$01B0F5 |
    LDA.w StarTimer_1490                    ;$01B0F7 |
    BNE CODE_01B107                         ;$01B0FA |
    LDA.w RidingYoshi_187A                  ;$01B0FC |
    BNE CODE_01B10A                         ;$01B0FF |
    JSL hurt_mario_00F5B7                   ;$01B101 |
    BRA CODE_01B10A                         ;$01B105 |

CODE_01B107:
    JSR kick_kill_sprite_01B12A             ;$01B107 |
CODE_01B10A:
    LDA.w SpriteAnimation_1602,X            ;$01B10A |
    LSR                                     ;$01B10D |
    EOR.b #$01                              ;$01B10E |
    STA $00                                 ;$01B110 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01B112 |
    AND.b #$FE                              ;$01B115 |
    ORA $00                                 ;$01B117 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01B119 |
    JSR draw_16x16_sprite_019F0D            ;$01B11C |
    JSR handle_sprite_offscreen_01AC31      ;$01B11F |
    LSR.w SpriteYXPPCCCT_15F6,X             ;$01B122 |
    SEC                                     ;$01B125 |
    ROL.w SpriteYXPPCCCT_15F6,X             ;$01B126 |
    RTS                                     ;$01B129 |

kick_kill_sprite_01B12A:
    LDA.b #$10                              ;$01B12A |
    STA.w KickTimer_149A                    ;$01B12C |
    LDA.b #!SFXKickShell_03                 ;$01B12F |
    STA.w SPCIO0_1DF9                       ;$01B131 |
    JSR get_player_spr_relative_x_01AD30    ;$01B134 |
    LDA.w DATA_01B023,Y                     ;$01B137 |
    STA.b SpriteXSpeed_B6,X                 ;$01B13A |
    LDA.b #$E0                              ;$01B13C |
    STA.b SpriteYSpeed_AA,X                 ;$01B13E |
    LDA.b #!StatusFall_02                   ;$01B140 |
    STA.w SpriteStatus_14C8,X               ;$01B142 |
    STY.b PlayerDir_76                      ;$01B145 |
    LDA.b #$01                              ;$01B147 |
    JSL give_points_02ACE5                  ;$01B149 |
    RTS                                     ;$01B14D |

try_create_sparkle_01B14E:
    LDA.b Frame_13                          ;$01B14E |
    AND.b #$03                              ;$01B150 |
try_create_sparkle_01B152:
    ORA.w SpriteOffscreenVert_186C,X        ;$01B152 |
    ORA.b SpriteLock_9D                     ;$01B155 |
    BNE .return_01B191                      ;$01B157 |
    JSL get_RNG_01ACF7                      ;$01B159 |
    AND.b #$0F                              ;$01B15D |
    CLC                                     ;$01B15F |
    LDY.b #$00                              ;$01B160 |
    ADC.b #$FC                              ;$01B162 |
    BPL +                                   ;$01B164 |
    DEY                                     ;$01B166 |
+   CLC                                     ;$01B167 |
    ADC.b SpriteXPosLow_E4,X                ;$01B168 |
    STA $02                                 ;$01B16A |
    TYA                                     ;$01B16C |
    ADC.w SpriteXPosHigh_14E0,X             ;$01B16D |
    PHA                                     ;$01B170 |
    LDA $02                                 ;$01B171 |
    CMP.b Layer1XPos_1A                     ;$01B173 |
    PLA                                     ;$01B175 |
    SBC.b Layer1XPos_1A+1                   ;$01B176 |
    BNE .return_01B191                      ;$01B178 |
    LDA.w RandomNumber_148D+1               ;$01B17A |
    AND.b #$0F                              ;$01B17D |
    CLC                                     ;$01B17F |
    ADC.b #$FE                              ;$01B180 |
    ADC.b SpriteYPosLow_D8,X                ;$01B182 |
    STA $00                                 ;$01B184 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01B186 |
    ADC.b #$00                              ;$01B189 |
    STA $01                                 ;$01B18B |
    JSL create_sparkle_if_free_0285BA       ;$01B18D |
.return_01B191:
    RTS                                     ;$01B191 |

main_generated_fish_01B192:
    JSR CODE_01B209                         ;$01B192 |
    LDA.b SpriteLock_9D                     ;$01B195 |
    BNE return_01B1B0                       ;$01B197 |
    JSR set_animation_frame_018E5F          ;$01B199 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01B19C |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01B19F |
    JSR sprite_layers_interaction_019140    ;$01B1A2 |
    LDA.b SpriteYSpeed_AA,X                 ;$01B1A5 |
    CMP.b #$20                              ;$01B1A7 |
    BPL CODE_01B1AE                         ;$01B1A9 |
    CLC                                     ;$01B1AB |
    ADC.b #$01                              ;$01B1AC |
CODE_01B1AE:
    STA.b SpriteYSpeed_AA,X                 ;$01B1AE |
return_01B1B0:
    RTS                                     ;$01B1B0 |

DATA_01B1B1:
    db $D0,$D0,$B0

main_jumping_fish_01B1B3:
    LDA.b SpriteLock_9D                     ;$01B1B4 |
    BNE CODE_01B209                         ;$01B1B6 |
    LDA.w SpriteInLiquid_164A,X             ;$01B1B8 |
    STA.w Sprite_151C,X                     ;$01B1BB |
    JSR update_sprite_pos_019032            ;$01B1BE |
    LDA.w SpriteInLiquid_164A,X             ;$01B1C1 |
    BEQ CODE_01B1EA                         ;$01B1C4 |
    LDA.b SpritePhase_C2,X                  ;$01B1C6 |
    CMP.b #$03                              ;$01B1C8 |
    BEQ CODE_01B1DE                         ;$01B1CA |
    INC.b SpritePhase_C2,X                  ;$01B1CC |
    TAY                                     ;$01B1CE |
    LDA.w DATA_01B1B1,Y                     ;$01B1CF |
    STA.b SpriteYSpeed_AA,X                 ;$01B1D2 |
    LDA.b #$10                              ;$01B1D4 |
    STA.w SpriteStun_1540,X                 ;$01B1D6 |
    STZ.w SpriteInLiquid_164A,X             ;$01B1D9 |
    BRA CODE_01B206                         ;$01B1DC |

CODE_01B1DE:
    DEC.b SpriteYSpeed_AA,X                 ;$01B1DE |
    LDA.b Frame_13                          ;$01B1E0 |
    AND.b #$03                              ;$01B1E2 |
    BNE CODE_01B1E8                         ;$01B1E4 |
    DEC.b SpriteYSpeed_AA,X                 ;$01B1E6 |
CODE_01B1E8:
    BRA CODE_01B206                         ;$01B1E8 |

CODE_01B1EA:
    INC.w SpriteAnimationTimer_1570,X       ;$01B1EA |
    INC.w SpriteAnimationTimer_1570,X       ;$01B1ED |
    CMP.w Sprite_151C,X                     ;$01B1F0 |
    BEQ CODE_01B206                         ;$01B1F3 |
    LDA.b #$10                              ;$01B1F5 |
    STA.w SpriteStun_1540,X                 ;$01B1F7 |
    LDA.b SpritePhase_C2,X                  ;$01B1FA |
    CMP.b #$03                              ;$01B1FC |
    BNE CODE_01B206                         ;$01B1FE |
    STZ.b SpritePhase_C2,X                  ;$01B200 |
    LDA.b #$D0                              ;$01B202 |
    STA.b SpriteYSpeed_AA,X                 ;$01B204 |
CODE_01B206:
    JSR set_animation_frame_018E5F          ;$01B206 |
CODE_01B209:
    JSR sprite_vs_sprite_or_mario_018FC1    ;$01B209 |
    JSR update_direction_019A15             ;$01B20C |
    JMP CODE_01B10A                         ;$01B20F |

DATA_01B212:
    db $08,$F8,$10,$F0

init_float_spk_ball_01B216:
    JSR face_mario_01857C                   ;$01B216 |
    LDY.w SpriteDir_157C,X                  ;$01B219 |
    LDA.b SpriteXPosLow_E4,X                ;$01B21C |
    AND.b #$10                              ;$01B21E |
    BEQ CODE_01B224                         ;$01B220 |
    INY                                     ;$01B222 |
    INY                                     ;$01B223 |
CODE_01B224:
    LDA.w DATA_01B212,Y                     ;$01B224 |
    STA.b SpriteXSpeed_B6,X                 ;$01B227 |
    BRA init_floating_plat_01B236           ;$01B229 |

init_falling_plat_01B22B:
    INC.w SpriteAnimation_1602,X            ;$01B22B |
init_orange_plat_01B22E:
    LDA.w SpriteBuoyancy_190E               ;$01B22E |
    BNE init_floating_plat_01B236           ;$01B231 |
    INC.b SpritePhase_C2,X                  ;$01B233 |
    RTS                                     ;$01B235 |

init_floating_plat_01B236:
    LDA.b #$03                              ;$01B236 |
    STA.w Sprite_151C,X                     ;$01B238 |
CODE_01B23B:
    JSR sprite_layers_interaction_019140    ;$01B23B |
    LDA.w SpriteInLiquid_164A,X             ;$01B23E |
    BNE return_01B25D                       ;$01B241 |
    DEC.w Sprite_151C,X                     ;$01B243 |
    BMI CODE_01B262                         ;$01B246 |
    LDA.b SpriteYPosLow_D8,X                ;$01B248 |
    CLC                                     ;$01B24A |
    ADC.b #$08                              ;$01B24B |
    STA.b SpriteYPosLow_D8,X                ;$01B24D |
    LDA.w SpriteYPosHigh_14D4,X             ;$01B24F |
    ADC.b #$00                              ;$01B252 |
    STA.w SpriteYPosHigh_14D4,X             ;$01B254 |
    CMP.b #$02                              ;$01B257 |
    BCS return_01B25D                       ;$01B259 |
    BRA CODE_01B23B                         ;$01B25B |

return_01B25D:
    RTS                                     ;$01B25D |

init_checkerboard_plat_01B25E:
    INC.w SpriteAnimation_1602,X            ;$01B25E |
    RTS                                     ;$01B261 |

CODE_01B262:
    LDA.b #!StatusInit_01                   ;$01B262 |
    STA.w SpriteStatus_14C8,X               ;$01B264 |
return_01B267:
    RTS                                     ;$01B267 |

DATA_01B268:
    db $FF,$01

DATA_01B26A:
    db $F0,$10

; Sprites 55..58
main_moving_platforms_01B26C:
    JSR CODE_01B2D1                         ;$01B26C |
    LDA.b SpriteLock_9D                     ;$01B26F |\
    BNE .return_01B2C2                      ;$01B271 |/ return if sprites are locked
    LDA.w SpriteStun_1540,X                 ;$01B273 | timer to pause before applying acceleration again
    BNE .CODE_01B2A5                        ;$01B276 |\ skip if has timer
    INC.b SpritePhase_C2,X                  ;$01B278 ||
    LDA.b SpritePhase_C2,X                  ;$01B27A ||
    AND.b #$03                              ;$01B27C ||
    BNE .CODE_01B2A5                        ;$01B27E ||
    LDA.w Sprite_151C,X                     ;$01B280 ||
    AND.b #$01                              ;$01B283 ||
    TAY                                     ;$01B285 ||
    LDA.b SpriteYSpeed_AA,X                 ;$01B286 ||
    CLC                                     ;$01B288 ||
    ADC.w DATA_01B268,Y                     ;$01B289 ||
    STA.b SpriteYSpeed_AA,X                 ;$01B28C ||
    STA.b SpriteXSpeed_B6,X                 ;$01B28E ||
    CMP.w DATA_01B26A,Y                     ;$01B290 ||
    BNE .CODE_01B2A5                        ;$01B293 ||
    INC.w Sprite_151C,X                     ;$01B295 ||
    LDA.b #$18                              ;$01B298 ||
    LDY.b SpriteNumber_9E,X                 ;$01B29A ||
    CPY.b #!CheckerboardPlatH_55            ;$01B29C ||
    BNE +                                   ;$01B29E ||\
    LDA.b #$08                              ;$01B2A0 ||/
+   STA.w SpriteStun_1540,X                 ;$01B2A2 |/
.CODE_01B2A5
    LDA.b SpriteNumber_9E,X                 ;$01B2A5 |
    CMP.b #!CheckerboardPlatV_57            ;$01B2A7 |
    BCS .CODE_01B2B0                        ;$01B2A9 |\
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01B2AB ||
    BRA .CODE_01B2B6                        ;$01B2AE |/

.CODE_01B2B0
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01B2B0 |
    STZ.w SpriteXMovement_1491              ;$01B2B3 |
.CODE_01B2B6
    LDA.w SpriteXMovement_1491              ;$01B2B6 |
    STA.w Sprite_1528,X                     ;$01B2B9 |
    JSR player_solid_spr_interact_01B457    ;$01B2BC |
    JSR handle_special_spr_offscreen_01AC2B ;$01B2BF |
.return_01B2C2
    RTS                                     ;$01B2C2 |

DATA_01B2C3:
    db $00,$01,$00,$01,$00,$00,$00,$00
    db $01,$01,$00,$00,$00,$00

CODE_01B2D1:
    LDA.b SpriteNumber_9E,X                 ;$01B2D1 |
    SEC                                     ;$01B2D3 |
    SBC.b #!CheckerboardPlatH_55            ;$01B2D4 |
    TAY                                     ;$01B2D6 |
    LDA.w DATA_01B2C3,Y                     ;$01B2D7 |
    BEQ CODE_01B2DF                         ;$01B2DA |
    JMP CODE_01B395                         ;$01B2DC |

CODE_01B2DF:
    JSR get_draw_info_bnk1_01A365           ;$01B2DF |
    LDA.w SpriteAnimation_1602,X            ;$01B2E2 |
    STA $01                                 ;$01B2E5 |
    LDA.b SpriteYPosLow_D8,X                ;$01B2E7 |
    SEC                                     ;$01B2E9 |
    SBC.b Layer1YPos_1C                     ;$01B2EA |
    STA.w $0301,Y                           ;$01B2EC |
    STA.w $0305,Y                           ;$01B2EF |
    STA.w $0309,Y                           ;$01B2F2 |
    LDX $01                                 ;$01B2F5 |
    BEQ CODE_01B2FF                         ;$01B2F7 |
    STA.w $030D,Y                           ;$01B2F9 |
    STA.w $0311,Y                           ;$01B2FC |
CODE_01B2FF:
    LDX.w CurrentSprite_15E9                ;$01B2FF |
    LDA.b SpriteXPosLow_E4,X                ;$01B302 |
    SEC                                     ;$01B304 |
    SBC.b Layer1XPos_1A                     ;$01B305 |
    STA.w $0300,Y                           ;$01B307 |
    CLC                                     ;$01B30A |
    ADC.b #$10                              ;$01B30B |
    STA.w $0304,Y                           ;$01B30D |
    CLC                                     ;$01B310 |
    ADC.b #$10                              ;$01B311 |
    STA.w $0308,Y                           ;$01B313 |
    LDX $01                                 ;$01B316 |
    BEQ CODE_01B326                         ;$01B318 |
    CLC                                     ;$01B31A |
    ADC.b #$10                              ;$01B31B |
    STA.w $030C,Y                           ;$01B31D |
    CLC                                     ;$01B320 |
    ADC.b #$10                              ;$01B321 |
    STA.w $0310,Y                           ;$01B323 |
CODE_01B326:
    LDX.w CurrentSprite_15E9                ;$01B326 |
    LDA $01                                 ;$01B329 |
    BEQ CODE_01B344                         ;$01B32B |
    LDA.b #$EA                              ;$01B32D |
    STA.w $0302,Y                           ;$01B32F |
    LDA.b #$EB                              ;$01B332 |
    STA.w $0306,Y                           ;$01B334 |
    STA.w $030A,Y                           ;$01B337 |
    STA.w $030E,Y                           ;$01B33A |
    LDA.b #$EC                              ;$01B33D |
    STA.w $0312,Y                           ;$01B33F |
    BRA CODE_01B359                         ;$01B342 |

CODE_01B344:
    LDA.b #$60                              ;$01B344 |
    STA.w $0302,Y                           ;$01B346 |
    LDA.b #$61                              ;$01B349 |
    STA.w $0306,Y                           ;$01B34B |
    STA.w $030A,Y                           ;$01B34E |
    STA.w $030E,Y                           ;$01B351 |
    LDA.b #$62                              ;$01B354 |
    STA.w $0312,Y                           ;$01B356 |
CODE_01B359:
    LDA.b SpriteYXPPCCCT_64                 ;$01B359 |
    ORA.w SpriteYXPPCCCT_15F6,X             ;$01B35B |
    STA.w $0303,Y                           ;$01B35E |
    STA.w $0307,Y                           ;$01B361 |
    STA.w $030B,Y                           ;$01B364 |
    STA.w $030F,Y                           ;$01B367 |
    STA.w $0313,Y                           ;$01B36A |
    LDA $01                                 ;$01B36D |
    BNE CODE_01B376                         ;$01B36F |
    LDA.b #$62                              ;$01B371 |
    STA.w $030A,Y                           ;$01B373 |
CODE_01B376:
    LDA.b #$04                              ;$01B376 |
    LDY $01                                 ;$01B378 |
    BNE CODE_01B37E                         ;$01B37A |
    LDA.b #$02                              ;$01B37C |
CODE_01B37E:
    LDY.b #$02                              ;$01B37E |
    JMP finish_OAM_write_01B7BB             ;$01B380 |

diag_plat_tiles_01B383:
    db $CB,$E4,$CC,$E5,$CC,$E5,$CC,$E4
    db $CB

fly_rock_plat_tiles_01B38C:
    db $85,$88,$86,$89,$86,$89,$86,$88
    db $85

CODE_01B395:
    JSR get_draw_info_bnk1_01A365           ;$01B395 |
    PHY                                     ;$01B398 |
    LDY.b #$00                              ;$01B399 |
    LDA.b SpriteNumber_9E,X                 ;$01B39B |
    CMP.b #!LargeOrangePlat_5E              ;$01B39D |
    BNE CODE_01B3A2                         ;$01B39F |
    INY                                     ;$01B3A1 |
CODE_01B3A2:
    STY $00                                 ;$01B3A2 |
    PLY                                     ;$01B3A4 |
    LDA.b SpriteYPosLow_D8,X                ;$01B3A5 |
    SEC                                     ;$01B3A7 |
    SBC.b Layer1YPos_1C                     ;$01B3A8 |
    STA.w $0301,Y                           ;$01B3AA |
    STA.w $0309,Y                           ;$01B3AD |
    STA.w $0311,Y                           ;$01B3B0 |
    LDX $00                                 ;$01B3B3 |
    BEQ CODE_01B3BD                         ;$01B3B5 |
    STA.w $0319,Y                           ;$01B3B7 |
    STA.w $0321,Y                           ;$01B3BA |
CODE_01B3BD:
    CLC                                     ;$01B3BD |
    ADC.b #$10                              ;$01B3BE |
    STA.w $0305,Y                           ;$01B3C0 |
    STA.w $030D,Y                           ;$01B3C3 |
    LDX $00                                 ;$01B3C6 |
    BEQ CODE_01B3D0                         ;$01B3C8 |
    STA.w $0315,Y                           ;$01B3CA |
    STA.w $031D,Y                           ;$01B3CD |
CODE_01B3D0:
    LDA.b #$08                              ;$01B3D0 |
    LDX $00                                 ;$01B3D2 |
    BNE CODE_01B3D8                         ;$01B3D4 |
    LDA.b #$04                              ;$01B3D6 |
CODE_01B3D8:
    STA $01                                 ;$01B3D8 |
    DEC A                                   ;$01B3DA |
    STA $02                                 ;$01B3DB |
    LDX.w CurrentSprite_15E9                ;$01B3DD |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01B3E0 |
    STA $03                                 ;$01B3E3 |
    LDA.b SpriteNumber_9E,X                 ;$01B3E5 |
    CMP.b #!FloatingBrownPlat_5B            ;$01B3E7 |
    LDA.b #$00                              ;$01B3E9 |
    BCS CODE_01B3EF                         ;$01B3EB |
    LDA.b #$09                              ;$01B3ED |
CODE_01B3EF:
    PHA
    LDA.b SpriteXPosLow_E4,X                ;$01B3F0 |
    SEC                                     ;$01B3F2 |
    SBC.b Layer1XPos_1A                     ;$01B3F3 |
    PLX                                     ;$01B3F5 |
CODE_01B3F6:
    STA.w $0300,Y                           ;$01B3F6 |
    CLC                                     ;$01B3F9 |
    ADC.b #$08                              ;$01B3FA |
    PHA                                     ;$01B3FC |
    LDA.w diag_plat_tiles_01B383,X          ;$01B3FD |
    STA.w $0302,Y                           ;$01B400 |
    LDA.b SpriteYXPPCCCT_64                 ;$01B403 |
    ORA $03                                 ;$01B405 |
    PHX                                     ;$01B407 |
    LDX $01                                 ;$01B408 |
    CPX $02                                 ;$01B40A |
    PLX                                     ;$01B40C |
    BCS CODE_01B411                         ;$01B40D |
    ORA.b #$40                              ;$01B40F |
CODE_01B411:
    STA.w $0303,Y                           ;$01B411 |
    PLA                                     ;$01B414 |
    INY                                     ;$01B415 |
    INY                                     ;$01B416 |
    INY                                     ;$01B417 |
    INY                                     ;$01B418 |
    INX                                     ;$01B419 |
    DEC $01                                 ;$01B41A |
    BPL CODE_01B3F6                         ;$01B41C |
    LDX.w CurrentSprite_15E9                ;$01B41E |
    LDY.w SpriteOAMIndex_15EA,X             ;$01B421 |
    LDA $00                                 ;$01B424 |
    BNE CODE_01B444                         ;$01B426 |
    LDA.b SpriteNumber_9E,X                 ;$01B428 |
    CMP.b #!FloatingBrownPlat_5B            ;$01B42A |
    BCS CODE_01B43A                         ;$01B42C |
    LDA.b #$85                              ;$01B42E |
    STA.w $0312,Y                           ;$01B430 |
    LDA.b #$88                              ;$01B433 |
    STA.w $030E,Y                           ;$01B435 |
    BRA CODE_01B444                         ;$01B438 |

CODE_01B43A:
    LDA.b #$CB                              ;$01B43A |
    STA.w $0312,Y                           ;$01B43C |
    LDA.b #$E4                              ;$01B43F |
    STA.w $030E,Y                           ;$01B441 |
CODE_01B444:
    LDA.b #$08                              ;$01B444 |
    LDY $00                                 ;$01B446 |
    BNE CODE_01B44C                         ;$01B448 |
    LDA.b #$04                              ;$01B44A |
CODE_01B44C:
    JMP CODE_01B37E                         ;$01B44C |

; Output: Carry set if the player is standing on top of the sprite; clear otherwise
player_solid_spr_interact_01B44F:
    PHB
    PHK                                     ;$01B450 |
    PLB                                     ;$01B451 |
    JSR player_solid_spr_interact_01B457    ;$01B452 |
    PLB                                     ;$01B455 |
    RTL                                     ;$01B456 |

; Output: Carry set if the player is standing on top of the sprite; clear otherwise
player_solid_spr_interact_01B457:
    JSR try_player_spr_collision_01A7F7     ;$01B457 |
    BCC .return_not_on_top_01B4B2           ;$01B45A |
    LDA.b SpriteYPosLow_D8,X                ;$01B45C |
    SEC                                     ;$01B45E |
    SBC.b Layer1YPos_1C                     ;$01B45F |
    STA $00                                 ;$01B461 | $00: sprite Y position relative to the screen
    LDA.b PlayerYPosScrRel_80               ;$01B463 |
    CLC                                     ;$01B465 |
    ADC.b #$18                              ;$01B466 |
    CMP $00                                 ;$01B468 |\
    BPL .beneath_or_inside_sprite_01B4B4    ;$01B46A |/ branch if player's feet reach sprite top
    LDA.b PlayerYSpeed_7D                   ;$01B46C |\
    BMI .return_not_on_top_01B4B2           ;$01B46E |/ return if player is moving upward
    LDA.b PlayerBlocked_77                  ;$01B470 |\
    AND.b #!Block_Top_08                    ;$01B472 ||
    BNE .return_not_on_top_01B4B2           ;$01B474 |/ return if top-block flag is set
    LDA.b #$10                              ;$01B476 | otherwise, player in onto sprite:
    STA.b PlayerYSpeed_7D                   ;$01B478 | set downward speed
    LDA.b #$01                              ;$01B47A |
    STA.w OnSolidSprite_1471                ;$01B47C | set on sprite flag
    LDA.b #$1F                              ;$01B47F |
    LDY.w RidingYoshi_187A                  ;$01B481 |
    BEQ +                                   ;$01B484 |\ skip larger offset if not riding Yoshi
    LDA.b #$2F                              ;$01B486 |/
+   STA $01                                 ;$01B488 | $01: vertical offset from sprite to player
    LDA.b SpriteYPosLow_D8,X                ;$01B48A |
    SEC                                     ;$01B48C |
    SBC $01                                 ;$01B48D |
    STA.b PlayerYPos_96                     ;$01B48F |
    LDA.w SpriteYPosHigh_14D4,X             ;$01B491 |
    SBC.b #$00                              ;$01B494 |
    STA.b PlayerYPos_96+1                   ;$01B496 |
    LDA.b PlayerBlocked_77                  ;$01B498 |
    AND.b #!Block_Sides_03                  ;$01B49A |
    BNE .return_not_on_top_01B4B0           ;$01B49C |\ return if player is blocked at a side
    LDY.b #$00                              ;$01B49E || Y: displacement high byte ($00 or $FF)
    LDA.w Sprite_1528,X                     ;$01B4A0 || get sprite X displacement
    BPL +                                   ;$01B4A3 ||\ skip sign extension for nonnegative sprite X movement
    DEY                                     ;$01B4A5 ||/
+   CLC                                     ;$01B4A6 ||
    ADC.b PlayerXPos_94                     ;$01B4A7 ||
    STA.b PlayerXPos_94                     ;$01B4A9 ||
    TYA                                     ;$01B4AB ||
    ADC.b PlayerXPos_94+1                   ;$01B4AC ||
    STA.b PlayerXPos_94+1                   ;$01B4AE |/
.return_not_on_top_01B4B0
    SEC                                     ;$01B4B0 |
    RTS                                     ;$01B4B1 |

.return_not_on_top_01B4B2
    CLC                                     ;$01B4B2 |
    RTS                                     ;$01B4B3 |

.beneath_or_inside_sprite_01B4B4
    LDA.w wcdj5sDp_190F,X                   ;$01B4B4 |
    LSR                                     ;$01B4B7 |\ get Make platform passable from below tweaker
    BCS .return_not_on_top_01B4B2           ;$01B4B8 |/ return not on top of sprite if tweaker is set
    LDA.b #$00                              ;$01B4BA | A: player height offset for overlap check
    LDY.b PlayerIsDucking_73                ;$01B4BC |
    BNE +                                   ;$01B4BE |\ use 8px offset if ducking
    LDY.b Powerup_19                        ;$01B4C0 ||
    BNE ++                                  ;$01B4C2 || branch if player is big
+   LDA.b #$08                              ;$01B4C4 |/ use 8px offset for small or ducking Mario
++  LDY.w RidingYoshi_187A                  ;$01B4C6 |
    BEQ +                                   ;$01B4C9 |\ skip Yoshi height offset if not riding
    ADC.b #$08                              ;$01B4CB |/ add Yoshi height offset
+   CLC                                     ;$01B4CD |
    ADC.b PlayerYPosScrRel_80               ;$01B4CE |
    CMP $00                                 ;$01B4D0 |\
    BCC push_player_to_sprite_side_01B505   ;$01B4D2 |/ branch if adjusted player Y is above sprite top
    LDA.b PlayerYSpeed_7D                   ;$01B4D4 |\
    BPL return_not_on_top_01B4F7            ;$01B4D6 |/ return if player is not moving upward
    LDA.b #$10                              ;$01B4D8 |
    STA.b PlayerYSpeed_7D                   ;$01B4DA |
    LDA.b SpriteNumber_9E,X                 ;$01B4DC |
    CMP.b #!FlyingBlockL_83                 ;$01B4DE |
    BCC play_head_hit_sfx_01B4F2            ;$01B4E0 | branch if sprite ID is below Flying Block
hit_flying_block_01B4E2:
    LDA.b #$0F                              ;$01B4E2 |
    STA.w SpriteSprContact_1564,X           ;$01B4E4 |
    LDA.b SpritePhase_C2,X                  ;$01B4E7 |
    BNE play_head_hit_sfx_01B4F2            ;$01B4E9 |\ skip phase update if sprite phase is nonzero
    INC.b SpritePhase_C2,X                  ;$01B4EB ||
    LDA.b #$10                              ;$01B4ED ||
    STA.w SpriteLava_1558,X                 ;$01B4EF |/
play_head_hit_sfx_01B4F2:
    LDA.b #!SFXHitHead_01                   ;$01B4F2 |
    STA.w SPCIO0_1DF9                       ;$01B4F4 | play Hit head SFX
return_not_on_top_01B4F7:
    CLC                                     ;$01B4F7 |
    RTS                                     ;$01B4F8 |

side_push_x_low_01B4F9:                     ;$01B4F9 | Low X offsets to move the player beside the sprite.
    db $0E,$F1                              ;        | 0/1 = one-tile sprites
    db $10,$E0                              ;        | 2/3 = Reznor
    db $1F,$F1                              ;        | 4/5 = Hammer Brother Blocks, Castle Block, Flat Switch, Growing Pipe

side_push_x_high_01B4FF:                    ;$01B4FF | High X offsets to move the player beside the sprite.
    db $00,$FF
    db $00,$FF
    db $00,$FF

push_player_to_sprite_side_01B505:          ;        | move player beside the sprite
    JSR get_player_spr_relative_x_01AD30    ;$01B505 | Y: 00 = player is at or to the right of the sprite
    LDA.b SpriteNumber_9E,X                 ;$01B508 |    01 = player is to the left of the sprite
    CMP.b #!Reznor_A9                       ;$01B50A |
    BEQ .reznor_side_push_offset_01B520     ;$01B50C |\ compute Y from sprite number
    CMP.b #!HammerBrotherBlocks_9C          ;$01B50E ||
    BEQ +                                   ;$01B510 ||
    CMP.b #!CastleBlock_BB                  ;$01B512 ||
    BEQ +                                   ;$01B514 ||
    CMP.b #!FlatSwitch_60                   ;$01B516 ||
    BEQ +                                   ;$01B518 ||
    CMP.b #!GrowingPipe_49                  ;$01B51A ||
    BNE .select_side_push_offset_01B522     ;$01B51C |/
+   INY                                     ;$01B51E |
    INY                                     ;$01B51F |
.reznor_side_push_offset_01B520
    INY                                     ;$01B520 |
    INY                                     ;$01B521 |
.select_side_push_offset_01B522
    LDA.w side_push_x_low_01B4F9,Y          ;$01B522 |
    CLC                                     ;$01B525 |
    ADC.b SpriteXPosLow_E4,X                ;$01B526 |
    STA.b PlayerXPos_94                     ;$01B528 |
    LDA.w side_push_x_high_01B4FF,Y         ;$01B52A |
    ADC.w SpriteXPosHigh_14E0,X             ;$01B52D |
    STA.b PlayerXPos_94+1                   ;$01B530 |
    STZ.b PlayerXSpeed_7B                   ;$01B532 |
    CLC                                     ;$01B534 | return not on top of sprite
    RTS                                     ;$01B535 |

main_large_orange_plat_01B536:
    LDA.b SpritePhase_C2,X                  ;$01B536 |
    BEQ main_floating_plats_01B563          ;$01B538 |
    JSR CODE_01B2D1                         ;$01B53A |
    LDA.b SpriteLock_9D                     ;$01B53D |
    BNE return_01B558                       ;$01B53F |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01B541 |
    LDA.w SpriteXMovement_1491              ;$01B544 |
    STA.w Sprite_1528,X                     ;$01B547 |
    JSR player_solid_spr_interact_01B457    ;$01B54A |
    BCC return_01B558                       ;$01B54D |
    LDA.b #$01                              ;$01B54F |
    STA.w BGFastScrollActive_1B9A           ;$01B551 |
    LDA.b #$08                              ;$01B554 |
    STA.b SpriteXSpeed_B6,X                 ;$01B556 |
return_01B558:
    RTS                                     ;$01B558 |

main_floating_spike_ball_01B558:
    LDA.w SpriteStatus_14C8,X               ;$01B559 |
    CMP.b #!StatusNormal_08                 ;$01B55C |
    BEQ main_floating_plats_01B563          ;$01B55E |
    JMP CODE_01B666                         ;$01B560 |

main_floating_plats_01B563:
    LDA.b SpriteLock_9D                     ;$01B563 |
    BEQ CODE_01B56A                         ;$01B565 |
    JMP CODE_01B64E                         ;$01B567 |

CODE_01B56A:
    LDA.w SpriteBlocked_1588,X              ;$01B56A |
    AND.b #$0C                              ;$01B56D |
    BNE CODE_01B574                         ;$01B56F |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01B571 |
CODE_01B574:
    STZ.w SpriteXMovement_1491              ;$01B574 |
    LDA.b SpriteNumber_9E,X                 ;$01B577 |
    CMP.b #!SpikeBall_A4                    ;$01B579 |
    BNE CODE_01B580                         ;$01B57B |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01B57D |
CODE_01B580:
    LDA.b SpriteYSpeed_AA,X                 ;$01B580 |
    CMP.b #$40                              ;$01B582 |
    BPL CODE_01B588                         ;$01B584 |
    INC.b SpriteYSpeed_AA,X                 ;$01B586 |
CODE_01B588:
    LDA.w SpriteInLiquid_164A,X             ;$01B588 |
    BEQ CODE_01B5A6                         ;$01B58B |
    LDY.b #$F8                              ;$01B58D |
    LDA.b SpriteNumber_9E,X                 ;$01B58F |
    CMP.b #!SmallOrangePlat_5D              ;$01B591 |
    BCC CODE_01B597                         ;$01B593 |
    LDY.b #$FC                              ;$01B595 |
CODE_01B597:
    STY $00                                 ;$01B597 |
    LDA.b SpriteYSpeed_AA,X                 ;$01B599 |
    BPL CODE_01B5A1                         ;$01B59B |
    CMP $00                                 ;$01B59D |
    BCC CODE_01B5A6                         ;$01B59F |
CODE_01B5A1:
    SEC                                     ;$01B5A1 |
    SBC.b #$02                              ;$01B5A2 |
    STA.b SpriteYSpeed_AA,X                 ;$01B5A4 |
CODE_01B5A6:
    LDA.b PlayerYSpeed_7D                   ;$01B5A6 |
    PHA                                     ;$01B5A8 |
    LDA.b SpriteNumber_9E,X                 ;$01B5A9 |
    CMP.b #!SpikeBall_A4                    ;$01B5AB |
    BNE CODE_01B5B5                         ;$01B5AD |
    JSR mario_sprite_interact_01A7E4        ;$01B5AF |
    CLC                                     ;$01B5B2 |
    BRA CODE_01B5B8                         ;$01B5B3 |

CODE_01B5B5:
    JSR player_solid_spr_interact_01B457    ;$01B5B5 |
CODE_01B5B8:
    PLA
    STA $00                                 ;$01B5B9 |
    STZ.w PlayerOnPlatform_185E             ;$01B5BB |
    BCC .CODE_01B5E7                        ;$01B5BE |
    LDA.b SpriteNumber_9E,X                 ;$01B5C0 |
    CMP.b #!SmallOrangePlat_5D              ;$01B5C2 |
    BCC .CODE_01B5DA                        ;$01B5C4 |
    LDY.b #$03                              ;$01B5C6 |
    LDA.b Powerup_19                        ;$01B5C8 |
    BNE .CODE_01B5CD                        ;$01B5CA |
    DEY                                     ;$01B5CC |
.CODE_01B5CD:
    STY $00                                 ;$01B5CD |
    LDA.b SpriteYSpeed_AA,X                 ;$01B5CF |
    CMP $00                                 ;$01B5D1 |
    BPL .CODE_01B5DA                        ;$01B5D3 |
    CLC                                     ;$01B5D5 |
    ADC.b #$02                              ;$01B5D6 |
    STA.b SpriteYSpeed_AA,X                 ;$01B5D8 |
.CODE_01B5DA:
    INC.w PlayerOnPlatform_185E             ;$01B5DA |
    LDA $00                                 ;$01B5DD |
    CMP.b #$20                              ;$01B5DF |
    BCC .CODE_01B5E7                        ;$01B5E1 |
    LSR                                     ;$01B5E3 |
    LSR                                     ;$01B5E4 |
    STA.b SpriteYSpeed_AA,X                 ;$01B5E5 |
.CODE_01B5E7:
    LDA.w PlayerOnPlatform_185E             ;$01B5E7 |
    CMP.w Sprite_151C,X                     ;$01B5EA |
    STA.w Sprite_151C,X                     ;$01B5ED |
    BEQ CODE_01B610                         ;$01B5F0 |
    LDA.w PlayerOnPlatform_185E             ;$01B5F2 |
    BNE CODE_01B610                         ;$01B5F5 |
    LDA.b PlayerYSpeed_7D                   ;$01B5F7 |
    BPL CODE_01B610                         ;$01B5F9 |
    LDY.b #$08                              ;$01B5FB |
    LDA.b Powerup_19                        ;$01B5FD |
    BNE CODE_01B603                         ;$01B5FF |
    LDY.b #$06                              ;$01B601 |
CODE_01B603:
    STY $00                                 ;$01B603 |
    LDA.b SpriteYSpeed_AA,X                 ;$01B605 |
    CMP.b #$20                              ;$01B607 |
    BPL CODE_01B610                         ;$01B609 |
    CLC                                     ;$01B60B |
    ADC $00                                 ;$01B60C |
    STA.b SpriteYSpeed_AA,X                 ;$01B60E |
CODE_01B610:
    LDA.b #$01                              ;$01B610 |
    AND.b Frame_13                          ;$01B612 |
    BNE CODE_01B64E                         ;$01B614 |
    LDA.b SpriteYSpeed_AA,X                 ;$01B616 |
    BEQ CODE_01B624                         ;$01B618 |
    BPL CODE_01B61F                         ;$01B61A |
    CLC                                     ;$01B61C |
    ADC.b #$02                              ;$01B61D |
CODE_01B61F:
    SEC                                     ;$01B61F |
    SBC.b #$01                              ;$01B620 |
    STA.b SpriteYSpeed_AA,X                 ;$01B622 |
CODE_01B624:
    LDY.w PlayerOnPlatform_185E             ;$01B624 |
    BEQ CODE_01B631                         ;$01B627 |
    LDY.b #$05                              ;$01B629 |
    LDA.b Powerup_19                        ;$01B62B |
    BNE CODE_01B631                         ;$01B62D |
    LDY.b #$02                              ;$01B62F |
CODE_01B631:
    STY $00                                 ;$01B631 |
    LDA.b SpriteYPosLow_D8,X                ;$01B633 |
    PHA                                     ;$01B635 |
    SEC                                     ;$01B636 |
    SBC $00                                 ;$01B637 |
    STA.b SpriteYPosLow_D8,X                ;$01B639 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01B63B |
    PHA                                     ;$01B63E |
    SBC.b #$00                              ;$01B63F |
    STA.w SpriteYPosHigh_14D4,X             ;$01B641 |
    JSR sprite_layers_interaction_019140    ;$01B644 |
    PLA                                     ;$01B647 |
    STA.w SpriteYPosHigh_14D4,X             ;$01B648 |
    PLA                                     ;$01B64B |
    STA.b SpriteYPosLow_D8,X                ;$01B64C |
CODE_01B64E:
    JSR handle_sprite_offscreen_01AC31      ;$01B64E |
    LDA.b SpriteNumber_9E,X                 ;$01B651 |
    CMP.b #!SpikeBall_A4                    ;$01B653 |
    BEQ CODE_01B666                         ;$01B655 |
    JMP CODE_01B2D1                         ;$01B657 |

DATA_01B65A:
    db $F8,$08,$F8,$08

DATA_01B65E:
    db $F8,$F8,$08,$08

float_mine_gfx_prop_01B662:
    db $31,$71,$A1,$F1

CODE_01B666:
    JSR get_draw_info_bnk1_01A365           ;$01B666 |
    PHX                                     ;$01B669 |
    LDX.b #$03                              ;$01B66A |
CODE_01B66C:
    LDA $00                                 ;$01B66C |
    CLC                                     ;$01B66E |
    ADC.w DATA_01B65A,X                     ;$01B66F |
    STA.w $0300,Y                           ;$01B672 |
    LDA $01                                 ;$01B675 |
    CLC                                     ;$01B677 |
    ADC.w DATA_01B65E,X                     ;$01B678 |
    STA.w $0301,Y                           ;$01B67B |
    LDA.b Frame_14                          ;$01B67E |
    LSR                                     ;$01B680 |
    LSR                                     ;$01B681 |
    AND.b #$04                              ;$01B682 |
    LSR                                     ;$01B684 |
    ADC.b #$AA                              ;$01B685 |
    STA.w $0302,Y                           ;$01B687 |
    LDA.w float_mine_gfx_prop_01B662,X      ;$01B68A |
    STA.w $0303,Y                           ;$01B68D |
    INY                                     ;$01B690 |
    INY                                     ;$01B691 |
    INY                                     ;$01B692 |
    INY                                     ;$01B693 |
    DEX                                     ;$01B694 |
    BPL CODE_01B66C                         ;$01B695 |
    PLX                                     ;$01B697 |
    LDY.b #$02                              ;$01B698 |
    LDA.b #$03                              ;$01B69A |
    JMP finish_OAM_write_01B7BB             ;$01B69C |

blk_bridge_length_01B69F:
    db $20,$00

turn_blk_bridge_speed_01B6A1:
    db $01,$FF

blk_bridge_timing_01B6A3:
    db $40,$40

main_turn_block_bridge_01B6A5:
    JSR handle_sprite_offscreen_01AC31      ;$01B6A5 |
    JSR CODE_01B710                         ;$01B6A8 |
    JSR CODE_01B852                         ;$01B6AB |
    JSR CODE_01B6B2                         ;$01B6AE |
    RTS                                     ;$01B6B1 |

CODE_01B6B2:
    LDA.b SpritePhase_C2,X                  ;$01B6B2 |
    AND.b #$01                              ;$01B6B4 |
    TAY                                     ;$01B6B6 |
    LDA.w Sprite_151C,X                     ;$01B6B7 |
    CMP.w blk_bridge_length_01B69F,Y        ;$01B6BA |
    BEQ CODE_01B6D1                         ;$01B6BD |
    LDA.w SpriteStun_1540,X                 ;$01B6BF |
    ORA.b SpriteLock_9D                     ;$01B6C2 |
    BNE return_01B6D0                       ;$01B6C4 |
    LDA.w Sprite_151C,X                     ;$01B6C6 |
    CLC                                     ;$01B6C9 |
    ADC.w turn_blk_bridge_speed_01B6A1,Y    ;$01B6CA |
    STA.w Sprite_151C,X                     ;$01B6CD |
return_01B6D0:
    RTS                                     ;$01B6D0 |

CODE_01B6D1:
    LDA.w blk_bridge_timing_01B6A3,Y        ;$01B6D1 |
    STA.w SpriteStun_1540,X                 ;$01B6D4 |
    INC.b SpritePhase_C2,X                  ;$01B6D7 |
    RTS                                     ;$01B6D9 |

main_horz_turn_block_bridge_01B6DA:
    JSR handle_sprite_offscreen_01AC31      ;$01B6DA |
    JSR CODE_01B710                         ;$01B6DD |
    JSR CODE_01B852                         ;$01B6E0 |
    JSR CODE_01B6E7                         ;$01B6E3 |
    RTS                                     ;$01B6E6 |

CODE_01B6E7:
    LDY.b SpritePhase_C2,X                  ;$01B6E7 |
    LDA.w Sprite_151C,X                     ;$01B6E9 |
    CMP.w blk_bridge_length_01B69F,Y        ;$01B6EC |
    BEQ CODE_01B703                         ;$01B6EF |
    LDA.w SpriteStun_1540,X                 ;$01B6F1 |
    ORA.b SpriteLock_9D                     ;$01B6F4 |
    BNE return_01B702                       ;$01B6F6 |
    LDA.w Sprite_151C,X                     ;$01B6F8 |
    CLC                                     ;$01B6FB |
    ADC.w turn_blk_bridge_speed_01B6A1,Y    ;$01B6FC |
    STA.w Sprite_151C,X                     ;$01B6FF |
return_01B702:
    RTS                                     ;$01B702 |

CODE_01B703:
    LDA.w blk_bridge_timing_01B6A3,Y        ;$01B703 |
    STA.w SpriteStun_1540,X                 ;$01B706 |
    LDA.b SpritePhase_C2,X                  ;$01B709 |
    EOR.b #$01                              ;$01B70B |
    STA.b SpritePhase_C2,X                  ;$01B70D |
    RTS                                     ;$01B70F |

CODE_01B710:
    JSR get_draw_info_bnk1_01A365           ;$01B710 |
    STZ $00                                 ;$01B713 |
    STZ $01                                 ;$01B715 |
    STZ $02                                 ;$01B717 |
    STZ $03                                 ;$01B719 |
    LDA.b SpritePhase_C2,X                  ;$01B71B |
    AND.b #$02                              ;$01B71D |
    TAY                                     ;$01B71F |
    LDA.w Sprite_151C,X                     ;$01B720 |
    STA.w $0000,Y                           ;$01B723 |
    LSR                                     ;$01B726 |
    STA.w $0001,Y                           ;$01B727 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01B72A |
    LDA.b SpriteYPosLow_D8,X                ;$01B72D |
    SEC                                     ;$01B72F |
    SBC.b Layer1YPos_1C                     ;$01B730 |
    STA.w $0311,Y                           ;$01B732 |
    PHA                                     ;$01B735 |
    PHA                                     ;$01B736 |
    PHA                                     ;$01B737 |
    SEC                                     ;$01B738 |
    SBC $02                                 ;$01B739 |
    STA.w $0309,Y                           ;$01B73B |
    PLA                                     ;$01B73E |
    SEC                                     ;$01B73F |
    SBC $03                                 ;$01B740 |
    STA.w $030D,Y                           ;$01B742 |
    PLA                                     ;$01B745 |
    CLC                                     ;$01B746 |
    ADC $02                                 ;$01B747 |
    STA.w $0301,Y                           ;$01B749 |
    PLA                                     ;$01B74C |
    CLC                                     ;$01B74D |
    ADC $03                                 ;$01B74E |
    STA.w $0305,Y                           ;$01B750 |
    LDA.b SpriteXPosLow_E4,X                ;$01B753 |
    SEC                                     ;$01B755 |
    SBC.b Layer1XPos_1A                     ;$01B756 |
    STA.w $0310,Y                           ;$01B758 |
    PHA                                     ;$01B75B |
    PHA                                     ;$01B75C |
    PHA                                     ;$01B75D |
    SEC                                     ;$01B75E |
    SBC $00                                 ;$01B75F |
    STA.w $0308,Y                           ;$01B761 |
    PLA                                     ;$01B764 |
    SEC                                     ;$01B765 |
    SBC $01                                 ;$01B766 |
    STA.w $030C,Y                           ;$01B768 |
    PLA                                     ;$01B76B |
    CLC                                     ;$01B76C |
    ADC $00                                 ;$01B76D |
    STA.w $0300,Y                           ;$01B76F |
    PLA                                     ;$01B772 |
    CLC                                     ;$01B773 |
    ADC $01                                 ;$01B774 |
    STA.w $0304,Y                           ;$01B776 |
    LDA.b SpritePhase_C2,X                  ;$01B779 |
    LSR                                     ;$01B77B |
    LSR                                     ;$01B77C |
    LDA.b #$40                              ;$01B77D |
    STA.w $0306,Y                           ;$01B77F |
    STA.w $030E,Y                           ;$01B782 |
    STA.w $0312,Y                           ;$01B785 |
    STA.w $030A,Y                           ;$01B788 |
    STA.w $0302,Y                           ;$01B78B |
    LDA.b SpriteYXPPCCCT_64                 ;$01B78E |
    STA.w $030F,Y                           ;$01B790 |
    STA.w $0307,Y                           ;$01B793 |
    STA.w $030B,Y                           ;$01B796 |
    STA.w $0313,Y                           ;$01B799 |
    ORA.b #$60                              ;$01B79C |
    STA.w $0303,Y                           ;$01B79E |
    LDA $00                                 ;$01B7A1 |
    PHA                                     ;$01B7A3 |
    LDA $02                                 ;$01B7A4 |
    PHA                                     ;$01B7A6 |
    LDA.b #$04                              ;$01B7A7 |
    JSR CODE_01B37E                         ;$01B7A9 |
    PLA                                     ;$01B7AC |
    STA $02                                 ;$01B7AD |
    PLA                                     ;$01B7AF |
    STA $00                                 ;$01B7B0 |
    RTS                                     ;$01B7B2 |

finish_OAM_write_01B7B3:
    PHB
    PHK                                     ;$01B7B4 |
    PLB                                     ;$01B7B5 |
    JSR finish_OAM_write_01B7BB             ;$01B7B6 |
    PLB                                     ;$01B7B9 |
    RTL                                     ;$01B7BA |

finish_OAM_write_01B7BB:
    STY $0B                                 ;$01B7BB |
    STA $08                                 ;$01B7BD |
    LDY.w SpriteOAMIndex_15EA,X             ;$01B7BF |
    LDA.b SpriteYPosLow_D8,X                ;$01B7C2 |
    STA $00                                 ;$01B7C4 |
    SEC                                     ;$01B7C6 |
    SBC.b Layer1YPos_1C                     ;$01B7C7 |
    STA $06                                 ;$01B7C9 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01B7CB |
    STA $01                                 ;$01B7CE |
    LDA.b SpriteXPosLow_E4,X                ;$01B7D0 |
    STA $02                                 ;$01B7D2 |
    SEC                                     ;$01B7D4 |
    SBC.b Layer1XPos_1A                     ;$01B7D5 |
    STA $07                                 ;$01B7D7 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01B7D9 |
    STA $03                                 ;$01B7DC |
.loop_01B7DE:
    TYA                                     ;$01B7DE |
    LSR                                     ;$01B7DF |
    LSR                                     ;$01B7E0 |
    TAX                                     ;$01B7E1 |
    LDA $0B                                 ;$01B7E2 |
    BPL .CODE_01B7F0                        ;$01B7E4 |
    LDA.w OAMTileSize_0420+$40,X            ;$01B7E6 | $0460,X
    AND.b #$02                              ;$01B7E9 |
    STA.w OAMTileSize_0420+$40,X            ;$01B7EB | $0460,X
    BRA .CODE_01B7F3                        ;$01B7EE |

.CODE_01B7F0:
    STA.w OAMTileSize_0420+$40,X            ;$01B7F0 | $0460,X
.CODE_01B7F3:
    LDX.b #$00                              ;$01B7F3 |
    LDA.w $0300,Y                           ;$01B7F5 |
    SEC                                     ;$01B7F8 |
    SBC $07                                 ;$01B7F9 |
    BPL +                                   ;$01B7FB |\
    DEX                                     ;$01B7FD |/
+   CLC                                     ;$01B7FE |
    ADC $02                                 ;$01B7FF |
    STA $04                                 ;$01B801 |
    TXA                                     ;$01B803 |
    ADC $03                                 ;$01B804 |
    STA $05                                 ;$01B806 |
    JSR is_tile_offscreen_x_01B844          ;$01B808 |
    BCC +                                   ;$01B80B |\
    TYA                                     ;$01B80D ||
    LSR                                     ;$01B80E ||
    LSR                                     ;$01B80F ||
    TAX                                     ;$01B810 ||
    LDA.w OAMTileSize_0420+$40,X            ;$01B811 || $0460,X
    ORA.b #$01                              ;$01B814 ||
    STA.w OAMTileSize_0420+$40,X            ;$01B816 |/ $0460,X
+   LDX.b #$00                              ;$01B819 |
    LDA.w $0301,Y                           ;$01B81B |
    SEC                                     ;$01B81E |
    SBC $06                                 ;$01B81F |
    BPL +                                   ;$01B821 |\
    DEX                                     ;$01B823 |/
+   CLC                                     ;$01B824 |
    ADC $00                                 ;$01B825 |
    STA $09                                 ;$01B827 |
    TXA                                     ;$01B829 |
    ADC $01                                 ;$01B82A |
    STA $0A                                 ;$01B82C |
    JSR is_tile_below_screen_01C9BF         ;$01B82E |
    BCC +                                   ;$01B831 |\
    LDA.b #$F0                              ;$01B833 ||
    STA.w $0301,Y                           ;$01B835 |/
+   INY                                     ;$01B838 |
    INY                                     ;$01B839 |
    INY                                     ;$01B83A |
    INY                                     ;$01B83B |
    DEC $08                                 ;$01B83C |
    BPL .loop_01B7DE                        ;$01B83E |
    LDX.w CurrentSprite_15E9                ;$01B840 |
    RTS                                     ;$01B843 |

is_tile_offscreen_x_01B844:                 ;        | Returns carry set if the tile is offscreen horizontally, clear if not
    REP #$20                                ;$01B844 | A->16
    LDA $04                                 ;$01B846 |
    SEC                                     ;$01B848 |
    SBC.b Layer1XPos_1A                     ;$01B849 |
    CMP.w #$0100                            ;$01B84B |
    SEP #$20                                ;$01B84E | A->8
    RTS                                     ;$01B850 |

    RTS                                     ;$01B851 | unreachable code

CODE_01B852:
    LDA.w SpriteWayOffscreenX_15C4,X        ;$01B852 |
    BNE return_01B8B1                       ;$01B855 |
    LDA.b PlayerAnimation_71                ;$01B857 |
    CMP.b #!AniHurt_01                      ;$01B859 |
    BCS return_01B8B1                       ;$01B85B |
    JSR CODE_01B8FF                         ;$01B85D |
    BCC return_01B8B1                       ;$01B860 |
    LDA.b SpriteYPosLow_D8,X                ;$01B862 |
    SEC                                     ;$01B864 |
    SBC.b Layer1YPos_1C                     ;$01B865 |
    STA $02                                 ;$01B867 |
    SEC                                     ;$01B869 |
    SBC $0D                                 ;$01B86A |
    STA $09                                 ;$01B86C |
    LDA.b PlayerYPosScrRel_80               ;$01B86E |
    CLC                                     ;$01B870 |
    ADC.b #$18                              ;$01B871 |
    CMP $09                                 ;$01B873 |
    BCS ADDR_01B8B2                         ;$01B875 |
    LDA.b PlayerYSpeed_7D                   ;$01B877 |
    BMI return_01B8B1                       ;$01B879 |
    STZ.b PlayerYSpeed_7D                   ;$01B87B |
    LDA.b #$01                              ;$01B87D |
    STA.w OnSolidSprite_1471                ;$01B87F |
    LDA $0D                                 ;$01B882 |
    CLC                                     ;$01B884 |
    ADC.b #$1F                              ;$01B885 |
    LDY.w RidingYoshi_187A                  ;$01B887 |
    BEQ CODE_01B88F                         ;$01B88A |
    CLC                                     ;$01B88C |
    ADC.b #$10                              ;$01B88D |
CODE_01B88F:
    STA $00                                 ;$01B88F |
    LDA.b SpriteYPosLow_D8,X                ;$01B891 |
    SEC                                     ;$01B893 |
    SBC $00                                 ;$01B894 |
    STA.b PlayerYPos_96                     ;$01B896 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01B898 |
    SBC.b #$00                              ;$01B89B |
    STA.b PlayerYPos_96+1                   ;$01B89D |
    LDY.b #$00                              ;$01B89F |
    LDA.w SpriteXMovement_1491              ;$01B8A1 |
    BPL CODE_01B8A7                         ;$01B8A4 |
    DEY                                     ;$01B8A6 |
CODE_01B8A7:
    CLC                                     ;$01B8A7 |
    ADC.b PlayerXPos_94                     ;$01B8A8 |
    STA.b PlayerXPos_94                     ;$01B8AA |
    TYA                                     ;$01B8AC |
    ADC.b PlayerXPos_94+1                   ;$01B8AD |
    STA.b PlayerXPos_94+1                   ;$01B8AF |
return_01B8B1:
    RTS                                     ;$01B8B1 |

ADDR_01B8B2:
    LDA $02                                 ;$01B8B2 |
    CLC                                     ;$01B8B4 |
    ADC $0D                                 ;$01B8B5 |
    STA $02                                 ;$01B8B7 |
    LDA.b #$FF                              ;$01B8B9 |
    LDY.b PlayerIsDucking_73                ;$01B8BB |
    BNE ADDR_01B8C3                         ;$01B8BD |
    LDY.b Powerup_19                        ;$01B8BF |
    BNE ADDR_01B8C5                         ;$01B8C1 |
ADDR_01B8C3:
    LDA.b #$08                              ;$01B8C3 |
ADDR_01B8C5:
    CLC                                     ;$01B8C5 |
    ADC.b PlayerYPosScrRel_80               ;$01B8C6 |
    CMP $02                                 ;$01B8C8 |
    BCC ADDR_01B8D5                         ;$01B8CA |
    LDA.b PlayerYSpeed_7D                   ;$01B8CC |
    BPL return_01B8D4                       ;$01B8CE |
    LDA.b #$10                              ;$01B8D0 |
    STA.b PlayerYSpeed_7D                   ;$01B8D2 |
return_01B8D4:
    RTS                                     ;$01B8D4 |

ADDR_01B8D5:
    LDA $0E                                 ;$01B8D5 |
    CLC                                     ;$01B8D7 |
    ADC.b #$10                              ;$01B8D8 |
    STA $00                                 ;$01B8DA |
    LDY.b #$00                              ;$01B8DC |
    LDA.b SpriteXPosLow_E4,X                ;$01B8DE |
    SEC                                     ;$01B8E0 |
    SBC.b Layer1XPos_1A                     ;$01B8E1 |
    CMP.b PlayerXPosScrRel_7E               ;$01B8E3 |
    BCC ADDR_01B8EF                         ;$01B8E5 |
    LDA $00                                 ;$01B8E7 |
    EOR.b #$FF                              ;$01B8E9 |
    INC A                                   ;$01B8EB |
    STA $00                                 ;$01B8EC |
    DEY                                     ;$01B8EE |
ADDR_01B8EF:
    LDA.b SpriteXPosLow_E4,X                ;$01B8EF |
    CLC                                     ;$01B8F1 |
    ADC $00                                 ;$01B8F2 |
    STA.b PlayerXPos_94                     ;$01B8F4 |
    TYA                                     ;$01B8F6 |
    ADC.w SpriteXPosHigh_14E0,X             ;$01B8F7 |
    STA.b PlayerXPos_94+1                   ;$01B8FA |
    STZ.b PlayerXSpeed_7B                   ;$01B8FC |
    RTS                                     ;$01B8FE |

CODE_01B8FF:
    LDA $00                                 ;$01B8FF |
    STA $0E                                 ;$01B901 |
    LDA $02                                 ;$01B903 |
    STA $0D                                 ;$01B905 |
    LDA.b SpriteXPosLow_E4,X                ;$01B907 |
    SEC                                     ;$01B909 |
    SBC $00                                 ;$01B90A |
    STA $04                                 ;$01B90C |
    LDA.w SpriteXPosHigh_14E0,X             ;$01B90E |
    SBC.b #$00                              ;$01B911 |
    STA $0A                                 ;$01B913 |
    LDA $00                                 ;$01B915 |
    ASL                                     ;$01B917 |
    CLC                                     ;$01B918 |
    ADC.b #$10                              ;$01B919 |
    STA $06                                 ;$01B91B |
    LDA.b SpriteYPosLow_D8,X                ;$01B91D |
    SEC                                     ;$01B91F |
    SBC $02                                 ;$01B920 |
    STA $05                                 ;$01B922 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01B924 |
    SBC.b #$00                              ;$01B927 |
    STA $0B                                 ;$01B929 |
    LDA $02                                 ;$01B92B |
    ASL                                     ;$01B92D |
    CLC                                     ;$01B92E |
    ADC.b #$10                              ;$01B92F |
    STA $07                                 ;$01B931 |
    JSL get_mario_hitbox_03B664             ;$01B933 |
    JSL check_for_contact_03B72B            ;$01B937 |
    RTS                                     ;$01B93B |

horz_net_koopa_speed_01B93C:
    db $08,$F8

init_horizontal_net_koopa_01B93A:
    JSR get_player_spr_relative_x_01AD30    ;$01B93E |
    LDA.w horz_net_koopa_speed_01B93C,Y     ;$01B941 |
    STA.b SpriteXSpeed_B6,X                 ;$01B944 |
    BRA CODE_01B950                         ;$01B946 |

init_vertical_net_koopa_01B948:
    INC.b SpritePhase_C2,X                  ;$01B948 |
    INC.b SpriteXSpeed_B6,X                 ;$01B94A |
    LDA.b #$F8                              ;$01B94C |
    STA.b SpriteYSpeed_AA,X                 ;$01B94E |
CODE_01B950:
    LDA.b SpriteXPosLow_E4,X                ;$01B950 |
    LDY.b #$00                              ;$01B952 |
    AND.b #$10                              ;$01B954 |
    BNE CODE_01B959                         ;$01B956 |
    INY                                     ;$01B958 |
CODE_01B959:
    TYA                                     ;$01B959 |
    STA.w SpriteBehindScene_1632,X          ;$01B95A |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01B95D |
    AND.b #$02                              ;$01B960 |
    BNE return_01B968                       ;$01B962 |
    ASL.b SpriteXSpeed_B6,X                 ;$01B964 |
    ASL.b SpriteYSpeed_AA,X                 ;$01B966 |
return_01B968:
    RTS                                     ;$01B968 |

DATA_01B969:
    db $02,$02,$03,$04,$03,$02,$02,$02
    db $01,$02

DATA_01B973:
    db $01,$01,$00,$00,$00,$01,$01,$01
    db $01,$01

DATA_01B97D:
    db $03,$0C

main_climbing_koopa_01B97F:
    LDA.w SpriteStun_1540,X                 ;$01B97F |
    BEQ CODE_01B9FB                         ;$01B982 |
    CMP.b #$30                              ;$01B984 |
    BCC CODE_01B9A0                         ;$01B986 |
    CMP.b #$40                              ;$01B988 |
    BCC CODE_01B9A3                         ;$01B98A |
    BNE CODE_01B9A0                         ;$01B98C |
    LDY.b SpriteLock_9D                     ;$01B98E |
    BNE CODE_01B9A0                         ;$01B990 |
    LDA.w SpriteBehindScene_1632,X          ;$01B992 |
    EOR.b #$01                              ;$01B995 |
    STA.w SpriteBehindScene_1632,X          ;$01B997 |
    JSR flip_sprite_dir_019098              ;$01B99A |
    JSR CODE_01BA7F                         ;$01B99D |
CODE_01B9A0:
    JMP CODE_01BA37                         ;$01B9A0 |

CODE_01B9A3:
    LDY.b SpriteYPosLow_D8,X                ;$01B9A3 |
    PHY                                     ;$01B9A5 |
    LDY.w SpriteYPosHigh_14D4,X             ;$01B9A6 |
    PHY                                     ;$01B9A9 |
    LDY.b #$00                              ;$01B9AA |
    CMP.b #$38                              ;$01B9AC |
    BCC CODE_01B9B1                         ;$01B9AE |
    INY                                     ;$01B9B0 |
CODE_01B9B1:
    LDA.b SpritePhase_C2,X                  ;$01B9B1 |
    BEQ CODE_01B9CC                         ;$01B9B3 |
    INY                                     ;$01B9B5 |
    INY                                     ;$01B9B6 |
    LDA.b SpriteYPosLow_D8,X                ;$01B9B7 |
    SEC                                     ;$01B9B9 |
    SBC.b #$0C                              ;$01B9BA |
    STA.b SpriteYPosLow_D8,X                ;$01B9BC |
    LDA.w SpriteYPosHigh_14D4,X             ;$01B9BE |
    SBC.b #$00                              ;$01B9C1 |
    STA.w SpriteYPosHigh_14D4,X             ;$01B9C3 |
    LDA.w SpriteBehindScene_1632,X          ;$01B9C6 |
    BEQ CODE_01B9CC                         ;$01B9C9 |
    INY                                     ;$01B9CB |
CODE_01B9CC:
    LDA.w OWLevelSettings_1EA2+$49          ;$01B9CC |
    BPL CODE_01B9D6                         ;$01B9CF |
    INY                                     ;$01B9D1 |
    INY                                     ;$01B9D2 |
    INY                                     ;$01B9D3 |
    INY                                     ;$01B9D4 |
    INY                                     ;$01B9D5 |
CODE_01B9D6:
    LDA.w DATA_01B969,Y                     ;$01B9D6 |
    STA.w SpriteAnimation_1602,X            ;$01B9D9 |
    LDA.w DATA_01B973,Y                     ;$01B9DC |
    STA $00                                 ;$01B9DF |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01B9E1 |
    PHA                                     ;$01B9E4 |
    AND.b #$FE                              ;$01B9E5 |
    ORA $00                                 ;$01B9E7 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01B9E9 |
    JSR draw_2_16x16_sprite_019D67          ;$01B9EC |
    PLA                                     ;$01B9EF |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01B9F0 |
    PLA                                     ;$01B9F3 |
    STA.w SpriteYPosHigh_14D4,X             ;$01B9F4 |
    PLA                                     ;$01B9F7 |
    STA.b SpriteYPosLow_D8,X                ;$01B9F8 |
    RTS                                     ;$01B9FA |

CODE_01B9FB:
    LDA.b SpriteLock_9D                     ;$01B9FB |
    BNE CODE_01BA53                         ;$01B9FD |
    JSR sprite_layers_interaction_019140    ;$01B9FF |
    LDY.b SpritePhase_C2,X                  ;$01BA02 |
    LDA.w SpriteBlocked_1588,X              ;$01BA04 |
    AND.w DATA_01B97D,Y                     ;$01BA07 |
    BEQ CODE_01BA14                         ;$01BA0A |
CODE_01BA0C:
    JSR flip_sprite_dir_019098              ;$01BA0C |
    JSR CODE_01BA7F                         ;$01BA0F |
    BRA CODE_01BA37                         ;$01BA12 |

CODE_01BA14:
    LDA.w SprMap16TouchVertLow_185F         ;$01BA14 |
    LDY.b SpriteYSpeed_AA,X                 ;$01BA17 |
    BEQ CODE_01BA27                         ;$01BA19 |
    BPL CODE_01BA1F                         ;$01BA1B |
    BMI CODE_01BA2A                         ;$01BA1D |
CODE_01BA1F:
    CMP.b #$07                              ;$01BA1F |
    BCC CODE_01BA0C                         ;$01BA21 |
    CMP.b #$1D                              ;$01BA23 |
    BCS CODE_01BA0C                         ;$01BA25 |
CODE_01BA27:
    LDA.w SprMap16TouchHorizLow_1860        ;$01BA27 |
CODE_01BA2A:
    CMP.b #$07                              ;$01BA2A |
    BCC CODE_01BA32                         ;$01BA2C |
    CMP.b #$1D                              ;$01BA2E |
    BCC CODE_01BA37                         ;$01BA30 |
CODE_01BA32:
    LDA.b #$50                              ;$01BA32 |
    STA.w SpriteStun_1540,X                 ;$01BA34 |
CODE_01BA37:
    LDA.b SpriteLock_9D                     ;$01BA37 |
    BNE CODE_01BA53                         ;$01BA39 |
    INC.w SpriteAnimationTimer_1570,X       ;$01BA3B |
    JSR update_direction_019A15             ;$01BA3E |
    LDA.b SpritePhase_C2,X                  ;$01BA41 |
    BNE CODE_01BA4A                         ;$01BA43 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01BA45 |
    BRA CODE_01BA4D                         ;$01BA48 |

CODE_01BA4A:
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01BA4A |
CODE_01BA4D:
    JSR mario_sprite_interact_01A7E4        ;$01BA4D |
    JSR handle_sprite_offscreen_01AC31      ;$01BA50 |
CODE_01BA53:
    LDA.w SpriteDir_157C,X                  ;$01BA53 |
    PHA                                     ;$01BA56 |
    LDA.w SpriteAnimationTimer_1570,X       ;$01BA57 |
    AND.b #$08                              ;$01BA5A |
    LSR                                     ;$01BA5C |
    LSR                                     ;$01BA5D |
    LSR                                     ;$01BA5E |
    STA.w SpriteDir_157C,X                  ;$01BA5F |
    LDA.b SpriteYXPPCCCT_64                 ;$01BA62 |
    PHA                                     ;$01BA64 |
    LDA.w SpriteBehindScene_1632,X          ;$01BA65 |
    STA.w SpriteAnimation_1602,X            ;$01BA68 |
    LDA.w SpriteBehindScene_1632,X          ;$01BA6B |
    BEQ CODE_01BA74                         ;$01BA6E |
    LDA.b #!Priority1_10                    ;$01BA70 |
    STA.b SpriteYXPPCCCT_64                 ;$01BA72 |
CODE_01BA74:
    JSR draw_2_16x16_sprite_019D67          ;$01BA74 |
    PLA                                     ;$01BA77 |
    STA.b SpriteYXPPCCCT_64                 ;$01BA78 |
    PLA                                     ;$01BA7A |
    STA.w SpriteDir_157C,X                  ;$01BA7B |
    RTS                                     ;$01BA7E |

CODE_01BA7F:
    LDA.b SpriteYSpeed_AA,X                 ;$01BA7F |
    EOR.b #$FF                              ;$01BA81 |
    INC A                                   ;$01BA83 |
    STA.b SpriteYSpeed_AA,X                 ;$01BA84 |
    RTS                                     ;$01BA86 |

init_climbing_door_01BA87:
    LDA.b SpriteXPosLow_E4,X                ;$01BA87 |
    CLC                                     ;$01BA89 |
    ADC.b #$08                              ;$01BA8A |
    STA.b SpriteXPosLow_E4,X                ;$01BA8C |
    LDA.b SpriteYPosLow_D8,X                ;$01BA8E |
    ADC.b #$07                              ;$01BA90 |
    STA.b SpriteYPosLow_D8,X                ;$01BA92 |
    RTS                                     ;$01BA94 |

DATA_01BA95:
    db $30,$54

DATA_01BA97:
    db $00,$01,$02,$04,$06,$09,$0C,$0D
    db $14,$0D,$0C,$09,$06,$04,$02,$01
DATA_01BAA7:
    db $00,$00,$00,$00,$00,$01,$01,$01
    db $02,$01,$01,$01,$00,$00,$00,$00
DATA_01BAB7:
    db $00,$10,$00,$00,$10,$00,$01,$11
    db $01,$05,$15,$05,$05,$15,$05,$00
    db $00,$00,$03,$13,$03

return_01BACC:
    RTS                                     ;$01BACC |

main_climbing_door_01BACD:
    JSR handle_sprite_offscreen_01AC31      ;$01BACD |
    LDA.w SpritePlayerContact_154C,X        ;$01BAD0 |
    CMP.b #$01                              ;$01BAD3 |
    BNE CODE_01BAF5                         ;$01BAD5 |
    LDA.b #!SFXFlyHurtNetRotate_0F          ;$01BAD7 |
    STA.w SPCIO0_1DF9                       ;$01BAD9 |
    LDA.b #!GenNetDoorEmpty_19              ;$01BADC |
    JSL gen_tile_from_spr2_03C000           ;$01BADE |
    LDA.b #$1F                              ;$01BAE2 |
    STA.w SpriteStun_1540,X                 ;$01BAE4 |
    STA.w NetDoorTimer_149D                 ;$01BAE7 |
    LDA.b PlayerXPos_94                     ;$01BAEA |
    SEC                                     ;$01BAEC |
    SBC.b #$10                              ;$01BAED |
    SEC                                     ;$01BAEF |
    SBC.b SpriteXPosLow_E4,X                ;$01BAF0 |
    STA.w NetDoorPlayerXOffset_1878         ;$01BAF2 |
CODE_01BAF5:
    LDA.w SpriteStun_1540,X                 ;$01BAF5 |
    ORA.w SpritePlayerContact_154C,X        ;$01BAF8 |
    BNE CODE_01BB16                         ;$01BAFB |
    JSL get_1st_sprite_hitbox_03B69F        ;$01BAFD |
    JSR CODE_01BC1D                         ;$01BB01 |
    JSL check_for_contact_03B72B            ;$01BB04 |
    BCC CODE_01BB16                         ;$01BB08 |
    LDA.w PunchNetTimer_149E                ;$01BB0A |
    CMP.b #$01                              ;$01BB0D |
    BNE CODE_01BB16                         ;$01BB0F |
    LDA.b #$06                              ;$01BB11 |
    STA.w SpritePlayerContact_154C,X        ;$01BB13 |
CODE_01BB16:
    LDA.w SpriteStun_1540,X                 ;$01BB16 |
    BEQ return_01BACC                       ;$01BB19 |
    CMP.b #$01                              ;$01BB1B |
    BNE CODE_01BB27                         ;$01BB1D |
    PHA                                     ;$01BB1F |
    LDA.b #!GenNetDoorClosed_1A             ;$01BB20 |
    JSL gen_tile_from_spr2_03C000           ;$01BB22 |
    PLA                                     ;$01BB26 |
CODE_01BB27:
    CMP.b #$10                              ;$01BB27 |
    BNE CODE_01BB33                         ;$01BB29 |
    LDA.w PlayerBehindNet_13F9              ;$01BB2B |
    EOR.b #$01                              ;$01BB2E |
    STA.w PlayerBehindNet_13F9              ;$01BB30 |
CODE_01BB33:
    LDA.b #$30                              ;$01BB33 |
    STA.w SpriteOAMIndex_15EA,X             ;$01BB35 |
    STA $03                                 ;$01BB38 |
    TAY                                     ;$01BB3A |
    LDA.b SpriteXPosLow_E4,X                ;$01BB3B |
    SEC                                     ;$01BB3D |
    SBC.b Layer1XPos_1A                     ;$01BB3E |
    STA $00                                 ;$01BB40 |
    LDA.b SpriteYPosLow_D8,X                ;$01BB42 |
    SEC                                     ;$01BB44 |
    SBC.b Layer1YPos_1C                     ;$01BB45 |
    STA $01                                 ;$01BB47 |
    LDA.w SpriteStun_1540,X                 ;$01BB49 |
    LSR                                     ;$01BB4C |
    STA $02                                 ;$01BB4D |
    TAX                                     ;$01BB4F |
    LDA.w DATA_01BAA7,X                     ;$01BB50 |
    STA $06                                 ;$01BB53 |
    LDA $00                                 ;$01BB55 |
    CLC                                     ;$01BB57 |
    ADC.w DATA_01BA97,X                     ;$01BB58 |
    STA.w $0300,Y                           ;$01BB5B |
    STA.w $0304,Y                           ;$01BB5E |
    STA.w $0308,Y                           ;$01BB61 |
    LDA $06                                 ;$01BB64 |
    CMP.b #$02                              ;$01BB66 |
    BEQ CODE_01BB8E                         ;$01BB68 |
    LDA $00                                 ;$01BB6A |
    CLC                                     ;$01BB6C |
    ADC.b #$20                              ;$01BB6D |
    SEC                                     ;$01BB6F |
    SBC.w DATA_01BA97,X                     ;$01BB70 |
    STA.w $030C,Y                           ;$01BB73 |
    STA.w $0310,Y                           ;$01BB76 |
    STA.w $0314,Y                           ;$01BB79 |
    LDA $06                                 ;$01BB7C |
    BNE CODE_01BB8E                         ;$01BB7E |
    LDA $00                                 ;$01BB80 |
    CLC                                     ;$01BB82 |
    ADC.b #$10                              ;$01BB83 |
    STA.w $0318,Y                           ;$01BB85 |
    STA.w $031C,Y                           ;$01BB88 |
    STA.w $0320,Y                           ;$01BB8B |
CODE_01BB8E:
    LDA $01                                 ;$01BB8E |
    STA.w $0301,Y                           ;$01BB90 |
    STA.w $030D,Y                           ;$01BB93 |
    STA.w $0319,Y                           ;$01BB96 |
    CLC                                     ;$01BB99 |
    ADC.b #$10                              ;$01BB9A |
    STA.w $0305,Y                           ;$01BB9C |
    STA.w $0311,Y                           ;$01BB9F |
    STA.w $031D,Y                           ;$01BBA2 |
    CLC                                     ;$01BBA5 |
    ADC.b #$10                              ;$01BBA6 |
    STA.w $0309,Y                           ;$01BBA8 |
    STA.w $0315,Y                           ;$01BBAB |
    STA.w $0321,Y                           ;$01BBAE |
    LDA.b #$08                              ;$01BBB1 |
    STA $07                                 ;$01BBB3 |
    LDA $06                                 ;$01BBB5 |
    ASL                                     ;$01BBB7 |
    ASL                                     ;$01BBB8 |
    ASL                                     ;$01BBB9 |
    ADC $06                                 ;$01BBBA |
    TAX                                     ;$01BBBC |
CODE_01BBBD:
    LDA.w DATA_01BAB7,X                     ;$01BBBD |
    STA.w $0302,Y                           ;$01BBC0 |
    INY                                     ;$01BBC3 |
    INY                                     ;$01BBC4 |
    INY                                     ;$01BBC5 |
    INY                                     ;$01BBC6 |
    INX                                     ;$01BBC7 |
    DEC $07                                 ;$01BBC8 |
    BPL CODE_01BBBD                         ;$01BBCA |
    LDY $03                                 ;$01BBCC |
    LDX.b #$08                              ;$01BBCE |
CODE_01BBD0:
    LDA.b SpriteYXPPCCCT_64                 ;$01BBD0 |
    ORA.b #$09                              ;$01BBD2 |
    CPX.b #$06                              ;$01BBD4 |
    BCS CODE_01BBDA                         ;$01BBD6 |
    ORA.b #$40                              ;$01BBD8 |
CODE_01BBDA:
    CPX.b #$00                              ;$01BBDA |
    BEQ CODE_01BBE6                         ;$01BBDC |
    CPX.b #$03                              ;$01BBDE |
    BEQ CODE_01BBE6                         ;$01BBE0 |
    CPX.b #$06                              ;$01BBE2 |
    BNE CODE_01BBE8                         ;$01BBE4 |
CODE_01BBE6:
    ORA.b #$80                              ;$01BBE6 |
CODE_01BBE8:
    STA.w $0303,Y                           ;$01BBE8 |
    INY                                     ;$01BBEB |
    INY                                     ;$01BBEC |
    INY                                     ;$01BBED |
    INY                                     ;$01BBEE |
    DEX                                     ;$01BBEF |
    BPL CODE_01BBD0                         ;$01BBF0 |
    LDA $06                                 ;$01BBF2 |
    PHA                                     ;$01BBF4 |
    LDX.w CurrentSprite_15E9                ;$01BBF5 |
    LDA.b #$08                              ;$01BBF8 |
    JSR CODE_01B37E                         ;$01BBFA |
    LDY.b #$0C                              ;$01BBFD |
    PLA                                     ;$01BBFF |
    BEQ return_01BC1C                       ;$01BC00 |
    CMP.b #$02                              ;$01BC02 |
    BNE CODE_01BC11                         ;$01BC04 |
    LDA.b #$03                              ;$01BC06 |
    STA.w OAMTileSize_0420+$43,Y            ;$01BC08 | $0463,Y
    STA.w OAMTileSize_0420+$44,Y            ;$01BC0B | $0464,Y
    STA.w OAMTileSize_0420+$45,Y            ;$01BC0E | $0465,Y
CODE_01BC11:
    LDA.b #$03                              ;$01BC11 |
    STA.w OAMTileSize_0420+$46,Y            ;$01BC13 | $0466,Y
    STA.w OAMTileSize_0420+$47,Y            ;$01BC16 | $0467,Y
    STA.w OAMTileSize_0420+$48,Y            ;$01BC19 | $0468,Y
return_01BC1C:
    RTS                                     ;$01BC1C |

CODE_01BC1D:
    LDA.b PlayerXPos_94                     ;$01BC1D |
    STA $00                                 ;$01BC1F |
    LDA.b PlayerYPos_96                     ;$01BC21 |
    STA $01                                 ;$01BC23 |
    LDA.b #$10                              ;$01BC25 |
    STA $02                                 ;$01BC27 |
    STA $03                                 ;$01BC29 |
    LDA.b PlayerXPos_94+1                   ;$01BC2B |
    STA $08                                 ;$01BC2D |
    LDA.b PlayerYPos_96+1                   ;$01BC2F |
    STA $09                                 ;$01BC31 |
    RTS                                     ;$01BC33 |

magi_koopas_magic_pals_01BC34:
    db $05,$07,$09,$0B

main_magikoopas_magic_01BC38:
    LDA.b SpriteLock_9D                     ;$01BC38 |
    BEQ .not_fronzen_01BC3F                 ;$01BC3A |
    JMP .CODE_01BCBD                        ;$01BC3C |

.not_fronzen_01BC3F:
    JSR try_create_sparkle_01B14E           ;$01BC3F |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01BC42 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01BC45 |
    LDA.b SpriteYSpeed_AA,X                 ;$01BC48 |
    PHA                                     ;$01BC4A |
    LDA.b #$FF                              ;$01BC4B |
    STA.b SpriteYSpeed_AA,X                 ;$01BC4D |
    JSR sprite_layers_interaction_019140    ;$01BC4F |
    PLA                                     ;$01BC52 |
    STA.b SpriteYSpeed_AA,X                 ;$01BC53 |
    JSR is_touching_ceiling_018014          ;$01BC55 |
    BEQ .CODE_01BCBD                        ;$01BC58 |
    LDA.w SpriteOffscreenX_15A0,X           ;$01BC5A |
    BNE .CODE_01BCBD                        ;$01BC5D |
    LDA.b #!SFXHitHead_01                   ;$01BC5F |
    STA.w SPCIO0_1DF9                       ;$01BC61 |
    STZ.w SpriteStatus_14C8,X               ;$01BC64 |
    LDA.w SprMap16TouchVertLow_185F         ;$01BC67 |
    SEC                                     ;$01BC6A |
    SBC.b #$11                              ;$01BC6B |
    CMP.b #$1D                              ;$01BC6D |
    BCS ..skip_spawn_sprite_01BCB9          ;$01BC6F |\ transform tile into sprite:
    JSL get_RNG_01ACF7                      ;$01BC71 ||
    ADC.w RandomNumber_148D+1               ;$01BC75 ||
    ADC.b PlayerXSpeed_7B                   ;$01BC78 ||
    ADC.b Frame_13                          ;$01BC7A ||
    LDY.b #!1Up_78                          ;$01BC7C ||
    CMP.b #$35                              ;$01BC7E || Determine which sprite to spawn
    BEQ +                                   ;$01BC80 ||\
    LDY.b #!Coin_21                         ;$01BC82 |||
    CMP.b #$08                              ;$01BC84 |||
    BCC +                                   ;$01BC86 |||
    LDY.b #!Thwimp_27                       ;$01BC88 |||
    CMP.b #$F7                              ;$01BC8A |||
    BCS +                                   ;$01BC8C |||
    LDY.b #!YellowShell_07                  ;$01BC8E ||/
+   STY.b SpriteNumber_9E,X                 ;$01BC90 ||
    LDA.b #!StatusNormal_08                 ;$01BC92 ||
    STA.w SpriteStatus_14C8,X               ;$01BC94 ||
    JSL init_sprite_tables_07F7D2           ;$01BC97 ||
    LDA.b InteractionPtXPos_9A+1            ;$01BC9B ||
    STA.w SpriteXPosHigh_14E0,X             ;$01BC9D ||
    LDA.b InteractionPtXPos_9A              ;$01BCA0 ||
    AND.b #$F0                              ;$01BCA2 ||
    STA.b SpriteXPosLow_E4,X                ;$01BCA4 ||
    LDA.b InteractionPtYPos_98+1            ;$01BCA6 ||
    STA.w SpriteYPosHigh_14D4,X             ;$01BCA8 ||
    LDA.b InteractionPtYPos_98              ;$01BCAB ||
    AND.b #$F0                              ;$01BCAD ||
    STA.b SpriteYPosLow_D8,X                ;$01BCAF ||
    LDA.b #!GenEmpty_02                     ;$01BCB1 ||
    STA.b TileGenerate_9C                   ;$01BCB3 ||
    JSL generate_tile_00BEB0                ;$01BCB5 |/
..skip_spawn_sprite_01BCB9:
    JSR CODE_01BD98                         ;$01BCB9 |
    RTS                                     ;$01BCBC |

.CODE_01BCBD:
    JSR sprite_vs_sprite_or_mario_018FC1    ;$01BCBD |
    LDA.b Frame_13                          ;$01BCC0 |
    LSR                                     ;$01BCC2 |
    LSR                                     ;$01BCC3 |
    AND.b #$03                              ;$01BCC4 |
    TAY                                     ;$01BCC6 |
    LDA.w magi_koopas_magic_pals_01BC34,Y   ;$01BCC7 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01BCCA |
    JSR magi_koopas_magic_gfx_01BCF0        ;$01BCCD |
    JSR handle_sprite_offscreen_01AC31      ;$01BCD0 |
    LDA.b SpriteYPosLow_D8,X                ;$01BCD3 |
    SEC                                     ;$01BCD5 |
    SBC.b Layer1YPos_1C                     ;$01BCD6 |
    CMP.b #$E0                              ;$01BCD8 |
    BCC +                                   ;$01BCDA |
    STZ.w SpriteStatus_14C8,X               ;$01BCDC |
+   RTS                                     ;$01BCDF |

magi_koopas_magic_disp_01BCE0:
    db $00,$01,$02,$05,$08,$0B,$0E,$0F
    db $10,$0F,$0E,$0B,$08,$05,$02,$01

magi_koopas_magic_gfx_01BCF0:
    JSR get_draw_info_bnk1_01A365           ;$01BCF0 |
    LDA.b Frame_14                          ;$01BCF3 |
    LSR                                     ;$01BCF5 |
    AND.b #$0F                              ;$01BCF6 |
    STA $03                                 ;$01BCF8 |
    CLC                                     ;$01BCFA |
    ADC.b #$0C                              ;$01BCFB |
    AND.b #$0F                              ;$01BCFD |
    STA $02                                 ;$01BCFF |
    LDA $01                                 ;$01BD01 |
    SEC                                     ;$01BD03 |
    SBC.b #$04                              ;$01BD04 |
    STA $01                                 ;$01BD06 |
    LDA $00                                 ;$01BD08 |
    SEC                                     ;$01BD0A |
    SBC.b #$04                              ;$01BD0B |
    STA $00                                 ;$01BD0D |
    LDX $02                                 ;$01BD0F |
    LDA $01                                 ;$01BD11 |
    CLC                                     ;$01BD13 |
    ADC.w magi_koopas_magic_disp_01BCE0,X   ;$01BD14 |
    STA.w $0301,Y                           ;$01BD17 |
    LDX $03                                 ;$01BD1A |
    LDA $00                                 ;$01BD1C |
    CLC                                     ;$01BD1E |
    ADC.w magi_koopas_magic_disp_01BCE0,X   ;$01BD1F |
    STA.w $0300,Y                           ;$01BD22 |
    LDA $02                                 ;$01BD25 |
    CLC                                     ;$01BD27 |
    ADC.b #$05                              ;$01BD28 |
    AND.b #$0F                              ;$01BD2A |
    STA $02                                 ;$01BD2C |
    TAX                                     ;$01BD2E |
    LDA $01                                 ;$01BD2F |
    CLC                                     ;$01BD31 |
    ADC.w magi_koopas_magic_disp_01BCE0,X   ;$01BD32 |
    STA.w $0305,Y                           ;$01BD35 |
    LDA $03                                 ;$01BD38 |
    CLC                                     ;$01BD3A |
    ADC.b #$05                              ;$01BD3B |
    AND.b #$0F                              ;$01BD3D |
    STA $03                                 ;$01BD3F |
    TAX                                     ;$01BD41 |
    LDA $00                                 ;$01BD42 |
    CLC                                     ;$01BD44 |
    ADC.w magi_koopas_magic_disp_01BCE0,X   ;$01BD45 |
    STA.w $0304,Y                           ;$01BD48 |
    LDA $02                                 ;$01BD4B |
    CLC                                     ;$01BD4D |
    ADC.b #$05                              ;$01BD4E |
    AND.b #$0F                              ;$01BD50 |
    STA $02                                 ;$01BD52 |
    TAX                                     ;$01BD54 |
    LDA $01                                 ;$01BD55 |
    CLC                                     ;$01BD57 |
    ADC.w magi_koopas_magic_disp_01BCE0,X   ;$01BD58 |
    STA.w $0309,Y                           ;$01BD5B |
    LDA $03                                 ;$01BD5E |
    CLC                                     ;$01BD60 |
    ADC.b #$05                              ;$01BD61 |
    AND.b #$0F                              ;$01BD63 |
    STA $03                                 ;$01BD65 |
    TAX                                     ;$01BD67 |
    LDA $00                                 ;$01BD68 |
    CLC                                     ;$01BD6A |
    ADC.w magi_koopas_magic_disp_01BCE0,X   ;$01BD6B |
    STA.w $0308,Y                           ;$01BD6E |
    LDX.w CurrentSprite_15E9                ;$01BD71 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01BD74 |
    ORA.b SpriteYXPPCCCT_64                 ;$01BD77 |
    STA.w $0303,Y                           ;$01BD79 |
    STA.w $0307,Y                           ;$01BD7C |
    STA.w $030B,Y                           ;$01BD7F |
    LDA.b #$88                              ;$01BD82 |
    STA.w $0302,Y                           ;$01BD84 |
    LDA.b #$89                              ;$01BD87 |
    STA.w $0306,Y                           ;$01BD89 |
    LDA.b #$98                              ;$01BD8C |
    STA.w $030A,Y                           ;$01BD8E |
    LDY.b #$00                              ;$01BD91 |
    LDA.b #$02                              ;$01BD93 |
    JMP finish_OAM_write_01B7BB             ;$01BD95 |

CODE_01BD98:
    LDY.b #$03                              ;$01BD98 |
CODE_01BD9A:
    LDA.w SmokeSprNumber_17C0,Y             ;$01BD9A |
    BEQ CODE_01BDA3                         ;$01BD9D |
    DEY                                     ;$01BD9F |
    BPL CODE_01BD9A                         ;$01BDA0 |
    RTS                                     ;$01BDA2 |

CODE_01BDA3:
    LDA.b #$01                              ;$01BDA3 |
    STA.w SmokeSprNumber_17C0,Y             ;$01BDA5 |
    LDA.b SpriteXPosLow_E4,X                ;$01BDA8 |
    STA.w SmokeSprXPos_17C8,Y               ;$01BDAA |
    LDA.b SpriteYPosLow_D8,X                ;$01BDAD |
    STA.w SmokeSprYPos_17C4,Y               ;$01BDAF |
    LDA.b #$1B                              ;$01BDB2 |
    STA.w SmokeSprTimer_17CC,Y              ;$01BDB4 |
    RTS                                     ;$01BDB7 |

init_magikoopa_01BDB8:
    LDY.b #$09                              ;$01BDB8 |
CODE_01BDBA:
    CPY.w CurrentSprite_15E9                ;$01BDBA |
    BEQ CODE_01BDCF                         ;$01BDBD |
    LDA.w SpriteStatus_14C8,Y               ;$01BDBF |
    BEQ CODE_01BDCF                         ;$01BDC2 |
    LDA.w SpriteNumber_9E,Y                 ;$01BDC4 |
    CMP.b #!Magikoopa_1F                    ;$01BDC7 |
    BNE CODE_01BDCF                         ;$01BDC9 |
    STZ.w SpriteStatus_14C8,X               ;$01BDCB |
    RTS                                     ;$01BDCE |

CODE_01BDCF:
    DEY                                     ;$01BDCF |
    BPL CODE_01BDBA                         ;$01BDD0 |
    STZ.w SpriteWillAppear_18BF             ;$01BDD2 |
    RTS                                     ;$01BDD5 |

main_magikoopa_01BDD6:
    LDA.b #$01                              ;$01BDD6 |
    STA.w SpriteOnTongue_15D0,X             ;$01BDD8 |
    LDA.w SpriteOffscreenX_15A0,X           ;$01BDDB |
    BEQ CODE_01BDE2                         ;$01BDDE |
    STZ.b SpritePhase_C2,X                  ;$01BDE0 |
CODE_01BDE2:
    LDA.b SpritePhase_C2,X                  ;$01BDE2 |
    AND.b #$03                              ;$01BDE4 |
    JSL execute_pointer_0086DF              ;$01BDE6 |

magi_koopa_ptrs_01BDEA:
    dw magikoopa_find_spot_01BDF2           ;$01BDEA | 0 find spot
    dw magikoopa_fade_in_01BE5F             ;$01BDEC | 1 fade in
    dw magikoopa_shoot_magic_01BE6E         ;$01BDEE | 2 shooting magic
    dw magikoopa_fade_out_01BF16            ;$01BDF0 | 3 fade out

magikoopa_find_spot_01BDF2:
    LDA.w SpriteWillAppear_18BF             ;$01BDF2 |
    BEQ .CODE_01BDFB                        ;$01BDF5 |
    STZ.w SpriteStatus_14C8,X               ;$01BDF7 |
    RTS                                     ;$01BDFA |

.CODE_01BDFB:
    LDA.b SpriteLock_9D                     ;$01BDFB |
    BNE ..return_01BE5E                     ;$01BDFD |
    LDY.b #$24                              ;$01BDFF |
    STY.b ColorSettings_40                  ;$01BE01 |
    LDA.w SpriteStun_1540,X                 ;$01BE03 |
    BNE ..return_01BE5E                     ;$01BE06 |
    JSL get_RNG_01ACF7                      ;$01BE08 |
    CMP.b #$D1                              ;$01BE0C |
    BCS ..return_01BE5E                     ;$01BE0E |
    CLC                                     ;$01BE10 |
    ADC.b Layer1YPos_1C                     ;$01BE11 |
    AND.b #$F0                              ;$01BE13 |
    STA.b SpriteYPosLow_D8,X                ;$01BE15 |
    LDA.b Layer1YPos_1C+1                   ;$01BE17 |
    ADC.b #$00                              ;$01BE19 |
    STA.w SpriteYPosHigh_14D4,X             ;$01BE1B |
    JSL get_RNG_01ACF7                      ;$01BE1E |
    CLC                                     ;$01BE22 |
    ADC.b Layer1XPos_1A                     ;$01BE23 |
    AND.b #$F0                              ;$01BE25 |
    STA.b SpriteXPosLow_E4,X                ;$01BE27 |
    LDA.b Layer1XPos_1A+1                   ;$01BE29 |
    ADC.b #$00                              ;$01BE2B |
    STA.w SpriteXPosHigh_14E0,X             ;$01BE2D |
    JSR get_player_spr_relative_x_01AD30    ;$01BE30 |
    LDA $0F                                 ;$01BE33 |
    CLC                                     ;$01BE35 |
    ADC.b #$20                              ;$01BE36 |
    CMP.b #$40                              ;$01BE38 |
    BCC ..return_01BE5E                     ;$01BE3A |
    STZ.b SpriteYSpeed_AA,X                 ;$01BE3C |
    LDA.b #$01                              ;$01BE3E |
    STA.b SpriteXSpeed_B6,X                 ;$01BE40 |
    JSR sprite_layers_interaction_019140    ;$01BE42 |
    JSR is_on_ground_01800E                 ;$01BE45 |
    BEQ ..return_01BE5E                     ;$01BE48 |
    LDA.w SprMap16TouchHorizHigh_1862       ;$01BE4A |
    BNE ..return_01BE5E                     ;$01BE4D |
    INC.b SpritePhase_C2,X                  ;$01BE4F |
    STZ.w SpriteAnimationTimer_1570,X       ;$01BE51 |
    JSR CODE_01BE82                         ;$01BE54 |
    JSR get_player_spr_relative_x_01AD30    ;$01BE57 |
    TYA                                     ;$01BE5A |
    STA.w SpriteDir_157C,X                  ;$01BE5B |
..return_01BE5E:
    RTS                                     ;$01BE5E |

magikoopa_fade_in_01BE5F:
    JSR CODE_01C004                         ;$01BE5F |
    STZ.w SpriteAnimation_1602,X            ;$01BE62 |
    JSR draw_2_16x16_sprite_019D67          ;$01BE65 |
    RTS                                     ;$01BE68 |

DATA_01BE69:
    db $04,$02,$00

DATA_01BE6C:
    db $10,$F8

magikoopa_shoot_magic_01BE6E:
    STZ.w SpriteOnTongue_15D0,X             ;$01BE6E |
    JSR sprite_vs_sprite_or_mario_018FC1    ;$01BE71 |
    JSR get_player_spr_relative_x_01AD30    ;$01BE74 |
    TYA                                     ;$01BE77 |
    STA.w SpriteDir_157C,X                  ;$01BE78 |
    LDA.w SpriteStun_1540,X                 ;$01BE7B |
    BNE +                                   ;$01BE7E |\
    INC.b SpritePhase_C2,X                  ;$01BE80 ||
CODE_01BE82:                                ;        ||
    LDY.b #$34                              ;$01BE82 ||
    STY.b ColorSettings_40                  ;$01BE84 |/
+   CMP.b #$40                              ;$01BE86 |
    BNE ++                                  ;$01BE88 |
    PHA                                     ;$01BE8A |
    LDA.b SpriteLock_9D                     ;$01BE8B |
    ORA.w SpriteOffscreenX_15A0,X           ;$01BE8D |
    BNE +                                   ;$01BE90 |\
    JSR CODE_01BF1D                         ;$01BE92 |/
+   PLA                                     ;$01BE95 |
++  LSR                                     ;$01BE96 |
    LSR                                     ;$01BE97 |
    LSR                                     ;$01BE98 |
    LSR                                     ;$01BE99 |
    LSR                                     ;$01BE9A |
    LSR                                     ;$01BE9B |
    TAY                                     ;$01BE9C |
    PHY                                     ;$01BE9D |
    LDA.w SpriteStun_1540,X                 ;$01BE9E |
    LSR                                     ;$01BEA1 |
    LSR                                     ;$01BEA2 |
    LSR                                     ;$01BEA3 |
    AND.b #$01                              ;$01BEA4 |
    ORA.w DATA_01BE69,Y                     ;$01BEA6 |
    STA.w SpriteAnimation_1602,X            ;$01BEA9 |
    JSR draw_2_16x16_sprite_019D67          ;$01BEAC |
    LDA.w SpriteAnimation_1602,X            ;$01BEAF |
    SEC                                     ;$01BEB2 |
    SBC.b #$02                              ;$01BEB3 |
    CMP.b #$02                              ;$01BEB5 |
    BCC +                                   ;$01BEB7 |\
    LSR                                     ;$01BEB9 ||
    BCC +                                   ;$01BEBA ||
    LDA.w SpriteOAMIndex_15EA,X             ;$01BEBC ||
    TAX                                     ;$01BEBF ||
    INC.w $0301,X                           ;$01BEC0 ||
    LDX.w CurrentSprite_15E9                ;$01BEC3 |/
+   PLY                                     ;$01BEC6 |
    CPY.b #$01                              ;$01BEC7 |
    BNE +                                   ;$01BEC9 |\
    JSR try_create_sparkle_01B14E           ;$01BECB |/
+   LDA.w SpriteAnimation_1602,X            ;$01BECE |
    CMP.b #$04                              ;$01BED1 |
    BCC .return_01BF15                      ;$01BED3 |
    LDY.w SpriteDir_157C,X                  ;$01BED5 |
    LDA.b SpriteXPosLow_E4,X                ;$01BED8 |
    CLC                                     ;$01BEDA |
    ADC.w DATA_01BE6C,Y                     ;$01BEDB |
    SEC                                     ;$01BEDE |
    SBC.b Layer1XPos_1A                     ;$01BEDF |
    LDY.w SpriteOAMIndex_15EA,X             ;$01BEE1 |
    STA.w $0308,Y                           ;$01BEE4 |
    LDA.b SpriteYPosLow_D8,X                ;$01BEE7 |
    SEC                                     ;$01BEE9 |
    SBC.b Layer1YPos_1C                     ;$01BEEA |
    CLC                                     ;$01BEEC |
    ADC.b #$10                              ;$01BEED |
    STA.w $0309,Y                           ;$01BEEF |
    LDA.w SpriteDir_157C,X                  ;$01BEF2 |
    LSR                                     ;$01BEF5 |
    LDA.b #$00                              ;$01BEF6 |
    BCS +                                   ;$01BEF8 |\
    ORA.b #$40                              ;$01BEFA |/
+   ORA.b SpriteYXPPCCCT_64                 ;$01BEFC |
    ORA.w SpriteYXPPCCCT_15F6,X             ;$01BEFE |
    STA.w $030B,Y                           ;$01BF01 |
    LDA.b #$99                              ;$01BF04 |
    STA.w $030A,Y                           ;$01BF06 |
    TYA                                     ;$01BF09 |
    LSR                                     ;$01BF0A |
    LSR                                     ;$01BF0B |
    TAY                                     ;$01BF0C |
    LDA.b #$00                              ;$01BF0D |
    ORA.w SpriteOffscreenX_15A0,X           ;$01BF0F |
    STA.w OAMTileSize_0420+$42,Y            ;$01BF12 | $0462,Y
.return_01BF15:
    RTS                                     ;$01BF15 |

magikoopa_fade_out_01BF16:
    JSR CODE_01BFE3                         ;$01BF16 |
    JSR draw_2_16x16_sprite_019D67          ;$01BF19 |
    RTS                                     ;$01BF1C |

CODE_01BF1D:
    LDY.b #$09                              ;$01BF1D |
CODE_01BF1F:
    LDA.w SpriteStatus_14C8,Y               ;$01BF1F |
    BEQ CODE_01BF28                         ;$01BF22 |
    DEY                                     ;$01BF24 |
    BPL CODE_01BF1F                         ;$01BF25 |
    RTS                                     ;$01BF27 |

CODE_01BF28:
    LDA.b #!SFXMagikoopaMagic_10            ;$01BF28 |
    STA.w SPCIO0_1DF9                       ;$01BF2A |
    LDA.b #!StatusNormal_08                 ;$01BF2D |
    STA.w SpriteStatus_14C8,Y               ;$01BF2F |
    LDA.b #!MagikoopaMagic_20               ;$01BF32 |
    STA.w SpriteNumber_9E,Y                 ;$01BF34 |
    LDA.b SpriteXPosLow_E4,X                ;$01BF37 |
    STA.w SpriteXPosLow_E4,Y                ;$01BF39 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01BF3C |
    STA.w SpriteXPosHigh_14E0,Y             ;$01BF3F |
    LDA.b SpriteYPosLow_D8,X                ;$01BF42 |
    CLC                                     ;$01BF44 |
    ADC.b #$0A                              ;$01BF45 |
    STA.w SpriteYPosLow_D8,Y                ;$01BF47 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01BF4A |
    ADC.b #$00                              ;$01BF4D |
    STA.w SpriteYPosHigh_14D4,Y             ;$01BF4F |
    TYX                                     ;$01BF52 |
    JSL init_sprite_tables_07F7D2           ;$01BF53 |
    LDA.b #$20                              ;$01BF57 |
    JSR CODE_01BF6A                         ;$01BF59 |
    LDX.w CurrentSprite_15E9                ;$01BF5C |
    LDA $00                                 ;$01BF5F |
    STA.w SpriteYSpeed_AA,Y                 ;$01BF61 |
    LDA $01                                 ;$01BF64 |
    STA.w SpriteXSpeed_B6,Y                 ;$01BF66 |
    RTS                                     ;$01BF69 |

CODE_01BF6A:
    STA $01                                 ;$01BF6A |
    PHX                                     ;$01BF6C |
    PHY                                     ;$01BF6D |
    JSR CODE_01AD42                         ;$01BF6E |
    STY $02                                 ;$01BF71 |
    LDA $0E                                 ;$01BF73 |
    BPL CODE_01BF7C                         ;$01BF75 |
    EOR.b #$FF                              ;$01BF77 |
    CLC                                     ;$01BF79 |
    ADC.b #$01                              ;$01BF7A |
CODE_01BF7C:
    STA $0C                                 ;$01BF7C |
    JSR get_player_spr_relative_x_01AD30    ;$01BF7E |
    STY $03                                 ;$01BF81 |
    LDA $0F                                 ;$01BF83 |
    BPL CODE_01BF8C                         ;$01BF85 |
    EOR.b #$FF                              ;$01BF87 |
    CLC                                     ;$01BF89 |
    ADC.b #$01                              ;$01BF8A |
CODE_01BF8C:
    STA $0D                                 ;$01BF8C |
    LDY.b #$00                              ;$01BF8E |
    LDA $0D                                 ;$01BF90 |
    CMP $0C                                 ;$01BF92 |
    BCS CODE_01BF9F                         ;$01BF94 |
    INY                                     ;$01BF96 |
    PHA                                     ;$01BF97 |
    LDA $0C                                 ;$01BF98 |
    STA $0D                                 ;$01BF9A |
    PLA                                     ;$01BF9C |
    STA $0C                                 ;$01BF9D |
CODE_01BF9F:
    LDA.b #$00                              ;$01BF9F |
    STA $0B                                 ;$01BFA1 |
    STA $00                                 ;$01BFA3 |
    LDX $01                                 ;$01BFA5 |
CODE_01BFA7:
    LDA $0B                                 ;$01BFA7 |
    CLC                                     ;$01BFA9 |
    ADC $0C                                 ;$01BFAA |
    CMP $0D                                 ;$01BFAC |
    BCC CODE_01BFB4                         ;$01BFAE |
    SBC $0D                                 ;$01BFB0 |
    INC $00                                 ;$01BFB2 |
CODE_01BFB4:
    STA $0B                                 ;$01BFB4 |
    DEX                                     ;$01BFB6 |
    BNE CODE_01BFA7                         ;$01BFB7 |
    TYA                                     ;$01BFB9 |
    BEQ CODE_01BFC6                         ;$01BFBA |
    LDA $00                                 ;$01BFBC |
    PHA                                     ;$01BFBE |
    LDA $01                                 ;$01BFBF |
    STA $00                                 ;$01BFC1 |
    PLA                                     ;$01BFC3 |
    STA $01                                 ;$01BFC4 |
CODE_01BFC6:
    LDA $00                                 ;$01BFC6 |
    LDY $02                                 ;$01BFC8 |
    BEQ CODE_01BFD3                         ;$01BFCA |
    EOR.b #$FF                              ;$01BFCC |
    CLC                                     ;$01BFCE |
    ADC.b #$01                              ;$01BFCF |
    STA $00                                 ;$01BFD1 |
CODE_01BFD3:
    LDA $01                                 ;$01BFD3 |
    LDY $03                                 ;$01BFD5 |
    BEQ CODE_01BFE0                         ;$01BFD7 |
    EOR.b #$FF                              ;$01BFD9 |
    CLC                                     ;$01BFDB |
    ADC.b #$01                              ;$01BFDC |
    STA $01                                 ;$01BFDE |
CODE_01BFE0:
    PLY
    PLX                                     ;$01BFE1 |
    RTS                                     ;$01BFE2 |

CODE_01BFE3:
    LDA.w SpriteStun_1540,X                 ;$01BFE3 |
    BNE return_01C000                       ;$01BFE6 |
    LDA.b #$02                              ;$01BFE8 |
    STA.w SpriteStun_1540,X                 ;$01BFEA |
    DEC.w SpriteAnimationTimer_1570,X       ;$01BFED |
    LDA.w SpriteAnimationTimer_1570,X       ;$01BFF0 |
    CMP.b #$00                              ;$01BFF3 |
    BNE CODE_01C001                         ;$01BFF5 |
    INC.b SpritePhase_C2,X                  ;$01BFF7 |
    LDA.b #$10                              ;$01BFF9 |
    STA.w SpriteStun_1540,X                 ;$01BFFB |
    PLA                                     ;$01BFFE |
    PLA                                     ;$01BFFF |
return_01C000:
    RTS                                     ;$01C000 |

CODE_01C001:
    JMP CODE_01C028                         ;$01C001 |

CODE_01C004:
    LDA.w SpriteStun_1540,X                 ;$01C004 |
    BNE CODE_01C05E                         ;$01C007 |
    LDA.b #$04                              ;$01C009 |
    STA.w SpriteStun_1540,X                 ;$01C00B |
    INC.w SpriteAnimationTimer_1570,X       ;$01C00E |
    LDA.w SpriteAnimationTimer_1570,X       ;$01C011 |
    CMP.b #$09                              ;$01C014 |
    BNE CODE_01C01C                         ;$01C016 |
    LDY.b #$24                              ;$01C018 |
    STY.b ColorSettings_40                  ;$01C01A |
CODE_01C01C:
    CMP.b #$09                              ;$01C01C |
    BNE CODE_01C028                         ;$01C01E |
    INC.b SpritePhase_C2,X                  ;$01C020 |
    LDA.b #$70                              ;$01C022 |
    STA.w SpriteStun_1540,X                 ;$01C024 |
    RTS                                     ;$01C027 |

CODE_01C028:
    LDA.w SpriteAnimationTimer_1570,X       ;$01C028 |
    DEC A                                   ;$01C02B |
    ASL                                     ;$01C02C |
    ASL                                     ;$01C02D |
    ASL                                     ;$01C02E |
    ASL                                     ;$01C02F |
    TAX                                     ;$01C030 |
    STZ $00                                 ;$01C031 |
    LDY.w DynPaletteIndex_0681              ;$01C033 |
CODE_01C036:
    LDA.l magi_koopa_pals_03B902,X          ;$01C036 |
    STA.w DynPaletteTable_0682+2,Y          ;$01C03A | $0684,Y
    INY                                     ;$01C03D |
    INX                                     ;$01C03E |
    INC $00                                 ;$01C03F |
    LDA $00                                 ;$01C041 |
    CMP.b #$10                              ;$01C043 |
    BNE CODE_01C036                         ;$01C045 |
    LDX.w DynPaletteIndex_0681              ;$01C047 |
    LDA.b #$10                              ;$01C04A |
    STA.w DynPaletteTable_0682,X            ;$01C04C |
    LDA.b #$F0                              ;$01C04F |
    STA.w DynPaletteTable_0682+1,X          ;$01C051 | $0683,X
    STZ.w DynPaletteTable_0682+$12,X        ;$01C054 | $0694,X
    TXA                                     ;$01C057 |
    CLC                                     ;$01C058 |
    ADC.b #$12                              ;$01C059 |
    STA.w DynPaletteIndex_0681              ;$01C05B |
CODE_01C05E:
    LDX.w CurrentSprite_15E9                ;$01C05E |
    RTS                                     ;$01C061 |

.unreachable:
    JSR init_goal_tape_01C075               ;$01C062 |
    LDA.b SpriteYPosLow_D8,X                ;$01C065 |
    SEC                                     ;$01C067 |
    SBC.b #$4C                              ;$01C068 |
    STA.b SpriteYPosLow_D8,X                ;$01C06A |
    LDA.w SpriteYPosHigh_14D4,X             ;$01C06C |
    SBC.b #$00                              ;$01C06F |
    STA.w SpriteYPosHigh_14D4,X             ;$01C071 |
    RTS                                     ;$01C074 |

init_goal_tape_01C075:
    LDA.b SpriteXPosLow_E4,X                ;$01C075 |
    SEC                                     ;$01C077 |
    SBC.b #$08                              ;$01C078 |
    STA.b SpritePhase_C2,X                  ;$01C07A |
    LDA.w SpriteXPosHigh_14E0,X             ;$01C07C |
    SBC.b #$00                              ;$01C07F |
    STA.w Sprite_151C,X                     ;$01C081 |
    LDA.b SpriteYPosLow_D8,X                ;$01C084 |
    STA.w Sprite_1528,X                     ;$01C086 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01C089 |
    STA.w SpriteMisc_187B,X                 ;$01C08C |
    AND.b #$01                              ;$01C08F |
    STA.w SpriteYPosHigh_14D4,X             ;$01C091 |
    STA.w Sprite_1534,X                     ;$01C094 |
    RTS                                     ;$01C097 |

main_goal_tape_01C098:
    JSR CODE_01C12D                         ;$01C098 |
    LDA.b SpriteLock_9D                     ;$01C09B |
    BNE +                                   ;$01C09D |
    LDA.w SpriteAnimation_1602,X            ;$01C09F |
    BEQ .handle_tape_01C0A7                 ;$01C0A2 |
+   RTS                                     ;$01C0A4 |

.DATA_01C0A5:
    db $10,$F0

.handle_tape_01C0A7:
    LDA.w SpriteStun_1540,X                 ;$01C0A7 |
    BNE +                                   ;$01C0AA |\
    LDA.b #$7C                              ;$01C0AC ||
    STA.w SpriteStun_1540,X                 ;$01C0AE ||
    INC.w SpriteBlocked_1588,X              ;$01C0B1 |/
+   LDA.w SpriteBlocked_1588,X              ;$01C0B4 |
    AND.b #$01                              ;$01C0B7 |
    TAY                                     ;$01C0B9 |
    LDA.w .DATA_01C0A5,Y                    ;$01C0BA |
    STA.b SpriteYSpeed_AA,X                 ;$01C0BD |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C0BF |
    LDA.b SpritePhase_C2,X                  ;$01C0C2 |
    STA $00                                 ;$01C0C4 |
    LDA.w Sprite_151C,X                     ;$01C0C6 |
    STA $01                                 ;$01C0C9 |
    REP #$20                                ;$01C0CB | A->16
    LDA.b PlayerXPos_94                     ;$01C0CD |
    SEC                                     ;$01C0CF |
    SBC $00                                 ;$01C0D0 |
    CMP.w #$0010                            ;$01C0D2 |
    SEP #$20                                ;$01C0D5 | A->8
    BCS return_01C12C                       ;$01C0D7 |
    LDA.w Sprite_1528,X                     ;$01C0D9 |
    CMP.b PlayerYPos_96                     ;$01C0DC |
    LDA.w Sprite_1534,X                     ;$01C0DE |
    AND.b #$01                              ;$01C0E1 |
    SBC.b PlayerYPos_96+1                   ;$01C0E3 |
    BCC return_01C12C                       ;$01C0E5 |\ if player is touching the effective goal tape activation area:
    LDA.w SpriteMisc_187B,X                 ;$01C0E7 ||
    LSR                                     ;$01C0EA ||
    LSR                                     ;$01C0EB ||
    STA.w SecretGoalTape_141C               ;$01C0EC ||
    LDA.b #!MusicStageClear_0C              ;$01C0EF ||
    STA.w SPCIO2_1DFB                       ;$01C0F1 ||
    LDA.b #$FF                              ;$01C0F4 ||
    STA.w MusicBackup_0DDA                  ;$01C0F6 ||
    LDA.b #$FF                              ;$01C0F9 ||
    STA.w EndLevelTimer_1493                ;$01C0FB ||
    STZ.w StarTimer_1490                    ;$01C0FE ||
    INC.w SpriteAnimation_1602,X            ;$01C101 ||
    JSR mario_sprite_interact_01A7E4        ;$01C104 ||
    BCC CODE_01C125                         ;$01C107 ||\ if touching the actual sprite:
    LDA.b #!SFXBulletBill_09                ;$01C109 |||
    STA.w SPCIO3_1DFC                       ;$01C10B |||
    INC.w Sprite_160E,X                     ;$01C10E |||
    LDA.w Sprite_1528,X                     ;$01C111 |||
    SEC                                     ;$01C114 |||
    SBC.b SpriteYPosLow_D8,X                ;$01C115 |||
    STA.w Sprite_1594,X                     ;$01C117 |||
    LDA.b #$80                              ;$01C11A |||
    STA.w SpriteStun_1540,X                 ;$01C11C |||
    JSL CODE_07F252                         ;$01C11F ||/
    BRA CODE_01C128                         ;$01C123 |/

CODE_01C125:
    STZ.w dnctswye_1686,X                   ;$01C125 |
CODE_01C128:
    JSL trigger_goal_tape_00FA80            ;$01C128 |
return_01C12C:
    RTS                                     ;$01C12C |

CODE_01C12D:
    LDA.w Sprite_160E,X                     ;$01C12D |
    BNE CODE_01C175                         ;$01C130 |
    JSR get_draw_info_bnk1_01A365           ;$01C132 |
    LDA $00                                 ;$01C135 |
    SEC                                     ;$01C137 |
    SBC.b #$08                              ;$01C138 |
    STA.w $0300,Y                           ;$01C13A |
    CLC                                     ;$01C13D |
    ADC.b #$08                              ;$01C13E |
    STA.w $0304,Y                           ;$01C140 |
    CLC                                     ;$01C143 |
    ADC.b #$08                              ;$01C144 |
    STA.w $0308,Y                           ;$01C146 |
    LDA $01                                 ;$01C149 |
    CLC                                     ;$01C14B |
    ADC.b #$08                              ;$01C14C |
    STA.w $0301,Y                           ;$01C14E |
    STA.w $0305,Y                           ;$01C151 |
    STA.w $0309,Y                           ;$01C154 |
    LDA.b #$D4                              ;$01C157 |
    STA.w $0302,Y                           ;$01C159 |
    INC A                                   ;$01C15C |
    STA.w $0306,Y                           ;$01C15D |
    STA.w $030A,Y                           ;$01C160 |
    LDA.b #$32                              ;$01C163 |
    STA.w $0303,Y                           ;$01C165 |
    STA.w $0307,Y                           ;$01C168 |
    STA.w $030B,Y                           ;$01C16B |
    LDY.b #$00                              ;$01C16E |
    LDA.b #$02                              ;$01C170 |
    JMP finish_OAM_write_01B7BB             ;$01C172 |

CODE_01C175:
    LDA.w SpriteStun_1540,X                 ;$01C175 |
    BEQ CODE_01C17F                         ;$01C178 |
    JSL CODE_07F1CA                         ;$01C17A |
    RTS                                     ;$01C17E |

CODE_01C17F:
    STZ.w SpriteStatus_14C8,X               ;$01C17F |
    RTS                                     ;$01C182 |

main_growing_vine_01C183:
    LDA.b SpriteYXPPCCCT_64                 ;$01C183 |
    PHA                                     ;$01C185 |
    LDA.w SpriteStun_1540,X                 ;$01C186 |
    CMP.b #$20                              ;$01C189 |
    BCC CODE_01C191                         ;$01C18B |
    LDA.b #!Priority1_10                    ;$01C18D |
    STA.b SpriteYXPPCCCT_64                 ;$01C18F |
CODE_01C191:
    JSR draw_16x16_sprite_019F0D            ;$01C191 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01C194 |
    LDA.b Frame_14                          ;$01C197 |
    LSR                                     ;$01C199 |
    LSR                                     ;$01C19A |
    LSR                                     ;$01C19B |
    LSR                                     ;$01C19C |
    LDA.b #$AC                              ;$01C19D |
    BCC CODE_01C1A3                         ;$01C19F |
    LDA.b #$AE                              ;$01C1A1 |
CODE_01C1A3:
    STA.w $0302,Y                           ;$01C1A3 |
    PLA                                     ;$01C1A6 |
    STA.b SpriteYXPPCCCT_64                 ;$01C1A7 |
    LDA.b SpriteLock_9D                     ;$01C1A9 |
    BNE return_01C1ED                       ;$01C1AB |
    LDA.b #$F0                              ;$01C1AD |
    STA.b SpriteYSpeed_AA,X                 ;$01C1AF |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C1B1 |
    LDA.w SpriteStun_1540,X                 ;$01C1B4 |
    CMP.b #$20                              ;$01C1B7 |
    BCS CODE_01C1CB                         ;$01C1B9 |
    JSR sprite_layers_interaction_019140    ;$01C1BB |
    LDA.w SpriteBlocked_1588,X              ;$01C1BE |
    BNE CODE_01C1C8                         ;$01C1C1 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01C1C3 |
    BPL CODE_01C1CB                         ;$01C1C6 |
CODE_01C1C8:
    JMP erase_sprite_offscreen_01AC80       ;$01C1C8 |

CODE_01C1CB:
    LDA.b SpriteYPosLow_D8,X                ;$01C1CB |
    AND.b #$0F                              ;$01C1CD |
    CMP.b #$00                              ;$01C1CF |
    BNE return_01C1ED                       ;$01C1D1 |
    LDA.b SpriteXPosLow_E4,X                ;$01C1D3 |
    STA.b InteractionPtXPos_9A              ;$01C1D5 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01C1D7 |
    STA.b InteractionPtXPos_9A+1            ;$01C1DA |
    LDA.b SpriteYPosLow_D8,X                ;$01C1DC |
    STA.b InteractionPtYPos_98              ;$01C1DE |
    LDA.w SpriteYPosHigh_14D4,X             ;$01C1E0 |
    STA.b InteractionPtYPos_98+1            ;$01C1E3 |
    LDA.b #!GenVine_03                      ;$01C1E5 |
    STA.b TileGenerate_9C                   ;$01C1E7 |
    JSL generate_tile_00BEB0                ;$01C1E9 |
return_01C1ED:
    RTS                                     ;$01C1ED |

DATA_01C1EE:
    db $FF,$01

DATA_01C1F0:
    db $F0,$10

main_balloon_key_fly_spr_01C1F2:
    LDA.w SpriteStatus_14C8,X               ;$01C1F2 |
    CMP.b #!StatusPowerup_0C                ;$01C1F5 |
    BEQ .frozen_sprite_01C255               ;$01C1F7 |
    LDA.b SpriteLock_9D                     ;$01C1F9 |
    BNE .frozen_sprite_01C255               ;$01C1FB |
    LDA.b SpriteNumber_9E,X                 ;$01C1FD |
    CMP.b #!PBalloon_7D                     ;$01C1FF |
    BNE .not_stunned_balloon_01C21D         ;$01C201 |
    LDA.w SpriteStun_1540,X                 ;$01C203 |
    BEQ .not_stunned_balloon_01C21D         ;$01C206 |\
    LDA.b SpriteYXPPCCCT_64                 ;$01C208 || rise P-Balloon out of block:
    PHA                                     ;$01C20A ||
    LDA.b #!Priority1_10                    ;$01C20B ||
    STA.b SpriteYXPPCCCT_64                 ;$01C20D ||
    JSR CODE_01C61A                         ;$01C20F ||
    PLA                                     ;$01C212 ||
    STA.b SpriteYXPPCCCT_64                 ;$01C213 ||
    LDA.b #$F8                              ;$01C215 ||
    STA.b SpriteYSpeed_AA,X                 ;$01C217 ||
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C219 ||
    RTS                                     ;$01C21C |/

.not_stunned_balloon_01C21D:
    LDA.b Frame_13                          ;$01C21D |
    AND.b #$01                              ;$01C21F |
    BNE +                                   ;$01C221 |\
    LDA.w Sprite_151C,X                     ;$01C223 ||
    AND.b #$01                              ;$01C226 ||
    TAY                                     ;$01C228 ||
    LDA.b SpriteYSpeed_AA,X                 ;$01C229 ||
    CLC                                     ;$01C22B ||
    ADC.w DATA_01C1EE,Y                     ;$01C22C ||
    STA.b SpriteYSpeed_AA,X                 ;$01C22F ||
    CMP.w DATA_01C1F0,Y                     ;$01C231 ||
    BNE +                                   ;$01C234 ||
    INC.w Sprite_151C,X                     ;$01C236 |/
+   LDA.b #$0C                              ;$01C239 |
    STA.b SpriteXSpeed_B6,X                 ;$01C23B |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01C23D |
    LDA.b SpriteYSpeed_AA,X                 ;$01C240 |
    PHA                                     ;$01C242 |
    CLC                                     ;$01C243 |
    SEC                                     ;$01C244 |
    SBC.b #$02                              ;$01C245 |
    STA.b SpriteYSpeed_AA,X                 ;$01C247 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C249 |
    PLA                                     ;$01C24C |
    STA.b SpriteYSpeed_AA,X                 ;$01C24D |
    JSR handle_sprite_offscreen_01AC31      ;$01C24F |
    INC.w SpriteAnimationTimer_1570,X       ;$01C252 |
.frozen_sprite_01C255:
    LDA.b SpriteNumber_9E,X                 ;$01C255 |
    CMP.b #!PBalloon_7D                     ;$01C257 |
    BNE .not_balloon_01C262                 ;$01C259 |\
    LDA.b #$01                              ;$01C25B ||
    STA.w SpriteDir_157C,X                  ;$01C25D ||
    BRA .handle_phase_01C27F                ;$01C260 |/

.not_balloon_01C262:
    LDA.b SpritePhase_C2,X                  ;$01C262 |
    CMP.b #$02                              ;$01C264 |
    BNE ..no_sparkles_01C27C                ;$01C266 |\
    LDA.b Frame_13                          ;$01C268 || create sparkles around sprite
    AND.b #$03                              ;$01C26A || and change its OAM tile properties
    BNE +                                   ;$01C26C ||
    JSR try_create_sparkle_01B14E           ;$01C26E ||
+   LDA.b Frame_14                          ;$01C271 ||
    LSR                                     ;$01C273 ||
    AND.b #$0E                              ;$01C274 ||
    EOR.w SpriteYXPPCCCT_15F6,X             ;$01C276 ||
    STA.w SpriteYXPPCCCT_15F6,X             ;$01C279 |/
..no_sparkles_01C27C:
    JSR CODE_019E95                         ;$01C27C |
.handle_phase_01C27F:
    LDA.b SpritePhase_C2,X                  ;$01C27F |
    BEQ .normal_phase_01C287                ;$01C281 |
    JSR get_draw_info_bnk1_01A365           ;$01C283 |
    RTS                                     ;$01C286 |

.normal_phase_01C287:
    JSR CODE_01C61A                         ;$01C287 |
    JSR mario_sprite_interact_01A7E4        ;$01C28A |
    BCC .return_01C2D2                      ;$01C28D |
    LDA.b SpriteNumber_9E,X                 ;$01C28F |
    CMP.b #!YoshiWings_7E                   ;$01C291 |
    BNE .CODE_01C2A6                        ;$01C293 |\
    JSR create_glitter_if_free_01C4F0       ;$01C295 ||
    LDA.b #$05                              ;$01C298 ||
    JSL ADDR_05B329                         ;$01C29A ||
    LDA.b #$03                              ;$01C29E ||
    JSL give_points_02ACE5                  ;$01C2A0 ||
    BRA .erase_flying_sprite_01C30F         ;$01C2A4 |/

.CODE_01C2A6:
    CMP.b #!GoldenMushroom_7F               ;$01C2A6 |
    BNE .CODE_01C2AF                        ;$01C2A8 |
    JSR give_mario_1_up_01C5FE              ;$01C2AA |\ handle Golden Mushroom
    BRA .erase_flying_sprite_01C30F         ;$01C2AD |/

.CODE_01C2AF:
    CMP.b #!Key_80                          ;$01C2AF |
    BNE .CODE_01C2CE                        ;$01C2B1 |
    LDA.b PlayerYSpeed_7D                   ;$01C2B3 |
    BMI .return_01C2D2                      ;$01C2B5 |
    LDA.b #!StatusCarryable_09              ;$01C2B7 |
    STA.w SpriteStatus_14C8,X               ;$01C2B9 |
    LDA.b #$D0                              ;$01C2BC |
    STA.b PlayerYSpeed_7D                   ;$01C2BE |
    STZ.b SpriteYSpeed_AA,X                 ;$01C2C0 |
    STZ.w SpriteStun_1540,X                 ;$01C2C2 |
    LDA.w dpmksPiS_167A,X                   ;$01C2C5 |
    AND.b #$7F                              ;$01C2C8 |
    STA.w dpmksPiS_167A,X                   ;$01C2CA |
    RTS                                     ;$01C2CD |

.CODE_01C2CE:
    CMP.b #!PBalloon_7D                     ;$01C2CE |
    BEQ .handle_carried_pballoon_01C2D3     ;$01C2D0 |
.return_01C2D2:
    RTS                                     ;$01C2D2 |

.handle_carried_pballoon_01C2D3:
    LDY.b #$0B                              ;$01C2D3 | Y: sprite slot
-   LDA.w SpriteStatus_14C8,Y               ;$01C2D5 |\
    CMP.b #!StatusCarried_0B                ;$01C2D8 || release every carried item
    BNE +                                   ;$01C2DA || except P-Balloons
    LDA.w SpriteNumber_9E,Y                 ;$01C2DC ||
    CMP.b #!PBalloon_7D                     ;$01C2DF ||
    BEQ +                                   ;$01C2E1 ||
    LDA.b #!StatusCarryable_09              ;$01C2E3 ||
    STA.w SpriteStatus_14C8,Y               ;$01C2E5 ||
+   DEY                                     ;$01C2E8 ||
    BPL -                                   ;$01C2E9 |/
    LDA.b #!StatusEmpty_00                  ;$01C2EB |
    LDY.w PBalloonFlag_13F3                 ;$01C2ED |
    BNE +                                   ;$01C2F0 |\
    LDA.b #!StatusCarried_0B                ;$01C2F2 |/
+   STA.w SpriteStatus_14C8,X               ;$01C2F4 | erase the P-Balloon if the timer is zero
    LDA.b PlayerYSpeed_7D                   ;$01C2F7 |
    STA.b SpriteYSpeed_AA,X                 ;$01C2F9 | mirror player speeds on sprite
    LDA.b PlayerXSpeed_7B                   ;$01C2FB |
    STA.b SpriteXSpeed_B6,X                 ;$01C2FD |
    LDA.b #$09                              ;$01C2FF |
    STA.w PBalloonFlag_13F3                 ;$01C301 | set inflation animation
    LDA.b #$FF                              ;$01C304 |
    STA.w PBalloonTimer_1891                ;$01C306 |
    LDA.b #!SFXPBalloon_1E                  ;$01C309 |
    STA.w SPCIO0_1DF9                       ;$01C30B |
    RTS                                     ;$01C30E |

.erase_flying_sprite_01C30F:
    STZ.w SpriteStatus_14C8,X               ;$01C30F |
    RTS                                     ;$01C312 |

changing_item_sprite_01C313:
    db $74,$75,$77,$76

main_changing_item_01C317:
    LDA.b #$01                              ;$01C317 |
    STA.w Sprite_151C,X                     ;$01C319 |
    LDA.w SpriteOnTongue_15D0,X             ;$01C31C |
    BNE CODE_01C324                         ;$01C31F |
    INC.w SpriteMisc_187B,X                 ;$01C321 |
CODE_01C324:
    LDA.w SpriteMisc_187B,X                 ;$01C324 |
    LSR                                     ;$01C327 |
    LSR                                     ;$01C328 |
    LSR                                     ;$01C329 |
    LSR                                     ;$01C32A |
    LSR                                     ;$01C32B |
    LSR                                     ;$01C32C |
    AND.b #$03                              ;$01C32D |
    TAY                                     ;$01C32F |
    LDA.w changing_item_sprite_01C313,Y     ;$01C330 |
    STA.b SpriteNumber_9E,X                 ;$01C333 |
    JSL load_sprite_tables_07F78B           ;$01C335 |
    JSR main_powerup_01C353                 ;$01C339 |
    LDA.b #!ChangingItem_81                 ;$01C33C |
    STA.b SpriteNumber_9E,X                 ;$01C33E |
    JSL load_sprite_tables_07F78B           ;$01C340 |
    RTS                                     ;$01C344 |

eaten_berry_gfx_prop_01C345:
    db $02,$02,$04,$06

main_fireflower_01C349:
    LDA.b Frame_14                          ;$01C349 |
    AND.b #$08                              ;$01C34B |
    LSR                                     ;$01C34D |
    LSR                                     ;$01C34E |
    LSR                                     ;$01C34F |
    STA.w SpriteDir_157C,X                  ;$01C350 |
main_powerup_01C353:
    LDA.w Sprite_160E,X                     ;$01C353 |
    BEQ CODE_01C371                         ;$01C356 |
draw_berry_gfx_01C358:
    JSR draw_16x16_sprite_019F0D            ;$01C358 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01C35B |
    LDA.b #$80                              ;$01C35E |
    STA.w $0302,Y                           ;$01C360 |
    PHX                                     ;$01C363 |
    LDX.w EatenBerryType_18D6               ;$01C364 |
    LDA.w eaten_berry_gfx_prop_01C345,X     ;$01C367 |
    ORA.b SpriteYXPPCCCT_64                 ;$01C36A |
    STA.w $0303,Y                           ;$01C36C |
    PLX                                     ;$01C36F |
    RTS                                     ;$01C370 |

CODE_01C371:
    LDA.b SpriteYXPPCCCT_64                 ;$01C371 |
    PHA                                     ;$01C373 |
    JSR CODE_01C4AC                         ;$01C374 |
    LDA.w Sprite_1534,X                     ;$01C377 |
    BEQ CODE_01C38F                         ;$01C37A |
    LDA.b SpriteLock_9D                     ;$01C37C |
    BNE CODE_01C387                         ;$01C37E |
    LDA.b #$10                              ;$01C380 |
    STA.b SpriteYSpeed_AA,X                 ;$01C382 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C384 |
CODE_01C387:
    LDA.b Frame_14                          ;$01C387 |
    AND.b #$0C                              ;$01C389 |
    BNE CODE_01C3AB                         ;$01C38B |
    PLA                                     ;$01C38D |
    RTS                                     ;$01C38E |

CODE_01C38F:
    LDA.w SpriteStun_1540,X                 ;$01C38F |
    BEQ CODE_01C3AE                         ;$01C392 |
    JSR sprite_layers_interaction_019140    ;$01C394 |
    LDA.w Sprite_1528,X                     ;$01C397 |
    BNE CODE_01C3A0                         ;$01C39A |
    LDA.b #!Priority1_10                    ;$01C39C |
    STA.b SpriteYXPPCCCT_64                 ;$01C39E |
CODE_01C3A0:
    LDA.b SpriteLock_9D                     ;$01C3A0 |
    BNE CODE_01C3AB                         ;$01C3A2 |
    LDA.b #$FC                              ;$01C3A4 |
    STA.b SpriteYSpeed_AA,X                 ;$01C3A6 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C3A8 |
CODE_01C3AB:
    JMP CODE_01C48D                         ;$01C3AB |

CODE_01C3AE:
    LDA.b SpriteLock_9D                     ;$01C3AE |
    BNE CODE_01C3AB                         ;$01C3B0 |
    LDA.w SpriteStatus_14C8,X               ;$01C3B2 |
    CMP.b #!StatusPowerup_0C                ;$01C3B5 |
    BEQ CODE_01C3AB                         ;$01C3B7 |
    LDA.b SpriteNumber_9E,X                 ;$01C3B9 |
    CMP.b #!Star_76                         ;$01C3BB |
    BNE CODE_01C3BF                         ;$01C3BD |
CODE_01C3BF:
    INC.w SpriteAnimationTimer_1570,X       ;$01C3BF |
    JSR CODE_018DBB                         ;$01C3C2 |
    LDA.b SpriteNumber_9E,X                 ;$01C3C5 |
    CMP.b #!Flower_75                       ;$01C3C7 |
    BNE CODE_01C3D2                         ;$01C3C9 |
    LDA.w Sprite_151C,X                     ;$01C3CB |
    BNE CODE_01C3D2                         ;$01C3CE |
    STZ.b SpriteXSpeed_B6,X                 ;$01C3D0 |
CODE_01C3D2:
    CMP.b #!Star_76                         ;$01C3D2 |
    BEQ CODE_01C3E1                         ;$01C3D4 |
    CMP.b #!Coin_21                         ;$01C3D6 |
    BEQ CODE_01C3E1                         ;$01C3D8 |
    LDA.w Sprite_151C,X                     ;$01C3DA |
    BNE CODE_01C3E1                         ;$01C3DD |
    ASL.b SpriteXSpeed_B6,X                 ;$01C3DF |
CODE_01C3E1:
    LDA.b SpritePhase_C2,X                  ;$01C3E1 |
    BEQ CODE_01C3F3                         ;$01C3E3 |
    BMI CODE_01C3F1                         ;$01C3E5 |
    JSR sprite_layers_interaction_019140    ;$01C3E7 |
    LDA.w SpriteBlocked_1588,X              ;$01C3EA |
    BNE CODE_01C3F1                         ;$01C3ED |
    STZ.b SpritePhase_C2,X                  ;$01C3EF |
CODE_01C3F1:
    BRA CODE_01C437                         ;$01C3F1 |

CODE_01C3F3:
    LDA.w IRQNMICommand_0D9B                ;$01C3F3 |
    CMP.b #!IRQNMIBowser_C1                 ;$01C3F6 |
    BEQ CODE_01C42C                         ;$01C3F8 |
    BIT.w IRQNMICommand_0D9B                ;$01C3FA |
    BVC CODE_01C42C                         ;$01C3FD |
    STZ.w SpriteBlocked_1588,X              ;$01C3FF |
    STZ.b SpriteXSpeed_B6,X                 ;$01C402 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01C404 |
    BNE ADDR_01C41E                         ;$01C407 |
    LDA.b SpriteYPosLow_D8,X                ;$01C409 |
    CMP.b #$A0                              ;$01C40B |
    BCC ADDR_01C41E                         ;$01C40D |
    AND.b #$F0                              ;$01C40F |
    STA.b SpriteYPosLow_D8,X                ;$01C411 |
    LDA.w SpriteBlocked_1588,X              ;$01C413 |
    ORA.b #$04                              ;$01C416 |
    STA.w SpriteBlocked_1588,X              ;$01C418 |
    JSR CODE_018DBB                         ;$01C41B |
ADDR_01C41E:
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01C41E |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C421 |
    INC.b SpriteYSpeed_AA,X                 ;$01C424 |
    INC.b SpriteYSpeed_AA,X                 ;$01C426 |
    INC.b SpriteYSpeed_AA,X                 ;$01C428 |
    BRA CODE_01C42F                         ;$01C42A |

CODE_01C42C:
    JSR update_sprite_pos_019032            ;$01C42C |
CODE_01C42F:
    LDA.b Frame_13                          ;$01C42F |
    AND.b #$03                              ;$01C431 |
    BEQ CODE_01C437                         ;$01C433 |
    DEC.b SpriteYSpeed_AA,X                 ;$01C435 |
CODE_01C437:
    JSR handle_sprite_offscreen_01AC31      ;$01C437 |
    JSR is_touching_ceiling_018014          ;$01C43A |
    BEQ CODE_01C443                         ;$01C43D |
    LDA.b #$00                              ;$01C43F |
    STA.b SpriteYSpeed_AA,X                 ;$01C441 |
CODE_01C443:
    JSR is_on_ground_01800E                 ;$01C443 |
    BNE CODE_01C44A                         ;$01C446 |
    BRA CODE_01C47E                         ;$01C448 |

CODE_01C44A:
    LDA.b SpriteNumber_9E,X                 ;$01C44A |
    CMP.b #!Coin_21                         ;$01C44C |
    BNE CODE_01C46C                         ;$01C44E |
    JSR CODE_018DBB                         ;$01C450 |
    LDA.b SpriteYSpeed_AA,X                 ;$01C453 |
    INC A                                   ;$01C455 |
    PHA                                     ;$01C456 |
    JSR set_some_y_speed_019A04             ;$01C457 |
    PLA                                     ;$01C45A |
    LSR                                     ;$01C45B |
    JSR CODE_01CCEC                         ;$01C45C |
    CMP.b #$FC                              ;$01C45F |
    BCS CODE_01C46A                         ;$01C461 |
    LDY.w SpriteBlocked_1588,X              ;$01C463 |
    BMI CODE_01C46A                         ;$01C466 |
    STA.b SpriteYSpeed_AA,X                 ;$01C468 |
CODE_01C46A:
    BRA CODE_01C47E                         ;$01C46A |

CODE_01C46C:
    JSR set_some_y_speed_019A04             ;$01C46C |
    LDA.w Sprite_151C,X                     ;$01C46F |
    BNE CODE_01C47A                         ;$01C472 |
    LDA.b SpriteNumber_9E,X                 ;$01C474 |
    CMP.b #!Star_76                         ;$01C476 |
    BNE CODE_01C47E                         ;$01C478 |
CODE_01C47A:
    LDA.b #$C8                              ;$01C47A |
    STA.b SpriteYSpeed_AA,X                 ;$01C47C |
CODE_01C47E:
    LDA.w SpriteLava_1558,X                 ;$01C47E |
    ORA.b SpritePhase_C2,X                  ;$01C481 |
    BNE CODE_01C48D                         ;$01C483 |
    JSR is_touching_obj_side_018008         ;$01C485 |
    BEQ CODE_01C48D                         ;$01C488 |
    JSR flip_sprite_dir_019098              ;$01C48A |
CODE_01C48D:
    LDA.w SpriteStun_1540,X                 ;$01C48D |
    CMP.b #$36                              ;$01C490 |
    BCS CODE_01C4A8                         ;$01C492 |
    LDA.b SpritePhase_C2,X                  ;$01C494 |
    BEQ CODE_01C49C                         ;$01C496 |
    CMP.b #$FF                              ;$01C498 |
    BNE CODE_01C4A1                         ;$01C49A |
CODE_01C49C:
    LDA.w SpriteBehindScene_1632,X          ;$01C49C |
    BEQ CODE_01C4A5                         ;$01C49F |
CODE_01C4A1:
    LDA.b #!Priority1_10                    ;$01C4A1 |
    STA.b SpriteYXPPCCCT_64                 ;$01C4A3 |
CODE_01C4A5:
    JSR CODE_01C61A                         ;$01C4A5 |
CODE_01C4A8:
    PLA
    STA.b SpriteYXPPCCCT_64                 ;$01C4A9 |
return_01C4AB:
    RTS                                     ;$01C4AB |

CODE_01C4AC:
    JSR check_player_spr_collision_01A80F   ;$01C4AC |
    BCC return_01C4AB                       ;$01C4AF |
    LDA.w Sprite_151C,X                     ;$01C4B1 |
    BEQ +                                   ;$01C4B4 |
    LDA.b SpritePhase_C2,X                  ;$01C4B6 |
    BNE return_01C4FA                       ;$01C4B8 |
+   LDA.w SpritePlayerContact_154C,X        ;$01C4BA |
    BNE return_01C4FA                       ;$01C4BD |
try_give_powerup_or_coin_01C4BF:
    LDA.w SpriteStun_1540,X                 ;$01C4BF |
    CMP.b #$18                              ;$01C4C2 |
    BCS return_01C4FA                       ;$01C4C4 | if sprite has stun timer >= 0x18, return
    STZ.w SpriteStatus_14C8,X               ;$01C4C6 | erase sprite
    LDA.b SpriteNumber_9E,X                 ;$01C4C9 |
    CMP.b #!Coin_21                         ;$01C4CB |
    BNE touched_powerup_01C537              ;$01C4CD |\
    JSL collect_1_coin_05B34A               ;$01C4CF || touching coin
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01C4D3 ||
    AND.b #$0E                              ;$01C4D6 ||
    CMP.b #$02                              ;$01C4D8 ||
    BEQ .silver_coin_01C4E0                 ;$01C4DA ||
    LDA.b #$01                              ;$01C4DC ||
    BRA +                                   ;$01C4DE |/

.silver_coin_01C4E0:
    LDA.w SilverCoinsCollected_18DD         ;$01C4E0 |
    INC.w SilverCoinsCollected_18DD         ;$01C4E3 |
    CMP.b #$0A                              ;$01C4E6 |
    BCC +                                   ;$01C4E8 |
    LDA.b #$0A                              ;$01C4EA |
+   JSL give_points_02ACE5                  ;$01C4EC |
create_glitter_if_free_01C4F0:
    LDY.b #$03                              ;$01C4F0 |
-   LDA.w SmokeSprNumber_17C0,Y             ;$01C4F2 |\
    BEQ create_glitter_sprite_01C4FB        ;$01C4F5 ||
    DEY                                     ;$01C4F7 ||
    BPL -                                   ;$01C4F8 |/
return_01C4FA:
    RTS                                     ;$01C4FA |

create_glitter_sprite_01C4FB:
    LDA.b #!Glitter_05                      ;$01C4FB |
    STA.w SmokeSprNumber_17C0,Y             ;$01C4FD |
    LDA.b SpriteXPosLow_E4,X                ;$01C500 |
    STA.w SmokeSprXPos_17C8,Y               ;$01C502 |
    LDA.b SpriteYPosLow_D8,X                ;$01C505 |
    STA.w SmokeSprYPos_17C4,Y               ;$01C507 |
    LDA.b #$10                              ;$01C50A |
    STA.w SmokeSprTimer_17CC,Y              ;$01C50C |
    RTS                                     ;$01C50F |

item_box_sprite_01C510:
    db $00,$01,$01,$01,$00,$01,$04,$02
    db $00,$00,$00,$00,$00,$01,$04,$02
    db $00,$00,$00,$00

give_power_ptr_index_01C524:
    db $00,$01,$01,$01,$04,$04,$04,$01
    db $02,$02,$02,$02,$03,$03,$01,$03
    db $05,$05,$05,$05

touched_powerup_01C537:
    SEC                                     ;$01C537 |
    SBC.b #!Mushroom_74                     ;$01C539 |
    ASL                                     ;$01C53B |
    ASL                                     ;$01C53C |
    ORA.b Powerup_19                        ;$01C53D |
    TAY                                     ;$01C53F |
    LDA.w item_box_sprite_01C510,Y          ;$01C540 |
    BEQ +                                   ;$01C543 |\
    STA.w PlayerItembox_0DC2                ;$01C545 ||
    LDA.b #!SFXItemboxSet_0B                ;$01C548 ||
    STA.w SPCIO3_1DFC                       ;$01C54A |/
+   LDA.w give_power_ptr_index_01C524,Y     ;$01C54D |
    JSL execute_pointer_0086DF              ;$01C550 |

.HandlePowerUpPtrs:
    dw give_mario_mushroom_01C561           ;$01C554 | 0
    dw powerup_sfx_and_points_01C56F        ;$01C556 | 1
    dw give_mario_star_01C592               ;$01C558 | 2
    dw give_mario_cape_01C598               ;$01C55A | 3
    dw give_mario_fire_01C5EC               ;$01C55C | 4
    dw give_mario_1_up_01C5FE               ;$01C55E | 5

    RTS                                     ;$01C560 |

give_mario_mushroom_01C561:
    LDA.b #!AniGrowing_02                   ;$01C561 |
    STA.b PlayerAnimation_71                ;$01C563 |
    LDA.b #$2F                              ;$01C565 |
    STA.w PlayerAniTimer_1496,Y             ;$01C567 | NOTE: the Y index seems to be a typo
    STA.b SpriteLock_9D                     ;$01C56A | Luckly, it's normally zero
    JMP powerup_sfx_and_points_01C56F       ;$01C56C |

powerup_sfx_and_points_01C56F:
    LDA.b #$04                              ;$01C56F |
    LDY.w Sprite_1534,X                     ;$01C571 |
    BNE +                                   ;$01C574 |\ skip if Mushroom dropped from the item box
    JSL give_points_02ACE5                  ;$01C576 |/
+   LDA.b #!SFXGetPowerup_0A                ;$01C57A |
    STA.w SPCIO0_1DF9                       ;$01C57C |
    RTS                                     ;$01C57F |

apply_star_timer_and_music_01C580:
    LDA.b #$FF                              ;$01C580 |
    STA.w StarTimer_1490                    ;$01C582 |
    LDA.b #!MusicStarman_0D                 ;$01C585 |
    STA.w SPCIO2_1DFB                       ;$01C587 |
    ASL.w MusicBackup_0DDA                  ;$01C58A |
    SEC                                     ;$01C58D |
    ROR.w MusicBackup_0DDA                  ;$01C58E |
    RTL                                     ;$01C591 |

give_mario_star_01C592:
    JSL apply_star_timer_and_music_01C580   ;$01C592 |
    BRA powerup_sfx_and_points_01C56F       ;$01C596 |

give_mario_cape_01C598:
    LDA.b #$02                              ;$01C598 |
    STA.b Powerup_19                        ;$01C59A |
    LDA.b #!SFXGetCape_0D                   ;$01C59C |
    STA.w SPCIO0_1DF9                       ;$01C59E |
    LDA.b #$04                              ;$01C5A1 |
    JSL give_points_02ACE5                  ;$01C5A3 |
    JSL create_feather_smoke_01C5AE         ;$01C5A7 |
    INC.b SpriteLock_9D                     ;$01C5AB |
    RTS                                     ;$01C5AD |

create_feather_smoke_01C5AE:
    LDA.b PlayerYPosScrRel_80+1             ;$01C5AE |
    ORA.b PlayerXPosScrRel_7E+1             ;$01C5B0 |
    BNE .return_01C5EB                      ;$01C5B2 |
    LDA.b #!AniGetCape_03                   ;$01C5B4 |
    STA.b PlayerAnimation_71                ;$01C5B6 |
    LDA.b #$18                              ;$01C5B8 |
    STA.w PlayerAniTimer_1496               ;$01C5BA |
    LDY.b #$03                              ;$01C5BD |
-   LDA.w SmokeSprNumber_17C0,Y             ;$01C5BF |\
    BEQ .found_smoke_slot_01C5D4            ;$01C5C2 ||
    DEY                                     ;$01C5C4 ||
    BPL -                                   ;$01C5C5 |/
    DEC.w SmokeSprSlotIdx_1863              ;$01C5C7 |
    BPL +                                   ;$01C5CA |\
    LDA.b #$03                              ;$01C5CC ||
    STA.w SmokeSprSlotIdx_1863              ;$01C5CE |/
+   LDY.w SmokeSprSlotIdx_1863              ;$01C5D1 |
.found_smoke_slot_01C5D4:
    LDA.b #$81                              ;$01C5D4 |
    STA.w SmokeSprNumber_17C0,Y             ;$01C5D6 |
    LDA.b #$1B                              ;$01C5D9 |
    STA.w SmokeSprTimer_17CC,Y              ;$01C5DB |
    LDA.b PlayerYPos_96                     ;$01C5DE |
    CLC                                     ;$01C5E0 |
    ADC.b #$08                              ;$01C5E1 |
    STA.w SmokeSprYPos_17C4,Y               ;$01C5E3 |
    LDA.b PlayerXPos_94                     ;$01C5E6 |
    STA.w SmokeSprXPos_17C8,Y               ;$01C5E8 |
.return_01C5EB:
    RTL                                     ;$01C5EB |

give_mario_fire_01C5EC:
    LDA.b #$20                              ;$01C5EC |
    STA.w CyclePaletteTimer_149B            ;$01C5EE |
    STA.b SpriteLock_9D                     ;$01C5F1 |
    LDA.b #!AniGetFire_04                   ;$01C5F3 |
    STA.b PlayerAnimation_71                ;$01C5F5 |
    LDA.b #$03                              ;$01C5F7 |
    STA.b Powerup_19                        ;$01C5F9 |
    JMP powerup_sfx_and_points_01C56F       ;$01C5FB |

give_mario_1_up_01C5FE:
    LDA.b #$08                              ;$01C5FE |
    CLC                                     ;$01C600 |
    ADC.w Sprite_1594,X                     ;$01C601 |
    JSL give_points_02ACE5                  ;$01C604 |
    RTS                                     ;$01C608 |

power_up_tiles_01C609:
    db $24,$26,$48,$0E,$24,$00,$00,$00
    db $00,$E4,$E8,$24,$EC

star_pal_values_01C616:
    db $00,$04,$08,$04

CODE_01C61A:
    JSR get_draw_info_bnk1_01A365           ;$01C61A |
    STZ $0A                                 ;$01C61D |
    LDA.w ReznorOAMIndex_140F               ;$01C61F |
    BNE CODE_01C636                         ;$01C622 |
    LDA.w IRQNMICommand_0D9B                ;$01C624 |
    CMP.b #!IRQNMIBowser_C1                 ;$01C627 |
    BEQ CODE_01C636                         ;$01C629 |
    BIT.w IRQNMICommand_0D9B                ;$01C62B |
    BVC CODE_01C636                         ;$01C62E |
    LDA.b #$D8                              ;$01C630 |
    STA.w SpriteOAMIndex_15EA,X             ;$01C632 |
    TAY                                     ;$01C635 |
CODE_01C636:
    LDA.b SpriteNumber_9E,X                 ;$01C636 |
    CMP.b #!Coin_21                         ;$01C638 |
    BNE power_up_gfx_rt_01C6A1              ;$01C63A |
    JSL coin_spr_gfx_01C641                 ;$01C63C |
    RTS                                     ;$01C640 |

coin_spr_gfx_01C641:
    JSR coin_spr_gfx_sub_01C645             ;$01C641 |
    RTL                                     ;$01C644 |

coin_spr_gfx_sub_01C645:
    JSR get_draw_info_bnk1_01A365           ;$01C645 |
    LDA $00                                 ;$01C648 |
    STA.w $0300,Y                           ;$01C64A |
    LDA $01                                 ;$01C64D |
    STA.w $0301,Y                           ;$01C64F |
    LDA.b #$E8                              ;$01C652 |
    STA.w $0302,Y                           ;$01C654 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01C657 |
    ORA.b SpriteYXPPCCCT_64                 ;$01C65A |
    STA.w $0303,Y                           ;$01C65C |
    TXA                                     ;$01C65F |
    CLC                                     ;$01C660 |
    ADC.b Frame_14                          ;$01C661 |
    LSR                                     ;$01C663 |
    LSR                                     ;$01C664 |
    AND.b #$03                              ;$01C665 |
    BNE CODE_01C670                         ;$01C667 |
    LDY.b #$02                              ;$01C669 |
    BRA CODE_01C69A                         ;$01C66B |

moving_coin_tiles_01C66D:
    db $EA,$FA,$EA

CODE_01C670:
    PHX
    TAX                                     ;$01C671 |
    LDA $00                                 ;$01C672 |
    CLC                                     ;$01C674 |
    ADC.b #$04                              ;$01C675 |
    STA.w $0300,Y                           ;$01C677 |
    STA.w $0304,Y                           ;$01C67A |
    LDA $01                                 ;$01C67D |
    CLC                                     ;$01C67F |
    ADC.b #$08                              ;$01C680 |
    STA.w $0305,Y                           ;$01C682 |
    LDA.l moving_coin_tiles_01C66D-1,X      ;$01C685 |
    STA.w $0302,Y                           ;$01C689 |
    STA.w $0306,Y                           ;$01C68C |
    LDA.w $0303,Y                           ;$01C68F |
    ORA.b #$80                              ;$01C692 |
    STA.w $0307,Y                           ;$01C694 |
    PLX                                     ;$01C697 |
    LDY.b #$00                              ;$01C698 |
CODE_01C69A:
    LDA.b #$01                              ;$01C69A |
    JSL finish_OAM_write_01B7B3             ;$01C69C |
    RTS                                     ;$01C6A0 |

power_up_gfx_rt_01C6A1:
    CMP.b #$76                              ;$01C6A1 |
    BNE no_flashing_pal_01C6B2              ;$01C6A3 |
    LDA.b Frame_13                          ;$01C6A5 |
    LSR                                     ;$01C6A7 |
    AND.b #$03                              ;$01C6A8 |
    PHY                                     ;$01C6AA |
    TAY                                     ;$01C6AB |
    LDA.w star_pal_values_01C616,Y          ;$01C6AC |
    PLY                                     ;$01C6AF |
    STA $0A                                 ;$01C6B0 |
no_flashing_pal_01C6B2:
    LDA $00                                 ;$01C6B2 |
    STA.w $0300,Y                           ;$01C6B4 |
    LDA $01                                 ;$01C6B7 |
    DEC A                                   ;$01C6B9 |
    STA.w $0301,Y                           ;$01C6BA |
    LDA.w SpriteDir_157C,X                  ;$01C6BD |
    LSR                                     ;$01C6C0 |
    LDA.b #$00                              ;$01C6C1 |
    BCS CODE_01C6C7                         ;$01C6C3 |
    ORA.b #$40                              ;$01C6C5 |
CODE_01C6C7:
    ORA.b SpriteYXPPCCCT_64                 ;$01C6C7 |
    ORA.w SpriteYXPPCCCT_15F6,X             ;$01C6C9 |
    EOR $0A                                 ;$01C6CC |
    STA.w $0303,Y                           ;$01C6CE |
    LDA.b SpriteNumber_9E,X                 ;$01C6D1 |
    SEC                                     ;$01C6D3 |
    SBC.b #!Mushroom_74                     ;$01C6D4 |
    TAX                                     ;$01C6D6 |
    LDA.w power_up_tiles_01C609,X           ;$01C6D7 |
    STA.w $0302,Y                           ;$01C6DA |
    LDX.w CurrentSprite_15E9                ;$01C6DD |
    LDA.b #$00                              ;$01C6E0 |
    JSR CODE_01B37E                         ;$01C6E2 |
    RTS                                     ;$01C6E5 |

DATA_01C6E6:
    db $02,$FE

DATA_01C6E8:
    db $20,$E0

DATA_01C6EA:
    db $0A,$F6,$08

main_feather_01C6ED:
    LDA.b SpriteLock_9D                     ;$01C6ED |
    BNE CODE_01C744                         ;$01C6EF |
    LDA.b SpritePhase_C2,X                  ;$01C6F1 |
    BEQ CODE_01C701                         ;$01C6F3 |
    JSR sprite_layers_interaction_019140    ;$01C6F5 |
    LDA.w SpriteBlocked_1588,X              ;$01C6F8 |
    BNE CODE_01C6FF                         ;$01C6FB |
    STZ.b SpritePhase_C2,X                  ;$01C6FD |
CODE_01C6FF:
    BRA CODE_01C741                         ;$01C6FF |

CODE_01C701:
    LDA.w SpriteStatus_14C8,X               ;$01C701 |
    CMP.b #!StatusPowerup_0C                ;$01C704 |
    BEQ CODE_01C744                         ;$01C706 |
    LDA.w SpritePlayerContact_154C,X        ;$01C708 |
    BEQ CODE_01C715                         ;$01C70B |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C70D |
    INC.b SpriteYSpeed_AA,X                 ;$01C710 |
    JMP CODE_01C741                         ;$01C712 |

CODE_01C715:
    LDA.w Sprite_1528,X                     ;$01C715 |
    AND.b #$01                              ;$01C718 |
    TAY                                     ;$01C71A |
    LDA.b SpriteXSpeed_B6,X                 ;$01C71B |
    CLC                                     ;$01C71D |
    ADC.w DATA_01C6E6,Y                     ;$01C71E |
    STA.b SpriteXSpeed_B6,X                 ;$01C721 |
    CMP.w DATA_01C6E8,Y                     ;$01C723 |
    BNE CODE_01C72B                         ;$01C726 |
    INC.w Sprite_1528,X                     ;$01C728 |
CODE_01C72B:
    LDA.b SpriteXSpeed_B6,X                 ;$01C72B |
    BPL CODE_01C730                         ;$01C72D |
    INY                                     ;$01C72F |
CODE_01C730:
    LDA.w DATA_01C6EA,Y                     ;$01C730 |
    CLC                                     ;$01C733 |
    ADC.b #$06                              ;$01C734 |
    STA.b SpriteYSpeed_AA,X                 ;$01C736 |
    JSR handle_sprite_offscreen_01AC31      ;$01C738 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01C73B |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01C73E |
CODE_01C741:
    JSR update_direction_019A15             ;$01C741 |
CODE_01C744:
    JSR CODE_01C4AC                         ;$01C744 |
    JMP CODE_01C61A                         ;$01C747 |

init_brown_chain_plat_01C74A:
    LDA.b #$80                              ;$01C74A |
    STA.w Sprite_151C,X                     ;$01C74C |
    LDA.b #$01                              ;$01C74F |
    STA.w Sprite_1528,X                     ;$01C751 |
    LDA.b SpriteXPosLow_E4,X                ;$01C754 |
    CLC                                     ;$01C756 |
    ADC.b #$78                              ;$01C757 |
    STA.b SpriteXPosLow_E4,X                ;$01C759 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01C75B |
    ADC.b #$00                              ;$01C75E |
    STA.w SpriteXPosHigh_14E0,X             ;$01C760 |
    LDA.b SpriteYPosLow_D8,X                ;$01C763 |
    CLC                                     ;$01C765 |
    ADC.b #$68                              ;$01C766 |
    STA.b SpriteYPosLow_D8,X                ;$01C768 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01C76A |
    ADC.b #$00                              ;$01C76D |
    STA.w SpriteYPosHigh_14D4,X             ;$01C76F |
    RTS                                     ;$01C772 |

main_brown_chained_plat_01C773:
    JSR handle_brown_plat_offscreen_01AC27  ;$01C773 |
    LDA.b SpriteLock_9D                     ;$01C776 |
    BNE .CODE_01C795                        ;$01C778 |
    LDA.b Frame_13                          ;$01C77A |
    AND.b #$03                              ;$01C77C |
    ORA.w SpriteAnimation_1602,X            ;$01C77E |
    BNE .CODE_01C795                        ;$01C781 |
    LDA.b #$01                              ;$01C783 |
    LDY.w Sprite_1504,X                     ;$01C785 |
    BEQ .CODE_01C795                        ;$01C788 |
    BMI +                                   ;$01C78A |\
    LDA.b #$FF                              ;$01C78C |/
+   CLC                                     ;$01C78E |
    ADC.w Sprite_1504,X                     ;$01C78F |
    STA.w Sprite_1504,X                     ;$01C792 |
.CODE_01C795:
    LDA.w Sprite_151C,X                     ;$01C795 |
    PHA                                     ;$01C798 |
    LDA.w Sprite_1528,X                     ;$01C799 |
    PHA                                     ;$01C79C |
    LDA.b #$00                              ;$01C79D |
    SEC                                     ;$01C79F |
    SBC.w Sprite_151C,X                     ;$01C7A0 |
    STA.w Sprite_151C,X                     ;$01C7A3 |
    LDA.b #$02                              ;$01C7A6 |
    SBC.w Sprite_1528,X                     ;$01C7A8 |
    AND.b #$01                              ;$01C7AB |
    STA.w Sprite_1528,X                     ;$01C7AD |
    JSR store_rotation_params_01CACB        ;$01C7B0 |
    JSR set_rotation_trigonometry_01CB20    ;$01C7B3 |
    JSR get_circle_coords_01CB53            ;$01C7B6 |
    PLA                                     ;$01C7B9 |
    STA.w Sprite_1528,X                     ;$01C7BA |
    PLA                                     ;$01C7BD |
    STA.w Sprite_151C,X                     ;$01C7BE |
    LDA.w RotationXPos_14B8                 ;$01C7C1 |
    PHA                                     ;$01C7C4 |
    SEC                                     ;$01C7C5 |
    SBC.b SpritePhase_C2,X                  ;$01C7C6 |
    STA.w SpriteXMovement_1491              ;$01C7C8 |
    PLA                                     ;$01C7CB |
    STA.b SpritePhase_C2,X                  ;$01C7CC |
    LDY.w SpriteOAMIndex_15EA,X             ;$01C7CE |
    LDA.w BrSwingPlatYPos_14BA              ;$01C7D1 |
    SEC                                     ;$01C7D4 |
    SBC.b Layer1YPos_1C                     ;$01C7D5 |
    SEC                                     ;$01C7D7 |
    SBC.b #$08                              ;$01C7D8 |
    STA.w $0301,Y                           ;$01C7DA |
    LDA.w RotationXPos_14B8                 ;$01C7DD |
    SEC                                     ;$01C7E0 |
    SBC.b Layer1XPos_1A                     ;$01C7E1 |
    SEC                                     ;$01C7E3 |
    SBC.b #$08                              ;$01C7E4 |
    STA.w $0300,Y                           ;$01C7E6 |
    LDA.b #$A2                              ;$01C7E9 |
    STA.w $0302,Y                           ;$01C7EB |
    LDA.b #$31                              ;$01C7EE |
    STA.w $0303,Y                           ;$01C7F0 |
    LDY.b #$00                              ;$01C7F3 |
    LDA.w BrSwingPlatYPos_14BA              ;$01C7F5 |
    SEC                                     ;$01C7F8 |
    SBC.w RotationCenterY_14B2              ;$01C7F9 |
    BPL +                                   ;$01C7FC |\
    EOR.b #$FF                              ;$01C7FE ||
    INC A                                   ;$01C800 ||
    INY                                     ;$01C801 |/
+   STY $00                                 ;$01C802 |
    STA.w $4205                             ;$01C804 |
    STZ.w $4204                             ;$01C807 |
    LDA.b #$05                              ;$01C80A |
    STA.w $4206                             ;$01C80C |
    JSR nop_wait_01CC94                     ;$01C80F |
    LDA.w $4214                             ;$01C812 |
    STA $02                                 ;$01C815 |
    STA $06                                 ;$01C817 |
    LDA.w $4215                             ;$01C819 |
    STA $03                                 ;$01C81C |
    STA $07                                 ;$01C81E |
    LDY.b #$00                              ;$01C820 |
    LDA.w RotationXPos_14B8                 ;$01C822 |
    SEC                                     ;$01C825 |
    SBC.w RotationCenterX_14B0              ;$01C826 |
    BPL +                                   ;$01C829 |\
    EOR.b #$FF                              ;$01C82B ||
    INC A                                   ;$01C82D ||
    INY                                     ;$01C82E |/
+   STY $01                                 ;$01C82F |
    STA.w $4205                             ;$01C831 |
    STZ.w $4204                             ;$01C834 |
    LDA.b #$05                              ;$01C837 |
    STA.w $4206                             ;$01C839 |
    JSR nop_wait_01CC94                     ;$01C83C |
    LDA.w $4214                             ;$01C83F |
    STA $04                                 ;$01C842 |
    STA $08                                 ;$01C844 |
    LDA.w $4215                             ;$01C846 |
    STA $05                                 ;$01C849 |
    STA $09                                 ;$01C84B |
    LDY.w SpriteOAMIndex_15EA,X             ;$01C84D |
    INY                                     ;$01C850 |
    INY                                     ;$01C851 |
    INY                                     ;$01C852 |
    INY                                     ;$01C853 |
    LDA.w RotationCenterY_14B2              ;$01C854 |
    SEC                                     ;$01C857 |
    SBC.b Layer1YPos_1C                     ;$01C858 |
    SEC                                     ;$01C85A |
    SBC.b #$08                              ;$01C85B |
    STA $0A                                 ;$01C85D |
    STA.w $0301,Y                           ;$01C85F |
    LDA.w RotationCenterX_14B0              ;$01C862 |
    SEC                                     ;$01C865 |
    SBC.b Layer1XPos_1A                     ;$01C866 |
    SEC                                     ;$01C868 |
    SBC.b #$08                              ;$01C869 |
    STA $0B                                 ;$01C86B |
    STA.w $0300,Y                           ;$01C86D |
    LDA.b #$A2                              ;$01C870 |
    STA.w $0302,Y                           ;$01C872 |
    LDA.b #$31                              ;$01C875 |
    STA.w $0303,Y                           ;$01C877 |
    LDX.b #$03                              ;$01C87A |
.CODE_01C87C:
    INY                                     ;$01C87C |
    INY                                     ;$01C87D |
    INY                                     ;$01C87E |
    INY                                     ;$01C87F |
    LDA $00                                 ;$01C880 |
    BNE .CODE_01C88E                        ;$01C882 |
    LDA $0A                                 ;$01C884 |
    CLC                                     ;$01C886 |
    ADC $07                                 ;$01C887 |
    STA.w $0301,Y                           ;$01C889 |
    BRA .CODE_01C896                        ;$01C88C |

.CODE_01C88E:
    LDA $0A                                 ;$01C88E |
    SEC                                     ;$01C890 |
    SBC $07                                 ;$01C891 |
    STA.w $0301,Y                           ;$01C893 |
.CODE_01C896:
    LDA $06                                 ;$01C896 |
    CLC                                     ;$01C898 |
    ADC $02                                 ;$01C899 |
    STA $06                                 ;$01C89B |
    LDA $07                                 ;$01C89D |
    ADC $03                                 ;$01C89F |
    STA $07                                 ;$01C8A1 |
    LDA $01                                 ;$01C8A3 |
    BNE .CODE_01C8B1                        ;$01C8A5 |
    LDA $0B                                 ;$01C8A7 |
    CLC                                     ;$01C8A9 |
    ADC $09                                 ;$01C8AA |
    STA.w $0300,Y                           ;$01C8AC |
    BRA .CODE_01C8B9                        ;$01C8AF |

.CODE_01C8B1:
    LDA $0B                                 ;$01C8B1 |
    SEC                                     ;$01C8B3 |
    SBC $09                                 ;$01C8B4 |
    STA.w $0300,Y                           ;$01C8B6 |
.CODE_01C8B9:
    LDA $08                                 ;$01C8B9 |
    CLC                                     ;$01C8BB |
    ADC $04                                 ;$01C8BC |
    STA $08                                 ;$01C8BE |
    LDA $09                                 ;$01C8C0 |
    ADC $05                                 ;$01C8C2 |
    STA $09                                 ;$01C8C4 |
    LDA.b #$A2                              ;$01C8C6 |
    STA.w $0302,Y                           ;$01C8C8 |
    LDA.b #$31                              ;$01C8CB |
    STA.w $0303,Y                           ;$01C8CD |
    DEX                                     ;$01C8D0 |
    BPL .CODE_01C87C                        ;$01C8D1 |
    LDX.b #$03                              ;$01C8D3 |
-   STX $02                                 ;$01C8D5 |\
    INY                                     ;$01C8D7 ||
    INY                                     ;$01C8D8 ||
    INY                                     ;$01C8D9 ||
    INY                                     ;$01C8DA ||
    LDA.w BrSwingPlatYPos_14BA              ;$01C8DB ||
    SEC                                     ;$01C8DE ||
    SBC.b Layer1YPos_1C                     ;$01C8DF ||
    SEC                                     ;$01C8E1 ||
    SBC.b #$10                              ;$01C8E2 ||
    STA.w $0301,Y                           ;$01C8E4 ||
    LDA.w RotationXPos_14B8                 ;$01C8E7 ||
    SEC                                     ;$01C8EA ||
    SBC.b Layer1XPos_1A                     ;$01C8EB ||
    CLC                                     ;$01C8ED ||
    ADC.w .DATA_01C9B7,X                    ;$01C8EE ||
    STA.w $0300,Y                           ;$01C8F1 ||
    LDA.w .BrwnChainPlatTiles,X             ;$01C8F4 ||
    STA.w $0302,Y                           ;$01C8F7 ||
    LDA.b #$31                              ;$01C8FA ||
    STA.w $0303,Y                           ;$01C8FC ||
    DEX                                     ;$01C8FF ||
    BPL -                                   ;$01C900 |/
    LDX.w CurrentSprite_15E9                ;$01C902 |
    LDA.b #$09                              ;$01C905 | Number of tiles total in the platform
    STA $08                                 ;$01C907 | $08: loop counter
    LDA.w RotationCenterY_14B2              ;$01C909 |
    SEC                                     ;$01C90C |
    SBC.b #$08                              ;$01C90D |
    STA $00                                 ;$01C90F |
    LDA.w RotationCenterY_14B2+1            ;$01C911 |
    SBC.b #$00                              ;$01C914 |
    STA $01                                 ;$01C916 |
    LDA.w RotationCenterX_14B0              ;$01C918 |
    SEC                                     ;$01C91B |
    SBC.b #$08                              ;$01C91C |
    STA $02                                 ;$01C91E |
    LDA.w RotationCenterX_14B0+1            ;$01C920 |
    SBC.b #$00                              ;$01C923 |
    STA $03                                 ;$01C925 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01C927 |
    LDA.w $0305,Y                           ;$01C92A |
    STA $06                                 ;$01C92D |
    LDA.w $0304,Y                           ;$01C92F |
    STA $07                                 ;$01C932 |
..loop_01C934:                              ;        |\
    TYA                                     ;$01C934 ||
    LSR                                     ;$01C935 ||
    LSR                                     ;$01C936 ||
    TAX                                     ;$01C937 ||
    LDA.b #$02                              ;$01C938 ||
    STA.w OAMTileSize_0420+$40,X            ;$01C93A || $0460,X
    LDX.b #$00                              ;$01C93D ||
    LDA.w $0300,Y                           ;$01C93F ||
    SEC                                     ;$01C942 ||
    SBC $07                                 ;$01C943 ||
    BPL +                                   ;$01C945 ||
    DEX                                     ;$01C947 ||
+   CLC                                     ;$01C948 ||
    ADC $02                                 ;$01C949 ||
    STA $04                                 ;$01C94B ||
    TXA                                     ;$01C94D ||
    ADC $03                                 ;$01C94E ||
    STA $05                                 ;$01C950 ||
    JSR is_tile_offscreen_x_01B844          ;$01C952 ||
    BCC +                                   ;$01C955 ||\
    TYA                                     ;$01C957 |||
    LSR                                     ;$01C958 |||
    LSR                                     ;$01C959 |||
    TAX                                     ;$01C95A |||
    LDA.b #$03                              ;$01C95B |||
    STA.w OAMTileSize_0420+$40,X            ;$01C95D ||/ $0460,X
+   LDX.b #$00                              ;$01C960 ||
    LDA.w $0301,Y                           ;$01C962 ||
    SEC                                     ;$01C965 ||
    SBC $06                                 ;$01C966 ||
    BPL +                                   ;$01C968 ||\
    DEX                                     ;$01C96A ||/
+   CLC                                     ;$01C96B ||
    ADC $00                                 ;$01C96C ||
    STA $09                                 ;$01C96E ||
    TXA                                     ;$01C970 ||
    ADC $01                                 ;$01C971 ||
    STA $0A                                 ;$01C973 ||
    JSR is_tile_below_screen_01C9BF         ;$01C975 ||
    BCC +                                   ;$01C978 ||\
    LDA.b #$F0                              ;$01C97A |||
    STA.w $0301,Y                           ;$01C97C ||/
+   LDA $08                                 ;$01C97F ||
    CMP.b #$09                              ;$01C981 ||
    BNE +                                   ;$01C983 ||\
    LDA $04                                 ;$01C985 |||
    STA.w RotationXPos_14B8                 ;$01C987 |||
    LDA $05                                 ;$01C98A |||
    STA.w RotationXPos_14B8+1               ;$01C98C |||
    LDA $09                                 ;$01C98F |||
    STA.w BrSwingPlatYPos_14BA              ;$01C991 |||
    LDA $0A                                 ;$01C994 |||
    STA.w BrSwingPlatYPos_14BA+1            ;$01C996 ||/
+   INY                                     ;$01C999 ||
    INY                                     ;$01C99A ||
    INY                                     ;$01C99B ||
    INY                                     ;$01C99C ||
    DEC $08                                 ;$01C99D ||
    BPL ..loop_01C934                       ;$01C99F |/
    LDX.w CurrentSprite_15E9                ;$01C9A1 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01C9A4 |
    LDA.b #$F0                              ;$01C9A7 |
    STA.w $0305,Y                           ;$01C9A9 |
    LDA.b SpriteLock_9D                     ;$01C9AC |
    BNE .return_01C9B6                      ;$01C9AE |
    JSR update_brown_plat_angle_01CCF0      ;$01C9B0 |
    JMP interaction_brown_plat_01C9EC       ;$01C9B3 |

.return_01C9B6:
    RTS                                     ;$01C9B6 |

.DATA_01C9B7:
    db $E0,$F0,$00,$10

.BrwnChainPlatTiles:
    db $60,$61,$61,$62

is_tile_below_screen_01C9BF:                ;        | Returns carry set if the tile is below the screen, clear if not
    REP #$20                                ;$01C9BF | A->16
    LDA $09                                 ;$01C9C1 |
    PHA                                     ;$01C9C3 |
    CLC                                     ;$01C9C4 |
    ADC.w #$0010                            ;$01C9C5 |
    STA $09                                 ;$01C9C8 |
    SEC                                     ;$01C9CA |
    SBC.b Layer1YPos_1C                     ;$01C9CB |
    CMP.w #$0100                            ;$01C9CD |
    PLA                                     ;$01C9D0 |
    STA $09                                 ;$01C9D1 |
    SEP #$20                                ;$01C9D3 | A->8
return_01C9D5:
    RTS                                     ;$01C9D5 |

DATA_01C9D6:
    db $01,$FF

DATA_01C9D8:
    db $40,$C0

redraw_if_lost_contact_01C9DA:
    LDA.w Sprite_160E,X                     ;$01C9DA |\
    BEQ return_01C9EB                       ;$01C9DD || If Mario just stopped touching the platform, clear the flag
    STZ.w Sprite_160E,X                     ;$01C9DF |/ Then for no real reason redraw his graphics
redraw_mario_and_yoshi_01C9E2:
    PHX
    JSL draw_mario_and_yoshi_00E2BD         ;$01C9E3 |
    PLX                                     ;$01C9E7 |
    STX.w CurrentSprite_15E9                ;$01C9E8 |
return_01C9EB:
    RTS                                     ;$01C9EB |

interaction_brown_plat_01C9EC:
    LDA.w RotationXPos_14B8+1               ;$01C9EC |
    XBA                                     ;$01C9EF |
    LDA.w RotationXPos_14B8                 ;$01C9F0 |
    REP #$20                                ;$01C9F3 | A->16
    SEC                                     ;$01C9F5 |
    SBC.b Layer1XPos_1A                     ;$01C9F6 |
    CLC                                     ;$01C9F8 |
    ADC.w #$0010                            ;$01C9F9 |
    CMP.w #$0120                            ;$01C9FC |
    SEP #$20                                ;$01C9FF | A->8
    ROL                                     ;$01CA01 |
    AND.b #$01                              ;$01CA02 |
    ORA.b SpriteLock_9D                     ;$01CA04 |
    STA.w SpriteWayOffscreenX_15C4,X        ;$01CA06 |
    BNE return_01C9D5                       ;$01CA09 |
    JSR check_contact_brown_plat_01CA9C     ;$01CA0B |
    STZ.w SpriteAnimation_1602,X            ;$01CA0E |
    BCC redraw_if_lost_contact_01C9DA       ;$01CA11 | Branch if there's no contact
    LDA.b #$01                              ;$01CA13 |
    STA.w Sprite_160E,X                     ;$01CA15 | Set flag for touching the platform
    LDA.w RotationYPos_14BA                 ;$01CA18 |
    SEC                                     ;$01CA1B |
    SBC.b Layer1YPos_1C                     ;$01CA1C |
    STA $03                                 ;$01CA1E |
    SEC                                     ;$01CA20 |
    SBC.b #$08                              ;$01CA21 |
    STA $0E                                 ;$01CA23 |
    LDA.b PlayerYPosScrRel_80               ;$01CA25 |
    CLC                                     ;$01CA27 |
    ADC.b #$18                              ;$01CA28 |
    CMP $0E                                 ;$01CA2A |
    BCS .return_01CA9B                      ;$01CA2C |
    LDA.b PlayerYSpeed_7D                   ;$01CA2E |\
    BMI redraw_mario_and_yoshi_01C9E2       ;$01CA30 |/
    STZ.b PlayerYSpeed_7D                   ;$01CA32 |
    LDA.b #$03                              ;$01CA34 |
    STA.w OnSolidSprite_1471                ;$01CA36 |
    STA.w SpriteAnimation_1602,X            ;$01CA39 |
    LDA.b #$28                              ;$01CA3C |
    LDY.w RidingYoshi_187A                  ;$01CA3E |
    BEQ +                                   ;$01CA41 |\
    LDA.b #$38                              ;$01CA43 |/
+   STA $0F                                 ;$01CA45 |
    LDA.w RotationYPos_14BA                 ;$01CA47 |
    SEC                                     ;$01CA4A |
    SBC $0F                                 ;$01CA4B |
    STA.b PlayerYPos_96                     ;$01CA4D |
    LDA.w RotationYPos_14BA+1               ;$01CA4F |
    SBC.b #$00                              ;$01CA52 |
    STA.b PlayerYPos_96+1                   ;$01CA54 |
    LDA.b PlayerBlocked_77                  ;$01CA56 |
    AND.b #!Block_Sides_03                  ;$01CA58 |
    BNE .CODE_01CA6E                        ;$01CA5A |\
    LDY.b #$00                              ;$01CA5C ||
    LDA.w SpriteXMovement_1491              ;$01CA5E ||
    BPL +                                   ;$01CA61 ||\
    DEY                                     ;$01CA63 ||/
+   CLC                                     ;$01CA64 ||
    ADC.b PlayerXPos_94                     ;$01CA65 ||
    STA.b PlayerXPos_94                     ;$01CA67 ||
    TYA                                     ;$01CA69 ||
    ADC.b PlayerXPos_94+1                   ;$01CA6A ||
    STA.b PlayerXPos_94+1                   ;$01CA6C |/
.CODE_01CA6E:                               ;        |
    JSR redraw_mario_and_yoshi_01C9E2       ;$01CA6E | Redraw Mario
    LDA.b byetudlrPress_16                  ;$01CA71 |
    BMI +                                   ;$01CA73 |\ if not pressed B
    LDA.b #!Hide_AllStar_FF                 ;$01CA75 ||  prevent drawing Mario before sprite
    STA.b PlayerHiddenTiles_78              ;$01CA77 |/
+   LDA.b Frame_13                          ;$01CA79 |
    LSR                                     ;$01CA7B |
    BCC .return_01CA9B                      ;$01CA7C |
    LDA.w Sprite_151C,X                     ;$01CA7E |
    CLC                                     ;$01CA81 |
    ADC.b #$80                              ;$01CA82 |
    LDA.w Sprite_1528,X                     ;$01CA84 |
    ADC.b #$00                              ;$01CA87 |
    AND.b #$01                              ;$01CA89 |
    TAY                                     ;$01CA8B |
    LDA.w Sprite_1504,X                     ;$01CA8C |
    CMP.w DATA_01C9D8,Y                     ;$01CA8F |
    BEQ .return_01CA9B                      ;$01CA92 |
    CLC                                     ;$01CA94 |
    ADC.w DATA_01C9D6,Y                     ;$01CA95 |
    STA.w Sprite_1504,X                     ;$01CA98 |
.return_01CA9B:
    RTS                                     ;$01CA9B |

check_contact_brown_plat_01CA9C:            ;        | returns Carry set if there's contact
    LDA.w RotationXPos_14B8                 ;$01CA9C |
    SEC                                     ;$01CA9F |
    SBC.b #$18                              ;$01CAA0 |
    STA $04                                 ;$01CAA2 |
    LDA.w RotationXPos_14B8+1               ;$01CAA4 |
    SBC.b #$00                              ;$01CAA7 |
    STA $0A                                 ;$01CAA9 |
    LDA.b #$40                              ;$01CAAB |
    STA $06                                 ;$01CAAD |
    LDA.w RotationYPos_14BA                 ;$01CAAF |
    SEC                                     ;$01CAB2 |
    SBC.b #$0C                              ;$01CAB3 |
    STA $05                                 ;$01CAB5 |
    LDA.w RotationYPos_14BA+1               ;$01CAB7 |
    SBC.b #$00                              ;$01CABA |
    STA $0B                                 ;$01CABC |
    LDA.b #$13                              ;$01CABE |
    STA $07                                 ;$01CAC0 |
    JSL get_mario_hitbox_03B664             ;$01CAC2 |
    JSL check_for_contact_03B72B            ;$01CAC6 |
    RTS                                     ;$01CACA |

store_rotation_params_01CACB:
    LDA.b #$50                              ;$01CACB |
    STA.w RotationRadiusX_14BC              ;$01CACD |
    STZ.w RotationRadiusY_14BF              ;$01CAD0 |
    STZ.w RotationRadiusX_14BC+1            ;$01CAD3 |
    STZ.w RotationRadiusY_14BF+1            ;$01CAD6 |
    LDA.b SpriteXPosLow_E4,X                ;$01CAD9 |
    STA.w BrSwingXDist_14B4                 ;$01CADB |
    LDA.w SpriteXPosHigh_14E0,X             ;$01CADE |
    STA.w BrSwingXDist_14B4+1               ;$01CAE1 |
    LDA.w BrSwingXDist_14B4                 ;$01CAE4 |
    SEC                                     ;$01CAE7 |
    SBC.w RotationRadiusX_14BC              ;$01CAE8 |
    STA.w RotationCenterX_14B0              ;$01CAEB |
    LDA.w BrSwingXDist_14B4+1               ;$01CAEE |
    SBC.w RotationRadiusX_14BC+1            ;$01CAF1 |
    STA.w RotationCenterX_14B0+1            ;$01CAF4 |
    LDA.b SpriteYPosLow_D8,X                ;$01CAF7 |
    STA.w BrSwingYDist_14B6                 ;$01CAF9 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01CAFC |
    STA.w BrSwingYDist_14B6+1               ;$01CAFF |
    LDA.w BrSwingYDist_14B6                 ;$01CB02 |
    SEC                                     ;$01CB05 |
    SBC.w RotationRadiusY_14BF              ;$01CB06 |
    STA.w RotationCenterY_14B2              ;$01CB09 |
    LDA.w BrSwingYDist_14B6+1               ;$01CB0C |
    SBC.w RotationRadiusY_14BF+1            ;$01CB0F |
    STA.w RotationCenterY_14B2+1            ;$01CB12 |
    LDA.w Sprite_151C,X                     ;$01CB15 |
    STA.b Mode7Angle_36                     ;$01CB18 |
    LDA.w Sprite_1528,X                     ;$01CB1A |
    STA.b Mode7Angle_36+1                   ;$01CB1D |
    RTS                                     ;$01CB1F |

set_rotation_trigonometry_01CB20:
    LDA.b Mode7Angle_36+1                   ;$01CB20 |
    STA.w BrPlatAngleParity_1866            ;$01CB22 |
    PHX                                     ;$01CB25 |
    REP #$30                                ;$01CB26 | AXY->16
    LDA.b Mode7Angle_36                     ;$01CB28 |
    ASL                                     ;$01CB2A |
    AND.w #$01FF                            ;$01CB2B |
    TAX                                     ;$01CB2E |
    LDA.l circle_coordinates_07F7DB,X       ;$01CB2F |
    STA.w RotationSine_14C2                 ;$01CB33 |
    LDA.b Mode7Angle_36                     ;$01CB36 |
    CLC                                     ;$01CB38 |
    ADC.w #$0080                            ;$01CB39 |
    STA $00                                 ;$01CB3C |
    ASL                                     ;$01CB3E |
    AND.w #$01FF                            ;$01CB3F |
    TAX                                     ;$01CB42 |
    LDA.l circle_coordinates_07F7DB,X       ;$01CB43 |
    STA.w RotationCosine_14C5               ;$01CB47 |
    SEP #$30                                ;$01CB4A | AXY->8
    LDA $01                                 ;$01CB4C |
    STA.w BrPlatAngleParity_1866+1          ;$01CB4E |
    PLX                                     ;$01CB51 |
    RTS                                     ;$01CB52 |

get_circle_coords_01CB53:
    REP #$20                                ;$01CB53 | A->16
    LDA.w RotationCosine_14C5               ;$01CB55 |
    STA $02                                 ;$01CB58 |
    LDA.w RotationRadiusX_14BC              ;$01CB5A |
    STA $00                                 ;$01CB5D |
    SEP #$20                                ;$01CB5F | A->8
    JSR .multiply_radius_with_value_01CC28  ;$01CB61 |
    LDA.w BrPlatAngleParity_1866+1          ;$01CB64 |
    LSR                                     ;$01CB67 |
    REP #$20                                ;$01CB68 | A->16
    LDA $04                                 ;$01CB6A |
    BCC +                                   ;$01CB6C |\
    EOR.w #$FFFF                            ;$01CB6E ||
    INC A                                   ;$01CB71 |/
+   STA $08                                 ;$01CB72 |
    LDA $06                                 ;$01CB74 |
    BCC +                                   ;$01CB76 |\
    EOR.w #$FFFF                            ;$01CB78 ||
    INC A                                   ;$01CB7B |/
+   STA $0A                                 ;$01CB7C |
    LDA.w RotationSine_14C2                 ;$01CB7E |
    STA $02                                 ;$01CB81 |
    LDA.w RotationRadiusY_14BF              ;$01CB83 |
    STA $00                                 ;$01CB86 |
    SEP #$20                                ;$01CB88 | A->8
    JSR .multiply_radius_with_value_01CC28  ;$01CB8A |
    LDA.w BrPlatAngleParity_1866            ;$01CB8D |
    LSR                                     ;$01CB90 |
    REP #$20                                ;$01CB91 | A->16
    LDA $04                                 ;$01CB93 |
    BCC +                                   ;$01CB95 |\
    EOR.w #$FFFF                            ;$01CB97 ||
    INC A                                   ;$01CB9A |/
+   STA $04                                 ;$01CB9B |
    LDA $06                                 ;$01CB9D |
    BCC +                                   ;$01CB9F |\
    EOR.w #$FFFF                            ;$01CBA1 ||
    INC A                                   ;$01CBA4 |/
+   STA $06                                 ;$01CBA5 |
    LDA $04                                 ;$01CBA7 |
    CLC                                     ;$01CBA9 |
    ADC $08                                 ;$01CBAA |
    STA $04                                 ;$01CBAC |
    LDA $06                                 ;$01CBAE |
    ADC $0A                                 ;$01CBB0 |
    STA $06                                 ;$01CBB2 |
    LDA $05                                 ;$01CBB4 |
    CLC                                     ;$01CBB6 |
    ADC.w RotationCenterX_14B0              ;$01CBB7 |
    STA.w RotationXPos_14B8                 ;$01CBBA |
    LDA.w RotationCosine_14C5               ;$01CBBD |
    STA $02                                 ;$01CBC0 |
    LDA.w RotationRadiusY_14BF              ;$01CBC2 |
    STA $00                                 ;$01CBC5 |
    SEP #$20                                ;$01CBC7 | A->8
    JSR .multiply_radius_with_value_01CC28  ;$01CBC9 |
    LDA.w BrPlatAngleParity_1866+1          ;$01CBCC |
    LSR                                     ;$01CBCF |
    REP #$20                                ;$01CBD0 | A->16
    LDA $04                                 ;$01CBD2 |
    BCC +                                   ;$01CBD4 |\
    EOR.w #$FFFF                            ;$01CBD6 ||
    INC A                                   ;$01CBD9 |/
+   STA $08                                 ;$01CBDA |
    LDA $06                                 ;$01CBDC |
    BCC +                                   ;$01CBDE |\
    EOR.w #$FFFF                            ;$01CBE0 ||
    INC A                                   ;$01CBE3 |/
+   STA $0A                                 ;$01CBE4 |
    LDA.w RotationSine_14C2                 ;$01CBE6 |
    STA $02                                 ;$01CBE9 |
    LDA.w RotationRadiusX_14BC              ;$01CBEB |
    STA $00                                 ;$01CBEE |
    SEP #$20                                ;$01CBF0 | A->8
    JSR .multiply_radius_with_value_01CC28  ;$01CBF2 |
    LDA.w BrPlatAngleParity_1866            ;$01CBF5 |
    LSR                                     ;$01CBF8 |
    REP #$20                                ;$01CBF9 | A->16
    LDA $04                                 ;$01CBFB |
    BCC +                                   ;$01CBFD |\
    EOR.w #$FFFF                            ;$01CBFF ||
    INC A                                   ;$01CC02 |/
+   STA $04                                 ;$01CC03 |
    LDA $06                                 ;$01CC05 |
    BCC +                                   ;$01CC07 |\
    EOR.w #$FFFF                            ;$01CC09 ||
    INC A                                   ;$01CC0C |/
+   STA $06                                 ;$01CC0D |
    LDA $04                                 ;$01CC0F |
    SEC                                     ;$01CC11 |
    SBC $08                                 ;$01CC12 |
    STA $04                                 ;$01CC14 |
    LDA $06                                 ;$01CC16 |
    SBC $0A                                 ;$01CC18 |
    STA $06                                 ;$01CC1A |
    LDA.w RotationCenterY_14B2              ;$01CC1C |
    SEC                                     ;$01CC1F |
    SBC $05                                 ;$01CC20 |
    STA.w RotationYPos_14BA                 ;$01CC22 |
    SEP #$20                                ;$01CC25 | A->8
    RTS                                     ;$01CC27 |

.multiply_radius_with_value_01CC28:         ;        | Subroutine to do 16-bit cos/sin multiplication. Stores a radius in $00 and cos/sin value in $02
    LDA $00                                 ;$01CC28 |
    STA.w $4202                             ;$01CC2A |
    LDA $02                                 ;$01CC2D |
    STA.w $4203                             ;$01CC2F |
    JSR nop_wait_01CC94                     ;$01CC32 |
    LDA.w $4216                             ;$01CC35 |
    STA $04                                 ;$01CC38 |
    LDA.w $4217                             ;$01CC3A |
    STA $05                                 ;$01CC3D |
    LDA $00                                 ;$01CC3F |
    STA.w $4202                             ;$01CC41 |
    LDA $03                                 ;$01CC44 |
    STA.w $4203                             ;$01CC46 |
    JSR nop_wait_01CC94                     ;$01CC49 |
    LDA.w $4216                             ;$01CC4C |
    CLC                                     ;$01CC4F |
    ADC $05                                 ;$01CC50 |
    STA $05                                 ;$01CC52 |
    LDA.w $4217                             ;$01CC54 |
    ADC.b #$00                              ;$01CC57 |
    STA $06                                 ;$01CC59 |
    LDA $01                                 ;$01CC5B |
    STA.w $4202                             ;$01CC5D |
    LDA $02                                 ;$01CC60 |
    STA.w $4203                             ;$01CC62 |
    JSR nop_wait_01CC94                     ;$01CC65 |
    LDA.w $4216                             ;$01CC68 |
    CLC                                     ;$01CC6B |
    ADC $05                                 ;$01CC6C |
    STA $05                                 ;$01CC6E |
    LDA.w $4217                             ;$01CC70 |
    ADC $06                                 ;$01CC73 |
    STA $06                                 ;$01CC75 |
    LDA $01                                 ;$01CC77 |
    STA.w $4202                             ;$01CC79 |
    LDA $03                                 ;$01CC7C |
    STA.w $4203                             ;$01CC7E |
    JSR nop_wait_01CC94                     ;$01CC81 |
    LDA.w $4216                             ;$01CC84 |
    CLC                                     ;$01CC87 |
    ADC $06                                 ;$01CC88 |
    STA $06                                 ;$01CC8A |
    LDA.w $4217                             ;$01CC8C |
    ADC.b #$00                              ;$01CC8F |
    STA $07                                 ;$01CC91 |
    RTS                                     ;$01CC93 |

nop_wait_01CC94:
    NOP                                     ;$01CC94 |
    NOP                                     ;$01CC95 |
    NOP                                     ;$01CC96 |
    NOP                                     ;$01CC97 |
    NOP                                     ;$01CC98 |
    NOP                                     ;$01CC99 |
    NOP                                     ;$01CC9A |
    NOP                                     ;$01CC9B |
    RTS                                     ;$01CC9C |

sprite_iggy_plat_interact_01CC9D:
    LDA.w IggyLarryPlatIntXPos_14B4+1       ;$01CC9D |
    ORA.w IggyLarryPlatIntYPos_14B6+1       ;$01CCA0 |
    BNE .return_01CCC5                      ;$01CCA3 |
    JSR .store_rotation_params_01CCC7       ;$01CCA5 |
    JSR set_rotation_trigonometry_01CB20    ;$01CCA8 |
    JSR get_circle_coords_01CB53            ;$01CCAB |
    LDA.w IggyLarryTempYPos_14BA            ;$01CCAE |
    AND.b #$F0                              ;$01CCB1 |
    STA $00                                 ;$01CCB3 |
    LDA.w IggyLarryTempXPos_14B8            ;$01CCB5 |
    LSR                                     ;$01CCB8 |
    LSR                                     ;$01CCB9 |
    LSR                                     ;$01CCBA |
    LSR                                     ;$01CCBB |
    ORA $00                                 ;$01CCBC |
    TAY                                     ;$01CCBE |
    LDA.w IggyLarryPlatInteract_0AF6,Y      ;$01CCBF |
    CMP.b #$15                              ;$01CCC2 |
    RTL                                     ;$01CCC4 |

.return_01CCC5:
    CLC                                     ;$01CCC5 |
    RTL                                     ;$01CCC6 |

.store_rotation_params_01CCC7:            ;        |
    REP #$20                                ;$01CCC7 | A->16
    LDA.b Mode7CenterX_2A                   ;$01CCC9 |
    STA.w RotationCenterX_14B0              ;$01CCCB |
    LDA.b Mode7CenterY_2C                   ;$01CCCE |
    STA.w RotationCenterY_14B2              ;$01CCD0 | Store center of rotation
    LDA.w BrSwingXDist_14B4                 ;$01CCD3 |
    SEC                                     ;$01CCD6 |
    SBC.w RotationCenterX_14B0              ;$01CCD7 |
    STA.w RotationRadiusX_14BC              ;$01CCDA | Store horizontal radius of the position from center
    LDA.w BrSwingYDist_14B6                 ;$01CCDD |
    SEC                                     ;$01CCE0 |
    SBC.w RotationCenterY_14B2              ;$01CCE1 |
    STA.w RotationRadiusY_14BF              ;$01CCE4 | Store vertical radius of interaction point from center
    SEP #$20                                ;$01CCE7 | A->8
    RTS                                     ;$01CCE9 |

    RTS                                     ;$01CCEA |

    RTS                                     ;$01CCEB |

CODE_01CCEC:
    EOR.b #$FF                              ;$01CCEC |
    INC A                                   ;$01CCEE |
    RTS                                     ;$01CCEF |

update_brown_plat_angle_01CCF0:
    LDA.w Sprite_1504,X                     ;$01CCF0 |
    ASL                                     ;$01CCF3 |
    ASL                                     ;$01CCF4 |
    ASL                                     ;$01CCF5 |
    ASL                                     ;$01CCF6 |
    CLC                                     ;$01CCF7 |
    ADC.w Sprite_1510,X                     ;$01CCF8 |
    STA.w Sprite_1510,X                     ;$01CCFB |
    PHP                                     ;$01CCFE |
    LDY.b #$00                              ;$01CCFF |
    LDA.w Sprite_1504,X                     ;$01CD01 |
    LSR                                     ;$01CD04 |
    LSR                                     ;$01CD05 |
    LSR                                     ;$01CD06 |
    LSR                                     ;$01CD07 |
    CMP.b #$08                              ;$01CD08 |
    BCC CODE_01CD0F                         ;$01CD0A |
    ORA.b #$F0                              ;$01CD0C |
    DEY                                     ;$01CD0E |
CODE_01CD0F:
    PLP
    ADC.w Sprite_151C,X                     ;$01CD10 |
    STA.w Sprite_151C,X                     ;$01CD13 |
    TYA                                     ;$01CD16 |
    ADC.w Sprite_1528,X                     ;$01CD17 |
    STA.w Sprite_1528,X                     ;$01CD1A |
    RTS                                     ;$01CD1D |

DATA_01CD1E:
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF

pipe_koopa_kids_01CD2A:
    JSL CODE_03CC09                         ;$01CD2A |
    RTS                                     ;$01CD2E |

init_koopa_kid_01CD2F:
    LDA.b SpriteYPosLow_D8,X                ;$01CD2F |
    LSR                                     ;$01CD31 |
    LSR                                     ;$01CD32 |
    LSR                                     ;$01CD33 |
    LSR                                     ;$01CD34 |
    STA.b SpritePhase_C2,X                  ;$01CD35 |
    CMP.b #$05                              ;$01CD37 |
    BCC .non_pipe_kid_01CD4E                ;$01CD39 |\ branch if Morton, Roy, Ludwig, Iggy or Larry
    LDA.b #$78                              ;$01CD3B || position Lemmy/Wendy:
    STA.b SpriteXPosLow_E4,X                ;$01CD3D ||
    LDA.b #$40                              ;$01CD3F ||
    STA.b SpriteYPosLow_D8,X                ;$01CD41 ||
    LDA.b #$01                              ;$01CD43 ||
    STA.w SpriteYPosHigh_14D4,X             ;$01CD45 ||
    LDA.b #$80                              ;$01CD48 ||
    STA.w SpriteStun_1540,X                 ;$01CD4A ||
    RTS                                     ;$01CD4D |/

.non_pipe_kid_01CD4E
    LDY.b #$90                              ;$01CD4E |
    STY.b SpriteYPosLow_D8,X                ;$01CD50 |
    CMP.b #$03                              ;$01CD52 |
    BCC .morton_roy_ludwig_01CD5E           ;$01CD54 |\
    JSL position_iggy_larry_00FCF5          ;$01CD56 ||
    JSR face_mario_01857C                   ;$01CD5A ||
    RTS                                     ;$01CD5D |/

.morton_roy_ludwig_01CD5E
    LDA.b #$01                              ;$01CD5E |
    STA.w SpriteDir_157C,X                  ;$01CD60 |
    LDA.b #$20                              ;$01CD63 |
    STA.b Mode7XScale_38                    ;$01CD65 |
    STA.b Mode7YScale_39                    ;$01CD67 |
    JSL init_mode7_bosses_03DD7D            ;$01CD69 |
    LDY.b SpritePhase_C2,X                  ;$01CD6D |
    LDA.w .koopaling_type_01CD92,Y          ;$01CD6F |
    STA.w SpriteMisc_187B,X                 ;$01CD72 |
    CMP.b #$01                              ;$01CD75 |
    BEQ .morton_roy_01CD87                  ;$01CD77 |\
    CMP.b #$00                              ;$01CD79 || if Ludwig:
    BNE +                                   ;$01CD7B ||\
    LDA.b #$70                              ;$01CD7D |||
    STA.b SpriteXPosLow_E4,X                ;$01CD7F ||/
+   LDA.b #$01                              ;$01CD81 ||
    STA.w SpriteXPosHigh_14E0,X             ;$01CD83 ||
    RTS                                     ;$01CD86 |/

.morton_roy_01CD87
    LDA.b #$26                              ;$01CD87 |
    STA.w Sprite_1534,X                     ;$01CD89 |
    LDA.b #$D8                              ;$01CD8C |
    STA.w Sprite_160E,X                     ;$01CD8E |
    RTS                                     ;$01CD91 |

; NOTE: only the first 3 bytes are reachable
.koopaling_type_01CD92
    db $01,$01,$00,$02,$02,$03,$03

DATA_01CD99:
    db $00,$09,$12

DATA_01CD9C:
    db $00,$01,$02,$03,$04,$05,$06,$07
    db $08

DATA_01CDA5:
    db $00,$80

CODE_01CDA7:
    JSR get_draw_info_bnk1_01A365           ;$01CDA7 |
    RTS                                     ;$01CDAA |

wall_koopa_kids_01CDAB:
    STZ.w PlayerIsFrozen_13FB               ;$01CDAB |
    LDA.w SpriteAnimation_1602,X            ;$01CDAE |
    CMP.b #$1B                              ;$01CDB1 |
    BCS CODE_01CDD5                         ;$01CDB3 |
    LDA.w SpriteTurnTimer_15AC,X            ;$01CDB5 |
    CMP.b #$08                              ;$01CDB8 |
    LDY.w SpriteDir_157C,X                  ;$01CDBA |
    LDA.w DATA_01CDA5,Y                     ;$01CDBD |
    BCS CODE_01CDC4                         ;$01CDC0 |
    EOR.b #$80                              ;$01CDC2 |
CODE_01CDC4:
    STA $00                                 ;$01CDC4 |
    LDY.b SpritePhase_C2,X                  ;$01CDC6 |
    LDA.w DATA_01CD99,Y                     ;$01CDC8 |
    LDY.w SpriteAnimation_1602,X            ;$01CDCB |
    CLC                                     ;$01CDCE |
    ADC.w DATA_01CD9C,Y                     ;$01CDCF |
    CLC                                     ;$01CDD2 |
    ADC $00                                 ;$01CDD3 |
CODE_01CDD5:
    STA.w Mode7TileIndex_1BA2               ;$01CDD5 |
    JSL CODE_03DEDF                         ;$01CDD8 |
    JSR CODE_01CDA7                         ;$01CDDC |
    LDA.b SpriteLock_9D                     ;$01CDDF |
    BNE return_01CE3D                       ;$01CDE1 |
    JSR CODE_01D2A8                         ;$01CDE3 |
    JSR CODE_01D3B1                         ;$01CDE6 |
    LDA.w SpriteMisc_187B,X                 ;$01CDE9 |
    CMP.b #$01                              ;$01CDEC |
    BEQ CODE_01CE0B                         ;$01CDEE |
    LDA.w Sprite_163E,X                     ;$01CDF0 |
    BNE CODE_01CE0B                         ;$01CDF3 |
    LDA.w SpriteDir_157C,X                  ;$01CDF5 |
    PHA                                     ;$01CDF8 |
    JSR get_player_spr_relative_x_01AD30    ;$01CDF9 |
    TYA                                     ;$01CDFC |
    STA.w SpriteDir_157C,X                  ;$01CDFD |
    PLA                                     ;$01CE00 |
    CMP.w SpriteDir_157C,X                  ;$01CE01 |
    BEQ CODE_01CE0B                         ;$01CE04 |
    LDA.b #$10                              ;$01CE06 |
    STA.w SpriteTurnTimer_15AC,X            ;$01CE08 |
CODE_01CE0B:
    LDA.w Sprite_151C,X                     ;$01CE0B |
    JSL execute_pointer_0086DF              ;$01CE0E |

.MortonPtrs1:
    dw CODE_01CE1E                          ;$01CE12 | 0 spawn
    dw CODE_01CE3E                          ;$01CE14 | 1 init
    dw CODE_01CE5F                          ;$01CE16 | 2 normal
    dw CODE_01CF7D                          ;$01CE18 | 3 hurt
    dw CODE_01CFE0                          ;$01CE1A | 4 dying
    dw morton_dead_01D043                   ;$01CE1C | 5 dead

CODE_01CE1E:
    LDA.w SpriteMisc_187B,X                 ;$01CE1E |
    CMP.b #$01                              ;$01CE21 |
    BNE CODE_01CE34                         ;$01CE23 |
    STZ.w HorizLayer1Setting_1411           ;$01CE25 |
    INC.w BossPillarFalling_18A8            ;$01CE28 |
    STZ.w BossPillarYPos_18AA               ;$01CE2B |
    INC.b SpriteLock_9D                     ;$01CE2E |
    INC.w Sprite_151C,X                     ;$01CE30 |
    RTS                                     ;$01CE33 |

CODE_01CE34:
    LDA.b Layer1XPos_1A                     ;$01CE34 |
    CMP.b #$7E                              ;$01CE36 |
    BCC return_01CE3D                       ;$01CE38 |
    INC.w Sprite_151C,X                     ;$01CE3A |
return_01CE3D:
    RTS                                     ;$01CE3D |

CODE_01CE3E:
    STZ.b PlayerXSpeed_7B                   ;$01CE3E |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01CE40 |
    LDA.b SpriteYSpeed_AA,X                 ;$01CE43 |
    CMP.b #$40                              ;$01CE45 |
    BPL CODE_01CE4C                         ;$01CE47 |
    CLC                                     ;$01CE49 |
    ADC.b #$03                              ;$01CE4A |
CODE_01CE4C:
    STA.b SpriteYSpeed_AA,X                 ;$01CE4C |
    JSR CODE_01D0C0                         ;$01CE4E |
    BCC return_01CE3D                       ;$01CE51 |
    INC.w Sprite_151C,X                     ;$01CE53 |
    LDA.b SpritePhase_C2,X                  ;$01CE56 |
    CMP.b #$02                              ;$01CE58 |
    BCC return_01CE3D                       ;$01CE5A |
    JMP CODE_01CEA8                         ;$01CE5C |

CODE_01CE5F:
    LDA.b SpritePhase_C2,X                  ;$01CE5F |
    JSL execute_pointer_0086DF              ;$01CE61 |

.MortonPtrs2:
    dw CODE_01D116                          ;$01CE65 | 0 Morton
    dw CODE_01D116                          ;$01CE67 | 1 Roy
    dw CODE_01CE6B                          ;$01CE69 | 2 Ludwig

CODE_01CE6B:
    LDA.w Sprite_1528,X                     ;$01CE6B |
    JSL execute_pointer_0086DF              ;$01CE6E |

.Ptrs01CE72:
    dw CODE_01CE78                          ;$01CE72 | 0 Ludwig firing
    dw CODE_01CEB6                          ;$01CE74 | 1 Ludwig shell
    dw CODE_01CEFD                          ;$01CE76 | 2 Ludwig jumping

CODE_01CE78:
    STZ.b Mode7Angle_36                     ;$01CE78 |
    STZ.b Mode7Angle_36+1                   ;$01CE7A |
    LDA.w SpriteStun_1540,X                 ;$01CE7C |
    BEQ CODE_01CEA5                         ;$01CE7F |
    LDY.b #$03                              ;$01CE81 |
    AND.b #$30                              ;$01CE83 |
    BNE CODE_01CE88                         ;$01CE85 |
    INY                                     ;$01CE87 |
CODE_01CE88:
    TYA                                     ;$01CE88 |
    LDY.w SpriteTurnTimer_15AC,X            ;$01CE89 |
    BEQ CODE_01CE90                         ;$01CE8C |
    LDA.b #$05                              ;$01CE8E |
CODE_01CE90:
    STA.w SpriteAnimation_1602,X            ;$01CE90 |
    LDA.w SpriteStun_1540,X                 ;$01CE93 |
    AND.b #$3F                              ;$01CE96 |
    CMP.b #$2E                              ;$01CE98 |
    BNE return_01CEA4                       ;$01CE9A |
    LDA.b #$30                              ;$01CE9C |
    STA.w Sprite_163E,X                     ;$01CE9E |
    JSR CODE_01D059                         ;$01CEA1 |
return_01CEA4:
    RTS                                     ;$01CEA4 |

CODE_01CEA5:
    INC.w Sprite_1528,X                     ;$01CEA5 |
CODE_01CEA8:
    LDA.b #$FF                              ;$01CEA8 |
    STA.w SpriteStun_1540,X                 ;$01CEAA |
    RTS                                     ;$01CEAD |

DATA_01CEAE:
    db $30,$D0

DATA_01CEB0:
    db $1B,$1C,$1D,$1B

DATA_01CEB4:
    db $14,$EC

CODE_01CEB6:
    LDA.w SpriteStun_1540,X                 ;$01CEB6 |
    BNE CODE_01CEDC                         ;$01CEB9 |
    JSR get_player_spr_relative_x_01AD30    ;$01CEBB |
    TYA                                     ;$01CEBE |
    CMP.w SpriteXPosHigh_14E0,X             ;$01CEBF |
    BNE CODE_01CEDC                         ;$01CEC2 |
    INC.w Sprite_1528,X                     ;$01CEC4 |
    LDA.w DATA_01CEB4,Y                     ;$01CEC7 |
    STA.w Sprite_160E,X                     ;$01CECA |
    LDA.b #$30                              ;$01CECD |
    STA.w SpriteStun_1540,X                 ;$01CECF |
    LDA.b #$60                              ;$01CED2 |
    STA.w SpriteLava_1558,X                 ;$01CED4 |
    LDA.b #$D8                              ;$01CED7 |
    STA.b SpriteYSpeed_AA,X                 ;$01CED9 |
    RTS                                     ;$01CEDB |

CODE_01CEDC:
    JSR get_player_spr_relative_x_01AD30    ;$01CEDC |
    LDA.b SpriteXSpeed_B6,X                 ;$01CEDF |
    CMP.w DATA_01CEAE,Y                     ;$01CEE1 |
    BEQ CODE_01CEEC                         ;$01CEE4 |
    CLC                                     ;$01CEE6 |
    ADC.w DATA_01D4E7,Y                     ;$01CEE7 |
    STA.b SpriteXSpeed_B6,X                 ;$01CEEA |
CODE_01CEEC:
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01CEEC |
    LDA.b Frame_14                          ;$01CEEF |
    LSR                                     ;$01CEF1 |
    LSR                                     ;$01CEF2 |
    AND.b #$03                              ;$01CEF3 |
    TAY                                     ;$01CEF5 |
    LDA.w DATA_01CEB0,Y                     ;$01CEF6 |
    STA.w SpriteAnimation_1602,X            ;$01CEF9 |
    RTS                                     ;$01CEFC |

CODE_01CEFD:
    LDA.w SpriteStun_1540,X                 ;$01CEFD |
    BEQ CODE_01CF1C                         ;$01CF00 |
    DEC A                                   ;$01CF02 |
    BNE CODE_01CF0F                         ;$01CF03 |
    LDA.w Sprite_160E,X                     ;$01CF05 |
    STA.b SpriteXSpeed_B6,X                 ;$01CF08 |
    LDA.b #!SFXSpringboard_08               ;$01CF0A |
    STA.w SPCIO3_1DFC                       ;$01CF0C |
CODE_01CF0F:
    LDA.b SpriteXSpeed_B6,X                 ;$01CF0F |
    BEQ return_01CF1B                       ;$01CF11 |
    BPL CODE_01CF19                         ;$01CF13 |
    INC.b SpriteXSpeed_B6,X                 ;$01CF15 |
    INC.b SpriteXSpeed_B6,X                 ;$01CF17 |
CODE_01CF19:
    DEC.b SpriteXSpeed_B6,X                 ;$01CF19 |
return_01CF1B:
    RTS                                     ;$01CF1B |

CODE_01CF1C:
    JSR CODE_01D0C0                         ;$01CF1C |
    BCC CODE_01CF2F                         ;$01CF1F |
    LDA.b SpriteYSpeed_AA,X                 ;$01CF21 |
    BMI CODE_01CF2F                         ;$01CF23 |
    STZ.b SpriteXSpeed_B6,X                 ;$01CF25 |
    STZ.b SpriteYSpeed_AA,X                 ;$01CF27 |
    STZ.w Sprite_1528,X                     ;$01CF29 |
    JMP CODE_01CEA8                         ;$01CF2C |

CODE_01CF2F:
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01CF2F |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01CF32 |
    LDA.b Frame_13                          ;$01CF35 |
    LSR                                     ;$01CF37 |
    BCS CODE_01CF44                         ;$01CF38 |
    LDA.b SpriteYSpeed_AA,X                 ;$01CF3A |
    BMI CODE_01CF42                         ;$01CF3C |
    CMP.b #$70                              ;$01CF3E |
    BCS CODE_01CF44                         ;$01CF40 |
CODE_01CF42:
    INC.b SpriteYSpeed_AA,X                 ;$01CF42 |
CODE_01CF44:
    LDA.w SpriteLava_1558,X                 ;$01CF44 |
    BNE CODE_01CF4F                         ;$01CF47 |
    LDA.b Mode7Angle_36                     ;$01CF49 |
    ORA.b Mode7Angle_36+1                   ;$01CF4B |
    BEQ CODE_01CF67                         ;$01CF4D |
CODE_01CF4F:
    LDA.b SpriteXSpeed_B6,X                 ;$01CF4F |
    ASL                                     ;$01CF51 |
    LDA.b #$04                              ;$01CF52 |
    LDY.b #$00                              ;$01CF54 |
    BCC CODE_01CF5B                         ;$01CF56 |
    LDA.b #$FC                              ;$01CF58 |
    DEY                                     ;$01CF5A |
CODE_01CF5B:
    CLC                                     ;$01CF5B |
    ADC.b Mode7Angle_36                     ;$01CF5C |
    STA.b Mode7Angle_36                     ;$01CF5E |
    TYA                                     ;$01CF60 |
    ADC.b Mode7Angle_36+1                   ;$01CF61 |
    AND.b #$01                              ;$01CF63 |
    STA.b Mode7Angle_36+1                   ;$01CF65 |
CODE_01CF67:
    LDA.b #$06                              ;$01CF67 |
    LDY.b SpriteYSpeed_AA,X                 ;$01CF69 |
    BMI CODE_01CF79                         ;$01CF6B |
    CPY.b #$08                              ;$01CF6D |
    BCC CODE_01CF79                         ;$01CF6F |
    LDA.b #$05                              ;$01CF71 |
    CPY.b #$10                              ;$01CF73 |
    BCC CODE_01CF79                         ;$01CF75 |
    LDA.b #$02                              ;$01CF77 |
CODE_01CF79:
    STA.w SpriteAnimation_1602,X            ;$01CF79 |
    RTS                                     ;$01CF7C |

CODE_01CF7D:
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01CF7D |
    INC.b SpriteYSpeed_AA,X                 ;$01CF80 |
    JSR CODE_01D0C0                         ;$01CF82 |
    LDA.w SpriteStun_1540,X                 ;$01CF85 |
    BEQ CODE_01CFB7                         ;$01CF88 |
    CMP.b #$40                              ;$01CF8A |
    BCC .CODE_01CF9E                        ;$01CF8C |
    BEQ CODE_01CFC6                         ;$01CF8E |
    LDY.b #$06                              ;$01CF90 |
    LDA.b Frame_14                          ;$01CF92 |
    AND.b #$04                              ;$01CF94 |
    BEQ +                                   ;$01CF96 |
    INY                                     ;$01CF98 |
+   TYA                                     ;$01CF99 |
    STA.w SpriteAnimation_1602,X            ;$01CF9A |
    RTS                                     ;$01CF9D |

.CODE_01CF9E:
    LDY.w Empty_18A6                        ;$01CF9E |
    LDA.b Mode7XScale_38                    ;$01CFA1 |
    CMP.b #$20                              ;$01CFA3 |
    BEQ +                                   ;$01CFA5 |
    INC.b Mode7XScale_38                    ;$01CFA7 |
+   LDA.b Mode7YScale_39                    ;$01CFA9 |
    CMP.b #$20                              ;$01CFAB |
    BEQ +                                   ;$01CFAD |
    DEC.b Mode7YScale_39                    ;$01CFAF |
+   LDA.b #$07                              ;$01CFB1 |
    STA.w SpriteAnimation_1602,X            ;$01CFB3 |
    RTS                                     ;$01CFB6 |

CODE_01CFB7:
    LDA.b #$02                              ;$01CFB7 |
    STA.w Sprite_151C,X                     ;$01CFB9 |
    LDA.b SpritePhase_C2,X                  ;$01CFBC |
    BEQ return_01CFC5                       ;$01CFBE |
    LDA.b #$20                              ;$01CFC0 |
    STA.w SpriteInLiquid_164A,X             ;$01CFC2 |
return_01CFC5:
    RTS                                     ;$01CFC5 |

CODE_01CFC6:
    INC.w SpriteKill_1626,X                 ;$01CFC6 |
    LDA.w SpriteKill_1626,X                 ;$01CFC9 |
    CMP.b #$03                              ;$01CFCC |
    BCC return_01CFDF                       ;$01CFCE |
CODE_01CFD0:
    LDA.b #!SFXKoopalingDeath_1F            ;$01CFD0 |
    STA.w SPCIO0_1DF9                       ;$01CFD2 |
    LDA.b #$04                              ;$01CFD5 |
    STA.w Sprite_151C,X                     ;$01CFD7 |
    LDA.b #$13                              ;$01CFDA |
    STA.w SpriteStun_1540,X                 ;$01CFDC |
return_01CFDF:
    RTS                                     ;$01CFDF |

CODE_01CFE0:
    LDY.w SpriteStun_1540,X                 ;$01CFE0 |
    BEQ CODE_01CFFC                         ;$01CFE3 |
    LDA.b SpriteYPosLow_D8,X                ;$01CFE5 |
    SEC                                     ;$01CFE7 |
    SBC.b #$01                              ;$01CFE8 |
    STA.b SpriteYPosLow_D8,X                ;$01CFEA |
    BCS CODE_01CFF1                         ;$01CFEC |
    DEC.w SpriteYPosHigh_14D4,X             ;$01CFEE |
CODE_01CFF1:
    DEC.b Mode7YScale_39                    ;$01CFF1 |
    TYA                                     ;$01CFF3 |
    AND.b #$03                              ;$01CFF4 |
    BEQ CODE_01CFFA                         ;$01CFF6 |
    DEC.b Mode7XScale_38                    ;$01CFF8 |
CODE_01CFFA:
    BRA CODE_01D00F                         ;$01CFFA |

CODE_01CFFC:
    LDA.b Mode7Angle_36                     ;$01CFFC |
    CLC                                     ;$01CFFE |
    ADC.b #$06                              ;$01CFFF |
    STA.b Mode7Angle_36                     ;$01D001 |
    LDA.b Mode7Angle_36+1                   ;$01D003 |
    ADC.b #$00                              ;$01D005 |
    AND.b #$01                              ;$01D007 |
    STA.b Mode7Angle_36+1                   ;$01D009 |
    INC.b Mode7XScale_38                    ;$01D00B |
    INC.b Mode7YScale_39                    ;$01D00D |
CODE_01D00F:
    LDA.b Mode7YScale_39                    ;$01D00F |
    CMP.b #$A0                              ;$01D011 |
    BCC return_01D042                       ;$01D013 |
    LDA.w SpriteOffscreenX_15A0,X           ;$01D015 |
    BNE CODE_01D032                         ;$01D018 |
    LDA.b #!PuffSmoke_01                    ;$01D01A |
    STA.w SmokeSprNumber_17C0               ;$01D01C |  NOTE: hardcoded smoke slot 0
    LDA.b SpriteXPosLow_E4,X                ;$01D01F |
    SBC.b #$08                              ;$01D021 |
    STA.w SmokeSprXPos_17C8                 ;$01D023 |  NOTE: hardcoded smoke slot 0
    LDA.b SpriteYPosLow_D8,X                ;$01D026 |
    ADC.b #$08                              ;$01D028 |
    STA.w SmokeSprYPos_17C4                 ;$01D02A |  NOTE: hardcoded smoke slot 0
    LDA.b #$1B                              ;$01D02D |
    STA.w SmokeSprTimer_17CC                ;$01D02F |  NOTE: hardcoded smoke slot 0
CODE_01D032:
    LDA.b #$D0                              ;$01D032 |
    STA.b SpriteYPosLow_D8,X                ;$01D034 |
    JSL CODE_03DEDF                         ;$01D036 |
    INC.w Sprite_151C,X                     ;$01D03A |
    LDA.b #$30                              ;$01D03D |
    STA.w SpriteStun_1540,X                 ;$01D03F |
return_01D042:
    RTS                                     ;$01D042 |

morton_dead_01D043:
    LDA.w SpriteStun_1540,X                 ;$01D043 |
    BNE +                                   ;$01D046 |\
    INC.w CutsceneID_13C6                   ;$01D048 ||
    DEC.w EndLevelTimer_1493                ;$01D04B ||
    LDA.b #!MusicBossClear_0B               ;$01D04E ||
    STA.w SPCIO2_1DFB                       ;$01D050 ||
    STZ.w SpriteStatus_14C8,X               ;$01D053 ||
+   RTS                                     ;$01D056 |/

DATA_01D057:
    db $FF,$F1

CODE_01D059:
    LDA.b #!SFXFireSpit_17                  ;$01D059 |
    STA.w SPCIO3_1DFC                       ;$01D05B |
    LDY.b #$04                              ;$01D05E |
CODE_01D060:
    LDA.w SpriteStatus_14C8,Y               ;$01D060 |
    BEQ CODE_01D069                         ;$01D063 |
    DEY                                     ;$01D065 |
    BPL CODE_01D060                         ;$01D066 |
    RTS                                     ;$01D068 |

CODE_01D069:
    LDA.b #!StatusNormal_08                 ;$01D069 |
    STA.w SpriteStatus_14C8,Y               ;$01D06B |
    LDA.b #!BossFireball_34                 ;$01D06E |
    STA.w SpriteNumber_9E,Y                 ;$01D070 |
    LDA.b SpriteXPosLow_E4,X                ;$01D073 |
    STA $00                                 ;$01D075 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01D077 |
    STA $01                                 ;$01D07A |
    LDA.b SpriteYPosLow_D8,X                ;$01D07C |
    CLC                                     ;$01D07E |
    ADC.b #$03                              ;$01D07F |
    STA.w SpriteYPosLow_D8,Y                ;$01D081 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01D084 |
    ADC.b #$00                              ;$01D087 |
    STA.w SpriteYPosHigh_14D4,Y             ;$01D089 |
    LDA.w SpriteDir_157C,X                  ;$01D08C |
    PHX                                     ;$01D08F |
    TAX                                     ;$01D090 |
    LDA $00                                 ;$01D091 |
    CLC                                     ;$01D093 |
    ADC.w DATA_01D057,X                     ;$01D094 |
    STA.w SpriteXPosLow_E4,Y                ;$01D097 |
    LDA $01                                 ;$01D09A |
    ADC.b #$FF                              ;$01D09C |
    STA.w SpriteXPosHigh_14E0,Y             ;$01D09E |
    PLX                                     ;$01D0A1 |
    PHX                                     ;$01D0A2 |
    TYX                                     ;$01D0A3 |
    JSL init_sprite_tables_07F7D2           ;$01D0A4 |
    PLX                                     ;$01D0A8 |
    PHX                                     ;$01D0A9 |
    LDA.w SpriteDir_157C,X                  ;$01D0AA |
    STA.w SpriteDir_157C,Y                  ;$01D0AD |
    TAX                                     ;$01D0B0 |
    LDA.w DATA_01D0BE,X                     ;$01D0B1 |
    STA.w SpriteXSpeed_B6,Y                 ;$01D0B4 |
    LDA.b #$30                              ;$01D0B7 |
    STA.w SpriteStun_1540,Y                 ;$01D0B9 |
    PLX                                     ;$01D0BC |
    RTS                                     ;$01D0BD |

DATA_01D0BE:
    db $20,$E0

CODE_01D0C0:
    LDA.b SpriteYSpeed_AA,X                 ;$01D0C0 |
    BMI CODE_01D0DC                         ;$01D0C2 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01D0C4 |
    BNE CODE_01D0DC                         ;$01D0C7 |
    LDA.b Mode7YScale_39                    ;$01D0C9 |
    LSR                                     ;$01D0CB |
    TAY                                     ;$01D0CC |
    LDA.b SpriteYPosLow_D8,X                ;$01D0CD |
    CMP.w $D0D6,Y                           ;$01D0CF |
    BCC CODE_01D0DC                         ;$01D0D2 |
    LDA.w DATA_01D0DE-8,Y                   ;$01D0D4 |
    STA.b SpriteYPosLow_D8,X                ;$01D0D7 |
    STZ.b SpriteYSpeed_AA,X                 ;$01D0D9 |
    RTS                                     ;$01D0DB |

CODE_01D0DC:
    CLC                                     ;$01D0DC |
    RTS                                     ;$01D0DD |

DATA_01D0DE:
    db $80,$83,$85,$88,$8A,$8B,$8D,$8F
    db $90,$91,$91,$92,$92,$93,$93,$94
    db $94,$95,$95,$96,$96,$97,$97,$98
    db $98,$98,$99,$99,$9A,$9A,$9B,$9B
    db $9C,$9C,$9C,$9C,$9D,$9D,$9D,$9D
    db $9E,$9E,$9E,$9E,$9E,$9F,$9F,$9F
    db $9F,$9F,$9F,$9F,$9F,$9F,$9F,$9F

CODE_01D116:
    LDA.w Sprite_1528,X                     ;$01D116 |
    JSL execute_pointer_0086DF              ;$01D119 |

.MortonPtrs3:
    dw CODE_01D146                          ;$01D11D | 0 Morton/Roy walking
    dw CODE_01D23F                          ;$01D11F | 1 Morton/Roy dropping

    RTS                                     ;$01D121 |

DATA_01D122:
    db $F0,$00,$10,$00,$F0,$00,$10,$00
    db $E8,$00,$18,$00

DATA_01D12E:
    db $00,$F0,$00,$10,$00,$F0,$00,$10
    db $00,$E8,$00,$18,$26,$26,$D8,$D8
DATA_01D13E:
    db $90,$30,$30,$90

DATA_01D142:
    db $00,$01,$02,$01

CODE_01D146:
    LDA.b Frame_14                          ;$01D146 |
    LSR                                     ;$01D148 |
    LDY.w SpriteKill_1626,X                 ;$01D149 |
    CPY.b #$02                              ;$01D14C |
    BCS CODE_01D151                         ;$01D14E |
    LSR                                     ;$01D150 |
CODE_01D151:
    AND.b #$03                              ;$01D151 |
    TAY                                     ;$01D153 |
    LDA.w DATA_01D142,Y                     ;$01D154 |
    LDY.w SpriteTurnTimer_15AC,X            ;$01D157 |
    BEQ CODE_01D15E                         ;$01D15A |
    LDA.b #$05                              ;$01D15C |
CODE_01D15E:
    STA.w SpriteAnimation_1602,X            ;$01D15E |
    LDA.w SpriteInLiquid_164A,X             ;$01D161 |
    BEQ CODE_01D17C                         ;$01D164 |
    LDY.b SpriteXPosLow_E4,X                ;$01D166 |
    CPY.b #$50                              ;$01D168 |
    BCC CODE_01D17C                         ;$01D16A |
    CPY.b #$80                              ;$01D16C |
    BCS CODE_01D17C                         ;$01D16E |
    DEC.w SpriteInLiquid_164A,X             ;$01D170 |
    LSR                                     ;$01D173 |
    BCS CODE_01D17C                         ;$01D174 |
    INC.w Sprite_1534,X                     ;$01D176 |
    DEC.w Sprite_160E,X                     ;$01D179 |
CODE_01D17C:
    LDA.w Sprite_1534,X                     ;$01D17C |
    STA $05                                 ;$01D17F |
    STA $06                                 ;$01D181 |
    STA $0B                                 ;$01D183 |
    STA $0C                                 ;$01D185 |
    LDA.w Sprite_160E,X                     ;$01D187 |
    STA $07                                 ;$01D18A |
    STA $08                                 ;$01D18C |
    STA $09                                 ;$01D18E |
    STA $0A                                 ;$01D190 |
    LDA.b Mode7Angle_36                     ;$01D192 |
    ASL                                     ;$01D194 |
    BEQ CODE_01D19A                         ;$01D195 |
    JMP CODE_01D224                         ;$01D197 |

CODE_01D19A:
    LDY.w Sprite_1594,X                     ;$01D19A |
    TYA                                     ;$01D19D |
    LSR                                     ;$01D19E |
    BCS CODE_01D1B5                         ;$01D19F |
    LDA.b SpriteXPosLow_E4,X                ;$01D1A1 |
    CPY.b #$00                              ;$01D1A3 |
    BNE CODE_01D1AE                         ;$01D1A5 |
    CMP.w Sprite_1534,X                     ;$01D1A7 |
    BCC CODE_01D215                         ;$01D1AA |
    BRA CODE_01D1D8                         ;$01D1AC |

CODE_01D1AE:
    CMP.w Sprite_160E,X                     ;$01D1AE |
    BCS CODE_01D215                         ;$01D1B1 |
    BRA CODE_01D1D8                         ;$01D1B3 |

CODE_01D1B5:
    LDA.w SpriteDir_157C,X                  ;$01D1B5 |
    BNE CODE_01D1BE                         ;$01D1B8 |
    INY                                     ;$01D1BA |
    INY                                     ;$01D1BB |
    INY                                     ;$01D1BC |
    INY                                     ;$01D1BD |
CODE_01D1BE:
    LDA.w $0005,Y                           ;$01D1BE |
    STA.b SpriteXPosLow_E4,X                ;$01D1C1 |
    LDY.w Sprite_1594,X                     ;$01D1C3 |
    LDA.b SpriteYPosLow_D8,X                ;$01D1C6 |
    CPY.b #$03                              ;$01D1C8 |
    BEQ ADDR_01D1D3                         ;$01D1CA |
    CMP.w DATA_01D13E,Y                     ;$01D1CC |
    BCC CODE_01D215                         ;$01D1CF |
    BRA CODE_01D1D8                         ;$01D1D1 |

ADDR_01D1D3:
    CMP.w DATA_01D13E,Y                     ;$01D1D3 |
    BCS CODE_01D215                         ;$01D1D6 |
CODE_01D1D8:
    LDA.w SpriteKill_1626,X                 ;$01D1D8 |
    CMP.b #$02                              ;$01D1DB |
    BCC CODE_01D1E1                         ;$01D1DD |
    LDA.b #$02                              ;$01D1DF |
CODE_01D1E1:
    ASL                                     ;$01D1E1 |
    ASL                                     ;$01D1E2 |
    ADC.w Sprite_1594,X                     ;$01D1E3 |
    TAY                                     ;$01D1E6 |
    LDA.w DATA_01D122,Y                     ;$01D1E7 |
    STA.b SpriteXSpeed_B6,X                 ;$01D1EA |
    LDA.w DATA_01D12E,Y                     ;$01D1EC |
    STA.b SpriteYSpeed_AA,X                 ;$01D1EF |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01D1F1 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01D1F4 |
    LDA.w Sprite_1594,X                     ;$01D1F7 |
    LDY.w SpriteDir_157C,X                  ;$01D1FA |
    BNE CODE_01D201                         ;$01D1FD |
    EOR.b #$02                              ;$01D1FF |
CODE_01D201:
    CMP.b #$02                              ;$01D201 |
    BNE return_01D214                       ;$01D203 |
    JSR get_player_spr_relative_x_01AD30    ;$01D205 |
    LDA $0F                                 ;$01D208 |
    CLC                                     ;$01D20A |
    ADC.b #$10                              ;$01D20B |
    CMP.b #$20                              ;$01D20D |
    BCS return_01D214                       ;$01D20F |
    INC.w Sprite_1528,X                     ;$01D211 |
return_01D214:
    RTS                                     ;$01D214 |

CODE_01D215:
    LDY.w SpriteDir_157C,X                  ;$01D215 |
    LDA.w Sprite_1594,X                     ;$01D218 |
    CLC                                     ;$01D21B |
    ADC.w DATA_01D23D,Y                     ;$01D21C |
    AND.b #$03                              ;$01D21F |
    STA.w Sprite_1594,X                     ;$01D221 |
CODE_01D224:
    LDY.w SpriteDir_157C,X                  ;$01D224 |
    LDA.b Mode7Angle_36                     ;$01D227 |
    CLC                                     ;$01D229 |
    ADC.w DATA_01D239,Y                     ;$01D22A |
    STA.b Mode7Angle_36                     ;$01D22D |
    LDA.b Mode7Angle_36+1                   ;$01D22F |
    ADC.w DATA_01D23B,Y                     ;$01D231 |
    AND.b #$01                              ;$01D234 |
    STA.b Mode7Angle_36+1                   ;$01D236 |
    RTS                                     ;$01D238 |

DATA_01D239:
    db $FC,$04

DATA_01D23B:
    db $FF,$00

DATA_01D23D:
    db $FF,$01

CODE_01D23F:
    LDA.w SpriteStun_1540,X                 ;$01D23F |
    BEQ CODE_01D25E                         ;$01D242 |
    CMP.b #$01                              ;$01D244 |
    BNE return_01D2A7                       ;$01D246 |
    STZ.w Sprite_1528,X                     ;$01D248 |
    JSR get_player_spr_relative_x_01AD30    ;$01D24B |
    TYA                                     ;$01D24E |
    STA.w SpriteDir_157C,X                  ;$01D24F |
    ASL                                     ;$01D252 |
    EOR.b #$02                              ;$01D253 |
    STA.w Sprite_1594,X                     ;$01D255 |
    LDA.b #$0A                              ;$01D258 |
    STA.w SpriteTurnTimer_15AC,X            ;$01D25A |
    RTS                                     ;$01D25D |

CODE_01D25E:
    LDA.b #$06                              ;$01D25E |
    STA.w SpriteAnimation_1602,X            ;$01D260 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01D263 |
    LDA.b SpriteYSpeed_AA,X                 ;$01D266 |
    CMP.b #$70                              ;$01D268 |
    BCS CODE_01D271                         ;$01D26A |
    CLC                                     ;$01D26C |
    ADC.b #$04                              ;$01D26D |
    STA.b SpriteYSpeed_AA,X                 ;$01D26F |
CODE_01D271:
    LDA.b Mode7Angle_36                     ;$01D271 |
    ORA.b Mode7Angle_36+1                   ;$01D273 |
    BEQ CODE_01D286                         ;$01D275 |
    LDA.b Mode7Angle_36                     ;$01D277 |
    CLC                                     ;$01D279 |
    ADC.b #$08                              ;$01D27A |
    STA.b Mode7Angle_36                     ;$01D27C |
    LDA.b Mode7Angle_36+1                   ;$01D27E |
    ADC.b #$00                              ;$01D280 |
    AND.b #$01                              ;$01D282 |
    STA.b Mode7Angle_36+1                   ;$01D284 |
CODE_01D286:
    JSR CODE_01D0C0                         ;$01D286 |
    BCC return_01D2A7                       ;$01D289 |
    LDA.b #$20                              ;$01D28B |
    STA.w ScreenShakeTimer_1887             ;$01D28D |
    LDA.b PlayerInAir_72                    ;$01D290 |
    BNE CODE_01D299                         ;$01D292 |
    LDA.b #$28                              ;$01D294 |
    STA.w PlayerStunnedTimer_18BD           ;$01D296 |
CODE_01D299:
    LDA.b #!SFXBulletBill_09                ;$01D299 |
    STA.w SPCIO3_1DFC                       ;$01D29B |
    LDA.b #$28                              ;$01D29E |
    STA.w SpriteStun_1540,X                 ;$01D2A0 |
    STZ.b Mode7Angle_36                     ;$01D2A3 |
    STZ.b Mode7Angle_36+1                   ;$01D2A5 |
return_01D2A7:
    RTS                                     ;$01D2A7 |

CODE_01D2A8:
    LDA.w Sprite_151C,X                     ;$01D2A8 |
    CMP.b #$03                              ;$01D2AB |
    BCS return_01D318                       ;$01D2AD |
    LDA.w SpriteMisc_187B,X                 ;$01D2AF |
    CMP.b #$03                              ;$01D2B2 |
    BNE CODE_01D2BD                         ;$01D2B4 |
    LDA.w Sprite_1528,X                     ;$01D2B6 |
    CMP.b #$03                              ;$01D2B9 |
    BCS return_01D318                       ;$01D2BB |
CODE_01D2BD:
    JSL get_mario_hitbox_03B664             ;$01D2BD |
    JSR CODE_01D40B                         ;$01D2C1 |
    JSL check_for_contact_03B72B            ;$01D2C4 |
    BCC return_01D318                       ;$01D2C8 |
    LDA.w SpriteDisableTimer_1FE2,X         ;$01D2CA |
    BNE return_01D318                       ;$01D2CD |
    LDA.b #$08                              ;$01D2CF |
    STA.w SpriteDisableTimer_1FE2,X         ;$01D2D1 |
    LDA.b PlayerInAir_72                    ;$01D2D4 |
    BEQ CODE_01D319                         ;$01D2D6 |
    LDA.w SpriteAnimation_1602,X            ;$01D2D8 |
    CMP.b #$10                              ;$01D2DB |
    BCS CODE_01D2E3                         ;$01D2DD |
    CMP.b #$06                              ;$01D2DF |
    BCS ADDR_01D31E                         ;$01D2E1 |
CODE_01D2E3:
    LDA.b PlayerYPos_96                     ;$01D2E3 |
    CLC                                     ;$01D2E5 |
    ADC.b #$08                              ;$01D2E6 |
    CMP.b SpriteYPosLow_D8,X                ;$01D2E8 |
    BCS ADDR_01D31E                         ;$01D2EA |
    LDA.w Sprite_1594,X                     ;$01D2EC |
    LSR                                     ;$01D2EF |
    BCS CODE_01D334                         ;$01D2F0 |
    LDA.b PlayerYSpeed_7D                   ;$01D2F2 |
    BMI return_01D31D                       ;$01D2F4 |
    JSR CODE_01D351                         ;$01D2F6 |
    LDA.b #$D0                              ;$01D2F9 |
    STA.b PlayerYSpeed_7D                   ;$01D2FB |
    LDA.b #!SFXSpinJumpSpiky_02             ;$01D2FD |
    STA.w SPCIO0_1DF9                       ;$01D2FF |
    LDA.w SpriteAnimation_1602,X            ;$01D302 |
    CMP.b #$1B                              ;$01D305 |
    BCC CODE_01D379                         ;$01D307 |
ADDR_01D309:
    LDY.b #$20                              ;$01D309 |
    LDA.b SpriteXPosLow_E4,X                ;$01D30B |
    SEC                                     ;$01D30D |
    SBC.b #$08                              ;$01D30E |
    CMP.b PlayerXPos_94                     ;$01D310 |
    BMI ADDR_01D316                         ;$01D312 |
    LDY.b #$E0                              ;$01D314 |
ADDR_01D316:
    STY.b PlayerXSpeed_7B                   ;$01D316 |
return_01D318:
    RTS                                     ;$01D318 |

CODE_01D319:
    JSL hurt_mario_00F5B7                   ;$01D319 |
return_01D31D:
    RTS                                     ;$01D31D |

ADDR_01D31E:
    LDA.b #!SFXHitHead_01                   ;$01D31E |
    STA.w SPCIO0_1DF9                       ;$01D320 |
    LDA.b PlayerYSpeed_7D                   ;$01D323 |
    BPL ADDR_01D32C                         ;$01D325 |
    LDA.b #$10                              ;$01D327 |
    STA.b PlayerYSpeed_7D                   ;$01D329 |
    RTS                                     ;$01D32B |

ADDR_01D32C:
    JSR ADDR_01D309                         ;$01D32C |
    LDA.b #$D0                              ;$01D32F |
    STA.b PlayerYSpeed_7D                   ;$01D331 |
    RTS                                     ;$01D333 |

CODE_01D334:
    LDA.b #!SFXHitHead_01                   ;$01D334 |
    STA.w SPCIO0_1DF9                       ;$01D336 |
    LDA.b PlayerYSpeed_7D                   ;$01D339 |
    BPL CODE_01D342                         ;$01D33B |
    LDA.b #$20                              ;$01D33D |
    STA.b PlayerYSpeed_7D                   ;$01D33F |
    RTS                                     ;$01D341 |

CODE_01D342:
    LDY.b #$20                              ;$01D342 |
    LDA.b SpriteXPosLow_E4,X                ;$01D344 |
    BPL CODE_01D34A                         ;$01D346 |
    LDY.b #$E0                              ;$01D348 |
CODE_01D34A:
    STY.b PlayerXSpeed_7B                   ;$01D34A |
    LDA.b #$B0                              ;$01D34C |
    STA.b PlayerYSpeed_7D                   ;$01D34E |
    RTS                                     ;$01D350 |

CODE_01D351:
    LDA.b SpriteXPosLow_E4,X                ;$01D351 |
    PHA                                     ;$01D353 |
    SEC                                     ;$01D354 |
    SBC.b #$08                              ;$01D355 |
    STA.b SpriteXPosLow_E4,X                ;$01D357 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01D359 |
    PHA                                     ;$01D35C |
    SBC.b #$00                              ;$01D35D |
    STA.w SpriteXPosHigh_14E0,X             ;$01D35F |
    LDA.b SpriteYPosLow_D8,X                ;$01D362 |
    PHA                                     ;$01D364 |
    CLC                                     ;$01D365 |
    ADC.b #$08                              ;$01D366 |
    STA.b SpriteYPosLow_D8,X                ;$01D368 |
    JSL display_contact_gfx_01AB99          ;$01D36A |
    PLA                                     ;$01D36E |
    STA.b SpriteYPosLow_D8,X                ;$01D36F |
    PLA                                     ;$01D371 |
    STA.w SpriteXPosHigh_14E0,X             ;$01D372 |
    PLA                                     ;$01D375 |
    STA.b SpriteXPosLow_E4,X                ;$01D376 |
    RTS                                     ;$01D378 |

CODE_01D379:
    LDA.b #$18                              ;$01D379 |
    STA.b Mode7XScale_38                    ;$01D37B |
    PHX                                     ;$01D37D |
    LDA.b Mode7YScale_39                    ;$01D37E |
    LSR                                     ;$01D380 |
    TAX                                     ;$01D381 |
    LDA.b #$28                              ;$01D382 |
    STA.b Mode7YScale_39                    ;$01D384 |
    LSR                                     ;$01D386 |
    TAY                                     ;$01D387 |
    LDA.w $D0D6,Y                           ;$01D388 |
    SEC                                     ;$01D38B |
    SBC.w $D0D6,X                           ;$01D38C |
    PLX                                     ;$01D38F |
    CLC                                     ;$01D390 |
    ADC.b SpriteYPosLow_D8,X                ;$01D391 |
    STA.b SpriteYPosLow_D8,X                ;$01D393 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01D395 |
    ADC.b #$00                              ;$01D398 |
    STA.w SpriteYPosHigh_14D4,X             ;$01D39A |
    STZ.b SpriteXSpeed_B6,X                 ;$01D39D |
    STZ.b SpriteYSpeed_AA,X                 ;$01D39F |
    LDA.b #$80                              ;$01D3A1 |
    STA.w SpriteStun_1540,X                 ;$01D3A3 |
    LDA.b #$03                              ;$01D3A6 |
    STA.w Sprite_151C,X                     ;$01D3A8 |
    LDA.b #!SFXEnemyHurt_28                 ;$01D3AB |
    STA.w SPCIO3_1DFC                       ;$01D3AD |
    RTS                                     ;$01D3B0 |

CODE_01D3B1:
    LDA.w Sprite_151C,X                     ;$01D3B1 |
    CMP.b #$03                              ;$01D3B4 |
    BCS return_01D40A                       ;$01D3B6 |
    LDY.b #$0A                              ;$01D3B8 |
CODE_01D3BA:
    STY.w SpriteInterIndex_1695             ;$01D3BA |
    LDA.w ExtSprNumber_170B,Y               ;$01D3BD |
    CMP.b #$05                              ;$01D3C0 |
    BNE CODE_01D405                         ;$01D3C2 |
    LDA.w ExtSprXPosLow_171F,Y              ;$01D3C4 |
    STA $00                                 ;$01D3C7 |
    LDA.w ExtSprXPosHigh_1733,Y             ;$01D3C9 |
    STA $08                                 ;$01D3CC |
    LDA.w ExtSprYPosLow_1715,Y              ;$01D3CE |
    STA $01                                 ;$01D3D1 |
    LDA.w ExtSprYPosHigh_1729,Y             ;$01D3D3 |
    STA $09                                 ;$01D3D6 |
    LDA.b #$08                              ;$01D3D8 |
    STA $02                                 ;$01D3DA |
    STA $03                                 ;$01D3DC |
    PHY                                     ;$01D3DE |
    JSR CODE_01D40B                         ;$01D3DF |
    PLY                                     ;$01D3E2 |
    JSL check_for_contact_03B72B            ;$01D3E3 |
    BCC CODE_01D405                         ;$01D3E7 |
    LDA.b #$01                              ;$01D3E9 |
    STA.w ExtSprNumber_170B,Y               ;$01D3EB |
    LDA.b #$0F                              ;$01D3EE |
    STA.w ExtSprTimer_176F,Y                ;$01D3F0 |
    LDA.b #!SFXHitHead_01                   ;$01D3F3 |
    STA.w SPCIO0_1DF9                       ;$01D3F5 |
    INC.w SpriteKill_1626,X                 ;$01D3F8 |
    LDA.w SpriteKill_1626,X                 ;$01D3FB |
    CMP.b #$0C                              ;$01D3FE |
    BCC CODE_01D405                         ;$01D400 |
    JSR CODE_01CFD0                         ;$01D402 |
CODE_01D405:
    DEY                                     ;$01D405 |
    CPY.b #$07                              ;$01D406 |
    BNE CODE_01D3BA                         ;$01D408 |
return_01D40A:
    RTS                                     ;$01D40A |

CODE_01D40B:
    LDA.b SpriteXPosLow_E4,X                ;$01D40B |
    SEC                                     ;$01D40D |
    SBC.b #$08                              ;$01D40E |
    STA $04                                 ;$01D410 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01D412 |
    SBC.b #$00                              ;$01D415 |
    STA $0A                                 ;$01D417 |
    LDA.b #$10                              ;$01D419 |
    STA $06                                 ;$01D41B |
    LDA.b #$10                              ;$01D41D |
    STA $07                                 ;$01D41F |
    LDA.w SpriteAnimation_1602,X            ;$01D421 |
    CMP.b #$69                              ;$01D424 |
    LDA.b #$08                              ;$01D426 |
    BCC CODE_01D42C                         ;$01D428 |
    ADC.b #$0A                              ;$01D42A |
CODE_01D42C:
    CLC                                     ;$01D42C |
    ADC.b SpriteYPosLow_D8,X                ;$01D42D |
    STA $05                                 ;$01D42F |
    LDA.w SpriteYPosHigh_14D4,X             ;$01D431 |
    ADC.b #$00                              ;$01D434 |
    STA $0B                                 ;$01D436 |
    RTS                                     ;$01D438 |

DATA_01D439:
    db $A8,$B0,$B8,$C0,$C8

    STZ.w SpriteStatus_14C8,X               ;$01D43E |
    RTS                                     ;$01D441 |

DATA_01D442:
    db $00,$F0,$00,$10

ludwig_fire_tiles_01D446:
    db $4A,$4C,$6A,$6C

DATA_01D44A:
    db $45,$45,$05,$05

main_boss_fireball_01D44E:
    LDA.b SpriteLock_9D                     ;$01D44E |
    ORA.w PlayerIsFrozen_13FB               ;$01D450 |
    BNE CODE_01D487                         ;$01D453 |
    LDA.w SpriteStun_1540,X                 ;$01D455 |
    CMP.b #$10                              ;$01D458 |
    BCS CODE_01D487                         ;$01D45A |
    TAY                                     ;$01D45C |
    BNE CODE_01D468                         ;$01D45D |
    JSR set_animation_frame_018E5F          ;$01D45F |
    JSR set_animation_frame_018E5F          ;$01D462 |
    JSR mario_sprite_interact_01A7E4        ;$01D465 |
CODE_01D468:
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01D468 |
    LDA.b SpriteXPosLow_E4,X                ;$01D46B |
    CLC                                     ;$01D46D |
    ADC.b #$20                              ;$01D46E |
    STA $00                                 ;$01D470 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01D472 |
    ADC.b #$00                              ;$01D475 |
    STA $01                                 ;$01D477 |
    REP #$20                                ;$01D479 | A->16
    LDA $00                                 ;$01D47B |
    CMP.w #$0230                            ;$01D47D |
    SEP #$20                                ;$01D480 | A->8
    BCC CODE_01D487                         ;$01D482 |
    STZ.w SpriteStatus_14C8,X               ;$01D484 |
CODE_01D487:
    JSR get_draw_info_bnk1_01A365           ;$01D487 |
    LDA.w SpriteAnimation_1602,X            ;$01D48A |
    ASL                                     ;$01D48D |
    STA $03                                 ;$01D48E |
    LDA.w SpriteDir_157C,X                  ;$01D490 |
    ASL                                     ;$01D493 |
    STA $02                                 ;$01D494 |
    LDA.w DATA_01D439,X                     ;$01D496 |
    STA.w SpriteOAMIndex_15EA,X             ;$01D499 |
    TAY                                     ;$01D49C |
    PHX                                     ;$01D49D |
    LDA.w SpriteStun_1540,X                 ;$01D49E |
    LDX.b #$01                              ;$01D4A1 |
    CMP.b #$08                              ;$01D4A3 |
    BCC CODE_01D4A8                         ;$01D4A5 |
    DEX                                     ;$01D4A7 |
CODE_01D4A8:
    PHX
    PHX                                     ;$01D4A9 |
    TXA                                     ;$01D4AA |
    CLC                                     ;$01D4AB |
    ADC $02                                 ;$01D4AC |
    TAX                                     ;$01D4AE |
    LDA $00                                 ;$01D4AF |
    CLC                                     ;$01D4B1 |
    ADC.w DATA_01D442,X                     ;$01D4B2 |
    STA.w $0300,Y                           ;$01D4B5 |
    LDA.b Frame_14                          ;$01D4B8 |
    LSR                                     ;$01D4BA |
    LSR                                     ;$01D4BB |
    ROR                                     ;$01D4BC |
    AND.b #$80                              ;$01D4BD |
    ORA.w DATA_01D44A,X                     ;$01D4BF |
    STA.w $0303,Y                           ;$01D4C2 |
    LDA $01                                 ;$01D4C5 |
    INC A                                   ;$01D4C7 |
    INC A                                   ;$01D4C8 |
    STA.w $0301,Y                           ;$01D4C9 |
    PLA                                     ;$01D4CC |
    CLC                                     ;$01D4CD |
    ADC $03                                 ;$01D4CE |
    TAX                                     ;$01D4D0 |
    LDA.w ludwig_fire_tiles_01D446,X        ;$01D4D1 |
    STA.w $0302,Y                           ;$01D4D4 |
    PLX                                     ;$01D4D7 |
    INY                                     ;$01D4D8 |
    INY                                     ;$01D4D9 |
    INY                                     ;$01D4DA |
    INY                                     ;$01D4DB |
    DEX                                     ;$01D4DC |
    BPL CODE_01D4A8                         ;$01D4DD |
    PLX                                     ;$01D4DF |
    LDY.b #$02                              ;$01D4E0 |
    LDA.b #$01                              ;$01D4E2 |
    JMP finish_OAM_write_01B7BB             ;$01D4E4 |

DATA_01D4E7:
    db $01,$FF

DATA_01D4E9:
    db $0F,$00

DATA_01D4EB:
    db $00,$02,$04,$06,$08,$0A,$0C,$0E
    db $0E,$0C,$0A,$08,$06,$04,$02,$00

main_parachute_sprites_01D4FB:
    LDA.w SpriteStatus_14C8,X               ;$01D4FB |
    CMP.b #!StatusNormal_08                 ;$01D4FE |
    BEQ .CODE_01D505                        ;$01D500 |
    JMP CODE_01D671                         ;$01D502 |

.CODE_01D505:
    LDA.b SpriteLock_9D                     ;$01D505 |
    BNE .CODE_01D558                        ;$01D507 |
    LDA.w SpriteStun_1540,X                 ;$01D509 |
    BNE .CODE_01D558                        ;$01D50C |
    LDA.b Frame_13                          ;$01D50E |
    LSR                                     ;$01D510 |
    BCC .CODE_01D51A                        ;$01D511 |
    INC.b SpriteYPosLow_D8,X                ;$01D513 |
    BNE .CODE_01D51A                        ;$01D515 |
    INC.w SpriteYPosHigh_14D4,X             ;$01D517 |
.CODE_01D51A:
    LDA.w Sprite_151C,X                     ;$01D51A |
    BNE .CODE_01D558                        ;$01D51D |
    LDA.b Frame_13                          ;$01D51F |
    LSR                                     ;$01D521 |
    BCC .CODE_01D53A                        ;$01D522 |
    LDA.b SpritePhase_C2,X                  ;$01D524 |
    AND.b #$01                              ;$01D526 |
    TAY                                     ;$01D528 |
    LDA.w SpriteAnimationTimer_1570,X       ;$01D529 |
    CLC                                     ;$01D52C |
    ADC.w DATA_01D4E7,Y                     ;$01D52D |
    STA.w SpriteAnimationTimer_1570,X       ;$01D530 |
    CMP.w DATA_01D4E9,Y                     ;$01D533 |
    BNE .CODE_01D53A                        ;$01D536 |
    INC.b SpritePhase_C2,X                  ;$01D538 |
.CODE_01D53A:
    LDA.b SpriteXSpeed_B6,X                 ;$01D53A |
    PHA                                     ;$01D53C |
    LDY.w SpriteAnimationTimer_1570,X       ;$01D53D |
    LDA.b SpritePhase_C2,X                  ;$01D540 |
    LSR                                     ;$01D542 |
    LDA.w DATA_01D4EB,Y                     ;$01D543 |
    BCC .CODE_01D54B                        ;$01D546 |
    EOR.b #$FF                              ;$01D548 |
    INC A                                   ;$01D54A |
.CODE_01D54B:
    CLC                                     ;$01D54B |
    ADC.b SpriteXSpeed_B6,X                 ;$01D54C |
    STA.b SpriteXSpeed_B6,X                 ;$01D54E |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01D550 |
    PLA                                     ;$01D553 |
    STA.b SpriteXSpeed_B6,X                 ;$01D554 |
    BRA .CODE_01D558                        ;$01D556 |

.CODE_01D558:
    JSR handle_sprite_offscreen_01AC31      ;$01D558 |
    JMP CODE_01D5B3                         ;$01D55B |

DATA_01D55E:
    db $0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C
    db $0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D
DATA_01D56E:
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $01,$01,$01,$01,$01,$01,$01,$01
DATA_01D57E:
    db $F8,$F8,$FA,$FA,$FC,$FC,$FE,$FE
    db $02,$02,$04,$04,$06,$06,$08,$08
DATA_01D58E:
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $00,$00,$00,$00,$00,$00,$00,$00
DATA_01D59E:
    db $0E,$0E,$0F,$0F,$10,$10,$10,$10
    db $10,$10,$10,$10,$0F,$0F,$0E,$0E
DATA_01D5AE:
    db $0F,$0D

DATA_01D5B0:
    db $01,$05,$00

CODE_01D5B3:
    STZ.w Parachute_185E                    ;$01D5B3 |
    LDY.b #$F0                              ;$01D5B6 |
    LDA.w SpriteStun_1540,X                 ;$01D5B8 |
    BEQ CODE_01D5C7                         ;$01D5BB |
    LSR                                     ;$01D5BD |
    EOR.b #$0F                              ;$01D5BE |
    STA.w Parachute_185E                    ;$01D5C0 |
    CLC                                     ;$01D5C3 |
    ADC.b #$F0                              ;$01D5C4 |
    TAY                                     ;$01D5C6 |
CODE_01D5C7:
    STY $00                                 ;$01D5C7 |
    LDA.b SpriteYPosLow_D8,X                ;$01D5C9 |
    PHA                                     ;$01D5CB |
    CLC                                     ;$01D5CC |
    ADC $00                                 ;$01D5CD |
    STA.b SpriteYPosLow_D8,X                ;$01D5CF |
    LDA.w SpriteYPosHigh_14D4,X             ;$01D5D1 |
    PHA                                     ;$01D5D4 |
    ADC.b #$FF                              ;$01D5D5 |
    STA.w SpriteYPosHigh_14D4,X             ;$01D5D7 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01D5DA |
    PHA                                     ;$01D5DD |
    AND.b #$F1                              ;$01D5DE |
    ORA.b #$06                              ;$01D5E0 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01D5E2 |
    LDY.w SpriteAnimationTimer_1570,X       ;$01D5E5 |
    LDA.w DATA_01D55E,Y                     ;$01D5E8 |
    STA.w SpriteAnimation_1602,X            ;$01D5EB |
    LDA.w DATA_01D56E,Y                     ;$01D5EE |
    STA.w SpriteDir_157C,X                  ;$01D5F1 |
    JSR draw_16x16_sprite_019F0D            ;$01D5F4 |
    PLA                                     ;$01D5F7 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01D5F8 |
    LDA.w SpriteOAMIndex_15EA,X             ;$01D5FB |
    CLC                                     ;$01D5FE |
    ADC.b #$04                              ;$01D5FF |
    STA.w SpriteOAMIndex_15EA,X             ;$01D601 |
    LDY.w SpriteAnimationTimer_1570,X       ;$01D604 |
    LDA.b SpriteXPosLow_E4,X                ;$01D607 |
    PHA                                     ;$01D609 |
    CLC                                     ;$01D60A |
    ADC.w DATA_01D57E,Y                     ;$01D60B |
    STA.b SpriteXPosLow_E4,X                ;$01D60E |
    LDA.w SpriteXPosHigh_14E0,X             ;$01D610 |
    PHA                                     ;$01D613 |
    ADC.w DATA_01D58E,Y                     ;$01D614 |
    STA.w SpriteXPosHigh_14E0,X             ;$01D617 |
    STZ $00                                 ;$01D61A |
    LDA.w DATA_01D59E,Y                     ;$01D61C |
    SEC                                     ;$01D61F |
    SBC.w Parachute_185E                    ;$01D620 |
    BPL +                                   ;$01D623 |
    DEC $00                                 ;$01D625 |
+   CLC                                     ;$01D627 |
    ADC.b SpriteYPosLow_D8,X                ;$01D628 |
    STA.b SpriteYPosLow_D8,X                ;$01D62A |
    LDA.w SpriteYPosHigh_14D4,X             ;$01D62C |
    ADC $00                                 ;$01D62F |
    STA.w SpriteYPosHigh_14D4,X             ;$01D631 |
    LDA.w SpriteAnimation_1602,X            ;$01D634 |
    SEC                                     ;$01D637 |
    SBC.b #$0C                              ;$01D638 |
    CMP.b #$01                              ;$01D63A |
    BNE CODE_01D642                         ;$01D63C |
    CLC                                     ;$01D63E |
    ADC.w SpriteDir_157C,X                  ;$01D63F |
CODE_01D642:
    STA.w SpriteAnimation_1602,X            ;$01D642 |
    LDA.w SpriteStun_1540,X                 ;$01D645 |
    BEQ CODE_01D64D                         ;$01D648 |
    STZ.w SpriteAnimation_1602,X            ;$01D64A |
CODE_01D64D:
    LDY.w SpriteAnimation_1602,X            ;$01D64D |
    LDA.w DATA_01D5B0,Y                     ;$01D650 |
    JSR draw_4_8x8_sprite_019CF3            ;$01D653 |
    JSR sprite_vs_sprite_or_mario_018FC1    ;$01D656 |
    LDA.w SpriteStun_1540,X                 ;$01D659 |
    BEQ CODE_01D693                         ;$01D65C |
    DEC A                                   ;$01D65E |
    BNE CODE_01D681                         ;$01D65F |
    STZ.b SpriteYSpeed_AA,X                 ;$01D661 |
    PLA                                     ;$01D663 |
    PLA                                     ;$01D664 |
    PLA                                     ;$01D665 |
    STA.w SpriteYPosHigh_14D4,X             ;$01D666 |
    PLA                                     ;$01D669 |
    STA.b SpriteYPosLow_D8,X                ;$01D66A |
    LDA.b #$80                              ;$01D66C |
    STA.w SpriteStun_1540,X                 ;$01D66E |
CODE_01D671:
    LDA.b SpriteNumber_9E,X                 ;$01D671 |
    SEC                                     ;$01D673 |
    SBC.b #!ParaGoomba_3F                   ;$01D674 |
    TAY                                     ;$01D676 |
    LDA.w DATA_01D5AE,Y                     ;$01D677 |
    STA.b SpriteNumber_9E,X                 ;$01D67A |
    JSL load_sprite_tables_07F78B           ;$01D67C |
    RTS                                     ;$01D680 |

CODE_01D681:
    JSR sprite_layers_interaction_019140    ;$01D681 |
    JSR is_on_ground_01800E                 ;$01D684 |
    BEQ CODE_01D68C                         ;$01D687 |
    JSR set_some_y_speed_019A04             ;$01D689 |
CODE_01D68C:
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01D68C |
    INC.b SpriteYSpeed_AA,X                 ;$01D68F |
    BRA CODE_01D6B5                         ;$01D691 |

CODE_01D693:
    TXA                                     ;$01D693 |
    EOR.b Frame_13                          ;$01D694 |
    LSR                                     ;$01D696 |
    BCC CODE_01D6B5                         ;$01D697 |
    JSR sprite_layers_interaction_019140    ;$01D699 |
    JSR is_touching_obj_side_018008         ;$01D69C |
    BEQ CODE_01D6AB                         ;$01D69F |
    LDA.b #$01                              ;$01D6A1 |
    STA.w Sprite_151C,X                     ;$01D6A3 |
    LDA.b #$07                              ;$01D6A6 |
    STA.w SpriteAnimationTimer_1570,X       ;$01D6A8 |
CODE_01D6AB:
    JSR is_on_ground_01800E                 ;$01D6AB |
    BEQ CODE_01D6B5                         ;$01D6AE |
    LDA.b #$20                              ;$01D6B0 |
    STA.w SpriteStun_1540,X                 ;$01D6B2 |
CODE_01D6B5:
    PLA
    STA.w SpriteXPosHigh_14E0,X             ;$01D6B6 |
    PLA                                     ;$01D6B9 |
    STA.b SpriteXPosLow_E4,X                ;$01D6BA |
    PLA                                     ;$01D6BC |
    STA.w SpriteYPosHigh_14D4,X             ;$01D6BD |
    PLA                                     ;$01D6C0 |
    STA.b SpriteYPosLow_D8,X                ;$01D6C1 |
return_01D6C3:
    RTS                                     ;$01D6C3 |

init_line_rope_01D6C4:
    CPX.b #$06                              ;$01D6C4 |
    BCC run_normal_status_physics_01D6E0    ;$01D6C6 |\ if slot >= 6:
    LDA.w SpriteMemorySetting_1692          ;$01D6C8 ||
    BEQ run_normal_status_physics_01D6E0    ;$01D6CB || and memory settings is non-zero
    INC.w dscccccc_1662,X                   ;$01D6CD || then increase rope length
    BRA run_normal_status_physics_01D6E0    ;$01D6D0 |/ before running sprite as normal status

init_brown_check_line_plat_01D6D2:
    LDA.b SpriteXPosLow_E4,X                ;$01D6D2 |
    AND.b #$10                              ;$01D6D4 | get X position's 16px tile parity
    EOR.b #$10                              ;$01D6D6 | invert parity
    STA.w SpriteAnimation_1602,X            ;$01D6D8 | 00 = brown, 10 = checkered
    BEQ run_normal_status_physics_01D6E0    ;$01D6DB |\ skip if brown
    INC.w dscccccc_1662,X                   ;$01D6DD |/ make checkered platform bigger
run_normal_status_physics_01D6E0:
    INC.w LineSprLatchTimer_1540,X          ;$01D6E0 | increase latching cooldown
    JSR main_line_platforms_fuzzy_01D74A    ;$01D6E3 | TODO: why does it run twice during initialization?
    JSR main_line_platforms_fuzzy_01D74A    ;$01D6E6 |  how does it impact Yoshification?
    INC.w LineSprStationary_1626,X          ;$01D6E9 | set stationary flag
return_01D6EC:
    RTS                                     ;$01D6EC |

init_line_guided_sprite_01D6ED:
    INC.w LineSprFaster_187B,X              ;$01D6ED |
    LDA.b SpriteXPosLow_E4,X                ;$01D6F0 |
    AND.b #$10                              ;$01D6F2 |
    BNE .spawn_right_and_go_left_01D707     ;$01D6F4 |\ skip if in an odd-numbered 16-pixel tile
    LDA.b SpriteXPosLow_E4,X                ;$01D6F6 || even horizontal tiles:
    SEC                                     ;$01D6F8 ||
    SBC.b #$40                              ;$01D6F9 ||
    STA.b SpriteXPosLow_E4,X                ;$01D6FB || spawn 20 tiles to the left, and 
    LDA.w SpriteXPosHigh_14E0,X             ;$01D6FD || set it to go right/down
    SBC.b #$01                              ;$01D700 ||
    STA.w SpriteXPosHigh_14E0,X             ;$01D702 ||
    BRA init_line_brown_plat_01D711         ;$01D705 |/

.spawn_right_and_go_left_01D707
    INC.w SpriteDir_157C,X                  ;$01D707 |
    LDA.b SpriteXPosLow_E4,X                ;$01D70A | spawn one tile to the right, and set to go left/up
    CLC                                     ;$01D70C |
    ADC.b #$0F                              ;$01D70D |
    STA.b SpriteXPosLow_E4,X                ;$01D70F |
init_line_brown_plat_01D711:
    LDA.b #$02                              ;$01D711 |
    STA.w LineSprLatchTimer_1540,X          ;$01D713 | initialize latch cooldown
    RTS                                     ;$01D716 |

smoke_X_offsets_01D717:
    db $F8,$00

; Sprites: 64..66
main_line_rope_chainsaw_01D719:
    TXA                                     ;$01D719 |
    ASL                                     ;$01D71A |
    ASL                                     ;$01D71B |
    EOR.b Frame_14                          ;$01D71C |
    STA $02                                 ;$01D71E | $02: frame XOR (sprite index x 4)
    AND.b #$07                              ;$01D720 |
    ORA.b SpriteLock_9D                     ;$01D722 |
    BNE main_line_grinder_01D73A            ;$01D724 |\ skip if frame XOR slot is not divisible by 8, or sprites are locked
    LDA $02                                 ;$01D726 ||
    LSR                                     ;$01D728 ||
    LSR                                     ;$01D729 ||
    LSR                                     ;$01D72A ||
    AND.b #$01                              ;$01D72B || use frame and slot for randomizing the smoke
    TAY                                     ;$01D72D ||
    LDA.w smoke_X_offsets_01D717,Y          ;$01D72E ||
    STA $00                                 ;$01D731 || $00: X offset for smoke
    LDA.b #$F2                              ;$01D733 ||
    STA $01                                 ;$01D735 || $01: Y offset for smoke
    JSR try_create_smoke_018063             ;$01D737 |/
main_line_grinder_01D73A:                   ;        | Sprite 67
    LDA.b Frame_13                          ;$01D73A |
    AND.b #$07                              ;$01D73C |
    ORA.w LineSprStationary_1626,X          ;$01D73E | stationary flag
    ORA.b SpriteLock_9D                     ;$01D741 |
    BNE main_line_platforms_fuzzy_01D74A    ;$01D743 |\ skip if frame counter is not a multiple of 8, sprite is stationary or locked
    LDA.b #!SFXGrinder_04                   ;$01D745 || play Grinder SFX
    STA.w SPCIO1_1DFA                       ;$01D747 |/
main_line_platforms_fuzzy_01D74A:           ;        | Sprites: 62, 63, 68
    JMP line_guided_draw_interact_01D9A7    ;$01D74A |

; Sprites: 62..68
line_guided_physics_01D74D:
    JSR handle_special_spr_offscreen_01AC2B ;$01D74D |
    LDA.w LineSprLatchTimer_1540,X          ;$01D750 |
    BNE +                                   ;$01D753 |\ skip if cooldown is set
    LDA.b SpriteLock_9D                     ;$01D755 ||
    ORA.w LineSprStationary_1626,X          ;$01D757 ||
    BNE return_01D6EC                       ;$01D75A |/ return if locked or stationary
+   LDA.b SpritePhase_C2,X                  ;$01D75C |
    JSL execute_pointer_0086DF              ;$01D75E |

.pointers_01D762:
    dw line_guided_end_tile_phase_01D7F4    ;$01D762 | 0 at end of tile
    dw line_guided_on_rope_phase_01D768     ;$01D764 | 1 on rope
    dw line_guided_falling_phase_01DB44     ;$01D766 | 2 falling

line_guided_on_rope_phase_01D768:
    LDA.b SpriteLock_9D                     ;$01D768 |
    BNE .return_01D791                      ;$01D76A | return if sprites are locked
    LDA.w SpriteDir_157C,X                  ;$01D76C |\ 0 = down/right, 1 = up/left
    BNE .vertical_movement_01D792           ;$01D76F |/ branch if moving vertically
    LDY.w LineSprForwardIndex_1534,X        ;$01D771 | Y: offset into line guide's coordinate table
    JSR update_sprite_xy_nibbles_01D7B0     ;$01D774 | update sprite X/Y low nibbles using table offsets
    INC.w LineSprForwardIndex_1534,X        ;$01D777 | advance table offset
    LDA.w LineSprFaster_187B,X              ;$01D77A | get speed mode
    BEQ +                                   ;$01D77D |\ skip extra increment at normal speed
    LDA.b Frame_13                          ;$01D77F ||
    LSR                                     ;$01D781 ||
    BCC +                                   ;$01D782 || skip extra increment if frame is even
    INC.w LineSprForwardIndex_1534,X        ;$01D784 |/ advance table offset an additional step
+   LDA.w LineSprForwardIndex_1534,X        ;$01D787 |\
    CMP.w LineSprMoveTimer_1570,X           ;$01D78A || compare current table offset with phase duration
    BCC .return_01D791                      ;$01D78D |/ return if table offset is below phase duration
    STZ.b SpritePhase_C2,X                  ;$01D78F | switch to end-of-tile phase
.return_01D791
    RTS                                     ;$01D791 |

.vertical_movement_01D792:
    LDY.w LineSprMoveTimer_1570,X           ;$01D792 |\
    DEY                                     ;$01D795 |/ Y: previous table offset
    JSR update_sprite_xy_nibbles_01D7B0     ;$01D796 | update sprite X/Y low nibbles using table offsets
    DEC.w LineSprMoveTimer_1570,X           ;$01D799 | decrement remaining phase duration
    BEQ +                                   ;$01D79C |\ switch to end-of-tile phase if duration reaches zero
    LDA.w LineSprFaster_187B,X              ;$01D79E || get speed mode
    BEQ ..return_01D7AF                     ;$01D7A1 || return at normal speed
    LDA.b Frame_13                          ;$01D7A3 ||
    LSR                                     ;$01D7A5 ||
    BCC ..return_01D7AF                     ;$01D7A6 || return if frame is even
    DEC.w LineSprMoveTimer_1570,X           ;$01D7A8 ||
    BNE ..return_01D7AF                     ;$01D7AB |/ return if phase duration has not reached zero
+   STZ.b SpritePhase_C2,X                  ;$01D7AD | switch to end-of-tile phase
..return_01D7AF
    RTS                                     ;$01D7AF |

; Update sprite X/Y positions using offsets from the line guide's table
; Input: Y = offset into the line guide's packed coordinate table
update_sprite_xy_nibbles_01D7B0:
    PHB                                     ;$01D7B0 | save current data bank
    LDA.b #!Bank_07                         ;$01D7B1 |
    PHA                                     ;$01D7B3 | push bank 07 to DB
    PLB                                     ;$01D7B4 | set data bank to bank 07
    LDA.w LineSprCoordsPtrLow_151C,X        ;$01D7B5 |\
    STA $04                                 ;$01D7B8 || $04-$05: Pointer to line guide offset table
    LDA.w LineSprCoordsPtrHigh_1528,X       ;$01D7BA ||
    STA $05                                 ;$01D7BD |/
    LDA ($04),Y                             ;$01D7BF | get packed X/Y offsets from table
    AND.b #$0F                              ;$01D7C1 |
    STA $06                                 ;$01D7C3 | $06: X offset (low nibble)
    LDA ($04),Y                             ;$01D7C5 | get packed X/Y offsets again
    PLB                                     ;$01D7C7 | restore previous data bank
    LSR                                     ;$01D7C8 |\ 
    LSR                                     ;$01D7C9 ||
    LSR                                     ;$01D7CA || extract high nibble
    LSR                                     ;$01D7CB |/
    STA $07                                 ;$01D7CC | $07: Y offset (high nibble)
    LDA.b SpriteYPosLow_D8,X                ;$01D7CE |\
    AND.b #$F0                              ;$01D7D0 ||
    CLC                                     ;$01D7D2 ||
    ADC $07                                 ;$01D7D3 || replace lower nibble with Y offset
    STA.b SpriteYPosLow_D8,X                ;$01D7D5 |/
    LDA.b SpriteXPosLow_E4,X                ;$01D7D7 |\
    AND.b #$F0                              ;$01D7D9 ||
    CLC                                     ;$01D7DB ||
    ADC $06                                 ;$01D7DC || replace lower nibble with X offset
    STA.b SpriteXPosLow_E4,X                ;$01D7DE |/
    RTS                                     ;$01D7E0 |

DATA_01D7E1:
    db $FC,$04,$FC,$04

DATA_01D7E5:
    db $FF,$00,$FF,$00

DATA_01D7E9:
    db $FC,$FC,$04,$04

DATA_01D7ED:
    db $FF,$FF,$00,$00

; touching bank1 Map16 tile
use_old_tile_index_01D7F1:
    JMP use_old_tile_index_01D89F           ;$01D7F1 |

line_guided_end_tile_phase_01D7F4:
    LDY.b #$03                              ;$01D7F4 | Y: loop counter
loop_01D7F6:                                ;        |\
    STY.w SpriteInterIndex_1695             ;$01D7F6 || save loop counter
    LDA.b SpriteXPosLow_E4,X                ;$01D7F9 ||
    CLC                                     ;$01D7FB ||
    ADC.w DATA_01D7E1,Y                     ;$01D7FC ||
    STA $02                                 ;$01D7FF || $02: candidate X low byte
    LDA.w SpriteXPosHigh_14E0,X             ;$01D801 ||
    ADC.w DATA_01D7E5,Y                     ;$01D804 ||
    STA $03                                 ;$01D807 || $03: candidate X high byte
    LDA.b SpriteYPosLow_D8,X                ;$01D809 ||
    CLC                                     ;$01D80B ||
    ADC.w DATA_01D7E9,Y                     ;$01D80C ||
    STA $00                                 ;$01D80F || $00: candidate Y low byte
    LDA.w SpriteYPosHigh_14D4,X             ;$01D811 ||
    ADC.w DATA_01D7ED,Y                     ;$01D814 ||
    STA $01                                 ;$01D817 || $01: candidate Y high byte
    LDA.w LineSprLatchTimer_1540,X          ;$01D819 ||
    BNE +                                   ;$01D81C ||\ skip if has latch cooldown
    LDA $00                                 ;$01D81E |||
    AND.b #$F0                              ;$01D820 |||
    STA $04                                 ;$01D822 ||| $04: candidate Y tile row
    LDA.b SpriteYPosLow_D8,X                ;$01D824 |||
    AND.b #$F0                              ;$01D826 |||
    CMP $04                                 ;$01D828 ||| compare candidate Y tile row with sprite row
    BNE +                                   ;$01D82A ||| skip X check if Y tile rows differ
    LDA $02                                 ;$01D82C |||
    AND.b #$F0                              ;$01D82E |||
    STA $05                                 ;$01D830 ||| $05: candidate X tile column
    LDA.b SpriteXPosLow_E4,X                ;$01D832 |||
    AND.b #$F0                              ;$01D834 |||
    CMP $05                                 ;$01D836 |||
    BEQ continue_loop_01D861                ;$01D838 ||/
+   JSR lookup_line_guided_map16_01D94D     ;$01D83A || get the Map16 tile the sprite is touching
    BNE use_old_tile_index_01D7F1           ;$01D83D || branch if Map16 tile bank is nonzero (bank 1)
    LDA.w Map16_1693                        ;$01D83F || bank 0:
    CMP.b #!Map16LineGuideSpecificLow_94    ;$01D842 ||
    BEQ +                                   ;$01D844 ||\ skip if tile $94
    CMP.b #!Map16LineGuideSpecificLow_95    ;$01D846 |||
    BNE .switch_off_01D856                  ;$01D848 ||| branch if not tile $95
    LDA.w OnOffSwitch_14AF                  ;$01D84A ||| 00: ON, other values: OFF
    BEQ continue_loop_01D861                ;$01D84D ||| branch if ON
    BNE .switch_off_01D856                  ;$01D84F ||/ branch if OFF
+   LDA.w OnOffSwitch_14AF                  ;$01D851 ||
    BNE continue_loop_01D861                ;$01D854 || branch if OFF
.switch_off_01D856                          ;        ||
    LDA.w Map16_1693                        ;$01D856 ||
    CMP.b #!Map16LineGuideSpecific_0076     ;$01D859 ||
    BCC continue_loop_01D861                ;$01D85B ||\ skip if Map16 tile < $76
    CMP.b #!Map16TileSetSpecLow_9A          ;$01D85D |||
    BCC on_line_guide_or_end_01D895         ;$01D85F ||/ branch if Map16 in 76..99 (line guides/ends)
continue_loop_01D861:                       ;        ||
    LDY.w SpriteInterIndex_1695             ;$01D861 || retrieve loop counter
    DEY                                     ;$01D864 ||
    BPL loop_01D7F6                         ;$01D865 |/ loop back if nonnegative
    LDA.b SpritePhase_C2,X                  ;$01D867 |
    CMP.b #$02                              ;$01D869 |
    BEQ .return_01D894                      ;$01D86B |\ return if phase was set to fall
    LDA.b #$02                              ;$01D86D ||
    STA.b SpritePhase_C2,X                  ;$01D86F || go to falling phase
    LDY.w LineSprGuideIndex_160E,X          ;$01D871 ||
    LDA.w SpriteDir_157C,X                  ;$01D874 ||
    BEQ +                                   ;$01D877 ||\ skip index offset for down/right direction
    TYA                                     ;$01D879 |||
    CLC                                     ;$01D87A |||
    ADC.b #$20                              ;$01D87B |||
    TAY                                     ;$01D87D ||/
+   LDA.w line_guided_Y_speed_fall_01DD11,Y ;$01D87E ||
    BPL +                                   ;$01D881 ||\ skip extra scaling for nonnegative Y speed
    ASL                                     ;$01D883 ||/
+   PHY                                     ;$01D884 || (redundant)
    ASL                                     ;$01D885 ||
    STA.b SpriteYSpeed_AA,X                 ;$01D886 ||
    PLY                                     ;$01D888 || (redundant)
    LDA.w line_guided_X_speed_fall_01DD51,Y ;$01D889 ||
    ASL                                     ;$01D88C ||
    STA.b SpriteXSpeed_B6,X                 ;$01D88D ||
    LDA.b #$10                              ;$01D88F ||
    STA.w LineSprLatchTimer_1540,X          ;$01D891 |/ set latch cooldown
.return_01D894
    RTS                                     ;$01D894 |

; handle line-guided sprite on Map16 in 76..99 (line guides/ends)
on_line_guide_or_end_01D895:
    PHA                                     ;$01D895 | save Map16 tile number
    SEC                                     ;$01D896 |
    SBC.b #!Map16LineGuideSpecificLow_76    ;$01D897 | subtract first specific line-guide tile ($76)
    TAY                                     ;$01D899 | Y: touched Map16 minus 0x76
    PLA                                     ;$01D89A | restore Map16 tile number
    CMP.b #!Map16LineEndSpecificLow_96      ;$01D89B |
    BCC on_line_guide_01D8A4                ;$01D89D |\ branch if Map16 tile is below line-end tile (76..95)
use_old_tile_index_01D89F:                  ;        ||
    LDY.w LineSprGuideIndex_160E,X          ;$01D89F || get line guide index from sprite table
    BRA set_line_guided_pointers_01D8C8     ;$01D8A2 |/

; Inputs:
; Y: line-guide index (touched Map16 tile number - $76)
; $00-$01: touched tile Y position (low/high bytes)
; $02-$03: touched tile X position (low/high bytes)
on_line_guide_01D8A4:
    LDA.b SpriteYPosLow_D8,X                ;$01D8A4 |
    STA $08                                 ;$01D8A6 | $08: original sprite Y low byte
    LDA.w SpriteYPosHigh_14D4,X             ;$01D8A8 |
    STA $09                                 ;$01D8AB | $09: original sprite Y high byte
    LDA.b SpriteXPosLow_E4,X                ;$01D8AD |
    STA $0A                                 ;$01D8AF | $0A: original sprite X low byte
    LDA.w SpriteXPosHigh_14E0,X             ;$01D8B1 |
    STA $0B                                 ;$01D8B4 | $0B: original sprite X high byte
    LDA $00                                 ;$01D8B6 |
    STA.b SpriteYPosLow_D8,X                ;$01D8B8 |
    LDA $01                                 ;$01D8BA |
    STA.w SpriteYPosHigh_14D4,X             ;$01D8BC |
    LDA $02                                 ;$01D8BF |
    STA.b SpriteXPosLow_E4,X                ;$01D8C1 |
    LDA $03                                 ;$01D8C3 |
    STA.w SpriteXPosHigh_14E0,X             ;$01D8C5 |
set_line_guided_pointers_01D8C8:
    PHB
    LDA.b #!Bank_07                         ;$01D8C9 |
    PHA                                     ;$01D8CB |
    PLB                                     ;$01D8CC |
    LDA.w line_guided_pointer_low_07FBF3,Y  ;$01D8CD |\
    STA.w LineSprCoordsPtrLow_151C,X        ;$01D8D0 || set the pointers to line guide offset table
    LDA.w line_guided_pointer_high_07FC13,Y ;$01D8D3 ||
    STA.w LineSprCoordsPtrHigh_1528,X       ;$01D8D6 |/
    PLB                                     ;$01D8D9 |
    LDA.w line_guide_frame_count_01DCD1,Y   ;$01D8DA |\ get movement limit for this line guide
    STA.w LineSprMoveTimer_1570,X           ;$01D8DD || set start and end offsets
    STZ.w LineSprForwardIndex_1534,X        ;$01D8E0 |/
    TYA                                     ;$01D8E3 |
    STA.w LineSprGuideIndex_160E,X          ;$01D8E4 | store line guide index
    LDA.w LineSprLatchTimer_1540,X          ;$01D8E7 | check latch cooldown (clear on normal entry)
    BNE .goto_on_rope_phase_01D933          ;$01D8EA |\ branch if has latch cooldown
    STZ.w SpriteDir_157C,X                  ;$01D8EC ||
    LDA.w line_guide_directions_01DCF1,Y    ;$01D8EF ||
    BEQ .horizontal_01D8FF                  ;$01D8F2 || branch if guide is horizontal
    TAY                                     ;$01D8F4 || Y: vertical guide direction (1 or 2)
    LDA.b SpriteYPosLow_D8,X                ;$01D8F5 ||
    CPY.b #$01                              ;$01D8F7 ||
    BNE +                                   ;$01D8F9 ||\ skip Y offset inversion unless guide direction is 1
    EOR.b #$0F                              ;$01D8FB ||/
+   BRA .vertical_01D901                    ;$01D8FD |/

.horizontal_01D8FF
    LDA.b SpriteXPosLow_E4,X                ;$01D8FF |
.vertical_01D901
    AND.b #$0F                              ;$01D901 |
    CMP.b #$0A                              ;$01D903 |
    BCC +                                   ;$01D905 |\ skip direction change if position nibble < $0A
    LDA.b SpritePhase_C2,X                  ;$01D907 ||
    CMP.b #$02                              ;$01D909 ||
    BEQ +                                   ;$01D90B || skip direction change while falling
    INC.w SpriteDir_157C,X                  ;$01D90D |/
+   LDA.b SpriteYPosLow_D8,X                ;$01D910 |
    STA $0C                                 ;$01D912 |
    LDA.b SpriteXPosLow_E4,X                ;$01D914 |
    STA $0D                                 ;$01D916 |
    JSR line_guided_on_rope_phase_01D768    ;$01D918 |
    LDA $0C                                 ;$01D91B |
    SEC                                     ;$01D91D |
    SBC.b SpriteYPosLow_D8,X                ;$01D91E |
    CLC                                     ;$01D920 |
    ADC.b #$08                              ;$01D921 |
    CMP.b #$10                              ;$01D923 |
    BCS .adjust_positions_01D938            ;$01D925 |\ branch if Y change is outside the 16px alignment window
    LDA $0D                                 ;$01D927 ||
    SEC                                     ;$01D929 ||
    SBC.b SpriteXPosLow_E4,X                ;$01D92A ||
    CLC                                     ;$01D92C ||
    ADC.b #$08                              ;$01D92D ||
    CMP.b #$10                              ;$01D92F ||
    BCS .adjust_positions_01D938            ;$01D931 |/ branch if X change is outside the 16px alignment window
.goto_on_rope_phase_01D933
    LDA.b #$01                              ;$01D933 |
    STA.b SpritePhase_C2,X                  ;$01D935 |
    RTS                                     ;$01D937 |

.adjust_positions_01D938
    LDA $08                                 ;$01D938 |
    STA.b SpriteYPosLow_D8,X                ;$01D93A |
    LDA $09                                 ;$01D93C |
    STA.w SpriteYPosHigh_14D4,X             ;$01D93E |
    LDA $0A                                 ;$01D941 |
    STA.b SpriteXPosLow_E4,X                ;$01D943 |
    LDA $0B                                 ;$01D945 |
    STA.w SpriteXPosHigh_14E0,X             ;$01D947 |
    JMP continue_loop_01D861                ;$01D94A |

; Inputs:
; $00-$01: 16-bit Y coordinate
; $02-$03: 16-bit X coordinate
; Outputs:
; Map16_1693: Low byte of the retrieved Map16 tile
; A: Masked high byte of the retrieved Map16 tile
; Writes: $05-$07 (Map16 data pointer)
lookup_line_guided_map16_01D94D:
    LDA $00                                 ;$01D94D |
    AND.b #$F0                              ;$01D94F |
    STA $06                                 ;$01D951 |
    LDA $02                                 ;$01D953 |
    LSR                                     ;$01D955 |
    LSR                                     ;$01D956 |
    LSR                                     ;$01D957 |
    LSR                                     ;$01D958 |
    PHA                                     ;$01D959 |
    ORA $06                                 ;$01D95A |
    PHA                                     ;$01D95C |
    LDA.b ScreenMode_5B                     ;$01D95D |
    AND.b #!Layer1Vert_01                   ;$01D95F |
    BEQ .horizontal_level_01D977            ;$01D961 | branch if horizontal level
    PLA                                     ;$01D963 | vertical level:
    LDX $01                                 ;$01D964 |
    CLC                                     ;$01D966 |
    ADC.l DATA_00BA80,X                     ;$01D967 |
    STA $05                                 ;$01D96B |
    LDA.l DATA_00BABC,X                     ;$01D96D |
    ADC $03                                 ;$01D971 |
    STA $06                                 ;$01D973 |
    BRA .lookup_line_plat_map16_01D989      ;$01D975 |

.horizontal_level_01D977
    PLA
    LDX $03                                 ;$01D978 |
    CLC                                     ;$01D97A |
    ADC.l DATA_00BA60,X                     ;$01D97B |
    STA $05                                 ;$01D97F |
    LDA.l DATA_00BA9C,X                     ;$01D981 |
    ADC $01                                 ;$01D985 |
    STA $06                                 ;$01D987 |
.lookup_line_plat_map16_01D989
    LDA.b #!Bank_7E                         ;$01D989 |
    STA $07                                 ;$01D98B |
    LDX.w CurrentSprite_15E9                ;$01D98D |
    LDA [$05]                               ;$01D990 |
    STA.w Map16_1693                        ;$01D992 | Line Platform Sprites, X,Y quaisquer!
    INC $07                                 ;$01D995 | bank $7F
    LDA [$05]                               ;$01D997 |
    PLY                                     ;$01D999 |
    STY $05                                 ;$01D99A |
    PHA                                     ;$01D99C |
    LDA $05                                 ;$01D99D |
    AND.b #$07                              ;$01D99F |
    TAY                                     ;$01D9A1 |
    PLA                                     ;$01D9A2 |
    AND.w DATA_018000,Y                     ;$01D9A3 |
    RTS                                     ;$01D9A6 |

; Sprites 62..68
line_guided_draw_interact_01D9A7:
    LDA.b SpriteNumber_9E,X                 ;$01D9A7 |
    CMP.b #!Rope_64                         ;$01D9A9 |
    BEQ rope_mechanism_physics_01D9D3       ;$01D9AB |\ branch if Rope Mechanism (64)
    CMP.b #!ChainsawUp_65                   ;$01D9AD ||
    BCC .platforms_01D9D0                   ;$01D9AF || branch if Platforms (62, 63)
    CMP.b #!FuzzyLine_68                    ;$01D9B1 ||
    BNE .chainsaws_grinder_01D9BA           ;$01D9B3 || branch if Chainsaws or Grinder (65..67)
    JSR draw_line_guided_fuzzy_01DBD4       ;$01D9B5 || Fuzzy, line-guided (68):
    BRA .player_interact_01D9C1             ;$01D9B8 |/

.chainsaws_grinder_01D9BA
    CMP.b #!Grinder_67                      ;$01D9BA |
    BNE .chainsaws_01D9C6                   ;$01D9BC | branch if chainsaws
    JSR draw_line_guided_grinder_01DC0B     ;$01D9BE | if grinder:
.player_interact_01D9C1
    JSR mario_sprite_interact_01A7E4        ;$01D9C1 | allow spinjump on sprite or player getting hurt
    BRA .physics_01D9CD                     ;$01D9C4 |

.chainsaws_01D9C6
    JSR mario_sprite_interact_01A7E4        ;$01D9C6 |
    JSL draw_chainsaw_03C263                ;$01D9C9 |
.physics_01D9CD
    JMP line_guided_physics_01D74D          ;$01D9CD |

.platforms_01D9D0
    JMP line_guided_platforms_01DAA2        ;$01D9D0 |

rope_mechanism_physics_01D9D3:
    JSR draw_rope_mechanism_01DC54          ;$01D9D3 |
    LDA.b SpriteXPosLow_E4,X                ;$01D9D6 |
    PHA                                     ;$01D9D8 | save sprite X low before movement
    LDA.b SpriteYPosLow_D8,X                ;$01D9D9 |
    PHA                                     ;$01D9DB | save sprite Y low before movement
    JSR line_guided_physics_01D74D          ;$01D9DC | update sprite position
    PLA                                     ;$01D9DF | restore previous sprite Y low
    SEC                                     ;$01D9E0 |
    SBC.b SpriteYPosLow_D8,X                ;$01D9E1 | calculate previous Y minus current Y
    EOR.b #$FF                              ;$01D9E3 |\
    INC A                                   ;$01D9E5 |/ negate Y displacement
    STA.w RopeYDelta_185E                   ;$01D9E6 | store Y displacement for player movement
    PLA                                     ;$01D9E9 | restore previous sprite X low
    SEC                                     ;$01D9EA |
    SBC.b SpriteXPosLow_E4,X                ;$01D9EB | calculate previous X minus current X
    EOR.b #$FF                              ;$01D9ED |\
    INC A                                   ;$01D9EF |/ negate X displacement
    STA.w RopeXDelta_18B6                   ;$01D9F0 | store X displacement for player movement
    LDA.b PlayerBlocked_77                  ;$01D9F3 |
    AND.b #!Block_Sides_03                  ;$01D9F5 |
    BNE .return_01DA09                      ;$01D9F7 |\ return if player collided with a wall
    JSR check_player_spr_collision_01A80F   ;$01D9F9 ||
    BCS .contact_01DA0A                     ;$01D9FC || branch if there is contact
.ignore_contact_01D9FE                      ;        ||
    LDA.w Sprite_163E,X                     ;$01D9FE ||
    BEQ .return_01DA09                      ;$01DA01 ||\ return if there is no contact with player
    STZ.w Sprite_163E,X                     ;$01DA03 ||/ otherwise reset contact flag
    STZ.w PlayerClimbFlag_18BE              ;$01DA06 |/   and clibing flag
.return_01DA09
    RTS                                     ;$01DA09 |

.contact_01DA0A
    LDA.w SpriteStatus_14C8,X               ;$01DA0A | detect if sprite erased itself during its normal execution (eg. by falling offscreen)
    BEQ ..release_rope_01DA37               ;$01DA0D |\ skip if sprite is erased
    LDA.w CarryingFlag_1470                 ;$01DA0F ||
    ORA.w RidingYoshi_187A                  ;$01DA12 ||\ branch if carrying something
    BNE .ignore_contact_01D9FE              ;$01DA15 ||/  or riding Yoshi
    LDA.b #$03                              ;$01DA17 ||
    STA.w Sprite_163E,X                     ;$01DA19 || set contact with player flag
    LDA.w SpritePlayerContact_154C,X        ;$01DA1C || get timer to prevent climbing after jumping off
    BNE ..return_01DA8F                     ;$01DA1F || return if timer is on
    LDA.w PlayerClimbFlag_18BE              ;$01DA21 ||
    BNE +                                   ;$01DA24 ||\ skip if player is already climbing
    LDA.b byetudlrHold_15                   ;$01DA26 |||
    AND.b #!HeldUp_08                       ;$01DA28 |||
    BEQ ..return_01DA8F                     ;$01DA2A ||| return if not holding Up
    STA.w PlayerClimbFlag_18BE              ;$01DA2C ||/ otherwise, start climbing
+   BIT.b byetudlrPress_16                  ;$01DA2F ||
    BPL ..skip_release_rope_01DA3F          ;$01DA31 ||\ branch if not pressed B this frame
    LDA.b #$B0                              ;$01DA33 ||/ set jumping Y speed
    STA.b PlayerYSpeed_7D                   ;$01DA35 |/
..release_rope_01DA37                       ;        |
    STZ.w PlayerClimbFlag_18BE              ;$01DA37 | stop climbing
    LDA.b #$10                              ;$01DA3A |
    STA.w SpritePlayerContact_154C,X        ;$01DA3C | set timer to prevent climbing after jumping off
..skip_release_rope_01DA3F
    LDY.b #$00                              ;$01DA3F |
    LDA.w RopeYDelta_185E                   ;$01DA41 |
    BPL +                                   ;$01DA44 |\ skip if vertical displacement is nonnegative
    DEY                                     ;$01DA46 |/ decrement Y to account for negative displacement
+   CLC                                     ;$01DA47 |
    ADC.b PlayerYPos_96                     ;$01DA48 | add vertical displacement to player Y position
    STA.b PlayerYPos_96                     ;$01DA4A | store updated player Y low byte
    TYA                                     ;$01DA4C |\
    ADC.b PlayerYPos_96+1                   ;$01DA4D || add high-byte adjustment to player Y
    STA.b PlayerYPos_96+1                   ;$01DA4F |/
    LDA.b SpriteYPosLow_D8,X                ;$01DA51 |\
    STA $00                                 ;$01DA53 || $00-$01: Sprite Y position (16-bit)
    LDA.w SpriteYPosHigh_14D4,X             ;$01DA55 ||
    STA $01                                 ;$01DA58 |/
    REP #$20                                ;$01DA5A | A->16
    LDA.b PlayerYPos_96                     ;$01DA5C |\
    SEC                                     ;$01DA5E || calculate player Y minus sprite Y
    SBC $00                                 ;$01DA5F |/
    CMP.w #$0000                            ;$01DA61 |
    BPL +                                   ;$01DA64 |\ skip if player Y >= sprite Y
    INC.b PlayerYPos_96                     ;$01DA66 |/ push player down 1 pixel if above the rope
+   SEP #$20                                ;$01DA68 | A->8
    LDA.w RopeXDelta_18B6                   ;$01DA6A |
    JSR scroll_player_X_pos_01DA90          ;$01DA6D | move player horizontally with the rope
    LDA.b SpriteXPosLow_E4,X                ;$01DA70 |\
    SEC                                     ;$01DA72 ||
    SBC.b #$08                              ;$01DA73 || calculate target X position (sprite X - 8)
    CMP.b PlayerXPos_94                     ;$01DA75 |/
    BEQ ..reset_flags_01DA84                ;$01DA77 |\ skip X readjustment if player X matches target
    BPL ..set_positive_x_correction_01DA7F  ;$01DA79 ||
    LDA.b #$FF                              ;$01DA7B || set X correction to -1
    BRA ..readjust_player_X_pos_01DA81      ;$01DA7D |/

..set_positive_x_correction_01DA7F
    LDA.b #$01                              ;$01DA7F | set X correction to +1
..readjust_player_X_pos_01DA81
    JSR scroll_player_X_pos_01DA90          ;$01DA81 | apply 1-pixel X correction
..reset_flags_01DA84
    LDA.w LineSprStationary_1626,X          ;$01DA84 |
    BEQ ..return_01DA8F                     ;$01DA87 |\ return if stationary
    STZ.w LineSprStationary_1626,X          ;$01DA89 || make rope stationary
    STZ.w LineSprLatchTimer_1540,X          ;$01DA8C |/ reset latch cooldown
..return_01DA8F:
    RTS                                     ;$01DA8F |

; Inputs: A = signed 8-bit X displacement
scroll_player_X_pos_01DA90:
    LDY.b #$00                              ;$01DA90 |
    CMP.b #$00                              ;$01DA92 |
    BPL +                                   ;$01DA94 |\ skip if X displacement is nonnegative
    DEY                                     ;$01DA96 |/
+   CLC                                     ;$01DA97 |
    ADC.b PlayerXPos_94                     ;$01DA98 |
    STA.b PlayerXPos_94                     ;$01DA9A |
    TYA                                     ;$01DA9C |
    ADC.b PlayerXPos_94+1                   ;$01DA9D |
    STA.b PlayerXPos_94+1                   ;$01DA9F |
    RTS                                     ;$01DAA1 |

line_guided_platforms_01DAA2:
    LDY.b #$18                              ;$01DAA2 |
    LDA.w SpriteAnimation_1602,X            ;$01DAA4 |
    BEQ +                                   ;$01DAA7 |\
    LDY.b #$28                              ;$01DAA9 |/
+   STY $00                                 ;$01DAAB |
    LDA.b SpriteXPosLow_E4,X                ;$01DAAD |
    PHA                                     ;$01DAAF |
    SEC                                     ;$01DAB0 |
    SBC $00                                 ;$01DAB1 |
    STA.b SpriteXPosLow_E4,X                ;$01DAB3 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01DAB5 |
    PHA                                     ;$01DAB8 |
    SBC.b #$00                              ;$01DAB9 |
    STA.w SpriteXPosHigh_14E0,X             ;$01DABB |
    LDA.b SpriteYPosLow_D8,X                ;$01DABE |
    PHA                                     ;$01DAC0 |
    SEC                                     ;$01DAC1 |
    SBC.b #$08                              ;$01DAC2 |
    STA.b SpriteYPosLow_D8,X                ;$01DAC4 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01DAC6 |
    PHA                                     ;$01DAC9 |
    SBC.b #$00                              ;$01DACA |
    STA.w SpriteYPosHigh_14D4,X             ;$01DACC |
    JSR CODE_01B2DF                         ;$01DACF |
    PLA                                     ;$01DAD2 |
    STA.w SpriteYPosHigh_14D4,X             ;$01DAD3 |
    PLA                                     ;$01DAD6 |
    STA.b SpriteYPosLow_D8,X                ;$01DAD7 |
    PLA                                     ;$01DAD9 |
    STA.w SpriteXPosHigh_14E0,X             ;$01DADA |
    PLA                                     ;$01DADD |
    STA.b SpriteXPosLow_E4,X                ;$01DADE |
    LDA.b SpriteXPosLow_E4,X                ;$01DAE0 |
    PHA                                     ;$01DAE2 |
    JSR line_guided_physics_01D74D          ;$01DAE3 |
    PLA                                     ;$01DAE6 |
    SEC                                     ;$01DAE7 |
    SBC.b SpriteXPosLow_E4,X                ;$01DAE8 |
    LDY.w LineSprCoordsPtrHigh_1528,X       ;$01DAEA |
    PHY                                     ;$01DAED |
    EOR.b #$FF                              ;$01DAEE |
    INC A                                   ;$01DAF0 |
    STA.w LineSprCoordsPtrHigh_1528,X       ;$01DAF1 |
    LDY.b #$18                              ;$01DAF4 |
    LDA.w SpriteAnimation_1602,X            ;$01DAF6 |
    BEQ +                                   ;$01DAF9 |\
    LDY.b #$28                              ;$01DAFB |/
+   STY $00                                 ;$01DAFD |
    LDA.b SpriteXPosLow_E4,X                ;$01DAFF |
    PHA                                     ;$01DB01 |
    SEC                                     ;$01DB02 |
    SBC $00                                 ;$01DB03 |
    STA.b SpriteXPosLow_E4,X                ;$01DB05 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01DB07 |
    PHA                                     ;$01DB0A |
    SBC.b #$00                              ;$01DB0B |
    STA.w SpriteXPosHigh_14E0,X             ;$01DB0D |
    LDA.b SpriteYPosLow_D8,X                ;$01DB10 |
    PHA                                     ;$01DB12 |
    SEC                                     ;$01DB13 |
    SBC.b #$08                              ;$01DB14 |
    STA.b SpriteYPosLow_D8,X                ;$01DB16 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01DB18 |
    PHA                                     ;$01DB1B |
    SBC.b #$00                              ;$01DB1C |
    STA.w SpriteYPosHigh_14D4,X             ;$01DB1E |
    JSR player_solid_spr_interact_01B457    ;$01DB21 |
    BCC +                                   ;$01DB24 |\ skip latch reset if player is not standing on platform
    LDA.w LineSprStationary_1626,X          ;$01DB26 ||
    BEQ +                                   ;$01DB29 || skip reset if stationary flag is clear
    STZ.w LineSprStationary_1626,X          ;$01DB2B || reset stationary flag
    STZ.w LineSprLatchTimer_1540,X          ;$01DB2E |/ reset latch cooldown
+   PLA                                     ;$01DB31 |
    STA.w SpriteYPosHigh_14D4,X             ;$01DB32 |
    PLA                                     ;$01DB35 |
    STA.b SpriteYPosLow_D8,X                ;$01DB36 |
    PLA                                     ;$01DB38 |
    STA.w SpriteXPosHigh_14E0,X             ;$01DB39 |
    PLA                                     ;$01DB3C |
    STA.b SpriteXPosLow_E4,X                ;$01DB3D |
    PLA                                     ;$01DB3F |
    STA.w LineSprCoordsPtrHigh_1528,X       ;$01DB40 |
    RTS                                     ;$01DB43 |

line_guided_falling_phase_01DB44:
    LDA.b SpriteLock_9D                     ;$01DB44 |
    BNE +                                   ;$01DB46 |\ return if sprites locked
    JSR update_sprite_pos_019032            ;$01DB48 ||
    LDA.w LineSprLatchTimer_1540,X          ;$01DB4B ||
    BNE +                                   ;$01DB4E || return if has latch cooldown
    LDA.b SpriteYSpeed_AA,X                 ;$01DB50 ||
    CMP.b #$20                              ;$01DB52 ||
    BMI +                                   ;$01DB54 || return if -96 <= Y speed < 32
    JSR line_guided_end_tile_phase_01D7F4   ;$01DB56 |/ otherwise, act like phase 0
+   RTS                                     ;$01DB59 |

DATA_01DB5A:
    db $18,$E8

main_grinder_01DB5C:
    JSR CODE_01DBA2                         ;$01DB5C |
    LDA.w SpriteStatus_14C8,X               ;$01DB5F |
    CMP.b #!StatusNormal_08                 ;$01DB62 |
    BNE .return_01DB95                      ;$01DB64 |\ return if not on normal status
    LDA.b SpriteLock_9D                     ;$01DB66 ||  or sprites are locked
    BNE .return_01DB95                      ;$01DB68 |/
    LDA.b Frame_13                          ;$01DB6A |
    AND.b #$03                              ;$01DB6C |
    BNE +                                   ;$01DB6E |\ skip if frame not multiple of 4
    LDA.b #!SFXGrinder_04                   ;$01DB70 || play Grinder SFX
    STA.w SPCIO1_1DFA                       ;$01DB72 |/
+   JSR handle_sprite_offscreen_01AC31      ;$01DB75 |
    JSR mario_sprite_interact_01A7E4        ;$01DB78 |
    LDY.w SpriteDir_157C,X                  ;$01DB7B |
    LDA.w DATA_01DB5A,Y                     ;$01DB7E |
    STA.b SpriteXSpeed_B6,X                 ;$01DB81 |
    JSR update_sprite_pos_019032            ;$01DB83 |
    JSR is_on_ground_01800E                 ;$01DB86 |
    BEQ +                                   ;$01DB89 |\ skip if airborne
    STZ.b SpriteYSpeed_AA,X                 ;$01DB8B |/
+   JSR is_touching_obj_side_018008         ;$01DB8D |
    BEQ .return_01DB95                      ;$01DB90 |\ return if not touching the sides of a wall
    JSR flip_sprite_dir_019098              ;$01DB92 |/ otherwise change direction
.return_01DB95
    RTS                                     ;$01DB95 |

DATA_01DB96:
    db $F8,$08,$F8,$08

DATA_01DB9A:
    db $00,$00,$10,$10

DATA_01DB9E:
    db $03,$43,$83,$C3

CODE_01DBA2:
    JSR get_draw_info_bnk1_01A365           ;$01DBA2 |
    PHX                                     ;$01DBA5 |
    LDX.b #$03                              ;$01DBA6 | X: loop counter
-   LDA $00                                 ;$01DBA8 |\
    CLC                                     ;$01DBAA ||
    ADC.w DATA_01DB96,X                     ;$01DBAB ||
    STA.w $0300,Y                           ;$01DBAE ||
    LDA $01                                 ;$01DBB1 ||
    CLC                                     ;$01DBB3 ||
    ADC.w DATA_01DB9A,X                     ;$01DBB4 ||
    STA.w $0301,Y                           ;$01DBB7 ||
    LDA.b Frame_14                          ;$01DBBA ||
    AND.b #$02                              ;$01DBBC ||
    ORA.b #$6C                              ;$01DBBE ||
    STA.w $0302,Y                           ;$01DBC0 ||
    LDA.w DATA_01DB9E,X                     ;$01DBC3 ||
    STA.w $0303,Y                           ;$01DBC6 ||
    INY                                     ;$01DBC9 ||
    INY                                     ;$01DBCA ||
    INY                                     ;$01DBCB ||
    INY                                     ;$01DBCC ||
    DEX                                     ;$01DBCD ||
    BPL -                                   ;$01DBCE |/
CODE_01DBD0:
    LDA.b #$03                              ;$01DBD0 |
    BRA CODE_01DC03                         ;$01DBD2 |

draw_line_guided_fuzzy_01DBD4:
    JSR draw_16x16_sprite_019F0D            ;$01DBD4 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01DBD7 |
    LDA.w $0300,Y                           ;$01DBDA |
    SEC                                     ;$01DBDD |
    SBC.b #$08                              ;$01DBDE |
    STA.w $0300,Y                           ;$01DBE0 |
    LDA.w $0301,Y                           ;$01DBE3 |
    SEC                                     ;$01DBE6 |
    SBC.b #$08                              ;$01DBE7 |
    STA.w $0301,Y                           ;$01DBE9 |
    PHX                                     ;$01DBEC |
    LDA.b Frame_14                          ;$01DBED |
    LSR                                     ;$01DBEF |
    LSR                                     ;$01DBF0 |
    AND.b #$01                              ;$01DBF1 |
    TAX                                     ;$01DBF3 |
    LDA.b #$C8                              ;$01DBF4 |
    STA.w $0302,Y                           ;$01DBF6 |
    LDA.w DATA_01DC09,X                     ;$01DBF9 |
    ORA.b SpriteYXPPCCCT_64                 ;$01DBFC |
    STA.w $0303,Y                           ;$01DBFE |
    LDA.b #$00                              ;$01DC01 |
CODE_01DC03:
    PLX
finish_OAM_write_01DC04:
    LDY.b #$02                              ;$01DC04 |
    JMP finish_OAM_write_01B7BB             ;$01DC06 |

DATA_01DC09:
    db $05,$45

draw_line_guided_grinder_01DC0B:
    JSR get_draw_info_bnk1_01A365           ;$01DC0B |
    PHX                                     ;$01DC0E |
    LDX.b #$03                              ;$01DC0F | X: loop counter
-   LDA $00                                 ;$01DC11 |\
    CLC                                     ;$01DC13 ||
    ADC.w DATA_01DC3B,X                     ;$01DC14 ||
    STA.w $0300,Y                           ;$01DC17 ||
    LDA $01                                 ;$01DC1A ||
    CLC                                     ;$01DC1C ||
    ADC.w DATA_01DC3F,X                     ;$01DC1D ||
    STA.w $0301,Y                           ;$01DC20 ||
    LDA.b Frame_14                          ;$01DC23 ||
    AND.b #$02                              ;$01DC25 ||
    ORA.b #$6C                              ;$01DC27 ||
    STA.w $0302,Y                           ;$01DC29 ||
    LDA.w DATA_01DC43,X                     ;$01DC2C ||
    STA.w $0303,Y                           ;$01DC2F ||
    INY                                     ;$01DC32 ||
    INY                                     ;$01DC33 ||
    INY                                     ;$01DC34 ||
    INY                                     ;$01DC35 ||
    DEX                                     ;$01DC36 ||
    BPL -                                   ;$01DC37 |/
    BRA CODE_01DBD0                         ;$01DC39 |

DATA_01DC3B:
    db $F0,$00,$F0,$00

DATA_01DC3F:
    db $F0,$F0,$00,$00

DATA_01DC43:
    db $33,$73,$B3,$F3

rope_motor_tiles_01DC47:
    db $C0,$C2,$E0,$C2

line_guide_rope_tiles_01DC4B:
    db $C0,$CE,$CE,$CE,$CE,$CE,$CE,$CE
    db $CE

draw_rope_mechanism_01DC54:
    JSR get_draw_info_bnk1_01A365           ;$01DC54 | set offscreen tables
    LDA $00                                 ;$01DC57 | get sprite X position relative to Layer 1
    SEC                                     ;$01DC59 |
    SBC.b #$08                              ;$01DC5A |
    STA $00                                 ;$01DC5C | $00: sprite X position relative to Layer 1 minus 8
    LDA $01                                 ;$01DC5E | get sprite Y position relative to Layer 1
    SEC                                     ;$01DC60 |
    SBC.b #$08                              ;$01DC61 |
    STA $01                                 ;$01DC63 | $01: sprite Y position relative to Layer 1 minus 8
    TXA                                     ;$01DC65 |
    ASL                                     ;$01DC66 |
    ASL                                     ;$01DC67 |
    EOR.b Frame_14                          ;$01DC68 |
    LSR                                     ;$01DC6A |
    LSR                                     ;$01DC6B |
    LSR                                     ;$01DC6C |
    AND.b #$03                              ;$01DC6D |
    STA $02                                 ;$01DC6F | $02: rope motor tile index
    LDA.b #$05                              ;$01DC71 |
    CPX.b #$06                              ;$01DC73 |
    BCC +                                   ;$01DC75 |\
    LDY.w SpriteMemorySetting_1692          ;$01DC77 ||
    BEQ +                                   ;$01DC7A ||
    LDA.b #$09                              ;$01DC7C |/
+   STA $03                                 ;$01DC7E | $03: number of rope tiles to draw
    LDY.w SpriteOAMIndex_15EA,X             ;$01DC80 |
    LDX.b #$00                              ;$01DC83 | X: loop counter
-   LDA $00                                 ;$01DC85 |\
    STA.w $0300,Y                           ;$01DC87 ||
    LDA $01                                 ;$01DC8A ||
    STA.w $0301,Y                           ;$01DC8C ||
    CLC                                     ;$01DC8F ||
    ADC.b #$10                              ;$01DC90 ||
    STA $01                                 ;$01DC92 ||
    LDA.w line_guide_rope_tiles_01DC4B,X    ;$01DC94 ||
    CPX.b #$00                              ;$01DC97 ||
    BNE +                                   ;$01DC99 ||\
    PHX                                     ;$01DC9B |||
    LDX $02                                 ;$01DC9C |||
    LDA.w rope_motor_tiles_01DC47,X         ;$01DC9E |||
    PLX                                     ;$01DCA1 ||/
+   STA.w $0302,Y                           ;$01DCA2 ||
    LDA.b #$37                              ;$01DCA5 ||
    CPX.b #$01                              ;$01DCA7 ||
    BCC +                                   ;$01DCA9 ||\
    LDA.b #$31                              ;$01DCAB ||/
+   STA.w $0303,Y                           ;$01DCAD ||
    INY                                     ;$01DCB0 ||
    INY                                     ;$01DCB1 ||
    INY                                     ;$01DCB2 ||
    INY                                     ;$01DCB3 ||
    INX                                     ;$01DCB4 ||
    CPX $03                                 ;$01DCB5 ||
    BNE -                                   ;$01DCB7 |/
    LDA.b #$DE                              ;$01DCB9 |
    STA.w $02FE,Y                           ;$01DCBB |
    LDX.w CurrentSprite_15E9                ;$01DCBE |
    LDA.b #$04                              ;$01DCC1 |
    CPX.b #$06                              ;$01DCC3 |
    BCC +                                   ;$01DCC5 |\ skip if sprite slot < 6
    LDY.w SpriteMemorySetting_1692          ;$01DCC7 || or if sprite memory settings is zero
    BEQ +                                   ;$01DCCA ||
    LDA.b #$08                              ;$01DCCC |/
+   JMP finish_OAM_write_01DC04             ;$01DCCE |

; Number of frames (and offsets) each lineguide takes to move across
; Used as the "right index" for the movement
; TODO: what is right and left index
line_guide_frame_count_01DCD1:
    db $15,$15,$15,$15,$0C,$10,$10,$10
    db $10,$0C,$0C,$10,$10,$10,$10,$0C
    db $15,$15,$10,$10,$10,$10,$10,$10
    db $10,$10,$10,$10,$10,$10,$15,$15

; Used to determine how to direct an incoming line-guided sprite on a line guide
; #$00 = Horizontal; moves left if in X range of 0A-0F (right) of the rope
; #$01 = Vertical; moves left if in Y range 01-05 (bottom) of the rope
; #$02 = Vertical; moves left if in Y range 0A-0F (top) of the rope
line_guide_directions_01DCF1:
    db $00,$00,$00,$00,$00,$00,$01,$02
    db $00,$00,$00,$00,$02,$01,$00,$00
    db $00,$00,$01,$02,$01,$02,$00,$00
    db $00,$00,$02,$02,$00,$00,$00,$00

; Y speeds to give a line-guided sprite when falling off the end.
; First x20: R/D, second: U/L
line_guided_Y_speed_fall_01DD11:
    db $00,$10,$00,$F0,$F4,$FC,$F0,$10
    db $04,$0C,$0C,$00,$10,$F0,$FC,$F4
    db $F0,$10,$F0,$10,$F0,$10,$F8,$F8
    db $08,$08,$10,$10,$00,$00,$F0,$10
    db $10,$00,$F0,$F0,$0C,$04,$10,$F0
    db $00,$F4,$F4,$FC,$F0,$10,$00,$0C
    db $10,$F0,$10,$00,$10,$F0,$08,$08
    db $F8,$F8,$F0,$F0,$00,$00,$10,$F0

; X speeds to give a line-guided sprite when falling off the end.
; First x20: R/D, second: U/L
line_guided_X_speed_fall_01DD51:
    db $10,$00,$10,$00,$0C,$10,$04,$00
    db $10,$0C,$0C,$10,$04,$00,$10,$0C
    db $10,$10,$08,$08,$08,$08,$10,$10
    db $10,$10,$00,$00,$10,$10,$10,$10
    db $00,$F0,$00,$F0,$F4,$F0,$00,$FC
    db $F0,$F4,$F4,$F0,$00,$FC,$F0,$F4
    db $F0,$F0,$F8,$F8,$F8,$F8,$F0,$F0
    db $F0,$F0,$00,$00,$F0,$F0,$F0

bonus_sprite_low_y_01DD90:
    db $F0

DATA_01DD91:
    db $50,$78,$A0,$A0,$A0,$78,$50,$50
bonus_sprite_low_x_01DD99:
    db $78

DATA_01DD9A:
    db $F0,$F0,$F0,$18,$40,$40,$40,$18
bonus_sprite_dir_01DDA2:
    db $18,$03,$00,$00,$01,$01,$02,$02
    db $03,$FF

init_bonus_game_01DDAC:
    LDA.w DisableBonusSprite_1B94           ;$01DDAC |
    BEQ .allow_sprite_01DDB5                ;$01DDAF |\ branch if no Bonus Sprite was loaded
    STZ.w SpriteStatus_14C8,X               ;$01DDB1 || otherwise, just erase it
    RTS                                     ;$01DDB4 |/

.allow_sprite_01DDB5
    LDX.b #$09                              ;$01DDB7 | X: current slot
-   LDA.b #!StatusNormal_08                 ;$01DDB7 |\
    STA.w SpriteStatus_14C8,X               ;$01DDB9 || create Bonus Game sprites for slots 9 to 0
    LDA.b #!BonusGame_82                    ;$01DDBC ||
    STA.w SpriteNumber_9E,X                 ;$01DDBE ||
    LDA.w bonus_sprite_low_y_01DD90,X       ;$01DDC1 ||
    STA.b SpriteXPosLow_E4,X                ;$01DDC4 ||
    LDA.b #$00                              ;$01DDC6 ||
    STA.w SpriteXPosHigh_14E0,X             ;$01DDC8 ||
    LDA.w bonus_sprite_low_x_01DD99,X       ;$01DDCB ||
    STA.b SpriteYPosLow_D8,X                ;$01DDCE ||
    ASL                                     ;$01DDD0 ||
    LDA.b #$00                              ;$01DDD1 ||
    BCS +                                   ;$01DDD3 ||\
    INC A                                   ;$01DDD5 ||/
+   STA.w SpriteYPosHigh_14D4,X             ;$01DDD6 ||
    JSL init_sprite_tables_07F7D2           ;$01DDD9 ||
    LDA.w bonus_sprite_dir_01DDA2,X         ;$01DDDD ||
    STA.w SpriteDir_157C,X                  ;$01DDE0 ||
    TXA                                     ;$01DDE3 ||
    CLC                                     ;$01DDE4 ||
    ADC.b Frame_13                          ;$01DDE5 ||
    AND.b #$07                              ;$01DDE7 ||
    STA.w SpriteAnimationTimer_1570,X       ;$01DDE9 ||
    DEX                                     ;$01DDEC ||
    BNE -                                   ;$01DDED |/
    STZ.w BonusGameComplete_188F            ;$01DDEF |
    STZ.w BonusGame1UpCount_1890            ;$01DDF2 |
    JSL get_RNG_01ACF7                      ;$01DDF5 |
    EOR.b Frame_13                          ;$01DDF9 |
    ADC.b Frame_14                          ;$01DDFB |
    AND.b #$07                              ;$01DDFD |
    TAY                                     ;$01DDFF |
    LDA.w DATA_01DE21,Y                     ;$01DE00 |
    STA.w SpriteAnimationTimer_1570+9       ;$01DE03 | NOTE: hardcoded slot 9
    LDA.b #$01                              ;$01DE06 |
    STA.b SpritePhase_C2+9                  ;$01DE08 | NOTE: hardcoded slot 9
    INC.w DisableBonusSprite_1B94           ;$01DE0A | set flag to prevent running this routine again
    LDX.w CurrentSprite_15E9                ;$01DE0D |
    RTS                                     ;$01DE10 |

DATA_01DE11:
    db $10,$00,$F0,$00

DATA_01DE15:
    db $00,$10,$00,$F0

DATA_01DE19:
    db $A0,$A0,$50,$50

DATA_01DE1D:
    db $F0,$40,$40,$F0

DATA_01DE21:
    db $01,$01,$01,$04,$04,$04,$07,$07
    db $07

main_bonus_game_01DE2A:
    STZ.w SpriteOffscreenX_15A0,X           ;$01DE2A |
    CPX.b #$01                              ;$01DE2D |
    BNE CODE_01DE34                         ;$01DE2F |
    JSR CODE_01E26A                         ;$01DE31 |
CODE_01DE34:
    JSR CODE_01DF19                         ;$01DE34 |
    LDA.b SpriteLock_9D                     ;$01DE37 |
    BNE return_01DE40                       ;$01DE39 |
    LDA.w BonusGameComplete_188F            ;$01DE3B |
    BEQ CODE_01DE41                         ;$01DE3E |
return_01DE40:
    RTS                                     ;$01DE40 |

CODE_01DE41:
    LDA.b SpritePhase_C2,X                  ;$01DE41 |
    BNE CODE_01DE8C                         ;$01DE43 |
    LDA.b Frame_14                          ;$01DE45 |
    AND.b #$03                              ;$01DE47 |
    BNE CODE_01DE58                         ;$01DE49 |
    INC.w SpriteAnimationTimer_1570,X       ;$01DE4B |
    LDA.w SpriteAnimationTimer_1570,X       ;$01DE4E |
    CMP.b #$09                              ;$01DE51 |
    BNE CODE_01DE58                         ;$01DE53 |
    STZ.w SpriteAnimationTimer_1570,X       ;$01DE55 |
CODE_01DE58:
    JSR mario_sprite_interact_01A7E4        ;$01DE58 |
    BCC CODE_01DE8C                         ;$01DE5B |
    LDA.b PlayerYSpeed_7D                   ;$01DE5D |
    BPL CODE_01DE8C                         ;$01DE5F |
    LDA.b #$F4                              ;$01DE61 |
    LDY.b Powerup_19                        ;$01DE63 |
    BEQ CODE_01DE69                         ;$01DE65 |
    LDA.b #$00                              ;$01DE67 |
CODE_01DE69:
    CLC                                     ;$01DE69 |
    ADC.b SpriteYPosLow_D8,X                ;$01DE6A |
    SEC                                     ;$01DE6C |
    SBC.b Layer1YPos_1C                     ;$01DE6D |
    CMP.b PlayerYPosScrRel_80               ;$01DE6F |
    BCS CODE_01DE8C                         ;$01DE71 |
    LDA.b #$10                              ;$01DE73 |
    STA.b PlayerYSpeed_7D                   ;$01DE75 |
    LDA.b #!SFXOnOffSwitch_0B               ;$01DE77 |
    STA.w SPCIO0_1DF9                       ;$01DE79 |
    INC.b SpritePhase_C2,X                  ;$01DE7C |
    LDY.w SpriteAnimationTimer_1570,X       ;$01DE7E |
    LDA.w DATA_01DE21,Y                     ;$01DE81 |
    STA.w SpriteAnimationTimer_1570,X       ;$01DE84 |
    LDA.b #$10                              ;$01DE87 |
    STA.w SpriteStun_1540,X                 ;$01DE89 |
CODE_01DE8C:
    LDY.w SpriteDir_157C,X                  ;$01DE8C |
    BMI return_01DEAF                       ;$01DE8F |
    LDA.b SpriteXPosLow_E4,X                ;$01DE91 |
    CMP.w DATA_01DE19,Y                     ;$01DE93 |
    BNE CODE_01DE9F                         ;$01DE96 |
    LDA.b SpriteYPosLow_D8,X                ;$01DE98 |
    CMP.w DATA_01DE1D,Y                     ;$01DE9A |
    BEQ CODE_01DEB0                         ;$01DE9D |
CODE_01DE9F:
    LDA.w DATA_01DE11,Y                     ;$01DE9F |
    STA.b SpriteXSpeed_B6,X                 ;$01DEA2 |
    LDA.w DATA_01DE15,Y                     ;$01DEA4 |
    STA.b SpriteYSpeed_AA,X                 ;$01DEA7 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01DEA9 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01DEAC |
return_01DEAF:
    RTS                                     ;$01DEAF |

CODE_01DEB0:
    LDY.b #$09                              ;$01DEB0 |
CODE_01DEB2:
    LDA.w SpritePhase_C2,Y                  ;$01DEB2 |
    BEQ CODE_01DED7                         ;$01DEB5 |
    LDA.w SpriteYPosLow_D8,Y                ;$01DEB7 |
    CLC                                     ;$01DEBA |
    ADC.b #$04                              ;$01DEBB |
    AND.b #$F8                              ;$01DEBD |
    STA.w SpriteYPosLow_D8,Y                ;$01DEBF |
    LDA.w SpriteXPosLow_E4,Y                ;$01DEC2 |
    CLC                                     ;$01DEC5 |
    ADC.b #$04                              ;$01DEC6 |
    AND.b #$F8                              ;$01DEC8 |
    STA.w SpriteXPosLow_E4,Y                ;$01DECA |
    DEY                                     ;$01DECD |
    BNE CODE_01DEB2                         ;$01DECE |
    INC.w BonusGameComplete_188F            ;$01DED0 |
    JSR CODE_01DFD9                         ;$01DED3 |
    RTS                                     ;$01DED6 |

CODE_01DED7:
    LDA.w SpriteDir_157C,X                  ;$01DED7 |
    INC A                                   ;$01DEDA |
    AND.b #$03                              ;$01DEDB |
    TAY                                     ;$01DEDD |
    STA.w SpriteDir_157C,X                  ;$01DEDE |
    BRA CODE_01DE9F                         ;$01DEE1 |

DATA_01DEE3:
    db $58

DATA_01DEE4:
    db $59

DATA_01DEE5:
    db $83

DATA_01DEE6:
    db $83,$48,$49,$58,$59,$83,$83,$48
    db $49,$34,$35,$83,$83,$24,$25,$34
    db $35,$83,$83,$24,$25,$36,$37,$83
    db $83,$26,$27,$36,$37,$83,$83,$26
    db $27

DATA_01DF07:
    db $04,$04,$04,$08,$08,$08,$0A,$0A
    db $0A

DATA_01DF10:
    db $00,$03,$05,$07,$08,$08,$07,$05
    db $03

CODE_01DF19:
    LDA.w SpriteStun_1540,X                 ;$01DF19 |
    LSR                                     ;$01DF1C |
    TAY                                     ;$01DF1D |
    LDA.w DATA_01DF10,Y                     ;$01DF1E |
    STA $00                                 ;$01DF21 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01DF23 |
    LDA.b SpriteXPosLow_E4,X                ;$01DF26 |
    SEC                                     ;$01DF28 |
    SBC.b Layer1XPos_1A                     ;$01DF29 |
    STA.w $0310,Y                           ;$01DF2B |
    STA.w $0300,Y                           ;$01DF2E |
    STA.w $0308,Y                           ;$01DF31 |
    CLC                                     ;$01DF34 |
    ADC.b #$08                              ;$01DF35 |
    STA.w $0304,Y                           ;$01DF37 |
    STA.w $030C,Y                           ;$01DF3A |
    LDA.w SpritePlayerContact_154C,X        ;$01DF3D |
    CLC                                     ;$01DF40 |
    BEQ CODE_01DF4E                         ;$01DF41 |
    LSR                                     ;$01DF43 |
    LSR                                     ;$01DF44 |
    LSR                                     ;$01DF45 |
    LSR                                     ;$01DF46 |
    BRA CODE_01DF4D                         ;$01DF47 |

    CLC                                     ;$01DF49 |
    ADC.w CurrentSprite_15E9                ;$01DF4A |
CODE_01DF4D:
    LSR                                     ;$01DF4D |
CODE_01DF4E:
    PHP
    LDA.b SpriteYPosLow_D8,X                ;$01DF4F |
    SEC                                     ;$01DF51 |
    SBC $00                                 ;$01DF52 |
    SEC                                     ;$01DF54 |
    SBC.b Layer1YPos_1C                     ;$01DF55 |
    STA.w $0311,Y                           ;$01DF57 |
    PLP                                     ;$01DF5A |
    BCS CODE_01DF6C                         ;$01DF5B |
    STA.w $0301,Y                           ;$01DF5D |
    STA.w $0305,Y                           ;$01DF60 |
    CLC                                     ;$01DF63 |
    ADC.b #$08                              ;$01DF64 |
    STA.w $0309,Y                           ;$01DF66 |
    STA.w $030D,Y                           ;$01DF69 |
CODE_01DF6C:
    LDA.w SpriteAnimationTimer_1570,X       ;$01DF6C |
    PHX                                     ;$01DF6F |
    PHA                                     ;$01DF70 |
    ASL                                     ;$01DF71 |
    ASL                                     ;$01DF72 |
    TAX                                     ;$01DF73 |
    LDA.w DATA_01DEE3,X                     ;$01DF74 |
    STA.w $0302,Y                           ;$01DF77 |
    LDA.w DATA_01DEE4,X                     ;$01DF7A |
    STA.w $0306,Y                           ;$01DF7D |
    LDA.w DATA_01DEE5,X                     ;$01DF80 |
    STA.w $030A,Y                           ;$01DF83 |
    LDA.w DATA_01DEE6,X                     ;$01DF86 |
    STA.w $030E,Y                           ;$01DF89 |
    LDA.b #$E4                              ;$01DF8C |
    STA.w $0312,Y                           ;$01DF8E |
    PLX                                     ;$01DF91 |
    LDA.b SpriteYXPPCCCT_64                 ;$01DF92 |
    ORA.w DATA_01DF07,X                     ;$01DF94 |
    STA.w $0303,Y                           ;$01DF97 |
    STA.w $0307,Y                           ;$01DF9A |
    STA.w $030B,Y                           ;$01DF9D |
    STA.w $030F,Y                           ;$01DFA0 |
    ORA.b #$01                              ;$01DFA3 |
    STA.w $0313,Y                           ;$01DFA5 |
    PLX                                     ;$01DFA8 |
    TYA                                     ;$01DFA9 |
    LSR                                     ;$01DFAA |
    LSR                                     ;$01DFAB |
    TAY                                     ;$01DFAC |
    LDA.b #$00                              ;$01DFAD |
    STA.w OAMTileSize_0420+$40,Y            ;$01DFAF | $0460,Y
    STA.w OAMTileSize_0420+$41,Y            ;$01DFB2 | $0461,Y
    STA.w OAMTileSize_0420+$42,Y            ;$01DFB5 | $0462,Y
    STA.w OAMTileSize_0420+$43,Y            ;$01DFB8 | $0463,Y
    LDA.b #$02                              ;$01DFBB |
    STA.w OAMTileSize_0420+$44,Y            ;$01DFBD | $0464,Y
    RTS                                     ;$01DFC0 |

DATA_01DFC1:
    db $00,$01,$02,$02,$03,$04,$04,$05
    db $06,$06,$07,$00,$00,$08,$04,$02
    db $08,$06,$03,$08,$07,$01,$08,$05

CODE_01DFD9:
    LDA.b #$07                              ;$01DFD9 |
    STA $00                                 ;$01DFDB |
CODE_01DFDD:
    LDX.b #$02                              ;$01DFDD |
CODE_01DFDF:
    STX $01                                 ;$01DFDF |
    LDA $00                                 ;$01DFE1 |
    ASL                                     ;$01DFE3 |
    ADC $00                                 ;$01DFE4 |
    CLC                                     ;$01DFE6 |
    ADC $01                                 ;$01DFE7 |
    TAY                                     ;$01DFE9 |
    LDA.w DATA_01DFC1,Y                     ;$01DFEA |
    TAY                                     ;$01DFED |
    LDA.w DATA_01DD9A,Y                     ;$01DFEE |
    STA $02                                 ;$01DFF1 |
    LDA.w DATA_01DD91,Y                     ;$01DFF3 |
    STA $03                                 ;$01DFF6 |
    LDY.b #$09                              ;$01DFF8 |
CODE_01DFFA:
    LDA.w SpriteYPosLow_D8,Y                ;$01DFFA |
    CMP $02                                 ;$01DFFD |
    BNE CODE_01E008                         ;$01DFFF |
    LDA.w SpriteXPosLow_E4,Y                ;$01E001 |
    CMP $03                                 ;$01E004 |
    BEQ CODE_01E00D                         ;$01E006 |
CODE_01E008:
    DEY                                     ;$01E008 |
    CPY.b #$01                              ;$01E009 |
    BNE CODE_01DFFA                         ;$01E00B |
CODE_01E00D:
    LDA.w SpriteAnimationTimer_1570,Y       ;$01E00D |
    STA $04,X                               ;$01E010 |
    STY $07,X                               ;$01E012 |
    DEX                                     ;$01E014 |
    BPL CODE_01DFDF                         ;$01E015 |
    LDA $04                                 ;$01E017 |
    CMP $05                                 ;$01E019 |
    BNE CODE_01E035                         ;$01E01B |
    CMP $06                                 ;$01E01D |
    BNE CODE_01E035                         ;$01E01F |
    INC.w BonusGame1UpCount_1890            ;$01E021 |
    LDA.b #$70                              ;$01E024 |
    LDY $07                                 ;$01E026 |
    STA.w SpritePlayerContact_154C,Y        ;$01E028 |
    LDY $08                                 ;$01E02B |
    STA.w SpritePlayerContact_154C,Y        ;$01E02D |
    LDY $09                                 ;$01E030 |
    STA.w SpritePlayerContact_154C,Y        ;$01E032 |
CODE_01E035:
    DEC $00                                 ;$01E035 |
    BPL CODE_01DFDD                         ;$01E037 |
    LDX.w CurrentSprite_15E9                ;$01E039 |
    LDY.b #!SFXCorrect_29                   ;$01E03C |
    LDA.w BonusGame1UpCount_1890            ;$01E03E |
    STA.w BonusOneUpsRemain_1920            ;$01E041 |
    BNE +                                   ;$01E044 |\
    LDA.b #$58                              ;$01E046 ||
    STA.w BonusTimer_14AB                   ;$01E048 ||
    INY                                     ;$01E04B |/
+   STY.w SPCIO3_1DFC                       ;$01E04C |
    RTS                                     ;$01E04F |

init_podoboo_01E04F:
    LDA.b SpriteYPosLow_D8,X                ;$01E050 |
    STA.w Sprite_1528,X                     ;$01E052 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01E055 |
    STA.w Sprite_151C,X                     ;$01E058 |
-   LDA.b SpriteYPosLow_D8,X                ;$01E05B |\ Scan below the Podoboo for water/lava
    CLC                                     ;$01E05D || Loop never terminates if there is none, hence
    ADC.b #$10                              ;$01E05E || GLITCH: Spawning a Podoboo without sprite buoyancy enabled will hardlock the game
    STA.b SpriteYPosLow_D8,X                ;$01E060 ||
    LDA.w SpriteYPosHigh_14D4,X             ;$01E062 ||
    ADC.b #$00                              ;$01E065 ||
    STA.w SpriteYPosHigh_14D4,X             ;$01E067 ||
    JSR sprite_layers_interaction_019140    ;$01E06A ||
    LDA.w SpriteInLiquid_164A,X             ;$01E06D ||
    BEQ -                                   ;$01E070 |/
    JSR podoboo_calculate_jump_speed_01E0E2 ;$01E072 |
    LDA.b #$20                              ;$01E075 |
    STA.w SpriteStun_1540,X                 ;$01E077 |
    RTS                                     ;$01E07A |

podoboo_y_speeds_01E07B:
    db $F0,$DC,$D0,$C8,$C0,$B8,$B2,$AC
    db $A6,$A0,$9A,$96,$92,$8C,$88,$84
    db $80,$04,$08,$0C,$10,$14

; maximum falling speed for Podoboo and Bowser fire, indexed by SpritePhase_C2
y_speed_caps_01E091:
    db $70,$20

; runs the Podoboo and vertical fireball sprite behavior
main_podoboo_01E093:
    STZ.w SpriteOnTongue_15D0,X             ;$01E093 |
    LDA.w SpriteStun_1540,X                 ;$01E096 | timer for waiting to jump out of the lava
    BEQ .outside_lava_01E0A7                ;$01E099 |\ branch if timer zeroed
    STA.w SpriteOnTongue_15D0,X             ;$01E09B ||
    DEC A                                   ;$01E09E ||
    BNE +                                   ;$01E09F ||\ skip if timer is not 01
    LDA.b #!SFXPodoboo_27                   ;$01E0A1 ||| SFX for the podoboo leaping out of the lava
    STA.w SPCIO3_1DFC                       ;$01E0A3 ||/
+   RTS                                     ;$01E0A6 |/

.outside_lava_01E0A7
    LDA.b SpriteLock_9D                     ;$01E0A7 |
    BEQ .not_locked_01E0AE                  ;$01E0A9 |
    JMP handle_podoboo_bowser_fire_01E12D   ;$01E0AB |

.not_locked_01E0AE:
    JSR mario_sprite_interact_01A7E4        ;$01E0AE |
    JSR set_animation_frame_018E5F          ;$01E0B1 |
    JSR set_animation_frame_018E5F          ;$01E0B4 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01E0B7 |
    AND.b #$7F                              ;$01E0BA |
    LDY.b SpriteYSpeed_AA,X                 ;$01E0BC |
    BMI +                                   ;$01E0BE |\
    INC.w SpriteAnimation_1602,X            ;$01E0C0 ||
    INC.w SpriteAnimation_1602,X            ;$01E0C3 ||
    ORA.b #$80                              ;$01E0C6 |/
+   STA.w SpriteYXPPCCCT_15F6,X             ;$01E0C8 |
    JSR sprite_layers_interaction_019140    ;$01E0CB |
    LDA.w SpriteInLiquid_164A,X             ;$01E0CE |\
    BEQ update_podoboo_fire_motion_01E106   ;$01E0D1 || branch if sprite is not in liquid
    LDA.b SpriteYSpeed_AA,X                 ;$01E0D3 || or going upward
    BMI update_podoboo_fire_motion_01E106   ;$01E0D5 |/ or moving upward
    JSL get_RNG_01ACF7                      ;$01E0D7 | Podoboo fell into the lava:
    AND.b #$3F                              ;$01E0DB | use RNG to set the new timer to jump
    ADC.b #$60                              ;$01E0DD |
    STA.w SpriteStun_1540,X                 ;$01E0DF |
podoboo_calculate_jump_speed_01E0E2:
    LDA.b SpriteYPosLow_D8,X                ;$01E0E2 |
    SEC                                     ;$01E0E4 |
    SBC.w Sprite_1528,X                     ;$01E0E5 |
    STA $00                                 ;$01E0E8 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01E0EA |
    SBC.w Sprite_151C,X                     ;$01E0ED |
    LSR                                     ;$01E0F0 |
    ROR $00                                 ;$01E0F1 |
    LDA $00                                 ;$01E0F3 |
    LSR                                     ;$01E0F5 |
    LSR                                     ;$01E0F6 |
    LSR                                     ;$01E0F7 |
    TAY                                     ;$01E0F8 |
    LDA.w podoboo_y_speeds_01E07B,Y         ;$01E0F9 |
    BMI +                                   ;$01E0FC |\ skip if new Y speed is negative
    STA.w SpriteSprContact_1564,X           ;$01E0FE ||
    LDA.b #$80                              ;$01E101 |/
+   STA.b SpriteYSpeed_AA,X                 ;$01E103 |
    RTS                                     ;$01E105 |

update_podoboo_fire_motion_01E106:
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01E106 |
    LDA.b Frame_14                          ;$01E109 |
    AND.b #$07                              ;$01E10B |
    ORA.b SpritePhase_C2,X                  ;$01E10D |
    BNE +                                   ;$01E10F |\ skip if sprite is a Bowser fireball
    JSL try_create_minor_flame_0285DF       ;$01E111 |/ create minor Podoboo flame every 8 frames
+   LDA.w SpriteSprContact_1564,X           ;$01E115 |
    BNE .CODE_01E12A                        ;$01E118 | skip speed adjustment while the timer is active
    LDA.b SpriteYSpeed_AA,X                 ;$01E11A |
    BMI +                                   ;$01E11C |\ skip the downward speed cap check while moving upward
    LDY.b SpritePhase_C2,X                  ;$01E11E ||
    CMP.w y_speed_caps_01E091,Y             ;$01E120 || compare with this mode's maximum downward speed
    BCS .CODE_01E12A                        ;$01E123 |/ skip acceleration at or above the downward speed cap
+   CLC                                     ;$01E125 |
    ADC.b #$02                              ;$01E126 |
    STA.b SpriteYSpeed_AA,X                 ;$01E128 |
.CODE_01E12A:
    JSR handle_sprite_offscreen_01AC31      ;$01E12A |
; shared continuation for Podoboo and Bowser fire, including while sprites are locked
handle_podoboo_bowser_fire_01E12D:
    LDA.b SpritePhase_C2,X                  ;$01E12D |\
    BEQ .draw_podoboo_01E198                ;$01E12F |/ branch if sprite is a Podoboo
; Bowser Fire                               ;        |
    LDY.b SpriteLock_9D                     ;$01E131 |\
    BNE .draw_and_erase_offscreen_01E164    ;$01E133 |/ branch if sprites are frozen
    LDA.w SpriteBlocked_1588,X              ;$01E135 |
    AND.b #!Block_Bottom_04                 ;$01E138 |\
    BEQ .bowser_fire_in_air_01E151          ;$01E13A |/ branch if not on the ground
    STZ.b SpriteYSpeed_AA,X                 ;$01E13C |
    LDA.w SpriteLava_1558,X                 ;$01E13E |\ timer for making the Bowser fire disappear
    BEQ .set_timer_to_despawn_01E14A        ;$01E141 |/ branch if timer is zero
    CMP.b #$01                              ;$01E143 |
    BNE .draw_bowser_fire_01E14F            ;$01E145 |\ branch if timer > 1
    JMP spin_kill_sprite_019ACB             ;$01E147 |/ kill it if timer = 1

.set_timer_to_despawn_01E14A
    LDA.b #$80                              ;$01E14A |
    STA.w SpriteLava_1558,X                 ;$01E14C | set timer for making the Bowser fire disappear
.draw_bowser_fire_01E14F
    BRA .draw_and_erase_offscreen_01E164    ;$01E14F |

.bowser_fire_in_air_01E151
    TXA                                     ;$01E151 |
    ASL                                     ;$01E152 |
    ASL                                     ;$01E153 |
    CLC                                     ;$01E154 |
    ADC.b Frame_13                          ;$01E155 |
    LDY.b #$F0                              ;$01E157 |
    AND.b #$04                              ;$01E159 |
    BEQ +                                   ;$01E15B |\ keep the default negative X speed when bit 2 is clear
    LDY.b #$10                              ;$01E15D |/
+   STY.b SpriteXSpeed_B6,X                 ;$01E15F |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01E161 |
.draw_and_erase_offscreen_01E164
    LDA.b SpriteYPosLow_D8,X                ;$01E164 |
    CMP.b #$F0                              ;$01E166 |
    BCC +                                   ;$01E168 |\ kill off if it manages to fall offscreen
    STZ.w SpriteStatus_14C8,X               ;$01E16A |/
+   JSR draw_16x16_sprite_019F0D            ;$01E16D |
    LDY.w SpriteOAMIndex_15EA,X             ;$01E170 |
    PHX                                     ;$01E173 |
    LDA.b Frame_14                          ;$01E174 |
    AND.b #$0C                              ;$01E176 |
    LSR                                     ;$01E178 |
    ADC.w CurrentSprite_15E9                ;$01E179 |
    LSR                                     ;$01E17C |
    AND.b #$03                              ;$01E17D |
    TAX                                     ;$01E17F |
    LDA.w .bowser_flame_tiles_01E190,X      ;$01E180 |
    STA.w $0302,Y                           ;$01E183 |
    LDA.w .DATA_01E194,X                    ;$01E186 |
    ORA.b SpriteYXPPCCCT_64                 ;$01E189 |
    STA.w $0303,Y                           ;$01E18B |
    PLX                                     ;$01E18E |
    RTS                                     ;$01E18F |

.bowser_flame_tiles_01E190
    db $2A,$2C,$2A,$2C

.DATA_01E194
    db $05,$05,$45,$45

.draw_podoboo_01E198
    LDA.b #$01                              ;$01E198 |
    JSR draw_4_8x8_sprite_019CF3            ;$01E19A |
    REP #$20                                ;$01E19D | A->16
    LDA.w #$0008                            ;$01E19F |
    ASL                                     ;$01E1A2 |
    ASL                                     ;$01E1A3 |
    ASL                                     ;$01E1A4 |
    ASL                                     ;$01E1A5 |
    ASL                                     ;$01E1A6 |
    CLC                                     ;$01E1A7 |
    ADC.w #$8500                            ;$01E1A8 |
    STA.w DynGfxTilePtr_0D85+6              ;$01E1AB |
    CLC                                     ;$01E1AE |
    ADC.w #$0200                            ;$01E1AF |
    STA.w DynGfxTilePtr_0D85+16             ;$01E1B2 |
    SEP #$20                                ;$01E1B5 | A->8
    RTS                                     ;$01E1B7 |

init_keyhole_01E1B8:
    LDA.b SpriteXPosLow_E4,X                ;$01E1B8 |
    CLC                                     ;$01E1BA |
    ADC.b #$08                              ;$01E1BB |
    STA.b SpriteXPosLow_E4,X                ;$01E1BD |
    LDA.w SpriteXPosHigh_14E0,X             ;$01E1BF |
    ADC.b #$00                              ;$01E1C2 |
    STA.w SpriteXPosHigh_14E0,X             ;$01E1C4 |
    RTS                                     ;$01E1C7 |

main_keyhole_01E1C8:
    LDY.b #$0B                              ;$01E1C8 |
-   LDA.w SpriteStatus_14C8,Y               ;$01E1CA |\
    CMP.b #!StatusNormal_08                 ;$01E1CD || gets highest Key slot
    BCC +                                   ;$01E1CF ||
    LDA.w SpriteNumber_9E,Y                 ;$01E1D1 ||
    CMP.b #!Key_80                          ;$01E1D4 ||
    BEQ .break_01E1DB                       ;$01E1D6 ||
+   DEY                                     ;$01E1D8 ||
    BPL -                                   ;$01E1D9 |/
.break_01E1DB:
    LDA.w RidingYoshi_187A                  ;$01E1DB |
    BEQ +                                   ;$01E1DE |\
    LDA.w YoshiHasKey_191C                  ;$01E1E0 ||
    BNE .yoshi_has_key_01E1ED               ;$01E1E3 |/
+   TYA                                     ;$01E1E5 |
    STA.w Sprite_151C,X                     ;$01E1E6 |
    BMI .draw_01E23A                        ;$01E1E9 |
    BRA .check_key_01E1F3                   ;$01E1EB |

.yoshi_has_key_01E1ED:
    JSL get_mario_hitbox_03B664             ;$01E1ED |
    BRA .check_contact_01E201               ;$01E1F1 |

.check_key_01E1F3:
    LDA.w SpriteStatus_14C8,Y               ;$01E1F3 |
    CMP.b #!StatusCarried_0B                ;$01E1F6 |
    BNE .draw_01E23A                        ;$01E1F8 |\ only if this Key is carried
    PHX                                     ;$01E1FA || check contact
    TYX                                     ;$01E1FB ||
    JSL get_2nd_sprite_hitbox_03B6E5        ;$01E1FC ||
    PLX                                     ;$01E200 |/
.check_contact_01E201:
    JSL get_1st_sprite_hitbox_03B69F        ;$01E201 |
    JSL check_for_contact_03B72B            ;$01E205 |
    BCC .draw_01E23A                        ;$01E209 |
    LDA.w SpritePlayerContact_154C,X        ;$01E20B |
    BNE .draw_01E23A                        ;$01E20E |\
    LDA.b #$30                              ;$01E210 || if there is contact
    STA.w KeyholeTimer_1434                 ;$01E212 || activate keyhole
    LDA.b #!MusicKeyhole_10                 ;$01E215 ||
    STA.w SPCIO2_1DFB                       ;$01E217 ||
    INC.w PlayerIsFrozen_13FB               ;$01E21A ||
    INC.b SpriteLock_9D                     ;$01E21D ||
    LDA.w SpriteXPosHigh_14E0,X             ;$01E21F ||
    STA.w KeyholeXPos_1436+1                ;$01E222 ||
    LDA.b SpriteXPosLow_E4,X                ;$01E225 ||
    STA.w KeyholeXPos_1436                  ;$01E227 ||
    LDA.w SpriteYPosHigh_14D4,X             ;$01E22A ||
    STA.w KeyholeYPos_1438+1                ;$01E22D ||
    LDA.b SpriteYPosLow_D8,X                ;$01E230 ||
    STA.w KeyholeYPos_1438                  ;$01E232 ||
    LDA.b #$30                              ;$01E235 ||
    STA.w SpritePlayerContact_154C,X        ;$01E237 |/
.draw_01E23A:
    JSR get_draw_info_bnk1_01A365           ;$01E23A |
    LDA $00                                 ;$01E23D |
    STA.w $0300,Y                           ;$01E23F |
    STA.w $0304,Y                           ;$01E242 |
    LDA $01                                 ;$01E245 |
    STA.w $0301,Y                           ;$01E247 |
    CLC                                     ;$01E24A |
    ADC.b #$08                              ;$01E24B |
    STA.w $0305,Y                           ;$01E24D |
    LDA.b #$EB                              ;$01E250 |
    STA.w $0302,Y                           ;$01E252 |
    LDA.b #$FB                              ;$01E255 |
    STA.w $0306,Y                           ;$01E257 |
    LDA.b #$30                              ;$01E25A |
    STA.w $0303,Y                           ;$01E25C |
    STA.w $0307,Y                           ;$01E25F |
    LDY.b #$00                              ;$01E262 |
    LDA.b #$01                              ;$01E264 |
    JSR finish_OAM_write_01B7BB             ;$01E266 |
    RTS                                     ;$01E269 |

CODE_01E26A:
    LDA.b Frame_13                          ;$01E26A |
    AND.b #$3F                              ;$01E26C |
    BNE CODE_01E27B                         ;$01E26E |
    LDA.w BonusGame1UpCount_1890            ;$01E270 |
    BEQ CODE_01E27B                         ;$01E273 |
    DEC.w BonusGame1UpCount_1890            ;$01E275 |
    JSR CODE_01E281                         ;$01E278 |
CODE_01E27B:
    LDA.b #$01                              ;$01E27B |
    STA.w RunClusterSprites_18B8            ;$01E27D |
    RTS                                     ;$01E280 |

CODE_01E281:
    LDY.b #$07                              ;$01E281 |
CODE_01E283:
    LDA.w ClusterSprNumber_1892,Y           ;$01E283 |
    BEQ CODE_01E28C                         ;$01E286 |
    DEY                                     ;$01E288 |
    BPL CODE_01E283                         ;$01E289 |
    RTS                                     ;$01E28B |

CODE_01E28C:
    LDA.b #$01                              ;$01E28C |
    STA.w ClusterSprNumber_1892,Y           ;$01E28E |
    LDA.b #$00                              ;$01E291 |
    STA.w ClusterSprYPosLow_1E02,Y          ;$01E293 |
    LDA.b #$01                              ;$01E296 |
    STA.w ClusterSprYPosHigh_1E2A,Y         ;$01E298 |
    LDA.b #$18                              ;$01E29B |
    STA.w ClusterSprXPosLow_1E16,Y          ;$01E29D |
    LDA.b #$00                              ;$01E2A0 |
    STA.w ClusterSprXPosHigh_1E3E,Y         ;$01E2A2 |
    LDA.b #$01                              ;$01E2A5 |
    STA.w ClusterSprMisc_1E66,Y             ;$01E2A7 |
    LDA.b #$10                              ;$01E2AA |
    STA.w ClusterSprMisc_1E52,Y             ;$01E2AC |
    RTS                                     ;$01E2AF |

DATA_01E2B0:
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $13,$14,$15,$16,$17,$18,$19

main_monty_mole_01E2CF:
    JSR handle_sprite_offscreen_01AC31      ;$01E2CF |
    LDA.b SpritePhase_C2,X                  ;$01E2D2 |
    JSL execute_pointer_0086DF              ;$01E2D4 |

.Ptrs01E2D8:
    dw CODE_01E2E0                          ;$01E2D8 | 0 invisible
    dw CODE_01E309                          ;$01E2DA | 1 dirt animation
    dw CODE_01E37F                          ;$01E2DC | 2 jumping out
    dw CODE_01E393                          ;$01E2DE | 3 walking

CODE_01E2E0:
    JSR get_player_spr_relative_x_01AD30    ;$01E2E0 |
    LDA $0F                                 ;$01E2E3 |
    CLC                                     ;$01E2E5 |
    ADC.b #$60                              ;$01E2E6 |
    CMP.b #$C0                              ;$01E2E8 |
    BCS CODE_01E305                         ;$01E2EA |
    LDA.w SpriteOffscreenX_15A0,X           ;$01E2EC |
    BNE CODE_01E305                         ;$01E2EF |
    INC.b SpritePhase_C2,X                  ;$01E2F1 |
    LDY.w CurrentPlayer_0DB3                ;$01E2F3 |
    LDA.w OWPlayerSubmap_1F11,Y             ;$01E2F6 |
    TAY                                     ;$01E2F9 |
    LDA.b #$68                              ;$01E2FA |
    CPY.b #$01                              ;$01E2FC |
    BEQ CODE_01E302                         ;$01E2FE |
    LDA.b #$20                              ;$01E300 |
CODE_01E302:
    STA.w SpriteStun_1540,X                 ;$01E302 |
CODE_01E305:
    JSR get_draw_info_bnk1_01A365           ;$01E305 |
    RTS                                     ;$01E308 |

CODE_01E309:
    LDA.w SpriteStun_1540,X                 ;$01E309 |
    ORA.w SpriteOnTongue_15D0,X             ;$01E30C |
    BNE CODE_01E343                         ;$01E30F |
    INC.b SpritePhase_C2,X                  ;$01E311 |
    LDA.b #$B0                              ;$01E313 |
    STA.b SpriteYSpeed_AA,X                 ;$01E315 |
    JSR is_spr_offscreen_0180CB             ;$01E317 |
    BNE CODE_01E320                         ;$01E31A |
    TAY                                     ;$01E31C |
    JSR CODE_0199E1                         ;$01E31D |
CODE_01E320:
    JSR face_mario_01857C                   ;$01E320 |
    LDA.b SpriteNumber_9E,X                 ;$01E323 |
    CMP.b #!MontyMoleLedge_4E               ;$01E325 |
    BNE CODE_01E343                         ;$01E327 |
    LDA.b SpriteXPosLow_E4,X                ;$01E329 |
    STA.b InteractionPtXPos_9A              ;$01E32B |
    LDA.w SpriteXPosHigh_14E0,X             ;$01E32D |
    STA.b InteractionPtXPos_9A+1            ;$01E330 |
    LDA.b SpriteYPosLow_D8,X                ;$01E332 |
    STA.b InteractionPtYPos_98              ;$01E334 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01E336 |
    STA.b InteractionPtYPos_98+1            ;$01E339 |
    LDA.b #!GenMoleHole_08                  ;$01E33B |
    STA.b TileGenerate_9C                   ;$01E33D |
    JSL generate_tile_00BEB0                ;$01E33F |
CODE_01E343:
    LDA.b SpriteNumber_9E,X                 ;$01E343 |
    CMP.b #!MontyMoleGround_4D              ;$01E345 |
    BNE CODE_01E363                         ;$01E347 |
    LDA.b Frame_14                          ;$01E349 |
    LSR                                     ;$01E34B |
    LSR                                     ;$01E34C |
    LSR                                     ;$01E34D |
    LSR                                     ;$01E34E |
    AND.b #$01                              ;$01E34F |
    TAY                                     ;$01E351 |
    LDA.w DATA_01E35F,Y                     ;$01E352 |
    STA.w SpriteAnimation_1602,X            ;$01E355 |
    LDA.w DATA_01E361,Y                     ;$01E358 |
    JSR draw_4_8x8_sprite_019CF3            ;$01E35B |
    RTS                                     ;$01E35E |

DATA_01E35F:
    db $01,$02

DATA_01E361:
    db $00,$05

CODE_01E363:
    LDA.b Frame_14                          ;$01E363 |
    ASL                                     ;$01E365 |
    ASL                                     ;$01E366 |
    AND.b #$C0                              ;$01E367 |
    ORA.b #$31                              ;$01E369 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01E36B |
    LDA.b #$03                              ;$01E36E |
    STA.w SpriteAnimation_1602,X            ;$01E370 |
    JSR draw_16x16_sprite_019F0D            ;$01E373 |
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01E376 |
    AND.b #$3F                              ;$01E379 |
    STA.w SpriteYXPPCCCT_15F6,X             ;$01E37B |
    RTS                                     ;$01E37E |

CODE_01E37F:
    JSR CODE_01E3EF                         ;$01E37F |
    LDA.b #$02                              ;$01E382 |
    STA.w SpriteAnimation_1602,X            ;$01E384 |
    JSR is_on_ground_01800E                 ;$01E387 |
    BEQ return_01E38E                       ;$01E38A |
    INC.b SpritePhase_C2,X                  ;$01E38C |
return_01E38E:
    RTS                                     ;$01E38E |

DATA_01E38F:
    db $10,$F0

DATA_01E391:
    db $18,$E8

CODE_01E393:
    JSR CODE_01E3EF                         ;$01E393 |
    LDA.w Sprite_151C,X                     ;$01E396 |
    BNE CODE_01E3C7                         ;$01E399 |
    JSR set_animation_frame_018E5F          ;$01E39B |
    JSR set_animation_frame_018E5F          ;$01E39E |
    JSL get_RNG_01ACF7                      ;$01E3A1 |
    AND.b #$01                              ;$01E3A5 |
    BNE return_01E3C6                       ;$01E3A7 |
    JSR face_mario_01857C                   ;$01E3A9 |
    LDA.b SpriteXSpeed_B6,X                 ;$01E3AC |
    CMP.w DATA_01E391,Y                     ;$01E3AE |
    BEQ return_01E3C6                       ;$01E3B1 |
    CLC                                     ;$01E3B3 |
    ADC.w DATA_01EBB4,Y                     ;$01E3B4 |
    STA.b SpriteXSpeed_B6,X                 ;$01E3B7 |
    TYA                                     ;$01E3B9 |
    LSR                                     ;$01E3BA |
    ROR                                     ;$01E3BB |
    EOR.b SpriteXSpeed_B6,X                 ;$01E3BC |
    BPL return_01E3C6                       ;$01E3BE |
    JSR try_create_smoke_01804E             ;$01E3C0 |
    JSR set_animation_frame_018E5F          ;$01E3C3 |
return_01E3C6:
    RTS                                     ;$01E3C6 |

CODE_01E3C7:
    JSR is_on_ground_01800E                 ;$01E3C7 |
    BEQ CODE_01E3E9                         ;$01E3CA |
    JSR set_animation_frame_018E5F          ;$01E3CC |
    JSR set_animation_frame_018E5F          ;$01E3CF |
    LDY.w SpriteDir_157C,X                  ;$01E3D2 |
    LDA.w DATA_01E38F,Y                     ;$01E3D5 |
    STA.b SpriteXSpeed_B6,X                 ;$01E3D8 |
    LDA.w SpriteLava_1558,X                 ;$01E3DA |
    BNE return_01E3E8                       ;$01E3DD |
    LDA.b #$50                              ;$01E3DF |
    STA.w SpriteLava_1558,X                 ;$01E3E1 |
    LDA.b #$D8                              ;$01E3E4 |
    STA.b SpriteYSpeed_AA,X                 ;$01E3E6 |
return_01E3E8:
    RTS                                     ;$01E3E8 |

CODE_01E3E9:
    LDA.b #$01                              ;$01E3E9 |
    STA.w SpriteAnimation_1602,X            ;$01E3EB |
    RTS                                     ;$01E3EE |

CODE_01E3EF:
    LDA.b SpriteYXPPCCCT_64                 ;$01E3EF |
    PHA                                     ;$01E3F1 |
    LDA.w SpriteStun_1540,X                 ;$01E3F2 |
    BEQ CODE_01E3FB                         ;$01E3F5 |
    LDA.b #!Priority1_10                    ;$01E3F7 |
    STA.b SpriteYXPPCCCT_64                 ;$01E3F9 |
CODE_01E3FB:
    JSR draw_16x16_sprite_019F0D            ;$01E3FB |
    PLA                                     ;$01E3FE |
    STA.b SpriteYXPPCCCT_64                 ;$01E3FF |
    LDA.b SpriteLock_9D                     ;$01E401 |
    BNE CODE_01E41C                         ;$01E403 |
    JSR sprite_vs_sprite_or_mario_018FC1    ;$01E405 |
    JSR update_sprite_pos_019032            ;$01E408 |
    JSR is_on_ground_01800E                 ;$01E40B |
    BEQ CODE_01E413                         ;$01E40E |
    JSR set_some_y_speed_019A04             ;$01E410 |
CODE_01E413:
    JSR is_touching_obj_side_018008         ;$01E413 |
    BEQ return_01E41B                       ;$01E416 |
    JSR flip_sprite_dir_019098              ;$01E418 |
return_01E41B:
    RTS                                     ;$01E41B |

CODE_01E41C:
    PLA
    PLA                                     ;$01E41D |
    RTS                                     ;$01E41E |

DATA_01E41F:
    db $08,$F8,$02,$03,$04,$04,$04,$04
    db $04,$04,$04,$04

main_dry_bones_and_beetle_01E42B:
    LDA.w SpriteStatus_14C8,X               ;$01E42B |
    CMP.b #!StatusNormal_08                 ;$01E42E |
    BEQ CODE_01E43E                         ;$01E430 |
    ASL.w SpriteYXPPCCCT_15F6,X             ;$01E432 |
    SEC                                     ;$01E435 |
    ROR.w SpriteYXPPCCCT_15F6,X             ;$01E436 |
    JMP CODE_01E5BF                         ;$01E439 |

DATA_01E43C:
    db $08,$F8

CODE_01E43E:
    LDA.w Sprite_1534,X                     ;$01E43E |
    BEQ CODE_01E4C0                         ;$01E441 |
    JSR draw_16x16_sprite_019F0D            ;$01E443 |
    LDY.w SpriteStun_1540,X                 ;$01E446 |
    BNE CODE_01E453                         ;$01E449 |
    STZ.w Sprite_1534,X                     ;$01E44B |
    PHY                                     ;$01E44E |
    JSR face_mario_01857C                   ;$01E44F |
    PLY                                     ;$01E452 |
CODE_01E453:
    LDA.b #$48                              ;$01E453 |
    CPY.b #$10                              ;$01E455 |
    BCC CODE_01E45F                         ;$01E457 |
    CPY.b #$F0                              ;$01E459 |
    BCS CODE_01E45F                         ;$01E45B |
    LDA.b #$2E                              ;$01E45D |
CODE_01E45F:
    LDY.w SpriteOAMIndex_15EA,X             ;$01E45F |
    STA.w $0302,Y                           ;$01E462 |
    TYA                                     ;$01E465 |
    CLC                                     ;$01E466 |
    ADC.b #$04                              ;$01E467 |
    STA.w SpriteOAMIndex_15EA,X             ;$01E469 |
    PHX                                     ;$01E46C |
    LDA.w SpriteDir_157C,X                  ;$01E46D |
    TAX                                     ;$01E470 |
    LDA.w $0300,Y                           ;$01E471 |
    CLC                                     ;$01E474 |
    ADC.w DATA_01E43C,X                     ;$01E475 |
    PLX                                     ;$01E478 |
    STA.w $0304,Y                           ;$01E479 |
    LDA.w $0301,Y                           ;$01E47C |
    STA.w $0305,Y                           ;$01E47F |
    LDA.w $0303,Y                           ;$01E482 |
    STA.w $0307,Y                           ;$01E485 |
    LDA.w $0302,Y                           ;$01E488 |
    DEC A                                   ;$01E48B |
    STA.w $0306,Y                           ;$01E48C |
    LDA.w SpriteStun_1540,X                 ;$01E48F |
    BEQ CODE_01E4AC                         ;$01E492 |
    CMP.b #$40                              ;$01E494 |
    BCS CODE_01E4AC                         ;$01E496 |
    LSR                                     ;$01E498 |
    LSR                                     ;$01E499 |
    PHP                                     ;$01E49A |
    LDA.w $0300,Y                           ;$01E49B |
    ADC.b #$00                              ;$01E49E |
    STA.w $0300,Y                           ;$01E4A0 |
    PLP                                     ;$01E4A3 |
    LDA.w $0304,Y                           ;$01E4A4 |
    ADC.b #$00                              ;$01E4A7 |
    STA.w $0304,Y                           ;$01E4A9 |
CODE_01E4AC:
    LDY.b #$02                              ;$01E4AC |
    LDA.b #$01                              ;$01E4AE |
    JSR finish_OAM_write_01B7BB             ;$01E4B0 |
    JSR update_sprite_pos_019032            ;$01E4B3 |
    JSR is_on_ground_01800E                 ;$01E4B6 |
    BEQ return_01E4BF                       ;$01E4B9 |
    STZ.b SpriteYSpeed_AA,X                 ;$01E4BB |
    STZ.b SpriteXSpeed_B6,X                 ;$01E4BD |
return_01E4BF:
    RTS                                     ;$01E4BF |

CODE_01E4C0:
    LDA.b SpriteLock_9D                     ;$01E4C0 |
    ORA.w Sprite_163E,X                     ;$01E4C2 |
    BEQ .CODE_01E4CA                        ;$01E4C5 |\
    JMP CODE_01E5B6                         ;$01E4C7 |/

.CODE_01E4CA
    LDY.w SpriteDir_157C,X                  ;$01E4CA |
    LDA.w DATA_01E41F,Y                     ;$01E4CD |
    EOR.w SpriteSlope_15B8,X                ;$01E4D0 |
    ASL                                     ;$01E4D3 |
    LDA.w DATA_01E41F,Y                     ;$01E4D4 |
    BCC +                                   ;$01E4D7 |\
    CLC                                     ;$01E4D9 ||
    ADC.w SpriteSlope_15B8,X                ;$01E4DA |/
+   STA.b SpriteXSpeed_B6,X                 ;$01E4DD |
    LDA.w SpriteStun_1540,X                 ;$01E4DF |
    BNE CODE_01E4ED                         ;$01E4E2 |
    TYA                                     ;$01E4E4 |
    INC A                                   ;$01E4E5 |
    AND.w SpriteBlocked_1588,X              ;$01E4E6 |
    AND.b #$03                              ;$01E4E9 |
    BEQ CODE_01E4EF                         ;$01E4EB |
CODE_01E4ED:
    STZ.b SpriteXSpeed_B6,X                 ;$01E4ED |
CODE_01E4EF:
    JSR is_touching_ceiling_018014          ;$01E4EF |
    BEQ CODE_01E4F6                         ;$01E4F2 |
    STZ.b SpriteYSpeed_AA,X                 ;$01E4F4 |
CODE_01E4F6:
    JSR handle_sprite_offscreen_01AC31      ;$01E4F6 |
    JSR update_sprite_pos_019032            ;$01E4F9 |
    LDA.b SpriteNumber_9E,X                 ;$01E4FC |
    CMP.b #!BonyBeetle_31                   ;$01E4FE |
    BNE CODE_01E51E                         ;$01E500 |
    LDA.w SpriteStun_1540,X                 ;$01E502 |
    BEQ CODE_01E542                         ;$01E505 |
    LDY.b #$00                              ;$01E507 |
    CMP.b #$70                              ;$01E509 |
    BCS CODE_01E518                         ;$01E50B |
    INY                                     ;$01E50D |
    INY                                     ;$01E50E |
    CMP.b #$08                              ;$01E50F |
    BCC CODE_01E518                         ;$01E511 |
    CMP.b #$68                              ;$01E513 |
    BCS CODE_01E518                         ;$01E515 |
    INY                                     ;$01E517 |
CODE_01E518:
    TYA                                     ;$01E518 |
    STA.w SpriteAnimation_1602,X            ;$01E519 |
    BRA CODE_01E563                         ;$01E51C |

CODE_01E51E:
    CMP.b #$30                              ;$01E51E |
    BEQ CODE_01E52D                         ;$01E520 |
    CMP.b #$32                              ;$01E522 |
    BNE CODE_01E542                         ;$01E524 |
    LDA.w Translevel_13BF                   ;$01E526 |
    CMP.b #$31                              ;$01E529 |
    BNE CODE_01E542                         ;$01E52B |
CODE_01E52D:
    LDA.w SpriteStun_1540,X                 ;$01E52D |
    BEQ CODE_01E542                         ;$01E530 |
    CMP.b #$01                              ;$01E532 |
    BNE CODE_01E53A                         ;$01E534 |
    JSL CODE_03C44E                         ;$01E536 |
CODE_01E53A:
    LDA.b #$02                              ;$01E53A |
    STA.w SpriteAnimation_1602,X            ;$01E53C |
    JMP CODE_01E5B6                         ;$01E53F |

CODE_01E542:
    JSR is_on_ground_01800E                 ;$01E542 |
    BEQ CODE_01E563                         ;$01E545 |
    JSR set_some_y_speed_019A04             ;$01E547 |
    JSR set_animation_frame_018E5F          ;$01E54A |
    LDA.b SpriteNumber_9E,X                 ;$01E54D |
    CMP.b #!DryBonesLedge_32                ;$01E54F |
    BNE CODE_01E557                         ;$01E551 |
    STZ.b SpritePhase_C2,X                  ;$01E553 |
    BRA CODE_01E561                         ;$01E555 |

CODE_01E557:
    LDA.w SpriteAnimationTimer_1570,X       ;$01E557 |
    AND.b #$7F                              ;$01E55A |
    BNE CODE_01E561                         ;$01E55C |
    JSR face_mario_01857C                   ;$01E55E |
CODE_01E561:
    BRA CODE_01E57B                         ;$01E561 |

CODE_01E563:
    STZ.w SpriteAnimationTimer_1570,X       ;$01E563 |
    LDA.b SpriteNumber_9E,X                 ;$01E566 |
    CMP.b #!DryBonesLedge_32                ;$01E568 |
    BNE CODE_01E57B                         ;$01E56A |
    LDA.b SpritePhase_C2,X                  ;$01E56C |
    BNE CODE_01E57B                         ;$01E56E |
    INC.b SpritePhase_C2,X                  ;$01E570 |
    JSR flip_sprite_dir_019098              ;$01E572 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01E575 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01E578 |
CODE_01E57B:
    LDA.b SpriteNumber_9E,X                 ;$01E57B |
    CMP.b #!BonyBeetle_31                   ;$01E57D |
    BNE CODE_01E598                         ;$01E57F |
    LDA.b Frame_13                          ;$01E581 |
    LSR                                     ;$01E583 |
    BCC CODE_01E589                         ;$01E584 |
    INC.w Sprite_1528,X                     ;$01E586 |
CODE_01E589:
    LDA.w Sprite_1528,X                     ;$01E589 |
    BNE CODE_01E5B6                         ;$01E58C |
    INC.w Sprite_1528,X                     ;$01E58E |
    LDA.b #$A0                              ;$01E591 |
    STA.w SpriteStun_1540,X                 ;$01E593 |
    BRA CODE_01E5B6                         ;$01E596 |

CODE_01E598:
    CMP.b #$30                              ;$01E598 |
    BEQ CODE_01E5A7                         ;$01E59A |
    CMP.b #$32                              ;$01E59C |
    BNE CODE_01E5B6                         ;$01E59E |
    LDA.w Translevel_13BF                   ;$01E5A0 |
    CMP.b #$31                              ;$01E5A3 |
    BNE CODE_01E5B6                         ;$01E5A5 |
CODE_01E5A7:
    LDA.w SpriteAnimationTimer_1570,X       ;$01E5A7 |
    CLC                                     ;$01E5AA |
    ADC.b #$40                              ;$01E5AB |
    AND.b #$7F                              ;$01E5AD |
    BNE CODE_01E5B6                         ;$01E5AF |
    LDA.b #$3F                              ;$01E5B1 |
    STA.w SpriteStun_1540,X                 ;$01E5B3 |
CODE_01E5B6:
    JSR CODE_01E5C4                         ;$01E5B6 |
    JSR subsprite_sprite_interact_01A40D    ;$01E5B9 |
    JSR flip_if_touching_obj_019089         ;$01E5BC |
CODE_01E5BF:
    JSL CODE_03C390                         ;$01E5BF |
    RTS                                     ;$01E5C3 |

CODE_01E5C4:
    JSR mario_sprite_interact_01A7E4        ;$01E5C4 |
    BCC return_01E610                       ;$01E5C7 |
    LDA.b PlayerYPosMirror_D3               ;$01E5C9 |
    CLC                                     ;$01E5CB |
    ADC.b #$14                              ;$01E5CC |
    CMP.b SpriteYPosLow_D8,X                ;$01E5CE |
    BPL CODE_01E604                         ;$01E5D0 |
    LDA.w SpriteStompCounter_1697           ;$01E5D2 |
    BNE CODE_01E5DB                         ;$01E5D5 |
    LDA.b PlayerYSpeed_7D                   ;$01E5D7 |
    BMI CODE_01E604                         ;$01E5D9 |
CODE_01E5DB:
    LDA.b SpriteNumber_9E,X                 ;$01E5DB |
    CMP.b #!BonyBeetle_31                   ;$01E5DD |
    BNE CODE_01E5EB                         ;$01E5DF |
    LDA.w SpriteStun_1540,X                 ;$01E5E1 |
    SEC                                     ;$01E5E4 |
    SBC.b #$08                              ;$01E5E5 |
    CMP.b #$60                              ;$01E5E7 |
    BCC CODE_01E604                         ;$01E5E9 |
CODE_01E5EB:
    JSR handle_new_spr_stomp_counter_01AB46 ;$01E5EB |
    JSL display_contact_gfx_01AB99          ;$01E5EE |
    LDA.b #!SFXDryBonesCollapse_07          ;$01E5F2 |
    STA.w SPCIO0_1DF9                       ;$01E5F4 |
    JSL boost_mario_speed_01AA33            ;$01E5F7 |
    INC.w Sprite_1534,X                     ;$01E5FB |
    LDA.b #$FF                              ;$01E5FE |
    STA.w SpriteStun_1540,X                 ;$01E600 |
    RTS                                     ;$01E603 |

CODE_01E604:
    JSL hurt_mario_00F5B7                   ;$01E604 |
    LDA.w FlashingTimer_1497                ;$01E608 |
    BNE return_01E610                       ;$01E60B |
    JSR face_mario_01857C                   ;$01E60D |
return_01E610:
    RTS                                     ;$01E610 |

DATA_01E611:
    db $00,$01,$02,$02,$02,$01,$01,$00
    db $00

DATA_01E61A:
    db $1E,$1B,$18,$18,$18,$1A,$1C,$1D
    db $1E

main_springboard_01E623:
    LDA.b SpriteLock_9D                     ;$01E623 |
    BEQ .springboard_physics_01E62A         ;$01E625 |
    JMP draw_springboard_01E6F0             ;$01E627 |

.springboard_physics_01E62A:
    JSR handle_sprite_offscreen_01AC31      ;$01E62A |
    JSR update_sprite_pos_019032            ;$01E62D |
    JSR is_on_ground_01800E                 ;$01E630 |
    BEQ +                                   ;$01E633 |\
    JSR CODE_0197D5                         ;$01E635 |/
+   JSR is_touching_obj_side_018008         ;$01E638 |
    BEQ +                                   ;$01E63B |\
    JSR flip_sprite_dir_019098              ;$01E63D ||
    LDA.b SpriteXSpeed_B6,X                 ;$01E640 ||
    ASL                                     ;$01E642 ||
    PHP                                     ;$01E643 ||
    ROR.b SpriteXSpeed_B6,X                 ;$01E644 ||
    PLP                                     ;$01E646 ||
    ROR.b SpriteXSpeed_B6,X                 ;$01E647 |/
+   JSR is_touching_ceiling_018014          ;$01E649 |
    BEQ +                                   ;$01E64C |\
    STZ.b SpriteYSpeed_AA,X                 ;$01E64E |/
+   LDA.w SpriteStun_1540,X                 ;$01E650 |
    BEQ .CODE_01E6B0                        ;$01E653 |
    LSR                                     ;$01E655 |
    TAY                                     ;$01E656 |
    LDA.w RidingYoshi_187A                  ;$01E657 |
    CMP.b #$01                              ;$01E65A |
    LDA.w DATA_01E61A,Y                     ;$01E65C |
    BCC +                                   ;$01E65F |\
    CLC                                     ;$01E661 ||
    ADC.b #$12                              ;$01E662 |/
+   STA $00                                 ;$01E664 |
    LDA.w DATA_01E611,Y                     ;$01E666 |
    STA.w SpriteAnimation_1602,X            ;$01E669 |
    LDA.b SpriteYPosLow_D8,X                ;$01E66C |
    SEC                                     ;$01E66E |
    SBC $00                                 ;$01E66F |
    STA.b PlayerYPos_96                     ;$01E671 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01E673 |
    SBC.b #$00                              ;$01E676 |
    STA.b PlayerYPos_96+1                   ;$01E678 |
    STZ.b PlayerInAir_72                    ;$01E67A |
    STZ.b PlayerXSpeed_7B                   ;$01E67C |
    LDA.b #$02                              ;$01E67E |
    STA.w OnSolidSprite_1471                ;$01E680 |
    LDA.w SpriteStun_1540,X                 ;$01E683 |
    CMP.b #$07                              ;$01E686 |
    BCS .CODE_01E6AE                        ;$01E688 |
    STZ.w OnSolidSprite_1471                ;$01E68A |
    LDY.b #$B0                              ;$01E68D |
    LDA.b axlr0000Hold_17                   ;$01E68F |
    BPL .CODE_01E69A                        ;$01E691 |\
    LDA.b #$01                              ;$01E693 ||
    STA.w SpinJumpFlag_140D                 ;$01E695 ||
    BRA .CODE_01E69E                        ;$01E698 |/

.CODE_01E69A:
    LDA.b byetudlrHold_15                   ;$01E69A |
    BPL .CODE_01E6A7                        ;$01E69C |
.CODE_01E69E:
    LDA.b #$0B                              ;$01E69E |
    STA.b PlayerInAir_72                    ;$01E6A0 |
    LDY.b #$80                              ;$01E6A2 |
    STY.w BouncingFlag_1406                 ;$01E6A4 |
.CODE_01E6A7:
    STY.b PlayerYSpeed_7D                   ;$01E6A7 |
    LDA.b #!SFXSpringboard_08               ;$01E6A9 |
    STA.w SPCIO3_1DFC                       ;$01E6AB |
.CODE_01E6AE:
    BRA draw_springboard_01E6F0             ;$01E6AE |

.CODE_01E6B0:
    JSR try_player_spr_collision_01A7F7     ;$01E6B0 |
    BCC draw_springboard_01E6F0             ;$01E6B3 |
    STZ.w SpritePlayerContact_154C,X        ;$01E6B5 |
    LDA.b SpriteYPosLow_D8,X                ;$01E6B8 |
    SEC                                     ;$01E6BA |
    SBC.b PlayerYPos_96                     ;$01E6BB |
    CLC                                     ;$01E6BD |
    ADC.b #$04                              ;$01E6BE |
    CMP.b #$1C                              ;$01E6C0 |
    BCC .inside_springboard_01E6CE          ;$01E6C2 |
    BPL .above_springboard_01E6E7           ;$01E6C4 |
    LDA.b PlayerYSpeed_7D                   ;$01E6C6 |
    BPL draw_springboard_01E6F0             ;$01E6C8 |
    STZ.b PlayerYSpeed_7D                   ;$01E6CA |
    BRA draw_springboard_01E6F0             ;$01E6CC |

.inside_springboard_01E6CE:
    BIT.b byetudlrHold_15                   ;$01E6CE |
    BVC +                                   ;$01E6D0 |
    LDA.w CarryingFlag_1470                 ;$01E6D2 |
    ORA.w RidingYoshi_187A                  ;$01E6D5 |
    BNE +                                   ;$01E6D8 |
    LDA.b #!StatusCarried_0B                ;$01E6DA |
    STA.w SpriteStatus_14C8,X               ;$01E6DC |
    STZ.w SpriteAnimation_1602,X            ;$01E6DF |
+   JSR touch_side_key_pow_spring_01AB31    ;$01E6E1 |
    BRA draw_springboard_01E6F0             ;$01E6E5 |

.above_springboard_01E6E7:
    LDA.b PlayerYSpeed_7D                   ;$01E6E7 |
    BMI draw_springboard_01E6F0             ;$01E6E9 |\
    LDA.b #$11                              ;$01E6EB ||
    STA.w SpriteStun_1540,X                 ;$01E6ED |/
draw_springboard_01E6F0:
    LDY.w SpriteAnimation_1602,X            ;$01E6F0 |
    LDA.w DATA_01E6FD,Y                     ;$01E6F3 |
    TAY                                     ;$01E6F6 |
    LDA.b #$02                              ;$01E6F7 |
    JSR draw_4_8x8_sprite_019CF5            ;$01E6F9 |
    RTS                                     ;$01E6FC |

DATA_01E6FD:
    db $00,$02,$00

smushed_gfx_rt_01E700:
    JSR get_draw_info_bnk1_01A365           ;$01E700 |
    JSR is_spr_offscreen_0180CB             ;$01E703 |
    BNE return_01E75A                       ;$01E706 |
    LDA $00                                 ;$01E708 |
    STA.w $0300,Y                           ;$01E70A |
    CLC                                     ;$01E70D |
    ADC.b #$08                              ;$01E70E |
    STA.w $0304,Y                           ;$01E710 |
    LDA $01                                 ;$01E713 |
    CLC                                     ;$01E715 |
    ADC.b #$08                              ;$01E716 |
    STA.w $0301,Y                           ;$01E718 |
    STA.w $0305,Y                           ;$01E71B |
    PHX                                     ;$01E71E |
    LDA.b SpriteNumber_9E,X                 ;$01E71F |
    TAX                                     ;$01E721 |
    LDA.b #$FE                              ;$01E722 |
    CPX.b #!PSwitch_3E                      ;$01E724 |
    BEQ CODE_01E73A                         ;$01E726 |
    LDA.b #$EE                              ;$01E728 |
    CPX.b #!SlidingKoopa_BD                 ;$01E72A |
    BEQ CODE_01E73A                         ;$01E72C |
    CPX.b #!GreenShell_04                   ;$01E72E |
    BCC CODE_01E73A                         ;$01E730 |
    LDA.b #$C7                              ;$01E732 |
    CPX.b #!Goomba_0F                       ;$01E734 |
    BCS CODE_01E73A                         ;$01E736 |
    LDA.b #$4D                              ;$01E738 |
CODE_01E73A:
    STA.w $0302,Y                           ;$01E73A |
    STA.w $0306,Y                           ;$01E73D |
    PLX                                     ;$01E740 |
    LDA.b SpriteYXPPCCCT_64                 ;$01E741 |
    ORA.w SpriteYXPPCCCT_15F6,X             ;$01E743 |
    STA.w $0303,Y                           ;$01E746 |
    ORA.b #$40                              ;$01E749 |
    STA.w $0307,Y                           ;$01E74B |
    TYA                                     ;$01E74E |
    LSR                                     ;$01E74F |
    LSR                                     ;$01E750 |
    TAY                                     ;$01E751 |
    LDA.b #$00                              ;$01E752 |
    STA.w OAMTileSize_0420+$40,Y            ;$01E754 | $0460,Y
    STA.w OAMTileSize_0420+$41,Y            ;$01E757 | $0461,Y
return_01E75A:
    RTS                                     ;$01E75A |

; NOTE: the PSwitch normal status is the same as Display text from level message 1
main_pswitch_level_message_01E75B:
    LDA.w SpriteSprContact_1564,X           ;$01E75B |
    CMP.b #$01                              ;$01E75E |
    BNE +                                   ;$01E760 |
    STA.w OWPlayerSubmap_1F11               ;$01E762 |
    STA.w SaveDataBufferSubmap_1FB8         ;$01E765 |
    STZ.w SpriteStatus_14C8,X               ;$01E768 |
    INC.w MessageBoxTrigger_1426            ;$01E76B |
+   RTS                                     ;$01E76E |

DATA_01E76F:
    db $FC,$04,$FE,$02,$FB,$05,$FD,$03
    db $FA,$06,$FC,$04,$FB,$05,$FD,$03
DATA_01E77F:
    db $00,$FF,$03,$04,$FF,$FE,$04,$03
    db $FE,$FF,$03,$03,$FF,$00,$03,$03
    db $F8,$FC,$00,$04

DATA_01E793:
    db $0E,$0F,$10,$11,$12,$11,$10,$0F
    db $1A,$1B,$1C,$1D,$1E,$1D,$1C,$1B
    db $1A

main_lakitu_cloud_01E7A4:
    LDA.b SpriteLock_9D                     ;$01E7A4 |
    BEQ .NoCloudGfx                         ;$01E7A6 |
.CODE_01E7A8:
    JMP .LakituCloudGfx                     ;$01E7A8 |

.NoCloudGfx:
    LDY.w LakituCloudTimer_18E0             ;$01E7AB |
    BEQ +                                   ;$01E7AE |\
    LDA.b Frame_14                          ;$01E7B0 ||
    AND.b #$03                              ;$01E7B2 ||
    BNE +                                   ;$01E7B4 ||
    LDA.w LakituCloudTimer_18E0             ;$01E7B6 ||
    BEQ +                                   ;$01E7B9 ||
    DEC.w LakituCloudTimer_18E0             ;$01E7BB ||
    BNE +                                   ;$01E7BE ||
    LDA.b #$1F                              ;$01E7C0 ||
    STA.w SpriteStun_1540,X                 ;$01E7C2 |/
+   LDA.w SpriteStun_1540,X                 ;$01E7C5 |
    BEQ .CODE_01E7DB                        ;$01E7C8 |
    DEC A                                   ;$01E7CA |
    BNE .CODE_01E7A8                        ;$01E7CB |
    STZ.w SpriteStatus_14C8,X               ;$01E7CD |
    LDA.b #$FF                              ;$01E7D0 |
    STA.w SpriteRespawnTimer_18C0           ;$01E7D2 |
    LDA.b #$1E                              ;$01E7D5 |
    STA.w SpriteRespawnNumber_18C1          ;$01E7D7 |
    RTS                                     ;$01E7DA |

.CODE_01E7DB:
    LDY.b #$09                              ;$01E7DB |
.CODE_01E7DD:
    LDA.w SpriteStatus_14C8,Y               ;$01E7DD |
    CMP.b #!StatusNormal_08                 ;$01E7E0 |
    BNE .CODE_01E7F2                        ;$01E7E2 |
    LDA.w SpriteNumber_9E,Y                 ;$01E7E4 |
    CMP.b #!Lakitu_1E                       ;$01E7E7 |
    BNE .CODE_01E7F2                        ;$01E7E9 |
    TYA                                     ;$01E7EB |
    STA.w Sprite_160E,X                     ;$01E7EC |
    JMP .CODE_01E898                        ;$01E7EF |

.CODE_01E7F2:
    DEY                                     ;$01E7F2 |
    BPL .CODE_01E7DD                        ;$01E7F3 |
    LDA.b SpritePhase_C2,X                  ;$01E7F5 |
    BNE .CODE_01E840                        ;$01E7F7 |
    LDA.w Sprite_151C,X                     ;$01E7F9 |
    BEQ +                                   ;$01E7FC |\
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01E7FE ||
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01E801 |/
+   LDA.w SpritePlayerContact_154C,X        ;$01E804 |
    BNE .CODE_01E83D                        ;$01E807 |
    JSR try_player_spr_collision_01A7F7     ;$01E809 |
    BCC .CODE_01E83D                        ;$01E80C |
    LDA.b PlayerYSpeed_7D                   ;$01E80E |
    BMI .CODE_01E83D                        ;$01E810 |
    INC.b SpritePhase_C2,X                  ;$01E812 |
    LDA.b #$11                              ;$01E814 |
    LDY.w RidingYoshi_187A                  ;$01E816 |
    BEQ +                                   ;$01E819 |\
    LDA.b #$22                              ;$01E81B |/
+   CLC                                     ;$01E81D |
    ADC.b PlayerYPosMirror_D3               ;$01E81E |
    STA.b SpriteYPosLow_D8,X                ;$01E820 |
    LDA.b PlayerYPosMirror_D3+1             ;$01E822 |
    ADC.b #$00                              ;$01E824 |
    STA.w SpriteYPosHigh_14D4,X             ;$01E826 |
    LDA.b PlayerXPosMirror_D1               ;$01E829 |
    STA.b SpriteXPosLow_E4,X                ;$01E82B |
    LDA.b PlayerXPosMirror_D1+1             ;$01E82D |
    STA.w SpriteXPosHigh_14E0,X             ;$01E82F |
    LDA.b #$10                              ;$01E832 |
    STA.b SpriteYSpeed_AA,X                 ;$01E834 |
    STA.w Sprite_151C,X                     ;$01E836 |
    LDA.b PlayerXSpeed_7B                   ;$01E839 |
    STA.b SpriteXSpeed_B6,X                 ;$01E83B |
.CODE_01E83D:
    JMP .LakituCloudGfx                     ;$01E83D |

.CODE_01E840:
    JSR .LakituCloudGfx                     ;$01E840 |
    PHB                                     ;$01E843 |
    LDA.b #$02                              ;$01E844 |
    PHA                                     ;$01E846 |
    PLB                                     ;$01E847 |
    JSL rideable_flight_controller_02D214   ;$01E848 |
    PLB                                     ;$01E84C |
    LDA.b SpriteYSpeed_AA,X                 ;$01E84D |
    CLC                                     ;$01E84F |
    ADC.b #$03                              ;$01E850 |
    STA.b PlayerYSpeed_7D                   ;$01E852 |
    LDA.b Frame_14                          ;$01E854 |
    LSR                                     ;$01E856 |
    LSR                                     ;$01E857 |
    LSR                                     ;$01E858 |
    AND.b #$07                              ;$01E859 |
    TAY                                     ;$01E85B |
    LDA.w RidingYoshi_187A                  ;$01E85C |
    BEQ +                                   ;$01E85F |\
    TYA                                     ;$01E861 ||
    CLC                                     ;$01E862 ||
    ADC.b #$08                              ;$01E863 ||
    TAY                                     ;$01E865 |/
+   LDA.b PlayerXPosMirror_D1               ;$01E866 |
    STA.b SpriteXPosLow_E4,X                ;$01E868 |
    LDA.b PlayerXPosMirror_D1+1             ;$01E86A |
    STA.w SpriteXPosHigh_14E0,X             ;$01E86C |
    LDA.b PlayerYPosMirror_D3               ;$01E86F |
    CLC                                     ;$01E871 |
    ADC.w DATA_01E793,Y                     ;$01E872 |
    STA.b SpriteYPosLow_D8,X                ;$01E875 |
    LDA.b PlayerYPosMirror_D3+1             ;$01E877 |
    ADC.b #$00                              ;$01E879 |
    STA.w SpriteYPosHigh_14D4,X             ;$01E87B |
    STZ.b PlayerInAir_72                    ;$01E87E |
    INC.w OnSolidSprite_1471                ;$01E880 |
    INC.w PlayerInCloud_18C2                ;$01E883 |
    LDA.b byetudlrPress_16                  ;$01E886 |
    AND.b #!PressB_80                       ;$01E888 |
    BEQ .return_01E897                      ;$01E88A |
    LDA.b #$C0                              ;$01E88C |
    STA.b PlayerYSpeed_7D                   ;$01E88E |
    LDA.b #$10                              ;$01E890 |
    STA.w SpritePlayerContact_154C,X        ;$01E892 |
    STZ.b SpritePhase_C2,X                  ;$01E895 |
.return_01E897:
    RTS                                     ;$01E897 |

.CODE_01E898:
    PHY
    JSR CODE_01E98D                         ;$01E899 |
    LDA.b Frame_14                          ;$01E89C |
    LSR                                     ;$01E89E |
    LSR                                     ;$01E89F |
    LSR                                     ;$01E8A0 |
    AND.b #$07                              ;$01E8A1 |
    TAY                                     ;$01E8A3 |
    LDA.w DATA_01E793,Y                     ;$01E8A4 |
    STA $00                                 ;$01E8A7 |
    PLY                                     ;$01E8A9 |
    LDA.b SpriteXPosLow_E4,X                ;$01E8AA |
    STA.w SpriteXPosLow_E4,Y                ;$01E8AC |
    LDA.w SpriteXPosHigh_14E0,X             ;$01E8AF |
    STA.w SpriteXPosHigh_14E0,Y             ;$01E8B2 |
    LDA.b SpriteYPosLow_D8,X                ;$01E8B5 |
    SEC                                     ;$01E8B7 |
    SBC $00                                 ;$01E8B8 |
    STA.w SpriteYPosLow_D8,Y                ;$01E8BA |
    LDA.w SpriteYPosHigh_14D4,X             ;$01E8BD |
    SBC.b #$00                              ;$01E8C0 |
    STA.w SpriteYPosHigh_14D4,Y             ;$01E8C2 |
    LDA.b #$10                              ;$01E8C5 |
    STA.w SpritePlayerContact_154C,X        ;$01E8C7 |
.LakituCloudGfx:
    JSR get_draw_info_bnk1_01A365           ;$01E8CA |
    LDA.w SpriteOffscreenVert_186C,X        ;$01E8CD |
    BNE .return_01E897                      ;$01E8D0 |
    LDA.b #$F8                              ;$01E8D2 |
    STA $0C                                 ;$01E8D4 |
    LDA.b #$FC                              ;$01E8D6 |
    STA $0D                                 ;$01E8D8 |
    LDA.b #$00                              ;$01E8DA |
    LDY.b SpritePhase_C2,X                  ;$01E8DC |
    BNE +                                   ;$01E8DE |\
    LDA.b #$30                              ;$01E8E0 |/
+   STA $0E                                 ;$01E8E2 |
    STA.w TileGenerateTrackB_18B6           ;$01E8E4 |
    ORA.b #$04                              ;$01E8E7 |
    STA $0F                                 ;$01E8E9 |
    LDA $00                                 ;$01E8EB |
    STA.w LakituCloudTempXPos_14B0          ;$01E8ED |
    LDA $01                                 ;$01E8F0 |
    STA.w LakituCloudTempYPos_14B2          ;$01E8F2 |
    LDA.b Frame_14                          ;$01E8F5 |
    LSR                                     ;$01E8F7 |
    LSR                                     ;$01E8F8 |
    AND.b #$0C                              ;$01E8F9 |
    STA $02                                 ;$01E8FB |
    LDA.b #$03                              ;$01E8FD |
    STA $03                                 ;$01E8FF |
.CODE_01E901:
    LDA $03                                 ;$01E901 |
    TAX                                     ;$01E903 |
    LDY $0C,X                               ;$01E904 |
    CLC                                     ;$01E906 |
    ADC $02                                 ;$01E907 |
    TAX                                     ;$01E909 |
    LDA.w DATA_01E76F,X                     ;$01E90A |
    CLC                                     ;$01E90D |
    ADC.w LakituCloudTempXPos_14B0          ;$01E90E |
    STA.w $0300,Y                           ;$01E911 |
    LDA.w DATA_01E77F,X                     ;$01E914 |
    CLC                                     ;$01E917 |
    ADC.w LakituCloudTempYPos_14B2          ;$01E918 |
    STA.w $0301,Y                           ;$01E91B |
    LDX.w CurrentSprite_15E9                ;$01E91E |
    LDA.b #$60                              ;$01E921 |
    STA.w $0302,Y                           ;$01E923 |
    LDA.w SpriteStun_1540,X                 ;$01E926 |
    BEQ +                                   ;$01E929 |\
    LSR                                     ;$01E92B ||
    LSR                                     ;$01E92C ||
    LSR                                     ;$01E92D ||
    TAX                                     ;$01E92E ||
    LDA.w cloud_tiles_01E985,X              ;$01E92F ||
    STA.w $0302,Y                           ;$01E932 |/
+   LDA.b SpriteYXPPCCCT_64                 ;$01E935 |
    STA.w $0303,Y                           ;$01E937 |
    INY                                     ;$01E93A |
    INY                                     ;$01E93B |
    INY                                     ;$01E93C |
    INY                                     ;$01E93D |
    DEC $03                                 ;$01E93E |
    BPL .CODE_01E901                        ;$01E940 |
    LDX.w CurrentSprite_15E9                ;$01E942 |
    LDA.b #$F8                              ;$01E945 |
    STA.w SpriteOAMIndex_15EA,X             ;$01E947 |
    LDY.b #$02                              ;$01E94A |
    LDA.b #$01                              ;$01E94C |
    JSR finish_OAM_write_01B7BB             ;$01E94E |
    LDA.w TileGenerateTrackB_18B6           ;$01E951 |
    STA.w SpriteOAMIndex_15EA,X             ;$01E954 |
    LDY.b #$02                              ;$01E957 |
    LDA.b #$01                              ;$01E959 |
    JSR finish_OAM_write_01B7BB             ;$01E95B |
    LDA.w SpriteOffscreenX_15A0,X           ;$01E95E |
    BNE return_01E984                       ;$01E961 |
    LDA.w LakituCloudTempXPos_14B0          ;$01E963 |
    CLC                                     ;$01E966 |
    ADC.b #$04                              ;$01E967 |
    STA.w $0208                             ;$01E969 |
    LDA.w LakituCloudTempYPos_14B2          ;$01E96C |
    CLC                                     ;$01E96F |
    ADC.b #$07                              ;$01E970 |
    STA.w $0209                             ;$01E972 |
    LDA.b #$4D                              ;$01E975 |
    STA.w $020A                             ;$01E977 |
    LDA.b #$39                              ;$01E97A |
    STA.w $020B                             ;$01E97C |
    LDA.b #$00                              ;$01E97F |
    STA.w OAMTileSize_0420+2                ;$01E981 | $0422
return_01E984:
    RTS                                     ;$01E984 |

cloud_tiles_01E985:
    db $66,$64,$62,$60

DATA_01E989:
    db $20,$E0

DATA_01E98B:
    db $10,$F0

CODE_01E98D:
    LDA.b SpriteLock_9D                     ;$01E98D |
    BNE return_01E984                       ;$01E98F |
    JSR get_player_spr_relative_x_01AD30    ;$01E991 |
    TYA                                     ;$01E994 |
    LDY.w Sprite_160E,X                     ;$01E995 |
    STA.w SpriteDir_157C,Y                  ;$01E998 |
    STA $00                                 ;$01E99B |
    LDY $00                                 ;$01E99D |
    LDA.w SpriteWillAppear_18BF             ;$01E99F |
    BEQ .CODE_01E9BD                        ;$01E9A2 |
    PHY                                     ;$01E9A4 |
    PHX                                     ;$01E9A5 |
    LDA.w Sprite_160E,X                     ;$01E9A6 |
    TAX                                     ;$01E9A9 |
    JSR handle_sprite_offscreen_01AC31      ;$01E9AA |
    LDA.w SpriteStatus_14C8,X               ;$01E9AD | If sprite D2 is active and the Lakitu despawned offscreen,
    PLX                                     ;$01E9B0 |  despawn the cloud too
    CMP.b #!StatusEmpty_00                  ;$01E9B1 |
    BNE +                                   ;$01E9B3 |\
    STZ.w SpriteStatus_14C8,X               ;$01E9B5 |/
+   PLY                                     ;$01E9B8 |
    TYA                                     ;$01E9B9 |
    EOR.b #$01                              ;$01E9BA |
    TAY                                     ;$01E9BC |
.CODE_01E9BD:
    LDA.b Frame_13                          ;$01E9BD |
    AND.b #$01                              ;$01E9BF |
    BNE .CODE_01E9E6                        ;$01E9C1 |
    LDA.b SpriteXSpeed_B6,X                 ;$01E9C3 |
    CMP.w DATA_01E989,Y                     ;$01E9C5 |
    BEQ +                                   ;$01E9C8 |\
    CLC                                     ;$01E9CA ||
    ADC.w DATA_01EBB4,Y                     ;$01E9CB ||
    STA.b SpriteXSpeed_B6,X                 ;$01E9CE |/
+   LDA.w Sprite_1534,X                     ;$01E9D0 |
    AND.b #$01                              ;$01E9D3 |
    TAY                                     ;$01E9D5 |
    LDA.b SpriteYSpeed_AA,X                 ;$01E9D6 |
    CLC                                     ;$01E9D8 |
    ADC.w DATA_01EBB4,Y                     ;$01E9D9 |
    STA.b SpriteYSpeed_AA,X                 ;$01E9DC |
    CMP.w DATA_01E98B,Y                     ;$01E9DE |
    BNE .CODE_01E9E6                        ;$01E9E1 |
    INC.w Sprite_1534,X                     ;$01E9E3 |
.CODE_01E9E6:
    LDA.b SpriteXSpeed_B6,X                 ;$01E9E6 |
    PHA                                     ;$01E9E8 |
    LDY.w SpriteWillAppear_18BF             ;$01E9E9 |
    BNE +                                   ;$01E9EC |\
    LDA.w Layer1DXPos_17BD                  ;$01E9EE ||
    ASL                                     ;$01E9F1 ||
    ASL                                     ;$01E9F2 ||
    ASL                                     ;$01E9F3 ||
    CLC                                     ;$01E9F4 ||
    ADC.b SpriteXSpeed_B6,X                 ;$01E9F5 ||
    STA.b SpriteXSpeed_B6,X                 ;$01E9F7 |/
+   JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01E9F9 |
    PLA                                     ;$01E9FC |
    STA.b SpriteXSpeed_B6,X                 ;$01E9FD |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01E9FF |
    LDY.w Sprite_160E,X                     ;$01EA02 |
    LDA.b Frame_13                          ;$01EA05 |
    AND.b #$7F                              ;$01EA07 |
    ORA.w Sprite_151C,Y                     ;$01EA09 |
    BNE +                                   ;$01EA0C |\
    LDA.b #$20                              ;$01EA0E ||
    STA.w SpriteLava_1558,Y                 ;$01EA10 ||
    JSR try_throw_spiny_01EA21              ;$01EA13 ||
+   RTS                                     ;$01EA16 |/

thrown_spiny_x_speeds_01EA17:
    db $10,$F0

try_throw_spiny_01EA19:
    PHB
    PHK                                     ;$01EA1A |
    PLB                                     ;$01EA1B |
    JSR try_throw_spiny_01EA21              ;$01EA1C |
    PLB                                     ;$01EA1F |
    RTL                                     ;$01EA20 |

try_throw_spiny_01EA21:
    JSL find_free_spr_slot_02A9E4           ;$01EA21 |\
    BMI .return_01EA6F                      ;$01EA25 |/ return if no slot is available
    LDA.b #!StatusNormal_08                 ;$01EA27 |
    STA.w SpriteStatus_14C8,Y               ;$01EA29 |
    LDA.w SilverSwitchTimer_14AE            ;$01EA2C |
    CMP.b #$01                              ;$01EA2F |
    LDA.b #!SpinyFalling_14                 ;$01EA31 |
    BCC +                                   ;$01EA33 |\ spawn a coin if silver switch timer is set
    LDA.b #!Coin_21                         ;$01EA35 |/
+   STA.w SpriteNumber_9E,Y                 ;$01EA37 | initialize sprite:
    LDA.b SpriteXPosLow_E4,X                ;$01EA3A |
    STA.w SpriteXPosLow_E4,Y                ;$01EA3C |
    LDA.w SpriteXPosHigh_14E0,X             ;$01EA3F |
    STA.w SpriteXPosHigh_14E0,Y             ;$01EA42 |
    LDA.b SpriteYPosLow_D8,X                ;$01EA45 |
    STA.w SpriteYPosLow_D8,Y                ;$01EA47 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01EA4A |
    STA.w SpriteYPosHigh_14D4,Y             ;$01EA4D |
    PHX                                     ;$01EA50 |
    TYX                                     ;$01EA51 |
    JSL init_sprite_tables_07F7D2           ;$01EA52 |
    LDA.b #$D8                              ;$01EA56 |
    STA.b SpriteYSpeed_AA,X                 ;$01EA58 |
    JSR get_player_spr_relative_x_01AD30    ;$01EA5A |
    LDA.w thrown_spiny_x_speeds_01EA17,Y    ;$01EA5D |
    STA.b SpriteXSpeed_B6,X                 ;$01EA60 |
    LDA.b SpriteNumber_9E,X                 ;$01EA62 |
    CMP.b #!Coin_21                         ;$01EA64 |
    BNE +                                   ;$01EA66 |\ skip if not a Coin
    LDA.b #$02                              ;$01EA68 || otherwise set its YXPPCCCT
    STA.w SpriteYXPPCCCT_15F6,X             ;$01EA6A |/
+   TXY                                     ;$01EA6D |
    PLX                                     ;$01EA6E |
.return_01EA6F
    RTS                                     ;$01EA6F |

draw_yoshi_01EA70:
    LDX.w YoshiSlotMirror_18E2              ;$01EA70 |
    BEQ +                                   ;$01EA73 |
    STZ.w PlayerYOffset_188B                ;$01EA75 |
    STZ.w YoshiHasKey_191C                  ;$01EA78 |
    LDA.w CurrentSprite_15E9                ;$01EA7B |
    PHA                                     ;$01EA7E |
    DEX                                     ;$01EA7F |
    STX.w CurrentSprite_15E9                ;$01EA80 |
    PHB                                     ;$01EA83 |
    PHK                                     ;$01EA84 |
    PLB                                     ;$01EA85 |
    JSR .actually_draw_yoshi_01EA8F         ;$01EA86 | FIXME: better name
    PLB                                     ;$01EA89 |
    PLA                                     ;$01EA8A |
    STA.w CurrentSprite_15E9                ;$01EA8B |
+   RTL                                     ;$01EA8E |

.actually_draw_yoshi_01EA8F:
    LDA.w YoshiGrowingTimer_18E8            ;$01EA8F |
    ORA.w CutsceneID_13C6                   ;$01EA92 |
    BEQ .not_growing_01EA9A                 ;$01EA95 |
    JMP .growing_common_01EB48              ;$01EA97 |

.not_growing_01EA9A:
    STZ.w DuckingYoshi_18DC                 ;$01EA9A | reset Yoshi ducking status
    LDA.b SpritePhase_C2,X                  ;$01EA9D |
    CMP.b #$02                              ;$01EA9F |
    BCC .yoshi_running_01EAA7               ;$01EAA1 |
    LDA.b #$30                              ;$01EAA3 |
    BRA .set_running_animation_01EAB2       ;$01EAA5 |

.yoshi_running_01EAA7:
    LDY.b #$00                              ;$01EAA7 |
    LDA.b PlayerXSpeed_7B                   ;$01EAA9 | player x speed
    BEQ .reset_animation_timer_01EADF       ;$01EAAB |
    BPL .set_running_animation_01EAB2       ;$01EAAD |
    EOR.b #$FF                              ;$01EAAF |
    INC A                                   ;$01EAB1 |
.set_running_animation_01EAB2:
    LSR                                     ;$01EAB2 |
    LSR                                     ;$01EAB3 |
    LSR                                     ;$01EAB4 |
    LSR                                     ;$01EAB5 |
    TAY                                     ;$01EAB6 |
    LDA.b SpriteLock_9D                     ;$01EAB7 |
    BNE +                                   ;$01EAB9 |
    DEC.w SpriteAnimationTimer_1570,X       ;$01EABB |
    BPL +                                   ;$01EABE |
    LDA.w DATA_01EDF5,Y                     ;$01EAC0 |
    STA.w SpriteAnimationTimer_1570,X       ;$01EAC3 |
    DEC.w YoshiWalkingTimer_18AD            ;$01EAC6 |
    BPL +                                   ;$01EAC9 |
    LDA.b #$02                              ;$01EACB |
    STA.w YoshiWalkingTimer_18AD            ;$01EACD |
+   LDY.w YoshiWalkingTimer_18AD            ;$01EAD0 |
    LDA.w yoshi_walk_frames_01EDEE,Y        ;$01EAD3 |
    TAY                                     ;$01EAD6 |
    LDA.b SpritePhase_C2,X                  ;$01EAD7 |
    CMP.b #$02                              ;$01EAD9 |
    BCS .CODE_01EB2E                        ;$01EADB | running
    BRA .not_running_01EAE2                 ;$01EADD |

.reset_animation_timer_01EADF:
    STZ.w SpriteAnimationTimer_1570,X       ;$01EADF |
.not_running_01EAE2:
    LDA.b PlayerInAir_72                    ;$01EAE2 |
    BEQ +                                   ;$01EAE4 |
    LDY.b #$02                              ;$01EAE6 |
    LDA.b PlayerYSpeed_7D                   ;$01EAE8 |
    BPL +                                   ;$01EAEA |
    LDY.b #$05                              ;$01EAEC |
    BRA +                                   ;$01EAEE |

+   LDA.w SpriteTurnTimer_15AC,X            ;$01EAF0 |
    BEQ +                                   ;$01EAF3 |
    LDY.b #$03                              ;$01EAF5 |
+   LDA.b PlayerInAir_72                    ;$01EAF7 |
    BNE .player_in_air_01EB21               ;$01EAF9 |
    LDA.w Sprite_151C,X                     ;$01EAFB |
    BEQ .tongue_in_01EB0C                   ;$01EAFE |
    LDY.b #$07                              ;$01EB00 |
    LDA.b byetudlrHold_15                   ;$01EB02 |
    AND.b #!HeldUp_08                       ;$01EB04 | holding up
    BEQ +                                   ;$01EB06 |
    LDY.b #$06                              ;$01EB08 |
+   BRA .player_in_air_01EB21               ;$01EB0A |

.tongue_in_01EB0C:
    LDA.w YoshiDuckTimer_18AF               ;$01EB0C |
    BEQ .not_squatting_01EB16               ;$01EB0F |
    DEC.w YoshiDuckTimer_18AF               ;$01EB11 |
    BRA .yoshi_squatting_01EB1C             ;$01EB14 |

.not_squatting_01EB16:
    LDA.b byetudlrHold_15                   ;$01EB16 |
    AND.b #!HeldDown_04                     ;$01EB18 | holding down
    BEQ .player_in_air_01EB21               ;$01EB1A |
.yoshi_squatting_01EB1C:
    LDY.b #$04                              ;$01EB1C |
    INC.w DuckingYoshi_18DC                 ;$01EB1E | set squatting
.player_in_air_01EB21:
    LDA.b SpritePhase_C2,X                  ;$01EB21 |
    CMP.b #$01                              ;$01EB23 |
    BEQ .CODE_01EB2E                        ;$01EB25 |
    LDA.w Sprite_151C,X                     ;$01EB27 |\
    BNE .CODE_01EB2E                        ;$01EB2A || if standing still, without tongue out
    LDY.b #$04                              ;$01EB2C |/
.CODE_01EB2E
    LDA.w RidingYoshi_187A                  ;$01EB2E |
    BEQ +                                   ;$01EB31 |\ if riding Yoshi
    LDA.w SpriteInPipeMode_1419             ;$01EB33 || 
    CMP.b #$01                              ;$01EB36 ||
    BNE +                                   ;$01EB38 ||\ if entering an horizontal pipe
    LDA.b Frame_13                          ;$01EB3A |||
    AND.b #$08                              ;$01EB3C |||
    LSR                                     ;$01EB3E |||
    LSR                                     ;$01EB3F |||
    LSR                                     ;$01EB40 |||
    ADC.b #$08                              ;$01EB41 ||/
    TAY                                     ;$01EB43 |/
+   TYA                                     ;$01EB44 |
    STA.w SpriteAnimation_1602,X            ;$01EB45 | set animation frame
.growing_common_01EB48:
    LDA.b SpritePhase_C2,X                  ;$01EB48 |
    CMP.b #$01                              ;$01EB4A |
    BNE .not_mounted_01EB97                 ;$01EB4C |\ If mounted:
    LDY.w SpriteDir_157C,X                  ;$01EB4E || - adjust Yoshi positions
    LDA.b PlayerXPos_94                     ;$01EB51 || - make Yoshi able to appear in another room and overworld, with the same color
    CLC                                     ;$01EB53 || - possibly turn Yoshi around, making the player follow the direction
    ADC.w yoshi_position_x_01EDF1,Y         ;$01EB54 ||
    STA.b SpriteXPosLow_E4,X                ;$01EB57 ||
    LDA.b PlayerXPos_94+1                   ;$01EB59 ||
    ADC.w DATA_01EDF3,Y                     ;$01EB5B ||
    STA.w SpriteXPosHigh_14E0,X             ;$01EB5E ||
    LDY.w SpriteAnimation_1602,X            ;$01EB61 ||
    LDA.b PlayerYPos_96                     ;$01EB64 ||
    CLC                                     ;$01EB66 ||
    ADC.b #$10                              ;$01EB67 ||
    STA.b SpriteYPosLow_D8,X                ;$01EB69 ||
    LDA.b PlayerYPos_96+1                   ;$01EB6B ||
    ADC.b #$00                              ;$01EB6D ||
    STA.w SpriteYPosHigh_14D4,X             ;$01EB6F ||
    LDA.w DATA_01EDE4,Y                     ;$01EB72 ||
    STA.w PlayerYOffset_188B                ;$01EB75 ||
    LDA.b #$01                              ;$01EB78 ||
    LDY.w SpriteAnimation_1602,X            ;$01EB7A ||
    CPY.b #$03                              ;$01EB7D ||
    BNE +                                   ;$01EB7F ||
    INC A                                   ;$01EB81 || turn around
+   STA.w RidingYoshi_187A                  ;$01EB82 ||
    LDA.b #$01                              ;$01EB85 ||
    STA.w CarryYoshiLevels_0DC1             ;$01EB87 || can carry Yoshi over levels flag
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01EB8A ||
    STA.w YoshiColor_13C7                   ;$01EB8D || persist Yoshi color
    LDA.w SpriteDir_157C,X                  ;$01EB90 ||
    EOR.b #$01                              ;$01EB93 ||
    STA.b PlayerDir_76                      ;$01EB95 |/ make player face the same direction as Yoshi
.not_mounted_01EB97:
    LDA.b SpriteYXPPCCCT_64                 ;$01EB97 |
    PHA                                     ;$01EB99 |
    LDA.w RidingYoshi_187A                  ;$01EB9A |
    BEQ +                                   ;$01EB9D |\ skip Yoshi physics if:
    LDA.w SpriteInPipeMode_1419             ;$01EB9F || - mounted
    BEQ +                                   ;$01EBA2 || - entering a pipe
    LDA.w DrawYoshiInPipe_1405              ;$01EBA4 || - about to warp to another room
    BNE .skip_yoshi_physics_01EBB0          ;$01EBA7 ||
    LDA.b #!Priority1_10                    ;$01EBA9 ||
    STA.b SpriteYXPPCCCT_64                 ;$01EBAB ||
+   JSR handle_off_yoshi_01EE61             ;$01EBAD |/
.skip_yoshi_physics_01EBB0:
    PLA                                     ;$01EBB1 |
    STA.b SpriteYXPPCCCT_64                 ;$01EBB1 |
    RTS                                     ;$01EBB3 |

DATA_01EBB4:
    db $01,$FF,$01,$00,$FF,$00,$20,$E0
    db $0A,$0E

DATA_01EBBE:
    db $E8,$18

DATA_01EBC0:
    db $10,$F0

growing_ani_sequence_01EBC2:
    db $0C,$0B,$0C,$0B,$0A,$0B,$0A,$0B

main_yoshi_01EBCA:
    STZ.w PlayerIsFrozen_13FB               ;$01EBCA | Unfreeze the player (from berries)
    LDA.w YoshiHasWings_141E                ;$01EBCD |
    STA.w YoshiHasWingsGfx_1410             ;$01EBD0 |
    STZ.w YoshiHasWings_141E                ;$01EBD3 |
    STZ.w YoshiCanStomp_18E7                ;$01EBD6 |
    STZ.w Empty_191B                        ;$01EBD9 |
    LDA.w SpriteStatus_14C8,X               ;$01EBDC |
    CMP.b #!StatusNormal_08                 ;$01EBDF |\
    BEQ +                                   ;$01EBE1 || If Yoshi is dying, don't let Mario bring him to the next level,
    STZ.w CarryYoshiLevels_0DC1             ;$01EBE3 || and execute the dedicated Yoshi routine
    JMP handle_off_yoshi_01EE61             ;$01EBE6 |/

+   TXA                                     ;$01EBE9 |
    INC A                                   ;$01EBEA |
    STA.w YoshiSlot_18DF                    ;$01EBEB |
    LDA.w RidingYoshi_187A                  ;$01EBEE |
    BNE .check_hatch_yoshi_01EC04           ;$01EBF1 |
    JSR handle_sprite_offscreen_01AC31      ;$01EBF3 |
    LDA.w SpriteStatus_14C8,X               ;$01EBF6 |
    BNE .check_hatch_yoshi_01EC04           ;$01EBF9 |
    LDA.w YoshiHeavenFlag_1B95              ;$01EBFB |
    BNE +                                   ;$01EBFE |
    STZ.w CarryYoshiLevels_0DC1             ;$01EC00 |
+   RTS                                     ;$01EC03 |

.check_hatch_yoshi_01EC04:
    LDA.w RidingYoshi_187A                  ;$01EC04 |
    BEQ +                                   ;$01EC07 | Skip if:
    LDA.w SpriteInPipeMode_1419             ;$01EC09 | - mounted, entering a pipe
    BNE .game_running_01EC61                ;$01EC0C | - Yoshi able to lay an egg
+   LDA.w EggLaidTimer_18DE                 ;$01EC0E |
    BNE .game_running_01EC61                ;$01EC11 |
    LDA.w YoshiGrowingTimer_18E8            ;$01EC13 | skip if not growing
    BEQ .yoshi_not_growing_01EC4C           ;$01EC16 |\
    DEC.w YoshiGrowingTimer_18E8            ;$01EC18 || GLITCH: with many Yoshis, the timer decreases faster per frame
    STA.b SpriteLock_9D                     ;$01EC1B || Freeze game
    STA.w PlayerIsFrozen_13FB               ;$01EC1D ||
    CMP.b #$01                              ;$01EC20 || If Yoshi isn't done hatching yet, skip to continue running the animation
    BNE +                                   ;$01EC22 ||\
    STZ.b SpriteLock_9D                     ;$01EC24 ||| Unfreeze game
    STZ.w PlayerIsFrozen_13FB               ;$01EC26 |||
    LDY.w CurrentPlayer_0DB3                ;$01EC29 ||| Show Yoshi's spawn message if:
    LDA.w OWPlayerSubmap_1F11,Y             ;$01EC2C ||| - Yoshi's Island
    DEC A                                   ;$01EC2F ||| - first time
    ORA.w YoshiSavedFlag_0EF8               ;$01EC30 ||| - not title screen
    ORA.w OverworldOverride_0109            ;$01EC33 |||
    BNE +                                   ;$01EC36 |||\
    INC.w YoshiSavedFlag_0EF8               ;$01EC38 |||| Display Yoshi's spawn message
    LDA.b #!MessageYoshi_03                 ;$01EC3B |||/
    STA.w MessageBoxTrigger_1426            ;$01EC3D ||/
+   DEC A                                   ;$01EC40 ||
    LSR                                     ;$01EC41 ||
    LSR                                     ;$01EC42 ||
    LSR                                     ;$01EC43 ||
    TAY                                     ;$01EC44 ||
    LDA.w growing_ani_sequence_01EBC2,Y     ;$01EC45 ||
    STA.w SpriteAnimation_1602,X            ;$01EC48 || set growing animation frame
    RTS                                     ;$01EC4B |/

.yoshi_not_growing_01EC4C:
    LDA.b SpriteLock_9D                     ;$01EC4C |
    BEQ .game_running_01EC61                ;$01EC4E |
.mounted_player_relative_y_01EC50:
    LDY.w RidingYoshi_187A                  ;$01EC50 |
    BEQ +                                   ;$01EC53 |\
    LDY.b #$06                              ;$01EC55 || Offset the player's relative image on top of Yoshi
    STY.w PlayerYOffset_188B                ;$01EC57 |/
+   RTS                                     ;$01EC5A |

.egg_X_speeds_01EC5B:
    db $F0,$10

.egg_X_low_01EC5D:
    db $FA,$06

.egg_X_high_01EC5F:
    db $FF,$00

.game_running_01EC61:
    LDA.b PlayerInAir_72                    ;$01EC61 |
    BNE .do_not_lay_egg_01EC6A              ;$01EC63 |
    LDA.w EggLaidTimer_18DE                 ;$01EC65 |
    BNE .CODE_01EC6D                        ;$01EC68 |
.do_not_lay_egg_01EC6A:
    JMP .not_laying_egg_01ECE1              ;$01EC6A |

.CODE_01EC6D:
    DEC.w EggLaidTimer_18DE                 ;$01EC6D |
    CMP.b #$01                              ;$01EC70 |
    BNE .prepare_lay_egg_01EC78             ;$01EC72 |
    STZ.b SpriteLock_9D                     ;$01EC74 |
    BRA .do_not_lay_egg_01EC6A              ;$01EC76 |

.prepare_lay_egg_01EC78:
    INC.w PlayerIsFrozen_13FB               ;$01EC78 |
    JSR .mounted_player_relative_y_01EC50   ;$01EC7B |
    STY.b SpriteLock_9D                     ;$01EC7E |
    CMP.b #$02                              ;$01EC80 |
    BNE +                                   ;$01EC82 |
    JSL find_free_spr_slot_02A9E4           ;$01EC84 |
    BPL .lay_yoshi_egg_01EC8B               ;$01EC88 |
+   RTS                                     ;$01EC8A |

.lay_yoshi_egg_01EC8B:
    LDA.b #!StatusCarryable_09              ;$01EC8B |
    STA.w SpriteStatus_14C8,Y               ;$01EC8D |
    LDA.b #!YoshiEgg_2C                     ;$01EC90 |
    STA.w SpriteNumber_9E,Y                 ;$01EC92 |
    PHY                                     ;$01EC95 |
    PHY                                     ;$01EC96 |
    LDY.w SpriteDir_157C,X                  ;$01EC97 |
    STY $0F                                 ;$01EC9A |
    LDA.b SpriteXPosLow_E4,X                ;$01EC9C |
    CLC                                     ;$01EC9E |
    ADC.w .egg_X_low_01EC5D,Y               ;$01EC9F |
    PLY                                     ;$01ECA2 |
    STA.w SpriteXPosLow_E4,Y                ;$01ECA3 |
    LDY.w SpriteDir_157C,X                  ;$01ECA6 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01ECA9 |
    ADC.w .egg_X_high_01EC5F,Y              ;$01ECAC |
    PLY                                     ;$01ECAF |
    STA.w SpriteXPosHigh_14E0,Y             ;$01ECB0 |
    LDA.b SpriteYPosLow_D8,X                ;$01ECB3 |
    CLC                                     ;$01ECB5 |
    ADC.b #$08                              ;$01ECB6 |
    STA.w SpriteYPosLow_D8,Y                ;$01ECB8 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01ECBB |
    ADC.b #$00                              ;$01ECBE |
    STA.w SpriteYPosHigh_14D4,Y             ;$01ECC0 |
    PHX                                     ;$01ECC3 |
    TYX                                     ;$01ECC4 |
    JSL init_sprite_tables_07F7D2           ;$01ECC5 |
    LDY $0F                                 ;$01ECC9 |
    LDA.w .egg_X_speeds_01EC5B,Y            ;$01ECCB |
    STA.b SpriteXSpeed_B6,X                 ;$01ECCE |
    LDA.b #$F0                              ;$01ECD0 |
    STA.b SpriteYSpeed_AA,X                 ;$01ECD2 |
    LDA.b #$10                              ;$01ECD4 |
    STA.w SpritePlayerContact_154C,X        ;$01ECD6 |
    LDA.w YoshiEggSprite_18DA               ;$01ECD9 |
    STA.w Sprite_151C,X                     ;$01ECDC |
    PLX                                     ;$01ECDF |
    RTS                                     ;$01ECE0 |

.not_laying_egg_01ECE1:
    LDA.b SpritePhase_C2,X                  ;$01ECE1 |
    CMP.b #$01                              ;$01ECE3 |
    BNE .unmounted_yoshi_physics_01ECEA     ;$01ECE5 |
    JMP .mounted_physics_01ED70             ;$01ECE7 |

.unmounted_yoshi_physics_01ECEA:
    JSR update_sprite_pos_019032            ;$01ECEA |
    JSR is_on_ground_01800E                 ;$01ECED |
    BEQ +                                   ;$01ECF0 |\
    JSR set_some_y_speed_019A04             ;$01ECF2 || if Yoshi is on the ground
    LDA.b SpritePhase_C2,X                  ;$01ECF5 ||
    CMP.b #$02                              ;$01ECF7 ||
    BCS +                                   ;$01ECF9 |\
    STZ.b SpriteXSpeed_B6,X                 ;$01ECFB || if Yoshi is also normal, hop
    LDA.b #$F0                              ;$01ECFD || 
    STA.b SpriteYSpeed_AA,X                 ;$01ECFF |/
+   JSR update_direction_019A15             ;$01ED01 |
    JSR is_touching_obj_side_018008         ;$01ED04 |
    BEQ +                                   ;$01ED07 |\ if hitting wall, turn around
    JSR flip_sprite_dir_0190A2              ;$01ED09 |/
+   LDA.b #$04                              ;$01ED0C |
    CLC                                     ;$01ED0E |
    ADC.b SpriteXPosLow_E4,X                ;$01ED0F |
    STA $04                                 ;$01ED11 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01ED13 |
    ADC.b #$00                              ;$01ED16 |
    STA $0A                                 ;$01ED18 |
    LDA.b #$13                              ;$01ED1A |
    CLC                                     ;$01ED1C |
    ADC.b SpriteYPosLow_D8,X                ;$01ED1D |
    STA $05                                 ;$01ED1F |
    LDA.w SpriteYPosHigh_14D4,X             ;$01ED21 |
    ADC.b #$00                              ;$01ED24 |
    STA $0B                                 ;$01ED26 |
    LDA.b #$08                              ;$01ED28 |
    STA $07                                 ;$01ED2A |
    STA $06                                 ;$01ED2C |
    JSL get_mario_hitbox_03B664             ;$01ED2E |
    JSL check_for_contact_03B72B            ;$01ED32 |
    BCC .mounted_physics_01ED70             ;$01ED36 |\ branch if:
    LDA.b PlayerInAir_72                    ;$01ED38 || - player is not in air
    BEQ .mounted_physics_01ED70             ;$01ED3A || - player is carrying something
    LDA.w CarryingFlag_1470                 ;$01ED3C || - already mounted
    ORA.w RidingYoshi_187A                  ;$01ED3F || - player is going up
    BNE .mounted_physics_01ED70             ;$01ED42 ||
    LDA.b PlayerYSpeed_7D                   ;$01ED44 ||
    BMI .mounted_physics_01ED70             ;$01ED46 ||
; mount Yoshi                                        ||
    LDY.b #$01                              ;$01ED48 ||\
    JSR adjust_player_y_on_yoshi_01EDCE     ;$01ED4A |||
    STZ.b PlayerXSpeed_7B                   ;$01ED4D |||
    STZ.b PlayerYSpeed_7D                   ;$01ED4F |||
    LDA.b #$0C                              ;$01ED51 |||
    STA.w YoshiDuckTimer_18AF               ;$01ED53 |||
    LDA.b #$01                              ;$01ED56 |||
    STA.b SpritePhase_C2,X                  ;$01ED58 |||
    LDA.b #!SFXYoshiDrumOn_02               ;$01ED5A |||
    STA.w SPCIO1_1DFA                       ;$01ED5C |||
    LDA.b #!SFXMountYoshi_1F                ;$01ED5F |||
    STA.w SPCIO3_1DFC                       ;$01ED61 |||
    JSL disabled_add_smoke_rt_028BB0        ;$01ED64 |||
    LDA.b #$20                              ;$01ED68 |||
    STA.w Sprite_163E,X                     ;$01ED6A |||
    INC.w SpriteStompCounter_1697           ;$01ED6D |/
.mounted_physics_01ED70:
    LDA.b SpritePhase_C2,X                  ;$01ED70 |
    CMP.b #$01                              ;$01ED72 |
    BNE ..return_01EDCB                     ;$01ED74 |\ if not mounted, return
    JSR yoshi_sprites_interaction_01F622    ;$01ED76 ||
    LDA.b byetudlrHold_15                   ;$01ED79 ||
    AND.b #!HeldSides_03                    ;$01ED7B ||
    BEQ +                                   ;$01ED7D ||\ if pressing left or right,
    DEC A                                   ;$01ED7F ||| try to turn around
    CMP.w SpriteDir_157C,X                  ;$01ED80 |||
    BEQ +                                   ;$01ED83 |||
    LDA.w SpriteTurnTimer_15AC,X            ;$01ED85 |||
    ORA.w Sprite_151C,X                     ;$01ED88 |||
    ORA.w DuckingYoshi_18DC                 ;$01ED8B |||
    BNE +                                   ;$01ED8E |||\
    LDA.b #$10                              ;$01ED90 |||/
    STA.w SpriteTurnTimer_15AC,X            ;$01ED92 ||/
+   LDA.w PBalloonFlag_13F3                 ;$01ED95 ||
    BNE +                                   ;$01ED98 ||\ if just pressed A or has a P-Balloon
    BIT.b axlr0000Press_18                  ;$01ED9A ||| dismount
    BPL ..return_01EDCB                     ;$01ED9C ||/
; dismount Yoshi:                                    ||
+   LDA.b #$02                              ;$01ED9E ||
    STA.w SpriteDisableTimer_1FE2,X         ;$01EDA0 ||
    STZ.b SpritePhase_C2,X                  ;$01EDA3 || normal phase
    LDA.b #!SFXYoshiDrumOff_03              ;$01EDA5 ||
    STA.w SPCIO1_1DFA                       ;$01EDA7 ||
    STZ.w CarryYoshiLevels_0DC1             ;$01EDAA ||
    LDA.b PlayerXSpeed_7B                   ;$01EDAD ||
    STA.b SpriteXSpeed_B6,X                 ;$01EDAF || set Yoshi X speed same as player's
    LDA.b #$A0                              ;$01EDB1 ||
    LDY.b PlayerInAir_72                    ;$01EDB3 ||
    BNE +                                   ;$01EDB5 ||\
    JSR get_player_spr_relative_x_01AD30    ;$01EDB7 ||| set spinjump dismount
    LDA.w DATA_01EBC0,Y                     ;$01EDBA ||| however, this does not set the spin jump flag $140D
    STA.b PlayerXSpeed_7B                   ;$01EDBD ||| which is set by $D646 and can be bypassed sometimes
    LDA.b #$C0                              ;$01EDBF ||/
+   STA.b PlayerYSpeed_7D                   ;$01EDC1 ||
    STZ.w RidingYoshi_187A                  ;$01EDC3 ||
    STZ.b SpriteYSpeed_AA,X                 ;$01EDC6 ||
    JSR adjust_player_y_off_yoshi_01EDCC    ;$01EDC8 |/
..return_01EDCB:
    RTS                                     ;$01EDCB |

adjust_player_y_off_yoshi_01EDCC:
    LDY.b #$00                              ;$01EDCC | offset Mario from Yoshi's Y position when mounting/dismounting
adjust_player_y_on_yoshi_01EDCE:
    LDA.b SpriteYPosLow_D8,X                ;$01EDCE |
    SEC                                     ;$01EDD0 |
    SBC.w .yoshi_offset_distance_01EDE2,Y   ;$01EDD1 |
    STA.b PlayerYPos_96                     ;$01EDD4 | Offset player accordingly
    STA.b PlayerYPosMirror_D3               ;$01EDD6 | also change the old Y position
    LDA.w SpriteYPosHigh_14D4,X             ;$01EDD8 |
    SBC.b #$00                              ;$01EDDB |
    STA.b PlayerYPos_96+1                   ;$01EDDD |
    STA.b PlayerYPosMirror_D3+1             ;$01EDDF |
    RTS                                     ;$01EDE1 |

.yoshi_offset_distance_01EDE2:
    db $04,$10

DATA_01EDE4:
    db $06,$05,$05,$05,$0A,$05,$05,$0A
    db $0A,$0B

yoshi_walk_frames_01EDEE:
    db $02,$01,$00

yoshi_position_x_01EDF1:
    db $02,$FE

DATA_01EDF3:
    db $00,$FF

DATA_01EDF5:
    db $03,$02,$01,$00

yoshi_head_tiles_01EDF9:
    db $00,$01,$02,$03,$02,$10,$04,$05
    db $00,$00,$FF,$FF,$00

yoshi_body_tiles_01EE06:
    db $06,$07,$08,$09,$0A,$0B,$06,$0C
    db $0A,$0D,$0E,$0F,$0C

yoshi_head_disp_x_01EE13:
    db $0A,$09,$0A,$06,$0A,$0A,$0A,$10
    db $0A,$0A,$00,$00,$0A,$F6,$F7,$F6
    db $FA,$F6,$F6,$F6,$F0,$F6,$F6,$00
    db $00,$F6

DATA_01EE2D:
    db $00,$00,$00,$00,$00,$00,$00,$00
    db $00,$00,$00,$00,$00,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$00
    db $00,$FF

yoshi_position_y_01EE47:
    db $00,$01,$01,$00,$04,$00,$00,$04
    db $03,$03,$00,$00,$04

yoshi_head_disp_y_01EE54:
    db $00,$00,$01,$00,$00,$00,$00,$08
    db $00,$00,$00,$00,$05

handle_off_yoshi_01EE61:
    LDA.w SpriteAnimation_1602,X            ;$01EE61 |
    PHA                                     ;$01EE64 |
    LDY.w SpriteTurnTimer_15AC,X            ;$01EE65 |
    CPY.b #$08                              ;$01EE68 |
    BNE +                                   ;$01EE6A |
    LDA.w SpriteInPipeMode_1419             ;$01EE6C |
    ORA.b SpriteLock_9D                     ;$01EE6F |
    BNE +                                   ;$01EE71 |
    LDA.w SpriteDir_157C,X                  ;$01EE73 |
    STA.b PlayerDir_76                      ;$01EE76 |
    EOR.b #$01                              ;$01EE78 |
    STA.w SpriteDir_157C,X                  ;$01EE7A |
+   LDA.w SpriteInPipeMode_1419             ;$01EE7D |
    BMI +                                   ;$01EE80 |
    CMP.b #$02                              ;$01EE82 |
    BNE +                                   ;$01EE84 |
    INC A                                   ;$01EE86 |
    STA.w SpriteAnimation_1602,X            ;$01EE87 |
+   JSR process_yoshi_head_01EF18           ;$01EE8A |
    LDY $0E                                 ;$01EE8D |
    LDA.w $0302,Y                           ;$01EE8F |
    STA $00                                 ;$01EE92 |
    STZ $01                                 ;$01EE94 |
    LDA.b #$06                              ;$01EE96 |
    STA.w $0302,Y                           ;$01EE98 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01EE9B |
    LDA.w $0302,Y                           ;$01EE9E |
    STA $02                                 ;$01EEA1 |
    STZ $03                                 ;$01EEA3 |
    LDA.b #$08                              ;$01EEA5 |
    STA.w $0302,Y                           ;$01EEA7 |
    REP #$20                                ;$01EEAA | A->16
    LDA $00                                 ;$01EEAC |
    ASL                                     ;$01EEAE |
    ASL                                     ;$01EEAF |
    ASL                                     ;$01EEB0 |
    ASL                                     ;$01EEB1 |
    ASL                                     ;$01EEB2 |
    CLC                                     ;$01EEB3 |
    ADC.w #$8500                            ;$01EEB4 |
    STA.w DynGfxTilePtr_0D85+6              ;$01EEB7 | set Yoshi tiles
    CLC                                     ;$01EEBA |
    ADC.w #$0200                            ;$01EEBB |
    STA.w DynGfxTilePtr_0D85+16             ;$01EEBE | set Yoshi tiles
    LDA $02                                 ;$01EEC1 |
    ASL                                     ;$01EEC3 |
    ASL                                     ;$01EEC4 |
    ASL                                     ;$01EEC5 |
    ASL                                     ;$01EEC6 |
    ASL                                     ;$01EEC7 |
    CLC                                     ;$01EEC8 |
    ADC.w #$8500                            ;$01EEC9 |
    STA.w DynGfxTilePtr_0D85+8              ;$01EECC | set Yoshi tiles
    CLC                                     ;$01EECF |
    ADC.w #$0200                            ;$01EED0 |
    STA.w DynGfxTilePtr_0D85+18             ;$01EED3 | set Yoshi tiles
    SEP #$20                                ;$01EED6 | A->8
    PLA                                     ;$01EED8 |
    STA.w SpriteAnimation_1602,X            ;$01EED9 |
    JSR process_yoshi_tongue_01F0A2         ;$01EEDC |
    LDA.w YoshiHasWingsGfx_1410             ;$01EEDF |
    CMP.b #$02                              ;$01EEE2 |
    BCC .return_01EF17                      ;$01EEE4 | if Yoshi does not have wings, return
;Draw Yoshi Wings:
    LDA.w RidingYoshi_187A                  ;$01EEE6 |
    BEQ .not_flying_01EF13                  ;$01EEE9 | just draw the wings if not on Yoshi
    LDA.b PlayerInAir_72                    ;$01EEEB |
    BNE .wings_flying_01EF00                ;$01EEED |\
    LDA.b PlayerXSpeed_7B                   ;$01EEEF ||
    BPL +                                   ;$01EEF1 ||
    EOR.b #$FF                              ;$01EEF3 ||
    INC A                                   ;$01EEF5 ||
+   CMP.b #$28                              ;$01EEF6 ||
    LDA.b #$01                              ;$01EEF8 || If Mario's X speed is
    BCS .not_flying_01EF13                  ;$01EEFA ||  <  40: draw closed wings
    LDA.b #$00                              ;$01EEFC ||  >= 40: draw open wings
    BRA .not_flying_01EF13                  ;$01EEFE |/

.wings_flying_01EF00:
    LDA.b Frame_14                          ;$01EF00 |
    LSR                                     ;$01EF02 |
    LSR                                     ;$01EF03 |
    LDY.b PlayerYSpeed_7D                   ;$01EF04 | A = $14/4 Y = player Y speed
    BMI +                                   ;$01EF06 |
    LSR                                     ;$01EF08 |
    LSR                                     ;$01EF09 |
+   AND.b #$01                              ;$01EF0A |
    BNE .not_flying_01EF13                  ;$01EF0C |\
    LDY.b #!SFXYoshiTongue_21               ;$01EF0E || play Yoshi's flying sound
    STY.w SPCIO3_1DFC                       ;$01EF10 |/
.not_flying_01EF13:
    JSL draw_yoshi_wings_02BB23             ;$01EF13 |
.return_01EF17:
    RTS                                     ;$01EF17 |

; Calculate OAM values for Yoshi's head
; Sets the animation frame and index to the OAM table
; Sets offscreen flags
; Sets $185E
; If Yoshi is eating a berry, generate its tile and perform the berry-eating side effect.
process_yoshi_head_01EF18:
    LDY.w SpriteAnimation_1602,X            ;$01EF18 |
    STY.w YoshiAnimationMirror_185E         ;$01EF1B |
    LDA.w yoshi_head_tiles_01EDF9,Y         ;$01EF1E |
    STA.w SpriteAnimation_1602,X            ;$01EF21 |
    STA $0F                                 ;$01EF24 |
    LDA.b SpriteYPosLow_D8,X                ;$01EF26 |
    PHA                                     ;$01EF28 |
    CLC                                     ;$01EF29 |
    ADC.w yoshi_position_y_01EE47,Y         ;$01EF2A |
    STA.b SpriteYPosLow_D8,X                ;$01EF2D | temporarilly shift Yoshi's Y position
    LDA.w SpriteYPosHigh_14D4,X             ;$01EF2F |
    PHA                                     ;$01EF32 |
    ADC.b #$00                              ;$01EF33 |
    STA.w SpriteYPosHigh_14D4,X             ;$01EF35 |
    TYA                                     ;$01EF38 |
    LDY.w SpriteDir_157C,X                  ;$01EF39 |
    BEQ +                                   ;$01EF3C |
    CLC                                     ;$01EF3E |
    ADC.b #$0D                              ;$01EF3F |
+   TAY                                     ;$01EF41 |
    LDA.b SpriteXPosLow_E4,X                ;$01EF42 |
    PHA                                     ;$01EF44 |
    CLC                                     ;$01EF45 |
    ADC.w yoshi_head_disp_x_01EE13,Y        ;$01EF46 |
    STA.b SpriteXPosLow_E4,X                ;$01EF49 | temporarilly shift Yoshi's X position
    LDA.w SpriteXPosHigh_14E0,X             ;$01EF4B |
    PHA                                     ;$01EF4E |
    ADC.w DATA_01EE2D,Y                     ;$01EF4F |
    STA.w SpriteXPosHigh_14E0,X             ;$01EF52 |
    LDA.w SpriteOAMIndex_15EA,X             ;$01EF55 |
    PHA                                     ;$01EF58 |
    LDA.w SpriteTurnTimer_15AC,X            ;$01EF59 |
    ORA.w SpriteInPipeMode_1419             ;$01EF5C |
    BEQ +                                   ;$01EF5F |
    LDA.b #$04                              ;$01EF61 |
    STA.w SpriteOAMIndex_15EA,X             ;$01EF63 |
+   LDA.w SpriteOAMIndex_15EA,X             ;$01EF66 |
    STA $0E                                 ;$01EF69 |
    JSR draw_16x16_sprite_019F0D            ;$01EF6B |
    PHX                                     ;$01EF6E |
    LDY.w SpriteOAMIndex_15EA,X             ;$01EF6F |
    LDX.w YoshiAnimationMirror_185E         ;$01EF72 |
    LDA.w $0301,Y                           ;$01EF75 |
    CLC                                     ;$01EF78 |
    ADC.w yoshi_head_disp_y_01EE54,X        ;$01EF79 |
    STA.w $0301,Y                           ;$01EF7C |
    PLX                                     ;$01EF7F |
    PLA                                     ;$01EF80 |
    CLC                                     ;$01EF81 |
    ADC.b #$04                              ;$01EF82 |
    STA.w SpriteOAMIndex_15EA,X             ;$01EF84 |
    PLA                                     ;$01EF87 |
    STA.w SpriteXPosHigh_14E0,X             ;$01EF88 |
    PLA                                     ;$01EF8B |
    STA.b SpriteXPosLow_E4,X                ;$01EF8C | restore Yoshi's X position
    LDY.w YoshiAnimationMirror_185E         ;$01EF8E |
    LDA.w yoshi_body_tiles_01EE06,Y         ;$01EF91 |
    STA.w SpriteAnimation_1602,X            ;$01EF94 |
    LDA.b SpriteYPosLow_D8,X                ;$01EF97 |
    CLC                                     ;$01EF99 |
    ADC.b #$10                              ;$01EF9A |
    STA.b SpriteYPosLow_D8,X                ;$01EF9C |
    BCC +                                   ;$01EF9E |
    INC.w SpriteYPosHigh_14D4,X             ;$01EFA0 |
+   JSR draw_16x16_sprite_019F0D            ;$01EFA3 |
    PLA                                     ;$01EFA6 |
    STA.w SpriteYPosHigh_14D4,X             ;$01EFA7 | restore Yoshi's Y position
    PLA                                     ;$01EFAA |
    STA.b SpriteYPosLow_D8,X                ;$01EFAB |
    LDY $0E                                 ;$01EFAD |
    LDA $0F                                 ;$01EFAF |
    BPL +                                   ;$01EFB1 |
    LDA.b #$F0                              ;$01EFB3 |
    STA.w $0301,Y                           ;$01EFB5 |
+   LDA.b SpritePhase_C2,X                  ;$01EFB8 |
    BNE .mounted_or_running_01EFC6          ;$01EFBA |
    LDA.b Frame_14                          ;$01EFBC | when hopping,
    AND.b #$30                              ;$01EFBE | open mouth during some frames
    BNE .treat_as_mounted_01EFDB            ;$01EFC0 |
    LDA.b #$2A                              ;$01EFC2 | 2A: open mouth
    BRA .treat_as_not_mounted_01EFFA        ;$01EFC4 |

.mounted_or_running_01EFC6:
    CMP.b #$02                              ;$01EFC6 |
    BNE .treat_as_mounted_01EFDB            ;$01EFC8 |\
    LDA.w Sprite_151C,X                     ;$01EFCA ||
    ORA.w CutsceneID_13C6                   ;$01EFCD ||
    BNE .treat_as_mounted_01EFDB            ;$01EFD0 || when yoshi is able to release the tongue just before being hurt
    LDA.b Frame_14                          ;$01EFD2 ||
    AND.b #$10                              ;$01EFD4 ||
    BEQ .not_releasing_tongue_01EFFD        ;$01EFD6 ||
    BRA .close_eyes_01EFF8                  ;$01EFD8 |/

.return_01EFDA:
    RTS                                     ;$01EFDA |

.treat_as_mounted_01EFDB: ;; TODO check
    LDA.w Sprite_1594,X                     ;$01EFDB |
    CMP.b #$03                              ;$01EFDE |
    BEQ .spitting_01EFEE                    ;$01EFE0 |
    LDA.w Sprite_151C,X                     ;$01EFE2 |
    BEQ .tongue_in_01EFF3                   ;$01EFE5 |
    LDA.w $0302,Y                           ;$01EFE7 |
    CMP.b #$24                              ;$01EFEA | 24: open mouth, ducking
    BEQ .tongue_in_01EFF3                   ;$01EFEC |
.spitting_01EFEE:
    LDA.b #$2A                              ;$01EFEE | 2A: open mouth
    STA.w $0302,Y                           ;$01EFF0 |
.tongue_in_01EFF3:
    LDA.w YoshiStartEatTimer_18AE           ;$01EFF3 |
    BEQ .not_releasing_tongue_01EFFD        ;$01EFF6 |
.close_eyes_01EFF8:
    LDA.b #$0C                              ;$01EFF8 | 0C: closed eyes, about to open mouth
.treat_as_not_mounted_01EFFA:
    STA.w $0302,Y                           ;$01EFFA |
.not_releasing_tongue_01EFFD:
    LDA.w SpriteSprContact_1564,X           ;$01EFFD |
    LDY.w YoshiSwallowTimer_18AC            ;$01F000 | Timer on when Yoshi will swallow the sprite in his mouth
    BEQ .no_sprite_in_mouth_01F00F          ;$01F003 |
    CPY.b #$26                              ;$01F005 |
    BCS .swallow_sprite_OAM_01F038          ;$01F007 |
    LDA.b Frame_14                          ;$01F009 | about to swallow a sprite
    AND.b #$18                              ;$01F00B |
    BNE .swallow_sprite_OAM_01F038          ;$01F00D | show normal mouth during some frames
.no_sprite_in_mouth_01F00F:
    LDA.w SpriteSprContact_1564,X           ;$01F00F |
    CMP.b #$00                              ;$01F012 |
    BEQ .return_01EFDA                      ;$01F014 |
    LDY.b #$00                              ;$01F016 | 00: default mouth
    CMP.b #$0F                              ;$01F018 |
    BCC .set_OAM_01F03A                     ;$01F01A |
    CMP.b #$1C                              ;$01F01C |
    BCC .swallow_sprite_OAM_01F038          ;$01F01E | if timer is more than #$1C, freeze
    BNE .frozen_swallowing_berry_01F02F     ;$01F020 |\
    LDA $0E                                 ;$01F022 || when timer reaches #$1C
    PHA                                     ;$01F024 || swallow berry tile
    JSL generate_tree_tile_02D1F3           ;$01F025 ||
    JSR process_eaten_berry_01F0D3          ;$01F029 ||
    PLA                                     ;$01F02C ||
    STA $0E                                 ;$01F02D |/
.frozen_swallowing_berry_01F02F:
    INC.w PlayerIsFrozen_13FB               ;$01F02F |
    LDA.b #$00                              ;$01F032 |
    LDY.b #$2A                              ;$01F034 | 2A: eating berry
    BRA .set_OAM_01F03A                     ;$01F036 |

.swallow_sprite_OAM_01F038:
    LDY.b #$04                              ;$01F038 | 04: sprite in mouth or swallowing sprite
.set_OAM_01F03A:
    PHA                                     ;$01F03A |
    TYA                                     ;$01F03B |
    LDY $0E                                 ;$01F03C |
    STA.w $0302,Y                           ;$01F03E |
    PLA                                     ;$01F041 |
    CMP.b #$0F                              ;$01F042 |
    BCS .return_01F0A0                      ;$01F044 |
    CMP.b #$05                              ;$01F046 |
    BCC .return_01F0A0                      ;$01F048 |
    SBC.b #$05                              ;$01F04A |
    LDY.w SpriteDir_157C,X                  ;$01F04C |
    BEQ +                                   ;$01F04F |
    CLC                                     ;$01F051 |
    ADC.b #$0A                              ;$01F052 |
+   LDY.w SpriteAnimation_1602,X            ;$01F054 |
    CPY.b #$0A                              ;$01F057 |
    BNE +                                   ;$01F059 |
    CLC                                     ;$01F05B |
    ADC.b #$14                              ;$01F05C |
+   STA $02                                 ;$01F05E |
    JSR is_spr_offscreen_0180CB             ;$01F060 |
    BNE .return_01F0A0                      ;$01F063 |
    LDA.b SpriteXPosLow_E4,X                ;$01F065 | set remaining OAM
    SEC                                     ;$01F067 |
    SBC.b Layer1XPos_1A                     ;$01F068 |
    STA $00                                 ;$01F06A |
    LDA.b SpriteYPosLow_D8,X                ;$01F06C |
    SEC                                     ;$01F06E |
    SBC.b Layer1YPos_1C                     ;$01F06F |
    STA $01                                 ;$01F071 |
    PHX                                     ;$01F073 |
    LDX $02                                 ;$01F074 |
    LDA $00                                 ;$01F076 |
    CLC                                     ;$01F078 |
    ADC.l DATA_03C176,X                     ;$01F079 |
    STA.w $0300                             ;$01F07D |
    LDA $01                                 ;$01F080 |
    CLC                                     ;$01F082 |
    ADC.l DATA_03C19E,X                     ;$01F083 |
    STA.w $0301                             ;$01F087 |
    LDA.b #$3F                              ;$01F08A |
    STA.w $0302                             ;$01F08C |
    PLX                                     ;$01F08F |
    LDY.w SpriteOAMIndex_15EA,X             ;$01F090 |
    LDA.w $0303,Y                           ;$01F093 |
    ORA.b #$01                              ;$01F096 |
    STA.w $0303                             ;$01F098 |
    LDA.b #$00                              ;$01F09B |
    STA.w OAMTileSize_0420+$40              ;$01F09D | $0460
.return_01F0A0:
    RTS                                     ;$01F0A0 |

return_01F0A1:
    RTS                                     ;$01F0A1 |

process_yoshi_tongue_01F0A2:
    LDA.b SpritePhase_C2,X                  ;$01F0A2 |
    CMP.b #$01                              ;$01F0A4 |
    BNE +                                   ;$01F0A6 |\
    JSL try_auto_eat_berry_02D0D4           ;$01F0A8 |/
+   LDA.w YoshiHasWingsGfx_1410             ;$01F0AC |
    CMP.b #$01                              ;$01F0AF | would mean that the player with a fire flower powerup can shoot fireballs while on Yoshi
    BEQ return_01F0A1                       ;$01F0B1 | (never occurs in the game)
    LDA.w YoshiTongueTimer_14A3             ;$01F0B3 | A timer for Yoshi's tongue stretching out
    CMP.b #$10                              ;$01F0B6 |
    BNE +                                   ;$01F0B8 |\
    LDA.w YoshiStartEatTimer_18AE           ;$01F0BA ||
    BNE +                                   ;$01F0BD || if not set yet
    LDA.b #$06                              ;$01F0BF || prepare Yoshi's tongue to come out after the player hits him
    STA.w YoshiStartEatTimer_18AE           ;$01F0C1 |/
+   LDA.w Sprite_1594,X                     ;$01F0C4 |
    JSL execute_pointer_0086DF              ;$01F0C7 |

.mouth_routine_pointers_01F0CB:
    dw normal_mouth_01F14B                  ;$01F0CB | 0
    dw extending_tongue_01F314              ;$01F0CD | 1
    dw retracting_tongue_01F332             ;$01F0CF | 2
    dw spitting_01F12E                      ;$01F0D1 | 3

process_eaten_berry_01F0D3:
    LDA.b #!SFXYoshiGulp_06                 ;$01F0D3 |
    STA.w SPCIO0_1DF9                       ;$01F0D5 | play Yoshi gulp sound
    JSL collect_1_coin_05B34A               ;$01F0D8 |
    LDA.w EatenBerryType_18D6               ;$01F0DC |
    BEQ .return_01F12D                      ;$01F0DF | if swallowing a Coin Berry, return
    STZ.w EatenBerryType_18D6               ;$01F0E1 |
    CMP.b #$01                              ;$01F0E4 |
    BNE .green_pink_berry_01F0F9            ;$01F0E6 |\
    INC.w RedBerriesEaten_18D4              ;$01F0E8 || Red Berry:
    LDA.w RedBerriesEaten_18D4              ;$01F0EB ||
    CMP.b #$0A                              ;$01F0EE ||
    BNE .return_01F12D                      ;$01F0F0 ||
    STZ.w RedBerriesEaten_18D4              ;$01F0F2 || if ate 10 berries
    LDA.b #$74                              ;$01F0F5 || prepare to lay a Mushroom egg
    BRA .prepare_egg_type_01F125            ;$01F0F7 |/

.green_pink_berry_01F0F9:
    CMP.b #$03                              ;$01F0F9 |
    BNE .pink_berry_01F116                  ;$01F0FB |
    LDA.b #!SFXCorrect_29                   ;$01F0FD | Green Berry:
    STA.w SPCIO3_1DFC                       ;$01F0FF | - play Correct sound
    LDA.w InGameTimerTens_0F32              ;$01F102 | - increase clock
    CLC                                     ;$01F105 |
    ADC.b #$02                              ;$01F106 |
    CMP.b #$0A                              ;$01F108 |
    BCC +                                   ;$01F10A |
    SBC.b #$0A                              ;$01F10C |
    INC.w InGameTimerHundreds_0F31          ;$01F10E |
+   STA.w InGameTimerTens_0F32              ;$01F114 |
    BRA .return_01F12D                      ;$01F114 |

.pink_berry_01F116:
    INC.w PinkBerriesEaten_18D5             ;$01F116 |
    LDA.w PinkBerriesEaten_18D5             ;$01F119 |
    CMP.b #$02                              ;$01F11C |
    BNE .return_01F12D                      ;$01F11E |
    STZ.w PinkBerriesEaten_18D5             ;$01F120 | if ate 2 berries
    LDA.b #$6A                              ;$01F123 | prepare to lay a Coin Game Cloud egg
.prepare_egg_type_01F125:
    STA.w YoshiEggSprite_18DA               ;$01F125 |
    LDY.b #$20                              ;$01F128 |
    STY.w EggLaidTimer_18DE                 ;$01F12A |
.return_01F12D:
    RTS                                     ;$01F12D |

spitting_01F12E:
    LDA.w SpriteLava_1558,X                 ;$01F12E |
    BNE +                                   ;$01F131 |\ After spitting
    STZ.w Sprite_1594,X                     ;$01F133 |/ emporarily disable tongue before returning to normal
+   RTS                                     ;$01F136 |

yoshi_shell_ability_01F137:
    db $00,$00,$01,$02,$00,$00,$01,$02
    db $01,$01,$01,$03,$02,$02

yoshi_ability_index_01F145:
    db $03,$02,$02,$03,$01,$00

normal_mouth_01F14B:
    LDA.w YoshiHeavenFlag_1B95              ;$01F14B |
    BEQ +                                   ;$01F14E |\ if Yoshi went to the Sky Levels
    LDA.b #$02                              ;$01F150 || set the wings
    STA.w YoshiHasWings_141E                ;$01F152 |/
+   LDA.w YoshiSwallowTimer_18AC            ;$01F155 |
    BEQ .try_swallow_sprite_01F1A2          ;$01F158 |\ if Yoshi has a sprite on mouth:
    LDY.w Sprite_160E,X                     ;$01F15A ||
    LDA.w SpriteNumber_9E,Y                 ;$01F15D ||
    CMP.b #!Key_80                          ;$01F160 || if Yoshi has a Key on mouth
    BNE +                                   ;$01F162 ||
    INC.w YoshiHasKey_191C                  ;$01F164 || set the Key on mouth flag
+   CMP.b #!BobOmb_0D                       ;$01F169 ||
    BCS .try_swallow_sprite_01F1A2          ;$01F169 ||\
    PHY                                     ;$01F16B ||| for sprite numbers 00 to 0D (Bob-Omb):
    LDA.w SpriteMisc_187B,Y                 ;$01F16C |||
    CMP.b #$01                              ;$01F16F |||
    LDA.b #$03                              ;$01F171 |||
    BCS +                                   ;$01F173 |||\ if sprite has the Disco Shell flag
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01F175 ||||
    LSR                                     ;$01F178 ||||
    AND.b #$07                              ;$01F179 ||||
    TAY                                     ;$01F17B ||||
    LDA.w yoshi_ability_index_01F145,Y      ;$01F17C ||||
    ASL                                     ;$01F17F ||||
    ASL                                     ;$01F180 ||||
    STA $00                                 ;$01F181 ||||
    PLY                                     ;$01F183 ||||
    PHY                                     ;$01F184 ||||
    LDA.w SpriteYXPPCCCT_15F6,Y             ;$01F185 ||||
    LSR                                     ;$01F188 ||||
    AND.b #$07                              ;$01F189 ||||
    TAY                                     ;$01F18B ||||
    LDA.w yoshi_ability_index_01F145,Y      ;$01F18C ||||
    ORA $00                                 ;$01F18F ||||
    TAY                                     ;$01F191 ||||
    LDA.w yoshi_shell_ability_01F137,Y      ;$01F192 |||/
+   PHA                                     ;$01F195 |||
    AND.b #$02                              ;$01F196 |||
    STA.w YoshiHasWings_141E                ;$01F198 ||| set wings flag accordingly
    PLA                                     ;$01F19B |||
    AND.b #$01                              ;$01F19C |||
    STA.w YoshiCanStomp_18E7                ;$01F19E ||/ set stomp flag accordingly
    PLY                                     ;$01F1A1 |/
.try_swallow_sprite_01F1A2:
    LDA.b Frame_14                          ;$01F1A2 |
    AND.b #$03                              ;$01F1A4 |
    BNE .process_hitting_yoshi_01F1C6       ;$01F1A6 |\ every 4 frames
    LDA.w YoshiSwallowTimer_18AC            ;$01F1A8 || if Yoshi has a sprite in his mouth
    BEQ .process_hitting_yoshi_01F1C6       ;$01F1AB ||
    DEC.w YoshiSwallowTimer_18AC            ;$01F1AD || decrease its timer
    BNE .process_hitting_yoshi_01F1C6       ;$01F1B0 ||\
    LDY.w Sprite_160E,X                     ;$01F1B2 ||| when timer reaches zero
    LDA.b #!StatusEmpty_00                  ;$01F1B5 ||| swallow (erase) the sprite
    STA.w SpriteStatus_14C8,Y               ;$01F1B7 |||
    DEC A                                   ;$01F1BA |||
    STA.w Sprite_160E,X                     ;$01F1BB ||| reset sprite slot reference on mouth
    LDA.b #$1B                              ;$01F1BE ||| set the swallowing animation timer
    STA.w SpriteSprContact_1564,X           ;$01F1C0 ||/
    JMP process_eaten_berry_01F0D3          ;$01F1C3 |/

.process_hitting_yoshi_01F1C6:
    LDA.w YoshiStartEatTimer_18AE           ;$01F1C6 |
    BEQ .not_hitting_yoshi_01F1DF           ;$01F1C9 |
    DEC.w YoshiStartEatTimer_18AE           ;$01F1CB |
    BNE .return_01F1DE                      ;$01F1CE |\
    INC.w Sprite_1594,X                     ;$01F1D0 || change to the Extending Tongue routine
    STZ.w Sprite_151C,X                     ;$01F1D3 ||
    LDA.b #$FF                              ;$01F1D6 ||
    STA.w Sprite_160E,X                     ;$01F1D8 || reset sprite slot reference on mouth
    STZ.w SpriteSprContact_1564,X           ;$01F1DB |/
.return_01F1DE:
    RTS                                     ;$01F1DE |

.not_hitting_yoshi_01F1DF:
    LDA.b SpritePhase_C2,X                  ;$01F1DF |
    CMP.b #$01                              ;$01F1E1 |
    BNE .return_01F1DE                      ;$01F1E3 |
    BIT.b byetudlrPress_16                  ;$01F1E5 |
    BVC .return_01F1DE                      ;$01F1E7 | if pressed Y/X:
    LDA.w YoshiSwallowTimer_18AC            ;$01F1E9 |
    BNE .spit_sprite_on_mouth_01F1F1        ;$01F1EC |
    JMP hit_yoshi_to_release_tongue_01F309  ;$01F1EE |

.spit_sprite_on_mouth_01F1F1:
    STZ.w YoshiSwallowTimer_18AC            ;$01F1F1 |
    LDY.w Sprite_160E,X                     ;$01F1F4 |
    PHY                                     ;$01F1F7 |
    PHY                                     ;$01F1F8 |
    LDY.w SpriteDir_157C,X                  ;$01F1F9 |
    LDA.b SpriteXPosLow_E4,X                ;$01F1FC |
    CLC                                     ;$01F1FE |
    ADC.w DATA_01F305,Y                     ;$01F1FF |
    PLY                                     ;$01F202 |
    STA.w SpriteXPosLow_E4,Y                ;$01F203 | spawn sprite near Yoshi's head
    LDY.w SpriteDir_157C,X                  ;$01F206 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01F209 |
    ADC.w DATA_01F307,Y                     ;$01F20C |
    PLY                                     ;$01F20F |
    STA.w SpriteXPosHigh_14E0,Y             ;$01F210 |
    LDA.b SpriteYPosLow_D8,X                ;$01F213 |
    STA.w SpriteYPosLow_D8,Y                ;$01F215 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01F218 |
    STA.w SpriteYPosHigh_14D4,Y             ;$01F21B |
    LDA.b #$00                              ;$01F21E |
    STA.w SpritePhase_C2,Y                  ;$01F220 | reset sprite's phase
    STA.w SpriteOnTongue_15D0,Y             ;$01F223 |
    STA.w SpriteKill_1626,Y                 ;$01F226 |
    LDA.w DuckingYoshi_18DC                 ;$01F229 |
    CMP.b #$01                              ;$01F22C |
    LDA.b #!StatusKicked_0A                 ;$01F22E |
    BCC +                                   ;$01F230 |
    LDA.b #!StatusCarryable_09              ;$01F232 |
+   STA.w SpriteStatus_14C8,Y               ;$01F234 | set sprite as carriable or kicked, according to Yoshi ducking state
    PHX                                     ;$01F237 |
    LDA.w SpriteDir_157C,X                  ;$01F238 |
    STA.w SpriteDir_157C,Y                  ;$01F23B | set sprite direction according to Yoshi's
    TAX                                     ;$01F23E |
    BCC +                                   ;$01F23F |
    INX                                     ;$01F241 |
    INX                                     ;$01F242 |
+   LDA.w DATA_01F301,X                     ;$01F243 |
    STA.w SpriteXSpeed_B6,Y                 ;$01F246 |
    LDA.b #$00                              ;$01F249 |
    STA.w SpriteYSpeed_AA,Y                 ;$01F24B |
    PLX                                     ;$01F24E |
    LDA.b #$10                              ;$01F24F |
    STA.w SpriteLava_1558,X                 ;$01F251 |
    LDA.b #$03                              ;$01F254 |
    STA.w Sprite_1594,X                     ;$01F256 | change Yoshi to the Spitting routine
    LDA.b #$FF                              ;$01F259 |
    STA.w Sprite_160E,X                     ;$01F25B | set null sprite on mouth
    LDA.w SpriteNumber_9E,Y                 ;$01F25E |
    CMP.b #!BobOmb_0D                       ;$01F261 |
    BCS spit_sprite_01F2DF                  ;$01F263 |
    LDA.w SpriteMisc_187B,Y                 ;$01F265 | for sprite numbers 00 to 0D (Bob-Omb):
    BNE +                                   ;$01F268 |\ if sprite does not have the flag to turn into a disco shell:
    LDA.w SpriteYXPPCCCT_15F6,Y             ;$01F26A ||
    AND.b #$0E                              ;$01F26D ||
    CMP.b #$08                              ;$01F26F || and it is not a red sprite
    BEQ +                                   ;$01F271 ||
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01F273 ||
    AND.b #$0E                              ;$01F276 ||
    CMP.b #$08                              ;$01F278 || and Yoshi is not red
    BNE spit_sprite_01F2DF                  ;$01F27A |/ then spit it
+   PHX                                     ;$01F27C | otherwise, erase sprite and spit fireballs:
    TYX                                     ;$01F27D |
    STZ.w SpriteStatus_14C8,X               ;$01F27E |
    LDA.b #$02                              ;$01F281 |
    STA $00                                 ;$01F283 |
    JSR spawn_yoshi_fireball_01F295         ;$01F285 |
    JSR spawn_yoshi_fireball_01F295         ;$01F288 |
    JSR spawn_yoshi_fireball_01F295         ;$01F28B |
    PLX                                     ;$01F28E |
    LDA.b #!SFXFireSpit_17                  ;$01F28F |
    STA.w SPCIO3_1DFC                       ;$01F291 | play the Fire spit sound
    RTS                                     ;$01F294 |

spawn_yoshi_fireball_01F295:
    JSR CODE_018EEF                         ;$01F295 |
    LDA.b #$11                              ;$01F298 |
    STA.w ExtSprNumber_170B,Y               ;$01F29A |
    LDA.b SpriteXPosLow_E4,X                ;$01F29D |
    STA.w ExtSprXPosLow_171F,Y              ;$01F29F |
    LDA.w SpriteXPosHigh_14E0,X             ;$01F2A2 |
    STA.w ExtSprXPosHigh_1733,Y             ;$01F2A5 |
    LDA.b SpriteYPosLow_D8,X                ;$01F2A8 |
    STA.w ExtSprYPosLow_1715,Y              ;$01F2AA |
    LDA.w SpriteYPosHigh_14D4,X             ;$01F2AD |
    STA.w ExtSprYPosHigh_1729,Y             ;$01F2B0 |
    LDA.b #$00                              ;$01F2B3 |
    STA.w ExtSprPriority_1779,Y             ;$01F2B5 |
    PHX                                     ;$01F2B8 |
    LDA.w SpriteDir_157C,X                  ;$01F2B9 |
    LSR                                     ;$01F2BC |
    LDX $00                                 ;$01F2BD |
    LDA.w DATA_01F2D9,X                     ;$01F2BF |
    BCC +                                   ;$01F2C2 |
    EOR.b #$FF                              ;$01F2C4 |
    INC A                                   ;$01F2C6 |
+   STA.w ExtSprXSpeed_1747,Y               ;$01F2C7 |
    LDA.w DATA_01F2DC,X                     ;$01F2CA |
    STA.w ExtSprYSpeed_173D,Y               ;$01F2CD |
    LDA.b #$A0                              ;$01F2D0 |
    STA.w ExtSprTimer_176F,Y                ;$01F2D2 |
    PLX                                     ;$01F2D5 |
    DEC $00                                 ;$01F2D6 |
    RTS                                     ;$01F2D8 |

DATA_01F2D9:
    db $28,$24,$24

DATA_01F2DC:
    db $00,$F8,$08

spit_sprite_01F2DF:
    LDA.b #!SFXYoshiSpit_20                 ;$01F2DF |
    STA.w SPCIO0_1DF9                       ;$01F2E1 | play Yoshi spit sound
    LDA.w dnctswye_1686,Y                   ;$01F2E4 |
    AND.b #$40                              ;$01F2E7 |
    BEQ +                                   ;$01F2E9 |\ if spat sprite has the Spawns a new sprite tweaker
    PHX                                     ;$01F2EB ||
    LDX.w SpriteNumber_9E,Y                 ;$01F2EC ||
    LDA.l sprite_to_spawn_01A7C9,X          ;$01F2EF || transform it into the new sprite
    PLX                                     ;$01F2F3 ||
    STA.w SpriteNumber_9E,Y                 ;$01F2F4 ||
    PHX                                     ;$01F2F7 ||
    TYX                                     ;$01F2F8 ||
    JSL load_sprite_tables_07F78B           ;$01F2F9 ||
    PLX                                     ;$01F2FD ||
+   RTS                                     ;$01F2FE |/

DATA_01F2FF:
    db $20,$E0

DATA_01F301:
    db $30,$D0,$10,$F0

DATA_01F305:
    db $10,$F0

DATA_01F307:
    db $00,$FF

hit_yoshi_to_release_tongue_01F309:
    LDA.b #$12                              ;$01F309 |
    STA.w YoshiTongueTimer_14A3             ;$01F30B |
    LDA.b #!SFXYoshiTongue_21               ;$01F30E |
    STA.w SPCIO3_1DFC                       ;$01F310 |
    RTS                                     ;$01F313 |

extending_tongue_01F314:
    LDA.w Sprite_151C,X                     ;$01F314 |
    CLC                                     ;$01F317 |
    ADC.b #$03                              ;$01F318 |
    STA.w Sprite_151C,X                     ;$01F31A |
    CMP.b #$20                              ;$01F31D |
    BCS +                                   ;$01F31F |
handle_tongue_01F321:
    JSR draw_yoshi_tongue_01F3FE            ;$01F321 |
    JSR process_tongue_01F4B2               ;$01F324 |
    RTS                                     ;$01F327 |

+   LDA.b #$08                              ;$01F328 |
    STA.w SpriteLava_1558,X                 ;$01F32A |
    INC.w Sprite_1594,X                     ;$01F32D | change to Retracting Tongue routine
    BRA handle_tongue_01F321                ;$01F330 |

retracting_tongue_01F332:
    LDA.w SpriteLava_1558,X                 ;$01F332 |
    BNE handle_tongue_01F321                ;$01F335 |
    LDA.w Sprite_151C,X                     ;$01F337 |
    SEC                                     ;$01F33A |
    SBC.b #$04                              ;$01F33B |
    BMI .put_sprite_on_mouth_01F344         ;$01F33D | if tongue decremented to negative, put sprite on mouth
    STA.w Sprite_151C,X                     ;$01F33F |
    BRA handle_tongue_01F321                ;$01F342 |

.put_sprite_on_mouth_01F344:
    STZ.w Sprite_151C,X                     ;$01F344 |
    STZ.w Sprite_1594,X                     ;$01F347 | change to Normal Mouth routine
    LDY.w Sprite_160E,X                     ;$01F34A |
    BMI +                                   ;$01F34D |
    LDA.w dnctswye_1686,Y                   ;$01F34F |
    AND.b #$02                              ;$01F352 | if sprite does not have Stay in Yoshi's mouth tweaker
    BEQ .swallow_sprite_fast_01F373         ;$01F354 | swallow sprite immediately, without holding it on mouth
    LDA.b #!StatusMouth_07                  ;$01F356 | otherwise, hold sprite on mouth
    STA.w SpriteStatus_14C8,Y               ;$01F358 |
    LDA.b #$FF                              ;$01F35B |
    STA.w YoshiSwallowTimer_18AC            ;$01F35D |
    LDA.w SpriteNumber_9E,Y                 ;$01F360 |
    CMP.b #!BobOmb_0D                       ;$01F363 |
    BCS +                                   ;$01F365 |\
    PHX                                     ;$01F367 ||
    TAX                                     ;$01F368 ||
    LDA.w sprite_to_spawn_01A7C9,X          ;$01F369 || transform sprite ID for 00-0C
    STA.w SpriteNumber_9E,Y                 ;$01F36C ||
    PLX                                     ;$01F36F |/
+   JMP .handle_tongue_01F3FA               ;$01F370 | immediately try to reposition swallowed sprite again

.swallow_sprite_fast_01F373:
    LDA.b #!StatusEmpty_00                  ;$01F373 |
    STA.w SpriteStatus_14C8,Y               ;$01F375 | erase sprite
    LDA.b #$1B                              ;$01F378 |
    STA.w SpriteSprContact_1564,X           ;$01F37A | timer for the swallowing animation
    LDA.b #$FF                              ;$01F37D |
    STA.w Sprite_160E,X                     ;$01F37F | set null sprite
    STY $00                                 ;$01F382 |
    LDA.w SpriteNumber_9E,Y                 ;$01F384 |
    CMP.b #!Bubble_9D                       ;$01F387 |
    BNE +                                   ;$01F389 |\
    LDA.w SpritePhase_C2,Y                  ;$01F38B || if swallowing a Bubble with a Mushroom inside
    CMP.b #$03                              ;$01F38E ||
    BNE +                                   ;$01F390 ||
    LDA.b #!Mushroom_74                     ;$01F392 || transform it into a Mushroom
    STA.w SpriteNumber_9E,Y                 ;$01F394 ||
    LDA.w dpmksPiS_167A,Y                   ;$01F397 ||
    ORA.b #$40                              ;$01F39A || with Gives power-up when eaten by Yoshi tweaker
    STA.w dpmksPiS_167A,Y                   ;$01F39C |/
+   LDA.w SpriteNumber_9E,Y                 ;$01F39F |
    CMP.b #!ChangingItem_81                 ;$01F3A2 |
    BNE +                                   ;$01F3A4 |\
    LDA.w SpriteMisc_187B,Y                 ;$01F3A6 || if swallowing a Changing Item
    LSR                                     ;$01F3A9 || get its content and transform the sprite into it
    LSR                                     ;$01F3AA ||
    LSR                                     ;$01F3AB ||
    LSR                                     ;$01F3AC ||
    LSR                                     ;$01F3AD ||
    LSR                                     ;$01F3AE ||
    AND.b #$03                              ;$01F3AF ||
    TAY                                     ;$01F3B1 ||
    LDA.w changing_item_sprite_01C313,Y     ;$01F3B2 ||
    LDY $00                                 ;$01F3B5 ||
    STA.w SpriteNumber_9E,Y                 ;$01F3B7 |/
+   PHA                                     ;$01F3BA |
    LDY $00                                 ;$01F3BB |
    LDA.w dpmksPiS_167A,Y                   ;$01F3BD |
    ASL                                     ;$01F3C0 |
    ASL                                     ;$01F3C1 | get the Gives power-up when eaten by Yoshi tweaker
    PLA                                     ;$01F3C2 |
    BCC .swallow_non_powerup_01F3DB         ;$01F3C3 |\
    PHX                                     ;$01F3C5 || swallow powerup:
    TYX                                     ;$01F3C6 ||
    STZ.b SpritePhase_C2,X                  ;$01F3C7 || NOTE: as the sprite was already deleted, the purpose of this line is unclear
    JSR try_give_powerup_or_coin_01C4BF     ;$01F3C9 ||
    PLX                                     ;$01F3CC ||
    LDY.w DuckingYoshi_18DC                 ;$01F3CD ||
    LDA.w .DATA_01F3D9,Y                    ;$01F3D0 ||
    STA.w SpriteAnimation_1602,X            ;$01F3D3 ||
    JMP handle_tongue_01F321                ;$01F3D6 || immediately try to swallow sprites again

.DATA_01F3D9:
    db $00,$04

.swallow_non_powerup_01F3DB:
    CMP.b #$7E                              ;$01F3DB |
    BNE .skip_yoshi_wings_01F3F7            ;$01F3DD |
    LDA.w SpritePhase_C2,Y                  ;$01F3DF |
    BEQ .skip_yoshi_wings_01F3F7            ;$01F3E2 |
    CMP.b #$02                              ;$01F3E4 | if swallowing Yoshi Wings
    BNE +                                   ;$01F3E6 |\
    LDA.b #!AniYoshiHeaven_08               ;$01F3E8 || if swallowing Wings with sparkles
    STA.b PlayerAnimation_71                ;$01F3EA || Warp to Yoshi Wings game
    LDA.b #!SFXHitVineBlock_03              ;$01F3EC || SFX for collecting wings
    STA.w SPCIO3_1DFC                       ;$01F3EE |/
+   JSR give_yoshi_wings_01F6CD             ;$01F3F1 | REMARK: $C2 = 01 would give wings for 1 frame without warping to the Sky Room
    JMP handle_tongue_01F321                ;$01F3F4 | immediately try to swallow sprites again

.skip_yoshi_wings_01F3F7:
    JSR process_eaten_berry_01F0D3          ;$01F3F7 |
.handle_tongue_01F3FA:
    JMP handle_tongue_01F321                ;$01F3FA |

return_01F3FD:
    RTS                                     ;$01F3FD |

draw_yoshi_tongue_01F3FE:
    LDA.w SpriteOffscreenX_15A0,X           ;$01F3FE |
    ORA.w SpriteOffscreenVert_186C,X        ;$01F401 | if Yoshi is offscreen
    ORA.w SpriteInPipeMode_1419             ;$01F404 | or entering a pipe, return
    BNE return_01F3FD                       ;$01F407 |
    LDY.w SpriteAnimation_1602,X            ;$01F409 |
    LDA.w DATA_01F61A,Y                     ;$01F40C |
    STA.w YoshiAnimationMirror_185E         ;$01F40F |
    CLC                                     ;$01F412 |
    ADC.b SpriteYPosLow_D8,X                ;$01F413 |
    SEC                                     ;$01F415 |
    SBC.b Layer1YPos_1C                     ;$01F416 |
    STA $01                                 ;$01F418 |
    LDA.w SpriteDir_157C,X                  ;$01F41A |
    BNE +                                   ;$01F41D |
    TYA                                     ;$01F41F |
    CLC                                     ;$01F420 |
    ADC.b #$08                              ;$01F421 |
    TAY                                     ;$01F423 |
+   LDA.w DATA_01F60A,Y                     ;$01F424 |
    STA $0D                                 ;$01F427 |
    LDA.b SpriteXPosLow_E4,X                ;$01F429 |
    SEC                                     ;$01F42B |
    SBC.b Layer1XPos_1A                     ;$01F42C |
    CLC                                     ;$01F42E |
    ADC $0D                                 ;$01F42F |
    STA $00                                 ;$01F431 |
    LDA.w SpriteDir_157C,X                  ;$01F433 |
    BNE +                                   ;$01F436 |
    BCS return_01F3FD                       ;$01F438 |
    BRA ++                                  ;$01F43A |

+   BCC return_01F3FD                       ;$01F43C |
++  LDA.w Sprite_151C,X                     ;$01F43E | 
    STA.w $4205                             ;$01F441 | divisor low byte = length of Yoshi's tongue
    STZ.w $4204                             ;$01F444 | divisor high byte = 0
    LDA.b #$04                              ;$01F447 |
    STA.w $4206                             ;$01F449 | divisor = 4
    NOP                                     ;$01F44C | take some time
    NOP                                     ;$01F44D |
    NOP                                     ;$01F44E |
    NOP                                     ;$01F44F |
    NOP                                     ;$01F450 |
    NOP                                     ;$01F451 |
    NOP                                     ;$01F452 |
    NOP                                     ;$01F453 |
    LDA.w SpriteDir_157C,X                  ;$01F454 |
    STA $07                                 ;$01F457 |
    LSR                                     ;$01F459 |
    LDA.w $4215                             ;$01F45A | quociente (high byte)
    BCC +                                   ;$01F45D |\
    EOR.b #$FF                              ;$01F45F || if facing left, invert
    INC A                                   ;$01F461 |/
+   STA $05                                 ;$01F462 | signed tongue distance / 4
    LDA.b #$04                              ;$01F464 |
    STA $06                                 ;$01F466 | loop counter: 4 to 0
    LDY.b #$0C                              ;$01F468 | draw tongue in 5 segments, one per loop
.loop_01F46A:
    LDA $00                                 ;$01F46A |
    STA.w OAMMirror_0200,Y                  ;$01F46C |
    CLC                                     ;$01F46F |
    ADC $05                                 ;$01F470 |
    STA $00                                 ;$01F472 |
    LDA $05                                 ;$01F474 |
    BPL +                                   ;$01F476 |
    BCC .return_01F4B1                      ;$01F478 |
    BRA ++                                  ;$01F47A |

+   BCS .return_01F4B1                      ;$01F47C |
++  LDA $01                                 ;$01F47E |
    STA.w $0201,Y                           ;$01F480 |
    LDA $06                                 ;$01F483 |
    CMP.b #$01                              ;$01F485 |
    LDA.b #$76                              ;$01F487 |
    BCS +                                   ;$01F489 |
    LDA.b #$66                              ;$01F48B |
+   STA.w $0202,Y                           ;$01F48D |
    LDA $07                                 ;$01F490 |
    LSR                                     ;$01F492 |
    LDA.b #$09                              ;$01F493 |
    BCS +                                   ;$01F495 |
    ORA.b #$40                              ;$01F497 |
+   ORA.b SpriteYXPPCCCT_64                 ;$01F499 |
    STA.w $0203,Y                           ;$01F49B |
    PHY                                     ;$01F49E |
    TYA                                     ;$01F49F |
    LSR                                     ;$01F4A0 |
    LSR                                     ;$01F4A1 |
    TAY                                     ;$01F4A2 |
    LDA.b #$00                              ;$01F4A3 |
    STA.w OAMTileSize_0420,Y                ;$01F4A5 |
    PLY                                     ;$01F4A8 |
    INY                                     ;$01F4A9 |
    INY                                     ;$01F4AA |
    INY                                     ;$01F4AB |
    INY                                     ;$01F4AC |
    DEC $06                                 ;$01F4AD | decrement loop counter
    BPL .loop_01F46A                        ;$01F4AF |
.return_01F4B1:
    RTS                                     ;$01F4B1 |

process_tongue_01F4B2:
    LDA.w Sprite_160E,X                     ;$01F4B2 |
    BMI .try_lick_sprites_01F524            ;$01F4B5 | if not licking a sprite, try to do so
    LDY.b #$00                              ;$01F4B7 | already licking a sprite:
    LDA $0D                                 ;$01F4B9 | GLITCH: scratch RAM is uninitiated if Yoshi is offscreen
    BMI +                                   ;$01F4BB |
    CLC                                     ;$01F4BD |
    ADC.w Sprite_151C,X                     ;$01F4BE |
    BRA ++                                  ;$01F4C1 |

+   LDA.w Sprite_151C,X                     ;$01F4C3 | negative tongue length offset
    EOR.b #$FF                              ;$01F4C6 |
    INC A                                   ;$01F4C8 |
    CLC                                     ;$01F4C9 |
    ADC $0D                                 ;$01F4CA |
++  SEC                                     ;$01F4CC |
    SBC.b #$04                              ;$01F4CD |
    BPL +                                   ;$01F4CF |
    DEY                                     ;$01F4D1 |
+   PHY                                     ;$01F4D2 |
    CLC                                     ;$01F4D3 |
    ADC.b SpriteXPosLow_E4,X                ;$01F4D4 |
    LDY.w Sprite_160E,X                     ;$01F4D6 | position sprite near tongue's tip
    STA.w SpriteXPosLow_E4,Y                ;$01F4D9 |
    PLY                                     ;$01F4DC |
    TYA                                     ;$01F4DD |
    ADC.w SpriteXPosHigh_14E0,X             ;$01F4DE |
    LDY.w Sprite_160E,X                     ;$01F4E1 |
    STA.w SpriteXPosHigh_14E0,Y             ;$01F4E4 |
    LDA.b #$FC                              ;$01F4E7 |
    STA $00                                 ;$01F4E9 |
    LDA.w dscccccc_1662,Y                   ;$01F4EB |
    AND.b #$40                              ;$01F4EE |
    BNE +                                   ;$01F4F0 |\ if sprite has tweakers:
    LDA.w wcdj5sDp_190F,Y                   ;$01F4F2 || - use shell as death frame
    AND.b #$20                              ;$01F4F5 || - NOT death frame 2 tiles high
    BEQ +                                   ;$01F4F7 ||
    LDA.b #$F8                              ;$01F4F9 || then position it a little higher
    STA $00                                 ;$01F4FB |/
+   STZ $01                                 ;$01F4FD |
    LDA $00                                 ;$01F4FF |
    CLC                                     ;$01F501 |
    ADC.w YoshiAnimationMirror_185E         ;$01F502 | TODO: actually, seems to be an Y offset for the head
    BPL +                                   ;$01F505 |
    DEC $01                                 ;$01F507 |
+   CLC                                     ;$01F509 |
    ADC.b SpriteYPosLow_D8,X                ;$01F50A |
    STA.w SpriteYPosLow_D8,Y                ;$01F50C |
    LDA.w SpriteYPosHigh_14D4,X             ;$01F50F |
    ADC $01                                 ;$01F512 |
    STA.w SpriteYPosHigh_14D4,Y             ;$01F514 |
    LDA.b #$00                              ;$01F517 | zero sprite speeds
    STA.w SpriteYSpeed_AA,Y                 ;$01F519 |
    STA.w SpriteXSpeed_B6,Y                 ;$01F51C |
    INC A                                   ;$01F51F |
    STA.w SpriteOnTongue_15D0,Y             ;$01F520 | set sprite as licked
    RTS                                     ;$01F523 |

.try_lick_sprites_01F524:
    PHY
    LDY.b #$00                              ;$01F525 |
    LDA $0D                                 ;$01F527 | GLITCH: scratch RAM is uninitiated if Yoshi is offscreen
    BMI +                                   ;$01F529 |
    CLC                                     ;$01F52B |
    ADC.w Sprite_151C,X                     ;$01F52C |
    BRA ++                                  ;$01F52F |

+   LDA.w Sprite_151C,X                     ;$01F531 | negative tongue length offset
    EOR.b #$FF                              ;$01F534 |
    INC A                                   ;$01F536 |
    CLC                                     ;$01F537 |
    ADC $0D                                 ;$01F538 |
++  CLC                                     ;$01F53A |
    ADC.b #$00                              ;$01F53B |
    BPL +                                   ;$01F53D |
    DEY                                     ;$01F53F |
+   CLC                                     ;$01F540 |
    ADC.b SpriteXPosLow_E4,X                ;$01F541 |
    STA $00                                 ;$01F543 | tongue X position, low
    TYA                                     ;$01F545 |
    ADC.w SpriteXPosHigh_14E0,X             ;$01F546 |
    STA $08                                 ;$01F549 | tongue X position, high
    PLY                                     ;$01F54B |
    LDA.w YoshiAnimationMirror_185E         ;$01F54C |
    CLC                                     ;$01F54F |
    ADC.b #$02                              ;$01F550 |
    CLC                                     ;$01F552 |
    ADC.b SpriteYPosLow_D8,X                ;$01F553 |
    STA $01                                 ;$01F555 | tongue Y position, low
    LDA.w SpriteYPosHigh_14D4,X             ;$01F557 |
    ADC.b #$00                              ;$01F55A |
    STA $09                                 ;$01F55C | tongue Y position, high
    LDA.b #$08                              ;$01F55E |
    STA $02                                 ;$01F560 |
    LDA.b #$04                              ;$01F562 |
    STA $03                                 ;$01F564 |
    LDY.b #$0B                              ;$01F566 | loop throw sprites slots from B to 0
-   STY.w SpriteInterIndex_1695             ;$01F568 |\ mirror loop counter
    CPY.w CurrentSprite_15E9                ;$01F56B ||
    BEQ +                                   ;$01F56E || skip Yoshi itself
    LDA.w Sprite_160E,X                     ;$01F570 ||
    BPL +                                   ;$01F573 || prevent licking more than one sprite
    LDA.w SpriteStatus_14C8,Y               ;$01F575 ||
    CMP.b #!StatusNormal_08                 ;$01F578 ||
    BCC +                                   ;$01F57A || try licking only live sprites
    LDA.w SpriteBehindScene_1632,Y          ;$01F57C ||
    BNE +                                   ;$01F57F || skip sprite behind scenery
    PHY                                     ;$01F581 ||
    JSR .try_lick_sprite_01F58E             ;$01F582 ||
    PLY                                     ;$01F585 ||
+   DEY                                     ;$01F586 ||
    BPL -                                   ;$01F587 |/
    JSL try_lick_berry_02B9FA               ;$01F589 |
    RTS                                     ;$01F58D |

.try_lick_sprite_01F58E:
    PHX                                     ;$01F58E |
    TYX                                     ;$01F58F |
    JSL get_1st_sprite_hitbox_03B69F        ;$01F590 |
    PLX                                     ;$01F594 |
    JSL check_for_contact_03B72B            ;$01F595 |
    BCC .return_01F609                      ;$01F599 |
    LDA.w dnctswye_1686,Y                   ;$01F59B |
    LSR                                     ;$01F59E |
    BCC .lick_sprite_01F5A7                 ;$01F59F | do not lick sprites with Inedible tweaker
    LDA.b #!SFXHitHead_01                   ;$01F5A1 |
    STA.w SPCIO0_1DF9                       ;$01F5A3 |
    RTS                                     ;$01F5A6 |

.lick_sprite_01F5A7:
    LDA.w SpriteNumber_9E,Y                 ;$01F5A7 |
    CMP.b #!Pokey_70                        ;$01F5AA |
    BNE .skip_pokey_01F5FB                  ;$01F5AC |\
    STY.w PokeySlot_185E                    ;$01F5AE || split Pokey into 2 sprites
    LDA $01                                 ;$01F5B1 ||
    SEC                                     ;$01F5B3 ||
    SBC.w SpriteYPosLow_D8,Y                ;$01F5B4 ||
    CLC                                     ;$01F5B7 ||
    ADC.b #$00                              ;$01F5B8 ||
    PHX                                     ;$01F5BA ||
    TYX                                     ;$01F5BB ||
    JSL remove_pokey_segment_02B81C         ;$01F5BC ||
    PLX                                     ;$01F5C0 ||
    JSL find_free_spr_slot_02A9E4           ;$01F5C1 ||
    BMI .return_01F609                      ;$01F5C5 ||\
    LDA.b #!StatusNormal_08                 ;$01F5C7 |||
    STA.w SpriteStatus_14C8,Y               ;$01F5C9 |||
    LDA.b #!Pokey_70                        ;$01F5CC |||
    STA.w SpriteNumber_9E,Y                 ;$01F5CE |||
    LDA $00                                 ;$01F5D1 |||
    STA.w SpriteXPosLow_E4,Y                ;$01F5D3 |||
    LDA $08                                 ;$01F5D6 |||
    STA.w SpriteXPosHigh_14E0,Y             ;$01F5D8 |||
    LDA $01                                 ;$01F5DB |||
    STA.w SpriteYPosLow_D8,Y                ;$01F5DD |||
    LDA $09                                 ;$01F5E0 |||
    STA.w SpriteYPosHigh_14D4,Y             ;$01F5E2 |||
    PHX                                     ;$01F5E5 |||
    TYX                                     ;$01F5E6 |||
    JSL init_sprite_tables_07F7D2           ;$01F5E7 |||
    LDX.w PokeySlot_185E                    ;$01F5EB |||
    LDA.b SpritePhase_C2,X                  ;$01F5EE |||
    AND $0D                                 ;$01F5F0 |||
    STA.w SpritePhase_C2,Y                  ;$01F5F2 |||
    LDA.b #$01                              ;$01F5F5 |||
    STA.w Sprite_1534,Y                     ;$01F5F7 ||/
    PLX                                     ;$01F5FA |/
.skip_pokey_01F5FB:
    TYA                                     ;$01F5FB |
    STA.w Sprite_160E,X                     ;$01F5FC | mark Yoshi with this sprite on tongue/mouth
    LDA.b #$02                              ;$01F5FF |
    STA.w Sprite_1594,X                     ;$01F601 | change to Retracting Tongue routine
    LDA.b #$0A                              ;$01F604 |
    STA.w SpriteLava_1558,X                 ;$01F606 | wait 10 frames before retracting
.return_01F609:
    RTS                                     ;$01F609 |

DATA_01F60A:
    db $F5,$F5,$F5,$F5,$F5,$F5,$F5,$F0
    db $13,$13,$13,$13,$13,$13,$13,$18
DATA_01F61A:
    db $08,$08,$08,$08,$08,$08,$08,$13

yoshi_sprites_interaction_01F622:
    LDA.w Sprite_163E,X                     ;$01F625 | if Yoshi has some invincibility timer
    ORA.b SpriteLock_9D                     ;$01F625 | or game is frozen, return
    BNE .return_01F667                      ;$01F627 |
    LDY.b #$0B                              ;$01F629 | Y: sprite slot
-   STY.w SpriteInterIndex_1695             ;$01F62B |\ mirror collision sprite slot
    TYA                                     ;$01F62E ||
    EOR.b Frame_13                          ;$01F62F || Skip the slot if:
    AND.b #$01                              ;$01F631 || - Not time to process (even slots on even frames, odd slots on odd frames)
    BNE +                                   ;$01F633 || - It's on Yoshi's tongue
    TYA                                     ;$01F635 || - It's on Yoshi's tongue
    CMP.w Sprite_160E,X                     ;$01F636 || - It's dying (sprite status < 8)
    BEQ +                                   ;$01F639 || - It's carryable (sprite status 9)
    CPY.w CurrentSprite_15E9                ;$01F63B || - It's invincible to star/cape/fire ($167A bit 1)
    BEQ +                                   ;$01F63E || - It has Yoshi interaction disabled (e.g. already on tongue)
    LDA.w SpriteStatus_14C8,Y               ;$01F640 || - It's behind scenery
    CMP.b #!StatusNormal_08                 ;$01F643 ||
    BCC +                                   ;$01F645 ||
    LDA.w SpriteNumber_9E,Y                 ;$01F647 || NOTE: this line makes no difference
    LDA.w SpriteStatus_14C8,Y               ;$01F64A ||
    CMP.b #!StatusCarryable_09              ;$01F64D ||
    BEQ +                                   ;$01F64F ||
    LDA.w dpmksPiS_167A,Y                   ;$01F651 ||
    AND.b #$02                              ;$01F654 ||
    ORA.w SpriteOnTongue_15D0,Y             ;$01F656 ||
    ORA.w SpriteBehindScene_1632,Y          ;$01F659 ||
    BNE +                                   ;$01F65C ||
    JSR .yoshi_sprite_interaction_01F668    ;$01F65E ||
+   LDY.w SpriteInterIndex_1695             ;$01F661 ||
    DEY                                     ;$01F664 ||
    BPL -                                   ;$01F665 |/
.return_01F667:
    RTS                                     ;$01F667 |

.yoshi_sprite_interaction_01F668:
    PHX
    TYX                                     ;$01F669 |
    JSL get_2nd_sprite_hitbox_03B6E5        ;$01F66A |
    PLX                                     ;$01F66E |
    JSL get_1st_sprite_hitbox_03B69F        ;$01F66F |
    JSL check_for_contact_03B72B            ;$01F673 |
    BCC .return_01F667                      ;$01F677 | Return if sprites are not in contact
    LDA.w SpriteNumber_9E,Y                 ;$01F679 |
    CMP.b #!Bubble_9D                       ;$01F67C |
    BEQ .return_01F667                      ;$01F67E | Return if sprite 9D (Bubble)
    CMP.b #!FishH_15                        ;$01F680 |
    BEQ .interact_fish_01F69E               ;$01F682 | Kick-kill the sprite if it is a:
    CMP.b #!FishV_16                        ;$01F684 | - Fish not in water
    BEQ .interact_fish_01F69E               ;$01F686 | - Shell-less non-blue Koopa sliding out of shell
    CMP.b #!GreenShell_04                   ;$01F688 |
    BCS .no_kick_sprite_01F6A3              ;$01F68A |
    CMP.b #!BlueKoopa_02                    ;$01F68C |
    BEQ .no_kick_sprite_01F6A3              ;$01F68E | If anything else, branch to check whether Yoshi should be hurt
    LDA.w Sprite_163E,Y                     ;$01F690 |
    BPL .no_kick_sprite_01F6A3              ;$01F693 |
.kick_kill_sprite_01F695:
    PHY
    PHX                                     ;$01F696 |
    TYX                                     ;$01F697 |
    JSR kick_kill_sprite_01B12A             ;$01F698 |
    PLX                                     ;$01F69B |
    PLY                                     ;$01F69C |
    RTS                                     ;$01F69D |

.interact_fish_01F69E:
    LDA.w SpriteInLiquid_164A,Y             ;$01F69E | if fish is in liquid
    BEQ .kick_kill_sprite_01F695            ;$01F6A1 |
.no_kick_sprite_01F6A3:
    LDA.w SpriteNumber_9E,Y                 ;$01F6A3 |
    CMP.b #!MegaMole_BF                     ;$01F6A6 |
    BNE +                                   ;$01F6A8 |\ If sprite BF (Mega Mole)
    LDA.b PlayerYPos_96                     ;$01F6AA || only hurt Yoshi if he is noticeably lower than it
    SEC                                     ;$01F6AC || as Mega Moles usually insta-hurt Mario
    SBC.w SpriteYPosLow_D8,Y                ;$01F6AD ||
    CMP.b #$E8                              ;$01F6B0 ||
    BMI return_01F6DC                       ;$01F6B2 |/
+   LDA.w SpriteNumber_9E,Y                 ;$01F6B4 |\
    CMP.b #!YoshiWings_7E                   ;$01F6B7 || Branch if not sprite 7E (wings)
    BNE maybe_hurt_yoshi_01F6DD             ;$01F6B9 |/
    LDA.w SpritePhase_C2,Y                  ;$01F6BB |\ Return if in flying red coin form
    BEQ return_01F6DC                       ;$01F6BE |/
    CMP.b #$02                              ;$01F6C0 | REMARK: $C2 = 01 would give wings for 1 frame without warping to the Sky Room
    BNE give_yoshi_wings_01F6CD             ;$01F6C2 |\
    LDA.b #!AniYoshiHeaven_08               ;$01F6C4 || Warp to Yoshi Wings game
    STA.b PlayerAnimation_71                ;$01F6C6 ||
    LDA.b #!SFXHitVineBlock_03              ;$01F6C8 || SFX for collecting wings
    STA.w SPCIO3_1DFC                       ;$01F6CA |/
give_yoshi_wings_01F6CD:
    LDA.b #$40                              ;$01F6CD | 
    STA.w UnusedYoshiWingTimer_14AA         ;$01F6CF | Unused timer
    LDA.b #$02                              ;$01F6D2 |
    STA.w YoshiHasWings_141E                ;$01F6D4 | set Yoshi Wings
    LDA.b #!StatusEmpty_00                  ;$01F6D7 |
    STA.w SpriteStatus_14C8,Y               ;$01F6D9 | erase sprite
return_01F6DC:
    RTS                                     ;$01F6DC |

maybe_hurt_yoshi_01F6DD:
    CMP.b #$4E                              ;$01F6DD |\
    BEQ +                                   ;$01F6DF || Return if touching Monty Mole on the ground
    CMP.b #$4D                              ;$01F6E1 ||
    BNE ++                                  ;$01F6E3 ||
+   LDA.w SpritePhase_C2,Y                  ;$01F6E5 ||
    CMP.b #$02                              ;$01F6E8 ||
    BCC return_01F6DC                       ;$01F6EA |/
++  LDA $05                                 ;$01F6EC |\
    CLC                                     ;$01F6EE || Return if the sprite is below Yoshi's lower body
    ADC.b #$0D                              ;$01F6EF || mainly meant to reduce risk of being damaged while jumping over an enemy
    CMP $01                                 ;$01F6F1 ||
    BMI .return_01F74B                      ;$01F6F3 |/
    LDA.w SpriteStatus_14C8,Y               ;$01F6F5 |\
    CMP.b #!StatusKicked_0A                 ;$01F6F8 || If the sprite is in a thrown state,
    BNE +                                   ;$01F6FA || return if it's moving away from Yoshi.
    PHX                                     ;$01F6FC || to prevent spit shells from hurting him
    TYX                                     ;$01F6FD ||
    JSR get_player_spr_relative_x_01AD30    ;$01F6FE || GLITCH: it is possible to enter the kicked sprite area without getting hurt:
    STY $00                                 ;$01F701 || - from behind, if Mario is faster
    LDA.b SpriteXSpeed_B6,X                 ;$01F703 || - or if the sprite falls on the player
    PLX                                     ;$01F705 ||
    ASL                                     ;$01F706 ||
    ROL                                     ;$01F707 ||
    AND.b #$01                              ;$01F708 ||
    CMP $00                                 ;$01F70A ||
    BNE .return_01F74B                      ;$01F70C |/
+   LDA.w StarTimer_1490                    ;$01F70E |\
    BNE .return_01F74B                      ;$01F711 |/ Return if has Star power
;hurt_yoshi:
    LDA.b #$10                              ;$01F713 |
    STA.w Sprite_163E,X                     ;$01F715 | Briefly disable sprite contact
    LDA.b #!SFXYoshiDrumOff_03              ;$01F718 |
    STA.w SPCIO1_1DFA                       ;$01F71A | Turn off Yoshi drums
    LDA.b #!SFXLoseYoshi_13                 ;$01F71D |
    STA.w SPCIO3_1DFC                       ;$01F71F | SFX for losing Yoshi
    LDA.b #$02                              ;$01F722 |
    STA.b SpritePhase_C2,X                  ;$01F724 | make Yoshi run
    STZ.w RidingYoshi_187A                  ;$01F726 | unmount Yoshi
    LDA.b #$C0                              ;$01F729 | Y speed to give Mario when knocked off Yoshi by a standard sprite.
    STA.b PlayerYSpeed_7D                   ;$01F72B |
    STZ.b PlayerXSpeed_7B                   ;$01F72D | cancel Mario X speed
    JSR get_player_spr_relative_x_01AD30    ;$01F72F |
    LDA.w DATA_01EBBE,Y                     ;$01F732 |
    STA.b SpriteXSpeed_B6,X                 ;$01F735 | Make Yoshi run away from Mario
    STZ.w Sprite_1594,X                     ;$01F737 |
    STZ.w Sprite_151C,X                     ;$01F73A | Clear tongue-related addresses
    STZ.w YoshiStartEatTimer_18AE           ;$01F73D | GLITCH: does not clear $14A3, making it possible to release the tongue while running
    STZ.w CarryYoshiLevels_0DC1             ;$01F740 | Don't let Mario carry Yoshi to the next level or overworld
    LDA.b #$30                              ;$01F743 |
    STA.w FlashingTimer_1497                ;$01F745 | How long to make Mario invincible after being knocked off Yoshi
    JSR adjust_player_y_off_yoshi_01EDCC    ;$01F748 |
.return_01F74B:
    RTS                                     ;$01F74B |

normalize_yoshi_egg_01F74C:
    LDA.b #!StatusNormal_08                 ;$01F74C |
    STA.w SpriteStatus_14C8,X               ;$01F74E |
stun_yoshi_egg_01F751:
    LDA.b #$20                              ;$01F751 |
    STA.w SpriteStun_1540,X                 ;$01F753 |
    LDA.b #!SFXEggHatch_0A                  ;$01F756 |
    STA.w SPCIO3_1DFC                       ;$01F758 |
    RTL                                     ;$01F75B |

DATA_01F75C:
    db $00,$01,$01,$01

yoshi_egg_tiles_01F760:
    db $62,$02,$02,$00

main_yoshi_egg_01F764:
    LDA.w SpriteMisc_187B,X                 ;$01F764 | Flag to prevent hatching until Mario gets close
    BEQ .try_hatch_egg_01F799               ;$01F767 | branch if this flag is off
    JSR is_spr_offscreen_0180CB             ;$01F769 | otherwise, try to unset it by checking proximity
    BNE .offscreen_01F78D                   ;$01F76C | if sprite is offscreen, skip
    JSR get_player_spr_relative_x_01AD30    ;$01F76E |\
    LDA $0F                                 ;$01F771 ||
    CLC                                     ;$01F773 ||
    ADC.b #$20                              ;$01F774 || test X position proximity
    CMP.b #$40                              ;$01F776 ||
    BCS .offscreen_01F78D                   ;$01F778 |\
    STZ.w SpriteMisc_187B,X                 ;$01F77A || unset flag
    JSL stun_yoshi_egg_01F751               ;$01F77D ||
    LDA.b #!BabyYoshi_2D                    ;$01F781 || set egg to hatch a Baby Yoshi if no adult Yoshi exists
    LDY.w YoshiSlotMirror_18E2              ;$01F783 ||  or a 1-up otherwise
    BEQ +                                   ;$01F786 ||
    LDA.b #!1Up_78                          ;$01F788 ||
+   STA.w Sprite_151C,X                     ;$01F78A |/
.offscreen_01F78D:
    JSR draw_16x16_sprite_019F0D            ;$01F78D |
    LDY.w SpriteOAMIndex_15EA,X             ;$01F790 |
    LDA.b #$00                              ;$01F793 |
    STA.w $0302,Y                           ;$01F795 |
    RTS                                     ;$01F798 |

.try_hatch_egg_01F799:
    LDA.w SpriteStun_1540,X                 ;$01F799 |
    BEQ .hatch_egg_01F7C2                   ;$01F79C |
    LSR                                     ;$01F79E |
    LSR                                     ;$01F79F |
    LSR                                     ;$01F7A0 |
    TAY                                     ;$01F7A1 |
    LDA.w yoshi_egg_tiles_01F760,Y          ;$01F7A2 |
    PHA                                     ;$01F7A5 |
    LDA.w DATA_01F75C,Y                     ;$01F7A6 |
    PHA                                     ;$01F7A9 |
    JSR draw_16x16_sprite_019F0D            ;$01F7AA |
    LDY.w SpriteOAMIndex_15EA,X             ;$01F7AD |
    PLA                                     ;$01F7B0 |
    STA $00                                 ;$01F7B1 |
    LDA.w $0303,Y                           ;$01F7B3 |
    AND.b #$FE                              ;$01F7B6 |
    ORA $00                                 ;$01F7B8 |
    STA.w $0303,Y                           ;$01F7BA |
    PLA                                     ;$01F7BD |
    STA.w $0302,Y                           ;$01F7BE |
    RTS                                     ;$01F7C1 |

.hatch_egg_01F7C2:
    JSR egg_shards_01F7C8                   ;$01F7C2 |
    JMP egg_to_sprite_01F83D                ;$01F7C5 |

egg_shards_01F7C8:
    JSR is_spr_offscreen_0180CB             ;$01F7C8 |
    BNE .return_01F82C                      ;$01F7CB |
    LDA.b SpriteXPosLow_E4,X                ;$01F7CD |
    STA $00                                 ;$01F7CF |
    LDA.b SpriteYPosLow_D8,X                ;$01F7D1 |
    STA $02                                 ;$01F7D3 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01F7D5 |
    STA $03                                 ;$01F7D8 |
    PHX                                     ;$01F7DA |
    LDY.b #$03                              ;$01F7DB |
    LDX.b #$0B                              ;$01F7DD |
.CODE_01F7DF:
    LDA.w MinorSprNumber_17F0,X             ;$01F7DF |
    BEQ .CODE_01F7F4                        ;$01F7E2 |
.CODE_01F7E4:
    DEX                                     ;$01F7E4 |
    BPL .CODE_01F7DF                        ;$01F7E5 |
    DEC.w MinorSprSlotIdx_185D              ;$01F7E7 |
    BPL .CODE_01F7F1                        ;$01F7EA |
    LDA.b #$0B                              ;$01F7EC |
    STA.w MinorSprSlotIdx_185D              ;$01F7EE |
.CODE_01F7F1:
    LDX.w MinorSprSlotIdx_185D              ;$01F7F1 |
.CODE_01F7F4:
    LDA.b #!MinorEggFragment_03             ;$01F7F4 |
    STA.w MinorSprNumber_17F0,X             ;$01F7F6 |
    LDA $00                                 ;$01F7F9 |
    CLC                                     ;$01F7FB |
    ADC.w .DATA_01F831,Y                    ;$01F7FC |
    STA.w MinorSprXPosLow_1808,X            ;$01F7FF |
    LDA $02                                 ;$01F802 |
    CLC                                     ;$01F804 |
    ADC.w .DATA_01F82D,Y                    ;$01F805 |
    STA.w MinorSprYPosLow_17FC,X            ;$01F808 |
    LDA $03                                 ;$01F80B |
    STA.w MinorSprYPosHigh_1814,X           ;$01F80D |
    LDA.w .DATA_01F835,Y                    ;$01F810 |
    STA.w MinorSprYSpeed_1820,X             ;$01F813 |
    LDA.w .DATA_01F839,Y                    ;$01F816 |
    STA.w MinorSprXSpeed_182C,X             ;$01F819 |
    TYA                                     ;$01F81C |
    ASL                                     ;$01F81D |
    ASL                                     ;$01F81E |
    ASL                                     ;$01F81F |
    ASL                                     ;$01F820 |
    ASL                                     ;$01F821 |
    ASL                                     ;$01F822 |
    ORA.b #$28                              ;$01F823 |
    STA.w MinorSprTimer_1850,X              ;$01F825 |
    DEY                                     ;$01F828 |
    BPL .CODE_01F7E4                        ;$01F829 |
    PLX                                     ;$01F82B |
.return_01F82C:
    RTS                                     ;$01F82C |

.DATA_01F82D:
    db $00,$00,$08,$08

.DATA_01F831:
    db $00,$08,$00,$08

.DATA_01F835:
    db $E8,$E8,$F4,$F4

.DATA_01F839:
    db $FA,$06,$FD,$03

egg_to_sprite_01F83D:
    LDA.w Sprite_151C,X                     ;$01F83D |
    STA.b SpriteNumber_9E,X                 ;$01F840 |
    CMP.b #!Yoshi_35                        ;$01F842 |
    BEQ .egg_to_yoshi_01F86C                ;$01F844 |
    CMP.b #!BabyYoshi_2D                    ;$01F846 |
    BNE .non_yoshi_sprites_01F867           ;$01F848 |\
    LDA.b #!StatusCarryable_09              ;$01F84A || egg to Baby Yoshi:
    STA.w SpriteStatus_14C8,X               ;$01F84C ||
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01F84F ||
    AND.b #$0E                              ;$01F852 ||
    PHA                                     ;$01F854 ||
    JSL init_sprite_tables_07F7D2           ;$01F855 ||
    PLA                                     ;$01F859 ||
    STA $00                                 ;$01F85A ||
    LDA.w SpriteYXPPCCCT_15F6,X             ;$01F85C ||
    AND.b #$F1                              ;$01F85F ||
    ORA $00                                 ;$01F861 ||
    STA.w SpriteYXPPCCCT_15F6,X             ;$01F863 ||
    RTS                                     ;$01F866 |/

.non_yoshi_sprites_01F867:
    JSL init_sprite_tables_07F7D2           ;$01F867 |
    RTS                                     ;$01F86B |

.egg_to_yoshi_01F86C:
    JSL init_sprite_tables_07F7D2           ;$01F86C |
    JMP transform_into_yoshi_01A2B5         ;$01F870 |

DATA_01F873:
    db $08,$F8

init_unused_01F875:
    JSR face_mario_01857C                   ;$01F875 |
    STA.w Sprite_1534,X                     ;$01F878 |
return_01F87B:
    RTS                                     ;$01F87B |

init_eerie_01F87C:
    JSR get_player_spr_relative_x_01AD30    ;$01F87C |
    LDA.w eerie_speed_x_01F88C,Y            ;$01F87F |
    STA.b SpriteXSpeed_B6,X                 ;$01F882 |
init_boo_big_boo_01F884:
    JSL get_RNG_01ACF7                      ;$01F884 |
    STA.w SpriteAnimationTimer_1570,X       ;$01F888 |
    RTS                                     ;$01F88B |

eerie_speed_x_01F88C:
    db $10,$F0

eerie_speed_y_01F88E:
    db $18,$E8

main_eerie_01F890:
    LDA.w SpriteStatus_14C8,X               ;$01F890 |
    CMP.b #!StatusNormal_08                 ;$01F893 |
    BNE CODE_01F8C9                         ;$01F895 |
    LDA.b SpriteLock_9D                     ;$01F897 |
    BNE CODE_01F8C9                         ;$01F899 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01F89B |
    LDA.b SpriteNumber_9E,X                 ;$01F89E |
    CMP.b #!EerieWave_39                    ;$01F8A0 |
    BNE CODE_01F8C0                         ;$01F8A2 |
    LDA.b SpritePhase_C2,X                  ;$01F8A4 |
    AND.b #$01                              ;$01F8A6 |
    TAY                                     ;$01F8A8 |
    LDA.b SpriteYSpeed_AA,X                 ;$01F8A9 |
    CLC                                     ;$01F8AB |
    ADC.w DATA_01EBB4,Y                     ;$01F8AC |
    STA.b SpriteYSpeed_AA,X                 ;$01F8AF |
    CMP.w eerie_speed_y_01F88E,Y            ;$01F8B1 |
    BNE +                                   ;$01F8B4 |\
    INC.b SpritePhase_C2,X                  ;$01F8B6 |/
+   JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01F8B8 |
    JSR handle_eerie_offscreen_01AC21       ;$01F8BB |
    BRA CODE_01F8C3                         ;$01F8BE |

CODE_01F8C0:
    JSR handle_sprite_offscreen_01AC31      ;$01F8C0 |
CODE_01F8C3:
    JSR mario_sprite_interact_01A7E4        ;$01F8C3 |
    JSR set_animation_frame_018E5F          ;$01F8C6 |
CODE_01F8C9:
    JSR update_direction_019A15             ;$01F8C9 |
    JMP draw_16x16_sprite_019F0D            ;$01F8CC |

DATA_01F8CF:
    db $08,$F8

DATA_01F8D1:
    db $01,$02,$02,$01

main_big_boo_01F8D5:
    JSR handle_special_spr_offscreen_01AC2B ;$01F8D5 |
    LDA.b #$20                              ;$01F8D8 |
    BRA CODE_01F8E1                         ;$01F8DA |

main_boo_p_boo_block_01F8DC:
    JSR handle_sprite_offscreen_01AC31      ;$01F8DC |
    LDA.b #$10                              ;$01F8DF |
CODE_01F8E1:
    STA.w TileGenerateTrackB_18B6           ;$01F8E1 |
    LDA.w SpriteStatus_14C8,X               ;$01F8E4 |
    CMP.b #!StatusNormal_08                 ;$01F8E7 |
    BNE CODE_01F8EF                         ;$01F8E9 |
    LDA.b SpriteLock_9D                     ;$01F8EB |
    BEQ CODE_01F8F2                         ;$01F8ED |
CODE_01F8EF:
    JMP CODE_01F9CE                         ;$01F8EF |

CODE_01F8F2:
    JSR get_player_spr_relative_x_01AD30    ;$01F8F2 |
    LDA.w SpriteStun_1540,X                 ;$01F8F5 |
    BNE CODE_01F914                         ;$01F8F8 |
    LDA.b #$20                              ;$01F8FA |
    STA.w SpriteStun_1540,X                 ;$01F8FC |
    LDA.b SpritePhase_C2,X                  ;$01F8FF |
    BEQ CODE_01F90C                         ;$01F901 |
    LDA $0F                                 ;$01F903 |
    CLC                                     ;$01F905 |
    ADC.b #$0A                              ;$01F906 |
    CMP.b #$14                              ;$01F908 |
    BCC CODE_01F92F                         ;$01F90A |
CODE_01F90C:
    STZ.b SpritePhase_C2,X                  ;$01F90C |
    CPY.b PlayerDir_76                      ;$01F90E |
    BNE CODE_01F914                         ;$01F910 |
    INC.b SpritePhase_C2,X                  ;$01F912 |
CODE_01F914:
    LDA $0F                                 ;$01F914 |
    CLC                                     ;$01F916 |
    ADC.b #$0A                              ;$01F917 |
    CMP.b #$14                              ;$01F919 |
    BCC CODE_01F92F                         ;$01F91B |
    LDA.w SpriteTurnTimer_15AC,X            ;$01F91D |
    BNE CODE_01F971                         ;$01F920 |
    TYA                                     ;$01F922 |
    CMP.w SpriteDir_157C,X                  ;$01F923 |
    BEQ CODE_01F92F                         ;$01F926 |
    LDA.b #$1F                              ;$01F928 |
    STA.w SpriteTurnTimer_15AC,X            ;$01F92A |
    BRA CODE_01F971                         ;$01F92D |

CODE_01F92F:
    STZ.w SpriteAnimation_1602,X            ;$01F92F |
    LDA.b SpritePhase_C2,X                  ;$01F932 |
    BEQ CODE_01F989                         ;$01F934 |
    LDA.b #$03                              ;$01F936 |
    STA.w SpriteAnimation_1602,X            ;$01F938 |
    LDY.b SpriteNumber_9E,X                 ;$01F93B |
    CPY.b #!BigBoo_28                       ;$01F93D |
    BEQ CODE_01F948                         ;$01F93F |
    LDA.b #$00                              ;$01F941 |
    CPY.b #!BooBlock_AF                     ;$01F943 |
    BEQ CODE_01F948                         ;$01F945 |
    INC A                                   ;$01F947 |
CODE_01F948:
    AND.b Frame_13                          ;$01F948 |
    BNE CODE_01F96F                         ;$01F94A |
    INC.w SpriteAnimationTimer_1570,X       ;$01F94C |
    LDA.w SpriteAnimationTimer_1570,X       ;$01F94F |
    BNE CODE_01F959                         ;$01F952 |
    LDA.b #$20                              ;$01F954 |
    STA.w SpriteLava_1558,X                 ;$01F956 |
CODE_01F959:
    LDA.b SpriteXSpeed_B6,X                 ;$01F959 |
    BEQ CODE_01F962                         ;$01F95B |
    BPL CODE_01F961                         ;$01F95D |
    INC A                                   ;$01F95F |
    INC A                                   ;$01F960 |
CODE_01F961:
    DEC A                                   ;$01F961 |
CODE_01F962:
    STA.b SpriteXSpeed_B6,X                 ;$01F962 |
    LDA.b SpriteYSpeed_AA,X                 ;$01F964 |
    BEQ CODE_01F96D                         ;$01F966 |
    BPL CODE_01F96C                         ;$01F968 |
    INC A                                   ;$01F96A |
    INC A                                   ;$01F96B |
CODE_01F96C:
    DEC A                                   ;$01F96C |
CODE_01F96D:
    STA.b SpriteYSpeed_AA,X                 ;$01F96D |
CODE_01F96F:
    BRA CODE_01F9C8                         ;$01F96F |

CODE_01F971:
    CMP.b #$10                              ;$01F971 |
    BNE CODE_01F97F                         ;$01F973 |
    PHA                                     ;$01F975 |
    LDA.w SpriteDir_157C,X                  ;$01F976 |
    EOR.b #$01                              ;$01F979 |
    STA.w SpriteDir_157C,X                  ;$01F97B |
    PLA                                     ;$01F97E |
CODE_01F97F:
    LSR                                     ;$01F97F |
    LSR                                     ;$01F980 |
    LSR                                     ;$01F981 |
    TAY                                     ;$01F982 |
    LDA.w DATA_01F8D1,Y                     ;$01F983 |
    STA.w SpriteAnimation_1602,X            ;$01F986 |
CODE_01F989:
    STZ.w SpriteAnimationTimer_1570,X       ;$01F989 |
    LDA.b Frame_13                          ;$01F98C |
    AND.b #$07                              ;$01F98E |
    BNE CODE_01F9C8                         ;$01F990 |
    JSR get_player_spr_relative_x_01AD30    ;$01F992 |
    LDA.b SpriteXSpeed_B6,X                 ;$01F995 |
    CMP.w DATA_01F8CF,Y                     ;$01F997 |
    BEQ CODE_01F9A2                         ;$01F99A |
    CLC                                     ;$01F99C |
    ADC.w DATA_01EBB4,Y                     ;$01F99D |
    STA.b SpriteXSpeed_B6,X                 ;$01F9A0 |
CODE_01F9A2:
    LDA.b PlayerYPosMirror_D3               ;$01F9A2 |
    PHA                                     ;$01F9A4 |
    SEC                                     ;$01F9A5 |
    SBC.w TileGenerateTrackB_18B6           ;$01F9A6 |
    STA.b PlayerYPosMirror_D3               ;$01F9A9 |
    LDA.b PlayerYPosMirror_D3+1             ;$01F9AB |
    PHA                                     ;$01F9AD |
    SBC.b #$00                              ;$01F9AE |
    STA.b PlayerYPosMirror_D3+1             ;$01F9B0 |
    JSR CODE_01AD42                         ;$01F9B2 |
    PLA                                     ;$01F9B5 |
    STA.b PlayerYPosMirror_D3+1             ;$01F9B6 |
    PLA                                     ;$01F9B8 |
    STA.b PlayerYPosMirror_D3               ;$01F9B9 |
    LDA.b SpriteYSpeed_AA,X                 ;$01F9BB |
    CMP.w DATA_01F8CF,Y                     ;$01F9BD |
    BEQ CODE_01F9C8                         ;$01F9C0 |
    CLC                                     ;$01F9C2 |
    ADC.w DATA_01EBB4,Y                     ;$01F9C3 |
    STA.b SpriteYSpeed_AA,X                 ;$01F9C6 |
CODE_01F9C8:
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01F9C8 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01F9CB |
CODE_01F9CE:
    LDA.b SpriteNumber_9E,X                 ;$01F9CE |
    CMP.b #!BooBlock_AF                     ;$01F9D0 |
    BNE CODE_01FA3D                         ;$01F9D2 |
    LDA.b SpriteXSpeed_B6,X                 ;$01F9D4 |
    BPL CODE_01F9DB                         ;$01F9D6 |
    EOR.b #$FF                              ;$01F9D8 |
    INC A                                   ;$01F9DA |
CODE_01F9DB:
    LDY.b #$00                              ;$01F9DB |
    CMP.b #$08                              ;$01F9DD |
    BCS CODE_01FA09                         ;$01F9DF |
    PHA                                     ;$01F9E1 |
    LDA.w dscccccc_1662,X                   ;$01F9E2 |
    PHA                                     ;$01F9E5 |
    LDA.w dpmksPiS_167A,X                   ;$01F9E6 |
    PHA                                     ;$01F9E9 |
    ORA.b #$80                              ;$01F9EA |
    STA.w dpmksPiS_167A,X                   ;$01F9EC |
    LDA.b #$0C                              ;$01F9EF |
    STA.w dscccccc_1662,X                   ;$01F9F1 |
    JSR player_solid_spr_interact_01B457    ;$01F9F4 |
    PLA                                     ;$01F9F7 |
    STA.w dpmksPiS_167A,X                   ;$01F9F8 |
    PLA                                     ;$01F9FB |
    STA.w dscccccc_1662,X                   ;$01F9FC |
    PLA                                     ;$01F9FF |
    LDY.b #$01                              ;$01FA00 |
    CMP.b #$04                              ;$01FA02 |
    BCS CODE_01FA15                         ;$01FA04 |
    INY                                     ;$01FA06 |
    BRA CODE_01FA15                         ;$01FA07 |

CODE_01FA09:
    LDA.w SpriteStatus_14C8,X               ;$01FA09 |
    CMP.b #!StatusNormal_08                 ;$01FA0C |
    BNE CODE_01FA15                         ;$01FA0E |
    PHY                                     ;$01FA10 |
    JSR mario_sprite_interact_01A7E4        ;$01FA11 |
    PLY                                     ;$01FA14 |
CODE_01FA15:
    TYA                                     ;$01FA15 |
    STA.w SpriteAnimation_1602,X            ;$01FA16 |
    JSR draw_16x16_sprite_019F0D            ;$01FA19 |
    LDA.w SpriteAnimation_1602,X            ;$01FA1C |
    LDY.w SpriteOAMIndex_15EA,X             ;$01FA1F |
    PHX                                     ;$01FA22 |
    TAX                                     ;$01FA23 |
    LDA.w boo_block_tiles_01FA37,X          ;$01FA24 |
    STA.w $0302,Y                           ;$01FA27 |
    LDA.w $0303,Y                           ;$01FA2A |
    AND.b #$F1                              ;$01FA2D |
    ORA.w boo_block_gfx_prop_01FA3A,X       ;$01FA2F |
    STA.w $0303,Y                           ;$01FA32 |
    PLX                                     ;$01FA35 |
    RTS                                     ;$01FA36 |

boo_block_tiles_01FA37:
    db $8C,$C8,$CA

boo_block_gfx_prop_01FA3A:
    db $0E,$02,$02

CODE_01FA3D:
    LDA.w SpriteStatus_14C8,X               ;$01FA3D |
    CMP.b #!StatusNormal_08                 ;$01FA40 |
    BNE +                                   ;$01FA42 |
    JSR mario_sprite_interact_01A7E4        ;$01FA44 |
+   JSL CODE_038398                         ;$01FA47 |
    RTS                                     ;$01FA4B |

DATA_01FA4C:
    db $40,$00

iggy_ball_tiles_01FA4E:
    db $4A,$4C,$4A,$4C

DATA_01FA52:
    db $35,$35,$F5,$F5

DATA_01FA56:
    db $10,$F0

main_iggys_ball_01FA58:
    JSR draw_16x16_sprite_019F0D            ;$01FA58 |
    LDY.w SpriteDir_157C,X                  ;$01FA5B |
    LDA.w DATA_01FA4C,Y                     ;$01FA5E |
    STA $00                                 ;$01FA61 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01FA63 |
    LDA.b Frame_14                          ;$01FA66 |
    LSR                                     ;$01FA68 |
    LSR                                     ;$01FA69 |
    AND.b #$03                              ;$01FA6A |
    PHX                                     ;$01FA6C |
    TAX                                     ;$01FA6D |
    LDA.w iggy_ball_tiles_01FA4E,X          ;$01FA6E |
    STA.w $0302,Y                           ;$01FA71 |
    LDA.w DATA_01FA52,X                     ;$01FA74 |
    EOR $00                                 ;$01FA77 |
    STA.w $0303,Y                           ;$01FA79 |
    PLX                                     ;$01FA7C |
    LDA.b SpriteLock_9D                     ;$01FA7D |
    BNE .return_01FAB3                      ;$01FA7F |
    LDY.w SpriteDir_157C,X                  ;$01FA81 |
    LDA.w DATA_01FA56,Y                     ;$01FA84 |
    STA.b SpriteXSpeed_B6,X                 ;$01FA87 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01FA89 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01FA8C |
    LDA.b SpriteYSpeed_AA,X                 ;$01FA8F |
    CMP.b #$40                              ;$01FA91 |
    BPL +                                   ;$01FA93 |\
    CLC                                     ;$01FA95 ||
    ADC.b #$04                              ;$01FA96 ||
    STA.b SpriteYSpeed_AA,X                 ;$01FA98 |/
+   JSR iggy_ball_plat_interact_01FF98      ;$01FA9A |
    BCC +                                   ;$01FA9D |\
    LDA.b #$F0                              ;$01FA9F ||
    STA.b SpriteYSpeed_AA,X                 ;$01FAA1 |/
+   JSR mario_sprite_interact_01A7E4        ;$01FAA3 |
    LDA.b SpriteYPosLow_D8,X                ;$01FAA6 |
    CMP.b #$44                              ;$01FAA8 |
    BCC .return_01FAB3                      ;$01FAAA |
    CMP.b #$50                              ;$01FAAC |
    BCS .return_01FAB3                      ;$01FAAE |
    JSR spin_kill_sprite_019ACB             ;$01FAB0 |
.return_01FAB3:
    RTS                                     ;$01FAB3 |

    db $FF,$01,$00,$80,$60,$A0,$40,$D0
    db $D8,$C0,$C8,$0C,$F4

main_koopa_kid_01FAC1:
    LDA.b SpritePhase_C2,X                  ;$01FAC1 |
    JSL execute_pointer_0086DF              ;$01FAC3 |

.KoopaKidPtrs:
    dw wall_koopa_kids_01CDAB               ;$01FAC7 | 0 Morton
    dw wall_koopa_kids_01CDAB               ;$01FAC9 | 1 Roy
    dw wall_koopa_kids_01CDAB               ;$01FACB | 2 Ludwig
    dw platform_koopa_kids_01FAF5           ;$01FACD | 3 Iggy
    dw platform_koopa_kids_01FAF5           ;$01FACF | 4 Larry
    dw pipe_koopa_kids_01CD2A               ;$01FAD1 | 5 Lemmy
    dw pipe_koopa_kids_01CD2A               ;$01FAD3 | 6 Wendy

DATA_01FAD5:
    db $00,$FC,$F8,$F8,$F8,$F8,$F8,$F8
DATA_01FADD:
    db $F8,$F8,$F8,$F4,$F0,$F0,$EC,$EC
DATA_01FAE5:
    db $00,$01,$02,$00,$01,$02,$00,$01
    db $02,$00,$01,$02,$00,$01,$02,$01

platform_koopa_kids_01FAF5:
    LDA.b SpriteLock_9D                     ;$01FAF5 |
    ORA.w SpritePlayerContact_154C,X        ;$01FAF7 |
    BNE +                                   ;$01FAFA |\
    JSR get_player_spr_relative_x_01AD30    ;$01FAFC ||
    STY $00                                 ;$01FAFF ||
    LDA.b Mode7Angle_36                     ;$01FB01 ||
    ASL                                     ;$01FB03 ||
    ROL                                     ;$01FB04 ||
    AND.b #$01                              ;$01FB05 ||
    CMP $00                                 ;$01FB07 ||
    BNE +                                   ;$01FB09 ||
    INC.w Sprite_1534,X                     ;$01FB0B ||
    LDA.w Sprite_1534,X                     ;$01FB0E ||
    AND.b #$7F                              ;$01FB11 ||
    BNE +                                   ;$01FB13 ||
    LDA.b #$7F                              ;$01FB15 ||
    STA.w SpriteSprContact_1564,X           ;$01FB17 |/
+   STZ.w SpriteOffscreenX_15A0,X           ;$01FB1A |
    LDA.w Sprite_163E,X                     ;$01FB1D |
    BEQ .not_dying_01FB36                   ;$01FB20 |\
    DEC A                                   ;$01FB22 ||
    BNE +                                   ;$01FB23 ||\ Kill Platform Kid and trigger level end
    INC.w CutsceneID_13C6                   ;$01FB25 |||
    LDA.b #$FF                              ;$01FB28 |||
    STA.w EndLevelTimer_1493                ;$01FB2A |||
    LDA.b #!MusicBossClear_0B               ;$01FB2D |||
    STA.w SPCIO2_1DFB                       ;$01FB2F |||
    STZ.w SpriteStatus_14C8,X               ;$01FB32 ||/
+   RTS                                     ;$01FB35 |/

.not_dying_01FB36:
    JSL load_tweaker_bytes_07F7A0           ;$01FB36 |
    LDA.b SpriteLock_9D                     ;$01FB3A |
    BEQ .CODE_01FB41                        ;$01FB3C |
    JMP .CODE_01FC08                        ;$01FB3E |

.CODE_01FB41:
    LDA.w Sprite_160E,X                     ;$01FB41 |
    BEQ .CODE_01FB7B                        ;$01FB44 |
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01FB46 |
    JSR sub_spr_y_pos_no_grvty_01ABD8       ;$01FB49 |
    LDA.b SpriteYSpeed_AA,X                 ;$01FB4C |
    CMP.b #$40                              ;$01FB4E |
    BPL .CODE_01FB56                        ;$01FB50 |
    INC.b SpriteYSpeed_AA,X                 ;$01FB52 |
    INC.b SpriteYSpeed_AA,X                 ;$01FB54 |
.CODE_01FB56:
    LDA.b SpriteYPosLow_D8,X                ;$01FB56 |
    CMP.b #$58                              ;$01FB58 |
    BCC .CODE_01FB6E                        ;$01FB5A |
    CMP.b #$80                              ;$01FB5C |
    BCS .CODE_01FB6E                        ;$01FB5E |
    LDA.b #!SFXLemmyWendyLava_20            ;$01FB60 |
    STA.w SPCIO3_1DFC                       ;$01FB62 |
    LDA.b #$50                              ;$01FB65 |
    STA.w Sprite_163E,X                     ;$01FB67 |
    JSL kill_most_sprites_03A6C8            ;$01FB6A |
.CODE_01FB6E:
    LDA.b SpriteXPosLow_E4,X                ;$01FB6E |
    STA.w IggyLarryTempXPos_14B8            ;$01FB70 |
    LDA.b SpriteYPosLow_D8,X                ;$01FB73 |
    STA.w IggyLarryTempYPos_14BA            ;$01FB75 |
    JMP .CODE_01FC0E                        ;$01FB78 |

.CODE_01FB7B:
    JSR sub_spr_x_pos_no_grvty_01ABCC       ;$01FB7B |
    LDA.b Frame_13                          ;$01FB7E |
    AND.b #$1F                              ;$01FB80 |
    ORA.w SpriteSprContact_1564,X           ;$01FB82 |
    BNE .CODE_01FB99                        ;$01FB85 |
    LDA.w SpriteDir_157C,X                  ;$01FB87 |
    PHA                                     ;$01FB8A |
    JSR face_mario_01857C                   ;$01FB8B |
    PLA                                     ;$01FB8E |
    CMP.w SpriteDir_157C,X                  ;$01FB8F |
    BEQ .CODE_01FB99                        ;$01FB92 |
    LDA.b #$10                              ;$01FB94 |
    STA.w SpriteTurnTimer_15AC,X            ;$01FB96 |
.CODE_01FB99:
    STZ.b SpriteYSpeed_AA,X                 ;$01FB99 |
    STZ.b SpriteXSpeed_B6,X                 ;$01FB9B |
    LDA.b Mode7Angle_36                     ;$01FB9D |
    BPL .CODE_01FBA4                        ;$01FB9F |
    CLC                                     ;$01FBA1 |
    ADC.b #$08                              ;$01FBA2 |
.CODE_01FBA4:
    LSR                                     ;$01FBA4 |
    LSR                                     ;$01FBA5 |
    LSR                                     ;$01FBA6 |
    LSR                                     ;$01FBA7 |
    TAY                                     ;$01FBA8 |
    STY $00                                 ;$01FBA9 |
    EOR.b #$FF                              ;$01FBAB |
    INC A                                   ;$01FBAD |
    AND.b #$0F                              ;$01FBAE |
    STA $01                                 ;$01FBB0 |
    LDA.w SpritePlayerContact_154C,X        ;$01FBB2 |
    BNE .CODE_01FBD9                        ;$01FBB5 |
    LDA.b Mode7Angle_36+1                   ;$01FBB7 |
    BNE .CODE_01FBC9                        ;$01FBB9 |
    LDA.b SpriteXPosLow_E4,X                ;$01FBBB |
    CMP.b #$78                              ;$01FBBD |
    BCC .CODE_01FBC5                        ;$01FBBF |
    LDA.b #$FF                              ;$01FBC1 |
    BRA .CODE_01FBEE                        ;$01FBC3 |

.CODE_01FBC5:
    LDA.b #$01                              ;$01FBC5 |
    BRA .CODE_01FBEE                        ;$01FBC7 |

.CODE_01FBC9:
    LDY $01                                 ;$01FBC9 |
    LDA.b SpriteXPosLow_E4,X                ;$01FBCB |
    CMP.b #$78                              ;$01FBCD |
    BCS .CODE_01FBD5                        ;$01FBCF |
    LDA.b #$01                              ;$01FBD1 |
    BRA .CODE_01FBEE                        ;$01FBD3 |

.CODE_01FBD5:
    LDA.b #$FF                              ;$01FBD5 |
    BRA .CODE_01FBEE                        ;$01FBD7 |

.CODE_01FBD9:
    LDA.b Mode7Angle_36+1                   ;$01FBD9 |
    BNE .CODE_01FBE7                        ;$01FBDB |
    LDY $00                                 ;$01FBDD |
    LDA.w DATA_01FADD,Y                     ;$01FBDF |
    EOR.b #$FF                              ;$01FBE2 |
    INC A                                   ;$01FBE4 |
    BRA .CODE_01FBEC                        ;$01FBE5 |

.CODE_01FBE7:
    LDY $01                                 ;$01FBE7 |
    LDA.w DATA_01FADD,Y                     ;$01FBE9 |
.CODE_01FBEC:
    ASL                                     ;$01FBEC |
    ASL                                     ;$01FBED |
.CODE_01FBEE:
    STA.b SpriteXSpeed_B6,X                 ;$01FBEE |
    INC.w SpriteAnimationTimer_1570,X       ;$01FBF0 |
    LDA.b SpriteXSpeed_B6,X                 ;$01FBF3 |
    BEQ .CODE_01FBFA                        ;$01FBF5 |
    INC.w SpriteAnimationTimer_1570,X       ;$01FBF7 |
.CODE_01FBFA:
    LDA.w SpriteAnimationTimer_1570,X       ;$01FBFA |
    LSR                                     ;$01FBFD |
    LSR                                     ;$01FBFE |
    AND.b #$0F                              ;$01FBFF |
    TAY                                     ;$01FC01 |
    LDA.w DATA_01FAE5,Y                     ;$01FC02 |
    STA.w SpriteAnimation_1602,X            ;$01FC05 |
.CODE_01FC08:
    JSR koopa_kid_plat_interact_01FD50      ;$01FC08 |
    JSR CODE_01FC62                         ;$01FC0B |
.CODE_01FC0E:
    LDA.w SpritePlayerContact_154C,X        ;$01FC0E |
    BNE .CODE_01FC4E                        ;$01FC11 |
    LDA.w SpriteDir_157C,X                  ;$01FC13 |
    PHA                                     ;$01FC16 |
    LDY.w SpriteTurnTimer_15AC,X            ;$01FC17 |
    BEQ .CODE_01FC2A                        ;$01FC1A |
    CPY.b #$08                              ;$01FC1C |
    BCC .CODE_01FC25                        ;$01FC1E |
    EOR.b #$01                              ;$01FC20 |
    STA.w SpriteDir_157C,X                  ;$01FC22 |
.CODE_01FC25:
    LDA.b #$06                              ;$01FC25 |
    STA.w SpriteAnimation_1602,X            ;$01FC27 |
.CODE_01FC2A:
    LDA.w SpriteSprContact_1564,X           ;$01FC2A |
    BEQ .CODE_01FC46                        ;$01FC2D |
    PHA                                     ;$01FC2F |
    LSR                                     ;$01FC30 |
    LSR                                     ;$01FC31 |
    LSR                                     ;$01FC32 |
    TAY                                     ;$01FC33 |
    LDA.w DATA_01FD95,Y                     ;$01FC34 |
    STA.w SpriteAnimation_1602,X            ;$01FC37 |
    PLA                                     ;$01FC3A |
    CMP.b #$28                              ;$01FC3B |
    BNE .CODE_01FC46                        ;$01FC3D |
    LDA.b SpriteLock_9D                     ;$01FC3F |
    BNE .CODE_01FC46                        ;$01FC41 |
    JSR throw_ball_01FDA7                   ;$01FC43 |
.CODE_01FC46:
    JSR CODE_01FEBC                         ;$01FC46 |
    PLA                                     ;$01FC49 |
    STA.w SpriteDir_157C,X                  ;$01FC4A |
    RTS                                     ;$01FC4D |

.CODE_01FC4E:
    CMP.b #$10                              ;$01FC4E |
    BCC .CODE_01FC5A                        ;$01FC50 |
.CODE_01FC52:
    LDA.b #$03                              ;$01FC52 |
    STA.w SpriteAnimation_1602,X            ;$01FC54 |
    JMP CODE_01FEBC                         ;$01FC57 |

.CODE_01FC5A:
    CMP.b #$08                              ;$01FC5A |
    BCC .CODE_01FC52                        ;$01FC5C |
    JSR CODE_01FF5B                         ;$01FC5E |
return_01FC61:
    RTS                                     ;$01FC61 |

CODE_01FC62:
    LDA.b PlayerAnimation_71                ;$01FC62 |
    CMP.b #!AniHurt_01                      ;$01FC64 |
    BCS return_01FC61                       ;$01FC66 |
    LDA.w Sprite_160E,X                     ;$01FC68 |
    BNE return_01FC61                       ;$01FC6B |
    LDA.b SpriteXPosLow_E4,X                ;$01FC6D |
    CMP.b #$20                              ;$01FC6F |
    BCC CODE_01FC77                         ;$01FC71 |
    CMP.b #$D8                              ;$01FC73 |
    BCC CODE_01FC84                         ;$01FC75 |
CODE_01FC77:
    LDA.w IggyLarryTempXPos_14B8            ;$01FC77 |
    STA.b SpriteXPosLow_E4,X                ;$01FC7A |
    LDA.w IggyLarryTempYPos_14BA            ;$01FC7C |
    STA.b SpriteYPosLow_D8,X                ;$01FC7F |
    INC.w Sprite_160E,X                     ;$01FC81 |
CODE_01FC84:
    LDA.w IggyLarryTempXPos_14B8            ;$01FC84 |
    SEC                                     ;$01FC87 |
    SBC.b #$08                              ;$01FC88 |
    STA $00                                 ;$01FC8A |
    LDA.w IggyLarryTempYPos_14BA            ;$01FC8C |
    CLC                                     ;$01FC8F |
    ADC.b #$60                              ;$01FC90 |
    STA $01                                 ;$01FC92 |
    LDA.b #$0F                              ;$01FC94 |
    STA $02                                 ;$01FC96 |
    LDA.b #$0C                              ;$01FC98 |
    STA $03                                 ;$01FC9A |
    STZ $08                                 ;$01FC9C |
    STZ $09                                 ;$01FC9E |
    LDA.b PlayerXPosScrRel_7E               ;$01FCA0 |
    CLC                                     ;$01FCA2 |
    ADC.b #$02                              ;$01FCA3 |
    STA $04                                 ;$01FCA5 |
    LDA.b PlayerYPosScrRel_80               ;$01FCA7 |
    CLC                                     ;$01FCA9 |
    ADC.b #$10                              ;$01FCAA |
    STA $05                                 ;$01FCAC |
    LDA.b #$0C                              ;$01FCAE |
    STA $06                                 ;$01FCB0 |
    LDA.b #$0E                              ;$01FCB2 |
    STA $07                                 ;$01FCB4 |
    STZ $0A                                 ;$01FCB6 |
    STZ $0B                                 ;$01FCB8 |
    JSL check_for_contact_03B72B            ;$01FCBA |
    BCC CODE_01FD0A                         ;$01FCBE |
    LDA.w SpriteLava_1558,X                 ;$01FCC0 |
    BNE return_01FD09                       ;$01FCC3 |
    LDA.b #$08                              ;$01FCC5 |
    STA.w SpriteLava_1558,X                 ;$01FCC7 |
    LDA.b PlayerInAir_72                    ;$01FCCA |
    BEQ CODE_01FD05                         ;$01FCCC |
    LDA.b #!SFXEnemyHurt_28                 ;$01FCCE |
    STA.w SPCIO3_1DFC                       ;$01FCD0 |
    JSL boost_mario_speed_01AA33            ;$01FCD3 |
    LDA.b SpriteXPosLow_E4,X                ;$01FCD7 |
    PHA                                     ;$01FCD9 |
    LDA.b SpriteYPosLow_D8,X                ;$01FCDA |
    PHA                                     ;$01FCDC |
    LDA.w IggyLarryTempXPos_14B8            ;$01FCDD |
    SEC                                     ;$01FCE0 |
    SBC.b #$08                              ;$01FCE1 |
    STA.b SpriteXPosLow_E4,X                ;$01FCE3 |
    LDA.w IggyLarryTempYPos_14BA            ;$01FCE5 |
    SEC                                     ;$01FCE8 |
    SBC.b #$10                              ;$01FCE9 |
    STA.b SpriteYPosLow_D8,X                ;$01FCEB |
    STZ.w SpriteOffscreenX_15A0,X           ;$01FCED |
    JSL display_contact_gfx_01AB99          ;$01FCF0 |
    PLA                                     ;$01FCF4 |
    STA.b SpriteYPosLow_D8,X                ;$01FCF5 |
    PLA                                     ;$01FCF7 |
    STA.b SpriteXPosLow_E4,X                ;$01FCF8 |
    LDA.w SpritePlayerContact_154C,X        ;$01FCFA |
    BNE return_01FD09                       ;$01FCFD |
    LDA.b #$18                              ;$01FCFF |
    STA.w SpritePlayerContact_154C,X        ;$01FD01 |
    RTS                                     ;$01FD04 |

CODE_01FD05:
    JSL hurt_mario_00F5B7                   ;$01FD05 |
return_01FD09:
    RTS                                     ;$01FD09 |

CODE_01FD0A:
    LDY.b #$0A                              ;$01FD0A |
CODE_01FD0C:
    STY.w SpriteInterIndex_1695             ;$01FD0C |
    LDA.w ExtSprNumber_170B,Y               ;$01FD0F |
    CMP.b #$05                              ;$01FD12 |
    BNE CODE_01FD4A                         ;$01FD14 |
    LDA.w ExtSprXPosLow_171F,Y              ;$01FD16 |
    SEC                                     ;$01FD19 |
    SBC.b Layer1XPos_1A                     ;$01FD1A |
    STA $04                                 ;$01FD1C |
    STZ $0A                                 ;$01FD1E |
    LDA.w ExtSprYPosLow_1715,Y              ;$01FD20 |
    SEC                                     ;$01FD23 |
    SBC.b Layer1YPos_1C                     ;$01FD24 |
    STA $05                                 ;$01FD26 |
    STZ $0B                                 ;$01FD28 |
    LDA.b #$08                              ;$01FD2A |
    STA $06                                 ;$01FD2C |
    STA $07                                 ;$01FD2E |
    JSL check_for_contact_03B72B            ;$01FD30 |
    BCC CODE_01FD4A                         ;$01FD34 |
    LDA.b #$01                              ;$01FD36 |
    STA.w ExtSprNumber_170B,Y               ;$01FD38 |
    LDA.b #$0F                              ;$01FD3B |
    STA.w ExtSprTimer_176F,Y                ;$01FD3D |
    LDA.b #!SFXHitHead_01                   ;$01FD40 |
    STA.w SPCIO0_1DF9                       ;$01FD42 |
    LDA.b #$10                              ;$01FD45 |
    STA.w SpritePlayerContact_154C,X        ;$01FD47 |
CODE_01FD4A:
    DEY                                     ;$01FD4A |
    CPY.b #$07                              ;$01FD4B |
    BNE CODE_01FD0C                         ;$01FD4D |
    RTS                                     ;$01FD4F |

koopa_kid_plat_interact_01FD50:
    LDA.b SpriteXPosLow_E4,X                ;$01FD50 |
    CLC                                     ;$01FD52 |
    ADC.b #$08                              ;$01FD53 |
    STA.w IggyLarryPlatIntXPos_14B4         ;$01FD55 |
    LDA.w SpriteXPosHigh_14E0,X             ;$01FD58 |
    ADC.b #$00                              ;$01FD5B |
    STA.w IggyLarryPlatIntXPos_14B4+1       ;$01FD5D |
    LDA.b SpriteYPosLow_D8,X                ;$01FD60 |
    CLC                                     ;$01FD62 |
    ADC.b #$2F                              ;$01FD63 |
    STA.w IggyLarryPlatIntYPos_14B6         ;$01FD65 |
    LDA.w SpriteYPosHigh_14D4,X             ;$01FD68 |
    ADC.b #$00                              ;$01FD6B |
    STA.w IggyLarryPlatIntYPos_14B6+1       ;$01FD6D |
    REP #$20                                ;$01FD70 | A->16
    LDA.b Mode7Angle_36                     ;$01FD72 |
    EOR.w #$01FF                            ;$01FD74 |
    INC A                                   ;$01FD77 |
    AND.w #$01FF                            ;$01FD78 |
    STA.b Mode7Angle_36                     ;$01FD7B |
    SEP #$20                                ;$01FD7D | A->8
    PHX                                     ;$01FD7F |
    JSL sprite_iggy_plat_interact_01CC9D    ;$01FD80 |
    PLX                                     ;$01FD84 |
    REP #$20                                ;$01FD85 | A->16
    LDA.b Mode7Angle_36                     ;$01FD87 |
    EOR.w #$01FF                            ;$01FD89 |
    INC A                                   ;$01FD8C |
    AND.w #$01FF                            ;$01FD8D |
    STA.b Mode7Angle_36                     ;$01FD90 |
    SEP #$20                                ;$01FD92 | A->8
    RTS                                     ;$01FD94 |

DATA_01FD95:
    db $04,$0B,$0B,$0B,$0B,$0A,$0A,$09
    db $09,$08,$08,$07,$04,$05,$05,$05
ball_position_disp_x_01FDA5:
    db $08,$F8

throw_ball_01FDA7:
    LDY.b #$05                              ;$01FDA7 |
CODE_01FDA9:
    LDA.w SpriteStatus_14C8,Y               ;$01FDA9 |
    BEQ generate_ball_01FDB2                ;$01FDAC |
    DEY                                     ;$01FDAE |
    BPL CODE_01FDA9                         ;$01FDAF |
    RTS                                     ;$01FDB1 |

generate_ball_01FDB2:
    LDA.b #!SFXYoshiSpit_20                 ;$01FDB2 |
    STA.w SPCIO0_1DF9                       ;$01FDB4 |
    LDA.b #!StatusNormal_08                 ;$01FDB7 |
    STA.w SpriteStatus_14C8,Y               ;$01FDB9 |
    LDA.b #!IggyBall_A7                     ;$01FDBC |
    STA.w SpriteNumber_9E,Y                 ;$01FDBE |
    PHX                                     ;$01FDC1 |
    TYX                                     ;$01FDC2 |
    JSL init_sprite_tables_07F7D2           ;$01FDC3 |
    PLX                                     ;$01FDC7 |
    PHX                                     ;$01FDC8 |
    LDA.w SpriteDir_157C,X                  ;$01FDC9 |
    STA.w SpriteDir_157C,Y                  ;$01FDCC |
    TAX                                     ;$01FDCF |
    LDA.w IggyLarryTempXPos_14B8            ;$01FDD0 |
    SEC                                     ;$01FDD3 |
    SBC.b #$08                              ;$01FDD4 |
    ADC.w ball_position_disp_x_01FDA5,X     ;$01FDD6 |
    STA.w SpriteXPosLow_E4,Y                ;$01FDD9 |
    LDA.b #$00                              ;$01FDDC |
    STA.w SpriteXPosHigh_14E0,Y             ;$01FDDE |
    LDA.w IggyLarryTempYPos_14BA            ;$01FDE1 |
    SEC                                     ;$01FDE4 |
    SBC.b #$18                              ;$01FDE5 |
    STA.w SpriteYPosLow_D8,Y                ;$01FDE7 |
    LDA.b #$00                              ;$01FDEA |
    SBC.b #$00                              ;$01FDEC |
    STA.w SpriteYPosHigh_14D4,Y             ;$01FDEE |
    PLX                                     ;$01FDF1 |
    RTS                                     ;$01FDF2 |

DATA_01FDF3:
    db $F7,$FF,$00,$F8,$F7,$FF,$00,$F8
    db $F8,$00,$00,$F8,$FB,$03,$00,$F8
    db $F8,$00,$00,$F8,$FA,$02,$00,$F8
    db $00,$00,$F8,$00,$00,$F8,$00,$F8
    db $00,$00,$00,$00,$FB,$F8,$00,$F8
    db $F4,$F8,$00,$F8,$00,$F8,$00,$F8
    db $09,$09,$00,$10,$09,$09,$00,$10
    db $08,$08,$00,$10,$05,$05,$00,$10
    db $08,$08,$00,$10,$06,$06,$00,$10
    db $00,$08,$08,$08,$00,$10,$00,$10
    db $00,$08,$00,$08,$05,$10,$00,$10
    db $0C,$10,$00,$10,$00,$10,$00,$10
DATA_01FE53:
    db $FA,$F2,$00,$09,$F9,$F1,$00,$08
    db $F8,$F0,$00,$08,$FE,$F6,$00,$08
    db $FC,$F4,$00,$08,$FF,$F7,$00,$08
    db $00,$F0,$F8,$F0,$00,$00,$00,$00
    db $00,$00,$00,$00,$FC,$00,$00,$00
    db $F9,$00,$00,$00,$00,$08,$00,$08
DATA_01FE83:
    db $00,$0C,$02,$0A,$00,$0C,$22,$0A
    db $00,$0C,$20,$0A,$00,$0C,$20,$0A
    db $00,$0C,$20,$0A,$00,$0C,$20,$0A
    db $24,$1C,$04,$1C,$0E,$0D,$0E,$0D
    db $0E,$1D,$0E,$1D,$4A,$0D,$0E,$0D
    db $4A,$0D,$0E,$0D,$20,$0A,$20,$0A
DATA_01FEB3:
    db $06,$02,$08

DATA_01FEB6:
    db $02

DATA_01FEB7:
    db $00,$02,$00,$37,$3B

CODE_01FEBC:
    LDY.b SpritePhase_C2,X                  ;$01FEBC |
    LDA.w DATA_01FEB7,Y                     ;$01FEBE |
    STA $0D                                 ;$01FEC1 |
    STY $05                                 ;$01FEC3 |
    LDY.w SpriteOAMIndex_15EA,X             ;$01FEC5 |
    LDA.w SpriteDir_157C,X                  ;$01FEC8 |
    LSR                                     ;$01FECB |
    ROR                                     ;$01FECC |
    LSR                                     ;$01FECD |
    AND.b #$40                              ;$01FECE |
    EOR.b #$40                              ;$01FED0 |
    STA $02                                 ;$01FED2 |
    LDA.w SpriteAnimation_1602,X            ;$01FED4 |
    ASL                                     ;$01FED7 |
    ASL                                     ;$01FED8 |
    STA $03                                 ;$01FED9 |
    PHX                                     ;$01FEDB |
    LDX.b #$03                              ;$01FEDC |
CODE_01FEDE:
    PHX
    TXA                                     ;$01FEDF |
    CLC                                     ;$01FEE0 |
    ADC $03                                 ;$01FEE1 |
    TAX                                     ;$01FEE3 |
    PHX                                     ;$01FEE4 |
    LDA $02                                 ;$01FEE5 |
    BEQ CODE_01FEEE                         ;$01FEE7 |
    TXA                                     ;$01FEE9 |
    CLC                                     ;$01FEEA |
    ADC.b #$30                              ;$01FEEB |
    TAX                                     ;$01FEED |
CODE_01FEEE:
    LDA.w IggyLarryTempXPos_14B8            ;$01FEEE |
    SEC                                     ;$01FEF1 |
    SBC.b #$08                              ;$01FEF2 |
    CLC                                     ;$01FEF4 |
    ADC.w DATA_01FDF3,X                     ;$01FEF5 |
    STA.w $0300,Y                           ;$01FEF8 |
    PLX                                     ;$01FEFB |
    LDA.w IggyLarryTempYPos_14BA            ;$01FEFC |
    CLC                                     ;$01FEFF |
    ADC.b #$60                              ;$01FF00 |
    CLC                                     ;$01FF02 |
    ADC.w DATA_01FE53,X                     ;$01FF03 |
    STA.w $0301,Y                           ;$01FF06 |
    LDA.w DATA_01FE83,X                     ;$01FF09 |
    STA.w $0302,Y                           ;$01FF0C |
    PHX                                     ;$01FF0F |
    LDX $05                                 ;$01FF10 |
    CPX.b #$03                              ;$01FF12 |
    BNE CODE_01FF22                         ;$01FF14 |
    CMP.b #$05                              ;$01FF16 |
    BCS CODE_01FF22                         ;$01FF18 |
    LSR                                     ;$01FF1A |
    TAX                                     ;$01FF1B |
    LDA.w DATA_01FEB3,X                     ;$01FF1C |
    STA.w $0302,Y                           ;$01FF1F |
CODE_01FF22:
    LDA.w $0302,Y                           ;$01FF22 |
    CMP.b #$4A                              ;$01FF25 |
    LDA $0D                                 ;$01FF27 |
    BCC CODE_01FF2D                         ;$01FF29 |
    LDA.b #$35                              ;$01FF2B |
CODE_01FF2D:
    ORA $02                                 ;$01FF2D |
    STA.w $0303,Y                           ;$01FF2F |
    PLA                                     ;$01FF32 |
    AND.b #$03                              ;$01FF33 |
    TAX                                     ;$01FF35 |
    PHY                                     ;$01FF36 |
    TYA                                     ;$01FF37 |
    LSR                                     ;$01FF38 |
    LSR                                     ;$01FF39 |
    TAY                                     ;$01FF3A |
    LDA.w DATA_01FEB6,X                     ;$01FF3B |
    STA.w OAMTileSize_0420+$40,Y            ;$01FF3E | $0460,Y
    PLY                                     ;$01FF41 |
    INY                                     ;$01FF42 |
    INY                                     ;$01FF43 |
    INY                                     ;$01FF44 |
    INY                                     ;$01FF45 |
    PLX                                     ;$01FF46 |
    DEX                                     ;$01FF47 |
    BPL CODE_01FEDE                         ;$01FF48 |
    PLX                                     ;$01FF4A |
    LDY.b #$FF                              ;$01FF4B |
    LDA.b #$03                              ;$01FF4D |
    JSR finish_OAM_write_01B7BB             ;$01FF4F |
    RTS                                     ;$01FF52 |

DATA_01FF53:
    db $2C,$2E,$2C,$2E

DATA_01FF57:
    db $00,$00,$40,$00

CODE_01FF5B:
    PHX
    LDY.b SpritePhase_C2,X                  ;$01FF5C |
    LDA.w DATA_01FEB7,Y                     ;$01FF5E |
    STA $0D                                 ;$01FF61 |
    LDY.b #$70                              ;$01FF63 |
    LDA.w IggyLarryTempXPos_14B8            ;$01FF65 |
    SEC                                     ;$01FF68 |
    SBC.b #$08                              ;$01FF69 |
    STA.w $0300,Y                           ;$01FF6B |
    LDA.w IggyLarryTempYPos_14BA            ;$01FF6E |
    CLC                                     ;$01FF71 |
    ADC.b #$60                              ;$01FF72 |
    STA.w $0301,Y                           ;$01FF74 |
    LDA.b Frame_14                          ;$01FF77 |
    LSR                                     ;$01FF79 |
    AND.b #$03                              ;$01FF7A |
    TAX                                     ;$01FF7C |
    LDA.w DATA_01FF53,X                     ;$01FF7D |
    STA.w $0302,Y                           ;$01FF80 |
    LDA.b #$30                              ;$01FF83 |
    ORA.w DATA_01FF57,X                     ;$01FF85 |
    ORA $0D                                 ;$01FF88 |
    STA.w $0303,Y                           ;$01FF8A |
    TYA                                     ;$01FF8D |
    LSR                                     ;$01FF8E |
    LSR                                     ;$01FF8F |
    TAY                                     ;$01FF90 |
    LDA.b #$02                              ;$01FF91 |
    STA.w OAMTileSize_0420+$40,Y            ;$01FF93 | $0460,Y
    PLX                                     ;$01FF96 |
    RTS                                     ;$01FF97 |

iggy_ball_plat_interact_01FF98:
    LDA.b SpriteXPosLow_E4,X                ;$01FF98 |
    CLC                                     ;$01FF9A |
    ADC.b #$08                              ;$01FF9B |
    STA.w IggyLarryPlatIntXPos_14B4         ;$01FF9D |
    LDA.w SpriteXPosHigh_14E0,X             ;$01FFA0 |
    ADC.b #$00                              ;$01FFA3 |
    STA.w IggyLarryPlatIntXPos_14B4+1       ;$01FFA5 |
    LDA.b SpriteYPosLow_D8,X                ;$01FFA8 |
    CLC                                     ;$01FFAA |
    ADC.b #$0F                              ;$01FFAB |
    STA.w IggyLarryPlatIntYPos_14B6         ;$01FFAD |
    LDA.w SpriteYPosHigh_14D4,X             ;$01FFB0 |
    ADC.b #$00                              ;$01FFB3 |
    STA.w IggyLarryPlatIntYPos_14B6+1       ;$01FFB5 |
    PHX                                     ;$01FFB8 |
    JSL sprite_iggy_plat_interact_01CC9D    ;$01FFB9 |
    PLX                                     ;$01FFBD |
    RTS                                     ;$01FFBE |

DATA_01FFBF:
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF
