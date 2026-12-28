.include "long_entrance.inc"

.enum LONG_ENTRANCE_FLAGS
        SET_PARENT = $0200
        Z_UPPER = $0400
        SHOW_TITLE = $0800
        UP = $0000
        RIGHT = $1000
        DOWN = $2000
        LEFT = $3000
.endenum

        _long_entrance_width .set 0
        _long_entrance_height .set 0

.mac _long_pos size_var, aa
        .local begin
        .local end
        ; look for "%d..%d"
        .if .tcount({aa}) = 4 .and .xmatch(.mid(1, 2, {aa}), ..)
                begin = .left(1, {aa})
                end = .right(1, {aa})
        .else
                begin = aa
                end = aa
        .endif
        size_var .set (end - begin)
        .byte begin
.endmac

.mac _long_pos_xy xx, yy
        _long_pos _long_entrance_width, {xx}
        _long_pos _long_entrance_height, {yy}
        .if _long_entrance_width <> 0
                .assert _long_entrance_height = 0, error, "Invalid entrance trigger length"
                .byte _long_entrance_width
        .elseif _long_entrance_height <> 0
                .byte _long_entrance_height | $80
        .else
                .byte 0
        .endif
.endmac

.mac _pos_xy xx, yy
        .byte xx, yy
.endmac

; src_xy can be {x1..x2, y} for a horizontal trigger or {x, y1..y2} for
; a vertical trigger, but not {x1..x2, y1..y2}.
.mac long_entrance src_xy, map_id, dest_xy, facing_dir, flags
        _long_pos_xy src_xy
        make_bitmask .word, MAP_PROP::map_id, LONG_ENTRANCE_FLAGS, facing_dir, flags
        _pos_xy dest_xy
.endmac

; ------------------------------------------------------------------------------

; ed/f480
.segment "long_entrance"

LongEntrancePtrs:
        ptr_tbl LONG_ENTRANCE
        end_ptr LONG_ENTRANCE

; ed/f882
LongEntrance:

; ------------------------------------------------------------------------------

; 0: WORLD_OF_BALANCE
        array_label LONG_ENTRANCE, MAP_PROP::WORLD_OF_BALANCE

; ------------------------------------------------------------------------------

; 1: WORLD_OF_RUIN
        array_label LONG_ENTRANCE, MAP_PROP::WORLD_OF_RUIN

; ------------------------------------------------------------------------------

; 2: SERPENT_TRENCH
        array_label LONG_ENTRANCE, MAP_PROP::SERPENT_TRENCH

; ------------------------------------------------------------------------------

; 3: EMPTY
        array_label LONG_ENTRANCE, MAP_PROP::EMPTY

; ------------------------------------------------------------------------------

; 4: SHADOWS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 5: MOG_NARRATION
        array_label LONG_ENTRANCE, MAP_PROP::MOG_NARRATION

; ------------------------------------------------------------------------------

; 6: BLACKJACK_EXT
        array_label LONG_ENTRANCE, MAP_PROP::BLACKJACK_EXT

; ------------------------------------------------------------------------------

; 7: BLACKJACK_INT
        array_label LONG_ENTRANCE, MAP_PROP::BLACKJACK_INT

; ------------------------------------------------------------------------------

; 8: BLACKJACK_PARLOR
        array_label LONG_ENTRANCE, MAP_PROP::BLACKJACK_PARLOR

; ------------------------------------------------------------------------------

; 9: THREE_SCENARIOS
        array_label LONG_ENTRANCE, MAP_PROP::THREE_SCENARIOS

; ------------------------------------------------------------------------------

; 10: BLACKJACK_EXT_CUTSCENES
        array_label LONG_ENTRANCE, MAP_PROP::BLACKJACK_EXT_CUTSCENES

; ------------------------------------------------------------------------------

; 11: FALCON_EXT
        array_label LONG_ENTRANCE, MAP_PROP::FALCON_EXT

; ------------------------------------------------------------------------------

; 12: FALCON_INT
        array_label LONG_ENTRANCE, MAP_PROP::FALCON_INT

; ------------------------------------------------------------------------------

; 13: BLACKJACK_EXT_CRASHING
        array_label LONG_ENTRANCE, MAP_PROP::BLACKJACK_EXT_CRASHING

; ------------------------------------------------------------------------------

; 14: CHOC_STABLE_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::CHOC_STABLE_EXT_WOB
        long_entrance {7..9, 7}, CHOC_STABLE_INT, {88, 46}, UP
        long_entrance {0..15, 14}, PARENT_MAP, {0, 0}, DOWN

; ------------------------------------------------------------------------------

; 15: CHOC_STABLE_INT
        array_label LONG_ENTRANCE, MAP_PROP::CHOC_STABLE_INT
        long_entrance {87..89, 47}, CHOC_STABLE_EXT_WOB, {8, 9}, DOWN

; ------------------------------------------------------------------------------

; 16: CHOC_STABLE_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::CHOC_STABLE_EXT_WOR
        long_entrance {7..9, 7}, CHOC_STABLE_INT, {88, 46}, UP
        long_entrance {0..15, 14}, PARENT_MAP, {0, 0}, DOWN

; ------------------------------------------------------------------------------

; 17: FALCON_EXT_CUTSCENES
        array_label LONG_ENTRANCE, MAP_PROP::FALCON_EXT_CUTSCENES

; ------------------------------------------------------------------------------

; 18: NARSHE_MOUNTAIN_INTRO
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_MOUNTAIN_INTRO

; ------------------------------------------------------------------------------

; 19: NARSHE_SOUTH_EXT_INTRO
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_SOUTH_EXT_INTRO
        long_entrance {35..40, 1}, NARSHE_NORTH_EXT_INTRO, {26, 52}, UP

; ------------------------------------------------------------------------------

; 20: NARSHE_SOUTH_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_SOUTH_EXT_WOB
        long_entrance {0..43, 62}, PARENT_MAP, {83, 36}, DOWN
        long_entrance {34..40, 1}, NARSHE_NORTH_EXT_WOB, {26, 50}, UP

; ------------------------------------------------------------------------------

; 21: NARSHE_NORTH_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_NORTH_EXT_WOB
        long_entrance {23..29, 52}, NARSHE_SOUTH_EXT_WOB, {38, 2}, DOWN
        long_entrance {30..32, 20}, NARSHE_TRITOCHS_CAVE_WOB, {108, 59}, UP
        long_entrance {34..38, 1}, NARSHE_HILLS_MAZE_WOB, {19, 39}, UP

; ------------------------------------------------------------------------------

; 22: NARSHE_HILLS_MAZE_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_HILLS_MAZE_WOB
        long_entrance {16..20, 41}, NARSHE_NORTH_EXT_WOB, {36, 2}, DOWN
        long_entrance {18..22, 1}, NARSHE_CLIFFS_WOB, {25, 31}, UP

; ------------------------------------------------------------------------------

; 23: NARSHE_CLIFFS_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_CLIFFS_WOB
        long_entrance {23..27, 32}, NARSHE_HILLS_MAZE_WOB, {20, 2}, DOWN

; ------------------------------------------------------------------------------

; 24: NARSHE_WEAPON_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 25: NARSHE_ARMOR_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 26: NARSHE_ITEM_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_ITEM_SHOP

; ------------------------------------------------------------------------------

; 27: NARSHE_RELIC_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_RELIC_SHOP

; ------------------------------------------------------------------------------

; 28: NARSHE_INN
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_INN

; ------------------------------------------------------------------------------

; 29: NARSHE_CAFE
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_CAFE

; ------------------------------------------------------------------------------

; 30: NARSHE_OTHER_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_OTHER_ROOMS

; ------------------------------------------------------------------------------

; 31: NARSHE_CHOCOBO_STABLE
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_CHOCOBO_STABLE

; ------------------------------------------------------------------------------

; 32: NARSHE_SOUTH_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_SOUTH_EXT_WOR
        long_entrance {15..43, 62}, PARENT_MAP, {83, 36}, DOWN
        long_entrance {35..39, 1}, NARSHE_NORTH_EXT_WOR, {26, 50}, UP

; ------------------------------------------------------------------------------

; 33: NARSHE_NORTH_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_NORTH_EXT_WOR
        long_entrance {23..29, 52}, NARSHE_SOUTH_EXT_WOR, {38, 2}, DOWN
        long_entrance {30..32, 20}, NARSHE_NORTH_CAVES_WOR, {108, 59}, UP
        long_entrance {33..38, 1}, NARSHE_HILLS_MAZE_WOR, {19, 39}, UP

; ------------------------------------------------------------------------------

; 34: NARSHE_HILLS_MAZE_WOR
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_HILLS_MAZE_WOR
        long_entrance {16..20, 41}, NARSHE_NORTH_EXT_WOR, {36, 2}, DOWN
        long_entrance {18..22, 1}, NARSHE_CLIFFS_WOR, {25, 30}, UP

; ------------------------------------------------------------------------------

; 35: NARSHE_CLIFFS_WOR
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_CLIFFS_WOR
        long_entrance {23..27, 32}, NARSHE_HILLS_MAZE_WOR, {20, 2}, DOWN

; ------------------------------------------------------------------------------

; 36: NARSHE_NORTH_CAVES_WOR
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_NORTH_CAVES_WOR
        long_entrance {111..113, 29}, NARSHE_NORTH_CAVES_WOR, {73, 60}, UP

; ------------------------------------------------------------------------------

; 37: NARSHE_3_PARTY_CAVE_WOR
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_3_PARTY_CAVE_WOR

; ------------------------------------------------------------------------------

; 38: NARSHE_SOUTH_CAVES_WOR
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_SOUTH_CAVES_WOR

; ------------------------------------------------------------------------------

; 39: NARSHE_NORTH_EXT_INTRO
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_NORTH_EXT_INTRO
        long_entrance {30..32, 20}, NARSHE_WHELK_CAVE_INTRO, {38, 33}, UP
        long_entrance {23..29, 53}, NARSHE_SOUTH_EXT_INTRO, {38, 2}, DOWN

; ------------------------------------------------------------------------------

; 40: NARSHE_CAVES_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_CAVES_UNUSED

; ------------------------------------------------------------------------------

; 41: NARSHE_WHELK_CAVE_INTRO
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_WHELK_CAVE_INTRO
        long_entrance {41..43, 4}, NARSHE_TRITOCHS_CAVE_INTRO, {86, 28}, UP

; ------------------------------------------------------------------------------

; 42: NARSHE_TRITOCHS_CAVE_INTRO
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_TRITOCHS_CAVE_INTRO

; ------------------------------------------------------------------------------

; 43: NARSHE_TRITOCHS_CAVE_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_TRITOCHS_CAVE_WOB
        long_entrance {111..113, 29}, NARSHE_TRITOCHS_CAVE_WOB, {73, 60}, UP

; ------------------------------------------------------------------------------

; 44: NARSHE_MOOGLE_CAVE_WOR
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_MOOGLE_CAVE_WOR

; ------------------------------------------------------------------------------

; 45: MAP_45
        array_label LONG_ENTRANCE, MAP_PROP::MAP_45

; ------------------------------------------------------------------------------

; 46: MAP_46
        array_label LONG_ENTRANCE, MAP_PROP::MAP_46

; ------------------------------------------------------------------------------

; 47: SOUTH_FIGARO_EXT_SNEAKING_OUT
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_EXT_SNEAKING_OUT

; ------------------------------------------------------------------------------

; 48: NARSHE_CAVE_TO_CHECKPOINT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_CAVE_TO_CHECKPOINT_WOB

; ------------------------------------------------------------------------------

; 49: NARSHE_CHECKPOINT_CAVE_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_CHECKPOINT_CAVE_WOB

; ------------------------------------------------------------------------------

; 50: NARSHE_SOUTH_CAVES_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_SOUTH_CAVES_WOB

; ------------------------------------------------------------------------------

; 51: NARSHE_3_PARTY_CAVE_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_3_PARTY_CAVE_WOB

; ------------------------------------------------------------------------------

; 52: NARSHE_MOOGLE_CAVE_WOB
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_MOOGLE_CAVE_WOB

; ------------------------------------------------------------------------------

; 53: CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL

; ------------------------------------------------------------------------------

; 54: FIGARO_CASTLE_SUBMERGING
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_SUBMERGING

; ------------------------------------------------------------------------------

; 55: FIGARO_CASTLE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_EXT
        long_entrance {0..63, 43}, PARENT_MAP, {65, 77}, DOWN
        long_entrance {54, 0..47}, PARENT_MAP, {66, 76}, RIGHT
        long_entrance {0..63, 0}, PARENT_MAP, {64, 75}, UP
        long_entrance {0, 0..47}, PARENT_MAP, {63, 76}, LEFT

; ------------------------------------------------------------------------------

; 56: FIGARO_CASTLE_DESERT
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_DESERT

; ------------------------------------------------------------------------------

; 57: FIGARO_CASTLE_WEST_TOWER
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_WEST_TOWER

; ------------------------------------------------------------------------------

; 58: FIGARO_CASTLE_THRONE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_THRONE_ROOM
        long_entrance {101..103, 56}, FIGARO_CASTLE_OTHER_ROOMS, {27, 15}, DOWN

; ------------------------------------------------------------------------------

; 59: FIGARO_CASTLE_OTHER_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_OTHER_ROOMS

; ------------------------------------------------------------------------------

; 60: FIGARO_CASTLE_LIBRARY
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_LIBRARY

; ------------------------------------------------------------------------------

; 61: FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON

; ------------------------------------------------------------------------------

; 62: FIGARO_CASTLE_UPPER_BASEMENT
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_UPPER_BASEMENT

; ------------------------------------------------------------------------------

; 63: FIGARO_CASTLE_LOWER_BASEMENT
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_LOWER_BASEMENT

; ------------------------------------------------------------------------------

; 64: FIGARO_CASTLE_ENGINE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_ENGINE_ROOM

; ------------------------------------------------------------------------------

; 65: FIGARO_CASTLE_TREASURY
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_TREASURY

; ------------------------------------------------------------------------------

; 66: FIGARO_CASTLE_BASEMENT_TREASURE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_BASEMENT_TREASURE_ROOM

; ------------------------------------------------------------------------------

; 67: FIGARO_CASTLE_NIGHT
        array_label LONG_ENTRANCE, MAP_PROP::FIGARO_CASTLE_NIGHT

; ------------------------------------------------------------------------------

; 68: CAVE_TO_SOUTH_FIGARO_WOR
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOR

; ------------------------------------------------------------------------------

; 69: CAVE_TO_SOUTH_FIGARO_WOB_2
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOB_2

; ------------------------------------------------------------------------------

; 70: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2

; ------------------------------------------------------------------------------

; 71: CAVE_TO_SOUTH_FIGARO_OUTSIDE
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_OUTSIDE
        long_entrance {5..23, 56}, WORLD_OF_BALANCE, {73, 94}, DOWN

; ------------------------------------------------------------------------------

; 72: CAVE_TO_SOUTH_FIGARO_WOB_1
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOB_1

; ------------------------------------------------------------------------------

; 73: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1

; ------------------------------------------------------------------------------

; 74: SOUTH_FIGARO_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_EXT_WOR
        long_entrance {0, 0..47}, PARENT_MAP, {84, 112}, LEFT
        long_entrance {56, 0..47}, PARENT_MAP, {87, 112}, RIGHT
        long_entrance {0..63, 1}, PARENT_MAP, {85, 111}, UP
        long_entrance {18..20, 55}, SOUTH_FIGARO_DOCKS, {9, 2}, DOWN
        long_entrance {8..10, 32}, SOUTH_FIGARO_CHOCOBO_STABLE, {88, 46}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 75: SOUTH_FIGARO_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_EXT_WOB
        long_entrance {0, 0..47}, PARENT_MAP, {84, 112}, LEFT
        long_entrance {56, 0..47}, PARENT_MAP, {87, 112}, RIGHT
        long_entrance {0..63, 1}, PARENT_MAP, {85, 111}, UP
        long_entrance {18..20, 55}, SOUTH_FIGARO_DOCKS, {9, 2}, DOWN
        long_entrance {8..10, 32}, SOUTH_FIGARO_CHOCOBO_STABLE, {88, 46}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 76: SOUTH_FIGARO_INN_RELIC_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_INN_RELIC_SHOP

; ------------------------------------------------------------------------------

; 77: SOUTH_FIGARO_ARSENAL
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_ARSENAL

; ------------------------------------------------------------------------------

; 78: SOUTH_FIGARO_CAFE
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_CAFE

; ------------------------------------------------------------------------------

; 79: SOUTH_FIGARO_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_UNUSED

; ------------------------------------------------------------------------------

; 80: SOUTH_FIGARO_CHOCOBO_STABLE
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_CHOCOBO_STABLE
        long_entrance {87..89, 47}, SOUTH_FIGARO_EXT_WOB, {9, 33}, DOWN

; ------------------------------------------------------------------------------

; 81: SOUTH_FIGARO_RICH_MANS_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_RICH_MANS_HOUSE

; ------------------------------------------------------------------------------

; 82: SOUTH_FIGARO_INT_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_INT_UNUSED

; ------------------------------------------------------------------------------

; 83: SOUTH_FIGARO_BASEMENT
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_BASEMENT

; ------------------------------------------------------------------------------

; 84: SOUTH_FIGARO_CLOCK_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_CLOCK_ROOM

; ------------------------------------------------------------------------------

; 85: SOUTH_FIGARO_ITEM_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_ITEM_SHOP

; ------------------------------------------------------------------------------

; 86: SOUTH_FIGARO_OTHER_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_OTHER_ROOMS

; ------------------------------------------------------------------------------

; 87: SOUTH_FIGARO_ESCAPE_TUNNEL
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_ESCAPE_TUNNEL

; ------------------------------------------------------------------------------

; 88: SOUTH_FIGARO_BASEMENT_SAVE_POINT
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_BASEMENT_SAVE_POINT

; ------------------------------------------------------------------------------

; 89: SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS

; ------------------------------------------------------------------------------

; 90: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR

; ------------------------------------------------------------------------------

; 91: SOUTH_FIGARO_DOCKS
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_DOCKS
        long_entrance {7..9, 1}, SOUTH_FIGARO_EXT_WOB, {19, 54}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 92: CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE

; ------------------------------------------------------------------------------

; 93: SABINS_HOUSE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::SABINS_HOUSE_EXT
        long_entrance {0..15, 15}, PARENT_MAP, {90, 100}, DOWN

; ------------------------------------------------------------------------------

; 94: SABINS_HOUSE_INT
        array_label LONG_ENTRANCE, MAP_PROP::SABINS_HOUSE_INT

; ------------------------------------------------------------------------------

; 95: MT_KOLTS_ENTRANCE
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_ENTRANCE
        long_entrance {0..27, 37}, WORLD_OF_BALANCE, {102, 101}, DOWN

; ------------------------------------------------------------------------------

; 96: MT_KOLTS_LOWER_EXT
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_LOWER_EXT
        long_entrance {12, 8..9}, MT_KOLTS_BACK_SIDE_EXT, {51, 46}, RIGHT

; ------------------------------------------------------------------------------

; 97: MT_KOLTS_UPPER_EXT
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_UPPER_EXT

; ------------------------------------------------------------------------------

; 98: MT_KOLTS_VARGAS_AREA
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_VARGAS_AREA

; ------------------------------------------------------------------------------

; 99: MT_KOLTS_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_UNUSED

; ------------------------------------------------------------------------------

; 100: MT_KOLTS_INT
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_INT

; ------------------------------------------------------------------------------

; 101: MT_KOLTS_EXIT
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_EXIT
        long_entrance {10..11, 48}, MT_KOLTS_INT, {17, 58}, UP
        long_entrance {5..23, 57}, WORLD_OF_BALANCE, {98, 93}, DOWN

; ------------------------------------------------------------------------------

; 102: MT_KOLTS_BACK_SIDE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_BACK_SIDE_EXT
        long_entrance {50, 46..47}, MT_KOLTS_LOWER_EXT, {11, 8}, LEFT

; ------------------------------------------------------------------------------

; 103: MT_KOLTS_SAVE_POINT
        array_label LONG_ENTRANCE, MAP_PROP::MT_KOLTS_SAVE_POINT

; ------------------------------------------------------------------------------

; 104: NARSHE_BEGINNERS_HOUSE_MAIN
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_BEGINNERS_HOUSE_MAIN

; ------------------------------------------------------------------------------

; 105: NARSHE_BEGINNERS_HOUSE_LEFT
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_BEGINNERS_HOUSE_LEFT

; ------------------------------------------------------------------------------

; 106: NARSHE_BEGINNERS_HOUSE_MIDDLE
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_BEGINNERS_HOUSE_MIDDLE

; ------------------------------------------------------------------------------

; 107: NARSHE_BEGINNERS_HOUSE_RIGHT
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_BEGINNERS_HOUSE_RIGHT

; ------------------------------------------------------------------------------

; 108: RETURNERS_HIDEOUT_ENTRANCE
        array_label LONG_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_ENTRANCE
        long_entrance {10..11, 48}, RETURNERS_HIDEOUT_MAIN_ROOM, {9, 29}, UP, SHOW_TITLE
        long_entrance {6..23, 57}, WORLD_OF_BALANCE, {104, 65}, DOWN, SHOW_TITLE

; ------------------------------------------------------------------------------

; 109: RETURNERS_HIDEOUT_MAIN_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_MAIN_ROOM

; ------------------------------------------------------------------------------

; 110: RETURNERS_HIDEOUT_OTHER_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_OTHER_ROOMS

; ------------------------------------------------------------------------------

; 111: RETURNERS_HIDEOUT_INN
        array_label LONG_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_INN

; ------------------------------------------------------------------------------

; 112: RETURNERS_HIDEOUT_TUNNEL_TO_RIVER
        array_label LONG_ENTRANCE, MAP_PROP::RETURNERS_HIDEOUT_TUNNEL_TO_RIVER

; ------------------------------------------------------------------------------

; 113: LETE_RIVER_EXT
        array_label LONG_ENTRANCE, MAP_PROP::LETE_RIVER_EXT
        long_entrance {30..31, 49}, RETURNERS_HIDEOUT_TUNNEL_TO_RIVER, {8, 59}, UP

; ------------------------------------------------------------------------------

; 114: LETE_RIVER_INT
        array_label LONG_ENTRANCE, MAP_PROP::LETE_RIVER_INT

; ------------------------------------------------------------------------------

; 115: CRAZY_OLD_MANS_HOUSE_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::CRAZY_OLD_MANS_HOUSE_EXT_WOB
        long_entrance {0..15, 15}, PARENT_MAP, {165, 36}, DOWN

; ------------------------------------------------------------------------------

; 116: CRAZY_OLD_MANS_HOUSE_INT
        array_label LONG_ENTRANCE, MAP_PROP::CRAZY_OLD_MANS_HOUSE_INT

; ------------------------------------------------------------------------------

; 117: IMPERIAL_CAMP_ON_FOOT
        array_label LONG_ENTRANCE, MAP_PROP::IMPERIAL_CAMP_ON_FOOT
        long_entrance {16..47, 0}, WORLD_OF_BALANCE, {179, 70}, UP

; ------------------------------------------------------------------------------

; 118: MAP_118
        array_label LONG_ENTRANCE, MAP_PROP::MAP_118

; ------------------------------------------------------------------------------

; 119: IMPERIAL_CAMP_MAGITEK_ARMOR
        array_label LONG_ENTRANCE, MAP_PROP::IMPERIAL_CAMP_MAGITEK_ARMOR

; ------------------------------------------------------------------------------

; 120: DOMA_CASTLE_EXT_IMPERIAL_SIEGE
        array_label LONG_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_IMPERIAL_SIEGE

; ------------------------------------------------------------------------------

; 121: DOMA_CASTLE_EXT_POISONING
        array_label LONG_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_POISONING
        long_entrance {16..47, 63}, PARENT_MAP, {156, 85}, DOWN

; ------------------------------------------------------------------------------

; 122: MAP_122
        array_label LONG_ENTRANCE, MAP_PROP::MAP_122

; ------------------------------------------------------------------------------

; 123: DOMA_CASTLE_INT
        array_label LONG_ENTRANCE, MAP_PROP::DOMA_CASTLE_INT

; ------------------------------------------------------------------------------

; 124: DOMA_CASTLE_CYANS_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::DOMA_CASTLE_CYANS_ROOM

; ------------------------------------------------------------------------------

; 125: DOMA_CASTLE_EXT_CYANS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_CYANS_DREAM

; ------------------------------------------------------------------------------

; 126: DOMA_CASTLE_INT_CYANS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::DOMA_CASTLE_INT_CYANS_DREAM

; ------------------------------------------------------------------------------

; 127: DUNCANS_HOUSE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::DUNCANS_HOUSE_EXT
        long_entrance {0..15, 15}, PARENT_MAP, {140, 20}, DOWN

; ------------------------------------------------------------------------------

; 128: DUNCANS_HOUSE_INT
        array_label LONG_ENTRANCE, MAP_PROP::DUNCANS_HOUSE_INT

; ------------------------------------------------------------------------------

; 129: MOUNTAINTOP_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::MOUNTAINTOP_ENDING

; ------------------------------------------------------------------------------

; 130: PHANTOM_FOREST_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_FOREST_ENDING

; ------------------------------------------------------------------------------

; 131: CRAZY_OLD_MANS_HOUSE_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::CRAZY_OLD_MANS_HOUSE_EXT_WOR
        long_entrance {0..15, 15}, PARENT_MAP, {165, 36}, DOWN

; ------------------------------------------------------------------------------

; 132: PHANTOM_FOREST_MAIN_AREA
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_FOREST_MAIN_AREA
        long_entrance {0, 0..15}, WORLD_OF_BALANCE, {178, 81}, UP

; ------------------------------------------------------------------------------

; 133: PHANTOM_FOREST_RECOVERY_SPRING
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_FOREST_RECOVERY_SPRING

; ------------------------------------------------------------------------------

; 134: PHANTOM_FOREST_FORK
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_FOREST_FORK

; ------------------------------------------------------------------------------

; 135: PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN

; ------------------------------------------------------------------------------

; 136: MOUNTAIN_WATERFALL_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::MOUNTAIN_WATERFALL_ENDING

; ------------------------------------------------------------------------------

; 137: PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES

; ------------------------------------------------------------------------------

; 138: PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF

; ------------------------------------------------------------------------------

; 139: PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON

; ------------------------------------------------------------------------------

; 140: PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON

; ------------------------------------------------------------------------------

; 141: PHANTOM_TRAIN_EXT_FRONT_CARS
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_EXT_FRONT_CARS

; ------------------------------------------------------------------------------

; 142: PHANTOM_TRAIN_EXT_REAR_CARS
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_EXT_REAR_CARS

; ------------------------------------------------------------------------------

; 143: PHANTOM_TRAIN_EXT_CYANS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_EXT_CYANS_DREAM

; ------------------------------------------------------------------------------

; 144: PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM

; ------------------------------------------------------------------------------

; 145: PHANTOM_TRAIN_SEATING_CARS
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_SEATING_CARS

; ------------------------------------------------------------------------------

; 146: PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS

; ------------------------------------------------------------------------------

; 147: PHANTOM_TRAIN_DINING_CAR
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_DINING_CAR

; ------------------------------------------------------------------------------

; 148: MOBLIZ_EXT_LIGHT_OF_JUDGEMENT
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_EXT_LIGHT_OF_JUDGEMENT

; ------------------------------------------------------------------------------

; 149: PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH

; ------------------------------------------------------------------------------

; 150: MOBLIZ_CAVE_2
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_CAVE_2

; ------------------------------------------------------------------------------

; 151: PHANTOM_TRAIN_HALLWAY
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_HALLWAY

; ------------------------------------------------------------------------------

; 152: PHANTOM_TRAIN_CABOOSE
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_CABOOSE

; ------------------------------------------------------------------------------

; 153: PHANTOM_TRAIN_SMALL_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_SMALL_ROOMS

; ------------------------------------------------------------------------------

; 154: MOBLIZ_CAVE_1
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_CAVE_1

; ------------------------------------------------------------------------------

; 155: BAREN_FALLS_INT
        array_label LONG_ENTRANCE, MAP_PROP::BAREN_FALLS_INT

; ------------------------------------------------------------------------------

; 156: BAREN_FALLS_EXT
        array_label LONG_ENTRANCE, MAP_PROP::BAREN_FALLS_EXT
        long_entrance {8..22, 21}, BAREN_FALLS_INT, {10, 5}, DOWN

; ------------------------------------------------------------------------------

; 157: MOBLIZ_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_EXT_WOB
        long_entrance {0..31, 42}, PARENT_MAP, {220, 116}, DOWN
        long_entrance {32, 41..43}, PARENT_MAP, {220, 116}, RIGHT

; ------------------------------------------------------------------------------

; 158: MOBLIZ_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_EXT_WOR
        long_entrance {32, 16..31}, PARENT_MAP, {237, 123}, RIGHT
        long_entrance {21..32, 31}, PARENT_MAP, {237, 136}, DOWN

; ------------------------------------------------------------------------------

; 159: BAREN_FALLS_RIVERBANK
        array_label LONG_ENTRANCE, MAP_PROP::BAREN_FALLS_RIVERBANK
        long_entrance {0..15, 14}, WORLD_OF_BALANCE, {192, 105}, DOWN
        long_entrance {15, 0..15}, WORLD_OF_BALANCE, {192, 105}, RIGHT

; ------------------------------------------------------------------------------

; 160: MOBLIZ_INN
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_INN

; ------------------------------------------------------------------------------

; 161: MOBLIZ_ARSENAL
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_ARSENAL

; ------------------------------------------------------------------------------

; 162: MOBLIZ_RELIC_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_RELIC_SHOP

; ------------------------------------------------------------------------------

; 163: MOBLIZ_MAIL_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_MAIL_HOUSE

; ------------------------------------------------------------------------------

; 164: MOBLIZ_ITEM_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_ITEM_SHOP

; ------------------------------------------------------------------------------

; 165: MOBLIZ_OTHER_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_OTHER_ROOMS

; ------------------------------------------------------------------------------

; 166: BAREN_FALLS_ENTRANCE
        array_label LONG_ENTRANCE, MAP_PROP::BAREN_FALLS_ENTRANCE
        long_entrance {3..15, 15}, WORLD_OF_BALANCE, {185, 94}, DOWN
        long_entrance {7..8, 4}, BAREN_FALLS_INT, {11, 11}, UP

; ------------------------------------------------------------------------------

; 167: CRESCENT_MOUNTAIN_INT
        array_label LONG_ENTRANCE, MAP_PROP::CRESCENT_MOUNTAIN_INT

; ------------------------------------------------------------------------------

; 168: CRESCENT_MOUNTAIN_EXT
        array_label LONG_ENTRANCE, MAP_PROP::CRESCENT_MOUNTAIN_EXT
        long_entrance {8..9, 8}, CRESCENT_MOUNTAIN_INT, {25, 25}, UP

; ------------------------------------------------------------------------------

; 169: NIKEAH_EXT
        array_label LONG_ENTRANCE, MAP_PROP::NIKEAH_EXT
        long_entrance {0, 0..63}, PARENT_MAP, {116, 61}, LEFT
        long_entrance {31, 0..47}, PARENT_MAP, {119, 61}, RIGHT
        long_entrance {13..15, 63}, NIKEAH_DOCKS, {17, 2}, DOWN
        long_entrance {23..25, 20}, NIKEAH_CHOCOBO_STABLE, {88, 46}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 170: BAREN_FALLS_RIVERBANK_SHADOWS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::BAREN_FALLS_RIVERBANK_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 171: NIKEAH_INN
        array_label LONG_ENTRANCE, MAP_PROP::NIKEAH_INN

; ------------------------------------------------------------------------------

; 172: NIKEAH_CAFE
        array_label LONG_ENTRANCE, MAP_PROP::NIKEAH_CAFE

; ------------------------------------------------------------------------------

; 173: NIKEAH_CHOCOBO_STABLE
        array_label LONG_ENTRANCE, MAP_PROP::NIKEAH_CHOCOBO_STABLE
        long_entrance {87..89, 47}, NIKEAH_EXT, {24, 21}, DOWN

; ------------------------------------------------------------------------------

; 174: PHANTOM_FOREST_SHADOWS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_FOREST_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 175: SERPENT_TRENCH_CAVES
        array_label LONG_ENTRANCE, MAP_PROP::SERPENT_TRENCH_CAVES

; ------------------------------------------------------------------------------

; 176: MT_ZOZO_BRIDGE
        array_label LONG_ENTRANCE, MAP_PROP::MT_ZOZO_BRIDGE

; ------------------------------------------------------------------------------

; 177: MT_ZOZO_TREASURE_CLIFF
        array_label LONG_ENTRANCE, MAP_PROP::MT_ZOZO_TREASURE_CLIFF

; ------------------------------------------------------------------------------

; 178: MT_ZOZO_CLIFF_TO_CYANS_CAVE
        array_label LONG_ENTRANCE, MAP_PROP::MT_ZOZO_CLIFF_TO_CYANS_CAVE

; ------------------------------------------------------------------------------

; 179: MT_ZOZO_INT
        array_label LONG_ENTRANCE, MAP_PROP::MT_ZOZO_INT

; ------------------------------------------------------------------------------

; 180: MT_ZOZO_CYANS_CAVE
        array_label LONG_ENTRANCE, MAP_PROP::MT_ZOZO_CYANS_CAVE

; ------------------------------------------------------------------------------

; 181: MT_ZOZO_CYANS_CLIFF
        array_label LONG_ENTRANCE, MAP_PROP::MT_ZOZO_CYANS_CLIFF
        long_entrance {8..22, 21}, MT_ZOZO_CYANS_CAVE, {43, 55}, LEFT

; ------------------------------------------------------------------------------

; 182: THAMASA_EXT_SHADOWS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_EXT_SHADOWS_DREAM

; ------------------------------------------------------------------------------

; 183: MOBLIZ_CAVE_1_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_CAVE_1_ENDING

; ------------------------------------------------------------------------------

; 184: MOBLIZ_EXT_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::MOBLIZ_EXT_ENDING

; ------------------------------------------------------------------------------

; 185: COLOSSEUM_GUYS_HOUSE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::COLOSSEUM_GUYS_HOUSE_EXT
        long_entrance {1..15, 15}, PARENT_MAP, {33, 10}, DOWN
        long_entrance {15, 8..15}, PARENT_MAP, {34, 9}, RIGHT
        long_entrance {0, 8..15}, PARENT_MAP, {33, 9}, LEFT

; ------------------------------------------------------------------------------

; 186: COLOSSEUM_GUYS_HOUSE_INT
        array_label LONG_ENTRANCE, MAP_PROP::COLOSSEUM_GUYS_HOUSE_INT

; ------------------------------------------------------------------------------

; 187: NIKEAH_DOCKS
        array_label LONG_ENTRANCE, MAP_PROP::NIKEAH_DOCKS
        long_entrance {16..18, 1}, NIKEAH_EXT, {14, 61}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 188: KOHLINGEN_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::KOHLINGEN_EXT_WOB
        long_entrance {1..31, 31}, PARENT_MAP, {27, 41}, DOWN
        long_entrance {0, 8..31}, PARENT_MAP, {26, 40}, LEFT

; ------------------------------------------------------------------------------

; 189: KOHLINGEN_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::KOHLINGEN_EXT_WOR
        long_entrance {1..31, 31}, PARENT_MAP, {38, 46}, DOWN
        long_entrance {0, 8..31}, PARENT_MAP, {37, 45}, LEFT

; ------------------------------------------------------------------------------

; 190: LETE_RIVER_EXT_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::LETE_RIVER_EXT_ENDING

; ------------------------------------------------------------------------------

; 191: KOHLINGEN_INN
        array_label LONG_ENTRANCE, MAP_PROP::KOHLINGEN_INN

; ------------------------------------------------------------------------------

; 192: KOHLINGEN_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::KOHLINGEN_UNUSED

; ------------------------------------------------------------------------------

; 193: KOHLINGEN_UNUSED_ARSENAL
        array_label LONG_ENTRANCE, MAP_PROP::KOHLINGEN_UNUSED_ARSENAL

; ------------------------------------------------------------------------------

; 194: KOHLINGEN_GENERAL_STORE
        array_label LONG_ENTRANCE, MAP_PROP::KOHLINGEN_GENERAL_STORE

; ------------------------------------------------------------------------------

; 195: KOHLINGEN_CRAZY_MANS_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::KOHLINGEN_CRAZY_MANS_HOUSE

; ------------------------------------------------------------------------------

; 196: MARANDA_LOLAS_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::MARANDA_LOLAS_HOUSE

; ------------------------------------------------------------------------------

; 197: KOHLINGEN_RACHELS_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::KOHLINGEN_RACHELS_HOUSE

; ------------------------------------------------------------------------------

; 198: JIDOOR_EXT
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_EXT
        long_entrance {0..31, 63}, PARENT_MAP, {27, 132}, DOWN
        long_entrance {0, 0..63}, PARENT_MAP, {25, 131}, LEFT
        long_entrance {32, 0..63}, PARENT_MAP, {29, 131}, RIGHT
        long_entrance {23..25, 54}, JIDOOR_CHOCOBO_STABLE, {88, 46}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 199: MAP_199
        array_label LONG_ENTRANCE, MAP_PROP::MAP_199

; ------------------------------------------------------------------------------

; 200: JIDOOR_AUCTION_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_AUCTION_HOUSE

; ------------------------------------------------------------------------------

; 201: JIDOOR_ITEM_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_ITEM_SHOP

; ------------------------------------------------------------------------------

; 202: JIDOOR_RELIC_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_RELIC_SHOP

; ------------------------------------------------------------------------------

; 203: JIDOOR_ARMOR_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 204: JIDOOR_WEAPON_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 205: JIDOOR_CHOCOBO_STABLE
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_CHOCOBO_STABLE
        long_entrance {87..89, 47}, JIDOOR_EXT, {24, 55}, DOWN

; ------------------------------------------------------------------------------

; 206: JIDOOR_INN
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_INN

; ------------------------------------------------------------------------------

; 207: JIDOOR_OWZERS_BASEMENT
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_OWZERS_BASEMENT

; ------------------------------------------------------------------------------

; 208: JIDOOR_CHADARNOOKS
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_CHADARNOOKS

; ------------------------------------------------------------------------------

; 209: JIDOOR_OWZERS_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_OWZERS_HOUSE

; ------------------------------------------------------------------------------

; 210: DOMA_CASTLE_EXT_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_ENDING

; ------------------------------------------------------------------------------

; 211: NARSHE_CLIFFS_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::NARSHE_CLIFFS_ENDING

; ------------------------------------------------------------------------------

; 212: GOGOS_CAVE_BRIDGES_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::GOGOS_CAVE_BRIDGES_ENDING

; ------------------------------------------------------------------------------

; 213: CRESCENT_MOUNTAIN_INT_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::CRESCENT_MOUNTAIN_INT_ENDING

; ------------------------------------------------------------------------------

; 214: MT_ZOZO_BRIDGE_DARILL_FLASHBACK
        array_label LONG_ENTRANCE, MAP_PROP::MT_ZOZO_BRIDGE_DARILL_FLASHBACK

; ------------------------------------------------------------------------------

; 215: BLANK_FALCON_FLYING_OFF
        array_label LONG_ENTRANCE, MAP_PROP::BLANK_FALCON_FLYING_OFF

; ------------------------------------------------------------------------------

; 216: ESPER_WORLD_DOORS_CLOSING
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_WORLD_DOORS_CLOSING

; ------------------------------------------------------------------------------

; 217: ESPER_WORLD_EXT
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_WORLD_EXT
        long_entrance {38..39, 46}, ESPER_WORLD_INT, {18, 32}, UP
        long_entrance {22..24, 19}, ESPER_WORLD_INT, {36, 14}, UP
        long_entrance {25..27, 41}, ESPER_WORLD_INT, {5, 15}, UP
        long_entrance {45..47, 29}, ESPER_WORLD_INT, {6, 54}, UP
        long_entrance {54..56, 24}, ESPER_WORLD_INT, {41, 55}, UP
        long_entrance {32..33, 6}, ESPER_WORLD_CAVE_TO_EXIT, {56, 49}, UP

; ------------------------------------------------------------------------------

; 218: ESPER_WORLD_CAVE_TO_EXIT
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_WORLD_CAVE_TO_EXIT

; ------------------------------------------------------------------------------

; 219: ESPER_WORLD_INT
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_WORLD_INT

; ------------------------------------------------------------------------------

; 220: SOUTH_FIGARO_DOCKS_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::SOUTH_FIGARO_DOCKS_UNUSED

; ------------------------------------------------------------------------------

; 221: ZOZO_EXT
        array_label LONG_ENTRANCE, MAP_PROP::ZOZO_EXT
        long_entrance {63, 32..63}, PARENT_MAP, {23, 92}, RIGHT

; ------------------------------------------------------------------------------

; 222: MAP_222
        array_label LONG_ENTRANCE, MAP_PROP::MAP_222

; ------------------------------------------------------------------------------

; 223: MAP_223
        array_label LONG_ENTRANCE, MAP_PROP::MAP_223

; ------------------------------------------------------------------------------

; 224: MAP_224
        array_label LONG_ENTRANCE, MAP_PROP::MAP_224

; ------------------------------------------------------------------------------

; 225: ZOZO_INT
        array_label LONG_ENTRANCE, MAP_PROP::ZOZO_INT

; ------------------------------------------------------------------------------

; 226: ZOZO_RAMUH
        array_label LONG_ENTRANCE, MAP_PROP::ZOZO_RAMUH
        long_entrance {81..83, 38}, ZOZO_EXT, {33, 10}, DOWN

; ------------------------------------------------------------------------------

; 227: MAP_227
        array_label LONG_ENTRANCE, MAP_PROP::MAP_227

; ------------------------------------------------------------------------------

; 228: MAP_228
        array_label LONG_ENTRANCE, MAP_PROP::MAP_228

; ------------------------------------------------------------------------------

; 229: MAP_229
        array_label LONG_ENTRANCE, MAP_PROP::MAP_229

; ------------------------------------------------------------------------------

; 230: MAP_230
        array_label LONG_ENTRANCE, MAP_PROP::MAP_230

; ------------------------------------------------------------------------------

; 231: OPERA_HOUSE_THEATER_WOR
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_THEATER_WOR

; ------------------------------------------------------------------------------

; 232: OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA

; ------------------------------------------------------------------------------

; 233: OPERA_HOUSE_STAGE_FIGHT_SCENE
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_STAGE_FIGHT_SCENE

; ------------------------------------------------------------------------------

; 234: OPERA_HOUSE_STAGE_INTRO
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_STAGE_INTRO

; ------------------------------------------------------------------------------

; 235: OPERA_HOUSE_STAGE_CATWALK
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_STAGE_CATWALK

; ------------------------------------------------------------------------------

; 236: OPERA_HOUSE_CASTLE
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_CASTLE

; ------------------------------------------------------------------------------

; 237: OPERA_HOUSE_LOBBY
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_LOBBY

; ------------------------------------------------------------------------------

; 238: OPERA_HOUSE_BACKSTAGE_DURING_OPERA
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_BACKSTAGE_DURING_OPERA

; ------------------------------------------------------------------------------

; 239: OPERA_HOUSE_STAGE_LIGHTS_OUT
        array_label LONG_ENTRANCE, MAP_PROP::OPERA_HOUSE_STAGE_LIGHTS_OUT

; ------------------------------------------------------------------------------

; 240: VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE
        long_entrance {57..59, 2}, MAGITEK_FACTORY_UPPER, {28, 8}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 241: VECTOR_UPPER_CASTLE_EXT_CRANES
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_UPPER_CASTLE_EXT_CRANES

; ------------------------------------------------------------------------------

; 242: VECTOR_TOWN_EXT
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_TOWN_EXT
        long_entrance {28..30, 1}, VECTOR_LOWER_CASTLE_EXT, {15, 29}, UP, SHOW_TITLE
        long_entrance {30..42, 63}, PARENT_MAP, {120, 188}, DOWN
        long_entrance {57..59, 2}, MAGITEK_FACTORY_UPPER, {28, 8}, UP, SHOW_TITLE

; ------------------------------------------------------------------------------

; 243: VECTOR_LOWER_CASTLE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_LOWER_CASTLE_EXT

; ------------------------------------------------------------------------------

; 244: VECTOR_UPPER_CASTLE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_UPPER_CASTLE_EXT

; ------------------------------------------------------------------------------

; 245: VECTOR_INN
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_INN

; ------------------------------------------------------------------------------

; 246: VECTOR_WEAPON_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 247: VECTOR_CAFE
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_CAFE

; ------------------------------------------------------------------------------

; 248: VECTOR_ARMOR_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 249: VECTOR_TINY_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_TINY_HOUSE

; ------------------------------------------------------------------------------

; 250: VECTOR_CASTLE_INT
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_CASTLE_INT
        long_entrance {22..24, 34}, VECTOR_LOWER_CASTLE_EXT, {15, 10}, DOWN
        long_entrance {111..113, 62}, VECTOR_UPPER_CASTLE_EXT, {18, 13}, DOWN
        long_entrance {53..55, 35}, VECTOR_CASTLE_INT, {23, 11}, DOWN

; ------------------------------------------------------------------------------

; 251: VECTOR_CASTLE_DINING_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_CASTLE_DINING_ROOM
        long_entrance {79..81, 27}, VECTOR_CASTLE_INT, {53, 11}, DOWN

; ------------------------------------------------------------------------------

; 252: VECTOR_CASTLE_BARRACKS
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_CASTLE_BARRACKS

; ------------------------------------------------------------------------------

; 253: VECTOR_TOWN_EXT_ON_FIRE
        array_label LONG_ENTRANCE, MAP_PROP::VECTOR_TOWN_EXT_ON_FIRE
        long_entrance {28..30, 1}, VECTOR_LOWER_CASTLE_EXT, {15, 29}, UP, SHOW_TITLE
        long_entrance {30..42, 63}, PARENT_MAP, {120, 188}, DOWN

; ------------------------------------------------------------------------------

; 254: MAP_254
        array_label LONG_ENTRANCE, MAP_PROP::MAP_254

; ------------------------------------------------------------------------------

; 255: MAP_255
        array_label LONG_ENTRANCE, MAP_PROP::MAP_255

; ------------------------------------------------------------------------------

; 256: MAP_256
        array_label LONG_ENTRANCE, MAP_PROP::MAP_256

; ------------------------------------------------------------------------------

; 257: MAP_257
        array_label LONG_ENTRANCE, MAP_PROP::MAP_257

; ------------------------------------------------------------------------------

; 258: MAP_258
        array_label LONG_ENTRANCE, MAP_PROP::MAP_258

; ------------------------------------------------------------------------------

; 259: MAP_259
        array_label LONG_ENTRANCE, MAP_PROP::MAP_259

; ------------------------------------------------------------------------------

; 260: MAP_260
        array_label LONG_ENTRANCE, MAP_PROP::MAP_260

; ------------------------------------------------------------------------------

; 261: MAP_261
        array_label LONG_ENTRANCE, MAP_PROP::MAP_261

; ------------------------------------------------------------------------------

; 262: MAGITEK_FACTORY_UPPER
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_UPPER
        long_entrance {15..16, 60}, MAGITEK_FACTORY_LOWER, {15, 9}, DOWN

; ------------------------------------------------------------------------------

; 263: MAGITEK_FACTORY_LOWER
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_LOWER
        long_entrance {18..19, 5}, MAGITEK_FACTORY_UPPER, {11, 61}, UP

; ------------------------------------------------------------------------------

; 264: MAGITEK_FACTORY_GARBAGE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_GARBAGE_ROOM

; ------------------------------------------------------------------------------

; 265: MAGITEK_FACTORY_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_UNUSED

; ------------------------------------------------------------------------------

; 266: MAGITEK_RESEARCH_FACILITY_ELEVATOR
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_ELEVATOR

; ------------------------------------------------------------------------------

; 267: KEFKAS_TOWER_STAIRWAY_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_STAIRWAY_UNUSED

; ------------------------------------------------------------------------------

; 268: KEFKAS_TOWER_TUBE_ROOM_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TUBE_ROOM_ENDING

; ------------------------------------------------------------------------------

; 269: MAGITEK_RESEARCH_FACILITY_STAIRWAY
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_STAIRWAY

; ------------------------------------------------------------------------------

; 270: MAGITEK_FACTORY_SAVE_POINT
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_FACTORY_SAVE_POINT

; ------------------------------------------------------------------------------

; 271: MAGITEK_RESEARCH_FACILITY_TUBE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_TUBE_ROOM

; ------------------------------------------------------------------------------

; 272: MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM

; ------------------------------------------------------------------------------

; 273: MAGITEK_RESEARCH_FACILITY_NUMBER_024
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_NUMBER_024

; ------------------------------------------------------------------------------

; 274: MAGITEK_RESEARCH_FACILITY_ESPER_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::MAGITEK_RESEARCH_FACILITY_ESPER_ROOM

; ------------------------------------------------------------------------------

; 275: MAP_275
        array_label LONG_ENTRANCE, MAP_PROP::MAP_275

; ------------------------------------------------------------------------------

; 276: GOGOS_CAVE_FIRST_3_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::GOGOS_CAVE_FIRST_3_ROOMS

; ------------------------------------------------------------------------------

; 277: GOGOS_CAVE_SHORT_TUNNEL
        array_label LONG_ENTRANCE, MAP_PROP::GOGOS_CAVE_SHORT_TUNNEL

; ------------------------------------------------------------------------------

; 278: GOGOS_CAVE_GOGOS_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::GOGOS_CAVE_GOGOS_ROOM

; ------------------------------------------------------------------------------

; 279: GOGOS_CAVE_SAVE_POINT
        array_label LONG_ENTRANCE, MAP_PROP::GOGOS_CAVE_SAVE_POINT

; ------------------------------------------------------------------------------

; 280: GOGOS_CAVE_LAST_2_ROOMS
        array_label LONG_ENTRANCE, MAP_PROP::GOGOS_CAVE_LAST_2_ROOMS

; ------------------------------------------------------------------------------

; 281: UMAROS_CAVE_OTHER_CAVES
        array_label LONG_ENTRANCE, MAP_PROP::UMAROS_CAVE_OTHER_CAVES

; ------------------------------------------------------------------------------

; 282: UMAROS_CAVE_SECOND_CAVE
        array_label LONG_ENTRANCE, MAP_PROP::UMAROS_CAVE_SECOND_CAVE

; ------------------------------------------------------------------------------

; 283: UMAROS_CAVE_UMAROS_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::UMAROS_CAVE_UMAROS_ROOM

; ------------------------------------------------------------------------------

; 284: MARANDA_EXT
        array_label LONG_ENTRANCE, MAP_PROP::MARANDA_EXT
        long_entrance {4..14, 31}, PARENT_MAP, {66, 228}, DOWN
        long_entrance {32, 16..17}, PARENT_MAP, {67, 226}, RIGHT

; ------------------------------------------------------------------------------

; 285: DOMA_CASTLE_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::DOMA_CASTLE_EXT_WOB
        long_entrance {16..47, 63}, PARENT_MAP, {156, 85}, DOWN

; ------------------------------------------------------------------------------

; 286: MAP_286
        array_label LONG_ENTRANCE, MAP_PROP::MAP_286

; ------------------------------------------------------------------------------

; 287: KEFKAS_TOWER_AFTER_GUARDIAN
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_AFTER_GUARDIAN

; ------------------------------------------------------------------------------

; 288: MARANDA_INN
        array_label LONG_ENTRANCE, MAP_PROP::MARANDA_INN

; ------------------------------------------------------------------------------

; 289: MARANDA_WEAPON_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::MARANDA_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 290: MARANDA_ARMOR_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::MARANDA_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 291: KEFKAS_TOWER_GUARDIAN
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_GUARDIAN

; ------------------------------------------------------------------------------

; 292: KEFKAS_TOWER_SMALL_SWITCH
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_SMALL_SWITCH

; ------------------------------------------------------------------------------

; 293: KEFKAS_TOWER_AFTER_INFERNO
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_AFTER_INFERNO

; ------------------------------------------------------------------------------

; 294: KEFKAS_TOWER_BEFORE_GOLD_DRAGON
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_BEFORE_GOLD_DRAGON

; ------------------------------------------------------------------------------

; 295: KEFKAS_TOWER_BEFORE_TUBE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_BEFORE_TUBE_ROOM

; ------------------------------------------------------------------------------

; 296: KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS

; ------------------------------------------------------------------------------

; 297: DARILLS_TOMB_ENTRANCE
        array_label LONG_ENTRANCE, MAP_PROP::DARILLS_TOMB_ENTRANCE
        long_entrance {7..9, 8}, DARILLS_TOMB_FIRST_ROOM, {13, 12}, DOWN, SHOW_TITLE
        long_entrance {1..14, 14}, PARENT_MAP, {25, 53}, DOWN

; ------------------------------------------------------------------------------

; 298: DARILLS_TOMB_FIRST_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::DARILLS_TOMB_FIRST_ROOM

; ------------------------------------------------------------------------------

; 299: DARILLS_TOMB_UPSTAIRS
        array_label LONG_ENTRANCE, MAP_PROP::DARILLS_TOMB_UPSTAIRS

; ------------------------------------------------------------------------------

; 300: DARILLS_TOMB_DOWNSTAIRS
        array_label LONG_ENTRANCE, MAP_PROP::DARILLS_TOMB_DOWNSTAIRS

; ------------------------------------------------------------------------------

; 301: DARILLS_TOMB_STAIRWAY
        array_label LONG_ENTRANCE, MAP_PROP::DARILLS_TOMB_STAIRWAY

; ------------------------------------------------------------------------------

; 302: THAMASA_EXT_ENDING
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_EXT_ENDING

; ------------------------------------------------------------------------------

; 303: KEFKAS_TOWER_2_CONVEYERS
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_2_CONVEYERS

; ------------------------------------------------------------------------------

; 304: KEFKAS_TOWER_FIXED_DICE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_FIXED_DICE_ROOM

; ------------------------------------------------------------------------------

; 305: TZEN_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::TZEN_EXT_WOR
        long_entrance {13..31, 31}, PARENT_MAP, {119, 151}, DOWN

; ------------------------------------------------------------------------------

; 306: TZEN_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::TZEN_EXT_WOB
        long_entrance {13..31, 31}, PARENT_MAP, {119, 151}, DOWN

; ------------------------------------------------------------------------------

; 307: TZEN_ITEM_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::TZEN_ITEM_SHOP

; ------------------------------------------------------------------------------

; 308: TZEN_INN
        array_label LONG_ENTRANCE, MAP_PROP::TZEN_INN

; ------------------------------------------------------------------------------

; 309: TZEN_WEAPON_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::TZEN_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 310: TZEN_ARMOR_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::TZEN_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 311: TZEN_COLLAPSING_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::TZEN_COLLAPSING_HOUSE

; ------------------------------------------------------------------------------

; 312: TZEN_RELIC_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::TZEN_RELIC_SHOP

; ------------------------------------------------------------------------------

; 313: PHOENIX_CAVE_DOWNSTAIRS
        array_label LONG_ENTRANCE, MAP_PROP::PHOENIX_CAVE_DOWNSTAIRS

; ------------------------------------------------------------------------------

; 314: PHOENIX_CAVE_DOWNSTAIRS_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::PHOENIX_CAVE_DOWNSTAIRS_UNUSED

; ------------------------------------------------------------------------------

; 315: PHOENIX_CAVE_UPSTAIRS
        array_label LONG_ENTRANCE, MAP_PROP::PHOENIX_CAVE_UPSTAIRS

; ------------------------------------------------------------------------------

; 316: PHOENIX_CAVE_UPSTAIRS_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::PHOENIX_CAVE_UPSTAIRS_UNUSED

; ------------------------------------------------------------------------------

; 317: CYANS_DREAM_3_STOOGES
        array_label LONG_ENTRANCE, MAP_PROP::CYANS_DREAM_3_STOOGES

; ------------------------------------------------------------------------------

; 318: PHOENIX_CAVE_ENTRANCE
        array_label LONG_ENTRANCE, MAP_PROP::PHOENIX_CAVE_ENTRANCE

; ------------------------------------------------------------------------------

; 319: CYANS_DREAM_CLIFFS
        array_label LONG_ENTRANCE, MAP_PROP::CYANS_DREAM_CLIFFS

; ------------------------------------------------------------------------------

; 320: CYANS_DREAM_CAVES
        array_label LONG_ENTRANCE, MAP_PROP::CYANS_DREAM_CAVES

; ------------------------------------------------------------------------------

; 321: PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM

; ------------------------------------------------------------------------------

; 322: PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM
        array_label LONG_ENTRANCE, MAP_PROP::PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM

; ------------------------------------------------------------------------------

; 323: ALBROOK_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::ALBROOK_EXT_WOB
        long_entrance {0, 0..29}, PARENT_MAP, {137, 203}, LEFT
        long_entrance {0..31, 1}, PARENT_MAP, {138, 202}, UP
        long_entrance {0..31, 0}, PARENT_MAP, {138, 202}, UP
        long_entrance {43..46, 29}, ALBROOK_DOCKS, {22, 2}, DOWN

; ------------------------------------------------------------------------------

; 324: ALBROOK_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::ALBROOK_EXT_WOR
        long_entrance {0, 0..29}, PARENT_MAP, {137, 203}, LEFT
        long_entrance {0..31, 1}, PARENT_MAP, {138, 202}, UP
        long_entrance {0..31, 0}, PARENT_MAP, {138, 202}, UP
        long_entrance {43..46, 29}, ALBROOK_DOCKS, {22, 2}, DOWN

; ------------------------------------------------------------------------------

; 325: ALBROOK_INN
        array_label LONG_ENTRANCE, MAP_PROP::ALBROOK_INN

; ------------------------------------------------------------------------------

; 326: ALBROOK_WEAPON_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::ALBROOK_WEAPON_SHOP

; ------------------------------------------------------------------------------

; 327: ALBROOK_ARMOR_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::ALBROOK_ARMOR_SHOP

; ------------------------------------------------------------------------------

; 328: ALBROOK_ITEM_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::ALBROOK_ITEM_SHOP

; ------------------------------------------------------------------------------

; 329: KEFKAS_TOWER_FALL_AFTER_ATMA
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_FALL_AFTER_ATMA

; ------------------------------------------------------------------------------

; 330: ALBROOK_CAFE_RELIC_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::ALBROOK_CAFE_RELIC_SHOP

; ------------------------------------------------------------------------------

; 331: KEFKAS_TOWER_ATMAS_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_ATMAS_ROOM

; ------------------------------------------------------------------------------

; 332: ALBROOK_DOCKS
        array_label LONG_ENTRANCE, MAP_PROP::ALBROOK_DOCKS

; ------------------------------------------------------------------------------

; 333: MAP_333
        array_label LONG_ENTRANCE, MAP_PROP::MAP_333

; ------------------------------------------------------------------------------

; 334: KEFKAS_TOWER_EXT
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_EXT

; ------------------------------------------------------------------------------

; 335: KEFKAS_TOWER_GOLD_DRAGONS_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_GOLD_DRAGONS_ROOM

; ------------------------------------------------------------------------------

; 336: KEFKAS_TOWER_TOP_WITH_COINS
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TOP_WITH_COINS

; ------------------------------------------------------------------------------

; 337: KEFKAS_TOWER_LOWER_SWITCH_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_LOWER_SWITCH_ROOM

; ------------------------------------------------------------------------------

; 338: KEFKAS_TOWER_MINERVA_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_MINERVA_ROOM

; ------------------------------------------------------------------------------

; 339: KEFKAS_TOWER_339
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_339

; ------------------------------------------------------------------------------

; 340: THAMASA_EXT_WOB
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_EXT_WOB
        long_entrance {24..32, 1}, PARENT_MAP, {250, 127}, UP
        long_entrance {0, 0..31}, PARENT_MAP, {249, 128}, LEFT
        long_entrance {19..25, 48}, PARENT_MAP, {250, 129}, DOWN

; ------------------------------------------------------------------------------

; 341: THAMASA_EXT_KEFKA_ATTACK
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_EXT_KEFKA_ATTACK

; ------------------------------------------------------------------------------

; 342: THAMASA_EXT_BARAM_CLYDE
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_EXT_BARAM_CLYDE

; ------------------------------------------------------------------------------

; 343: THAMASA_EXT_WOB_FIRST_TIME
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_EXT_WOB_FIRST_TIME
        long_entrance {24..32, 1}, PARENT_MAP, {250, 127}, UP
        long_entrance {0, 0..31}, PARENT_MAP, {249, 128}, LEFT
        long_entrance {19..25, 48}, PARENT_MAP, {250, 129}, DOWN

; ------------------------------------------------------------------------------

; 344: THAMASA_EXT_WOR
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_EXT_WOR
        long_entrance {24..32, 1}, PARENT_MAP, {250, 127}, UP
        long_entrance {0, 0..31}, PARENT_MAP, {249, 128}, LEFT
        long_entrance {19..25, 48}, PARENT_MAP, {250, 129}, DOWN

; ------------------------------------------------------------------------------

; 345: THAMASA_ARMORY
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_ARMORY

; ------------------------------------------------------------------------------

; 346: THAMASA_INN
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_INN

; ------------------------------------------------------------------------------

; 347: THAMASA_ITEM_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_ITEM_SHOP

; ------------------------------------------------------------------------------

; 348: THAMASA_ELDERS_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_ELDERS_HOUSE

; ------------------------------------------------------------------------------

; 349: THAMASA_STRAGO_RELMS_HOUSE
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_STRAGO_RELMS_HOUSE

; ------------------------------------------------------------------------------

; 350: THAMASA_RELIC_SHOP
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_RELIC_SHOP

; ------------------------------------------------------------------------------

; 351: THAMASA_BURNING_BUILDING
        array_label LONG_ENTRANCE, MAP_PROP::THAMASA_BURNING_BUILDING

; ------------------------------------------------------------------------------

; 352: KEFKAS_TOWER_TUBE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TUBE_ROOM

; ------------------------------------------------------------------------------

; 353: CAVE_IN_THE_VELDT
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_IN_THE_VELDT

; ------------------------------------------------------------------------------

; 354: KEFKAS_TOWER_GODDESS_SKULL_DRAGON
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_GODDESS_SKULL_DRAGON

; ------------------------------------------------------------------------------

; 355: KEFKAS_TOWER_DOOM_UPPER_SWITCH
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_DOOM_UPPER_SWITCH

; ------------------------------------------------------------------------------

; 356: KEFKAS_TOWER_TOP_AFTER_BATTLE
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TOP_AFTER_BATTLE

; ------------------------------------------------------------------------------

; 357: KEFKAS_TOWER_TOP_BEFORE_BATTLE
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_TOP_BEFORE_BATTLE

; ------------------------------------------------------------------------------

; 358: FLOATING_ISLAND_SAVE_POINT
        array_label LONG_ENTRANCE, MAP_PROP::FLOATING_ISLAND_SAVE_POINT

; ------------------------------------------------------------------------------

; 359: FANATICS_TOWER_2ND_LEVEL
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_2ND_LEVEL

; ------------------------------------------------------------------------------

; 360: FANATICS_TOWER_3RD_LEVEL
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_3RD_LEVEL

; ------------------------------------------------------------------------------

; 361: FANATICS_TOWER_4TH_LEVEL
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_4TH_LEVEL

; ------------------------------------------------------------------------------

; 362: FANATICS_TOWER_BOTTOM
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_BOTTOM
        long_entrance {0..15, 15}, PARENT_MAP, {160, 127}, DOWN

; ------------------------------------------------------------------------------

; 363: FANATICS_TOWER_1ST_LEVEL
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_1ST_LEVEL

; ------------------------------------------------------------------------------

; 364: FANATICS_TOWER_TOP
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_TOP

; ------------------------------------------------------------------------------

; 365: FANATICS_TOWER_1ST_TREASURE
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_1ST_TREASURE

; ------------------------------------------------------------------------------

; 366: FANATICS_TOWER_TOP_TREASURE
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_TOP_TREASURE

; ------------------------------------------------------------------------------

; 367: FANATICS_TOWER_2ND_TREASURE
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_2ND_TREASURE

; ------------------------------------------------------------------------------

; 368: FANATICS_TOWER_3RD_TREASURE
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_3RD_TREASURE

; ------------------------------------------------------------------------------

; 369: FANATICS_TOWER_4TH_TREASURE
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_4TH_TREASURE

; ------------------------------------------------------------------------------

; 370: FANATICS_TOWER_SECRET_TREASURE
        array_label LONG_ENTRANCE, MAP_PROP::FANATICS_TOWER_SECRET_TREASURE

; ------------------------------------------------------------------------------

; 371: ESPER_MOUNTAIN_STATUE_CAVE
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_STATUE_CAVE

; ------------------------------------------------------------------------------

; 372: ESPER_MOUNTAIN_EXT_1
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_EXT_1

; ------------------------------------------------------------------------------

; 373: ESPER_MOUNTAIN_EXT_2
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_EXT_2

; ------------------------------------------------------------------------------

; 374: ESPER_MOUNTAIN_EXT_3
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_EXT_3

; ------------------------------------------------------------------------------

; 375: ESPER_MOUNTAIN_CAVES
        array_label LONG_ENTRANCE, MAP_PROP::ESPER_MOUNTAIN_CAVES

; ------------------------------------------------------------------------------

; 376: FLOATING_ISLAND_EXT_START_OF_COLLAPSE
        array_label LONG_ENTRANCE, MAP_PROP::FLOATING_ISLAND_EXT_START_OF_COLLAPSE

; ------------------------------------------------------------------------------

; 377: IMPERIAL_BASE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::IMPERIAL_BASE_EXT
        long_entrance {31, 12..14}, WORLD_OF_BALANCE, {167, 194}, RIGHT

; ------------------------------------------------------------------------------

; 378: IMPERIAL_BASE_INT
        array_label LONG_ENTRANCE, MAP_PROP::IMPERIAL_BASE_INT

; ------------------------------------------------------------------------------

; 379: IMPERIAL_BASE_UNUSED
        array_label LONG_ENTRANCE, MAP_PROP::IMPERIAL_BASE_UNUSED

; ------------------------------------------------------------------------------

; 380: FLOATING_ISLAND_PARALLAX_ONLY
        array_label LONG_ENTRANCE, MAP_PROP::FLOATING_ISLAND_PARALLAX_ONLY

; ------------------------------------------------------------------------------

; 381: MAP_381
        array_label LONG_ENTRANCE, MAP_PROP::MAP_381

; ------------------------------------------------------------------------------

; 382: CAVE_TO_THE_SEALED_GATE_1ST_CAVE
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_1ST_CAVE

; ------------------------------------------------------------------------------

; 383: CAVE_TO_THE_SEALED_GATE_2ND_CAVE
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_2ND_CAVE

; ------------------------------------------------------------------------------

; 384: CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        long_entrance {9..11, 27}, CAVE_TO_THE_SEALED_GATE_GATE, {8, 21}, UP

; ------------------------------------------------------------------------------

; 385: CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE

; ------------------------------------------------------------------------------

; 386: CAVE_TO_THE_SEALED_GATE_SAVE_POINT
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_SAVE_POINT

; ------------------------------------------------------------------------------

; 387: CAVE_TO_THE_SEALED_GATE_UNUSED_1
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_UNUSED_1

; ------------------------------------------------------------------------------

; 388: CAVE_TO_THE_SEALED_GATE_UNUSED_2
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_UNUSED_2

; ------------------------------------------------------------------------------

; 389: MAP_389
        array_label LONG_ENTRANCE, MAP_PROP::MAP_389

; ------------------------------------------------------------------------------

; 390: MAP_390
        array_label LONG_ENTRANCE, MAP_PROP::MAP_390

; ------------------------------------------------------------------------------

; 391: CAVE_TO_THE_SEALED_GATE_GATE
        array_label LONG_ENTRANCE, MAP_PROP::CAVE_TO_THE_SEALED_GATE_GATE

; ------------------------------------------------------------------------------

; 392: JIDOOR_EXT_FLOATING_ISLAND_SHADOW
        array_label LONG_ENTRANCE, MAP_PROP::JIDOOR_EXT_FLOATING_ISLAND_SHADOW

; ------------------------------------------------------------------------------

; 393: FLOATING_ISLAND_EXT_COLLAPSING
        array_label LONG_ENTRANCE, MAP_PROP::FLOATING_ISLAND_EXT_COLLAPSING

; ------------------------------------------------------------------------------

; 394: FLOATING_ISLAND_EXT
        array_label LONG_ENTRANCE, MAP_PROP::FLOATING_ISLAND_EXT

; ------------------------------------------------------------------------------

; 395: MAP_395
        array_label LONG_ENTRANCE, MAP_PROP::MAP_395

; ------------------------------------------------------------------------------

; 396: SOLITARY_ISLAND_HOUSE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_HOUSE_EXT
        long_entrance {4..15, 14}, SOLITARY_ISLAND_BEACH_FISH, {4, 2}, DOWN
        long_entrance {16, 1..15}, PARENT_MAP, {0, 0}, RIGHT
        long_entrance {0, 1..15}, PARENT_MAP, {0, 0}, LEFT
        long_entrance {0..3, 1}, PARENT_MAP, {0, 0}, UP
        long_entrance {7..9, 0}, PARENT_MAP, {0, 0}, UP
        long_entrance {12..15, 1}, PARENT_MAP, {0, 0}, UP

; ------------------------------------------------------------------------------

; 397: SOLITARY_ISLAND_HOUSE_INT
        array_label LONG_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_HOUSE_INT

; ------------------------------------------------------------------------------

; 398: SOLITARY_ISLAND_BEACH_FISH
        array_label LONG_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_BEACH_FISH
        long_entrance {0..7, 1}, SOLITARY_ISLAND_HOUSE_EXT, {8, 12}, UP

; ------------------------------------------------------------------------------

; 399: SOLITARY_ISLAND_CLIFF
        array_label LONG_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_CLIFF
        long_entrance {4..16, 31}, PARENT_MAP, {73, 231}, DOWN

; ------------------------------------------------------------------------------

; 400: SOLITARY_ISLAND_BEACH_RAFT
        array_label LONG_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_BEACH_RAFT
        long_entrance {0..7, 1}, SOLITARY_ISLAND_HOUSE_EXT, {8, 12}, UP

; ------------------------------------------------------------------------------

; 401: ANCIENT_CASTLE_CAVE
        array_label LONG_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_CAVE
        long_entrance {33, 41..42}, ANCIENT_CASTLE_CAVE, {27, 6}, LEFT
        long_entrance {28, 6..7}, ANCIENT_CASTLE_CAVE, {34, 41}, RIGHT

; ------------------------------------------------------------------------------

; 402: ANCIENT_CASTLE_SAVE_POINT_CAVE
        array_label LONG_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_SAVE_POINT_CAVE

; ------------------------------------------------------------------------------

; 403: SOLITARY_ISLAND_BEACH
        array_label LONG_ENTRANCE, MAP_PROP::SOLITARY_ISLAND_BEACH

; ------------------------------------------------------------------------------

; 404: EBOTS_ROCK_TELEPORT_CAVES
        array_label LONG_ENTRANCE, MAP_PROP::EBOTS_ROCK_TELEPORT_CAVES

; ------------------------------------------------------------------------------

; 405: EBOTS_ROCK_OTHER_CAVES
        array_label LONG_ENTRANCE, MAP_PROP::EBOTS_ROCK_OTHER_CAVES

; ------------------------------------------------------------------------------

; 406: ANCIENT_CASTLE_INT
        array_label LONG_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_INT
        long_entrance {9..11, 47}, ANCIENT_CASTLE_EXT, {15, 12}, DOWN
        long_entrance {9..11, 31}, ANCIENT_CASTLE_INT, {33, 30}, UP
        long_entrance {33..34, 31}, ANCIENT_CASTLE_INT, {10, 32}, DOWN

; ------------------------------------------------------------------------------

; 407: ANCIENT_CASTLE_EXT
        array_label LONG_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_EXT
        long_entrance {14..18, 47}, ANCIENT_CASTLE_SAVE_POINT_CAVE, {15, 42}, DOWN

; ------------------------------------------------------------------------------

; 408: ANCIENT_CASTLE_LIBRARY_BASEMENT
        array_label LONG_ENTRANCE, MAP_PROP::ANCIENT_CASTLE_LIBRARY_BASEMENT

; ------------------------------------------------------------------------------

; 409: KEFKAS_TOWER_PIPE_ROOM
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_PIPE_ROOM

; ------------------------------------------------------------------------------

; 410: KEFKAS_TOWER_INFERNO
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_INFERNO

; ------------------------------------------------------------------------------

; 411: KEFKAS_TOWER_FINAL_SWITCHES
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_FINAL_SWITCHES

; ------------------------------------------------------------------------------

; 412: KEFKAS_TOWER_BEHIND_POLTERGEIST
        array_label LONG_ENTRANCE, MAP_PROP::KEFKAS_TOWER_BEHIND_POLTERGEIST

; ------------------------------------------------------------------------------

; 413: COLOSSEUM
        array_label LONG_ENTRANCE, MAP_PROP::COLOSSEUM
        long_entrance {22..24, 16}, PARENT_MAP, {50, 18}, DOWN

; ------------------------------------------------------------------------------

; 414: MAP_414
        array_label LONG_ENTRANCE, MAP_PROP::MAP_414

; ------------------------------------------------------------------------------

; 415:
        array_label LONG_ENTRANCE, 415

; ------------------------------------------------------------------------------

; 416:
        array_label LONG_ENTRANCE, 416

; ------------------------------------------------------------------------------

; 417:
        array_label LONG_ENTRANCE, 417

; ------------------------------------------------------------------------------

; 418:
        array_label LONG_ENTRANCE, 418

; ------------------------------------------------------------------------------

; 419:
        array_label LONG_ENTRANCE, 419

; ------------------------------------------------------------------------------

; 420:
        array_label LONG_ENTRANCE, 420

; ------------------------------------------------------------------------------

; 421:
        array_label LONG_ENTRANCE, 421

; ------------------------------------------------------------------------------

; 422:
        array_label LONG_ENTRANCE, 422

; ------------------------------------------------------------------------------

; 423:
        array_label LONG_ENTRANCE, 423

; ------------------------------------------------------------------------------

; 424:
        array_label LONG_ENTRANCE, 424

; ------------------------------------------------------------------------------

; 425:
        array_label LONG_ENTRANCE, 425

; ------------------------------------------------------------------------------

; 426:
        array_label LONG_ENTRANCE, 426

; ------------------------------------------------------------------------------

; 427:
        array_label LONG_ENTRANCE, 427

; ------------------------------------------------------------------------------

; 428:
        array_label LONG_ENTRANCE, 428

; ------------------------------------------------------------------------------

; 429:
        array_label LONG_ENTRANCE, 429

; ------------------------------------------------------------------------------

; 430:
        array_label LONG_ENTRANCE, 430

; ------------------------------------------------------------------------------

; 431:
        array_label LONG_ENTRANCE, 431

; ------------------------------------------------------------------------------

; 432:
        array_label LONG_ENTRANCE, 432

; ------------------------------------------------------------------------------

; 433:
        array_label LONG_ENTRANCE, 433

; ------------------------------------------------------------------------------

; 434:
        array_label LONG_ENTRANCE, 434

; ------------------------------------------------------------------------------

; 435:
        array_label LONG_ENTRANCE, 435

; ------------------------------------------------------------------------------

; 436:
        array_label LONG_ENTRANCE, 436

; ------------------------------------------------------------------------------

; 437:
        array_label LONG_ENTRANCE, 437

; ------------------------------------------------------------------------------

; 438:
        array_label LONG_ENTRANCE, 438

; ------------------------------------------------------------------------------

; 439:
        array_label LONG_ENTRANCE, 439

; ------------------------------------------------------------------------------

; 440:
        array_label LONG_ENTRANCE, 440

; ------------------------------------------------------------------------------

; 441:
        array_label LONG_ENTRANCE, 441

; ------------------------------------------------------------------------------

; 442:
        array_label LONG_ENTRANCE, 442

; ------------------------------------------------------------------------------

; 443:
        array_label LONG_ENTRANCE, 443

; ------------------------------------------------------------------------------

; 444:
        array_label LONG_ENTRANCE, 444

; ------------------------------------------------------------------------------

; 445:
        array_label LONG_ENTRANCE, 445

; ------------------------------------------------------------------------------

; 446:
        array_label LONG_ENTRANCE, 446

; ------------------------------------------------------------------------------

; 447:
        array_label LONG_ENTRANCE, 447

; ------------------------------------------------------------------------------

; 448:
        array_label LONG_ENTRANCE, 448

; ------------------------------------------------------------------------------

; 449:
        array_label LONG_ENTRANCE, 449

; ------------------------------------------------------------------------------

; 450:
        array_label LONG_ENTRANCE, 450

; ------------------------------------------------------------------------------

; 451:
        array_label LONG_ENTRANCE, 451

; ------------------------------------------------------------------------------

; 452:
        array_label LONG_ENTRANCE, 452

; ------------------------------------------------------------------------------

; 453:
        array_label LONG_ENTRANCE, 453

; ------------------------------------------------------------------------------

; 454:
        array_label LONG_ENTRANCE, 454

; ------------------------------------------------------------------------------

; 455:
        array_label LONG_ENTRANCE, 455

; ------------------------------------------------------------------------------

; 456:
        array_label LONG_ENTRANCE, 456

; ------------------------------------------------------------------------------

; 457:
        array_label LONG_ENTRANCE, 457

; ------------------------------------------------------------------------------

; 458:
        array_label LONG_ENTRANCE, 458

; ------------------------------------------------------------------------------

; 459:
        array_label LONG_ENTRANCE, 459

; ------------------------------------------------------------------------------

; 460:
        array_label LONG_ENTRANCE, 460

; ------------------------------------------------------------------------------

; 461:
        array_label LONG_ENTRANCE, 461

; ------------------------------------------------------------------------------

; 462:
        array_label LONG_ENTRANCE, 462

; ------------------------------------------------------------------------------

; 463:
        array_label LONG_ENTRANCE, 463

; ------------------------------------------------------------------------------

; 464:
        array_label LONG_ENTRANCE, 464

; ------------------------------------------------------------------------------

; 465:
        array_label LONG_ENTRANCE, 465

; ------------------------------------------------------------------------------

; 466:
        array_label LONG_ENTRANCE, 466

; ------------------------------------------------------------------------------

; 467:
        array_label LONG_ENTRANCE, 467

; ------------------------------------------------------------------------------

; 468:
        array_label LONG_ENTRANCE, 468

; ------------------------------------------------------------------------------

; 469:
        array_label LONG_ENTRANCE, 469

; ------------------------------------------------------------------------------

; 470:
        array_label LONG_ENTRANCE, 470

; ------------------------------------------------------------------------------

; 471:
        array_label LONG_ENTRANCE, 471

; ------------------------------------------------------------------------------

; 472:
        array_label LONG_ENTRANCE, 472

; ------------------------------------------------------------------------------

; 473:
        array_label LONG_ENTRANCE, 473

; ------------------------------------------------------------------------------

; 474:
        array_label LONG_ENTRANCE, 474

; ------------------------------------------------------------------------------

; 475:
        array_label LONG_ENTRANCE, 475

; ------------------------------------------------------------------------------

; 476:
        array_label LONG_ENTRANCE, 476

; ------------------------------------------------------------------------------

; 477:
        array_label LONG_ENTRANCE, 477

; ------------------------------------------------------------------------------

; 478:
        array_label LONG_ENTRANCE, 478

; ------------------------------------------------------------------------------

; 479:
        array_label LONG_ENTRANCE, 479

; ------------------------------------------------------------------------------

; 480:
        array_label LONG_ENTRANCE, 480

; ------------------------------------------------------------------------------

; 481:
        array_label LONG_ENTRANCE, 481

; ------------------------------------------------------------------------------

; 482:
        array_label LONG_ENTRANCE, 482

; ------------------------------------------------------------------------------

; 483:
        array_label LONG_ENTRANCE, 483

; ------------------------------------------------------------------------------

; 484:
        array_label LONG_ENTRANCE, 484

; ------------------------------------------------------------------------------

; 485:
        array_label LONG_ENTRANCE, 485

; ------------------------------------------------------------------------------

; 486:
        array_label LONG_ENTRANCE, 486

; ------------------------------------------------------------------------------

; 487:
        array_label LONG_ENTRANCE, 487

; ------------------------------------------------------------------------------

; 488:
        array_label LONG_ENTRANCE, 488

; ------------------------------------------------------------------------------

; 489:
        array_label LONG_ENTRANCE, 489

; ------------------------------------------------------------------------------

; 490:
        array_label LONG_ENTRANCE, 490

; ------------------------------------------------------------------------------

; 491:
        array_label LONG_ENTRANCE, 491

; ------------------------------------------------------------------------------

; 492:
        array_label LONG_ENTRANCE, 492

; ------------------------------------------------------------------------------

; 493:
        array_label LONG_ENTRANCE, 493

; ------------------------------------------------------------------------------

; 494:
        array_label LONG_ENTRANCE, 494

; ------------------------------------------------------------------------------

; 495:
        array_label LONG_ENTRANCE, 495

; ------------------------------------------------------------------------------

; 496:
        array_label LONG_ENTRANCE, 496

; ------------------------------------------------------------------------------

; 497:
        array_label LONG_ENTRANCE, 497

; ------------------------------------------------------------------------------

; 498:
        array_label LONG_ENTRANCE, 498

; ------------------------------------------------------------------------------

; 499:
        array_label LONG_ENTRANCE, 499

; ------------------------------------------------------------------------------

; 500:
        array_label LONG_ENTRANCE, 500

; ------------------------------------------------------------------------------

; 501:
        array_label LONG_ENTRANCE, 501

; ------------------------------------------------------------------------------

; 502:
        array_label LONG_ENTRANCE, 502

; ------------------------------------------------------------------------------

; 503:
        array_label LONG_ENTRANCE, 503

; ------------------------------------------------------------------------------

; 504:
        array_label LONG_ENTRANCE, 504

; ------------------------------------------------------------------------------

; 505:
        array_label LONG_ENTRANCE, 505

; ------------------------------------------------------------------------------

; 506:
        array_label LONG_ENTRANCE, 506

; ------------------------------------------------------------------------------

; 507:
        array_label LONG_ENTRANCE, 507

; ------------------------------------------------------------------------------

; 508:
        array_label LONG_ENTRANCE, 508

; ------------------------------------------------------------------------------

; 509:
        array_label LONG_ENTRANCE, 509

; ------------------------------------------------------------------------------

; 510:
        array_label LONG_ENTRANCE, 510

; ------------------------------------------------------------------------------

; 511:
        array_label LONG_ENTRANCE, 511

; ------------------------------------------------------------------------------

        LONG_ENTRANCE::END := *

.delmac _long_pos
.delmac _long_pos_xy
.delmac _pos_xy
.delmac long_entrance