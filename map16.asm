; =============================================================================
; Page 0
; =============================================================================

!Map16Page_00 = $00

!Map16WaterSurface_0000 = $0000
!Map16WaterSurfaceLow_00 = !Map16WaterSurface_0000&$FF

!Map16MudLava_0005 = $0005
!Map16MudLavaLow_05 = !Map16MudLava_0005&$FF

!Map16Vine_0006 = $0006
!Map16VineLow_06 = !Map16Vine_0006&$FF

!Map16ClimbingNet_0007 = $0007
!Map16ClimbingNetLow_07 = !Map16ClimbingNet_0007&$FF

!Map16NoteBlkPower_0011 = $0011
!Map16NoteBlkPowerLow_11 = !Map16NoteBlkPower_0011&$FF

!Map16PSwitch_001D = $001D
!Map16PSwitchLow_1D = !Map16PSwitch_001D&$FF

!Map16CastleDoorTop_001F = $001F
!Map16CastleDoorTopLow_1F = !Map16CastleDoorTop_001F&$FF

!Map16CastleDoorBase_0020 = $0020
!Map16CastleDoorBaseLow_20 = !Map16CastleDoorBase_0020&$FF

!Map16InvisCoinBlock_0021 = $0021
!Map16InvisCoinBlockLow_21 = !Map16InvisCoinBlock_0021&$FF

; TODO repeated
!Map16InvisCoin_0021 = $0021
!Map16InvisCoinLow_21 = !Map16InvisCoin_0021&$FF

!Map16Invis1Up_0022 = $0022
!Map16Invis1UpLow_22 = !Map16Invis1Up_0022&$FF

!Map16Air_0025 = $0025
!Map16HighAir_00 = !Map16Air_0025>>8 ; TODO: rename high/low at the end
!Map16LowAir_25 = !Map16Air_0025&$FF

!Map16PowDoorTop_0027 = $0027
!Map16PowDoorTopLow_27 = !Map16PowDoorTop_0027&$FF

!Map16PowDoorBase_0028 = $0028
!Map16PowDoorBaseLow_28 = !Map16PowDoorBase_0028&$FF

!Map16InvisQuestionCoin_0029 = $0029
!Map16InvisQuestionCoinLow_29 = !Map16InvisQuestionCoin_0029&$FF

!Map16PowCoin_002A = $002A
!Map16PowCoinLow_2A = !Map16PowCoin_002A&$FF

!Map16Coin_002B = $002B
!Map16CoinLow_2B = !Map16Coin_002B&$FF

!Map16YoshiTop_002D = $002D
!Map16YoshiTopLow_2D = !Map16YoshiTop_002D&$FF

!Map16Midway_002F = $002F
!Map16MidwayLow_2F = !Map16Midway_002F&$FF

!Map16MidwayTape_0038 = $0038
!Map16MidwayTapeLow_38 = !Map16MidwayTape_0038&$FF

!Map16RedBerry_0045 = $0045
!Map16RedBerryLow_45 = !Map16RedBerry_0045&$FF

!Map16Bush_0048 = $0048
!Map16BushLow_48 = !Map16Bush_0048&$FF

!Map16SolidInvisTile_0052 = $0052
!Map16SolidInvisTileLow_52 = !Map16SolidInvisTile_0052&$FF

!Map16Moon_006E = $006E
!Map16MoonLow_6E = !Map16Moon_006E&$FF

!Map16Invis1Up_006F = $006F
!Map16Invis1UpLow_6F = !Map16Invis1Up_006F&$FF

!Map16LineGuideSpecific_0076 = $0076
!Map16LineGuideSpecificLow_76 = !Map16LineGuideSpecific_0076&$FF

!Map16LineGuideSpecific_0094 = $0094
!Map16LineGuideSpecificLow_94 = !Map16LineGuideSpecific_0094&$FF

!Map16LineGuideSpecific_0095 = $0095
!Map16LineGuideSpecificLow_95 = !Map16LineGuideSpecific_0095&$FF

!Map16LineEndSpecific_0096 = $0096
!Map16LineEndSpecificLow_96 = !Map16LineEndSpecific_0096&$FF

!Map16TileSetSpec_009A = $009A
!Map16TileSetSpecLow_9A = !Map16TileSetSpec_009A&$FF

!Map16BossDoorBase_009C = $009C
!Map16BossDoorBaseLow_9C = !Map16BossDoorBase_009C&$FF

!Map16GreenSwitchTopLeft_00EC = $00EC
!Map16GreenSwitchTopLeftLow_EC = !Map16GreenSwitchTopLeft_00EC&$FF

; =============================================================================
; Page 1
; =============================================================================

!Map16NoteItem_0111 = $0111
!Map16NoteItemLow_11 = !Map16NoteItem_0111&$FF

!Map16RopeMovingSpecific_010C = $010C
!Map16RopeMovingSpecificLow_0C = !Map16RopeMovingSpecific_010C&$FF

!Map16TurnBlock_011E = $011E
!Map16TurnBlockLow_1E = !Map16TurnBlock_011E&$FF
!Map16TurnBlockHigh_1E = !Map16TurnBlock_011E&$FF

!Map16Star_0121 = $0121
!Map16Star2Low_21 = !Map16Star2_0121&$FF

!Map16Star2_0122 = $0122
!Map16Star2Low_22 = !Map16Star2_0122&$FF

!Map16QuestionCoin_0124 = $0124
!Map16QuestionCoinLow_24 = !Map16QuestionCoin_0124&$FF

!Map16TurnBounceBlk_012B = $012B
!Map16TurnBounceBlkLow_2B = !Map16TurnBounceBlk_012B&$FF

!Map16ThrowBlock_012E = $012E
!Map16ThrowBlockLow_2E = !Map16ThrowBlock_012E&$FF

!Map16Muncher_012F = $012F
!Map16MuncherLow_2F = !Map16Muncher_012F&$FF

!Map16BrownBlock_0132 = $0132
!Map16BrownBlockLow_32 = !Map16BrownBlock_0132&$FF

!Map16ExitVPipeLeft_0137 = $0137
!Map16ExitVPipeLeftLow_37 = !Map16ExitVPipeLeft_0137&$FF

!Map16LavaSpecific_0159 = $0159
!Map16LavaSpecificLow_59 = !Map16LavaSpecific_0159&$FF

!Map16Slope_016E = $016E
!Map16SlopeLow_6E = !Map16Slope_016E&$FF

!Map16ConveyorsLeftUp_01CE = $01CE
!Map16ConveyorsLeftUpLow_CE = !Map16ConveyorsLeftUp_01CE&$FF

!Map16LavaSlopeSpecific_01D2 = $01D2
!Map16LavaSlopeSpecificLow_D2 = !Map16LavaSlopeSpecific_01D2&$FF

!Map16SlopeAssist_01D8 = $01D8
!Map16SlopeAssistLow_D8 = !Map16SlopeAssist_01D8&$FF

!Map16LavaSlope_01FB = $01FB
!Map16LavaSlopeLow_FB = !Map16LavaSlope_01FB&$FF
