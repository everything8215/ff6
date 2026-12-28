.include "short_entrance.inc"

.enum ENTRANCE_FLAGS
        SET_PARENT = $0200
        Z_UPPER = $0400
        SHOW_TITLE = $0800
        UP = $0000
        RIGHT = $1000
        DOWN = $2000
        LEFT = $3000
.endenum

.mac _pos_xy xx, yy
        .byte xx, yy
.endmac

.mac short_entrance src_xy, map_id, dest_xy, facing_dir, flags
        _pos_xy src_xy
        make_bitmask .word, MAP_PROP::map_id, ENTRANCE_FLAGS, facing_dir, flags
        _pos_xy dest_xy
.endmac

; ------------------------------------------------------------------------------

; df/bb00
.segment "short_entrance"
        fixed_block $1f00

ShortEntrancePtrs:
        ptr_tbl SHORT_ENTRANCE
        end_ptr SHORT_ENTRANCE

; df/bf02
ShortEntrance:

; ------------------------------------------------------------------------------

; 0: WORLD_OF_BALANCE
        array_label SHORT_ENTRANCE, MAP_PROP::WORLD_OF_BALANCE
        short_entrance {30, 6}, CHOC_STABLE_EXT_WOB, {8, 12}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {54, 85}, CHOC_STABLE_EXT_WOB, {8, 12}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {125, 150}, CHOC_STABLE_EXT_WOB, {8, 12}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {77, 235}, CHOC_STABLE_EXT_WOB, {8, 12}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {84, 33}, NARSHE_SOUTH_EXT_WOB, {38, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {73, 93}, CAVE_TO_SOUTH_FIGARO_OUTSIDE, {10, 54}, UP, SET_PARENT
        short_entrance {86, 111}, SOUTH_FIGARO_EXT_WOB, {1, 28}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {85, 112}, SOUTH_FIGARO_EXT_WOB, {1, 28}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {86, 112}, SOUTH_FIGARO_EXT_WOB, {1, 28}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {85, 113}, SOUTH_FIGARO_EXT_WOB, {1, 28}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {90, 99}, SABINS_HOUSE_EXT, {7, 14}, UP, SET_PARENT
        short_entrance {102, 100}, MT_KOLTS_ENTRANCE, {14, 35}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {98, 92}, MT_KOLTS_EXIT, {10, 55}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {104, 64}, RETURNERS_HIDEOUT_ENTRANCE, {11, 55}, UP, SET_PARENT
        short_entrance {165, 35}, CRAZY_OLD_MANS_HOUSE_EXT_WOB, {7, 13}, UP, SET_PARENT
        short_entrance {185, 93}, BAREN_FALLS_ENTRANCE, {9, 13}, UP
        short_entrance {117, 61}, NIKEAH_EXT, {1, 35}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {118, 61}, NIKEAH_EXT, {1, 35}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {156, 84}, DOMA_CASTLE_EXT_WOB, {33, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {157, 84}, DOMA_CASTLE_EXT_WOB, {33, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {178, 82}, PHANTOM_FOREST_MAIN_AREA, {1, 9}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {177, 92}, PHANTOM_FOREST_FORK, {11, 8}, DOWN, {SET_PARENT, SHOW_TITLE}
        short_entrance {178, 92}, PHANTOM_FOREST_FORK, {11, 8}, DOWN, {SET_PARENT, SHOW_TITLE}
        short_entrance {214, 148}, CRESCENT_MOUNTAIN_INT, {12, 25}, UP, SET_PARENT
        short_entrance {26, 39}, KOHLINGEN_EXT_WOB, {23, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {27, 39}, KOHLINGEN_EXT_WOB, {23, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {220, 115}, MOBLIZ_EXT_WOB, {18, 40}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {33, 9}, COLOSSEUM_GUYS_HOUSE_EXT, {7, 13}, UP, SET_PARENT
        short_entrance {27, 130}, JIDOOR_EXT, {15, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {26, 131}, JIDOOR_EXT, {15, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {28, 131}, JIDOOR_EXT, {15, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {66, 226}, MARANDA_EXT, {11, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {66, 227}, MARANDA_EXT, {11, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {119, 149}, TZEN_EXT_WOB, {23, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {120, 149}, TZEN_EXT_WOB, {23, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {138, 203}, ALBROOK_EXT_WOB, {2, 17}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {139, 203}, ALBROOK_EXT_WOB, {2, 17}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {21, 92}, ZOZO_EXT, {61, 44}, LEFT, {SET_PARENT, SHOW_TITLE}
        short_entrance {22, 92}, ZOZO_EXT, {61, 44}, LEFT, {SET_PARENT, SHOW_TITLE}
        short_entrance {22, 93}, ZOZO_EXT, {61, 44}, LEFT, {SET_PARENT, SHOW_TITLE}
        short_entrance {45, 154}, OPERA_HOUSE_LOBBY, {60, 51}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {166, 194}, IMPERIAL_BASE_EXT, {30, 13}, LEFT, {SET_PARENT, SHOW_TITLE}
        short_entrance {165, 194}, IMPERIAL_BASE_EXT, {6, 17}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {169, 194}, CAVE_TO_THE_SEALED_GATE_1ST_CAVE, {25, 37}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {229, 130}, ESPER_MOUNTAIN_CAVES, {55, 31}, UP, SET_PARENT

; ------------------------------------------------------------------------------

; 1: WORLD_OF_RUIN
        array_label SHORT_ENTRANCE, MAP_PROP::WORLD_OF_RUIN
        short_entrance {229, 156}, CHOC_STABLE_EXT_WOR, {8, 12}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {112, 165}, CHOC_STABLE_EXT_WOR, {8, 12}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {62, 39}, CHOC_STABLE_EXT_WOR, {8, 12}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {76, 240}, SOLITARY_ISLAND_HOUSE_EXT, {8, 12}, UP, SET_PARENT
        short_entrance {140, 209}, ALBROOK_EXT_WOR, {2, 17}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {141, 209}, ALBROOK_EXT_WOR, {2, 17}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {130, 179}, TZEN_EXT_WOR, {23, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {237, 135}, MOBLIZ_EXT_WOR, {31, 18}, LEFT, {SET_PARENT, SHOW_TITLE}
        short_entrance {25, 52}, DARILLS_TOMB_ENTRANCE, {8, 12}, UP, SET_PARENT
        short_entrance {146, 76}, NIKEAH_EXT, {1, 35}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {147, 76}, NIKEAH_EXT, {1, 35}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {50, 17}, COLOSSEUM, {23, 15}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {106, 98}, CAVE_TO_SOUTH_FIGARO_WOR, {16, 42}, UP, SET_PARENT
        short_entrance {113, 95}, SOUTH_FIGARO_EXT_WOR, {1, 28}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {38, 45}, KOHLINGEN_EXT_WOR, {23, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {39, 45}, KOHLINGEN_EXT_WOR, {23, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {207, 89}, CAVE_IN_THE_VELDT, {33, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {31, 183}, OPERA_HOUSE_LOBBY, {60, 51}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {69, 184}, MARANDA_EXT, {11, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {70, 184}, MARANDA_EXT, {11, 29}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {146, 76}, NIKEAH_EXT, {1, 35}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {147, 76}, NIKEAH_EXT, {1, 35}, RIGHT, {SET_PARENT, SHOW_TITLE}
        short_entrance {115, 33}, NARSHE_SOUTH_EXT_WOR, {38, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {178, 45}, CRAZY_OLD_MANS_HOUSE_EXT_WOR, {7, 13}, UP, SET_PARENT
        short_entrance {160, 126}, FANATICS_TOWER_BOTTOM, {8, 13}, UP, SET_PARENT
        short_entrance {43, 130}, ZOZO_EXT, {61, 44}, LEFT, {SET_PARENT, SHOW_TITLE}
        short_entrance {43, 131}, ZOZO_EXT, {61, 44}, LEFT, {SET_PARENT, SHOW_TITLE}
        short_entrance {44, 130}, ZOZO_EXT, {61, 44}, LEFT, {SET_PARENT, SHOW_TITLE}
        short_entrance {34, 156}, JIDOOR_EXT, {15, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {35, 156}, JIDOOR_EXT, {15, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {251, 230}, THAMASA_EXT_WOR, {23, 46}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {171, 75}, DOMA_CASTLE_EXT_WOB, {33, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {172, 75}, DOMA_CASTLE_EXT_WOB, {33, 61}, UP, {SET_PARENT, SHOW_TITLE}
        short_entrance {249, 223}, EBOTS_ROCK_OTHER_CAVES, {7, 23}, UP, SET_PARENT
        short_entrance {140, 20}, DUNCANS_HOUSE_EXT, {7, 13}, UP, SET_PARENT

; ------------------------------------------------------------------------------

; 2: SERPENT_TRENCH
        array_label SHORT_ENTRANCE, MAP_PROP::SERPENT_TRENCH
        short_entrance {167, 18}, SERPENT_TRENCH_CAVES, {44, 15}, UP

; ------------------------------------------------------------------------------

; 3: EMPTY
        array_label SHORT_ENTRANCE, MAP_PROP::EMPTY

; ------------------------------------------------------------------------------

; 4: SHADOWS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 5: MOG_NARRATION
        array_label SHORT_ENTRANCE, MAP_PROP::MOG_NARRATION

; ------------------------------------------------------------------------------

; 6: BLACKJACK_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::BLACKJACK_EXT
        short_entrance {20, 6}, BLACKJACK_INT, {40, 11}, UP

; ------------------------------------------------------------------------------

; 7: BLACKJACK_INT
        array_label SHORT_ENTRANCE, MAP_PROP::BLACKJACK_INT
        short_entrance {40, 10}, BLACKJACK_EXT, {19, 6}, LEFT
        short_entrance {40, 18}, BLACKJACK_INT, {50, 51}, DOWN
        short_entrance {50, 50}, BLACKJACK_INT, {40, 17}, UP
        short_entrance {50, 62}, BLACKJACK_INT, {10, 30}, DOWN
        short_entrance {10, 29}, BLACKJACK_INT, {50, 61}, UP
        short_entrance {43, 55}, BLACKJACK_INT, {57, 14}, UP
        short_entrance {57, 15}, BLACKJACK_INT, {43, 56}, DOWN
        short_entrance {50, 9}, BLACKJACK_PARLOR, {109, 41}, DOWN

; ------------------------------------------------------------------------------

; 8: BLACKJACK_PARLOR
        array_label SHORT_ENTRANCE, MAP_PROP::BLACKJACK_PARLOR
        short_entrance {109, 40}, BLACKJACK_INT, {50, 8}, UP

; ------------------------------------------------------------------------------

; 9: THREE_SCENARIOS
        array_label SHORT_ENTRANCE, MAP_PROP::THREE_SCENARIOS

; ------------------------------------------------------------------------------

; 10: BLACKJACK_EXT_CUTSCENES
        array_label SHORT_ENTRANCE, MAP_PROP::BLACKJACK_EXT_CUTSCENES

; ------------------------------------------------------------------------------

; 11: FALCON_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::FALCON_EXT
        short_entrance {24, 8}, FALCON_INT, {17, 44}, UP

; ------------------------------------------------------------------------------

; 12: FALCON_INT
        array_label SHORT_ENTRANCE, MAP_PROP::FALCON_INT
        short_entrance {17, 43}, FALCON_EXT, {23, 8}, LEFT
        short_entrance {23, 44}, FALCON_INT, {36, 37}, UP
        short_entrance {36, 38}, FALCON_INT, {23, 45}, DOWN
        short_entrance {8, 53}, FALCON_INT, {50, 27}, UP
        short_entrance {50, 26}, FALCON_INT, {8, 52}, UP

; ------------------------------------------------------------------------------

; 13: BLACKJACK_EXT_CRASHING
        array_label SHORT_ENTRANCE, MAP_PROP::BLACKJACK_EXT_CRASHING

; ------------------------------------------------------------------------------

; 14: CHOC_STABLE_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::CHOC_STABLE_EXT_WOB

; ------------------------------------------------------------------------------

; 15: CHOC_STABLE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::CHOC_STABLE_INT

; ------------------------------------------------------------------------------

; 16: CHOC_STABLE_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::CHOC_STABLE_EXT_WOR

; ------------------------------------------------------------------------------

; 17: FALCON_EXT_CUTSCENES
        array_label SHORT_ENTRANCE, MAP_PROP::FALCON_EXT_CUTSCENES

; ------------------------------------------------------------------------------

; 18: NARSHE_MOUNTAIN_INTRO
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_MOUNTAIN_INTRO

; ------------------------------------------------------------------------------

; 19: NARSHE_SOUTH_EXT_INTRO
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_SOUTH_EXT_INTRO

; ------------------------------------------------------------------------------

; 20: NARSHE_SOUTH_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_SOUTH_EXT_WOB
        short_entrance {41, 36}, NARSHE_INN, {8, 45}, UP, SHOW_TITLE
        short_entrance {52, 37}, NARSHE_OTHER_ROOMS, {79, 17}, UP
        short_entrance {32, 30}, NARSHE_WEAPON_SHOP, {25, 13}, UP, SHOW_TITLE
        short_entrance {29, 25}, NARSHE_RELIC_SHOP, {64, 13}, UP, SHOW_TITLE
        short_entrance {18, 22}, NARSHE_OTHER_ROOMS, {110, 25}, UP, SHOW_TITLE
        short_entrance {32, 16}, NARSHE_OTHER_ROOMS, {80, 35}, UP
        short_entrance {41, 22}, NARSHE_ITEM_SHOP, {44, 13}, UP, SHOW_TITLE
        short_entrance {43, 11}, NARSHE_ARMOR_SHOP, {6, 14}, UP, SHOW_TITLE
        short_entrance {46, 10}, NARSHE_ARMOR_SHOP, {11, 11}, UP, SHOW_TITLE
        short_entrance {49, 12}, NARSHE_OTHER_ROOMS, {55, 34}, UP
        short_entrance {53, 9}, NARSHE_OTHER_ROOMS, {67, 28}, DOWN
        short_entrance {15, 56}, NARSHE_WHELK_CAVE_INTRO, {7, 33}, UP
        short_entrance {22, 44}, NARSHE_WHELK_CAVE_INTRO, {20, 9}, LEFT
        short_entrance {10, 36}, NARSHE_CAVE_TO_CHECKPOINT_WOB, {87, 31}, UP
        short_entrance {26, 8}, NARSHE_SOUTH_CAVES_WOB, {78, 58}, LEFT
        short_entrance {33, 54}, NARSHE_BEGINNERS_HOUSE_MAIN, {108, 52}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 21: NARSHE_NORTH_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_NORTH_EXT_WOB
        short_entrance {37, 25}, NARSHE_WHELK_CAVE_INTRO, {19, 51}, RIGHT
        short_entrance {24, 10}, NARSHE_WHELK_CAVE_INTRO, {108, 12}, RIGHT
        short_entrance {31, 10}, NARSHE_WHELK_CAVE_INTRO, {116, 12}, LEFT

; ------------------------------------------------------------------------------

; 22: NARSHE_HILLS_MAZE_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_HILLS_MAZE_WOB

; ------------------------------------------------------------------------------

; 23: NARSHE_CLIFFS_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_CLIFFS_WOB

; ------------------------------------------------------------------------------

; 24: NARSHE_WEAPON_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_WEAPON_SHOP
        short_entrance {25, 14}, NARSHE_SOUTH_EXT_WOB, {32, 32}, DOWN
        short_entrance {31, 13}, NARSHE_WEAPON_SHOP, {46, 47}, DOWN
        short_entrance {46, 45}, NARSHE_WEAPON_SHOP, {31, 12}, UP

; ------------------------------------------------------------------------------

; 25: NARSHE_ARMOR_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_ARMOR_SHOP
        short_entrance {6, 15}, NARSHE_SOUTH_EXT_WOB, {43, 13}, DOWN
        short_entrance {11, 12}, NARSHE_SOUTH_EXT_WOB, {46, 12}, DOWN

; ------------------------------------------------------------------------------

; 26: NARSHE_ITEM_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_ITEM_SHOP
        short_entrance {44, 14}, NARSHE_SOUTH_EXT_WOB, {41, 24}, DOWN

; ------------------------------------------------------------------------------

; 27: NARSHE_RELIC_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_RELIC_SHOP
        short_entrance {64, 14}, NARSHE_SOUTH_EXT_WOB, {29, 27}, DOWN

; ------------------------------------------------------------------------------

; 28: NARSHE_INN
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_INN
        short_entrance {8, 46}, NARSHE_SOUTH_EXT_WOB, {41, 38}, DOWN

; ------------------------------------------------------------------------------

; 29: NARSHE_CAFE
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_CAFE

; ------------------------------------------------------------------------------

; 30: NARSHE_OTHER_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_OTHER_ROOMS
        short_entrance {55, 35}, NARSHE_SOUTH_EXT_WOB, {49, 14}, DOWN
        short_entrance {67, 26}, NARSHE_SOUTH_EXT_WOB, {53, 8}, UP
        short_entrance {110, 26}, NARSHE_SOUTH_EXT_WOB, {18, 24}, DOWN
        short_entrance {80, 36}, NARSHE_SOUTH_EXT_WOB, {32, 18}, DOWN
        short_entrance {79, 18}, NARSHE_SOUTH_EXT_WOB, {52, 39}, DOWN

; ------------------------------------------------------------------------------

; 31: NARSHE_CHOCOBO_STABLE
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 32: NARSHE_SOUTH_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_SOUTH_EXT_WOR
        short_entrance {41, 36}, NARSHE_INN, {8, 45}, UP, SHOW_TITLE
        short_entrance {52, 37}, NARSHE_OTHER_ROOMS, {79, 17}, UP
        short_entrance {32, 30}, NARSHE_WEAPON_SHOP, {25, 13}, UP, SHOW_TITLE
        short_entrance {29, 25}, NARSHE_RELIC_SHOP, {64, 13}, UP, SHOW_TITLE
        short_entrance {18, 22}, NARSHE_OTHER_ROOMS, {110, 25}, UP, SHOW_TITLE
        short_entrance {32, 16}, NARSHE_OTHER_ROOMS, {80, 35}, UP
        short_entrance {41, 22}, NARSHE_ITEM_SHOP, {44, 13}, UP, SHOW_TITLE
        short_entrance {43, 11}, NARSHE_ARMOR_SHOP, {6, 14}, UP, SHOW_TITLE
        short_entrance {46, 10}, NARSHE_ARMOR_SHOP, {11, 11}, UP, SHOW_TITLE
        short_entrance {49, 12}, NARSHE_OTHER_ROOMS, {55, 34}, UP
        short_entrance {53, 9}, NARSHE_OTHER_ROOMS, {67, 28}, DOWN
        short_entrance {15, 56}, NARSHE_NORTH_CAVES_WOR, {7, 33}, UP
        short_entrance {22, 44}, NARSHE_NORTH_CAVES_WOR, {20, 9}, LEFT
        short_entrance {10, 36}, NARSHE_SOUTH_CAVES_WOR, {87, 31}, UP
        short_entrance {26, 8}, NARSHE_SOUTH_CAVES_WOR, {78, 58}, LEFT
        short_entrance {33, 54}, NARSHE_BEGINNERS_HOUSE_MAIN, {108, 52}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 33: NARSHE_NORTH_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_NORTH_EXT_WOR
        short_entrance {37, 25}, NARSHE_NORTH_CAVES_WOR, {19, 51}, RIGHT
        short_entrance {24, 10}, NARSHE_NORTH_CAVES_WOR, {108, 12}, RIGHT
        short_entrance {31, 10}, NARSHE_NORTH_CAVES_WOR, {116, 12}, LEFT

; ------------------------------------------------------------------------------

; 34: NARSHE_HILLS_MAZE_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_HILLS_MAZE_WOR

; ------------------------------------------------------------------------------

; 35: NARSHE_CLIFFS_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_CLIFFS_WOR

; ------------------------------------------------------------------------------

; 36: NARSHE_NORTH_CAVES_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_NORTH_CAVES_WOR
        short_entrance {57, 11}, NARSHE_NORTH_CAVES_WOR, {112, 45}, LEFT
        short_entrance {57, 21}, NARSHE_NORTH_CAVES_WOR, {25, 58}, UP
        short_entrance {25, 59}, NARSHE_NORTH_CAVES_WOR, {57, 23}, DOWN
        short_entrance {18, 51}, NARSHE_NORTH_EXT_WOR, {36, 25}, LEFT
        short_entrance {107, 12}, NARSHE_NORTH_EXT_WOR, {23, 10}, LEFT
        short_entrance {117, 12}, NARSHE_NORTH_EXT_WOR, {32, 10}, RIGHT
        short_entrance {7, 34}, NARSHE_SOUTH_EXT_WOR, {15, 57}, DOWN
        short_entrance {21, 9}, NARSHE_SOUTH_EXT_WOR, {23, 44}, RIGHT
        short_entrance {113, 45}, NARSHE_NORTH_CAVES_WOR, {58, 11}, RIGHT
        short_entrance {108, 60}, NARSHE_NORTH_EXT_WOR, {31, 22}, DOWN
        short_entrance {73, 61}, NARSHE_NORTH_CAVES_WOR, {112, 30}, DOWN

; ------------------------------------------------------------------------------

; 37: NARSHE_3_PARTY_CAVE_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_3_PARTY_CAVE_WOR
        short_entrance {20, 35}, NARSHE_SOUTH_CAVES_WOR, {49, 10}, UP
        short_entrance {14, 7}, NARSHE_MOOGLE_CAVE_WOR, {121, 60}, UP

; ------------------------------------------------------------------------------

; 38: NARSHE_SOUTH_CAVES_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_SOUTH_CAVES_WOR
        short_entrance {37, 24}, NARSHE_SOUTH_CAVES_WOR, {111, 12}, DOWN
        short_entrance {49, 11}, NARSHE_3_PARTY_CAVE_WOR, {20, 37}, DOWN
        short_entrance {49, 21}, NARSHE_MOOGLE_CAVE_WOR, {105, 55}, DOWN
        short_entrance {79, 58}, NARSHE_SOUTH_EXT_WOR, {27, 8}, RIGHT
        short_entrance {111, 10}, NARSHE_SOUTH_CAVES_WOR, {37, 23}, UP
        short_entrance {111, 29}, NARSHE_SOUTH_CAVES_WOR, {79, 11}, DOWN
        short_entrance {79, 9}, NARSHE_SOUTH_CAVES_WOR, {111, 28}, UP
        short_entrance {87, 32}, NARSHE_SOUTH_EXT_WOR, {11, 36}, RIGHT

; ------------------------------------------------------------------------------

; 39: NARSHE_NORTH_EXT_INTRO
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_NORTH_EXT_INTRO

; ------------------------------------------------------------------------------

; 40: NARSHE_CAVES_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_CAVES_UNUSED

; ------------------------------------------------------------------------------

; 41: NARSHE_WHELK_CAVE_INTRO
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_WHELK_CAVE_INTRO
        short_entrance {57, 11}, NARSHE_TRITOCHS_CAVE_WOB, {112, 45}, LEFT
        short_entrance {57, 21}, NARSHE_WHELK_CAVE_INTRO, {25, 58}, UP
        short_entrance {25, 59}, NARSHE_WHELK_CAVE_INTRO, {57, 23}, DOWN
        short_entrance {18, 51}, NARSHE_NORTH_EXT_WOB, {36, 25}, LEFT
        short_entrance {107, 12}, NARSHE_NORTH_EXT_WOB, {23, 10}, LEFT
        short_entrance {117, 12}, NARSHE_NORTH_EXT_WOB, {32, 10}, RIGHT
        short_entrance {7, 34}, NARSHE_SOUTH_EXT_WOB, {15, 57}, DOWN
        short_entrance {21, 9}, NARSHE_SOUTH_EXT_WOB, {23, 44}, RIGHT

; ------------------------------------------------------------------------------

; 42: NARSHE_TRITOCHS_CAVE_INTRO
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_TRITOCHS_CAVE_INTRO
        short_entrance {86, 29}, NARSHE_WHELK_CAVE_INTRO, {42, 6}, DOWN

; ------------------------------------------------------------------------------

; 43: NARSHE_TRITOCHS_CAVE_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_TRITOCHS_CAVE_WOB
        short_entrance {113, 45}, NARSHE_WHELK_CAVE_INTRO, {58, 11}, RIGHT
        short_entrance {108, 60}, NARSHE_NORTH_EXT_WOB, {31, 22}, DOWN
        short_entrance {73, 61}, NARSHE_TRITOCHS_CAVE_WOB, {112, 30}, DOWN

; ------------------------------------------------------------------------------

; 44: NARSHE_MOOGLE_CAVE_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_MOOGLE_CAVE_WOR
        short_entrance {121, 61}, NARSHE_3_PARTY_CAVE_WOR, {14, 8}, DOWN
        short_entrance {106, 55}, NARSHE_SOUTH_CAVES_WOR, {49, 22}, DOWN

; ------------------------------------------------------------------------------

; 45: MAP_45
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_45

; ------------------------------------------------------------------------------

; 46: MAP_46
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_46

; ------------------------------------------------------------------------------

; 47: SOUTH_FIGARO_EXT_SNEAKING_OUT
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_EXT_SNEAKING_OUT

; ------------------------------------------------------------------------------

; 48: NARSHE_CAVE_TO_CHECKPOINT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_CAVE_TO_CHECKPOINT_WOB
        short_entrance {87, 32}, NARSHE_SOUTH_EXT_WOB, {11, 36}, RIGHT
        short_entrance {79, 9}, NARSHE_CHECKPOINT_CAVE_WOB, {111, 28}, UP

; ------------------------------------------------------------------------------

; 49: NARSHE_CHECKPOINT_CAVE_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_CHECKPOINT_CAVE_WOB
        short_entrance {111, 29}, NARSHE_CAVE_TO_CHECKPOINT_WOB, {79, 11}, DOWN
        short_entrance {111, 10}, NARSHE_SOUTH_CAVES_WOB, {37, 23}, UP

; ------------------------------------------------------------------------------

; 50: NARSHE_SOUTH_CAVES_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_SOUTH_CAVES_WOB
        short_entrance {37, 24}, NARSHE_CHECKPOINT_CAVE_WOB, {111, 12}, DOWN
        short_entrance {49, 11}, NARSHE_3_PARTY_CAVE_WOB, {20, 37}, DOWN
        short_entrance {49, 21}, NARSHE_MOOGLE_CAVE_WOB, {105, 55}, DOWN
        short_entrance {79, 58}, NARSHE_SOUTH_EXT_WOB, {27, 8}, RIGHT

; ------------------------------------------------------------------------------

; 51: NARSHE_3_PARTY_CAVE_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_3_PARTY_CAVE_WOB
        short_entrance {20, 35}, NARSHE_SOUTH_CAVES_WOB, {49, 10}, UP
        short_entrance {14, 7}, NARSHE_MOOGLE_CAVE_WOB, {121, 60}, UP

; ------------------------------------------------------------------------------

; 52: NARSHE_MOOGLE_CAVE_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_MOOGLE_CAVE_WOB
        short_entrance {121, 61}, NARSHE_3_PARTY_CAVE_WOB, {14, 8}, DOWN
        short_entrance {106, 55}, NARSHE_SOUTH_CAVES_WOB, {49, 22}, DOWN

; ------------------------------------------------------------------------------

; 53: CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL
        short_entrance {44, 54}, CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE, {48, 11}, RIGHT
        short_entrance {21, 56}, FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON, {35, 37}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 54: FIGARO_CASTLE_SUBMERGING
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_SUBMERGING

; ------------------------------------------------------------------------------

; 55: FIGARO_CASTLE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_EXT
        short_entrance {28, 38}, FIGARO_CASTLE_OTHER_ROOMS, {12, 49}, UP
        short_entrance {28, 32}, FIGARO_CASTLE_OTHER_ROOMS, {12, 43}, DOWN
        short_entrance {28, 13}, FIGARO_CASTLE_OTHER_ROOMS, {27, 28}, UP
        short_entrance {28, 7}, FIGARO_CASTLE_OTHER_ROOMS, {123, 9}, DOWN
        short_entrance {23, 24}, FIGARO_CASTLE_OTHER_ROOMS, {47, 60}, UP
        short_entrance {12, 26}, FIGARO_CASTLE_WEST_TOWER, {67, 27}, UP
        short_entrance {12, 19}, FIGARO_CASTLE_WEST_TOWER, {64, 14}, LEFT
        short_entrance {33, 24}, FIGARO_CASTLE_LIBRARY, {103, 29}, UP
        short_entrance {44, 26}, FIGARO_CASTLE_OTHER_ROOMS, {79, 52}, UP
        short_entrance {44, 19}, FIGARO_CASTLE_OTHER_ROOMS, {84, 43}, LEFT
        short_entrance {23, 31}, FIGARO_CASTLE_OTHER_ROOMS, {66, 49}, UP
        short_entrance {33, 31}, FIGARO_CASTLE_OTHER_ROOMS, {80, 17}, UP

; ------------------------------------------------------------------------------

; 56: FIGARO_CASTLE_DESERT
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_DESERT

; ------------------------------------------------------------------------------

; 57: FIGARO_CASTLE_WEST_TOWER
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_WEST_TOWER
        short_entrance {65, 13}, FIGARO_CASTLE_EXT, {13, 19}, RIGHT
        short_entrance {67, 28}, FIGARO_CASTLE_EXT, {12, 28}, DOWN

; ------------------------------------------------------------------------------

; 58: FIGARO_CASTLE_THRONE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_THRONE_ROOM

; ------------------------------------------------------------------------------

; 59: FIGARO_CASTLE_OTHER_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_OTHER_ROOMS
        short_entrance {12, 41}, FIGARO_CASTLE_EXT, {28, 31}, UP
        short_entrance {12, 50}, FIGARO_CASTLE_EXT, {28, 40}, DOWN
        short_entrance {9, 49}, FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON, {10, 33}, LEFT, SHOW_TITLE
        short_entrance {15, 49}, FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON, {28, 32}, RIGHT, SHOW_TITLE
        short_entrance {27, 29}, FIGARO_CASTLE_EXT, {28, 15}, DOWN
        short_entrance {27, 13}, FIGARO_CASTLE_THRONE_ROOM, {102, 55}, UP
        short_entrance {23, 9}, FIGARO_CASTLE_OTHER_ROOMS, {120, 14}, UP
        short_entrance {31, 9}, FIGARO_CASTLE_OTHER_ROOMS, {126, 14}, UP
        short_entrance {22, 21}, FIGARO_CASTLE_OTHER_ROOMS, {10, 18}, UP
        short_entrance {32, 21}, FIGARO_CASTLE_OTHER_ROOMS, {44, 18}, UP
        short_entrance {120, 15}, FIGARO_CASTLE_OTHER_ROOMS, {23, 10}, DOWN
        short_entrance {126, 15}, FIGARO_CASTLE_OTHER_ROOMS, {31, 10}, DOWN
        short_entrance {123, 8}, FIGARO_CASTLE_EXT, {29, 7}, RIGHT
        short_entrance {85, 42}, FIGARO_CASTLE_EXT, {45, 19}, RIGHT
        short_entrance {79, 53}, FIGARO_CASTLE_EXT, {44, 28}, DOWN
        short_entrance {50, 60}, FIGARO_CASTLE_OTHER_ROOMS, {65, 43}, RIGHT
        short_entrance {47, 61}, FIGARO_CASTLE_EXT, {23, 26}, DOWN
        short_entrance {10, 19}, FIGARO_CASTLE_OTHER_ROOMS, {22, 23}, DOWN
        short_entrance {44, 19}, FIGARO_CASTLE_OTHER_ROOMS, {32, 23}, DOWN
        short_entrance {64, 42}, FIGARO_CASTLE_OTHER_ROOMS, {49, 59}, LEFT
        short_entrance {66, 50}, FIGARO_CASTLE_EXT, {23, 33}, DOWN
        short_entrance {82, 10}, FIGARO_CASTLE_LIBRARY, {97, 25}, RIGHT
        short_entrance {80, 18}, FIGARO_CASTLE_EXT, {33, 33}, DOWN

; ------------------------------------------------------------------------------

; 60: FIGARO_CASTLE_LIBRARY
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_LIBRARY
        short_entrance {96, 26}, FIGARO_CASTLE_OTHER_ROOMS, {81, 11}, LEFT
        short_entrance {103, 30}, FIGARO_CASTLE_EXT, {33, 26}, DOWN

; ------------------------------------------------------------------------------

; 61: FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON
        short_entrance {11, 32}, FIGARO_CASTLE_OTHER_ROOMS, {10, 48}, RIGHT
        short_entrance {27, 31}, FIGARO_CASTLE_OTHER_ROOMS, {14, 48}, LEFT
        short_entrance {2, 37}, FIGARO_CASTLE_UPPER_BASEMENT, {12, 13}, LEFT, SHOW_TITLE

; ------------------------------------------------------------------------------

; 62: FIGARO_CASTLE_UPPER_BASEMENT
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_UPPER_BASEMENT
        short_entrance {13, 12}, FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON, {3, 36}, RIGHT, SHOW_TITLE
        short_entrance {14, 8}, FIGARO_CASTLE_LOWER_BASEMENT, {54, 6}, RIGHT, SHOW_TITLE
        short_entrance {2, 13}, FIGARO_CASTLE_LOWER_BASEMENT, {46, 9}, LEFT, SHOW_TITLE
        short_entrance {4, 6}, FIGARO_CASTLE_BASEMENT_TREASURE_ROOM, {3, 55}, UP
        short_entrance {8, 18}, FIGARO_CASTLE_LOWER_BASEMENT, {84, 5}, DOWN
        short_entrance {8, 6}, FIGARO_CASTLE_ENGINE_ROOM, {29, 20}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 63: FIGARO_CASTLE_LOWER_BASEMENT
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_LOWER_BASEMENT
        short_entrance {53, 5}, FIGARO_CASTLE_UPPER_BASEMENT, {13, 7}, LEFT, SHOW_TITLE
        short_entrance {47, 8}, FIGARO_CASTLE_UPPER_BASEMENT, {3, 12}, RIGHT, SHOW_TITLE
        short_entrance {56, 15}, FIGARO_CASTLE_LOWER_BASEMENT, {87, 7}, DOWN
        short_entrance {44, 15}, FIGARO_CASTLE_LOWER_BASEMENT, {81, 7}, DOWN
        short_entrance {87, 5}, FIGARO_CASTLE_LOWER_BASEMENT, {56, 14}, UP
        short_entrance {81, 5}, FIGARO_CASTLE_LOWER_BASEMENT, {44, 14}, UP
        short_entrance {84, 3}, FIGARO_CASTLE_UPPER_BASEMENT, {8, 17}, UP

; ------------------------------------------------------------------------------

; 64: FIGARO_CASTLE_ENGINE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_ENGINE_ROOM
        short_entrance {29, 21}, FIGARO_CASTLE_UPPER_BASEMENT, {8, 8}, DOWN
        short_entrance {29, 5}, FIGARO_CASTLE_TREASURY, {68, 16}, UP

; ------------------------------------------------------------------------------

; 65: FIGARO_CASTLE_TREASURY
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_TREASURY
        short_entrance {68, 17}, FIGARO_CASTLE_ENGINE_ROOM, {29, 7}, DOWN

; ------------------------------------------------------------------------------

; 66: FIGARO_CASTLE_BASEMENT_TREASURE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_BASEMENT_TREASURE_ROOM
        short_entrance {3, 56}, FIGARO_CASTLE_UPPER_BASEMENT, {4, 8}, DOWN

; ------------------------------------------------------------------------------

; 67: FIGARO_CASTLE_NIGHT
        array_label SHORT_ENTRANCE, MAP_PROP::FIGARO_CASTLE_NIGHT

; ------------------------------------------------------------------------------

; 68: CAVE_TO_SOUTH_FIGARO_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOR
        short_entrance {55, 57}, CAVE_TO_SOUTH_FIGARO_WOR, {14, 34}, DOWN
        short_entrance {61, 57}, CAVE_TO_SOUTH_FIGARO_WOR, {17, 21}, DOWN
        short_entrance {10, 2}, CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR, {55, 31}, UP
        short_entrance {4, 4}, CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR, {41, 13}, UP
        short_entrance {17, 20}, CAVE_TO_SOUTH_FIGARO_WOR, {61, 56}, UP
        short_entrance {14, 33}, CAVE_TO_SOUTH_FIGARO_WOR, {55, 56}, UP
        short_entrance {16, 43}, WORLD_OF_RUIN, {106, 99}, DOWN

; ------------------------------------------------------------------------------

; 69: CAVE_TO_SOUTH_FIGARO_WOB_2
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOB_2
        short_entrance {55, 57}, CAVE_TO_SOUTH_FIGARO_WOB_2, {14, 34}, DOWN
        short_entrance {61, 57}, CAVE_TO_SOUTH_FIGARO_WOB_2, {17, 21}, DOWN
        short_entrance {10, 2}, CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2, {55, 31}, UP
        short_entrance {4, 4}, CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2, {41, 13}, UP
        short_entrance {17, 20}, CAVE_TO_SOUTH_FIGARO_WOB_2, {61, 56}, UP
        short_entrance {14, 33}, CAVE_TO_SOUTH_FIGARO_WOB_2, {55, 56}, UP
        short_entrance {16, 43}, WORLD_OF_BALANCE, {75, 103}, DOWN

; ------------------------------------------------------------------------------

; 70: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2
        short_entrance {41, 14}, CAVE_TO_SOUTH_FIGARO_WOB_2, {4, 5}, DOWN
        short_entrance {55, 32}, CAVE_TO_SOUTH_FIGARO_WOB_2, {10, 3}, DOWN
        short_entrance {47, 40}, CAVE_TO_SOUTH_FIGARO_OUTSIDE, {11, 49}, DOWN

; ------------------------------------------------------------------------------

; 71: CAVE_TO_SOUTH_FIGARO_OUTSIDE
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_OUTSIDE

; ------------------------------------------------------------------------------

; 72: CAVE_TO_SOUTH_FIGARO_WOB_1
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOB_1
        short_entrance {55, 57}, CAVE_TO_SOUTH_FIGARO_WOB_1, {14, 34}, DOWN
        short_entrance {61, 57}, CAVE_TO_SOUTH_FIGARO_WOB_1, {17, 21}, DOWN
        short_entrance {10, 2}, CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1, {55, 31}, UP
        short_entrance {4, 4}, CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1, {41, 13}, UP
        short_entrance {17, 20}, CAVE_TO_SOUTH_FIGARO_WOB_1, {61, 56}, UP
        short_entrance {14, 33}, CAVE_TO_SOUTH_FIGARO_WOB_1, {55, 56}, UP
        short_entrance {16, 43}, WORLD_OF_BALANCE, {75, 103}, DOWN

; ------------------------------------------------------------------------------

; 73: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1
        short_entrance {41, 14}, CAVE_TO_SOUTH_FIGARO_WOB_1, {4, 5}, DOWN
        short_entrance {55, 32}, CAVE_TO_SOUTH_FIGARO_WOB_1, {10, 3}, DOWN
        short_entrance {47, 40}, CAVE_TO_SOUTH_FIGARO_OUTSIDE, {11, 49}, DOWN

; ------------------------------------------------------------------------------

; 74: SOUTH_FIGARO_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_EXT_WOR
        short_entrance {15, 18}, SOUTH_FIGARO_RICH_MANS_HOUSE, {4, 16}, UP
        short_entrance {23, 15}, SOUTH_FIGARO_RICH_MANS_HOUSE, {16, 15}, UP
        short_entrance {22, 14}, SOUTH_FIGARO_OTHER_ROOMS, {8, 27}, DOWN
        short_entrance {48, 37}, SOUTH_FIGARO_OTHER_ROOMS, {52, 29}, DOWN
        short_entrance {34, 35}, SOUTH_FIGARO_OTHER_ROOMS, {4, 6}, DOWN
        short_entrance {37, 40}, SOUTH_FIGARO_OTHER_ROOMS, {36, 22}, UP
        short_entrance {15, 37}, SOUTH_FIGARO_INN_RELIC_SHOP, {52, 14}, UP
        short_entrance {22, 42}, SOUTH_FIGARO_CAFE, {26, 52}, UP, SHOW_TITLE
        short_entrance {29, 17}, SOUTH_FIGARO_ARSENAL, {103, 16}, UP, SHOW_TITLE
        short_entrance {35, 17}, SOUTH_FIGARO_ARSENAL, {114, 16}, UP, SHOW_TITLE
        short_entrance {44, 30}, SOUTH_FIGARO_ITEM_SHOP, {104, 57}, UP, SHOW_TITLE
        short_entrance {46, 39}, SOUTH_FIGARO_OTHER_ROOMS, {49, 54}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 75: SOUTH_FIGARO_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_EXT_WOB
        short_entrance {15, 18}, SOUTH_FIGARO_RICH_MANS_HOUSE, {4, 16}, UP
        short_entrance {23, 15}, SOUTH_FIGARO_RICH_MANS_HOUSE, {16, 15}, UP
        short_entrance {22, 14}, SOUTH_FIGARO_OTHER_ROOMS, {8, 27}, DOWN
        short_entrance {48, 37}, SOUTH_FIGARO_OTHER_ROOMS, {52, 29}, DOWN
        short_entrance {34, 35}, SOUTH_FIGARO_OTHER_ROOMS, {4, 6}, DOWN
        short_entrance {37, 40}, SOUTH_FIGARO_OTHER_ROOMS, {36, 22}, UP
        short_entrance {15, 37}, SOUTH_FIGARO_INN_RELIC_SHOP, {52, 14}, UP
        short_entrance {22, 42}, SOUTH_FIGARO_CAFE, {26, 52}, UP, SHOW_TITLE
        short_entrance {29, 17}, SOUTH_FIGARO_ARSENAL, {103, 16}, UP, SHOW_TITLE
        short_entrance {35, 17}, SOUTH_FIGARO_ARSENAL, {114, 16}, UP, SHOW_TITLE
        short_entrance {44, 30}, SOUTH_FIGARO_ITEM_SHOP, {104, 57}, UP, SHOW_TITLE
        short_entrance {46, 39}, SOUTH_FIGARO_OTHER_ROOMS, {49, 54}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 76: SOUTH_FIGARO_INN_RELIC_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_INN_RELIC_SHOP
        short_entrance {52, 15}, SOUTH_FIGARO_EXT_WOB, {15, 39}, DOWN
        short_entrance {48, 3}, SOUTH_FIGARO_INN_RELIC_SHOP, {69, 10}, LEFT
        short_entrance {70, 11}, SOUTH_FIGARO_INN_RELIC_SHOP, {49, 4}, RIGHT
        short_entrance {87, 21}, SOUTH_FIGARO_CAFE, {28, 38}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 77: SOUTH_FIGARO_ARSENAL
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_ARSENAL
        short_entrance {103, 17}, SOUTH_FIGARO_EXT_WOB, {29, 19}, DOWN
        short_entrance {114, 17}, SOUTH_FIGARO_EXT_WOB, {35, 19}, DOWN

; ------------------------------------------------------------------------------

; 78: SOUTH_FIGARO_CAFE
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_CAFE
        short_entrance {28, 36}, SOUTH_FIGARO_INN_RELIC_SHOP, {87, 20}, UP, SHOW_TITLE
        short_entrance {33, 46}, SOUTH_FIGARO_CAFE, {74, 43}, LEFT
        short_entrance {75, 42}, SOUTH_FIGARO_CAFE, {34, 45}, RIGHT
        short_entrance {26, 53}, SOUTH_FIGARO_EXT_WOB, {22, 44}, DOWN

; ------------------------------------------------------------------------------

; 79: SOUTH_FIGARO_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_UNUSED

; ------------------------------------------------------------------------------

; 80: SOUTH_FIGARO_CHOCOBO_STABLE
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 81: SOUTH_FIGARO_RICH_MANS_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_RICH_MANS_HOUSE
        short_entrance {4, 17}, SOUTH_FIGARO_EXT_WOB, {15, 20}, DOWN
        short_entrance {16, 16}, SOUTH_FIGARO_EXT_WOB, {23, 17}, DOWN
        short_entrance {3, 5}, SOUTH_FIGARO_RICH_MANS_HOUSE, {5, 54}, LEFT
        short_entrance {6, 55}, SOUTH_FIGARO_RICH_MANS_HOUSE, {4, 6}, RIGHT
        short_entrance {13, 51}, SOUTH_FIGARO_RICH_MANS_HOUSE, {39, 17}, UP
        short_entrance {39, 18}, SOUTH_FIGARO_RICH_MANS_HOUSE, {13, 53}, DOWN
        short_entrance {52, 15}, SOUTH_FIGARO_RICH_MANS_HOUSE, {19, 53}, DOWN
        short_entrance {19, 51}, SOUTH_FIGARO_RICH_MANS_HOUSE, {52, 14}, UP
        short_entrance {27, 10}, SOUTH_FIGARO_BASEMENT, {7, 5}, LEFT

; ------------------------------------------------------------------------------

; 82: SOUTH_FIGARO_INT_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_INT_UNUSED

; ------------------------------------------------------------------------------

; 83: SOUTH_FIGARO_BASEMENT
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_BASEMENT
        short_entrance {8, 4}, SOUTH_FIGARO_RICH_MANS_HOUSE, {28, 9}, RIGHT, SHOW_TITLE
        short_entrance {8, 12}, SOUTH_FIGARO_BASEMENT, {18, 5}, RIGHT, SHOW_TITLE
        short_entrance {17, 4}, SOUTH_FIGARO_BASEMENT, {7, 11}, LEFT, SHOW_TITLE
        short_entrance {35, 12}, SOUTH_FIGARO_BASEMENT, {57, 12}, UP
        short_entrance {57, 13}, SOUTH_FIGARO_BASEMENT, {35, 14}, DOWN
        short_entrance {45, 12}, SOUTH_FIGARO_CLOCK_ROOM, {8, 57}, UP
        short_entrance {40, 12}, SOUTH_FIGARO_BASEMENT_SAVE_POINT, {11, 36}, UP
        short_entrance {32, 18}, SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS, {106, 54}, RIGHT, SHOW_TITLE

; ------------------------------------------------------------------------------

; 84: SOUTH_FIGARO_CLOCK_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_CLOCK_ROOM
        short_entrance {15, 51}, SOUTH_FIGARO_ESCAPE_TUNNEL, {20, 33}, UP
        short_entrance {8, 58}, SOUTH_FIGARO_BASEMENT, {45, 14}, DOWN
        short_entrance {57, 54}, SOUTH_FIGARO_OTHER_ROOMS, {58, 56}, RIGHT

; ------------------------------------------------------------------------------

; 85: SOUTH_FIGARO_ITEM_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_ITEM_SHOP
        short_entrance {104, 58}, SOUTH_FIGARO_EXT_WOB, {44, 32}, DOWN

; ------------------------------------------------------------------------------

; 86: SOUTH_FIGARO_OTHER_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_OTHER_ROOMS
        short_entrance {8, 25}, SOUTH_FIGARO_EXT_WOB, {22, 13}, UP
        short_entrance {32, 11}, SOUTH_FIGARO_OTHER_ROOMS, {9, 8}, LEFT
        short_entrance {10, 7}, SOUTH_FIGARO_OTHER_ROOMS, {33, 10}, RIGHT
        short_entrance {48, 32}, SOUTH_FIGARO_ESCAPE_TUNNEL, {56, 49}, LEFT
        short_entrance {52, 27}, SOUTH_FIGARO_EXT_WOB, {48, 36}, UP
        short_entrance {4, 4}, SOUTH_FIGARO_EXT_WOB, {34, 34}, UP
        short_entrance {36, 23}, SOUTH_FIGARO_EXT_WOB, {37, 42}, DOWN
        short_entrance {49, 55}, SOUTH_FIGARO_EXT_WOB, {46, 41}, DOWN
        short_entrance {7, 49}, SOUTH_FIGARO_OTHER_ROOMS, {4, 14}, UP
        short_entrance {57, 57}, SOUTH_FIGARO_CLOCK_ROOM, {56, 55}, LEFT
        short_entrance {4, 15}, SOUTH_FIGARO_OTHER_ROOMS, {7, 51}, DOWN

; ------------------------------------------------------------------------------

; 87: SOUTH_FIGARO_ESCAPE_TUNNEL
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_ESCAPE_TUNNEL
        short_entrance {33, 51}, SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS, {96, 42}, LEFT, SHOW_TITLE
        short_entrance {57, 48}, SOUTH_FIGARO_OTHER_ROOMS, {49, 31}, RIGHT
        short_entrance {20, 34}, SOUTH_FIGARO_CLOCK_ROOM, {15, 54}, DOWN

; ------------------------------------------------------------------------------

; 88: SOUTH_FIGARO_BASEMENT_SAVE_POINT
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_BASEMENT_SAVE_POINT
        short_entrance {11, 37}, SOUTH_FIGARO_BASEMENT, {40, 14}, DOWN

; ------------------------------------------------------------------------------

; 89: SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS
        short_entrance {97, 41}, SOUTH_FIGARO_ESCAPE_TUNNEL, {34, 50}, RIGHT, SHOW_TITLE
        short_entrance {105, 53}, SOUTH_FIGARO_BASEMENT, {31, 17}, LEFT, SHOW_TITLE

; ------------------------------------------------------------------------------

; 90: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR
        short_entrance {41, 14}, CAVE_TO_SOUTH_FIGARO_WOR, {4, 5}, DOWN
        short_entrance {55, 32}, CAVE_TO_SOUTH_FIGARO_WOR, {10, 3}, DOWN
        short_entrance {47, 24}, CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE, {68, 12}, UP

; ------------------------------------------------------------------------------

; 91: SOUTH_FIGARO_DOCKS
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_DOCKS

; ------------------------------------------------------------------------------

; 92: CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE
        short_entrance {47, 11}, CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL, {43, 54}, LEFT
        short_entrance {68, 12}, CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR, {47, 25}, DOWN

; ------------------------------------------------------------------------------

; 93: SABINS_HOUSE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::SABINS_HOUSE_EXT
        short_entrance {7, 1}, PARENT_MAP, {90, 98}, UP
        short_entrance {7, 9}, SABINS_HOUSE_INT, {80, 36}, UP

; ------------------------------------------------------------------------------

; 94: SABINS_HOUSE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::SABINS_HOUSE_INT
        short_entrance {80, 37}, SABINS_HOUSE_EXT, {7, 10}, DOWN

; ------------------------------------------------------------------------------

; 95: MT_KOLTS_ENTRANCE
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_ENTRANCE
        short_entrance {11, 26}, MT_KOLTS_INT, {8, 13}, RIGHT

; ------------------------------------------------------------------------------

; 96: MT_KOLTS_LOWER_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_LOWER_EXT
        short_entrance {15, 21}, MT_KOLTS_INT, {19, 16}, UP
        short_entrance {16, 21}, MT_KOLTS_INT, {19, 16}, UP
        short_entrance {22, 21}, MT_KOLTS_INT, {44, 24}, RIGHT
        short_entrance {29, 25}, MT_KOLTS_INT, {51, 33}, RIGHT
        short_entrance {15, 12}, MT_KOLTS_INT, {35, 7}, RIGHT
        short_entrance {25, 15}, MT_KOLTS_INT, {9, 36}, UP

; ------------------------------------------------------------------------------

; 97: MT_KOLTS_UPPER_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_UPPER_EXT
        short_entrance {33, 24}, MT_KOLTS_INT, {58, 46}, DOWN
        short_entrance {55, 10}, MT_KOLTS_SAVE_POINT, {54, 9}, RIGHT

; ------------------------------------------------------------------------------

; 98: MT_KOLTS_VARGAS_AREA
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_VARGAS_AREA
        short_entrance {10, 10}, MT_KOLTS_SAVE_POINT, {59, 9}, LEFT
        short_entrance {23, 32}, MT_KOLTS_INT, {8, 48}, RIGHT

; ------------------------------------------------------------------------------

; 99: MT_KOLTS_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_UNUSED

; ------------------------------------------------------------------------------

; 100: MT_KOLTS_INT
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_INT
        short_entrance {7, 13}, MT_KOLTS_ENTRANCE, {10, 26}, LEFT
        short_entrance {19, 17}, MT_KOLTS_LOWER_EXT, {16, 22}, DOWN
        short_entrance {43, 24}, MT_KOLTS_LOWER_EXT, {21, 21}, LEFT
        short_entrance {50, 33}, MT_KOLTS_LOWER_EXT, {28, 25}, LEFT
        short_entrance {34, 7}, MT_KOLTS_LOWER_EXT, {14, 12}, LEFT
        short_entrance {7, 29}, MT_KOLTS_BACK_SIDE_EXT, {43, 51}, RIGHT
        short_entrance {9, 37}, MT_KOLTS_LOWER_EXT, {25, 16}, DOWN
        short_entrance {30, 52}, MT_KOLTS_BACK_SIDE_EXT, {34, 50}, LEFT
        short_entrance {58, 45}, MT_KOLTS_UPPER_EXT, {34, 24}, RIGHT
        short_entrance {7, 48}, MT_KOLTS_VARGAS_AREA, {22, 32}, LEFT
        short_entrance {17, 59}, MT_KOLTS_EXIT, {10, 49}, DOWN
        short_entrance {56, 7}, MT_KOLTS_INT, {30, 36}, LEFT
        short_entrance {31, 36}, MT_KOLTS_INT, {57, 7}, RIGHT

; ------------------------------------------------------------------------------

; 101: MT_KOLTS_EXIT
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_EXIT

; ------------------------------------------------------------------------------

; 102: MT_KOLTS_BACK_SIDE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_BACK_SIDE_EXT
        short_entrance {42, 50}, MT_KOLTS_INT, {6, 29}, LEFT
        short_entrance {43, 50}, MT_KOLTS_INT, {6, 29}, LEFT
        short_entrance {35, 50}, MT_KOLTS_INT, {30, 53}, DOWN

; ------------------------------------------------------------------------------

; 103: MT_KOLTS_SAVE_POINT
        array_label SHORT_ENTRANCE, MAP_PROP::MT_KOLTS_SAVE_POINT
        short_entrance {60, 9}, MT_KOLTS_VARGAS_AREA, {11, 10}, RIGHT
        short_entrance {53, 9}, MT_KOLTS_UPPER_EXT, {54, 10}, LEFT

; ------------------------------------------------------------------------------

; 104: NARSHE_BEGINNERS_HOUSE_MAIN
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_BEGINNERS_HOUSE_MAIN
        short_entrance {108, 53}, NARSHE_SOUTH_EXT_WOB, {33, 56}, DOWN
        short_entrance {93, 45}, NARSHE_BEGINNERS_HOUSE_LEFT, {57, 35}, UP, SHOW_TITLE
        short_entrance {99, 45}, NARSHE_BEGINNERS_HOUSE_MIDDLE, {57, 35}, UP, SHOW_TITLE
        short_entrance {108, 45}, NARSHE_BEGINNERS_HOUSE_RIGHT, {57, 35}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 105: NARSHE_BEGINNERS_HOUSE_LEFT
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_BEGINNERS_HOUSE_LEFT
        short_entrance {57, 36}, NARSHE_BEGINNERS_HOUSE_MAIN, {93, 47}, DOWN

; ------------------------------------------------------------------------------

; 106: NARSHE_BEGINNERS_HOUSE_MIDDLE
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_BEGINNERS_HOUSE_MIDDLE
        short_entrance {57, 36}, NARSHE_BEGINNERS_HOUSE_MAIN, {99, 47}, DOWN

; ------------------------------------------------------------------------------

; 107: NARSHE_BEGINNERS_HOUSE_RIGHT
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_BEGINNERS_HOUSE_RIGHT
        short_entrance {57, 36}, NARSHE_BEGINNERS_HOUSE_MAIN, {108, 47}, DOWN

; ------------------------------------------------------------------------------

; 108: RETURNERS_HIDEOUT_ENTRANCE
        array_label SHORT_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_ENTRANCE

; ------------------------------------------------------------------------------

; 109: RETURNERS_HIDEOUT_MAIN_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_MAIN_ROOM
        short_entrance {9, 30}, RETURNERS_HIDEOUT_ENTRANCE, {10, 49}, DOWN
        short_entrance {11, 8}, RETURNERS_HIDEOUT_OTHER_ROOMS, {44, 27}, UP
        short_entrance {14, 17}, RETURNERS_HIDEOUT_OTHER_ROOMS, {22, 53}, UP
        short_entrance {25, 15}, RETURNERS_HIDEOUT_OTHER_ROOMS, {42, 44}, UP
        short_entrance {22, 34}, RETURNERS_HIDEOUT_INN, {42, 50}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 110: RETURNERS_HIDEOUT_OTHER_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_OTHER_ROOMS
        short_entrance {44, 28}, RETURNERS_HIDEOUT_MAIN_ROOM, {11, 10}, DOWN
        short_entrance {42, 45}, RETURNERS_HIDEOUT_MAIN_ROOM, {25, 16}, DOWN
        short_entrance {50, 54}, RETURNERS_HIDEOUT_TUNNEL_TO_RIVER, {7, 43}, DOWN
        short_entrance {22, 54}, RETURNERS_HIDEOUT_MAIN_ROOM, {14, 18}, DOWN

; ------------------------------------------------------------------------------

; 111: RETURNERS_HIDEOUT_INN
        array_label SHORT_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_INN
        short_entrance {42, 48}, RETURNERS_HIDEOUT_MAIN_ROOM, {22, 33}, UP

; ------------------------------------------------------------------------------

; 112: RETURNERS_HIDEOUT_TUNNEL_TO_RIVER
        array_label SHORT_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_TUNNEL_TO_RIVER
        short_entrance {7, 42}, RETURNERS_HIDEOUT_OTHER_ROOMS, {50, 52}, UP
        short_entrance {8, 60}, LETE_RIVER_EXT, {30, 50}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 113: LETE_RIVER_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::LETE_RIVER_EXT

; ------------------------------------------------------------------------------

; 114: LETE_RIVER_INT
        array_label SHORT_ENTRANCE, MAP_PROP::LETE_RIVER_INT

; ------------------------------------------------------------------------------

; 115: CRAZY_OLD_MANS_HOUSE_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::CRAZY_OLD_MANS_HOUSE_EXT_WOB
        short_entrance {7, 6}, CRAZY_OLD_MANS_HOUSE_INT, {116, 14}, UP

; ------------------------------------------------------------------------------

; 116: CRAZY_OLD_MANS_HOUSE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::CRAZY_OLD_MANS_HOUSE_INT
        short_entrance {116, 15}, CRAZY_OLD_MANS_HOUSE_EXT_WOB, {7, 7}, DOWN

; ------------------------------------------------------------------------------

; 117: IMPERIAL_CAMP_ON_FOOT
        array_label SHORT_ENTRANCE, MAP_PROP::IMPERIAL_CAMP_ON_FOOT

; ------------------------------------------------------------------------------

; 118: MAP_118
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_118

; ------------------------------------------------------------------------------

; 119: IMPERIAL_CAMP_MAGITEK_ARMOR
        array_label SHORT_ENTRANCE, MAP_PROP::IMPERIAL_CAMP_MAGITEK_ARMOR

; ------------------------------------------------------------------------------

; 120: DOMA_CASTLE_EXT_IMPERIAL_SIEGE
        array_label SHORT_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_IMPERIAL_SIEGE

; ------------------------------------------------------------------------------

; 121: DOMA_CASTLE_EXT_POISONING
        array_label SHORT_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_POISONING
        short_entrance {28, 12}, DOMA_CASTLE_INT, {51, 30}, UP
        short_entrance {28, 31}, DOMA_CASTLE_INT, {10, 49}, UP
        short_entrance {37, 11}, DOMA_CASTLE_INT, {17, 38}, UP
        short_entrance {50, 37}, DOMA_CASTLE_INT, {28, 54}, UP

; ------------------------------------------------------------------------------

; 122: MAP_122
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_122

; ------------------------------------------------------------------------------

; 123: DOMA_CASTLE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::DOMA_CASTLE_INT
        short_entrance {51, 31}, DOMA_CASTLE_EXT_POISONING, {28, 14}, DOWN
        short_entrance {10, 50}, DOMA_CASTLE_EXT_POISONING, {28, 33}, DOWN
        short_entrance {17, 39}, DOMA_CASTLE_EXT_POISONING, {37, 13}, DOWN
        short_entrance {28, 55}, DOMA_CASTLE_EXT_WOB, {50, 39}, DOWN
        short_entrance {4, 14}, DOMA_CASTLE_INT, {42, 9}, DOWN
        short_entrance {42, 7}, DOMA_CASTLE_INT, {4, 13}, UP
        short_entrance {25, 18}, DOMA_CASTLE_INT, {10, 36}, DOWN
        short_entrance {10, 34}, DOMA_CASTLE_INT, {25, 17}, UP, SHOW_TITLE
        short_entrance {40, 7}, DOMA_CASTLE_INT, {56, 53}, UP
        short_entrance {56, 54}, DOMA_CASTLE_INT, {40, 9}, DOWN
        short_entrance {40, 12}, DOMA_CASTLE_INT, {5, 45}, DOWN
        short_entrance {5, 43}, DOMA_CASTLE_INT, {40, 11}, UP
        short_entrance {49, 12}, DOMA_CASTLE_INT, {15, 45}, DOWN
        short_entrance {15, 43}, DOMA_CASTLE_INT, {49, 11}, UP
        short_entrance {6, 24}, DOMA_CASTLE_INT, {49, 27}, RIGHT
        short_entrance {48, 28}, DOMA_CASTLE_INT, {5, 25}, LEFT
        short_entrance {16, 32}, DOMA_CASTLE_CYANS_ROOM, {28, 36}, UP

; ------------------------------------------------------------------------------

; 124: DOMA_CASTLE_CYANS_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::DOMA_CASTLE_CYANS_ROOM
        short_entrance {28, 37}, DOMA_CASTLE_INT, {16, 34}, DOWN

; ------------------------------------------------------------------------------

; 125: DOMA_CASTLE_EXT_CYANS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_CYANS_DREAM
        short_entrance {28, 12}, DOMA_CASTLE_INT_CYANS_DREAM, {51, 30}, UP
        short_entrance {28, 31}, DOMA_CASTLE_INT_CYANS_DREAM, {10, 49}, UP
        short_entrance {37, 11}, DOMA_CASTLE_INT_CYANS_DREAM, {18, 38}, UP
        short_entrance {50, 37}, DOMA_CASTLE_INT_CYANS_DREAM, {28, 54}, UP

; ------------------------------------------------------------------------------

; 126: DOMA_CASTLE_INT_CYANS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::DOMA_CASTLE_INT_CYANS_DREAM
        short_entrance {51, 31}, DOMA_CASTLE_EXT_CYANS_DREAM, {28, 14}, DOWN
        short_entrance {10, 50}, DOMA_CASTLE_EXT_CYANS_DREAM, {28, 33}, DOWN
        short_entrance {18, 39}, DOMA_CASTLE_EXT_CYANS_DREAM, {37, 13}, DOWN
        short_entrance {28, 55}, DOMA_CASTLE_EXT_CYANS_DREAM, {50, 39}, DOWN
        short_entrance {4, 14}, DOMA_CASTLE_INT_CYANS_DREAM, {42, 9}, DOWN
        short_entrance {42, 7}, DOMA_CASTLE_INT_CYANS_DREAM, {4, 13}, UP
        short_entrance {10, 34}, DOMA_CASTLE_INT_CYANS_DREAM, {25, 17}, UP
        short_entrance {40, 7}, DOMA_CASTLE_INT_CYANS_DREAM, {56, 53}, UP
        short_entrance {56, 54}, DOMA_CASTLE_INT_CYANS_DREAM, {40, 9}, DOWN
        short_entrance {40, 12}, DOMA_CASTLE_INT_CYANS_DREAM, {5, 45}, DOWN
        short_entrance {5, 43}, DOMA_CASTLE_INT_CYANS_DREAM, {40, 11}, UP
        short_entrance {49, 12}, DOMA_CASTLE_INT_CYANS_DREAM, {15, 45}, DOWN
        short_entrance {15, 43}, DOMA_CASTLE_INT_CYANS_DREAM, {49, 11}, UP
        short_entrance {6, 24}, DOMA_CASTLE_INT_CYANS_DREAM, {49, 27}, RIGHT
        short_entrance {48, 28}, DOMA_CASTLE_INT_CYANS_DREAM, {5, 25}, LEFT
        short_entrance {16, 32}, DOMA_CASTLE_INT_CYANS_DREAM, {28, 36}, UP
        short_entrance {28, 37}, DOMA_CASTLE_INT_CYANS_DREAM, {16, 34}, DOWN
        short_entrance {25, 18}, DOMA_CASTLE_INT_CYANS_DREAM, {10, 36}, DOWN

; ------------------------------------------------------------------------------

; 127: DUNCANS_HOUSE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::DUNCANS_HOUSE_EXT
        short_entrance {7, 1}, PARENT_MAP, {140, 19}, UP
        short_entrance {7, 9}, DUNCANS_HOUSE_INT, {80, 36}, UP

; ------------------------------------------------------------------------------

; 128: DUNCANS_HOUSE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::DUNCANS_HOUSE_INT
        short_entrance {80, 37}, DUNCANS_HOUSE_EXT, {7, 10}, DOWN

; ------------------------------------------------------------------------------

; 129: MOUNTAINTOP_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::MOUNTAINTOP_ENDING

; ------------------------------------------------------------------------------

; 130: PHANTOM_FOREST_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_FOREST_ENDING

; ------------------------------------------------------------------------------

; 131: CRAZY_OLD_MANS_HOUSE_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::CRAZY_OLD_MANS_HOUSE_EXT_WOR
        short_entrance {7, 6}, CRAZY_OLD_MANS_HOUSE_INT, {116, 14}, UP

; ------------------------------------------------------------------------------

; 132: PHANTOM_FOREST_MAIN_AREA
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_FOREST_MAIN_AREA
        short_entrance {28, 7}, PHANTOM_FOREST_RECOVERY_SPRING, {3, 13}, UP

; ------------------------------------------------------------------------------

; 133: PHANTOM_FOREST_RECOVERY_SPRING
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_FOREST_RECOVERY_SPRING
        short_entrance {3, 14}, PHANTOM_FOREST_MAIN_AREA, {28, 8}, DOWN
        short_entrance {20, 14}, PHANTOM_FOREST_FORK, {5, 8}, DOWN

; ------------------------------------------------------------------------------

; 134: PHANTOM_FOREST_FORK
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_FOREST_FORK
        short_entrance {5, 7}, PHANTOM_FOREST_RECOVERY_SPRING, {20, 13}, UP
        short_entrance {11, 7}, WORLD_OF_BALANCE, {178, 93}, DOWN
        short_entrance {12, 12}, PHANTOM_FOREST_MAIN_AREA, {28, 8}, DOWN

; ------------------------------------------------------------------------------

; 135: PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN
        short_entrance {3, 13}, PHANTOM_FOREST_FORK, {11, 8}, DOWN
        short_entrance {23, 7}, PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON, {79, 14}, UP

; ------------------------------------------------------------------------------

; 136: MOUNTAIN_WATERFALL_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::MOUNTAIN_WATERFALL_ENDING

; ------------------------------------------------------------------------------

; 137: PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES

; ------------------------------------------------------------------------------

; 138: PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF

; ------------------------------------------------------------------------------

; 139: PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON

; ------------------------------------------------------------------------------

; 140: PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON
        short_entrance {79, 15}, PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN, {23, 8}, DOWN

; ------------------------------------------------------------------------------

; 141: PHANTOM_TRAIN_EXT_FRONT_CARS
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_EXT_FRONT_CARS
        short_entrance {91, 8}, PHANTOM_TRAIN_DINING_CAR, {2, 7}, RIGHT
        short_entrance {100, 8}, PHANTOM_TRAIN_DINING_CAR, {25, 7}, LEFT
        short_entrance {109, 8}, PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH, {2, 7}, RIGHT
        short_entrance {48, 8}, PHANTOM_TRAIN_SMALL_ROOMS, {8, 11}, UP

; ------------------------------------------------------------------------------

; 142: PHANTOM_TRAIN_EXT_REAR_CARS
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_EXT_REAR_CARS
        short_entrance {83, 8}, PHANTOM_TRAIN_CABOOSE, {2, 8}, RIGHT
        short_entrance {86, 8}, PHANTOM_TRAIN_CABOOSE, {13, 8}, LEFT
        short_entrance {85, 8}, PHANTOM_TRAIN_CABOOSE, {9, 11}, UP

; ------------------------------------------------------------------------------

; 143: PHANTOM_TRAIN_EXT_CYANS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_EXT_CYANS_DREAM
        short_entrance {59, 8}, PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM, {2, 8}, RIGHT
        short_entrance {65, 8}, PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM, {26, 10}, UP
        short_entrance {75, 8}, PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM, {2, 7}, RIGHT
        short_entrance {82, 8}, PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM, {29, 7}, LEFT
        short_entrance {91, 8}, PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM, {2, 7}, RIGHT
        short_entrance {100, 8}, PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM, {29, 7}, LEFT
        short_entrance {48, 8}, PHANTOM_TRAIN_SMALL_ROOMS, {8, 11}, UP

; ------------------------------------------------------------------------------

; 144: PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM
        short_entrance {1, 7}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {74, 8}, LEFT
        short_entrance {1, 8}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {74, 8}, LEFT
        short_entrance {30, 7}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {83, 8}, RIGHT
        short_entrance {30, 8}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {83, 8}, RIGHT

; ------------------------------------------------------------------------------

; 145: PHANTOM_TRAIN_SEATING_CARS
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_SEATING_CARS

; ------------------------------------------------------------------------------

; 146: PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS
        short_entrance {23, 13}, PHANTOM_TRAIN_CABOOSE, {8, 8}, DOWN

; ------------------------------------------------------------------------------

; 147: PHANTOM_TRAIN_DINING_CAR
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_DINING_CAR
        short_entrance {1, 8}, PHANTOM_TRAIN_EXT_FRONT_CARS, {90, 8}, LEFT
        short_entrance {1, 7}, PHANTOM_TRAIN_EXT_FRONT_CARS, {90, 8}, LEFT
        short_entrance {26, 8}, PHANTOM_TRAIN_EXT_FRONT_CARS, {101, 8}, RIGHT
        short_entrance {26, 7}, PHANTOM_TRAIN_EXT_FRONT_CARS, {101, 8}, RIGHT

; ------------------------------------------------------------------------------

; 148: MOBLIZ_EXT_LIGHT_OF_JUDGEMENT
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_EXT_LIGHT_OF_JUDGEMENT

; ------------------------------------------------------------------------------

; 149: PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH
        short_entrance {1, 7}, PHANTOM_TRAIN_EXT_FRONT_CARS, {108, 8}, LEFT
        short_entrance {1, 8}, PHANTOM_TRAIN_EXT_FRONT_CARS, {108, 8}, LEFT

; ------------------------------------------------------------------------------

; 150: MOBLIZ_CAVE_2
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_CAVE_2
        short_entrance {40, 49}, MOBLIZ_OTHER_ROOMS, {7, 16}, UP

; ------------------------------------------------------------------------------

; 151: PHANTOM_TRAIN_HALLWAY
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_HALLWAY

; ------------------------------------------------------------------------------

; 152: PHANTOM_TRAIN_CABOOSE
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_CABOOSE
        short_entrance {1, 8}, PHANTOM_TRAIN_EXT_REAR_CARS, {82, 8}, LEFT
        short_entrance {14, 8}, PHANTOM_TRAIN_EXT_REAR_CARS, {87, 8}, RIGHT
        short_entrance {1, 9}, PHANTOM_TRAIN_EXT_REAR_CARS, {82, 8}, LEFT
        short_entrance {14, 9}, PHANTOM_TRAIN_EXT_REAR_CARS, {87, 8}, RIGHT
        short_entrance {9, 12}, PHANTOM_TRAIN_EXT_REAR_CARS, {85, 9}, DOWN
        short_entrance {8, 7}, PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS, {23, 12}, UP

; ------------------------------------------------------------------------------

; 153: PHANTOM_TRAIN_SMALL_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_SMALL_ROOMS
        short_entrance {8, 12}, PHANTOM_TRAIN_EXT_FRONT_CARS, {48, 9}, DOWN

; ------------------------------------------------------------------------------

; 154: MOBLIZ_CAVE_1
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_CAVE_1
        short_entrance {52, 59}, MOBLIZ_OTHER_ROOMS, {10, 45}, DOWN

; ------------------------------------------------------------------------------

; 155: BAREN_FALLS_INT
        array_label SHORT_ENTRANCE, MAP_PROP::BAREN_FALLS_INT
        short_entrance {11, 12}, BAREN_FALLS_ENTRANCE, {8, 5}, DOWN
        short_entrance {10, 4}, BAREN_FALLS_EXT, {15, 20}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 156: BAREN_FALLS_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::BAREN_FALLS_EXT

; ------------------------------------------------------------------------------

; 157: MOBLIZ_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_EXT_WOB
        short_entrance {22, 36}, MOBLIZ_INN, {23, 23}, UP, SHOW_TITLE
        short_entrance {26, 21}, MOBLIZ_ITEM_SHOP, {29, 52}, UP, SHOW_TITLE
        short_entrance {8, 29}, MOBLIZ_ARSENAL, {10, 47}, UP, SHOW_TITLE
        short_entrance {16, 16}, MOBLIZ_MAIL_HOUSE, {50, 16}, UP
        short_entrance {13, 10}, MOBLIZ_RELIC_SHOP, {29, 25}, UP, SHOW_TITLE
        short_entrance {6, 20}, MOBLIZ_OTHER_ROOMS, {11, 25}, UP
        short_entrance {12, 29}, MOBLIZ_ARSENAL, {23, 47}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 158: MOBLIZ_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_EXT_WOR
        short_entrance {16, 16}, MOBLIZ_MAIL_HOUSE, {50, 16}, UP
        short_entrance {13, 10}, MOBLIZ_RELIC_SHOP, {29, 25}, UP, SHOW_TITLE
        short_entrance {6, 20}, MOBLIZ_OTHER_ROOMS, {11, 25}, UP

; ------------------------------------------------------------------------------

; 159: BAREN_FALLS_RIVERBANK
        array_label SHORT_ENTRANCE, MAP_PROP::BAREN_FALLS_RIVERBANK

; ------------------------------------------------------------------------------

; 160: MOBLIZ_INN
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_INN
        short_entrance {23, 24}, MOBLIZ_EXT_WOB, {22, 37}, DOWN

; ------------------------------------------------------------------------------

; 161: MOBLIZ_ARSENAL
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_ARSENAL
        short_entrance {10, 48}, MOBLIZ_EXT_WOB, {8, 31}, DOWN
        short_entrance {23, 48}, MOBLIZ_EXT_WOB, {12, 31}, DOWN

; ------------------------------------------------------------------------------

; 162: MOBLIZ_RELIC_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_RELIC_SHOP

; ------------------------------------------------------------------------------

; 163: MOBLIZ_MAIL_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_MAIL_HOUSE
        short_entrance {43, 22}, MOBLIZ_OTHER_ROOMS, {16, 41}, LEFT

; ------------------------------------------------------------------------------

; 164: MOBLIZ_ITEM_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_ITEM_SHOP
        short_entrance {29, 53}, MOBLIZ_EXT_WOB, {26, 23}, DOWN

; ------------------------------------------------------------------------------

; 165: MOBLIZ_OTHER_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_OTHER_ROOMS
        short_entrance {18, 39}, MOBLIZ_MAIL_HOUSE, {44, 21}, RIGHT
        short_entrance {10, 43}, MOBLIZ_CAVE_1, {52, 58}, UP

; ------------------------------------------------------------------------------

; 166: BAREN_FALLS_ENTRANCE
        array_label SHORT_ENTRANCE, MAP_PROP::BAREN_FALLS_ENTRANCE

; ------------------------------------------------------------------------------

; 167: CRESCENT_MOUNTAIN_INT
        array_label SHORT_ENTRANCE, MAP_PROP::CRESCENT_MOUNTAIN_INT
        short_entrance {12, 26}, PARENT_MAP, {214, 148}, DOWN
        short_entrance {25, 26}, CRESCENT_MOUNTAIN_EXT, {8, 9}, DOWN

; ------------------------------------------------------------------------------

; 168: CRESCENT_MOUNTAIN_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::CRESCENT_MOUNTAIN_EXT

; ------------------------------------------------------------------------------

; 169: NIKEAH_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::NIKEAH_EXT
        short_entrance {19, 31}, NIKEAH_INN, {44, 52}, UP, SHOW_TITLE
        short_entrance {16, 54}, NIKEAH_CAFE, {26, 37}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 170: BAREN_FALLS_RIVERBANK_SHADOWS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::BAREN_FALLS_RIVERBANK_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 171: NIKEAH_INN
        array_label SHORT_ENTRANCE, MAP_PROP::NIKEAH_INN
        short_entrance {44, 53}, NIKEAH_EXT, {19, 33}, DOWN

; ------------------------------------------------------------------------------

; 172: NIKEAH_CAFE
        array_label SHORT_ENTRANCE, MAP_PROP::NIKEAH_CAFE
        short_entrance {26, 38}, NIKEAH_EXT, {16, 56}, DOWN

; ------------------------------------------------------------------------------

; 173: NIKEAH_CHOCOBO_STABLE
        array_label SHORT_ENTRANCE, MAP_PROP::NIKEAH_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 174: PHANTOM_FOREST_SHADOWS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_FOREST_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 175: SERPENT_TRENCH_CAVES
        array_label SHORT_ENTRANCE, MAP_PROP::SERPENT_TRENCH_CAVES
        short_entrance {15, 3}, SERPENT_TRENCH_CAVES, {58, 34}, UP
        short_entrance {58, 35}, SERPENT_TRENCH_CAVES, {15, 4}, DOWN

; ------------------------------------------------------------------------------

; 176: MT_ZOZO_BRIDGE
        array_label SHORT_ENTRANCE, MAP_PROP::MT_ZOZO_BRIDGE
        short_entrance {8, 11}, MT_ZOZO_INT, {55, 16}, LEFT
        short_entrance {9, 11}, MT_ZOZO_INT, {55, 16}, LEFT
        short_entrance {36, 15}, MT_ZOZO_INT, {18, 6}, DOWN

; ------------------------------------------------------------------------------

; 177: MT_ZOZO_TREASURE_CLIFF
        array_label SHORT_ENTRANCE, MAP_PROP::MT_ZOZO_TREASURE_CLIFF
        short_entrance {8, 5}, MT_ZOZO_INT, {11, 11}, DOWN

; ------------------------------------------------------------------------------

; 178: MT_ZOZO_CLIFF_TO_CYANS_CAVE
        array_label SHORT_ENTRANCE, MAP_PROP::MT_ZOZO_CLIFF_TO_CYANS_CAVE
        short_entrance {9, 11}, MT_ZOZO_INT, {50, 40}, LEFT
        short_entrance {22, 10}, MT_ZOZO_CYANS_CAVE, {36, 56}, RIGHT

; ------------------------------------------------------------------------------

; 179: MT_ZOZO_INT
        array_label SHORT_ENTRANCE, MAP_PROP::MT_ZOZO_INT
        short_entrance {25, 30}, ZOZO_EXT, {49, 32}, DOWN
        short_entrance {11, 10}, MT_ZOZO_TREASURE_CLIFF, {7, 5}, LEFT
        short_entrance {18, 5}, MT_ZOZO_BRIDGE, {35, 15}, LEFT
        short_entrance {56, 16}, MT_ZOZO_BRIDGE, {9, 12}, RIGHT
        short_entrance {51, 40}, MT_ZOZO_CLIFF_TO_CYANS_CAVE, {10, 11}, RIGHT

; ------------------------------------------------------------------------------

; 180: MT_ZOZO_CYANS_CAVE
        array_label SHORT_ENTRANCE, MAP_PROP::MT_ZOZO_CYANS_CAVE
        short_entrance {35, 56}, MT_ZOZO_CLIFF_TO_CYANS_CAVE, {21, 10}, LEFT
        short_entrance {44, 55}, MT_ZOZO_CYANS_CLIFF, {15, 20}, UP

; ------------------------------------------------------------------------------

; 181: MT_ZOZO_CYANS_CLIFF
        array_label SHORT_ENTRANCE, MAP_PROP::MT_ZOZO_CYANS_CLIFF

; ------------------------------------------------------------------------------

; 182: THAMASA_EXT_SHADOWS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_EXT_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 183: MOBLIZ_CAVE_1_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_CAVE_1_ENDING

; ------------------------------------------------------------------------------

; 184: MOBLIZ_EXT_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::MOBLIZ_EXT_ENDING

; ------------------------------------------------------------------------------

; 185: COLOSSEUM_GUYS_HOUSE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::COLOSSEUM_GUYS_HOUSE_EXT
        short_entrance {7, 6}, COLOSSEUM_GUYS_HOUSE_INT, {119, 37}, UP

; ------------------------------------------------------------------------------

; 186: COLOSSEUM_GUYS_HOUSE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::COLOSSEUM_GUYS_HOUSE_INT
        short_entrance {119, 38}, COLOSSEUM_GUYS_HOUSE_EXT, {7, 7}, DOWN

; ------------------------------------------------------------------------------

; 187: NIKEAH_DOCKS
        array_label SHORT_ENTRANCE, MAP_PROP::NIKEAH_DOCKS

; ------------------------------------------------------------------------------

; 188: KOHLINGEN_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::KOHLINGEN_EXT_WOB
        short_entrance {4, 7}, KOHLINGEN_RACHELS_HOUSE, {39, 18}, UP
        short_entrance {11, 11}, KOHLINGEN_GENERAL_STORE, {12, 39}, UP, SHOW_TITLE
        short_entrance {14, 13}, KOHLINGEN_GENERAL_STORE, {21, 43}, UP, SHOW_TITLE
        short_entrance {16, 22}, KOHLINGEN_INN, {17, 20}, UP, SHOW_TITLE
        short_entrance {26, 7}, KOHLINGEN_CRAZY_MANS_HOUSE, {38, 61}, UP
        short_entrance {26, 4}, KOHLINGEN_CRAZY_MANS_HOUSE, {38, 53}, DOWN

; ------------------------------------------------------------------------------

; 189: KOHLINGEN_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::KOHLINGEN_EXT_WOR
        short_entrance {4, 7}, KOHLINGEN_RACHELS_HOUSE, {39, 18}, UP
        short_entrance {11, 11}, KOHLINGEN_GENERAL_STORE, {12, 39}, UP, SHOW_TITLE
        short_entrance {14, 13}, KOHLINGEN_GENERAL_STORE, {21, 43}, UP, SHOW_TITLE
        short_entrance {16, 22}, KOHLINGEN_INN, {17, 20}, UP, SHOW_TITLE
        short_entrance {26, 7}, KOHLINGEN_CRAZY_MANS_HOUSE, {38, 61}, UP
        short_entrance {26, 4}, KOHLINGEN_CRAZY_MANS_HOUSE, {38, 53}, DOWN

; ------------------------------------------------------------------------------

; 190: LETE_RIVER_EXT_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::LETE_RIVER_EXT_ENDING

; ------------------------------------------------------------------------------

; 191: KOHLINGEN_INN
        array_label SHORT_ENTRANCE, MAP_PROP::KOHLINGEN_INN
        short_entrance {17, 21}, KOHLINGEN_EXT_WOB, {16, 24}, DOWN

; ------------------------------------------------------------------------------

; 192: KOHLINGEN_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::KOHLINGEN_UNUSED

; ------------------------------------------------------------------------------

; 193: KOHLINGEN_UNUSED_ARSENAL
        array_label SHORT_ENTRANCE, MAP_PROP::KOHLINGEN_UNUSED_ARSENAL

; ------------------------------------------------------------------------------

; 194: KOHLINGEN_GENERAL_STORE
        array_label SHORT_ENTRANCE, MAP_PROP::KOHLINGEN_GENERAL_STORE
        short_entrance {12, 40}, KOHLINGEN_EXT_WOB, {11, 13}, DOWN
        short_entrance {21, 44}, KOHLINGEN_EXT_WOB, {14, 15}, DOWN

; ------------------------------------------------------------------------------

; 195: KOHLINGEN_CRAZY_MANS_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::KOHLINGEN_CRAZY_MANS_HOUSE
        short_entrance {32, 58}, KOHLINGEN_CRAZY_MANS_HOUSE, {14, 56}, LEFT
        short_entrance {15, 55}, KOHLINGEN_CRAZY_MANS_HOUSE, {33, 57}, RIGHT
        short_entrance {38, 62}, KOHLINGEN_EXT_WOB, {26, 9}, DOWN
        short_entrance {38, 51}, KOHLINGEN_EXT_WOB, {26, 3}, UP

; ------------------------------------------------------------------------------

; 196: MARANDA_LOLAS_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::MARANDA_LOLAS_HOUSE
        short_entrance {60, 62}, MARANDA_EXT, {26, 13}, DOWN

; ------------------------------------------------------------------------------

; 197: KOHLINGEN_RACHELS_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::KOHLINGEN_RACHELS_HOUSE
        short_entrance {39, 19}, KOHLINGEN_EXT_WOB, {4, 9}, DOWN

; ------------------------------------------------------------------------------

; 198: JIDOOR_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_EXT
        short_entrance {16, 12}, JIDOOR_OWZERS_HOUSE, {118, 28}, UP, SHOW_TITLE
        short_entrance {6, 56}, JIDOOR_ARMOR_SHOP, {56, 51}, UP, SHOW_TITLE
        short_entrance {5, 25}, JIDOOR_RELIC_SHOP, {54, 22}, UP, SHOW_TITLE
        short_entrance {10, 39}, JIDOOR_INN, {18, 57}, UP, SHOW_TITLE
        short_entrance {26, 27}, JIDOOR_AUCTION_HOUSE, {18, 25}, UP, SHOW_TITLE
        short_entrance {16, 41}, JIDOOR_WEAPON_SHOP, {39, 50}, UP, SHOW_TITLE
        short_entrance {27, 41}, JIDOOR_ITEM_SHOP, {34, 20}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 199: MAP_199
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_199

; ------------------------------------------------------------------------------

; 200: JIDOOR_AUCTION_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_AUCTION_HOUSE
        short_entrance {18, 26}, JIDOOR_EXT, {26, 29}, DOWN

; ------------------------------------------------------------------------------

; 201: JIDOOR_ITEM_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_ITEM_SHOP
        short_entrance {34, 21}, JIDOOR_EXT, {27, 43}, DOWN

; ------------------------------------------------------------------------------

; 202: JIDOOR_RELIC_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_RELIC_SHOP
        short_entrance {54, 23}, JIDOOR_EXT, {5, 27}, DOWN

; ------------------------------------------------------------------------------

; 203: JIDOOR_ARMOR_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_ARMOR_SHOP
        short_entrance {56, 52}, JIDOOR_EXT, {6, 58}, DOWN

; ------------------------------------------------------------------------------

; 204: JIDOOR_WEAPON_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_WEAPON_SHOP
        short_entrance {39, 51}, JIDOOR_EXT, {16, 43}, DOWN

; ------------------------------------------------------------------------------

; 205: JIDOOR_CHOCOBO_STABLE
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 206: JIDOOR_INN
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_INN
        short_entrance {18, 58}, JIDOOR_EXT, {10, 41}, DOWN

; ------------------------------------------------------------------------------

; 207: JIDOOR_OWZERS_BASEMENT
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_OWZERS_BASEMENT
        short_entrance {127, 52}, JIDOOR_OWZERS_HOUSE, {99, 30}, DOWN
        short_entrance {124, 52}, JIDOOR_OWZERS_BASEMENT, {112, 47}, LEFT
        short_entrance {113, 46}, JIDOOR_OWZERS_BASEMENT, {125, 51}, RIGHT
        short_entrance {104, 46}, JIDOOR_OWZERS_BASEMENT, {92, 61}, UP
        short_entrance {92, 62}, JIDOOR_OWZERS_BASEMENT, {104, 48}, DOWN
        short_entrance {106, 46}, JIDOOR_OWZERS_BASEMENT, {95, 61}, UP
        short_entrance {95, 62}, JIDOOR_OWZERS_BASEMENT, {106, 48}, DOWN
        short_entrance {88, 50}, JIDOOR_OWZERS_BASEMENT, {90, 61}, UP
        short_entrance {90, 62}, JIDOOR_OWZERS_BASEMENT, {88, 51}, DOWN
        short_entrance {88, 35}, JIDOOR_CHADARNOOKS, {75, 36}, UP
        short_entrance {76, 50}, JIDOOR_OWZERS_BASEMENT, {85, 46}, UP

; ------------------------------------------------------------------------------

; 208: JIDOOR_CHADARNOOKS
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_CHADARNOOKS
        short_entrance {75, 37}, JIDOOR_OWZERS_BASEMENT, {88, 37}, DOWN

; ------------------------------------------------------------------------------

; 209: JIDOOR_OWZERS_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_OWZERS_HOUSE
        short_entrance {118, 29}, JIDOOR_EXT, {16, 14}, DOWN
        short_entrance {99, 29}, JIDOOR_OWZERS_BASEMENT, {127, 51}, UP

; ------------------------------------------------------------------------------

; 210: DOMA_CASTLE_EXT_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_ENDING

; ------------------------------------------------------------------------------

; 211: NARSHE_CLIFFS_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::NARSHE_CLIFFS_ENDING

; ------------------------------------------------------------------------------

; 212: GOGOS_CAVE_BRIDGES_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::GOGOS_CAVE_BRIDGES_ENDING

; ------------------------------------------------------------------------------

; 213: CRESCENT_MOUNTAIN_INT_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::CRESCENT_MOUNTAIN_INT_ENDING

; ------------------------------------------------------------------------------

; 214: MT_ZOZO_BRIDGE_DARILL_FLASHBACK
        array_label SHORT_ENTRANCE, MAP_PROP::MT_ZOZO_BRIDGE_DARILL_FLASHBACK

; ------------------------------------------------------------------------------

; 215: BLANK_FALCON_FLYING_OFF
        array_label SHORT_ENTRANCE, MAP_PROP::BLANK_FALCON_FLYING_OFF

; ------------------------------------------------------------------------------

; 216: ESPER_WORLD_DOORS_CLOSING
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_WORLD_DOORS_CLOSING

; ------------------------------------------------------------------------------

; 217: ESPER_WORLD_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_WORLD_EXT

; ------------------------------------------------------------------------------

; 218: ESPER_WORLD_CAVE_TO_EXIT
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_WORLD_CAVE_TO_EXIT
        short_entrance {56, 50}, ESPER_WORLD_EXT, {33, 7}, DOWN

; ------------------------------------------------------------------------------

; 219: ESPER_WORLD_INT
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_WORLD_INT
        short_entrance {36, 15}, ESPER_WORLD_EXT, {23, 21}, DOWN
        short_entrance {41, 56}, ESPER_WORLD_EXT, {55, 25}, DOWN
        short_entrance {18, 33}, ESPER_WORLD_EXT, {38, 47}, DOWN
        short_entrance {6, 55}, ESPER_WORLD_EXT, {46, 30}, DOWN
        short_entrance {5, 16}, ESPER_WORLD_EXT, {26, 42}, DOWN

; ------------------------------------------------------------------------------

; 220: SOUTH_FIGARO_DOCKS_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::SOUTH_FIGARO_DOCKS_UNUSED

; ------------------------------------------------------------------------------

; 221: ZOZO_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::ZOZO_EXT
        short_entrance {13, 21}, ZOZO_INT, {124, 55}, UP
        short_entrance {23, 17}, ZOZO_INT, {83, 61}, UP
        short_entrance {42, 28}, ZOZO_INT, {98, 61}, UP
        short_entrance {43, 24}, ZOZO_INT, {110, 54}, UP
        short_entrance {44, 48}, ZOZO_INT, {12, 43}, UP
        short_entrance {44, 41}, ZOZO_INT, {11, 16}, UP
        short_entrance {49, 38}, ZOZO_INT, {21, 14}, UP
        short_entrance {54, 35}, ZOZO_INT, {66, 56}, UP
        short_entrance {38, 57}, ZOZO_INT, {52, 56}, UP
        short_entrance {35, 53}, ZOZO_INT, {48, 48}, RIGHT
        short_entrance {34, 50}, ZOZO_INT, {59, 34}, UP
        short_entrance {30, 42}, ZOZO_INT, {47, 10}, RIGHT
        short_entrance {35, 33}, ZOZO_INT, {11, 61}, UP
        short_entrance {31, 30}, ZOZO_INT, {30, 61}, UP
        short_entrance {30, 21}, ZOZO_INT, {30, 33}, UP
        short_entrance {35, 15}, ZOZO_INT, {35, 13}, UP
        short_entrance {15, 39}, ZOZO_INT, {118, 26}, UP
        short_entrance {12, 36}, ZOZO_INT, {104, 26}, UP
        short_entrance {49, 31}, MT_ZOZO_INT, {25, 29}, UP, SHOW_TITLE
        short_entrance {33, 9}, ZOZO_RAMUH, {82, 37}, UP

; ------------------------------------------------------------------------------

; 222: MAP_222
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_222

; ------------------------------------------------------------------------------

; 223: MAP_223
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_223

; ------------------------------------------------------------------------------

; 224: MAP_224
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_224

; ------------------------------------------------------------------------------

; 225: ZOZO_INT
        array_label SHORT_ENTRANCE, MAP_PROP::ZOZO_INT
        short_entrance {12, 44}, ZOZO_EXT, {44, 49}, DOWN
        short_entrance {11, 17}, ZOZO_EXT, {44, 42}, DOWN
        short_entrance {21, 15}, ZOZO_EXT, {49, 39}, DOWN
        short_entrance {52, 57}, ZOZO_EXT, {38, 58}, DOWN
        short_entrance {47, 47}, ZOZO_EXT, {35, 54}, DOWN
        short_entrance {59, 35}, ZOZO_EXT, {34, 51}, DOWN
        short_entrance {46, 9}, ZOZO_EXT, {30, 43}, DOWN
        short_entrance {118, 27}, ZOZO_EXT, {15, 40}, DOWN
        short_entrance {104, 27}, ZOZO_EXT, {12, 37}, DOWN
        short_entrance {83, 62}, ZOZO_EXT, {23, 18}, DOWN
        short_entrance {124, 56}, ZOZO_EXT, {13, 22}, DOWN
        short_entrance {98, 62}, ZOZO_EXT, {42, 29}, DOWN
        short_entrance {110, 55}, ZOZO_EXT, {43, 25}, DOWN
        short_entrance {66, 57}, ZOZO_EXT, {54, 36}, DOWN
        short_entrance {11, 62}, ZOZO_EXT, {35, 34}, DOWN
        short_entrance {30, 62}, ZOZO_EXT, {31, 31}, DOWN
        short_entrance {30, 34}, ZOZO_EXT, {30, 22}, DOWN
        short_entrance {35, 14}, ZOZO_EXT, {35, 16}, DOWN
        short_entrance {11, 62}, ZOZO_EXT, {35, 34}, DOWN
        short_entrance {30, 62}, ZOZO_EXT, {31, 31}, DOWN
        short_entrance {30, 34}, ZOZO_EXT, {30, 22}, DOWN
        short_entrance {35, 14}, ZOZO_EXT, {35, 16}, DOWN

; ------------------------------------------------------------------------------

; 226: ZOZO_RAMUH
        array_label SHORT_ENTRANCE, MAP_PROP::ZOZO_RAMUH

; ------------------------------------------------------------------------------

; 227: MAP_227
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_227

; ------------------------------------------------------------------------------

; 228: MAP_228
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_228

; ------------------------------------------------------------------------------

; 229: MAP_229
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_229

; ------------------------------------------------------------------------------

; 230: MAP_230
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_230

; ------------------------------------------------------------------------------

; 231: OPERA_HOUSE_THEATER_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_THEATER_WOR
        short_entrance {4, 24}, OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA, {117, 14}, UP
        short_entrance {28, 24}, OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA, {114, 36}, UP
        short_entrance {7, 49}, OPERA_HOUSE_LOBBY, {48, 32}, DOWN
        short_entrance {25, 49}, OPERA_HOUSE_LOBBY, {72, 32}, DOWN

; ------------------------------------------------------------------------------

; 232: OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA
        short_entrance {117, 3}, OPERA_HOUSE_STAGE_CATWALK, {6, 17}, UP
        short_entrance {117, 15}, OPERA_HOUSE_THEATER_WOR, {4, 26}, DOWN
        short_entrance {114, 37}, OPERA_HOUSE_THEATER_WOR, {28, 26}, DOWN

; ------------------------------------------------------------------------------

; 233: OPERA_HOUSE_STAGE_FIGHT_SCENE
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_STAGE_FIGHT_SCENE
        short_entrance {4, 24}, OPERA_HOUSE_LOBBY, {117, 14}, UP
        short_entrance {28, 24}, OPERA_HOUSE_LOBBY, {114, 36}, UP
        short_entrance {7, 49}, OPERA_HOUSE_LOBBY, {48, 32}, DOWN
        short_entrance {25, 49}, OPERA_HOUSE_LOBBY, {72, 32}, DOWN

; ------------------------------------------------------------------------------

; 234: OPERA_HOUSE_STAGE_INTRO
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_STAGE_INTRO
        short_entrance {4, 24}, OPERA_HOUSE_BACKSTAGE_DURING_OPERA, {117, 14}, UP
        short_entrance {28, 24}, OPERA_HOUSE_BACKSTAGE_DURING_OPERA, {114, 36}, UP
        short_entrance {7, 49}, OPERA_HOUSE_LOBBY, {48, 32}, DOWN
        short_entrance {25, 49}, OPERA_HOUSE_LOBBY, {72, 32}, DOWN

; ------------------------------------------------------------------------------

; 235: OPERA_HOUSE_STAGE_CATWALK
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_STAGE_CATWALK
        short_entrance {6, 18}, OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA, {117, 5}, DOWN

; ------------------------------------------------------------------------------

; 236: OPERA_HOUSE_CASTLE
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_CASTLE

; ------------------------------------------------------------------------------

; 237: OPERA_HOUSE_LOBBY
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_LOBBY
        short_entrance {60, 52}, PARENT_MAP, {45, 154}, DOWN
        short_entrance {82, 32}, OPERA_HOUSE_BACKSTAGE_DURING_OPERA, {100, 22}, UP
        short_entrance {117, 15}, OPERA_HOUSE_STAGE_FIGHT_SCENE, {4, 26}, DOWN
        short_entrance {114, 37}, OPERA_HOUSE_STAGE_FIGHT_SCENE, {28, 26}, DOWN

; ------------------------------------------------------------------------------

; 238: OPERA_HOUSE_BACKSTAGE_DURING_OPERA
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_BACKSTAGE_DURING_OPERA
        short_entrance {100, 23}, OPERA_HOUSE_LOBBY, {82, 34}, DOWN
        short_entrance {117, 15}, OPERA_HOUSE_STAGE_INTRO, {4, 26}, DOWN
        short_entrance {114, 37}, OPERA_HOUSE_STAGE_INTRO, {28, 26}, DOWN

; ------------------------------------------------------------------------------

; 239: OPERA_HOUSE_STAGE_LIGHTS_OUT
        array_label SHORT_ENTRANCE, MAP_PROP::OPERA_HOUSE_STAGE_LIGHTS_OUT

; ------------------------------------------------------------------------------

; 240: VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE

; ------------------------------------------------------------------------------

; 241: VECTOR_UPPER_CASTLE_EXT_CRANES
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_UPPER_CASTLE_EXT_CRANES

; ------------------------------------------------------------------------------

; 242: VECTOR_TOWN_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_TOWN_EXT
        short_entrance {10, 24}, VECTOR_CAFE, {47, 19}, UP, SHOW_TITLE
        short_entrance {11, 41}, VECTOR_ARMOR_SHOP, {8, 14}, UP, SHOW_TITLE
        short_entrance {11, 52}, VECTOR_WEAPON_SHOP, {27, 15}, UP, SHOW_TITLE
        short_entrance {17, 54}, VECTOR_TINY_HOUSE, {20, 32}, UP
        short_entrance {30, 50}, VECTOR_INN, {7, 57}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 243: VECTOR_LOWER_CASTLE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_LOWER_CASTLE_EXT
        short_entrance {15, 8}, VECTOR_CASTLE_INT, {23, 33}, UP

; ------------------------------------------------------------------------------

; 244: VECTOR_UPPER_CASTLE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_UPPER_CASTLE_EXT
        short_entrance {13, 19}, VECTOR_CASTLE_INT, {9, 51}, UP
        short_entrance {23, 19}, VECTOR_CASTLE_INT, {65, 52}, UP
        short_entrance {18, 11}, VECTOR_CASTLE_INT, {112, 61}, UP

; ------------------------------------------------------------------------------

; 245: VECTOR_INN
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_INN

; ------------------------------------------------------------------------------

; 246: VECTOR_WEAPON_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 247: VECTOR_CAFE
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_CAFE

; ------------------------------------------------------------------------------

; 248: VECTOR_ARMOR_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 249: VECTOR_TINY_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_TINY_HOUSE

; ------------------------------------------------------------------------------

; 250: VECTOR_CASTLE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_CASTLE_INT
        short_entrance {15, 21}, VECTOR_CASTLE_INT, {24, 52}, UP
        short_entrance {24, 53}, VECTOR_CASTLE_INT, {15, 23}, DOWN
        short_entrance {31, 21}, VECTOR_CASTLE_INT, {81, 59}, UP
        short_entrance {81, 60}, VECTOR_CASTLE_INT, {31, 23}, DOWN
        short_entrance {23, 9}, VECTOR_CASTLE_INT, {54, 34}, UP
        short_entrance {9, 14}, VECTOR_CASTLE_BARRACKS, {35, 59}, UP
        short_entrance {37, 14}, VECTOR_CASTLE_INT, {101, 16}, UP
        short_entrance {101, 17}, VECTOR_CASTLE_INT, {37, 16}, DOWN
        short_entrance {9, 9}, VECTOR_CASTLE_INT, {14, 60}, UP
        short_entrance {14, 61}, VECTOR_CASTLE_INT, {9, 11}, DOWN
        short_entrance {37, 9}, VECTOR_CASTLE_INT, {60, 61}, UP
        short_entrance {60, 62}, VECTOR_CASTLE_INT, {37, 11}, DOWN
        short_entrance {53, 9}, VECTOR_CASTLE_DINING_ROOM, {79, 26}, UP
        short_entrance {55, 9}, VECTOR_CASTLE_DINING_ROOM, {81, 26}, UP
        short_entrance {101, 10}, VECTOR_CASTLE_INT, {120, 23}, UP
        short_entrance {120, 24}, VECTOR_CASTLE_INT, {101, 12}, DOWN
        short_entrance {115, 22}, VECTOR_CASTLE_INT, {97, 49}, DOWN
        short_entrance {97, 47}, VECTOR_CASTLE_INT, {115, 21}, UP
        short_entrance {51, 53}, VECTOR_CASTLE_BARRACKS, {35, 50}, DOWN
        short_entrance {9, 52}, VECTOR_UPPER_CASTLE_EXT, {13, 21}, DOWN
        short_entrance {65, 53}, VECTOR_UPPER_CASTLE_EXT, {23, 21}, DOWN

; ------------------------------------------------------------------------------

; 251: VECTOR_CASTLE_DINING_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_CASTLE_DINING_ROOM

; ------------------------------------------------------------------------------

; 252: VECTOR_CASTLE_BARRACKS
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_CASTLE_BARRACKS
        short_entrance {35, 48}, VECTOR_CASTLE_INT, {51, 52}, UP
        short_entrance {35, 60}, VECTOR_CASTLE_INT, {9, 16}, DOWN

; ------------------------------------------------------------------------------

; 253: VECTOR_TOWN_EXT_ON_FIRE
        array_label SHORT_ENTRANCE, MAP_PROP::VECTOR_TOWN_EXT_ON_FIRE
        short_entrance {10, 24}, VECTOR_CAFE, {47, 19}, UP, SHOW_TITLE
        short_entrance {11, 41}, VECTOR_ARMOR_SHOP, {8, 14}, UP, SHOW_TITLE
        short_entrance {11, 52}, VECTOR_WEAPON_SHOP, {27, 15}, UP, SHOW_TITLE
        short_entrance {17, 54}, VECTOR_TINY_HOUSE, {20, 32}, UP
        short_entrance {30, 50}, VECTOR_INN, {7, 57}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 254: MAP_254
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_254

; ------------------------------------------------------------------------------

; 255: MAP_255
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_255

; ------------------------------------------------------------------------------

; 256: MAP_256
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_256

; ------------------------------------------------------------------------------

; 257: MAP_257
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_257

; ------------------------------------------------------------------------------

; 258: MAP_258
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_258

; ------------------------------------------------------------------------------

; 259: MAP_259
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_259

; ------------------------------------------------------------------------------

; 260: MAP_260
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_260

; ------------------------------------------------------------------------------

; 261: MAP_261
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_261

; ------------------------------------------------------------------------------

; 262: MAGITEK_FACTORY_UPPER
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_UPPER
        short_entrance {12, 60}, MAGITEK_FACTORY_LOWER, {12, 7}, DOWN
        short_entrance {28, 9}, VECTOR_TOWN_EXT, {58, 3}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 263: MAGITEK_FACTORY_LOWER
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_LOWER
        short_entrance {12, 6}, MAGITEK_FACTORY_UPPER, {12, 59}, UP

; ------------------------------------------------------------------------------

; 264: MAGITEK_FACTORY_GARBAGE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_GARBAGE_ROOM
        short_entrance {3, 5}, MAGITEK_FACTORY_SAVE_POINT, {25, 14}, UP
        short_entrance {9, 5}, MAGITEK_RESEARCH_FACILITY_STAIRWAY, {44, 53}, UP

; ------------------------------------------------------------------------------

; 265: MAGITEK_FACTORY_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_UNUSED

; ------------------------------------------------------------------------------

; 266: MAGITEK_RESEARCH_FACILITY_ELEVATOR
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_ELEVATOR

; ------------------------------------------------------------------------------

; 267: KEFKAS_TOWER_STAIRWAY_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_STAIRWAY_UNUSED
        short_entrance {44, 54}, KEFKAS_TOWER_EXT, {30, 13}, DOWN
        short_entrance {42, 12}, KEFKAS_TOWER_BEHIND_POLTERGEIST, {82, 49}, UP

; ------------------------------------------------------------------------------

; 268: KEFKAS_TOWER_TUBE_ROOM_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TUBE_ROOM_ENDING

; ------------------------------------------------------------------------------

; 269: MAGITEK_RESEARCH_FACILITY_STAIRWAY
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_STAIRWAY
        short_entrance {44, 54}, MAGITEK_FACTORY_GARBAGE_ROOM, {9, 6}, DOWN
        short_entrance {42, 12}, MAGITEK_RESEARCH_FACILITY_TUBE_ROOM, {31, 28}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 270: MAGITEK_FACTORY_SAVE_POINT
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_SAVE_POINT
        short_entrance {25, 15}, MAGITEK_FACTORY_GARBAGE_ROOM, {3, 6}, DOWN

; ------------------------------------------------------------------------------

; 271: MAGITEK_RESEARCH_FACILITY_TUBE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_TUBE_ROOM
        short_entrance {31, 27}, MAGITEK_RESEARCH_FACILITY_STAIRWAY, {42, 11}, UP
        short_entrance {3, 27}, MAGITEK_RESEARCH_FACILITY_NUMBER_024, {30, 60}, UP

; ------------------------------------------------------------------------------

; 272: MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM

; ------------------------------------------------------------------------------

; 273: MAGITEK_RESEARCH_FACILITY_NUMBER_024
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_NUMBER_024
        short_entrance {30, 61}, MAGITEK_RESEARCH_FACILITY_TUBE_ROOM, {3, 28}, DOWN
        short_entrance {25, 50}, MAGITEK_RESEARCH_FACILITY_ESPER_ROOM, {10, 25}, UP

; ------------------------------------------------------------------------------

; 274: MAGITEK_RESEARCH_FACILITY_ESPER_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_ESPER_ROOM
        short_entrance {10, 26}, MAGITEK_RESEARCH_FACILITY_NUMBER_024, {25, 51}, DOWN

; ------------------------------------------------------------------------------

; 275: MAP_275
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_275

; ------------------------------------------------------------------------------

; 276: GOGOS_CAVE_FIRST_3_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::GOGOS_CAVE_FIRST_3_ROOMS
        short_entrance {6, 20}, GOGOS_CAVE_FIRST_3_ROOMS, {60, 26}, DOWN
        short_entrance {60, 25}, GOGOS_CAVE_FIRST_3_ROOMS, {6, 19}, UP
        short_entrance {59, 33}, GOGOS_CAVE_FIRST_3_ROOMS, {52, 14}, DOWN
        short_entrance {52, 13}, GOGOS_CAVE_FIRST_3_ROOMS, {59, 32}, UP
        short_entrance {21, 33}, GOGOS_CAVE_SAVE_POINT, {31, 3}, DOWN

; ------------------------------------------------------------------------------

; 277: GOGOS_CAVE_SHORT_TUNNEL
        array_label SHORT_ENTRANCE, MAP_PROP::GOGOS_CAVE_SHORT_TUNNEL
        short_entrance {5, 27}, GOGOS_CAVE_LAST_2_ROOMS, {26, 53}, UP
        short_entrance {4, 35}, GOGOS_CAVE_LAST_2_ROOMS, {15, 48}, DOWN

; ------------------------------------------------------------------------------

; 278: GOGOS_CAVE_GOGOS_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::GOGOS_CAVE_GOGOS_ROOM
        short_entrance {8, 13}, GOGOS_CAVE_LAST_2_ROOMS, {5, 44}, DOWN

; ------------------------------------------------------------------------------

; 279: GOGOS_CAVE_SAVE_POINT
        array_label SHORT_ENTRANCE, MAP_PROP::GOGOS_CAVE_SAVE_POINT
        short_entrance {31, 2}, GOGOS_CAVE_FIRST_3_ROOMS, {21, 32}, UP
        short_entrance {22, 3}, GOGOS_CAVE_LAST_2_ROOMS, {54, 52}, UP

; ------------------------------------------------------------------------------

; 280: GOGOS_CAVE_LAST_2_ROOMS
        array_label SHORT_ENTRANCE, MAP_PROP::GOGOS_CAVE_LAST_2_ROOMS
        short_entrance {15, 47}, GOGOS_CAVE_SHORT_TUNNEL, {4, 34}, UP
        short_entrance {5, 43}, GOGOS_CAVE_GOGOS_ROOM, {8, 12}, UP

; ------------------------------------------------------------------------------

; 281: UMAROS_CAVE_OTHER_CAVES
        array_label SHORT_ENTRANCE, MAP_PROP::UMAROS_CAVE_OTHER_CAVES
        short_entrance {9, 52}, UMAROS_CAVE_SECOND_CAVE, {16, 32}, LEFT
        short_entrance {15, 51}, UMAROS_CAVE_SECOND_CAVE, {22, 31}, LEFT
        short_entrance {24, 51}, UMAROS_CAVE_SECOND_CAVE, {30, 30}, RIGHT
        short_entrance {52, 47}, UMAROS_CAVE_SECOND_CAVE, {26, 24}, UP
        short_entrance {53, 36}, UMAROS_CAVE_OTHER_CAVES, {27, 13}, UP
        short_entrance {27, 14}, UMAROS_CAVE_OTHER_CAVES, {53, 37}, DOWN

; ------------------------------------------------------------------------------

; 282: UMAROS_CAVE_SECOND_CAVE
        array_label SHORT_ENTRANCE, MAP_PROP::UMAROS_CAVE_SECOND_CAVE
        short_entrance {17, 32}, UMAROS_CAVE_OTHER_CAVES, {10, 52}, RIGHT
        short_entrance {23, 31}, UMAROS_CAVE_OTHER_CAVES, {16, 51}, RIGHT
        short_entrance {29, 30}, UMAROS_CAVE_OTHER_CAVES, {23, 51}, LEFT
        short_entrance {26, 25}, UMAROS_CAVE_OTHER_CAVES, {52, 48}, DOWN

; ------------------------------------------------------------------------------

; 283: UMAROS_CAVE_UMAROS_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::UMAROS_CAVE_UMAROS_ROOM

; ------------------------------------------------------------------------------

; 284: MARANDA_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::MARANDA_EXT
        short_entrance {26, 11}, MARANDA_LOLAS_HOUSE, {60, 61}, UP
        short_entrance {13, 21}, MARANDA_INN, {44, 52}, UP, SHOW_TITLE
        short_entrance {18, 9}, MARANDA_WEAPON_SHOP, {54, 22}, UP, SHOW_TITLE
        short_entrance {6, 12}, MARANDA_ARMOR_SHOP, {44, 13}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 285: DOMA_CASTLE_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_WOB
        short_entrance {28, 12}, DOMA_CASTLE_INT, {51, 30}, UP
        short_entrance {28, 31}, DOMA_CASTLE_INT, {10, 49}, UP
        short_entrance {37, 11}, DOMA_CASTLE_INT, {17, 38}, UP
        short_entrance {50, 37}, DOMA_CASTLE_INT, {28, 54}, UP

; ------------------------------------------------------------------------------

; 286: MAP_286
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_286

; ------------------------------------------------------------------------------

; 287: KEFKAS_TOWER_AFTER_GUARDIAN
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_AFTER_GUARDIAN
        short_entrance {40, 34}, KEFKAS_TOWER_GUARDIAN, {12, 5}, DOWN
        short_entrance {33, 33}, KEFKAS_TOWER_EXT, {27, 24}, DOWN
        short_entrance {36, 25}, KEFKAS_TOWER_FINAL_SWITCHES, {109, 45}, UP

; ------------------------------------------------------------------------------

; 288: MARANDA_INN
        array_label SHORT_ENTRANCE, MAP_PROP::MARANDA_INN
        short_entrance {44, 53}, MARANDA_EXT, {13, 23}, DOWN

; ------------------------------------------------------------------------------

; 289: MARANDA_WEAPON_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::MARANDA_WEAPON_SHOP
        short_entrance {54, 23}, MARANDA_EXT, {18, 11}, DOWN

; ------------------------------------------------------------------------------

; 290: MARANDA_ARMOR_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::MARANDA_ARMOR_SHOP
        short_entrance {44, 14}, MARANDA_EXT, {6, 14}, DOWN

; ------------------------------------------------------------------------------

; 291: KEFKAS_TOWER_GUARDIAN
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_GUARDIAN
        short_entrance {18, 9}, KEFKAS_TOWER_GODDESS_SKULL_DRAGON, {12, 44}, UP
        short_entrance {18, 16}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {47, 9}, DOWN
        short_entrance {6, 9}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {64, 19}, UP
        short_entrance {6, 16}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {31, 9}, DOWN
        short_entrance {12, 17}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {39, 5}, DOWN
        short_entrance {12, 4}, KEFKAS_TOWER_AFTER_GUARDIAN, {40, 32}, UP

; ------------------------------------------------------------------------------

; 292: KEFKAS_TOWER_SMALL_SWITCH
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_SMALL_SWITCH
        short_entrance {90, 7}, KEFKAS_TOWER_EXT, {18, 50}, RIGHT
        short_entrance {80, 7}, KEFKAS_TOWER_EXT, {6, 48}, LEFT
        short_entrance {85, 19}, KEFKAS_TOWER_TUBE_ROOM, {3, 28}, DOWN

; ------------------------------------------------------------------------------

; 293: KEFKAS_TOWER_AFTER_INFERNO
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_AFTER_INFERNO
        short_entrance {29, 58}, KEFKAS_TOWER_EXT, {43, 39}, DOWN
        short_entrance {29, 45}, KEFKAS_TOWER_INFERNO, {29, 26}, UP
        short_entrance {52, 15}, KEFKAS_TOWER_EXT, {37, 53}, DOWN
        short_entrance {52, 2}, KEFKAS_TOWER_GODDESS_SKULL_DRAGON, {82, 42}, UP

; ------------------------------------------------------------------------------

; 294: KEFKAS_TOWER_BEFORE_GOLD_DRAGON
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_BEFORE_GOLD_DRAGON
        short_entrance {52, 15}, KEFKAS_TOWER_EXT, {23, 49}, DOWN
        short_entrance {52, 2}, KEFKAS_TOWER_GOLD_DRAGONS_ROOM, {82, 42}, UP

; ------------------------------------------------------------------------------

; 295: KEFKAS_TOWER_BEFORE_TUBE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_BEFORE_TUBE_ROOM
        short_entrance {57, 55}, KEFKAS_TOWER_EXT, {27, 53}, DOWN
        short_entrance {52, 58}, KEFKAS_TOWER_TUBE_ROOM, {31, 28}, DOWN

; ------------------------------------------------------------------------------

; 296: KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS
        short_entrance {37, 24}, KEFKAS_TOWER_339, {37, 46}, DOWN

; ------------------------------------------------------------------------------

; 297: DARILLS_TOMB_ENTRANCE
        array_label SHORT_ENTRANCE, MAP_PROP::DARILLS_TOMB_ENTRANCE

; ------------------------------------------------------------------------------

; 298: DARILLS_TOMB_FIRST_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::DARILLS_TOMB_FIRST_ROOM
        short_entrance {13, 10}, DARILLS_TOMB_ENTRANCE, {8, 10}, DOWN
        short_entrance {13, 24}, DARILLS_TOMB_UPSTAIRS, {37, 12}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 299: DARILLS_TOMB_UPSTAIRS
        array_label SHORT_ENTRANCE, MAP_PROP::DARILLS_TOMB_UPSTAIRS
        short_entrance {37, 10}, DARILLS_TOMB_FIRST_ROOM, {13, 23}, UP
        short_entrance {30, 17}, DARILLS_TOMB_UPSTAIRS, {12, 43}, UP
        short_entrance {12, 44}, DARILLS_TOMB_UPSTAIRS, {30, 19}, DOWN
        short_entrance {44, 17}, DARILLS_TOMB_UPSTAIRS, {28, 47}, UP
        short_entrance {28, 48}, DARILLS_TOMB_UPSTAIRS, {44, 19}, DOWN
        short_entrance {29, 27}, DARILLS_TOMB_UPSTAIRS, {11, 57}, DOWN
        short_entrance {11, 55}, DARILLS_TOMB_UPSTAIRS, {29, 26}, UP
        short_entrance {37, 22}, DARILLS_TOMB_UPSTAIRS, {56, 12}, DOWN
        short_entrance {56, 21}, DARILLS_TOMB_DOWNSTAIRS, {69, 8}, DOWN
        short_entrance {56, 10}, DARILLS_TOMB_UPSTAIRS, {37, 21}, UP
        short_entrance {45, 27}, DARILLS_TOMB_UPSTAIRS, {43, 40}, DOWN
        short_entrance {43, 38}, DARILLS_TOMB_UPSTAIRS, {45, 26}, UP
        short_entrance {17, 61}, DARILLS_TOMB_DOWNSTAIRS, {37, 58}, RIGHT, SHOW_TITLE
        short_entrance {28, 38}, DARILLS_TOMB_DOWNSTAIRS, {61, 44}, UP
        short_entrance {61, 45}, DARILLS_TOMB_UPSTAIRS, {28, 40}, DOWN
        short_entrance {77, 32}, DARILLS_TOMB_DOWNSTAIRS, {69, 16}, UP
        short_entrance {100, 29}, DARILLS_TOMB_DOWNSTAIRS, {122, 9}, DOWN

; ------------------------------------------------------------------------------

; 300: DARILLS_TOMB_DOWNSTAIRS
        array_label SHORT_ENTRANCE, MAP_PROP::DARILLS_TOMB_DOWNSTAIRS
        short_entrance {36, 57}, DARILLS_TOMB_UPSTAIRS, {16, 60}, LEFT, SHOW_TITLE
        short_entrance {43, 57}, DARILLS_TOMB_DOWNSTAIRS, {76, 19}, UP
        short_entrance {76, 20}, DARILLS_TOMB_DOWNSTAIRS, {43, 59}, DOWN
        short_entrance {69, 6}, DARILLS_TOMB_UPSTAIRS, {56, 20}, UP
        short_entrance {69, 17}, DARILLS_TOMB_UPSTAIRS, {77, 34}, DOWN
        short_entrance {79, 3}, DARILLS_TOMB_DOWNSTAIRS, {122, 28}, UP
        short_entrance {61, 45}, DARILLS_TOMB_UPSTAIRS, {28, 40}, DOWN
        short_entrance {122, 29}, DARILLS_TOMB_DOWNSTAIRS, {79, 5}, DOWN
        short_entrance {122, 7}, DARILLS_TOMB_UPSTAIRS, {100, 28}, UP

; ------------------------------------------------------------------------------

; 301: DARILLS_TOMB_STAIRWAY
        array_label SHORT_ENTRANCE, MAP_PROP::DARILLS_TOMB_STAIRWAY

; ------------------------------------------------------------------------------

; 302: THAMASA_EXT_ENDING
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_EXT_ENDING

; ------------------------------------------------------------------------------

; 303: KEFKAS_TOWER_2_CONVEYERS
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_2_CONVEYERS
        short_entrance {15, 14}, KEFKAS_TOWER_EXT, {19, 20}, RIGHT
        short_entrance {21, 19}, KEFKAS_TOWER_FIXED_DICE_ROOM, {40, 45}, UP

; ------------------------------------------------------------------------------

; 304: KEFKAS_TOWER_FIXED_DICE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_FIXED_DICE_ROOM
        short_entrance {40, 46}, KEFKAS_TOWER_2_CONVEYERS, {21, 21}, DOWN
        short_entrance {32, 51}, KEFKAS_TOWER_EXT, {11, 33}, DOWN

; ------------------------------------------------------------------------------

; 305: TZEN_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::TZEN_EXT_WOR
        short_entrance {16, 7}, TZEN_COLLAPSING_HOUSE, {123, 60}, UP
        short_entrance {8, 17}, TZEN_ARMOR_SHOP, {56, 51}, UP, SHOW_TITLE
        short_entrance {6, 22}, TZEN_WEAPON_SHOP, {39, 50}, UP, SHOW_TITLE
        short_entrance {28, 18}, TZEN_INN, {18, 57}, UP, SHOW_TITLE
        short_entrance {21, 21}, TZEN_ITEM_SHOP, {34, 20}, UP, SHOW_TITLE
        short_entrance {25, 7}, TZEN_RELIC_SHOP, {81, 21}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 306: TZEN_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::TZEN_EXT_WOB
        short_entrance {8, 17}, TZEN_ARMOR_SHOP, {56, 51}, UP, SHOW_TITLE
        short_entrance {6, 22}, TZEN_WEAPON_SHOP, {39, 50}, UP, SHOW_TITLE
        short_entrance {28, 18}, TZEN_INN, {18, 57}, UP, SHOW_TITLE
        short_entrance {21, 21}, TZEN_ITEM_SHOP, {34, 20}, UP, SHOW_TITLE
        short_entrance {25, 7}, TZEN_RELIC_SHOP, {81, 21}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 307: TZEN_ITEM_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::TZEN_ITEM_SHOP

; ------------------------------------------------------------------------------

; 308: TZEN_INN
        array_label SHORT_ENTRANCE, MAP_PROP::TZEN_INN

; ------------------------------------------------------------------------------

; 309: TZEN_WEAPON_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::TZEN_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 310: TZEN_ARMOR_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::TZEN_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 311: TZEN_COLLAPSING_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::TZEN_COLLAPSING_HOUSE
        short_entrance {102, 53}, TZEN_COLLAPSING_HOUSE, {125, 23}, LEFT
        short_entrance {126, 22}, TZEN_COLLAPSING_HOUSE, {103, 52}, RIGHT

; ------------------------------------------------------------------------------

; 312: TZEN_RELIC_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::TZEN_RELIC_SHOP

; ------------------------------------------------------------------------------

; 313: PHOENIX_CAVE_DOWNSTAIRS
        array_label SHORT_ENTRANCE, MAP_PROP::PHOENIX_CAVE_DOWNSTAIRS
        short_entrance {24, 50}, PHOENIX_CAVE_UPSTAIRS, {24, 54}, UP
        short_entrance {29, 33}, PHOENIX_CAVE_UPSTAIRS, {29, 37}, UP
        short_entrance {46, 46}, PHOENIX_CAVE_UPSTAIRS, {45, 51}, UP
        short_entrance {43, 12}, PHOENIX_CAVE_UPSTAIRS, {42, 23}, UP
        short_entrance {46, 10}, PHOENIX_CAVE_UPSTAIRS, {46, 22}, UP
        short_entrance {49, 12}, PHOENIX_CAVE_UPSTAIRS, {50, 23}, UP
        short_entrance {18, 51}, PHOENIX_CAVE_UPSTAIRS, {16, 51}, UP
        short_entrance {29, 12}, PHOENIX_CAVE_UPSTAIRS, {29, 17}, UP
        short_entrance {23, 7}, PHOENIX_CAVE_UPSTAIRS, {23, 12}, UP
        short_entrance {13, 8}, PHOENIX_CAVE_UPSTAIRS, {11, 13}, UP
        short_entrance {6, 7}, PHOENIX_CAVE_UPSTAIRS, {6, 12}, UP

; ------------------------------------------------------------------------------

; 314: PHOENIX_CAVE_DOWNSTAIRS_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::PHOENIX_CAVE_DOWNSTAIRS_UNUSED
        short_entrance {73, 59}, PHOENIX_CAVE_UPSTAIRS, {13, 8}, DOWN

; ------------------------------------------------------------------------------

; 315: PHOENIX_CAVE_UPSTAIRS
        array_label SHORT_ENTRANCE, MAP_PROP::PHOENIX_CAVE_UPSTAIRS
        short_entrance {35, 59}, PHOENIX_CAVE_ENTRANCE, {8, 6}, DOWN
        short_entrance {24, 55}, PHOENIX_CAVE_DOWNSTAIRS, {24, 51}, DOWN
        short_entrance {29, 38}, PHOENIX_CAVE_DOWNSTAIRS, {29, 34}, DOWN
        short_entrance {45, 52}, PHOENIX_CAVE_DOWNSTAIRS, {46, 47}, DOWN
        short_entrance {42, 24}, PHOENIX_CAVE_DOWNSTAIRS, {43, 13}, DOWN
        short_entrance {46, 23}, PHOENIX_CAVE_DOWNSTAIRS, {46, 11}, DOWN
        short_entrance {50, 24}, PHOENIX_CAVE_DOWNSTAIRS, {49, 13}, DOWN
        short_entrance {29, 18}, PHOENIX_CAVE_DOWNSTAIRS, {29, 13}, DOWN
        short_entrance {23, 13}, PHOENIX_CAVE_DOWNSTAIRS, {23, 8}, DOWN
        short_entrance {11, 14}, PHOENIX_CAVE_DOWNSTAIRS, {13, 9}, DOWN
        short_entrance {16, 52}, PHOENIX_CAVE_DOWNSTAIRS, {18, 52}, DOWN
        short_entrance {6, 13}, PHOENIX_CAVE_DOWNSTAIRS, {6, 8}, DOWN
        short_entrance {13, 6}, PHOENIX_CAVE_DOWNSTAIRS_UNUSED, {73, 58}, UP
        short_entrance {47, 8}, PHOENIX_CAVE_UPSTAIRS_UNUSED, {73, 58}, UP

; ------------------------------------------------------------------------------

; 316: PHOENIX_CAVE_UPSTAIRS_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::PHOENIX_CAVE_UPSTAIRS_UNUSED
        short_entrance {73, 59}, PHOENIX_CAVE_UPSTAIRS, {47, 10}, DOWN

; ------------------------------------------------------------------------------

; 317: CYANS_DREAM_3_STOOGES
        array_label SHORT_ENTRANCE, MAP_PROP::CYANS_DREAM_3_STOOGES
        short_entrance {11, 38}, CYANS_DREAM_3_STOOGES, {24, 43}, DOWN
        short_entrance {9, 44}, CYANS_DREAM_3_STOOGES, {9, 50}, DOWN
        short_entrance {3, 47}, CYANS_DREAM_3_STOOGES, {5, 44}, DOWN
        short_entrance {19, 39}, CYANS_DREAM_3_STOOGES, {5, 44}, DOWN
        short_entrance {12, 48}, CYANS_DREAM_3_STOOGES, {15, 41}, DOWN
        short_entrance {13, 47}, CYANS_DREAM_3_STOOGES, {18, 59}, DOWN
        short_entrance {14, 48}, CYANS_DREAM_3_STOOGES, {24, 43}, DOWN
        short_entrance {23, 41}, CYANS_DREAM_3_STOOGES, {25, 58}, DOWN
        short_entrance {25, 57}, CYANS_DREAM_3_STOOGES, {23, 42}, DOWN
        short_entrance {25, 41}, CYANS_DREAM_3_STOOGES, {27, 47}, DOWN
        short_entrance {22, 46}, CYANS_DREAM_3_STOOGES, {18, 59}, DOWN
        short_entrance {21, 58}, CYANS_DREAM_3_STOOGES, {20, 54}, DOWN
        short_entrance {8, 55}, CYANS_DREAM_3_STOOGES, {46, 47}, DOWN
        short_entrance {46, 46}, CYANS_DREAM_3_STOOGES, {8, 56}, DOWN

; ------------------------------------------------------------------------------

; 318: PHOENIX_CAVE_ENTRANCE
        array_label SHORT_ENTRANCE, MAP_PROP::PHOENIX_CAVE_ENTRANCE
        short_entrance {8, 5}, PHOENIX_CAVE_UPSTAIRS, {35, 58}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 319: CYANS_DREAM_CLIFFS
        array_label SHORT_ENTRANCE, MAP_PROP::CYANS_DREAM_CLIFFS
        short_entrance {6, 7}, CYANS_DREAM_CAVES, {18, 12}, UP
        short_entrance {24, 5}, CYANS_DREAM_CAVES, {22, 24}, UP
        short_entrance {25, 24}, CYANS_DREAM_CAVES, {22, 24}, UP
        short_entrance {25, 25}, CYANS_DREAM_CAVES, {22, 24}, UP

; ------------------------------------------------------------------------------

; 320: CYANS_DREAM_CAVES
        array_label SHORT_ENTRANCE, MAP_PROP::CYANS_DREAM_CAVES
        short_entrance {6, 22}, CYANS_DREAM_CLIFFS, {6, 8}, DOWN
        short_entrance {18, 13}, CYANS_DREAM_CLIFFS, {6, 8}, DOWN
        short_entrance {22, 25}, CYANS_DREAM_CLIFFS, {24, 25}, LEFT

; ------------------------------------------------------------------------------

; 321: PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM
        short_entrance {1, 7}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {58, 8}, LEFT
        short_entrance {1, 8}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {58, 8}, LEFT
        short_entrance {26, 11}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {65, 9}, DOWN

; ------------------------------------------------------------------------------

; 322: PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM
        array_label SHORT_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM
        short_entrance {1, 7}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {90, 8}, LEFT
        short_entrance {1, 8}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {90, 8}, LEFT
        short_entrance {30, 7}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {101, 8}, RIGHT
        short_entrance {30, 8}, PHANTOM_TRAIN_EXT_CYANS_DREAM, {101, 8}, RIGHT

; ------------------------------------------------------------------------------

; 323: ALBROOK_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::ALBROOK_EXT_WOB
        short_entrance {54, 12}, ALBROOK_INN, {58, 56}, UP, SHOW_TITLE
        short_entrance {23, 19}, ALBROOK_WEAPON_SHOP, {4, 55}, UP, SHOW_TITLE
        short_entrance {39, 19}, ALBROOK_ARMOR_SHOP, {101, 23}, UP, SHOW_TITLE
        short_entrance {7, 13}, ALBROOK_ITEM_SHOP, {37, 54}, UP, SHOW_TITLE
        short_entrance {18, 11}, ALBROOK_CAFE_RELIC_SHOP, {8, 26}, UP
        short_entrance {44, 12}, ALBROOK_CAFE_RELIC_SHOP, {37, 30}, UP

; ------------------------------------------------------------------------------

; 324: ALBROOK_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::ALBROOK_EXT_WOR
        short_entrance {54, 12}, ALBROOK_INN, {58, 56}, UP, SHOW_TITLE
        short_entrance {23, 19}, ALBROOK_WEAPON_SHOP, {4, 55}, UP, SHOW_TITLE
        short_entrance {39, 19}, ALBROOK_ARMOR_SHOP, {101, 23}, UP, SHOW_TITLE
        short_entrance {7, 13}, ALBROOK_ITEM_SHOP, {37, 54}, UP, SHOW_TITLE
        short_entrance {18, 11}, ALBROOK_CAFE_RELIC_SHOP, {8, 26}, UP
        short_entrance {44, 12}, ALBROOK_CAFE_RELIC_SHOP, {37, 30}, UP

; ------------------------------------------------------------------------------

; 325: ALBROOK_INN
        array_label SHORT_ENTRANCE, MAP_PROP::ALBROOK_INN

; ------------------------------------------------------------------------------

; 326: ALBROOK_WEAPON_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::ALBROOK_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 327: ALBROOK_ARMOR_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::ALBROOK_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 328: ALBROOK_ITEM_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::ALBROOK_ITEM_SHOP

; ------------------------------------------------------------------------------

; 329: KEFKAS_TOWER_FALL_AFTER_ATMA
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_FALL_AFTER_ATMA
        short_entrance {112, 6}, KEFKAS_TOWER_ATMAS_ROOM, {81, 59}, UP
        short_entrance {109, 8}, KEFKAS_TOWER_PIPE_ROOM, {12, 10}, UP

; ------------------------------------------------------------------------------

; 330: ALBROOK_CAFE_RELIC_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::ALBROOK_CAFE_RELIC_SHOP

; ------------------------------------------------------------------------------

; 331: KEFKAS_TOWER_ATMAS_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_ATMAS_ROOM
        short_entrance {86, 48}, KEFKAS_TOWER_MINERVA_ROOM, {5, 59}, UP

; ------------------------------------------------------------------------------

; 332: ALBROOK_DOCKS
        array_label SHORT_ENTRANCE, MAP_PROP::ALBROOK_DOCKS

; ------------------------------------------------------------------------------

; 333: MAP_333
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_333

; ------------------------------------------------------------------------------

; 334: KEFKAS_TOWER_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_EXT
        short_entrance {18, 20}, KEFKAS_TOWER_2_CONVEYERS, {14, 14}, LEFT
        short_entrance {11, 31}, KEFKAS_TOWER_FIXED_DICE_ROOM, {32, 50}, UP
        short_entrance {7, 48}, KEFKAS_TOWER_SMALL_SWITCH, {81, 7}, RIGHT
        short_entrance {27, 51}, KEFKAS_TOWER_BEFORE_TUBE_ROOM, {57, 54}, UP
        short_entrance {23, 47}, KEFKAS_TOWER_BEFORE_GOLD_DRAGON, {52, 14}, UP
        short_entrance {37, 51}, KEFKAS_TOWER_AFTER_INFERNO, {52, 14}, UP
        short_entrance {17, 50}, KEFKAS_TOWER_SMALL_SWITCH, {89, 7}, LEFT
        short_entrance {29, 36}, KEFKAS_TOWER_LOWER_SWITCH_ROOM, {8, 29}, UP
        short_entrance {39, 27}, KEFKAS_TOWER_MINERVA_ROOM, {15, 52}, LEFT
        short_entrance {18, 35}, KEFKAS_TOWER_PIPE_ROOM, {1, 7}, RIGHT
        short_entrance {43, 37}, KEFKAS_TOWER_AFTER_INFERNO, {29, 57}, UP
        short_entrance {48, 36}, KEFKAS_TOWER_339, {39, 57}, UP
        short_entrance {52, 47}, KEFKAS_TOWER_339, {36, 14}, UP
        short_entrance {27, 22}, KEFKAS_TOWER_AFTER_GUARDIAN, {33, 31}, UP
        short_entrance {30, 11}, KEFKAS_TOWER_BEHIND_POLTERGEIST, {82, 49}, UP

; ------------------------------------------------------------------------------

; 335: KEFKAS_TOWER_GOLD_DRAGONS_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_GOLD_DRAGONS_ROOM
        short_entrance {82, 43}, KEFKAS_TOWER_BEFORE_GOLD_DRAGON, {52, 4}, DOWN
        short_entrance {77, 31}, KEFKAS_TOWER_GODDESS_SKULL_DRAGON, {51, 44}, UP

; ------------------------------------------------------------------------------

; 336: KEFKAS_TOWER_TOP_WITH_COINS
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TOP_WITH_COINS

; ------------------------------------------------------------------------------

; 337: KEFKAS_TOWER_LOWER_SWITCH_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_LOWER_SWITCH_ROOM
        short_entrance {8, 31}, KEFKAS_TOWER_EXT, {29, 38}, DOWN
        short_entrance {8, 4}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {39, 19}, UP
        short_entrance {8, 11}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {39, 19}, UP
        short_entrance {2, 5}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {31, 17}, UP
        short_entrance {4, 5}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {35, 17}, UP
        short_entrance {14, 5}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {47, 17}, UP
        short_entrance {12, 5}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {43, 17}, UP
        short_entrance {5, 26}, KEFKAS_TOWER_GODDESS_SKULL_DRAGON, {55, 40}, UP
        short_entrance {11, 26}, KEFKAS_TOWER_GODDESS_SKULL_DRAGON, {63, 40}, UP

; ------------------------------------------------------------------------------

; 338: KEFKAS_TOWER_MINERVA_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_MINERVA_ROOM
        short_entrance {16, 52}, KEFKAS_TOWER_EXT, {40, 27}, RIGHT
        short_entrance {5, 52}, KEFKAS_TOWER_MINERVA_ROOM, {58, 33}, UP
        short_entrance {5, 60}, KEFKAS_TOWER_ATMAS_ROOM, {86, 49}, DOWN
        short_entrance {58, 34}, KEFKAS_TOWER_MINERVA_ROOM, {5, 54}, DOWN
        short_entrance {53, 29}, KEFKAS_TOWER_PIPE_ROOM, {14, 5}, LEFT

; ------------------------------------------------------------------------------

; 339: KEFKAS_TOWER_339
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_339
        short_entrance {39, 58}, KEFKAS_TOWER_EXT, {48, 38}, DOWN
        short_entrance {37, 44}, KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS, {37, 23}, UP
        short_entrance {36, 15}, KEFKAS_TOWER_EXT, {52, 49}, DOWN
        short_entrance {30, 12}, KEFKAS_TOWER_INFERNO, {11, 19}, LEFT

; ------------------------------------------------------------------------------

; 340: THAMASA_EXT_WOB
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_EXT_WOB
        short_entrance {14, 37}, THAMASA_ARMORY, {10, 47}, UP, SHOW_TITLE
        short_entrance {20, 37}, THAMASA_ARMORY, {23, 47}, UP, SHOW_TITLE
        short_entrance {26, 37}, THAMASA_ITEM_SHOP, {36, 44}, UP, SHOW_TITLE
        short_entrance {40, 30}, THAMASA_RELIC_SHOP, {44, 13}, UP, SHOW_TITLE
        short_entrance {29, 13}, THAMASA_STRAGO_RELMS_HOUSE, {37, 24}, UP
        short_entrance {16, 7}, THAMASA_ELDERS_HOUSE, {60, 42}, UP, SHOW_TITLE
        short_entrance {12, 19}, THAMASA_INN, {23, 23}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 341: THAMASA_EXT_KEFKA_ATTACK
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_EXT_KEFKA_ATTACK
        short_entrance {14, 37}, THAMASA_ARMORY, {10, 47}, UP, SHOW_TITLE
        short_entrance {20, 37}, THAMASA_ARMORY, {23, 47}, UP, SHOW_TITLE
        short_entrance {26, 37}, THAMASA_ITEM_SHOP, {36, 44}, UP, SHOW_TITLE
        short_entrance {40, 30}, THAMASA_RELIC_SHOP, {44, 13}, UP, SHOW_TITLE
        short_entrance {29, 13}, THAMASA_STRAGO_RELMS_HOUSE, {37, 24}, UP
        short_entrance {16, 7}, THAMASA_ELDERS_HOUSE, {60, 42}, UP, SHOW_TITLE
        short_entrance {12, 19}, THAMASA_INN, {23, 23}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 342: THAMASA_EXT_BARAM_CLYDE
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_EXT_BARAM_CLYDE

; ------------------------------------------------------------------------------

; 343: THAMASA_EXT_WOB_FIRST_TIME
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_EXT_WOB_FIRST_TIME
        short_entrance {14, 37}, THAMASA_ARMORY, {10, 47}, UP, SHOW_TITLE
        short_entrance {20, 37}, THAMASA_ARMORY, {23, 47}, UP, SHOW_TITLE
        short_entrance {26, 37}, THAMASA_ITEM_SHOP, {36, 44}, UP, SHOW_TITLE
        short_entrance {40, 30}, THAMASA_RELIC_SHOP, {44, 13}, UP, SHOW_TITLE
        short_entrance {29, 13}, THAMASA_STRAGO_RELMS_HOUSE, {37, 24}, UP
        short_entrance {16, 7}, THAMASA_ELDERS_HOUSE, {60, 42}, UP, SHOW_TITLE
        short_entrance {12, 19}, THAMASA_INN, {23, 23}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 344: THAMASA_EXT_WOR
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_EXT_WOR
        short_entrance {14, 37}, THAMASA_ARMORY, {10, 47}, UP, SHOW_TITLE
        short_entrance {20, 37}, THAMASA_ARMORY, {23, 47}, UP, SHOW_TITLE
        short_entrance {26, 37}, THAMASA_ITEM_SHOP, {36, 44}, UP, SHOW_TITLE
        short_entrance {40, 30}, THAMASA_RELIC_SHOP, {44, 13}, UP, SHOW_TITLE
        short_entrance {29, 13}, THAMASA_STRAGO_RELMS_HOUSE, {37, 24}, UP
        short_entrance {16, 7}, THAMASA_ELDERS_HOUSE, {60, 42}, UP, SHOW_TITLE
        short_entrance {12, 19}, THAMASA_INN, {23, 23}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 345: THAMASA_ARMORY
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_ARMORY
        short_entrance {10, 48}, THAMASA_EXT_WOB_FIRST_TIME, {14, 39}, DOWN
        short_entrance {23, 48}, THAMASA_EXT_WOB_FIRST_TIME, {20, 39}, DOWN

; ------------------------------------------------------------------------------

; 346: THAMASA_INN
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_INN
        short_entrance {23, 24}, THAMASA_EXT_WOB_FIRST_TIME, {12, 21}, DOWN

; ------------------------------------------------------------------------------

; 347: THAMASA_ITEM_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_ITEM_SHOP
        short_entrance {36, 45}, THAMASA_EXT_WOB_FIRST_TIME, {26, 39}, DOWN

; ------------------------------------------------------------------------------

; 348: THAMASA_ELDERS_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_ELDERS_HOUSE
        short_entrance {60, 43}, THAMASA_EXT_WOB_FIRST_TIME, {16, 9}, DOWN

; ------------------------------------------------------------------------------

; 349: THAMASA_STRAGO_RELMS_HOUSE
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_STRAGO_RELMS_HOUSE
        short_entrance {37, 25}, THAMASA_EXT_WOB_FIRST_TIME, {29, 15}, DOWN
        short_entrance {39, 10}, THAMASA_STRAGO_RELMS_HOUSE, {61, 20}, RIGHT
        short_entrance {60, 21}, THAMASA_STRAGO_RELMS_HOUSE, {38, 11}, LEFT

; ------------------------------------------------------------------------------

; 350: THAMASA_RELIC_SHOP
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_RELIC_SHOP
        short_entrance {44, 14}, THAMASA_EXT_WOB_FIRST_TIME, {40, 32}, DOWN

; ------------------------------------------------------------------------------

; 351: THAMASA_BURNING_BUILDING
        array_label SHORT_ENTRANCE, MAP_PROP::THAMASA_BURNING_BUILDING
        short_entrance {4, 3}, THAMASA_BURNING_BUILDING, {4, 38}, UP
        short_entrance {4, 39}, THAMASA_BURNING_BUILDING, {4, 5}, DOWN
        short_entrance {5, 39}, THAMASA_BURNING_BUILDING, {4, 5}, DOWN
        short_entrance {2, 24}, THAMASA_BURNING_BUILDING, {26, 36}, UP
        short_entrance {26, 37}, THAMASA_BURNING_BUILDING, {2, 26}, DOWN
        short_entrance {26, 21}, THAMASA_BURNING_BUILDING, {21, 9}, UP
        short_entrance {21, 10}, THAMASA_BURNING_BUILDING, {26, 23}, DOWN
        short_entrance {23, 3}, THAMASA_BURNING_BUILDING, {46, 27}, UP
        short_entrance {46, 28}, THAMASA_BURNING_BUILDING, {23, 5}, DOWN
        short_entrance {28, 3}, THAMASA_BURNING_BUILDING, {4, 55}, UP
        short_entrance {4, 56}, THAMASA_BURNING_BUILDING, {28, 5}, DOWN
        short_entrance {49, 21}, THAMASA_BURNING_BUILDING, {45, 10}, UP
        short_entrance {45, 11}, THAMASA_BURNING_BUILDING, {49, 23}, DOWN
        short_entrance {43, 21}, THAMASA_BURNING_BUILDING, {21, 54}, UP
        short_entrance {21, 55}, THAMASA_BURNING_BUILDING, {43, 23}, DOWN
        short_entrance {21, 49}, THAMASA_BURNING_BUILDING, {46, 54}, UP
        short_entrance {46, 55}, THAMASA_BURNING_BUILDING, {21, 50}, DOWN

; ------------------------------------------------------------------------------

; 352: KEFKAS_TOWER_TUBE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TUBE_ROOM
        short_entrance {3, 27}, KEFKAS_TOWER_SMALL_SWITCH, {85, 18}, UP
        short_entrance {31, 27}, KEFKAS_TOWER_BEFORE_TUBE_ROOM, {52, 57}, UP

; ------------------------------------------------------------------------------

; 353: CAVE_IN_THE_VELDT
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_IN_THE_VELDT
        short_entrance {33, 62}, PARENT_MAP, {207, 90}, DOWN
        short_entrance {41, 55}, CAVE_IN_THE_VELDT, {13, 32}, RIGHT
        short_entrance {12, 32}, CAVE_IN_THE_VELDT, {40, 55}, LEFT
        short_entrance {14, 18}, CAVE_IN_THE_VELDT, {7, 48}, DOWN
        short_entrance {7, 47}, CAVE_IN_THE_VELDT, {14, 17}, UP
        short_entrance {8, 55}, CAVE_IN_THE_VELDT, {17, 25}, DOWN
        short_entrance {17, 24}, CAVE_IN_THE_VELDT, {8, 54}, UP
        short_entrance {40, 45}, CAVE_IN_THE_VELDT, {13, 25}, RIGHT
        short_entrance {12, 25}, CAVE_IN_THE_VELDT, {39, 45}, LEFT
        short_entrance {23, 52}, CAVE_IN_THE_VELDT, {42, 7}, DOWN
        short_entrance {42, 6}, CAVE_IN_THE_VELDT, {23, 51}, UP
        short_entrance {55, 8}, CAVE_IN_THE_VELDT, {50, 47}, UP
        short_entrance {50, 48}, CAVE_IN_THE_VELDT, {55, 9}, DOWN
        short_entrance {60, 18}, CAVE_IN_THE_VELDT, {52, 53}, RIGHT
        short_entrance {51, 53}, CAVE_IN_THE_VELDT, {59, 18}, LEFT

; ------------------------------------------------------------------------------

; 354: KEFKAS_TOWER_GODDESS_SKULL_DRAGON
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_GODDESS_SKULL_DRAGON
        short_entrance {55, 41}, KEFKAS_TOWER_LOWER_SWITCH_ROOM, {5, 27}, DOWN
        short_entrance {51, 45}, KEFKAS_TOWER_GOLD_DRAGONS_ROOM, {77, 32}, DOWN
        short_entrance {63, 41}, KEFKAS_TOWER_LOWER_SWITCH_ROOM, {11, 27}, DOWN
        short_entrance {67, 45}, KEFKAS_TOWER_GODDESS_SKULL_DRAGON, {87, 32}, DOWN
        short_entrance {12, 45}, KEFKAS_TOWER_GUARDIAN, {18, 11}, DOWN
        short_entrance {82, 43}, KEFKAS_TOWER_AFTER_INFERNO, {52, 4}, DOWN
        short_entrance {87, 31}, KEFKAS_TOWER_GODDESS_SKULL_DRAGON, {67, 44}, UP
        short_entrance {12, 29}, KEFKAS_TOWER_FINAL_SWITCHES, {115, 47}, UP

; ------------------------------------------------------------------------------

; 355: KEFKAS_TOWER_DOOM_UPPER_SWITCH
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_DOOM_UPPER_SWITCH
        short_entrance {64, 21}, KEFKAS_TOWER_GUARDIAN, {6, 11}, DOWN
        short_entrance {31, 8}, KEFKAS_TOWER_GUARDIAN, {6, 15}, UP
        short_entrance {47, 8}, KEFKAS_TOWER_GUARDIAN, {18, 15}, UP
        short_entrance {31, 18}, KEFKAS_TOWER_LOWER_SWITCH_ROOM, {2, 6}, DOWN
        short_entrance {35, 18}, KEFKAS_TOWER_LOWER_SWITCH_ROOM, {4, 6}, DOWN
        short_entrance {47, 18}, KEFKAS_TOWER_LOWER_SWITCH_ROOM, {14, 6}, DOWN
        short_entrance {43, 18}, KEFKAS_TOWER_LOWER_SWITCH_ROOM, {12, 6}, DOWN
        short_entrance {39, 4}, KEFKAS_TOWER_GUARDIAN, {12, 16}, UP
        short_entrance {64, 6}, KEFKAS_TOWER_FINAL_SWITCHES, {103, 48}, UP

; ------------------------------------------------------------------------------

; 356: KEFKAS_TOWER_TOP_AFTER_BATTLE
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TOP_AFTER_BATTLE

; ------------------------------------------------------------------------------

; 357: KEFKAS_TOWER_TOP_BEFORE_BATTLE
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TOP_BEFORE_BATTLE

; ------------------------------------------------------------------------------

; 358: FLOATING_ISLAND_SAVE_POINT
        array_label SHORT_ENTRANCE, MAP_PROP::FLOATING_ISLAND_SAVE_POINT

; ------------------------------------------------------------------------------

; 359: FANATICS_TOWER_2ND_LEVEL
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_2ND_LEVEL
        short_entrance {10, 10}, FANATICS_TOWER_2ND_TREASURE, {7, 12}, UP
        short_entrance {7, 29}, FANATICS_TOWER_1ST_LEVEL, {7, 2}, LEFT
        short_entrance {8, 1}, FANATICS_TOWER_3RD_LEVEL, {8, 28}, RIGHT

; ------------------------------------------------------------------------------

; 360: FANATICS_TOWER_3RD_LEVEL
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_3RD_LEVEL
        short_entrance {10, 10}, FANATICS_TOWER_3RD_TREASURE, {7, 12}, UP
        short_entrance {7, 29}, FANATICS_TOWER_2ND_LEVEL, {7, 2}, LEFT
        short_entrance {8, 1}, FANATICS_TOWER_4TH_LEVEL, {8, 28}, RIGHT

; ------------------------------------------------------------------------------

; 361: FANATICS_TOWER_4TH_LEVEL
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_4TH_LEVEL
        short_entrance {10, 10}, FANATICS_TOWER_4TH_TREASURE, {7, 12}, UP
        short_entrance {7, 29}, FANATICS_TOWER_3RD_LEVEL, {7, 2}, LEFT
        short_entrance {8, 1}, FANATICS_TOWER_TOP, {8, 13}, RIGHT

; ------------------------------------------------------------------------------

; 362: FANATICS_TOWER_BOTTOM
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_BOTTOM
        short_entrance {8, 1}, FANATICS_TOWER_1ST_LEVEL, {8, 28}, RIGHT

; ------------------------------------------------------------------------------

; 363: FANATICS_TOWER_1ST_LEVEL
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_1ST_LEVEL
        short_entrance {10, 13}, FANATICS_TOWER_SECRET_TREASURE, {7, 12}, UP
        short_entrance {10, 10}, FANATICS_TOWER_1ST_TREASURE, {7, 12}, UP
        short_entrance {7, 29}, FANATICS_TOWER_BOTTOM, {7, 2}, LEFT
        short_entrance {8, 1}, FANATICS_TOWER_2ND_LEVEL, {8, 28}, RIGHT

; ------------------------------------------------------------------------------

; 364: FANATICS_TOWER_TOP
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_TOP
        short_entrance {7, 6}, FANATICS_TOWER_TOP_TREASURE, {7, 12}, UP
        short_entrance {7, 14}, FANATICS_TOWER_4TH_LEVEL, {7, 2}, LEFT

; ------------------------------------------------------------------------------

; 365: FANATICS_TOWER_1ST_TREASURE
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_1ST_TREASURE
        short_entrance {7, 13}, FANATICS_TOWER_1ST_LEVEL, {10, 11}, DOWN

; ------------------------------------------------------------------------------

; 366: FANATICS_TOWER_TOP_TREASURE
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_TOP_TREASURE
        short_entrance {7, 13}, FANATICS_TOWER_TOP, {7, 7}, DOWN

; ------------------------------------------------------------------------------

; 367: FANATICS_TOWER_2ND_TREASURE
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_2ND_TREASURE
        short_entrance {7, 13}, FANATICS_TOWER_2ND_LEVEL, {10, 11}, DOWN

; ------------------------------------------------------------------------------

; 368: FANATICS_TOWER_3RD_TREASURE
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_3RD_TREASURE
        short_entrance {7, 13}, FANATICS_TOWER_3RD_LEVEL, {10, 11}, DOWN

; ------------------------------------------------------------------------------

; 369: FANATICS_TOWER_4TH_TREASURE
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_4TH_TREASURE
        short_entrance {7, 13}, FANATICS_TOWER_4TH_LEVEL, {10, 11}, DOWN

; ------------------------------------------------------------------------------

; 370: FANATICS_TOWER_SECRET_TREASURE
        array_label SHORT_ENTRANCE, MAP_PROP::FANATICS_TOWER_SECRET_TREASURE
        short_entrance {7, 13}, FANATICS_TOWER_1ST_LEVEL, {10, 14}, DOWN

; ------------------------------------------------------------------------------

; 371: ESPER_MOUNTAIN_STATUE_CAVE
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_STATUE_CAVE
        short_entrance {10, 9}, ESPER_MOUNTAIN_CAVES, {3, 45}, RIGHT
        short_entrance {19, 14}, ESPER_MOUNTAIN_CAVES, {53, 61}, UP

; ------------------------------------------------------------------------------

; 372: ESPER_MOUNTAIN_EXT_1
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_EXT_1
        short_entrance {15, 40}, ESPER_MOUNTAIN_CAVES, {48, 10}, DOWN
        short_entrance {16, 40}, ESPER_MOUNTAIN_CAVES, {48, 10}, DOWN
        short_entrance {33, 44}, ESPER_MOUNTAIN_CAVES, {43, 26}, RIGHT
        short_entrance {39, 33}, ESPER_MOUNTAIN_CAVES, {51, 46}, LEFT
        short_entrance {50, 16}, ESPER_MOUNTAIN_CAVES, {45, 42}, DOWN
        short_entrance {51, 16}, ESPER_MOUNTAIN_CAVES, {45, 42}, DOWN
        short_entrance {39, 19}, ESPER_MOUNTAIN_CAVES, {16, 9}, DOWN
        short_entrance {40, 19}, ESPER_MOUNTAIN_CAVES, {16, 9}, DOWN

; ------------------------------------------------------------------------------

; 373: ESPER_MOUNTAIN_EXT_2
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_EXT_2
        short_entrance {16, 23}, ESPER_MOUNTAIN_CAVES, {59, 16}, LEFT
        short_entrance {25, 15}, ESPER_MOUNTAIN_CAVES, {42, 62}, UP
        short_entrance {18, 9}, ESPER_MOUNTAIN_CAVES, {33, 50}, RIGHT

; ------------------------------------------------------------------------------

; 374: ESPER_MOUNTAIN_EXT_3
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_EXT_3
        short_entrance {10, 12}, ESPER_MOUNTAIN_CAVES, {36, 42}, DOWN

; ------------------------------------------------------------------------------

; 375: ESPER_MOUNTAIN_CAVES
        array_label SHORT_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_CAVES
        short_entrance {48, 9}, ESPER_MOUNTAIN_EXT_1, {16, 41}, DOWN
        short_entrance {55, 32}, PARENT_MAP, {229, 130}, DOWN
        short_entrance {42, 26}, ESPER_MOUNTAIN_EXT_1, {33, 45}, RIGHT
        short_entrance {60, 16}, ESPER_MOUNTAIN_EXT_2, {15, 23}, LEFT
        short_entrance {42, 63}, ESPER_MOUNTAIN_EXT_2, {24, 15}, LEFT
        short_entrance {53, 62}, ESPER_MOUNTAIN_STATUE_CAVE, {19, 15}, DOWN
        short_entrance {2, 45}, ESPER_MOUNTAIN_STATUE_CAVE, {9, 9}, LEFT
        short_entrance {32, 50}, ESPER_MOUNTAIN_EXT_2, {17, 9}, LEFT
        short_entrance {36, 41}, ESPER_MOUNTAIN_EXT_3, {11, 12}, RIGHT
        short_entrance {52, 46}, ESPER_MOUNTAIN_EXT_1, {40, 33}, RIGHT
        short_entrance {45, 41}, ESPER_MOUNTAIN_EXT_1, {51, 17}, DOWN
        short_entrance {16, 8}, ESPER_MOUNTAIN_EXT_1, {40, 20}, DOWN

; ------------------------------------------------------------------------------

; 376: FLOATING_ISLAND_EXT_START_OF_COLLAPSE
        array_label SHORT_ENTRANCE, MAP_PROP::FLOATING_ISLAND_EXT_START_OF_COLLAPSE

; ------------------------------------------------------------------------------

; 377: IMPERIAL_BASE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::IMPERIAL_BASE_EXT
        short_entrance {13, 18}, IMPERIAL_BASE_INT, {33, 43}, UP
        short_entrance {5, 17}, WORLD_OF_BALANCE, {164, 194}, LEFT
        short_entrance {5, 18}, WORLD_OF_BALANCE, {164, 194}, LEFT

; ------------------------------------------------------------------------------

; 378: IMPERIAL_BASE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::IMPERIAL_BASE_INT
        short_entrance {33, 44}, IMPERIAL_BASE_EXT, {13, 20}, DOWN
        short_entrance {39, 40}, IMPERIAL_BASE_INT, {52, 33}, RIGHT
        short_entrance {51, 32}, IMPERIAL_BASE_INT, {38, 39}, LEFT

; ------------------------------------------------------------------------------

; 379: IMPERIAL_BASE_UNUSED
        array_label SHORT_ENTRANCE, MAP_PROP::IMPERIAL_BASE_UNUSED

; ------------------------------------------------------------------------------

; 380: FLOATING_ISLAND_PARALLAX_ONLY
        array_label SHORT_ENTRANCE, MAP_PROP::FLOATING_ISLAND_PARALLAX_ONLY

; ------------------------------------------------------------------------------

; 381: MAP_381
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_381

; ------------------------------------------------------------------------------

; 382: CAVE_TO_THE_SEALED_GATE_1ST_CAVE
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_1ST_CAVE
        short_entrance {25, 38}, PARENT_MAP, {169, 194}, LEFT
        short_entrance {31, 43}, CAVE_TO_THE_SEALED_GATE_2ND_CAVE, {50, 43}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 383: CAVE_TO_THE_SEALED_GATE_2ND_CAVE
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_2ND_CAVE
        short_entrance {50, 42}, CAVE_TO_THE_SEALED_GATE_1ST_CAVE, {31, 42}, UP
        short_entrance {53, 58}, CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE, {1, 2}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 384: CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        short_entrance {29, 48}, CAVE_TO_THE_SEALED_GATE_2ND_CAVE, {118, 54}, UP, SHOW_TITLE
        short_entrance {4, 36}, CAVE_TO_THE_SEALED_GATE_OTHER_CAVES, {121, 22}, UP
        short_entrance {121, 23}, CAVE_TO_THE_SEALED_GATE_OTHER_CAVES, {4, 37}, DOWN
        short_entrance {26, 7}, CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE, {13, 12}, UP, SHOW_TITLE
        short_entrance {64, 10}, CAVE_TO_THE_SEALED_GATE_SAVE_POINT, {73, 58}, UP
        short_entrance {94, 25}, CAVE_TO_THE_SEALED_GATE_OTHER_CAVES, {90, 58}, UP
        short_entrance {90, 59}, CAVE_TO_THE_SEALED_GATE_OTHER_CAVES, {94, 27}, DOWN

; ------------------------------------------------------------------------------

; 385: CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE
        short_entrance {1, 1}, CAVE_TO_THE_SEALED_GATE_2ND_CAVE, {53, 57}, UP, SHOW_TITLE
        short_entrance {1, 0}, CAVE_TO_THE_SEALED_GATE_2ND_CAVE, {53, 57}, UP, SHOW_TITLE
        short_entrance {13, 13}, CAVE_TO_THE_SEALED_GATE_OTHER_CAVES, {26, 8}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 386: CAVE_TO_THE_SEALED_GATE_SAVE_POINT
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_SAVE_POINT
        short_entrance {73, 59}, CAVE_TO_THE_SEALED_GATE_OTHER_CAVES, {64, 12}, DOWN

; ------------------------------------------------------------------------------

; 387: CAVE_TO_THE_SEALED_GATE_UNUSED_1
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_UNUSED_1

; ------------------------------------------------------------------------------

; 388: CAVE_TO_THE_SEALED_GATE_UNUSED_2
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_UNUSED_2

; ------------------------------------------------------------------------------

; 389: MAP_389
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_389

; ------------------------------------------------------------------------------

; 390: MAP_390
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_390

; ------------------------------------------------------------------------------

; 391: CAVE_TO_THE_SEALED_GATE_GATE
        array_label SHORT_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_GATE
        short_entrance {8, 22}, CAVE_TO_THE_SEALED_GATE_OTHER_CAVES, {10, 27}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 392: JIDOOR_EXT_FLOATING_ISLAND_SHADOW
        array_label SHORT_ENTRANCE, MAP_PROP::JIDOOR_EXT_FLOATING_ISLAND_SHADOW

; ------------------------------------------------------------------------------

; 393: FLOATING_ISLAND_EXT_COLLAPSING
        array_label SHORT_ENTRANCE, MAP_PROP::FLOATING_ISLAND_EXT_COLLAPSING

; ------------------------------------------------------------------------------

; 394: FLOATING_ISLAND_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::FLOATING_ISLAND_EXT

; ------------------------------------------------------------------------------

; 395: MAP_395
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_395

; ------------------------------------------------------------------------------

; 396: SOLITARY_ISLAND_HOUSE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_HOUSE_EXT
        short_entrance {8, 6}, SOLITARY_ISLAND_HOUSE_INT, {100, 45}, UP

; ------------------------------------------------------------------------------

; 397: SOLITARY_ISLAND_HOUSE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_HOUSE_INT
        short_entrance {100, 46}, SOLITARY_ISLAND_HOUSE_EXT, {8, 7}, DOWN

; ------------------------------------------------------------------------------

; 398: SOLITARY_ISLAND_BEACH_FISH
        array_label SHORT_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_BEACH_FISH

; ------------------------------------------------------------------------------

; 399: SOLITARY_ISLAND_CLIFF
        array_label SHORT_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_CLIFF

; ------------------------------------------------------------------------------

; 400: SOLITARY_ISLAND_BEACH_RAFT
        array_label SHORT_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_BEACH_RAFT

; ------------------------------------------------------------------------------

; 401: ANCIENT_CASTLE_CAVE
        array_label SHORT_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_CAVE
        short_entrance {42, 4}, FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON, {35, 37}, DOWN
        short_entrance {43, 26}, ANCIENT_CASTLE_CAVE, {43, 41}, DOWN
        short_entrance {43, 39}, ANCIENT_CASTLE_CAVE, {43, 25}, UP
        short_entrance {50, 26}, ANCIENT_CASTLE_CAVE, {50, 38}, DOWN
        short_entrance {50, 36}, ANCIENT_CASTLE_CAVE, {50, 25}, UP
        short_entrance {58, 26}, ANCIENT_CASTLE_CAVE, {58, 38}, DOWN
        short_entrance {58, 36}, ANCIENT_CASTLE_CAVE, {58, 25}, UP
        short_entrance {19, 16}, ANCIENT_CASTLE_SAVE_POINT_CAVE, {22, 43}, DOWN

; ------------------------------------------------------------------------------

; 402: ANCIENT_CASTLE_SAVE_POINT_CAVE
        array_label SHORT_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_SAVE_POINT_CAVE
        short_entrance {22, 42}, ANCIENT_CASTLE_CAVE, {19, 15}, UP
        short_entrance {15, 41}, ANCIENT_CASTLE_EXT, {16, 45}, UP

; ------------------------------------------------------------------------------

; 403: SOLITARY_ISLAND_BEACH
        array_label SHORT_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_BEACH

; ------------------------------------------------------------------------------

; 404: EBOTS_ROCK_TELEPORT_CAVES
        array_label SHORT_ENTRANCE, MAP_PROP::EBOTS_ROCK_TELEPORT_CAVES

; ------------------------------------------------------------------------------

; 405: EBOTS_ROCK_OTHER_CAVES
        array_label SHORT_ENTRANCE, MAP_PROP::EBOTS_ROCK_OTHER_CAVES

; ------------------------------------------------------------------------------

; 406: ANCIENT_CASTLE_INT
        array_label SHORT_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_INT
        short_entrance {8, 22}, ANCIENT_CASTLE_EXT, {9, 11}, DOWN
        short_entrance {10, 22}, ANCIENT_CASTLE_EXT, {11, 11}, DOWN
        short_entrance {55, 12}, ANCIENT_CASTLE_EXT, {19, 13}, DOWN
        short_entrance {15, 14}, ANCIENT_CASTLE_INT, {24, 13}, DOWN
        short_entrance {54, 28}, ANCIENT_CASTLE_INT, {38, 9}, DOWN
        short_entrance {45, 56}, ANCIENT_CASTLE_INT, {35, 51}, LEFT
        short_entrance {42, 20}, ANCIENT_CASTLE_LIBRARY_BASEMENT, {25, 42}, DOWN
        short_entrance {38, 7}, ANCIENT_CASTLE_INT, {54, 27}, UP
        short_entrance {24, 12}, ANCIENT_CASTLE_INT, {15, 13}, UP

; ------------------------------------------------------------------------------

; 407: ANCIENT_CASTLE_EXT
        array_label SHORT_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_EXT
        short_entrance {9, 10}, ANCIENT_CASTLE_INT, {8, 21}, UP
        short_entrance {11, 10}, ANCIENT_CASTLE_INT, {10, 21}, UP
        short_entrance {15, 10}, ANCIENT_CASTLE_INT, {10, 46}, UP
        short_entrance {19, 11}, ANCIENT_CASTLE_INT, {55, 11}, UP

; ------------------------------------------------------------------------------

; 408: ANCIENT_CASTLE_LIBRARY_BASEMENT
        array_label SHORT_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_LIBRARY_BASEMENT
        short_entrance {25, 41}, ANCIENT_CASTLE_INT, {42, 19}, UP
        short_entrance {36, 52}, ANCIENT_CASTLE_LIBRARY_BASEMENT, {46, 57}, RIGHT
        short_entrance {45, 56}, ANCIENT_CASTLE_LIBRARY_BASEMENT, {35, 51}, LEFT

; ------------------------------------------------------------------------------

; 409: KEFKAS_TOWER_PIPE_ROOM
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_PIPE_ROOM
        short_entrance {15, 5}, KEFKAS_TOWER_MINERVA_ROOM, {54, 29}, RIGHT
        short_entrance {0, 7}, KEFKAS_TOWER_EXT, {17, 35}, LEFT
        short_entrance {12, 15}, KEFKAS_TOWER_FALL_AFTER_ATMA, {109, 9}, DOWN

; ------------------------------------------------------------------------------

; 410: KEFKAS_TOWER_INFERNO
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_INFERNO
        short_entrance {29, 28}, KEFKAS_TOWER_AFTER_INFERNO, {29, 47}, DOWN
        short_entrance {43, 25}, KEFKAS_TOWER_INFERNO, {30, 37}, DOWN
        short_entrance {48, 28}, KEFKAS_TOWER_INFERNO, {36, 38}, DOWN
        short_entrance {30, 36}, KEFKAS_TOWER_INFERNO, {43, 23}, UP
        short_entrance {36, 37}, KEFKAS_TOWER_INFERNO, {48, 27}, UP
        short_entrance {30, 47}, KEFKAS_TOWER_INFERNO, {3, 15}, DOWN
        short_entrance {36, 47}, KEFKAS_TOWER_INFERNO, {8, 11}, DOWN
        short_entrance {3, 14}, KEFKAS_TOWER_INFERNO, {30, 46}, UP
        short_entrance {8, 10}, KEFKAS_TOWER_INFERNO, {36, 46}, UP
        short_entrance {12, 19}, KEFKAS_TOWER_339, {31, 12}, RIGHT

; ------------------------------------------------------------------------------

; 411: KEFKAS_TOWER_FINAL_SWITCHES
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_FINAL_SWITCHES
        short_entrance {103, 49}, KEFKAS_TOWER_DOOM_UPPER_SWITCH, {64, 7}, DOWN
        short_entrance {109, 46}, KEFKAS_TOWER_AFTER_GUARDIAN, {36, 27}, DOWN
        short_entrance {115, 48}, KEFKAS_TOWER_GODDESS_SKULL_DRAGON, {12, 31}, DOWN

; ------------------------------------------------------------------------------

; 412: KEFKAS_TOWER_BEHIND_POLTERGEIST
        array_label SHORT_ENTRANCE, MAP_PROP::KEFKAS_TOWER_BEHIND_POLTERGEIST
        short_entrance {82, 50}, KEFKAS_TOWER_EXT, {30, 13}, UP

; ------------------------------------------------------------------------------

; 413: COLOSSEUM
        array_label SHORT_ENTRANCE, MAP_PROP::COLOSSEUM
        short_entrance {18, 2}, COLOSSEUM, {4, 10}, UP
        short_entrance {28, 2}, COLOSSEUM, {48, 20}, UP
        short_entrance {4, 11}, COLOSSEUM, {18, 4}, DOWN
        short_entrance {48, 21}, COLOSSEUM, {28, 4}, DOWN

; ------------------------------------------------------------------------------

; 414: MAP_414
        array_label SHORT_ENTRANCE, MAP_PROP::MAP_414

; ------------------------------------------------------------------------------

; 415:
        array_label SHORT_ENTRANCE, 415

; ------------------------------------------------------------------------------

; 416:
        array_label SHORT_ENTRANCE, 416

; ------------------------------------------------------------------------------

; 417:
        array_label SHORT_ENTRANCE, 417

; ------------------------------------------------------------------------------

; 418:
        array_label SHORT_ENTRANCE, 418

; ------------------------------------------------------------------------------

; 419:
        array_label SHORT_ENTRANCE, 419

; ------------------------------------------------------------------------------

; 420:
        array_label SHORT_ENTRANCE, 420

; ------------------------------------------------------------------------------

; 421:
        array_label SHORT_ENTRANCE, 421

; ------------------------------------------------------------------------------

; 422:
        array_label SHORT_ENTRANCE, 422

; ------------------------------------------------------------------------------

; 423:
        array_label SHORT_ENTRANCE, 423

; ------------------------------------------------------------------------------

; 424:
        array_label SHORT_ENTRANCE, 424

; ------------------------------------------------------------------------------

; 425:
        array_label SHORT_ENTRANCE, 425

; ------------------------------------------------------------------------------

; 426:
        array_label SHORT_ENTRANCE, 426

; ------------------------------------------------------------------------------

; 427:
        array_label SHORT_ENTRANCE, 427

; ------------------------------------------------------------------------------

; 428:
        array_label SHORT_ENTRANCE, 428

; ------------------------------------------------------------------------------

; 429:
        array_label SHORT_ENTRANCE, 429

; ------------------------------------------------------------------------------

; 430:
        array_label SHORT_ENTRANCE, 430

; ------------------------------------------------------------------------------

; 431:
        array_label SHORT_ENTRANCE, 431

; ------------------------------------------------------------------------------

; 432:
        array_label SHORT_ENTRANCE, 432

; ------------------------------------------------------------------------------

; 433:
        array_label SHORT_ENTRANCE, 433

; ------------------------------------------------------------------------------

; 434:
        array_label SHORT_ENTRANCE, 434

; ------------------------------------------------------------------------------

; 435:
        array_label SHORT_ENTRANCE, 435

; ------------------------------------------------------------------------------

; 436:
        array_label SHORT_ENTRANCE, 436

; ------------------------------------------------------------------------------

; 437:
        array_label SHORT_ENTRANCE, 437

; ------------------------------------------------------------------------------

; 438:
        array_label SHORT_ENTRANCE, 438

; ------------------------------------------------------------------------------

; 439:
        array_label SHORT_ENTRANCE, 439

; ------------------------------------------------------------------------------

; 440:
        array_label SHORT_ENTRANCE, 440

; ------------------------------------------------------------------------------

; 441:
        array_label SHORT_ENTRANCE, 441

; ------------------------------------------------------------------------------

; 442:
        array_label SHORT_ENTRANCE, 442

; ------------------------------------------------------------------------------

; 443:
        array_label SHORT_ENTRANCE, 443

; ------------------------------------------------------------------------------

; 444:
        array_label SHORT_ENTRANCE, 444

; ------------------------------------------------------------------------------

; 445:
        array_label SHORT_ENTRANCE, 445

; ------------------------------------------------------------------------------

; 446:
        array_label SHORT_ENTRANCE, 446

; ------------------------------------------------------------------------------

; 447:
        array_label SHORT_ENTRANCE, 447

; ------------------------------------------------------------------------------

; 448:
        array_label SHORT_ENTRANCE, 448

; ------------------------------------------------------------------------------

; 449:
        array_label SHORT_ENTRANCE, 449

; ------------------------------------------------------------------------------

; 450:
        array_label SHORT_ENTRANCE, 450

; ------------------------------------------------------------------------------

; 451:
        array_label SHORT_ENTRANCE, 451

; ------------------------------------------------------------------------------

; 452:
        array_label SHORT_ENTRANCE, 452

; ------------------------------------------------------------------------------

; 453:
        array_label SHORT_ENTRANCE, 453

; ------------------------------------------------------------------------------

; 454:
        array_label SHORT_ENTRANCE, 454

; ------------------------------------------------------------------------------

; 455:
        array_label SHORT_ENTRANCE, 455

; ------------------------------------------------------------------------------

; 456:
        array_label SHORT_ENTRANCE, 456

; ------------------------------------------------------------------------------

; 457:
        array_label SHORT_ENTRANCE, 457

; ------------------------------------------------------------------------------

; 458:
        array_label SHORT_ENTRANCE, 458

; ------------------------------------------------------------------------------

; 459:
        array_label SHORT_ENTRANCE, 459

; ------------------------------------------------------------------------------

; 460:
        array_label SHORT_ENTRANCE, 460

; ------------------------------------------------------------------------------

; 461:
        array_label SHORT_ENTRANCE, 461

; ------------------------------------------------------------------------------

; 462:
        array_label SHORT_ENTRANCE, 462

; ------------------------------------------------------------------------------

; 463:
        array_label SHORT_ENTRANCE, 463

; ------------------------------------------------------------------------------

; 464:
        array_label SHORT_ENTRANCE, 464

; ------------------------------------------------------------------------------

; 465:
        array_label SHORT_ENTRANCE, 465

; ------------------------------------------------------------------------------

; 466:
        array_label SHORT_ENTRANCE, 466

; ------------------------------------------------------------------------------

; 467:
        array_label SHORT_ENTRANCE, 467

; ------------------------------------------------------------------------------

; 468:
        array_label SHORT_ENTRANCE, 468

; ------------------------------------------------------------------------------

; 469:
        array_label SHORT_ENTRANCE, 469

; ------------------------------------------------------------------------------

; 470:
        array_label SHORT_ENTRANCE, 470

; ------------------------------------------------------------------------------

; 471:
        array_label SHORT_ENTRANCE, 471

; ------------------------------------------------------------------------------

; 472:
        array_label SHORT_ENTRANCE, 472

; ------------------------------------------------------------------------------

; 473:
        array_label SHORT_ENTRANCE, 473

; ------------------------------------------------------------------------------

; 474:
        array_label SHORT_ENTRANCE, 474

; ------------------------------------------------------------------------------

; 475:
        array_label SHORT_ENTRANCE, 475

; ------------------------------------------------------------------------------

; 476:
        array_label SHORT_ENTRANCE, 476

; ------------------------------------------------------------------------------

; 477:
        array_label SHORT_ENTRANCE, 477

; ------------------------------------------------------------------------------

; 478:
        array_label SHORT_ENTRANCE, 478

; ------------------------------------------------------------------------------

; 479:
        array_label SHORT_ENTRANCE, 479

; ------------------------------------------------------------------------------

; 480:
        array_label SHORT_ENTRANCE, 480

; ------------------------------------------------------------------------------

; 481:
        array_label SHORT_ENTRANCE, 481

; ------------------------------------------------------------------------------

; 482:
        array_label SHORT_ENTRANCE, 482

; ------------------------------------------------------------------------------

; 483:
        array_label SHORT_ENTRANCE, 483

; ------------------------------------------------------------------------------

; 484:
        array_label SHORT_ENTRANCE, 484

; ------------------------------------------------------------------------------

; 485:
        array_label SHORT_ENTRANCE, 485

; ------------------------------------------------------------------------------

; 486:
        array_label SHORT_ENTRANCE, 486

; ------------------------------------------------------------------------------

; 487:
        array_label SHORT_ENTRANCE, 487

; ------------------------------------------------------------------------------

; 488:
        array_label SHORT_ENTRANCE, 488

; ------------------------------------------------------------------------------

; 489:
        array_label SHORT_ENTRANCE, 489

; ------------------------------------------------------------------------------

; 490:
        array_label SHORT_ENTRANCE, 490

; ------------------------------------------------------------------------------

; 491:
        array_label SHORT_ENTRANCE, 491

; ------------------------------------------------------------------------------

; 492:
        array_label SHORT_ENTRANCE, 492

; ------------------------------------------------------------------------------

; 493:
        array_label SHORT_ENTRANCE, 493

; ------------------------------------------------------------------------------

; 494:
        array_label SHORT_ENTRANCE, 494

; ------------------------------------------------------------------------------

; 495:
        array_label SHORT_ENTRANCE, 495

; ------------------------------------------------------------------------------

; 496:
        array_label SHORT_ENTRANCE, 496

; ------------------------------------------------------------------------------

; 497:
        array_label SHORT_ENTRANCE, 497

; ------------------------------------------------------------------------------

; 498:
        array_label SHORT_ENTRANCE, 498

; ------------------------------------------------------------------------------

; 499:
        array_label SHORT_ENTRANCE, 499

; ------------------------------------------------------------------------------

; 500:
        array_label SHORT_ENTRANCE, 500

; ------------------------------------------------------------------------------

; 501:
        array_label SHORT_ENTRANCE, 501

; ------------------------------------------------------------------------------

; 502:
        array_label SHORT_ENTRANCE, 502

; ------------------------------------------------------------------------------

; 503:
        array_label SHORT_ENTRANCE, 503

; ------------------------------------------------------------------------------

; 504:
        array_label SHORT_ENTRANCE, 504

; ------------------------------------------------------------------------------

; 505:
        array_label SHORT_ENTRANCE, 505

; ------------------------------------------------------------------------------

; 506:
        array_label SHORT_ENTRANCE, 506

; ------------------------------------------------------------------------------

; 507:
        array_label SHORT_ENTRANCE, 507

; ------------------------------------------------------------------------------

; 508:
        array_label SHORT_ENTRANCE, 508

; ------------------------------------------------------------------------------

; 509:
        array_label SHORT_ENTRANCE, 509

; ------------------------------------------------------------------------------

; 510:
        array_label SHORT_ENTRANCE, 510

; ------------------------------------------------------------------------------

; 511:
        array_label SHORT_ENTRANCE, 511

; ------------------------------------------------------------------------------

        SHORT_ENTRANCE::END = *
        end_fixed_block

; ------------------------------------------------------------------------------

.delmac _pos_xy
.delmac short_entrance
