.include "treasure_prop.inc"

.mac _xy_pos xx, yy
        .byte xx, yy
.endmac

.mac treasure_prop xy_pos, treasure_id, type, contents
        _xy_pos xy_pos
        .byte <TREASURE_SWITCH::treasure_id
        .byte >TREASURE_SWITCH::treasure_id | TREASURE_TYPE::type
        .if TREASURE_TYPE::type = TREASURE_TYPE::EMPTY
                .byte 0
        .elseif TREASURE_TYPE::type = TREASURE_TYPE::MAGIC
                .byte ATTACK::contents
        .elseif TREASURE_TYPE::type = TREASURE_TYPE::BATTLE
                .byte contents
        .elseif TREASURE_TYPE::type = TREASURE_TYPE::ITEM
                .byte ITEM::contents
        .elseif TREASURE_TYPE::type = TREASURE_TYPE::GIL
                .byte contents / 100
        .endif
.endmac

; ------------------------------------------------------------------------------

; ed/82f4
.segment "treasure_prop"

TreasurePropPtrs:
        ptr_tbl TREASURE_PROP
        end_ptr TREASURE_PROP

; ed/8634
TreasureProp:

; ------------------------------------------------------------------------------

; 0: WORLD_OF_BALANCE
        array_label TREASURE_PROP, MAP_PROP::WORLD_OF_BALANCE

; ------------------------------------------------------------------------------

; 1: WORLD_OF_RUIN
        array_label TREASURE_PROP, MAP_PROP::WORLD_OF_RUIN

; ------------------------------------------------------------------------------

; 2: SERPENT_TRENCH
        array_label TREASURE_PROP, MAP_PROP::SERPENT_TRENCH

; ------------------------------------------------------------------------------

; 3: EMPTY
        array_label TREASURE_PROP, MAP_PROP::EMPTY

; ------------------------------------------------------------------------------

; 4: SHADOWS_DREAM
        array_label TREASURE_PROP, MAP_PROP::SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 5: MOG_NARRATION
        array_label TREASURE_PROP, MAP_PROP::MOG_NARRATION

; ------------------------------------------------------------------------------

; 6: BLACKJACK_EXT
        array_label TREASURE_PROP, MAP_PROP::BLACKJACK_EXT

; ------------------------------------------------------------------------------

; 7: BLACKJACK_INT
        array_label TREASURE_PROP, MAP_PROP::BLACKJACK_INT

; ------------------------------------------------------------------------------

; 8: BLACKJACK_PARLOR
        array_label TREASURE_PROP, MAP_PROP::BLACKJACK_PARLOR

; ------------------------------------------------------------------------------

; 9: THREE_SCENARIOS
        array_label TREASURE_PROP, MAP_PROP::THREE_SCENARIOS

; ------------------------------------------------------------------------------

; 10: BLACKJACK_EXT_CUTSCENES
        array_label TREASURE_PROP, MAP_PROP::BLACKJACK_EXT_CUTSCENES

; ------------------------------------------------------------------------------

; 11: FALCON_EXT
        array_label TREASURE_PROP, MAP_PROP::FALCON_EXT

; ------------------------------------------------------------------------------

; 12: FALCON_INT
        array_label TREASURE_PROP, MAP_PROP::FALCON_INT

; ------------------------------------------------------------------------------

; 13: BLACKJACK_EXT_CRASHING
        array_label TREASURE_PROP, MAP_PROP::BLACKJACK_EXT_CRASHING

; ------------------------------------------------------------------------------

; 14: CHOC_STABLE_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::CHOC_STABLE_EXT_WOB

; ------------------------------------------------------------------------------

; 15: CHOC_STABLE_INT
        array_label TREASURE_PROP, MAP_PROP::CHOC_STABLE_INT

; ------------------------------------------------------------------------------

; 16: CHOC_STABLE_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::CHOC_STABLE_EXT_WOR

; ------------------------------------------------------------------------------

; 17: FALCON_EXT_CUTSCENES
        array_label TREASURE_PROP, MAP_PROP::FALCON_EXT_CUTSCENES

; ------------------------------------------------------------------------------

; 18: NARSHE_MOUNTAIN_INTRO
        array_label TREASURE_PROP, MAP_PROP::NARSHE_MOUNTAIN_INTRO

; ------------------------------------------------------------------------------

; 19: NARSHE_SOUTH_EXT_INTRO
        array_label TREASURE_PROP, MAP_PROP::NARSHE_SOUTH_EXT_INTRO

; ------------------------------------------------------------------------------

; 20: NARSHE_SOUTH_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_SOUTH_EXT_WOB
        treasure_prop {55, 8}, TREASURE_1, ITEM, SPRINT_SHOES

; ------------------------------------------------------------------------------

; 21: NARSHE_NORTH_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_NORTH_EXT_WOB

; ------------------------------------------------------------------------------

; 22: NARSHE_HILLS_MAZE_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_HILLS_MAZE_WOB

; ------------------------------------------------------------------------------

; 23: NARSHE_CLIFFS_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_CLIFFS_WOB

; ------------------------------------------------------------------------------

; 24: NARSHE_WEAPON_SHOP
        array_label TREASURE_PROP, MAP_PROP::NARSHE_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 25: NARSHE_ARMOR_SHOP
        array_label TREASURE_PROP, MAP_PROP::NARSHE_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 26: NARSHE_ITEM_SHOP
        array_label TREASURE_PROP, MAP_PROP::NARSHE_ITEM_SHOP

; ------------------------------------------------------------------------------

; 27: NARSHE_RELIC_SHOP
        array_label TREASURE_PROP, MAP_PROP::NARSHE_RELIC_SHOP

; ------------------------------------------------------------------------------

; 28: NARSHE_INN
        array_label TREASURE_PROP, MAP_PROP::NARSHE_INN

; ------------------------------------------------------------------------------

; 29: NARSHE_CAFE
        array_label TREASURE_PROP, MAP_PROP::NARSHE_CAFE

; ------------------------------------------------------------------------------

; 30: NARSHE_OTHER_ROOMS
        array_label TREASURE_PROP, MAP_PROP::NARSHE_OTHER_ROOMS
        treasure_prop {55, 30}, TREASURE_2, ITEM, ELIXIR
        treasure_prop {77, 9}, TREASURE_3, EMPTY
        treasure_prop {78, 8}, TREASURE_4, ITEM, HYPER_WRIST
        treasure_prop {79, 8}, TREASURE_5, ITEM, SNEAK_RING
        treasure_prop {80, 8}, TREASURE_6, ITEM, WALL_RING
        treasure_prop {78, 10}, TREASURE_7, ITEM, THIEFKNIFE
        treasure_prop {79, 10}, TREASURE_8, ITEM, EARRINGS
        treasure_prop {80, 12}, TREASURE_9, GIL, 5000
        treasure_prop {105, 14}, TREASURE_10, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 31: NARSHE_CHOCOBO_STABLE
        array_label TREASURE_PROP, MAP_PROP::NARSHE_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 32: NARSHE_SOUTH_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::NARSHE_SOUTH_EXT_WOR

; ------------------------------------------------------------------------------

; 33: NARSHE_NORTH_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::NARSHE_NORTH_EXT_WOR

; ------------------------------------------------------------------------------

; 34: NARSHE_HILLS_MAZE_WOR
        array_label TREASURE_PROP, MAP_PROP::NARSHE_HILLS_MAZE_WOR

; ------------------------------------------------------------------------------

; 35: NARSHE_CLIFFS_WOR
        array_label TREASURE_PROP, MAP_PROP::NARSHE_CLIFFS_WOR

; ------------------------------------------------------------------------------

; 36: NARSHE_NORTH_CAVES_WOR
        array_label TREASURE_PROP, MAP_PROP::NARSHE_NORTH_CAVES_WOR

; ------------------------------------------------------------------------------

; 37: NARSHE_3_PARTY_CAVE_WOR
        array_label TREASURE_PROP, MAP_PROP::NARSHE_3_PARTY_CAVE_WOR

; ------------------------------------------------------------------------------

; 38: NARSHE_SOUTH_CAVES_WOR
        array_label TREASURE_PROP, MAP_PROP::NARSHE_SOUTH_CAVES_WOR
        treasure_prop {65, 28}, TREASURE_11, ITEM, POD_BRACELET
        treasure_prop {52, 33}, TREASURE_12, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 39: NARSHE_NORTH_EXT_INTRO
        array_label TREASURE_PROP, MAP_PROP::NARSHE_NORTH_EXT_INTRO

; ------------------------------------------------------------------------------

; 40: NARSHE_CAVES_UNUSED
        array_label TREASURE_PROP, MAP_PROP::NARSHE_CAVES_UNUSED

; ------------------------------------------------------------------------------

; 41: NARSHE_WHELK_CAVE_INTRO
        array_label TREASURE_PROP, MAP_PROP::NARSHE_WHELK_CAVE_INTRO

; ------------------------------------------------------------------------------

; 42: NARSHE_TRITOCHS_CAVE_INTRO
        array_label TREASURE_PROP, MAP_PROP::NARSHE_TRITOCHS_CAVE_INTRO

; ------------------------------------------------------------------------------

; 43: NARSHE_TRITOCHS_CAVE_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_TRITOCHS_CAVE_WOB

; ------------------------------------------------------------------------------

; 44: NARSHE_MOOGLE_CAVE_WOR
        array_label TREASURE_PROP, MAP_PROP::NARSHE_MOOGLE_CAVE_WOR
        treasure_prop {98, 53}, TREASURE_13, ITEM, RIBBON
        treasure_prop {121, 45}, TREASURE_207, ITEM, MOOGLE_CHARM

; ------------------------------------------------------------------------------

; 45: MAP_45
        array_label TREASURE_PROP, MAP_PROP::MAP_45

; ------------------------------------------------------------------------------

; 46: MAP_46
        array_label TREASURE_PROP, MAP_PROP::MAP_46

; ------------------------------------------------------------------------------

; 47: SOUTH_FIGARO_EXT_SNEAKING_OUT
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_EXT_SNEAKING_OUT

; ------------------------------------------------------------------------------

; 48: NARSHE_CAVE_TO_CHECKPOINT_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_CAVE_TO_CHECKPOINT_WOB

; ------------------------------------------------------------------------------

; 49: NARSHE_CHECKPOINT_CAVE_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_CHECKPOINT_CAVE_WOB

; ------------------------------------------------------------------------------

; 50: NARSHE_SOUTH_CAVES_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_SOUTH_CAVES_WOB
        treasure_prop {65, 28}, TREASURE_11, ITEM, FENIX_DOWN
        treasure_prop {52, 33}, TREASURE_12, ITEM, SLEEPING_BAG

; ------------------------------------------------------------------------------

; 51: NARSHE_3_PARTY_CAVE_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_3_PARTY_CAVE_WOB

; ------------------------------------------------------------------------------

; 52: NARSHE_MOOGLE_CAVE_WOB
        array_label TREASURE_PROP, MAP_PROP::NARSHE_MOOGLE_CAVE_WOB
        treasure_prop {98, 53}, TREASURE_13, ITEM, RUNE_EDGE

; ------------------------------------------------------------------------------

; 53: CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL

; ------------------------------------------------------------------------------

; 54: FIGARO_CASTLE_SUBMERGING
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_SUBMERGING

; ------------------------------------------------------------------------------

; 55: FIGARO_CASTLE_EXT
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_EXT

; ------------------------------------------------------------------------------

; 56: FIGARO_CASTLE_DESERT
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_DESERT

; ------------------------------------------------------------------------------

; 57: FIGARO_CASTLE_WEST_TOWER
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_WEST_TOWER

; ------------------------------------------------------------------------------

; 58: FIGARO_CASTLE_THRONE_ROOM
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_THRONE_ROOM

; ------------------------------------------------------------------------------

; 59: FIGARO_CASTLE_OTHER_ROOMS
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_OTHER_ROOMS
        treasure_prop {43, 12}, TREASURE_14, ITEM, TONIC
        treasure_prop {44, 12}, TREASURE_15, ITEM, ANTIDOTE
        treasure_prop {11, 12}, TREASURE_16, ITEM, SOFT
        treasure_prop {120, 11}, TREASURE_17, ITEM, FENIX_DOWN

; ------------------------------------------------------------------------------

; 60: FIGARO_CASTLE_LIBRARY
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_LIBRARY

; ------------------------------------------------------------------------------

; 61: FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON

; ------------------------------------------------------------------------------

; 62: FIGARO_CASTLE_UPPER_BASEMENT
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_UPPER_BASEMENT

; ------------------------------------------------------------------------------

; 63: FIGARO_CASTLE_LOWER_BASEMENT
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_LOWER_BASEMENT
        treasure_prop {80, 14}, TREASURE_150, ITEM, ETHER
        treasure_prop {82, 14}, TREASURE_151, ITEM, X_POTION
        treasure_prop {86, 14}, TREASURE_152, ITEM, GRAVITY_ROD
        treasure_prop {88, 14}, TREASURE_153, ITEM, CRYSTAL_HELM

; ------------------------------------------------------------------------------

; 64: FIGARO_CASTLE_ENGINE_ROOM
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_ENGINE_ROOM

; ------------------------------------------------------------------------------

; 65: FIGARO_CASTLE_TREASURY
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_TREASURY
        treasure_prop {68, 10}, TREASURE_155, ITEM, SOUL_SABRE

; ------------------------------------------------------------------------------

; 66: FIGARO_CASTLE_BASEMENT_TREASURE_ROOM
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_BASEMENT_TREASURE_ROOM
        treasure_prop {3, 53}, TREASURE_154, ITEM, REGAL_CROWN

; ------------------------------------------------------------------------------

; 67: FIGARO_CASTLE_NIGHT
        array_label TREASURE_PROP, MAP_PROP::FIGARO_CASTLE_NIGHT

; ------------------------------------------------------------------------------

; 68: CAVE_TO_SOUTH_FIGARO_WOR
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOR
        treasure_prop {3, 18}, TREASURE_18, ITEM, X_POTION
        treasure_prop {33, 23}, TREASURE_97, ITEM, ETHER

; ------------------------------------------------------------------------------

; 69: CAVE_TO_SOUTH_FIGARO_WOB_2
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOB_2
        treasure_prop {3, 18}, TREASURE_18, ITEM, X_POTION
        treasure_prop {33, 23}, TREASURE_97, ITEM, TINCTURE

; ------------------------------------------------------------------------------

; 70: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2
        treasure_prop {52, 14}, TREASURE_19, ITEM, THUNDER_ROD

; ------------------------------------------------------------------------------

; 71: CAVE_TO_SOUTH_FIGARO_OUTSIDE
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_OUTSIDE

; ------------------------------------------------------------------------------

; 72: CAVE_TO_SOUTH_FIGARO_WOB_1
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOB_1
        treasure_prop {3, 18}, TREASURE_18, ITEM, FENIX_DOWN
        treasure_prop {33, 23}, TREASURE_97, ITEM, TINCTURE

; ------------------------------------------------------------------------------

; 73: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1
        treasure_prop {52, 14}, TREASURE_19, ITEM, TINCTURE

; ------------------------------------------------------------------------------

; 74: SOUTH_FIGARO_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_EXT_WOR
        treasure_prop {22, 18}, TREASURE_20, ITEM, FENIX_DOWN
        treasure_prop {32, 16}, TREASURE_21, ITEM, X_POTION
        treasure_prop {15, 45}, TREASURE_22, ITEM, TENT
        treasure_prop {15, 47}, TREASURE_23, ITEM, REMEDY
        treasure_prop {6, 31}, TREASURE_24, ITEM, REVIVIFY
        treasure_prop {14, 28}, TREASURE_25, ITEM, TENT
        treasure_prop {2, 43}, TREASURE_230, ITEM, ELIXIR
        treasure_prop {11, 23}, TREASURE_231, ITEM, FENIX_DOWN

; ------------------------------------------------------------------------------

; 75: SOUTH_FIGARO_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_EXT_WOB
        treasure_prop {22, 18}, TREASURE_20, ITEM, FENIX_DOWN
        treasure_prop {32, 16}, TREASURE_21, ITEM, TONIC
        treasure_prop {15, 45}, TREASURE_22, ITEM, ANTIDOTE
        treasure_prop {15, 47}, TREASURE_23, ITEM, EYEDROP
        treasure_prop {6, 31}, TREASURE_24, ITEM, TONIC
        treasure_prop {14, 28}, TREASURE_25, ITEM, GREEN_CHERRY
        treasure_prop {2, 43}, TREASURE_230, ITEM, SOFT
        treasure_prop {11, 23}, TREASURE_231, ITEM, WARP_STONE

; ------------------------------------------------------------------------------

; 76: SOUTH_FIGARO_INN_RELIC_SHOP
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_INN_RELIC_SHOP

; ------------------------------------------------------------------------------

; 77: SOUTH_FIGARO_ARSENAL
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_ARSENAL

; ------------------------------------------------------------------------------

; 78: SOUTH_FIGARO_CAFE
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_CAFE

; ------------------------------------------------------------------------------

; 79: SOUTH_FIGARO_UNUSED
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_UNUSED

; ------------------------------------------------------------------------------

; 80: SOUTH_FIGARO_CHOCOBO_STABLE
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 81: SOUTH_FIGARO_RICH_MANS_HOUSE
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_RICH_MANS_HOUSE

; ------------------------------------------------------------------------------

; 82: SOUTH_FIGARO_INT_UNUSED
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_INT_UNUSED

; ------------------------------------------------------------------------------

; 83: SOUTH_FIGARO_BASEMENT
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_BASEMENT

; ------------------------------------------------------------------------------

; 84: SOUTH_FIGARO_CLOCK_ROOM
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_CLOCK_ROOM
        treasure_prop {7, 52}, TREASURE_26, GIL, 500
        treasure_prop {21, 56}, TREASURE_27, GIL, 1500
        treasure_prop {12, 55}, TREASURE_28, GIL, 1000
        treasure_prop {22, 55}, TREASURE_29, EMPTY

; ------------------------------------------------------------------------------

; 85: SOUTH_FIGARO_ITEM_SHOP
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_ITEM_SHOP

; ------------------------------------------------------------------------------

; 86: SOUTH_FIGARO_OTHER_ROOMS
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_OTHER_ROOMS
        treasure_prop {15, 10}, TREASURE_30, ITEM, TONIC
        treasure_prop {7, 31}, TREASURE_31, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 87: SOUTH_FIGARO_ESCAPE_TUNNEL
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_ESCAPE_TUNNEL
        treasure_prop {32, 42}, TREASURE_32, ITEM, IRON_ARMOR
        treasure_prop {33, 56}, TREASURE_33, ITEM, EARRINGS
        treasure_prop {47, 33}, TREASURE_34, ITEM, REGAL_CUTLASS
        treasure_prop {48, 33}, TREASURE_35, ITEM, HEAVY_SHLD

; ------------------------------------------------------------------------------

; 88: SOUTH_FIGARO_BASEMENT_SAVE_POINT
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_BASEMENT_SAVE_POINT

; ------------------------------------------------------------------------------

; 89: SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS
        treasure_prop {110, 49}, TREASURE_252, ITEM, HYPER_WRIST
        treasure_prop {101, 39}, TREASURE_253, ITEM, X_POTION
        treasure_prop {101, 43}, TREASURE_254, ITEM, RIBBON
        treasure_prop {92, 53}, TREASURE_255, ITEM, ETHER
        treasure_prop {120, 53}, TREASURE_256, ITEM, RUNNINGSHOES

; ------------------------------------------------------------------------------

; 90: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR
        treasure_prop {52, 14}, TREASURE_19, ITEM, HERO_RING

; ------------------------------------------------------------------------------

; 91: SOUTH_FIGARO_DOCKS
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_DOCKS

; ------------------------------------------------------------------------------

; 92: CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE

; ------------------------------------------------------------------------------

; 93: SABINS_HOUSE_EXT
        array_label TREASURE_PROP, MAP_PROP::SABINS_HOUSE_EXT

; ------------------------------------------------------------------------------

; 94: SABINS_HOUSE_INT
        array_label TREASURE_PROP, MAP_PROP::SABINS_HOUSE_INT
        treasure_prop {74, 27}, TREASURE_36, ITEM, TONIC

; ------------------------------------------------------------------------------

; 95: MT_KOLTS_ENTRANCE
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_ENTRANCE

; ------------------------------------------------------------------------------

; 96: MT_KOLTS_LOWER_EXT
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_LOWER_EXT
        treasure_prop {27, 14}, TREASURE_37, ITEM, TENT
        treasure_prop {28, 27}, TREASURE_38, ITEM, MAIN_GAUCHE

; ------------------------------------------------------------------------------

; 97: MT_KOLTS_UPPER_EXT
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_UPPER_EXT
        treasure_prop {27, 14}, TREASURE_37, ITEM, TENT
        treasure_prop {28, 27}, TREASURE_38, ITEM, MAIN_GAUCHE

; ------------------------------------------------------------------------------

; 98: MT_KOLTS_VARGAS_AREA
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_VARGAS_AREA

; ------------------------------------------------------------------------------

; 99: MT_KOLTS_UNUSED
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_UNUSED

; ------------------------------------------------------------------------------

; 100: MT_KOLTS_INT
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_INT
        treasure_prop {30, 33}, TREASURE_39, ITEM, ATLAS_ARMLET
        treasure_prop {8, 52}, TREASURE_40, ITEM, TENT

; ------------------------------------------------------------------------------

; 101: MT_KOLTS_EXIT
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_EXIT

; ------------------------------------------------------------------------------

; 102: MT_KOLTS_BACK_SIDE_EXT
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_BACK_SIDE_EXT

; ------------------------------------------------------------------------------

; 103: MT_KOLTS_SAVE_POINT
        array_label TREASURE_PROP, MAP_PROP::MT_KOLTS_SAVE_POINT

; ------------------------------------------------------------------------------

; 104: NARSHE_BEGINNERS_HOUSE_MAIN
        array_label TREASURE_PROP, MAP_PROP::NARSHE_BEGINNERS_HOUSE_MAIN

; ------------------------------------------------------------------------------

; 105: NARSHE_BEGINNERS_HOUSE_LEFT
        array_label TREASURE_PROP, MAP_PROP::NARSHE_BEGINNERS_HOUSE_LEFT
        treasure_prop {54, 28}, TREASURE_140, ITEM, TONIC

; ------------------------------------------------------------------------------

; 106: NARSHE_BEGINNERS_HOUSE_MIDDLE
        array_label TREASURE_PROP, MAP_PROP::NARSHE_BEGINNERS_HOUSE_MIDDLE
        treasure_prop {54, 28}, TREASURE_139, ITEM, SLEEPING_BAG

; ------------------------------------------------------------------------------

; 107: NARSHE_BEGINNERS_HOUSE_RIGHT
        array_label TREASURE_PROP, MAP_PROP::NARSHE_BEGINNERS_HOUSE_RIGHT
        treasure_prop {54, 28}, TREASURE_138, BATTLE, 0
        treasure_prop {61, 28}, TREASURE_141, ITEM, TINCTURE

; ------------------------------------------------------------------------------

; 108: RETURNERS_HIDEOUT_ENTRANCE
        array_label TREASURE_PROP, MAP_PROP::RETURNERS_HIDEOUT_ENTRANCE

; ------------------------------------------------------------------------------

; 109: RETURNERS_HIDEOUT_MAIN_ROOM
        array_label TREASURE_PROP, MAP_PROP::RETURNERS_HIDEOUT_MAIN_ROOM
        treasure_prop {26, 21}, TREASURE_41, ITEM, GREEN_CHERRY

; ------------------------------------------------------------------------------

; 110: RETURNERS_HIDEOUT_OTHER_ROOMS
        array_label TREASURE_PROP, MAP_PROP::RETURNERS_HIDEOUT_OTHER_ROOMS
        treasure_prop {28, 49}, TREASURE_42, ITEM, FENIX_DOWN
        treasure_prop {42, 9}, TREASURE_43, ITEM, ANTIDOTE
        treasure_prop {43, 9}, TREASURE_44, ITEM, TINCTURE
        treasure_prop {43, 11}, TREASURE_45, ITEM, TRUE_KNIGHT
        treasure_prop {43, 13}, TREASURE_46, ITEM, FENIX_DOWN
        treasure_prop {45, 13}, TREASURE_47, ITEM, AIR_LANCET
        treasure_prop {55, 48}, TREASURE_48, ITEM, POTION
        treasure_prop {60, 19}, TREASURE_49, ITEM, WHITE_CAPE

; ------------------------------------------------------------------------------

; 111: RETURNERS_HIDEOUT_INN
        array_label TREASURE_PROP, MAP_PROP::RETURNERS_HIDEOUT_INN

; ------------------------------------------------------------------------------

; 112: RETURNERS_HIDEOUT_TUNNEL_TO_RIVER
        array_label TREASURE_PROP, MAP_PROP::RETURNERS_HIDEOUT_TUNNEL_TO_RIVER

; ------------------------------------------------------------------------------

; 113: LETE_RIVER_EXT
        array_label TREASURE_PROP, MAP_PROP::LETE_RIVER_EXT

; ------------------------------------------------------------------------------

; 114: LETE_RIVER_INT
        array_label TREASURE_PROP, MAP_PROP::LETE_RIVER_INT

; ------------------------------------------------------------------------------

; 115: CRAZY_OLD_MANS_HOUSE_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::CRAZY_OLD_MANS_HOUSE_EXT_WOB

; ------------------------------------------------------------------------------

; 116: CRAZY_OLD_MANS_HOUSE_INT
        array_label TREASURE_PROP, MAP_PROP::CRAZY_OLD_MANS_HOUSE_INT

; ------------------------------------------------------------------------------

; 117: IMPERIAL_CAMP_ON_FOOT
        array_label TREASURE_PROP, MAP_PROP::IMPERIAL_CAMP_ON_FOOT
        treasure_prop {45, 5}, TREASURE_50, ITEM, STAR_PENDANT
        treasure_prop {15, 8}, TREASURE_210, ITEM, BARRIER_RING
        treasure_prop {19, 18}, TREASURE_211, ITEM, MITHRILGLOVE
        treasure_prop {17, 18}, TREASURE_212, BATTLE, 32

; ------------------------------------------------------------------------------

; 118: MAP_118
        array_label TREASURE_PROP, MAP_PROP::MAP_118

; ------------------------------------------------------------------------------

; 119: IMPERIAL_CAMP_MAGITEK_ARMOR
        array_label TREASURE_PROP, MAP_PROP::IMPERIAL_CAMP_MAGITEK_ARMOR

; ------------------------------------------------------------------------------

; 120: DOMA_CASTLE_EXT_IMPERIAL_SIEGE
        array_label TREASURE_PROP, MAP_PROP::DOMA_CASTLE_EXT_IMPERIAL_SIEGE

; ------------------------------------------------------------------------------

; 121: DOMA_CASTLE_EXT_POISONING
        array_label TREASURE_PROP, MAP_PROP::DOMA_CASTLE_EXT_POISONING

; ------------------------------------------------------------------------------

; 122: MAP_122
        array_label TREASURE_PROP, MAP_PROP::MAP_122

; ------------------------------------------------------------------------------

; 123: DOMA_CASTLE_INT
        array_label TREASURE_PROP, MAP_PROP::DOMA_CASTLE_INT
        treasure_prop {52, 47}, TREASURE_51, ITEM, ELIXIR
        treasure_prop {55, 5}, TREASURE_52, ITEM, REMEDY
        treasure_prop {28, 49}, TREASURE_53, ITEM, FENIX_DOWN
        treasure_prop {31, 50}, TREASURE_54, ITEM, BEADS
        treasure_prop {33, 34}, TREASURE_96, ITEM, X_POTION
        treasure_prop {56, 47}, TREASURE_179, ITEM, ETHER

; ------------------------------------------------------------------------------

; 124: DOMA_CASTLE_CYANS_ROOM
        array_label TREASURE_PROP, MAP_PROP::DOMA_CASTLE_CYANS_ROOM
        treasure_prop {33, 34}, TREASURE_96, ITEM, X_POTION

; ------------------------------------------------------------------------------

; 125: DOMA_CASTLE_EXT_CYANS_DREAM
        array_label TREASURE_PROP, MAP_PROP::DOMA_CASTLE_EXT_CYANS_DREAM

; ------------------------------------------------------------------------------

; 126: DOMA_CASTLE_INT_CYANS_DREAM
        array_label TREASURE_PROP, MAP_PROP::DOMA_CASTLE_INT_CYANS_DREAM
        treasure_prop {52, 47}, TREASURE_51, ITEM, ELIXIR
        treasure_prop {55, 5}, TREASURE_52, ITEM, REMEDY
        treasure_prop {28, 49}, TREASURE_53, ITEM, FENIX_DOWN
        treasure_prop {31, 50}, TREASURE_54, ITEM, BEADS
        treasure_prop {33, 34}, TREASURE_96, ITEM, X_POTION
        treasure_prop {56, 47}, TREASURE_179, ITEM, ETHER

; ------------------------------------------------------------------------------

; 127: DUNCANS_HOUSE_EXT
        array_label TREASURE_PROP, MAP_PROP::DUNCANS_HOUSE_EXT

; ------------------------------------------------------------------------------

; 128: DUNCANS_HOUSE_INT
        array_label TREASURE_PROP, MAP_PROP::DUNCANS_HOUSE_INT

; ------------------------------------------------------------------------------

; 129: MOUNTAINTOP_ENDING
        array_label TREASURE_PROP, MAP_PROP::MOUNTAINTOP_ENDING

; ------------------------------------------------------------------------------

; 130: PHANTOM_FOREST_ENDING
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_FOREST_ENDING

; ------------------------------------------------------------------------------

; 131: CRAZY_OLD_MANS_HOUSE_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::CRAZY_OLD_MANS_HOUSE_EXT_WOR

; ------------------------------------------------------------------------------

; 132: PHANTOM_FOREST_MAIN_AREA
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_FOREST_MAIN_AREA

; ------------------------------------------------------------------------------

; 133: PHANTOM_FOREST_RECOVERY_SPRING
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_FOREST_RECOVERY_SPRING

; ------------------------------------------------------------------------------

; 134: PHANTOM_FOREST_FORK
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_FOREST_FORK

; ------------------------------------------------------------------------------

; 135: PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN

; ------------------------------------------------------------------------------

; 136: MOUNTAIN_WATERFALL_ENDING
        array_label TREASURE_PROP, MAP_PROP::MOUNTAIN_WATERFALL_ENDING

; ------------------------------------------------------------------------------

; 137: PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES

; ------------------------------------------------------------------------------

; 138: PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF

; ------------------------------------------------------------------------------

; 139: PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON

; ------------------------------------------------------------------------------

; 140: PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON

; ------------------------------------------------------------------------------

; 141: PHANTOM_TRAIN_EXT_FRONT_CARS
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_EXT_FRONT_CARS

; ------------------------------------------------------------------------------

; 142: PHANTOM_TRAIN_EXT_REAR_CARS
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_EXT_REAR_CARS

; ------------------------------------------------------------------------------

; 143: PHANTOM_TRAIN_EXT_CYANS_DREAM
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_EXT_CYANS_DREAM

; ------------------------------------------------------------------------------

; 144: PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM
        treasure_prop {25, 5}, TREASURE_188, ITEM, GENJI_GLOVE
        treasure_prop {14, 5}, TREASURE_189, ITEM, FLAME_SHLD

; ------------------------------------------------------------------------------

; 145: PHANTOM_TRAIN_SEATING_CARS
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_SEATING_CARS

; ------------------------------------------------------------------------------

; 146: PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS
        treasure_prop {20, 7}, TREASURE_67, ITEM, TENT

; ------------------------------------------------------------------------------

; 147: PHANTOM_TRAIN_DINING_CAR
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_DINING_CAR
        treasure_prop {5, 5}, TREASURE_55, ITEM, EARRINGS

; ------------------------------------------------------------------------------

; 148: MOBLIZ_EXT_LIGHT_OF_JUDGEMENT
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_EXT_LIGHT_OF_JUDGEMENT

; ------------------------------------------------------------------------------

; 149: PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH

; ------------------------------------------------------------------------------

; 150: MOBLIZ_CAVE_2
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_CAVE_2
        treasure_prop {34, 49}, TREASURE_167, ITEM, ETHER

; ------------------------------------------------------------------------------

; 151: PHANTOM_TRAIN_HALLWAY
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_HALLWAY

; ------------------------------------------------------------------------------

; 152: PHANTOM_TRAIN_CABOOSE
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_CABOOSE

; ------------------------------------------------------------------------------

; 153: PHANTOM_TRAIN_SMALL_ROOMS
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_SMALL_ROOMS
        treasure_prop {20, 7}, TREASURE_56, ITEM, TENT
        treasure_prop {21, 7}, TREASURE_57, ITEM, FAIRY_RING
        treasure_prop {25, 24}, TREASURE_58, ITEM, FENIX_DOWN
        treasure_prop {24, 24}, TREASURE_59, ITEM, SNIPER_SIGHT
        treasure_prop {23, 24}, TREASURE_60, ITEM, FENIX_DOWN
        treasure_prop {22, 24}, TREASURE_243, BATTLE, 34

; ------------------------------------------------------------------------------

; 154: MOBLIZ_CAVE_1
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_CAVE_1

; ------------------------------------------------------------------------------

; 155: BAREN_FALLS_INT
        array_label TREASURE_PROP, MAP_PROP::BAREN_FALLS_INT

; ------------------------------------------------------------------------------

; 156: BAREN_FALLS_EXT
        array_label TREASURE_PROP, MAP_PROP::BAREN_FALLS_EXT

; ------------------------------------------------------------------------------

; 157: MOBLIZ_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_EXT_WOB

; ------------------------------------------------------------------------------

; 158: MOBLIZ_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_EXT_WOR
        treasure_prop {9, 17}, TREASURE_251, ITEM, FENIX_DOWN

; ------------------------------------------------------------------------------

; 159: BAREN_FALLS_RIVERBANK
        array_label TREASURE_PROP, MAP_PROP::BAREN_FALLS_RIVERBANK

; ------------------------------------------------------------------------------

; 160: MOBLIZ_INN
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_INN

; ------------------------------------------------------------------------------

; 161: MOBLIZ_ARSENAL
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_ARSENAL

; ------------------------------------------------------------------------------

; 162: MOBLIZ_RELIC_SHOP
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_RELIC_SHOP

; ------------------------------------------------------------------------------

; 163: MOBLIZ_MAIL_HOUSE
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_MAIL_HOUSE
        treasure_prop {51, 12}, TREASURE_61, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 164: MOBLIZ_ITEM_SHOP
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_ITEM_SHOP

; ------------------------------------------------------------------------------

; 165: MOBLIZ_OTHER_ROOMS
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_OTHER_ROOMS

; ------------------------------------------------------------------------------

; 166: BAREN_FALLS_ENTRANCE
        array_label TREASURE_PROP, MAP_PROP::BAREN_FALLS_ENTRANCE

; ------------------------------------------------------------------------------

; 167: CRESCENT_MOUNTAIN_INT
        array_label TREASURE_PROP, MAP_PROP::CRESCENT_MOUNTAIN_INT

; ------------------------------------------------------------------------------

; 168: CRESCENT_MOUNTAIN_EXT
        array_label TREASURE_PROP, MAP_PROP::CRESCENT_MOUNTAIN_EXT

; ------------------------------------------------------------------------------

; 169: NIKEAH_EXT
        array_label TREASURE_PROP, MAP_PROP::NIKEAH_EXT

; ------------------------------------------------------------------------------

; 170: BAREN_FALLS_RIVERBANK_SHADOWS_DREAM
        array_label TREASURE_PROP, MAP_PROP::BAREN_FALLS_RIVERBANK_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 171: NIKEAH_INN
        array_label TREASURE_PROP, MAP_PROP::NIKEAH_INN
        treasure_prop {57, 37}, TREASURE_62, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 172: NIKEAH_CAFE
        array_label TREASURE_PROP, MAP_PROP::NIKEAH_CAFE

; ------------------------------------------------------------------------------

; 173: NIKEAH_CHOCOBO_STABLE
        array_label TREASURE_PROP, MAP_PROP::NIKEAH_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 174: PHANTOM_FOREST_SHADOWS_DREAM
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_FOREST_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 175: SERPENT_TRENCH_CAVES
        array_label TREASURE_PROP, MAP_PROP::SERPENT_TRENCH_CAVES
        treasure_prop {52, 11}, TREASURE_63, ITEM, X_POTION
        treasure_prop {8, 13}, TREASURE_64, ITEM, GREEN_BERET

; ------------------------------------------------------------------------------

; 176: MT_ZOZO_BRIDGE
        array_label TREASURE_PROP, MAP_PROP::MT_ZOZO_BRIDGE

; ------------------------------------------------------------------------------

; 177: MT_ZOZO_TREASURE_CLIFF
        array_label TREASURE_PROP, MAP_PROP::MT_ZOZO_TREASURE_CLIFF
        treasure_prop {9, 7}, TREASURE_166, ITEM, GOLD_HAIRPIN

; ------------------------------------------------------------------------------

; 178: MT_ZOZO_CLIFF_TO_CYANS_CAVE
        array_label TREASURE_PROP, MAP_PROP::MT_ZOZO_CLIFF_TO_CYANS_CAVE

; ------------------------------------------------------------------------------

; 179: MT_ZOZO_INT
        array_label TREASURE_PROP, MAP_PROP::MT_ZOZO_INT
        treasure_prop {19, 30}, TREASURE_162, ITEM, RED_CAP
        treasure_prop {11, 21}, TREASURE_163, ITEM, ICE_SHLD
        treasure_prop {13, 16}, TREASURE_164, ITEM, AEGIS_SHLD
        treasure_prop {3, 51}, TREASURE_165, ITEM, THUNDER_SHLD

; ------------------------------------------------------------------------------

; 180: MT_ZOZO_CYANS_CAVE
        array_label TREASURE_PROP, MAP_PROP::MT_ZOZO_CYANS_CAVE
        treasure_prop {42, 54}, TREASURE_238, EMPTY

; ------------------------------------------------------------------------------

; 181: MT_ZOZO_CYANS_CLIFF
        array_label TREASURE_PROP, MAP_PROP::MT_ZOZO_CYANS_CLIFF

; ------------------------------------------------------------------------------

; 182: THAMASA_EXT_SHADOWS_DREAM
        array_label TREASURE_PROP, MAP_PROP::THAMASA_EXT_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 183: MOBLIZ_CAVE_1_ENDING
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_CAVE_1_ENDING

; ------------------------------------------------------------------------------

; 184: MOBLIZ_EXT_ENDING
        array_label TREASURE_PROP, MAP_PROP::MOBLIZ_EXT_ENDING

; ------------------------------------------------------------------------------

; 185: COLOSSEUM_GUYS_HOUSE_EXT
        array_label TREASURE_PROP, MAP_PROP::COLOSSEUM_GUYS_HOUSE_EXT

; ------------------------------------------------------------------------------

; 186: COLOSSEUM_GUYS_HOUSE_INT
        array_label TREASURE_PROP, MAP_PROP::COLOSSEUM_GUYS_HOUSE_INT
        treasure_prop {115, 34}, TREASURE_229, ITEM, HERO_RING

; ------------------------------------------------------------------------------

; 187: NIKEAH_DOCKS
        array_label TREASURE_PROP, MAP_PROP::NIKEAH_DOCKS

; ------------------------------------------------------------------------------

; 188: KOHLINGEN_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::KOHLINGEN_EXT_WOB

; ------------------------------------------------------------------------------

; 189: KOHLINGEN_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::KOHLINGEN_EXT_WOR

; ------------------------------------------------------------------------------

; 190: LETE_RIVER_EXT_ENDING
        array_label TREASURE_PROP, MAP_PROP::LETE_RIVER_EXT_ENDING

; ------------------------------------------------------------------------------

; 191: KOHLINGEN_INN
        array_label TREASURE_PROP, MAP_PROP::KOHLINGEN_INN

; ------------------------------------------------------------------------------

; 192: KOHLINGEN_UNUSED
        array_label TREASURE_PROP, MAP_PROP::KOHLINGEN_UNUSED

; ------------------------------------------------------------------------------

; 193: KOHLINGEN_UNUSED_ARSENAL
        array_label TREASURE_PROP, MAP_PROP::KOHLINGEN_UNUSED_ARSENAL

; ------------------------------------------------------------------------------

; 194: KOHLINGEN_GENERAL_STORE
        array_label TREASURE_PROP, MAP_PROP::KOHLINGEN_GENERAL_STORE

; ------------------------------------------------------------------------------

; 195: KOHLINGEN_CRAZY_MANS_HOUSE
        array_label TREASURE_PROP, MAP_PROP::KOHLINGEN_CRAZY_MANS_HOUSE
        treasure_prop {37, 53}, TREASURE_65, ITEM, GREEN_BERET

; ------------------------------------------------------------------------------

; 196: MARANDA_LOLAS_HOUSE
        array_label TREASURE_PROP, MAP_PROP::MARANDA_LOLAS_HOUSE

; ------------------------------------------------------------------------------

; 197: KOHLINGEN_RACHELS_HOUSE
        array_label TREASURE_PROP, MAP_PROP::KOHLINGEN_RACHELS_HOUSE
        treasure_prop {42, 10}, TREASURE_69, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 198: JIDOOR_EXT
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_EXT

; ------------------------------------------------------------------------------

; 199: MAP_199
        array_label TREASURE_PROP, MAP_PROP::MAP_199

; ------------------------------------------------------------------------------

; 200: JIDOOR_AUCTION_HOUSE
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_AUCTION_HOUSE

; ------------------------------------------------------------------------------

; 201: JIDOOR_ITEM_SHOP
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_ITEM_SHOP

; ------------------------------------------------------------------------------

; 202: JIDOOR_RELIC_SHOP
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_RELIC_SHOP

; ------------------------------------------------------------------------------

; 203: JIDOOR_ARMOR_SHOP
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 204: JIDOOR_WEAPON_SHOP
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 205: JIDOOR_CHOCOBO_STABLE
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 206: JIDOOR_INN
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_INN

; ------------------------------------------------------------------------------

; 207: JIDOOR_OWZERS_BASEMENT
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_OWZERS_BASEMENT
        treasure_prop {92, 58}, TREASURE_213, ITEM, MOOGLE_SUIT
        treasure_prop {90, 47}, TREASURE_258, ITEM, RELIC_RING

; ------------------------------------------------------------------------------

; 208: JIDOOR_CHADARNOOKS
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_CHADARNOOKS

; ------------------------------------------------------------------------------

; 209: JIDOOR_OWZERS_HOUSE
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_OWZERS_HOUSE
        treasure_prop {125, 11}, TREASURE_66, ITEM, TINCTURE

; ------------------------------------------------------------------------------

; 210: DOMA_CASTLE_EXT_ENDING
        array_label TREASURE_PROP, MAP_PROP::DOMA_CASTLE_EXT_ENDING

; ------------------------------------------------------------------------------

; 211: NARSHE_CLIFFS_ENDING
        array_label TREASURE_PROP, MAP_PROP::NARSHE_CLIFFS_ENDING

; ------------------------------------------------------------------------------

; 212: GOGOS_CAVE_BRIDGES_ENDING
        array_label TREASURE_PROP, MAP_PROP::GOGOS_CAVE_BRIDGES_ENDING

; ------------------------------------------------------------------------------

; 213: CRESCENT_MOUNTAIN_INT_ENDING
        array_label TREASURE_PROP, MAP_PROP::CRESCENT_MOUNTAIN_INT_ENDING

; ------------------------------------------------------------------------------

; 214: MT_ZOZO_BRIDGE_DARILL_FLASHBACK
        array_label TREASURE_PROP, MAP_PROP::MT_ZOZO_BRIDGE_DARILL_FLASHBACK

; ------------------------------------------------------------------------------

; 215: BLANK_FALCON_FLYING_OFF
        array_label TREASURE_PROP, MAP_PROP::BLANK_FALCON_FLYING_OFF

; ------------------------------------------------------------------------------

; 216: ESPER_WORLD_DOORS_CLOSING
        array_label TREASURE_PROP, MAP_PROP::ESPER_WORLD_DOORS_CLOSING

; ------------------------------------------------------------------------------

; 217: ESPER_WORLD_EXT
        array_label TREASURE_PROP, MAP_PROP::ESPER_WORLD_EXT

; ------------------------------------------------------------------------------

; 218: ESPER_WORLD_CAVE_TO_EXIT
        array_label TREASURE_PROP, MAP_PROP::ESPER_WORLD_CAVE_TO_EXIT

; ------------------------------------------------------------------------------

; 219: ESPER_WORLD_INT
        array_label TREASURE_PROP, MAP_PROP::ESPER_WORLD_INT

; ------------------------------------------------------------------------------

; 220: SOUTH_FIGARO_DOCKS_UNUSED
        array_label TREASURE_PROP, MAP_PROP::SOUTH_FIGARO_DOCKS_UNUSED

; ------------------------------------------------------------------------------

; 221: ZOZO_EXT
        array_label TREASURE_PROP, MAP_PROP::ZOZO_EXT

; ------------------------------------------------------------------------------

; 222: MAP_222
        array_label TREASURE_PROP, MAP_PROP::MAP_222

; ------------------------------------------------------------------------------

; 223: MAP_223
        array_label TREASURE_PROP, MAP_PROP::MAP_223

; ------------------------------------------------------------------------------

; 224: MAP_224
        array_label TREASURE_PROP, MAP_PROP::MAP_224

; ------------------------------------------------------------------------------

; 225: ZOZO_INT
        array_label TREASURE_PROP, MAP_PROP::ZOZO_INT
        treasure_prop {111, 52}, TREASURE_73, ITEM, CHAIN_SAW
        treasure_prop {66, 50}, TREASURE_74, ITEM, TINCTURE
        treasure_prop {83, 53}, TREASURE_72, ITEM, TONIC
        treasure_prop {11, 59}, TREASURE_75, ITEM, THIEF_GLOVE
        treasure_prop {35, 11}, TREASURE_76, ITEM, FIRE_KNUCKLE
        treasure_prop {104, 9}, TREASURE_239, ITEM, TINCTURE
        treasure_prop {105, 9}, TREASURE_240, ITEM, POTION

; ------------------------------------------------------------------------------

; 226: ZOZO_RAMUH
        array_label TREASURE_PROP, MAP_PROP::ZOZO_RAMUH
        treasure_prop {72, 26}, TREASURE_70, ITEM, RUNNINGSHOES
        treasure_prop {92, 27}, TREASURE_71, ITEM, X_POTION

; ------------------------------------------------------------------------------

; 227: MAP_227
        array_label TREASURE_PROP, MAP_PROP::MAP_227

; ------------------------------------------------------------------------------

; 228: MAP_228
        array_label TREASURE_PROP, MAP_PROP::MAP_228

; ------------------------------------------------------------------------------

; 229: MAP_229
        array_label TREASURE_PROP, MAP_PROP::MAP_229

; ------------------------------------------------------------------------------

; 230: MAP_230
        array_label TREASURE_PROP, MAP_PROP::MAP_230

; ------------------------------------------------------------------------------

; 231: OPERA_HOUSE_THEATER_WOR
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_THEATER_WOR

; ------------------------------------------------------------------------------

; 232: OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA

; ------------------------------------------------------------------------------

; 233: OPERA_HOUSE_STAGE_FIGHT_SCENE
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_STAGE_FIGHT_SCENE

; ------------------------------------------------------------------------------

; 234: OPERA_HOUSE_STAGE_INTRO
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_STAGE_INTRO

; ------------------------------------------------------------------------------

; 235: OPERA_HOUSE_STAGE_CATWALK
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_STAGE_CATWALK

; ------------------------------------------------------------------------------

; 236: OPERA_HOUSE_CASTLE
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_CASTLE

; ------------------------------------------------------------------------------

; 237: OPERA_HOUSE_LOBBY
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_LOBBY

; ------------------------------------------------------------------------------

; 238: OPERA_HOUSE_BACKSTAGE_DURING_OPERA
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_BACKSTAGE_DURING_OPERA

; ------------------------------------------------------------------------------

; 239: OPERA_HOUSE_STAGE_LIGHTS_OUT
        array_label TREASURE_PROP, MAP_PROP::OPERA_HOUSE_STAGE_LIGHTS_OUT

; ------------------------------------------------------------------------------

; 240: VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE
        array_label TREASURE_PROP, MAP_PROP::VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE

; ------------------------------------------------------------------------------

; 241: VECTOR_UPPER_CASTLE_EXT_CRANES
        array_label TREASURE_PROP, MAP_PROP::VECTOR_UPPER_CASTLE_EXT_CRANES

; ------------------------------------------------------------------------------

; 242: VECTOR_TOWN_EXT
        array_label TREASURE_PROP, MAP_PROP::VECTOR_TOWN_EXT

; ------------------------------------------------------------------------------

; 243: VECTOR_LOWER_CASTLE_EXT
        array_label TREASURE_PROP, MAP_PROP::VECTOR_LOWER_CASTLE_EXT

; ------------------------------------------------------------------------------

; 244: VECTOR_UPPER_CASTLE_EXT
        array_label TREASURE_PROP, MAP_PROP::VECTOR_UPPER_CASTLE_EXT

; ------------------------------------------------------------------------------

; 245: VECTOR_INN
        array_label TREASURE_PROP, MAP_PROP::VECTOR_INN

; ------------------------------------------------------------------------------

; 246: VECTOR_WEAPON_SHOP
        array_label TREASURE_PROP, MAP_PROP::VECTOR_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 247: VECTOR_CAFE
        array_label TREASURE_PROP, MAP_PROP::VECTOR_CAFE

; ------------------------------------------------------------------------------

; 248: VECTOR_ARMOR_SHOP
        array_label TREASURE_PROP, MAP_PROP::VECTOR_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 249: VECTOR_TINY_HOUSE
        array_label TREASURE_PROP, MAP_PROP::VECTOR_TINY_HOUSE

; ------------------------------------------------------------------------------

; 250: VECTOR_CASTLE_INT
        array_label TREASURE_PROP, MAP_PROP::VECTOR_CASTLE_INT
        treasure_prop {24, 48}, TREASURE_77, ITEM, BACK_GUARD
        treasure_prop {25, 48}, TREASURE_78, ITEM, X_POTION
        treasure_prop {117, 12}, TREASURE_79, ITEM, GALE_HAIRPIN
        treasure_prop {100, 49}, TREASURE_80, ITEM, REVIVIFY

; ------------------------------------------------------------------------------

; 251: VECTOR_CASTLE_DINING_ROOM
        array_label TREASURE_PROP, MAP_PROP::VECTOR_CASTLE_DINING_ROOM

; ------------------------------------------------------------------------------

; 252: VECTOR_CASTLE_BARRACKS
        array_label TREASURE_PROP, MAP_PROP::VECTOR_CASTLE_BARRACKS
        treasure_prop {42, 55}, TREASURE_81, ITEM, TINCTURE

; ------------------------------------------------------------------------------

; 253: VECTOR_TOWN_EXT_ON_FIRE
        array_label TREASURE_PROP, MAP_PROP::VECTOR_TOWN_EXT_ON_FIRE

; ------------------------------------------------------------------------------

; 254: MAP_254
        array_label TREASURE_PROP, MAP_PROP::MAP_254

; ------------------------------------------------------------------------------

; 255: MAP_255
        array_label TREASURE_PROP, MAP_PROP::MAP_255

; ------------------------------------------------------------------------------

; 256: MAP_256
        array_label TREASURE_PROP, MAP_PROP::MAP_256

; ------------------------------------------------------------------------------

; 257: MAP_257
        array_label TREASURE_PROP, MAP_PROP::MAP_257

; ------------------------------------------------------------------------------

; 258: MAP_258
        array_label TREASURE_PROP, MAP_PROP::MAP_258

; ------------------------------------------------------------------------------

; 259: MAP_259
        array_label TREASURE_PROP, MAP_PROP::MAP_259

; ------------------------------------------------------------------------------

; 260: MAP_260
        array_label TREASURE_PROP, MAP_PROP::MAP_260

; ------------------------------------------------------------------------------

; 261: MAP_261
        array_label TREASURE_PROP, MAP_PROP::MAP_261

; ------------------------------------------------------------------------------

; 262: MAGITEK_FACTORY_UPPER
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_FACTORY_UPPER
        treasure_prop {3, 25}, TREASURE_82, ITEM, FLAME_SABRE
        treasure_prop {17, 27}, TREASURE_83, ITEM, TINCTURE
        treasure_prop {7, 44}, TREASURE_84, ITEM, X_POTION
        treasure_prop {25, 52}, TREASURE_85, ITEM, REMEDY
        treasure_prop {14, 53}, TREASURE_86, ITEM, GOLD_SHLD
        treasure_prop {25, 44}, TREASURE_87, ITEM, THUNDERBLADE

; ------------------------------------------------------------------------------

; 263: MAGITEK_FACTORY_LOWER
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_FACTORY_LOWER
        treasure_prop {5, 31}, TREASURE_88, ITEM, DRAGOONBOOTS
        treasure_prop {14, 55}, TREASURE_89, ITEM, GOLD_HELMET
        treasure_prop {55, 34}, TREASURE_90, ITEM, BLIZZARD
        treasure_prop {60, 33}, TREASURE_91, ITEM, ZEPHYR_CAPE
        treasure_prop {42, 46}, TREASURE_92, ITEM, TENT
        treasure_prop {32, 57}, TREASURE_93, ITEM, GOLD_ARMOR

; ------------------------------------------------------------------------------

; 264: MAGITEK_FACTORY_GARBAGE_ROOM
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_FACTORY_GARBAGE_ROOM

; ------------------------------------------------------------------------------

; 265: MAGITEK_FACTORY_UNUSED
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_FACTORY_UNUSED

; ------------------------------------------------------------------------------

; 266: MAGITEK_RESEARCH_FACILITY_ELEVATOR
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_RESEARCH_FACILITY_ELEVATOR

; ------------------------------------------------------------------------------

; 267: KEFKAS_TOWER_STAIRWAY_UNUSED
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_STAIRWAY_UNUSED

; ------------------------------------------------------------------------------

; 268: KEFKAS_TOWER_TUBE_ROOM_ENDING
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_TUBE_ROOM_ENDING

; ------------------------------------------------------------------------------

; 269: MAGITEK_RESEARCH_FACILITY_STAIRWAY
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_RESEARCH_FACILITY_STAIRWAY

; ------------------------------------------------------------------------------

; 270: MAGITEK_FACTORY_SAVE_POINT
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_FACTORY_SAVE_POINT

; ------------------------------------------------------------------------------

; 271: MAGITEK_RESEARCH_FACILITY_TUBE_ROOM
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_RESEARCH_FACILITY_TUBE_ROOM
        treasure_prop {8, 37}, TREASURE_94, ITEM, BREAK_BLADE

; ------------------------------------------------------------------------------

; 272: MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM

; ------------------------------------------------------------------------------

; 273: MAGITEK_RESEARCH_FACILITY_NUMBER_024
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_RESEARCH_FACILITY_NUMBER_024

; ------------------------------------------------------------------------------

; 274: MAGITEK_RESEARCH_FACILITY_ESPER_ROOM
        array_label TREASURE_PROP, MAP_PROP::MAGITEK_RESEARCH_FACILITY_ESPER_ROOM

; ------------------------------------------------------------------------------

; 275: MAP_275
        array_label TREASURE_PROP, MAP_PROP::MAP_275

; ------------------------------------------------------------------------------

; 276: GOGOS_CAVE_FIRST_3_ROOMS
        array_label TREASURE_PROP, MAP_PROP::GOGOS_CAVE_FIRST_3_ROOMS
        treasure_prop {25, 31}, TREASURE_208, ITEM, FAKEMUSTACHE
        treasure_prop {40, 13}, TREASURE_209, ITEM, RED_JACKET
        treasure_prop {35, 16}, TREASURE_194, ITEM, ETHER
        treasure_prop {42, 32}, TREASURE_236, ITEM, MAGICAL_BRSH
        treasure_prop {43, 32}, TREASURE_237, ITEM, GENJI_ARMOR

; ------------------------------------------------------------------------------

; 277: GOGOS_CAVE_SHORT_TUNNEL
        array_label TREASURE_PROP, MAP_PROP::GOGOS_CAVE_SHORT_TUNNEL

; ------------------------------------------------------------------------------

; 278: GOGOS_CAVE_GOGOS_ROOM
        array_label TREASURE_PROP, MAP_PROP::GOGOS_CAVE_GOGOS_ROOM

; ------------------------------------------------------------------------------

; 279: GOGOS_CAVE_SAVE_POINT
        array_label TREASURE_PROP, MAP_PROP::GOGOS_CAVE_SAVE_POINT

; ------------------------------------------------------------------------------

; 280: GOGOS_CAVE_LAST_2_ROOMS
        array_label TREASURE_PROP, MAP_PROP::GOGOS_CAVE_LAST_2_ROOMS
        treasure_prop {1, 45}, TREASURE_228, ITEM, THUNDER_SHLD
        treasure_prop {46, 47}, TREASURE_232, ITEM, ZEPHYR_CAPE
        treasure_prop {41, 43}, TREASURE_233, ITEM, HERO_RING
        treasure_prop {27, 44}, TREASURE_234, ITEM, TACK_STAR

; ------------------------------------------------------------------------------

; 281: UMAROS_CAVE_OTHER_CAVES
        array_label TREASURE_PROP, MAP_PROP::UMAROS_CAVE_OTHER_CAVES
        treasure_prop {41, 58}, TREASURE_169, ITEM, GAUNTLET

; ------------------------------------------------------------------------------

; 282: UMAROS_CAVE_SECOND_CAVE
        array_label TREASURE_PROP, MAP_PROP::UMAROS_CAVE_SECOND_CAVE
        treasure_prop {14, 25}, TREASURE_168, ITEM, X_ETHER
        treasure_prop {13, 34}, TREASURE_170, BATTLE, 152

; ------------------------------------------------------------------------------

; 283: UMAROS_CAVE_UMAROS_ROOM
        array_label TREASURE_PROP, MAP_PROP::UMAROS_CAVE_UMAROS_ROOM

; ------------------------------------------------------------------------------

; 284: MARANDA_EXT
        array_label TREASURE_PROP, MAP_PROP::MARANDA_EXT
        treasure_prop {28, 20}, TREASURE_244, ITEM, REMEDY
        treasure_prop {2, 26}, TREASURE_245, ITEM, REVIVIFY

; ------------------------------------------------------------------------------

; 285: DOMA_CASTLE_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::DOMA_CASTLE_EXT_WOB

; ------------------------------------------------------------------------------

; 286: MAP_286
        array_label TREASURE_PROP, MAP_PROP::MAP_286

; ------------------------------------------------------------------------------

; 287: KEFKAS_TOWER_AFTER_GUARDIAN
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_AFTER_GUARDIAN

; ------------------------------------------------------------------------------

; 288: MARANDA_INN
        array_label TREASURE_PROP, MAP_PROP::MARANDA_INN

; ------------------------------------------------------------------------------

; 289: MARANDA_WEAPON_SHOP
        array_label TREASURE_PROP, MAP_PROP::MARANDA_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 290: MARANDA_ARMOR_SHOP
        array_label TREASURE_PROP, MAP_PROP::MARANDA_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 291: KEFKAS_TOWER_GUARDIAN
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_GUARDIAN

; ------------------------------------------------------------------------------

; 292: KEFKAS_TOWER_SMALL_SWITCH
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_SMALL_SWITCH
        treasure_prop {89, 12}, TREASURE_216, ITEM, RIBBON

; ------------------------------------------------------------------------------

; 293: KEFKAS_TOWER_AFTER_INFERNO
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_AFTER_INFERNO

; ------------------------------------------------------------------------------

; 294: KEFKAS_TOWER_BEFORE_GOLD_DRAGON
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_BEFORE_GOLD_DRAGON

; ------------------------------------------------------------------------------

; 295: KEFKAS_TOWER_BEFORE_TUBE_ROOM
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_BEFORE_TUBE_ROOM

; ------------------------------------------------------------------------------

; 296: KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS
        treasure_prop {38, 12}, TREASURE_225, ITEM, NUTKIN_SUIT
        treasure_prop {49, 12}, TREASURE_235, ITEM, GAUNTLET

; ------------------------------------------------------------------------------

; 297: DARILLS_TOMB_ENTRANCE
        array_label TREASURE_PROP, MAP_PROP::DARILLS_TOMB_ENTRANCE

; ------------------------------------------------------------------------------

; 298: DARILLS_TOMB_FIRST_ROOM
        array_label TREASURE_PROP, MAP_PROP::DARILLS_TOMB_FIRST_ROOM

; ------------------------------------------------------------------------------

; 299: DARILLS_TOMB_UPSTAIRS
        array_label TREASURE_PROP, MAP_PROP::DARILLS_TOMB_UPSTAIRS
        treasure_prop {43, 42}, TREASURE_156, ITEM, GENJI_HELMET
        treasure_prop {9, 59}, TREASURE_157, ITEM, CRYSTAL_MAIL

; ------------------------------------------------------------------------------

; 300: DARILLS_TOMB_DOWNSTAIRS
        array_label TREASURE_PROP, MAP_PROP::DARILLS_TOMB_DOWNSTAIRS
        treasure_prop {43, 60}, TREASURE_158, ITEM, CZARINA_GOWN
        treasure_prop {55, 58}, TREASURE_159, ITEM, EXP_EGG
        treasure_prop {124, 9}, TREASURE_160, ITEM, MAN_EATER
        treasure_prop {120, 9}, TREASURE_161, BATTLE, 116

; ------------------------------------------------------------------------------

; 301: DARILLS_TOMB_STAIRWAY
        array_label TREASURE_PROP, MAP_PROP::DARILLS_TOMB_STAIRWAY

; ------------------------------------------------------------------------------

; 302: THAMASA_EXT_ENDING
        array_label TREASURE_PROP, MAP_PROP::THAMASA_EXT_ENDING

; ------------------------------------------------------------------------------

; 303: KEFKAS_TOWER_2_CONVEYERS
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_2_CONVEYERS

; ------------------------------------------------------------------------------

; 304: KEFKAS_TOWER_FIXED_DICE_ROOM
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_FIXED_DICE_ROOM
        treasure_prop {33, 35}, TREASURE_215, ITEM, FIXED_DICE

; ------------------------------------------------------------------------------

; 305: TZEN_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::TZEN_EXT_WOR

; ------------------------------------------------------------------------------

; 306: TZEN_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::TZEN_EXT_WOB

; ------------------------------------------------------------------------------

; 307: TZEN_ITEM_SHOP
        array_label TREASURE_PROP, MAP_PROP::TZEN_ITEM_SHOP

; ------------------------------------------------------------------------------

; 308: TZEN_INN
        array_label TREASURE_PROP, MAP_PROP::TZEN_INN

; ------------------------------------------------------------------------------

; 309: TZEN_WEAPON_SHOP
        array_label TREASURE_PROP, MAP_PROP::TZEN_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 310: TZEN_ARMOR_SHOP
        array_label TREASURE_PROP, MAP_PROP::TZEN_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 311: TZEN_COLLAPSING_HOUSE
        array_label TREASURE_PROP, MAP_PROP::TZEN_COLLAPSING_HOUSE
        treasure_prop {123, 43}, TREASURE_142, ITEM, HEAL_ROD
        treasure_prop {104, 43}, TREASURE_143, ITEM, TINCTURE
        treasure_prop {102, 49}, TREASURE_144, BATTLE, 150
        treasure_prop {112, 49}, TREASURE_145, ITEM, HOLY_ROD
        treasure_prop {103, 58}, TREASURE_146, ITEM, HYPER_WRIST
        treasure_prop {125, 12}, TREASURE_147, ITEM, MAGICITE
        treasure_prop {111, 12}, TREASURE_148, BATTLE, 150
        treasure_prop {118, 26}, TREASURE_149, ITEM, DRAINER

; ------------------------------------------------------------------------------

; 312: TZEN_RELIC_SHOP
        array_label TREASURE_PROP, MAP_PROP::TZEN_RELIC_SHOP

; ------------------------------------------------------------------------------

; 313: PHOENIX_CAVE_DOWNSTAIRS
        array_label TREASURE_PROP, MAP_PROP::PHOENIX_CAVE_DOWNSTAIRS
        treasure_prop {13, 20}, TREASURE_171, ITEM, RIBBON
        treasure_prop {18, 13}, TREASURE_176, EMPTY
        treasure_prop {51, 37}, TREASURE_174, EMPTY
        treasure_prop {32, 42}, TREASURE_175, EMPTY
        treasure_prop {34, 20}, TREASURE_190, EMPTY

; ------------------------------------------------------------------------------

; 314: PHOENIX_CAVE_DOWNSTAIRS_UNUSED
        array_label TREASURE_PROP, MAP_PROP::PHOENIX_CAVE_DOWNSTAIRS_UNUSED

; ------------------------------------------------------------------------------

; 315: PHOENIX_CAVE_UPSTAIRS
        array_label TREASURE_PROP, MAP_PROP::PHOENIX_CAVE_UPSTAIRS
        treasure_prop {24, 43}, TREASURE_172, ITEM, WING_EDGE
        treasure_prop {50, 36}, TREASURE_173, EMPTY
        treasure_prop {20, 40}, TREASURE_177, ITEM, DRAGON_HORN
        treasure_prop {55, 53}, TREASURE_195, ITEM, WARP_STONE

; ------------------------------------------------------------------------------

; 316: PHOENIX_CAVE_UPSTAIRS_UNUSED
        array_label TREASURE_PROP, MAP_PROP::PHOENIX_CAVE_UPSTAIRS_UNUSED

; ------------------------------------------------------------------------------

; 317: CYANS_DREAM_3_STOOGES
        array_label TREASURE_PROP, MAP_PROP::CYANS_DREAM_3_STOOGES

; ------------------------------------------------------------------------------

; 318: PHOENIX_CAVE_ENTRANCE
        array_label TREASURE_PROP, MAP_PROP::PHOENIX_CAVE_ENTRANCE

; ------------------------------------------------------------------------------

; 319: CYANS_DREAM_CLIFFS
        array_label TREASURE_PROP, MAP_PROP::CYANS_DREAM_CLIFFS

; ------------------------------------------------------------------------------

; 320: CYANS_DREAM_CAVES
        array_label TREASURE_PROP, MAP_PROP::CYANS_DREAM_CAVES

; ------------------------------------------------------------------------------

; 321: PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM
        treasure_prop {24, 9}, TREASURE_186, ITEM, X_POTION
        treasure_prop {16, 8}, TREASURE_187, ITEM, ICE_SHLD

; ------------------------------------------------------------------------------

; 322: PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM
        array_label TREASURE_PROP, MAP_PROP::PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM

; ------------------------------------------------------------------------------

; 323: ALBROOK_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::ALBROOK_EXT_WOB
        treasure_prop {56, 13}, TREASURE_98, ITEM, POTION

; ------------------------------------------------------------------------------

; 324: ALBROOK_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::ALBROOK_EXT_WOR
        treasure_prop {56, 13}, TREASURE_98, ITEM, POTION

; ------------------------------------------------------------------------------

; 325: ALBROOK_INN
        array_label TREASURE_PROP, MAP_PROP::ALBROOK_INN

; ------------------------------------------------------------------------------

; 326: ALBROOK_WEAPON_SHOP
        array_label TREASURE_PROP, MAP_PROP::ALBROOK_WEAPON_SHOP
        treasure_prop {11, 49}, TREASURE_100, ITEM, TINCTURE

; ------------------------------------------------------------------------------

; 327: ALBROOK_ARMOR_SHOP
        array_label TREASURE_PROP, MAP_PROP::ALBROOK_ARMOR_SHOP
        treasure_prop {94, 20}, TREASURE_101, EMPTY
        treasure_prop {95, 20}, TREASURE_102, EMPTY

; ------------------------------------------------------------------------------

; 328: ALBROOK_ITEM_SHOP
        array_label TREASURE_PROP, MAP_PROP::ALBROOK_ITEM_SHOP

; ------------------------------------------------------------------------------

; 329: KEFKAS_TOWER_FALL_AFTER_ATMA
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_FALL_AFTER_ATMA

; ------------------------------------------------------------------------------

; 330: ALBROOK_CAFE_RELIC_SHOP
        array_label TREASURE_PROP, MAP_PROP::ALBROOK_CAFE_RELIC_SHOP
        treasure_prop {35, 7}, TREASURE_103, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 331: KEFKAS_TOWER_ATMAS_ROOM
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_ATMAS_ROOM

; ------------------------------------------------------------------------------

; 332: ALBROOK_DOCKS
        array_label TREASURE_PROP, MAP_PROP::ALBROOK_DOCKS
        treasure_prop {23, 2}, TREASURE_99, ITEM, WARP_STONE

; ------------------------------------------------------------------------------

; 333: MAP_333
        array_label TREASURE_PROP, MAP_PROP::MAP_333

; ------------------------------------------------------------------------------

; 334: KEFKAS_TOWER_EXT
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_EXT
        treasure_prop {23, 14}, TREASURE_214, ITEM, CORONET
        treasure_prop {11, 39}, TREASURE_217, ITEM, FORCE_SHLD
        treasure_prop {5, 51}, TREASURE_218, ITEM, FORCE_ARMOR
        treasure_prop {37, 45}, TREASURE_219, ITEM, RAINBOW_BRSH
        treasure_prop {23, 41}, TREASURE_220, ITEM, TACK_STAR
        treasure_prop {47, 40}, TREASURE_221, ITEM, RED_CAP
        treasure_prop {48, 48}, TREASURE_222, ITEM, MEGALIXIR
        treasure_prop {29, 29}, TREASURE_242, ITEM, RIBBON

; ------------------------------------------------------------------------------

; 335: KEFKAS_TOWER_GOLD_DRAGONS_ROOM
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_GOLD_DRAGONS_ROOM

; ------------------------------------------------------------------------------

; 336: KEFKAS_TOWER_TOP_WITH_COINS
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_TOP_WITH_COINS

; ------------------------------------------------------------------------------

; 337: KEFKAS_TOWER_LOWER_SWITCH_ROOM
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_LOWER_SWITCH_ROOM

; ------------------------------------------------------------------------------

; 338: KEFKAS_TOWER_MINERVA_ROOM
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_MINERVA_ROOM
        treasure_prop {5, 39}, TREASURE_223, ITEM, MINERVA
        treasure_prop {58, 27}, TREASURE_224, ITEM, TACK_STAR

; ------------------------------------------------------------------------------

; 339: KEFKAS_TOWER_339
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_339

; ------------------------------------------------------------------------------

; 340: THAMASA_EXT_WOB
        array_label TREASURE_PROP, MAP_PROP::THAMASA_EXT_WOB

; ------------------------------------------------------------------------------

; 341: THAMASA_EXT_KEFKA_ATTACK
        array_label TREASURE_PROP, MAP_PROP::THAMASA_EXT_KEFKA_ATTACK

; ------------------------------------------------------------------------------

; 342: THAMASA_EXT_BARAM_CLYDE
        array_label TREASURE_PROP, MAP_PROP::THAMASA_EXT_BARAM_CLYDE

; ------------------------------------------------------------------------------

; 343: THAMASA_EXT_WOB_FIRST_TIME
        array_label TREASURE_PROP, MAP_PROP::THAMASA_EXT_WOB_FIRST_TIME
        treasure_prop {13, 8}, TREASURE_246, ITEM, ECHO_SCREEN
        treasure_prop {35, 12}, TREASURE_247, ITEM, GREEN_CHERRY
        treasure_prop {43, 30}, TREASURE_248, ITEM, SOFT
        treasure_prop {31, 37}, TREASURE_249, ITEM, EYEDROP
        treasure_prop {14, 18}, TREASURE_250, ITEM, FENIX_DOWN

; ------------------------------------------------------------------------------

; 344: THAMASA_EXT_WOR
        array_label TREASURE_PROP, MAP_PROP::THAMASA_EXT_WOR

; ------------------------------------------------------------------------------

; 345: THAMASA_ARMORY
        array_label TREASURE_PROP, MAP_PROP::THAMASA_ARMORY

; ------------------------------------------------------------------------------

; 346: THAMASA_INN
        array_label TREASURE_PROP, MAP_PROP::THAMASA_INN

; ------------------------------------------------------------------------------

; 347: THAMASA_ITEM_SHOP
        array_label TREASURE_PROP, MAP_PROP::THAMASA_ITEM_SHOP

; ------------------------------------------------------------------------------

; 348: THAMASA_ELDERS_HOUSE
        array_label TREASURE_PROP, MAP_PROP::THAMASA_ELDERS_HOUSE

; ------------------------------------------------------------------------------

; 349: THAMASA_STRAGO_RELMS_HOUSE
        array_label TREASURE_PROP, MAP_PROP::THAMASA_STRAGO_RELMS_HOUSE
        treasure_prop {56, 16}, TREASURE_227, ITEM, MEMENTO_RING

; ------------------------------------------------------------------------------

; 350: THAMASA_RELIC_SHOP
        array_label TREASURE_PROP, MAP_PROP::THAMASA_RELIC_SHOP

; ------------------------------------------------------------------------------

; 351: THAMASA_BURNING_BUILDING
        array_label TREASURE_PROP, MAP_PROP::THAMASA_BURNING_BUILDING
        treasure_prop {4, 52}, TREASURE_104, ITEM, FIRE_ROD
        treasure_prop {45, 7}, TREASURE_105, ITEM, ICE_ROD

; ------------------------------------------------------------------------------

; 352: KEFKAS_TOWER_TUBE_ROOM
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_TUBE_ROOM

; ------------------------------------------------------------------------------

; 353: CAVE_IN_THE_VELDT
        array_label TREASURE_PROP, MAP_PROP::CAVE_IN_THE_VELDT
        treasure_prop {18, 20}, TREASURE_191, ITEM, RAGE_RING
        treasure_prop {6, 8}, TREASURE_192, BATTLE, 153
        treasure_prop {42, 26}, TREASURE_193, ITEM, STRIKER

; ------------------------------------------------------------------------------

; 354: KEFKAS_TOWER_GODDESS_SKULL_DRAGON
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_GODDESS_SKULL_DRAGON

; ------------------------------------------------------------------------------

; 355: KEFKAS_TOWER_DOOM_UPPER_SWITCH
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_DOOM_UPPER_SWITCH

; ------------------------------------------------------------------------------

; 356: KEFKAS_TOWER_TOP_AFTER_BATTLE
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_TOP_AFTER_BATTLE

; ------------------------------------------------------------------------------

; 357: KEFKAS_TOWER_TOP_BEFORE_BATTLE
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_TOP_BEFORE_BATTLE

; ------------------------------------------------------------------------------

; 358: FLOATING_ISLAND_SAVE_POINT
        array_label TREASURE_PROP, MAP_PROP::FLOATING_ISLAND_SAVE_POINT

; ------------------------------------------------------------------------------

; 359: FANATICS_TOWER_2ND_LEVEL
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_2ND_LEVEL

; ------------------------------------------------------------------------------

; 360: FANATICS_TOWER_3RD_LEVEL
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_3RD_LEVEL

; ------------------------------------------------------------------------------

; 361: FANATICS_TOWER_4TH_LEVEL
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_4TH_LEVEL

; ------------------------------------------------------------------------------

; 362: FANATICS_TOWER_BOTTOM
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_BOTTOM

; ------------------------------------------------------------------------------

; 363: FANATICS_TOWER_1ST_LEVEL
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_1ST_LEVEL

; ------------------------------------------------------------------------------

; 364: FANATICS_TOWER_TOP
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_TOP

; ------------------------------------------------------------------------------

; 365: FANATICS_TOWER_1ST_TREASURE
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_1ST_TREASURE
        treasure_prop {7, 6}, TREASURE_180, ITEM, SAFETY_BIT

; ------------------------------------------------------------------------------

; 366: FANATICS_TOWER_TOP_TREASURE
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_TOP_TREASURE
        treasure_prop {7, 7}, TREASURE_184, ITEM, GEM_BOX

; ------------------------------------------------------------------------------

; 367: FANATICS_TOWER_2ND_TREASURE
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_2ND_TREASURE
        treasure_prop {7, 6}, TREASURE_181, ITEM, GENJI_SHLD

; ------------------------------------------------------------------------------

; 368: FANATICS_TOWER_3RD_TREASURE
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_3RD_TREASURE
        treasure_prop {7, 6}, TREASURE_182, ITEM, STUNNER

; ------------------------------------------------------------------------------

; 369: FANATICS_TOWER_4TH_TREASURE
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_4TH_TREASURE
        treasure_prop {7, 6}, TREASURE_183, ITEM, FORCE_ARMOR

; ------------------------------------------------------------------------------

; 370: FANATICS_TOWER_SECRET_TREASURE
        array_label TREASURE_PROP, MAP_PROP::FANATICS_TOWER_SECRET_TREASURE
        treasure_prop {7, 6}, TREASURE_185, ITEM, AIR_ANCHOR

; ------------------------------------------------------------------------------

; 371: ESPER_MOUNTAIN_STATUE_CAVE
        array_label TREASURE_PROP, MAP_PROP::ESPER_MOUNTAIN_STATUE_CAVE

; ------------------------------------------------------------------------------

; 372: ESPER_MOUNTAIN_EXT_1
        array_label TREASURE_PROP, MAP_PROP::ESPER_MOUNTAIN_EXT_1
        treasure_prop {41, 34}, TREASURE_106, ITEM, X_POTION

; ------------------------------------------------------------------------------

; 373: ESPER_MOUNTAIN_EXT_2
        array_label TREASURE_PROP, MAP_PROP::ESPER_MOUNTAIN_EXT_2
        treasure_prop {14, 9}, TREASURE_107, ITEM, TABBY_SUIT

; ------------------------------------------------------------------------------

; 374: ESPER_MOUNTAIN_EXT_3
        array_label TREASURE_PROP, MAP_PROP::ESPER_MOUNTAIN_EXT_3
        treasure_prop {18, 9}, TREASURE_108, ITEM, CHOCOBO_SUIT

; ------------------------------------------------------------------------------

; 375: ESPER_MOUNTAIN_CAVES
        array_label TREASURE_PROP, MAP_PROP::ESPER_MOUNTAIN_CAVES
        treasure_prop {46, 27}, TREASURE_109, ITEM, HEAL_ROD

; ------------------------------------------------------------------------------

; 376: FLOATING_ISLAND_EXT_START_OF_COLLAPSE
        array_label TREASURE_PROP, MAP_PROP::FLOATING_ISLAND_EXT_START_OF_COLLAPSE

; ------------------------------------------------------------------------------

; 377: IMPERIAL_BASE_EXT
        array_label TREASURE_PROP, MAP_PROP::IMPERIAL_BASE_EXT

; ------------------------------------------------------------------------------

; 378: IMPERIAL_BASE_INT
        array_label TREASURE_PROP, MAP_PROP::IMPERIAL_BASE_INT
        treasure_prop {50, 42}, TREASURE_110, ITEM, X_POTION
        treasure_prop {51, 42}, TREASURE_111, ITEM, CHERUB_DOWN
        treasure_prop {49, 44}, TREASURE_112, GIL, 8000
        treasure_prop {51, 44}, TREASURE_113, ITEM, ETHER
        treasure_prop {54, 44}, TREASURE_114, ITEM, WALL_RING
        treasure_prop {56, 44}, TREASURE_115, GIL, 13000
        treasure_prop {52, 45}, TREASURE_116, ITEM, RUNNINGSHOES
        treasure_prop {51, 46}, TREASURE_117, ITEM, ELIXIR
        treasure_prop {53, 46}, TREASURE_118, GIL, 20000
        treasure_prop {49, 47}, TREASURE_119, ITEM, CURE_RING
        treasure_prop {50, 47}, TREASURE_120, ITEM, BACK_GUARD
        treasure_prop {55, 42}, TREASURE_121, ITEM, FLAME_SABRE
        treasure_prop {56, 49}, TREASURE_257, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 379: IMPERIAL_BASE_UNUSED
        array_label TREASURE_PROP, MAP_PROP::IMPERIAL_BASE_UNUSED

; ------------------------------------------------------------------------------

; 380: FLOATING_ISLAND_PARALLAX_ONLY
        array_label TREASURE_PROP, MAP_PROP::FLOATING_ISLAND_PARALLAX_ONLY

; ------------------------------------------------------------------------------

; 381: MAP_381
        array_label TREASURE_PROP, MAP_PROP::MAP_381

; ------------------------------------------------------------------------------

; 382: CAVE_TO_THE_SEALED_GATE_1ST_CAVE
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_THE_SEALED_GATE_1ST_CAVE
        treasure_prop {36, 39}, TREASURE_122, ITEM, ASSASSIN

; ------------------------------------------------------------------------------

; 383: CAVE_TO_THE_SEALED_GATE_2ND_CAVE
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_THE_SEALED_GATE_2ND_CAVE
        treasure_prop {48, 56}, TREASURE_123, ITEM, TEMPEST

; ------------------------------------------------------------------------------

; 384: CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        treasure_prop {29, 23}, TREASURE_124, ITEM, ETHER
        treasure_prop {47, 11}, TREASURE_125, ITEM, GENJI_GLOVE
        treasure_prop {88, 23}, TREASURE_126, ITEM, ELIXIR
        treasure_prop {113, 6}, TREASURE_127, ITEM, MAGICITE
        treasure_prop {71, 30}, TREASURE_128, ITEM, ETHER
        treasure_prop {88, 53}, TREASURE_129, ITEM, MAGICITE
        treasure_prop {89, 51}, TREASURE_130, ITEM, ETHER
        treasure_prop {91, 49}, TREASURE_131, ITEM, MAGICITE
        treasure_prop {92, 49}, TREASURE_132, ITEM, ATMA_WEAPON

; ------------------------------------------------------------------------------

; 385: CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE
        treasure_prop {3, 8}, TREASURE_133, ITEM, COIN_TOSS
        treasure_prop {14, 4}, TREASURE_134, ITEM, X_POTION

; ------------------------------------------------------------------------------

; 386: CAVE_TO_THE_SEALED_GATE_SAVE_POINT
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_THE_SEALED_GATE_SAVE_POINT
        treasure_prop {77, 52}, TREASURE_68, ITEM, TENT

; ------------------------------------------------------------------------------

; 387: CAVE_TO_THE_SEALED_GATE_UNUSED_1
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_THE_SEALED_GATE_UNUSED_1

; ------------------------------------------------------------------------------

; 388: CAVE_TO_THE_SEALED_GATE_UNUSED_2
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_THE_SEALED_GATE_UNUSED_2

; ------------------------------------------------------------------------------

; 389: MAP_389
        array_label TREASURE_PROP, MAP_PROP::MAP_389

; ------------------------------------------------------------------------------

; 390: MAP_390
        array_label TREASURE_PROP, MAP_PROP::MAP_390

; ------------------------------------------------------------------------------

; 391: CAVE_TO_THE_SEALED_GATE_GATE
        array_label TREASURE_PROP, MAP_PROP::CAVE_TO_THE_SEALED_GATE_GATE

; ------------------------------------------------------------------------------

; 392: JIDOOR_EXT_FLOATING_ISLAND_SHADOW
        array_label TREASURE_PROP, MAP_PROP::JIDOOR_EXT_FLOATING_ISLAND_SHADOW

; ------------------------------------------------------------------------------

; 393: FLOATING_ISLAND_EXT_COLLAPSING
        array_label TREASURE_PROP, MAP_PROP::FLOATING_ISLAND_EXT_COLLAPSING
        treasure_prop {103, 12}, TREASURE_137, ITEM, ELIXIR

; ------------------------------------------------------------------------------

; 394: FLOATING_ISLAND_EXT
        array_label TREASURE_PROP, MAP_PROP::FLOATING_ISLAND_EXT
        treasure_prop {35, 8}, TREASURE_135, ITEM, MURASAME
        treasure_prop {98, 31}, TREASURE_136, ITEM, BERET
        treasure_prop {48, 15}, TREASURE_95, BATTLE, 37

; ------------------------------------------------------------------------------

; 395: MAP_395
        array_label TREASURE_PROP, MAP_PROP::MAP_395

; ------------------------------------------------------------------------------

; 396: SOLITARY_ISLAND_HOUSE_EXT
        array_label TREASURE_PROP, MAP_PROP::SOLITARY_ISLAND_HOUSE_EXT

; ------------------------------------------------------------------------------

; 397: SOLITARY_ISLAND_HOUSE_INT
        array_label TREASURE_PROP, MAP_PROP::SOLITARY_ISLAND_HOUSE_INT

; ------------------------------------------------------------------------------

; 398: SOLITARY_ISLAND_BEACH_FISH
        array_label TREASURE_PROP, MAP_PROP::SOLITARY_ISLAND_BEACH_FISH

; ------------------------------------------------------------------------------

; 399: SOLITARY_ISLAND_CLIFF
        array_label TREASURE_PROP, MAP_PROP::SOLITARY_ISLAND_CLIFF

; ------------------------------------------------------------------------------

; 400: SOLITARY_ISLAND_BEACH_RAFT
        array_label TREASURE_PROP, MAP_PROP::SOLITARY_ISLAND_BEACH_RAFT

; ------------------------------------------------------------------------------

; 401: ANCIENT_CASTLE_CAVE
        array_label TREASURE_PROP, MAP_PROP::ANCIENT_CASTLE_CAVE
        treasure_prop {55, 21}, TREASURE_196, ITEM, ETHER
        treasure_prop {45, 21}, TREASURE_197, ITEM, WING_EDGE
        treasure_prop {58, 43}, TREASURE_198, BATTLE, 113
        treasure_prop {49, 46}, TREASURE_199, ITEM, DOOM_DARTS
        treasure_prop {18, 28}, TREASURE_200, ITEM, MAGICITE
        treasure_prop {8, 20}, TREASURE_201, ITEM, X_POTION

; ------------------------------------------------------------------------------

; 402: ANCIENT_CASTLE_SAVE_POINT_CAVE
        array_label TREASURE_PROP, MAP_PROP::ANCIENT_CASTLE_SAVE_POINT_CAVE

; ------------------------------------------------------------------------------

; 403: SOLITARY_ISLAND_BEACH
        array_label TREASURE_PROP, MAP_PROP::SOLITARY_ISLAND_BEACH

; ------------------------------------------------------------------------------

; 404: EBOTS_ROCK_TELEPORT_CAVES
        array_label TREASURE_PROP, MAP_PROP::EBOTS_ROCK_TELEPORT_CAVES

; ------------------------------------------------------------------------------

; 405: EBOTS_ROCK_OTHER_CAVES
        array_label TREASURE_PROP, MAP_PROP::EBOTS_ROCK_OTHER_CAVES

; ------------------------------------------------------------------------------

; 406: ANCIENT_CASTLE_INT
        array_label TREASURE_PROP, MAP_PROP::ANCIENT_CASTLE_INT
        treasure_prop {53, 23}, TREASURE_202, ITEM, BLIZZARD_ORB
        treasure_prop {55, 23}, TREASURE_203, ITEM, GOLD_HAIRPIN
        treasure_prop {10, 17}, TREASURE_205, BATTLE, 95
        treasure_prop {59, 6}, TREASURE_206, ITEM, PUNISHER

; ------------------------------------------------------------------------------

; 407: ANCIENT_CASTLE_EXT
        array_label TREASURE_PROP, MAP_PROP::ANCIENT_CASTLE_EXT

; ------------------------------------------------------------------------------

; 408: ANCIENT_CASTLE_LIBRARY_BASEMENT
        array_label TREASURE_PROP, MAP_PROP::ANCIENT_CASTLE_LIBRARY_BASEMENT
        treasure_prop {34, 43}, TREASURE_204, ITEM, X_ETHER

; ------------------------------------------------------------------------------

; 409: KEFKAS_TOWER_PIPE_ROOM
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_PIPE_ROOM

; ------------------------------------------------------------------------------

; 410: KEFKAS_TOWER_INFERNO
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_INFERNO
        treasure_prop {10, 17}, TREASURE_226, ITEM, HERO_RING
        treasure_prop {7, 42}, TREASURE_241, ITEM, AEGIS_SHLD
        treasure_prop {38, 12}, TREASURE_225, ITEM, NUTKIN_SUIT
        treasure_prop {49, 12}, TREASURE_235, ITEM, GAUNTLET

; ------------------------------------------------------------------------------

; 411: KEFKAS_TOWER_FINAL_SWITCHES
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_FINAL_SWITCHES

; ------------------------------------------------------------------------------

; 412: KEFKAS_TOWER_BEHIND_POLTERGEIST
        array_label TREASURE_PROP, MAP_PROP::KEFKAS_TOWER_BEHIND_POLTERGEIST

; ------------------------------------------------------------------------------

; 413: COLOSSEUM
        array_label TREASURE_PROP, MAP_PROP::COLOSSEUM

; ------------------------------------------------------------------------------

; 414: MAP_414
        array_label TREASURE_PROP, MAP_PROP::MAP_414

; ------------------------------------------------------------------------------

        TREASURE_PROP::END := *

; ------------------------------------------------------------------------------

.delmac _xy_pos
.delmac treasure_prop
