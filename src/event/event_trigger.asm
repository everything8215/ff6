; ------------------------------------------------------------------------------

.include "event_trigger.inc"

; ------------------------------------------------------------------------------

.mac event_trigger xy_pos, addr
        .byte xy_pos
        .faraddr addr - EventScript
.endmac

; ------------------------------------------------------------------------------

.segment "event_triggers"

; ------------------------------------------------------------------------------

; c4/0000
EventTriggerPtrs:
        fixed_block $1a10
        ptr_tbl EVENT_TRIGGER
        end_ptr EVENT_TRIGGER

; ------------------------------------------------------------------------------

; c4/0342
EventTrigger:

        array_label EVENT_TRIGGER, MAP_PROP::WORLD_OF_BALANCE
        event_trigger {179, 71}, _cb0bb7
        event_trigger {64, 76}, _ca5eb5
        event_trigger {65, 76}, _ca5eb5
        event_trigger {30, 48}, _ca5ec2
        event_trigger {31, 48}, _ca5ec2
        event_trigger {250, 128}, _cbd2ee
        event_trigger {120, 187}, _ca5ecf
        event_trigger {121, 187}, _ca5ecf
        event_trigger {75, 102}, _ca5ee3

        array_label EVENT_TRIGGER, MAP_PROP::WORLD_OF_RUIN
        event_trigger {81, 85}, _ca5f0b
        event_trigger {82, 85}, _ca5f0b
        event_trigger {53, 58}, _ca5f18
        event_trigger {54, 58}, _ca5f18
        event_trigger {73, 231}, _ca5f39

        array_label EVENT_TRIGGER, MAP_PROP::SERPENT_TRENCH

        array_label EVENT_TRIGGER, MAP_PROP::EMPTY
        event_trigger {8, 8}, WorldTent
        event_trigger {8, 9}, _ca5ade

        array_label EVENT_TRIGGER, MAP_PROP::SHADOWS_DREAM

        array_label EVENT_TRIGGER, MAP_PROP::MOG_NARRATION

        array_label EVENT_TRIGGER, MAP_PROP::BLACKJACK_EXT
        event_trigger {14, 6}, _caf532

        array_label EVENT_TRIGGER, MAP_PROP::BLACKJACK_INT
        event_trigger {57, 14}, _cb23d8
        event_trigger {8, 36}, _caf4b1

        array_label EVENT_TRIGGER, MAP_PROP::BLACKJACK_PARLOR

        array_label EVENT_TRIGGER, MAP_PROP::THREE_SCENARIOS
        event_trigger {8, 6}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::BLACKJACK_EXT_CUTSCENES
        event_trigger {22, 5}, _ca5a16
        event_trigger {22, 6}, _ca5a16
        event_trigger {22, 7}, _ca5a16

        array_label EVENT_TRIGGER, MAP_PROP::FALCON_EXT
        event_trigger {15, 8}, _caf532

        array_label EVENT_TRIGGER, MAP_PROP::FALCON_INT

        array_label EVENT_TRIGGER, MAP_PROP::BLACKJACK_EXT_CRASHING

        array_label EVENT_TRIGGER, MAP_PROP::CHOC_STABLE_EXT_WOB

        array_label EVENT_TRIGGER, MAP_PROP::CHOC_STABLE_INT
        event_trigger {87, 47}, _cc338f
        event_trigger {88, 47}, _cc338f
        event_trigger {89, 47}, _cc338f

        array_label EVENT_TRIGGER, MAP_PROP::CHOC_STABLE_EXT_WOR

        array_label EVENT_TRIGGER, MAP_PROP::FALCON_EXT_CUTSCENES
        event_trigger {15, 8}, EnterKefkasTower
        event_trigger {16, 8}, EnterPhoenixCave
        event_trigger {17, 8}, DoomGazeMagicite

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_MOUNTAIN_INTRO

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_SOUTH_EXT_INTRO
        event_trigger {38, 50}, _cc9b1d
        event_trigger {38, 38}, _cc9b71
        event_trigger {41, 39}, _cc9bb3
        event_trigger {41, 40}, _cc9bb3
        event_trigger {38, 26}, _cc9c08
        event_trigger {38, 17}, _cc9c94

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_SOUTH_EXT_WOB
        event_trigger {37, 49}, _ccb054
        event_trigger {38, 49}, _ccb07b
        event_trigger {39, 49}, _ccb06a
        event_trigger {38, 8}, _cca279
        event_trigger {15, 57}, _ccb133
        event_trigger {37, 50}, _ccb205
        event_trigger {38, 50}, _ccb230
        event_trigger {39, 50}, _ccb21d
        event_trigger {37, 51}, _cc7083
        event_trigger {38, 51}, _cc70ab
        event_trigger {39, 51}, _cc7097
        event_trigger {37, 48}, _ccd331
        event_trigger {38, 48}, _ccd35c
        event_trigger {39, 48}, _ccd34a
        event_trigger {15, 58}, _ccd35c
        event_trigger {49, 37}, _ccd424
        event_trigger {37, 20}, _ccd456
        event_trigger {38, 20}, _ccd456
        event_trigger {39, 20}, _ccd456

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_NORTH_EXT_WOB
        event_trigger {30, 22}, _ccd48a
        event_trigger {31, 22}, _ccd48a
        event_trigger {32, 22}, _ccd48a

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_HILLS_MAZE_WOB
        event_trigger {25, 5}, _ccc581

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_CLIFFS_WOB
        event_trigger {22, 20}, _ccd4a8
        event_trigger {8, 18}, _ccd4dd
        event_trigger {9, 18}, _ccd4fe
        event_trigger {10, 18}, _ccd4f1
        event_trigger {8, 19}, _ccd523
        event_trigger {10, 19}, _ccd523
        event_trigger {9, 20}, _ccd523

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_WEAPON_SHOP
        event_trigger {25, 14}, _cc38be
        event_trigger {45, 51}, _cacd17

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_ARMOR_SHOP
        event_trigger {11, 12}, _cc38cb
        event_trigger {6, 15}, _cc38d8

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_ITEM_SHOP
        event_trigger {44, 14}, _cc38e5

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_RELIC_SHOP
        event_trigger {64, 14}, _cc38f2

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_INN
        event_trigger {8, 46}, _cc38ff

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_CAFE

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_OTHER_ROOMS
        event_trigger {66, 35}, _ccb3fa
        event_trigger {79, 17}, _ccd3ce
        event_trigger {110, 26}, _cc390c
        event_trigger {55, 35}, _cc3919
        event_trigger {67, 26}, _cc3926
        event_trigger {79, 18}, _cc3933
        event_trigger {80, 36}, _cc394d

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_CHOCOBO_STABLE

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_SOUTH_EXT_WOR
        event_trigger {37, 50}, _cc36f2
        event_trigger {38, 50}, _cc36f2
        event_trigger {39, 50}, _cc36f2
        event_trigger {15, 57}, _cc388f

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_NORTH_EXT_WOR

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_HILLS_MAZE_WOR
        event_trigger {25, 5}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_CLIFFS_WOR
        event_trigger {9, 14}, _cc3719
        event_trigger {9, 12}, _cc37e7

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_NORTH_CAVES_WOR

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_3_PARTY_CAVE_WOR

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_SOUTH_CAVES_WOR

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_NORTH_EXT_INTRO
        event_trigger {31, 22}, _cc9db2
        event_trigger {32, 22}, _cc9d97
        event_trigger {30, 22}, _cc9da7
        event_trigger {30, 37}, _cc9d0d

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_CAVES_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_WHELK_CAVE_INTRO
        event_trigger {42, 9}, _cc9e23
        event_trigger {38, 34}, _cc9f2a
        event_trigger {42, 5}, _cc9f37
        event_trigger {33, 22}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_TRITOCHS_CAVE_INTRO
        event_trigger {87, 12}, _cc9f6d

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_TRITOCHS_CAVE_WOB

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_MOOGLE_CAVE_WOR

        array_label EVENT_TRIGGER, MAP_PROP::MAP_45

        array_label EVENT_TRIGGER, MAP_PROP::MAP_46

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_EXT_SNEAKING_OUT

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_CAVE_TO_CHECKPOINT_WOB

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_CHECKPOINT_CAVE_WOB
        event_trigger {110, 23}, _ccda4a
        event_trigger {113, 23}, _ccdad5
        event_trigger {106, 20}, _ccdb60
        event_trigger {109, 20}, _ccdbeb
        event_trigger {110, 20}, _ccdc76
        event_trigger {112, 20}, _ccdcf7
        event_trigger {113, 20}, _ccdd82
        event_trigger {116, 20}, _ccde11
        event_trigger {109, 17}, _ccdea6
        event_trigger {112, 17}, _ccdf31
        event_trigger {112, 16}, _ccdfbc
        event_trigger {116, 16}, _cce047
        event_trigger {109, 15}, _cce0dc
        event_trigger {112, 13}, _cce15d
        event_trigger {109, 13}, _cce1e8
        event_trigger {116, 13}, _cce265
        event_trigger {106, 15}, _cce2e2
        event_trigger {116, 23}, _cce35f
        event_trigger {111, 26}, _ccd9c4
        event_trigger {111, 12}, _cce3f4

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_SOUTH_CAVES_WOB
        event_trigger {55, 11}, _cca2e5
        event_trigger {66, 41}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_3_PARTY_CAVE_WOB

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_MOOGLE_CAVE_WOB

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL
        event_trigger {32, 44}, _ca7782

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_SUBMERGING

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_EXT
        event_trigger {27, 41}, _ca714c
        event_trigger {28, 41}, _ca714c
        event_trigger {29, 41}, _ca714c
        event_trigger {28, 31}, _ca89ed
        event_trigger {28, 40}, _ca7171

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_DESERT

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_WEST_TOWER

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_THRONE_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_OTHER_ROOMS
        event_trigger {47, 52}, _ca71bf

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_LIBRARY

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON
        event_trigger {5, 35}, _ca69cd
        event_trigger {35, 40}, _ca6a2c
        event_trigger {35, 35}, _ca5f25

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_UPPER_BASEMENT

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_LOWER_BASEMENT

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_ENGINE_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_TREASURY

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_BASEMENT_TREASURE_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::FIGARO_CASTLE_NIGHT

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOR

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOB_2
        event_trigger {61, 55}, _ca7674
        event_trigger {22, 11}, _ca7688

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2
        event_trigger {47, 38}, _ca89af
        event_trigger {50, 31}, _ca769c
        event_trigger {47, 29}, _cba3e4

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_OUTSIDE
        event_trigger {10, 48}, _ca5ef7
        event_trigger {11, 48}, _ca5ef7

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_WOB_1
        event_trigger {16, 42}, _ca766c

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1
        event_trigger {47, 33}, _ca5f8a
        event_trigger {47, 29}, _cba3e4

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_EXT_WOR

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_EXT_WOB
        event_trigger {23, 17}, _ca7b46

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_INN_RELIC_SHOP
        event_trigger {52, 15}, _ca7f92

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_ARSENAL
        event_trigger {103, 17}, _ca7fc6
        event_trigger {114, 17}, _ca7fd3

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_CAFE
        event_trigger {26, 53}, _ca7f78

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_CHOCOBO_STABLE
        event_trigger {87, 47}, _ca8021
        event_trigger {88, 47}, _ca8021
        event_trigger {89, 47}, _ca8021

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_RICH_MANS_HOUSE
        event_trigger {16, 15}, _ca7b34
        event_trigger {13, 53}, _ca7b34
        event_trigger {7, 5}, _ca7b34
        event_trigger {39, 17}, _ca7b55
        event_trigger {35, 9}, _ca7b66
        event_trigger {35, 10}, _ca7b66
        event_trigger {35, 11}, _ca7b66
        event_trigger {35, 12}, _ca7b66
        event_trigger {30, 9}, _ca7b77
        event_trigger {28, 9}, _ca7b77
        event_trigger {4, 17}, _ca7f9f
        event_trigger {16, 16}, _ca7fac

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_INT_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_BASEMENT
        event_trigger {35, 14}, _ca869c
        event_trigger {35, 15}, _ca868b
        event_trigger {29, 9}, _ca8632
        event_trigger {7, 11}, _ca7b34
        event_trigger {18, 5}, _ca7b46

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_CLOCK_ROOM
        event_trigger {18, 49}, _ca7913
        event_trigger {12, 54}, _ca793e
        event_trigger {53, 57}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_ITEM_SHOP
        event_trigger {104, 58}, _ca8007

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_OTHER_ROOMS
        event_trigger {52, 29}, _ca8973
        event_trigger {3, 53}, _ca794a
        event_trigger {6, 38}, _ca798e
        event_trigger {8, 25}, _ca7fb9
        event_trigger {4, 4}, _ca7fe0
        event_trigger {36, 23}, _ca7fed
        event_trigger {49, 55}, _ca7ffa
        event_trigger {52, 27}, _ca8014

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_ESCAPE_TUNNEL

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_BASEMENT_SAVE_POINT
        event_trigger {11, 34}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR
        event_trigger {47, 29}, _ca76b3
        event_trigger {47, 25}, _ca76ca
        event_trigger {55, 31}, _ca76e1

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_DOCKS
        event_trigger {7, 1}, _ca7f85
        event_trigger {8, 1}, _ca7f85
        event_trigger {9, 1}, _ca7f85
        event_trigger {12, 9}, _ca77ec
        event_trigger {13, 9}, _ca77ec

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE

        array_label EVENT_TRIGGER, MAP_PROP::SABINS_HOUSE_EXT

        array_label EVENT_TRIGGER, MAP_PROP::SABINS_HOUSE_INT
        event_trigger {81, 35}, _ca80bf
        event_trigger {75, 28}, _ca80cf
        event_trigger {78, 29}, _ca80df
        event_trigger {79, 29}, _ca80df
        event_trigger {80, 36}, _ca80ef
        event_trigger {73, 31}, _cacd17
        event_trigger {81, 29}, _cacd17
        event_trigger {84, 29}, _cacd17

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_ENTRANCE

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_LOWER_EXT
        event_trigger {16, 22}, _ca820f
        event_trigger {14, 12}, _ca8252

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_UPPER_EXT
        event_trigger {34, 24}, _ca8230

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_VARGAS_AREA
        event_trigger {11, 32}, _ca8267
        event_trigger {10, 32}, _ca8267

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_INT

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_EXIT

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_BACK_SIDE_EXT

        array_label EVENT_TRIGGER, MAP_PROP::MT_KOLTS_SAVE_POINT
        event_trigger {57, 8}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_BEGINNERS_HOUSE_MAIN
        event_trigger {108, 53}, _cc3940

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_BEGINNERS_HOUSE_LEFT

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_BEGINNERS_HOUSE_MIDDLE

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_BEGINNERS_HOUSE_RIGHT
        event_trigger {60, 32}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::RETURNERS_HIDEOUT_ENTRANCE

        array_label EVENT_TRIGGER, MAP_PROP::RETURNERS_HIDEOUT_MAIN_ROOM
        event_trigger {15, 22}, _caf6f0
        event_trigger {22, 21}, _caf745
        event_trigger {15, 24}, _caf717
        event_trigger {25, 23}, _cb002b

        array_label EVENT_TRIGGER, MAP_PROP::RETURNERS_HIDEOUT_OTHER_ROOMS
        event_trigger {27, 50}, _cb0412
        event_trigger {50, 39}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::RETURNERS_HIDEOUT_INN

        array_label EVENT_TRIGGER, MAP_PROP::RETURNERS_HIDEOUT_TUNNEL_TO_RIVER

        array_label EVENT_TRIGGER, MAP_PROP::LETE_RIVER_EXT
        event_trigger {31, 51}, _cb059f

        array_label EVENT_TRIGGER, MAP_PROP::LETE_RIVER_INT
        event_trigger {20, 21}, SavePoint
        event_trigger {6, 13}, SavePoint
        event_trigger {20, 24}, _cb051c
        event_trigger {6, 15}, _cb055c

        array_label EVENT_TRIGGER, MAP_PROP::CRAZY_OLD_MANS_HOUSE_EXT_WOB

        array_label EVENT_TRIGGER, MAP_PROP::CRAZY_OLD_MANS_HOUSE_INT
        event_trigger {118, 9}, _cb6912
        event_trigger {113, 9}, _cb6954
        event_trigger {116, 15}, _cb5f7b

        array_label EVENT_TRIGGER, MAP_PROP::IMPERIAL_CAMP_ON_FOOT
        event_trigger {36, 3}, _cb0c2f
        event_trigger {37, 2}, _cb0c47
        event_trigger {34, 2}, _cb0c5e
        event_trigger {36, 22}, _cb0f2e
        event_trigger {36, 23}, _cb1032
        event_trigger {17, 29}, _cb11cb
        event_trigger {17, 31}, _cb11da
        event_trigger {35, 14}, _cb1104
        event_trigger {36, 14}, _cb1104
        event_trigger {37, 14}, _cb1104
        event_trigger {18, 32}, _cb1112
        event_trigger {18, 31}, _cb1112
        event_trigger {18, 30}, _cb1112
        event_trigger {18, 29}, _cb1112
        event_trigger {16, 16}, _cb0f03
        event_trigger {16, 13}, _cb0f19
        event_trigger {44, 9}, _cb0ef8
        event_trigger {32, 9}, _cb0ef8
        event_trigger {43, 25}, _cb0ef8
        event_trigger {18, 22}, _cb0ef8
        event_trigger {16, 12}, _cb0ef8
        event_trigger {15, 12}, _cb0eed
        event_trigger {16, 11}, _cb0eed
        event_trigger {17, 12}, _cb0eed
        event_trigger {17, 22}, _cb0eed
        event_trigger {18, 21}, _cb0eed
        event_trigger {19, 22}, _cb0eed
        event_trigger {42, 25}, _cb0eed
        event_trigger {44, 25}, _cb0eed
        event_trigger {43, 9}, _cb0eed
        event_trigger {44, 8}, _cb0eed
        event_trigger {45, 9}, _cb0eed
        event_trigger {31, 9}, _cb0eed
        event_trigger {32, 8}, _cb0eed
        event_trigger {33, 9}, _cb0eed

        array_label EVENT_TRIGGER, MAP_PROP::MAP_118

        array_label EVENT_TRIGGER, MAP_PROP::IMPERIAL_CAMP_MAGITEK_ARMOR
        event_trigger {1, 21}, _cb18d9
        event_trigger {1, 22}, _cb18d9
        event_trigger {1, 23}, _cb18d9
        event_trigger {1, 24}, _cb18d9
        event_trigger {25, 45}, _cb18d9
        event_trigger {16, 30}, _cb1915
        event_trigger {16, 31}, _cb1915
        event_trigger {11, 15}, _cb1935
        event_trigger {12, 15}, _cb1935
        event_trigger {13, 15}, _cb1935
        event_trigger {14, 15}, _cb1935
        event_trigger {2, 13}, _cb1935
        event_trigger {3, 13}, _cb1935
        event_trigger {9, 20}, _cb13b9
        event_trigger {12, 20}, _cb13b9
        event_trigger {8, 21}, _cb13b9
        event_trigger {11, 21}, _cb13b9
        event_trigger {7, 22}, _cb13b9
        event_trigger {10, 22}, _cb13b9
        event_trigger {13, 22}, _cb13b9
        event_trigger {6, 23}, _cb13b9
        event_trigger {9, 23}, _cb13b9
        event_trigger {12, 23}, _cb13b9
        event_trigger {8, 24}, _cb13b9
        event_trigger {11, 24}, _cb13b9
        event_trigger {7, 25}, _cb13b9
        event_trigger {10, 25}, _cb13b9
        event_trigger {13, 25}, _cb13b9
        event_trigger {6, 26}, _cb13b9
        event_trigger {9, 26}, _cb13b9
        event_trigger {12, 26}, _cb13b9
        event_trigger {8, 27}, _cb13b9
        event_trigger {11, 27}, _cb13b9
        event_trigger {8, 28}, _cb13b9
        event_trigger {7, 29}, _cb13b9
        event_trigger {9, 29}, _cb13b9
        event_trigger {6, 27}, _cb13b9
        event_trigger {4, 26}, _cb13b9
        event_trigger {11, 28}, _cb13b9
        event_trigger {13, 28}, _cb13b9
        event_trigger {7, 19}, _cb13b9
        event_trigger {6, 20}, _cb13b9
        event_trigger {12, 29}, _cb13b9
        event_trigger {5, 25}, _cb13b9
        event_trigger {10, 17}, _cb16a2
        event_trigger {9, 18}, _cb16bf
        event_trigger {10, 19}, _cb16dc
        event_trigger {24, 28}, _cb1955
        event_trigger {24, 29}, _cb1955
        event_trigger {24, 30}, _cb1955
        event_trigger {24, 31}, _cb1955
        event_trigger {23, 32}, _cb1955
        event_trigger {33, 29}, _cb19af
        event_trigger {33, 30}, _cb19af
        event_trigger {36, 22}, _cb19e6
        event_trigger {35, 14}, _cb1a11
        event_trigger {36, 14}, _cb1a23
        event_trigger {37, 14}, _cb1a1a

        array_label EVENT_TRIGGER, MAP_PROP::DOMA_CASTLE_EXT_IMPERIAL_SIEGE
        event_trigger {32, 48}, _cb9e90
        event_trigger {33, 48}, _cb9e90
        event_trigger {34, 48}, _cb9e90
        event_trigger {31, 57}, _cb9e9c
        event_trigger {33, 57}, _cb9e9c
        event_trigger {35, 57}, _cb9e9c

        array_label EVENT_TRIGGER, MAP_PROP::DOMA_CASTLE_EXT_POISONING

        array_label EVENT_TRIGGER, MAP_PROP::MAP_122

        array_label EVENT_TRIGGER, MAP_PROP::DOMA_CASTLE_INT
        event_trigger {4, 34}, _cba29f
        event_trigger {42, 8}, _cba395
        event_trigger {4, 12}, _cb827d
        event_trigger {51, 31}, _cba0c5
        event_trigger {17, 39}, _cba0d2
        event_trigger {10, 50}, _cba0df

        array_label EVENT_TRIGGER, MAP_PROP::DOMA_CASTLE_CYANS_ROOM
        event_trigger {28, 36}, _cb1283

        array_label EVENT_TRIGGER, MAP_PROP::DOMA_CASTLE_EXT_CYANS_DREAM
        event_trigger {45, 28}, _cb95f3
        event_trigger {46, 28}, _cb95f3
        event_trigger {15, 30}, _cb9643
        event_trigger {16, 30}, _cb9643

        array_label EVENT_TRIGGER, MAP_PROP::DOMA_CASTLE_INT_CYANS_DREAM
        event_trigger {8, 8}, SavePoint
        event_trigger {28, 36}, _cb96c3
        event_trigger {25, 11}, _cb97d6
        event_trigger {27, 11}, _cb97aa
        event_trigger {26, 11}, _cb97b1
        event_trigger {24, 11}, _cb97b8
        event_trigger {23, 11}, _cb97bf
        event_trigger {22, 10}, _cb97c6
        event_trigger {28, 10}, _cb97ce

        array_label EVENT_TRIGGER, MAP_PROP::DUNCANS_HOUSE_EXT
        event_trigger {7, 11}, _cc0bd8

        array_label EVENT_TRIGGER, MAP_PROP::DUNCANS_HOUSE_INT

        array_label EVENT_TRIGGER, MAP_PROP::MOUNTAINTOP_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_FOREST_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::CRAZY_OLD_MANS_HOUSE_EXT_WOR
        event_trigger {7, 7}, _cb6445

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_FOREST_MAIN_AREA

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_FOREST_RECOVERY_SPRING
        event_trigger {3, 12}, _cba3d1
        event_trigger {9, 10}, _cba3e4
        event_trigger {8, 10}, _cba3e4
        event_trigger {7, 10}, _cba3e4
        event_trigger {6, 10}, _cba3e4
        event_trigger {5, 9}, _cba3f9

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_FOREST_FORK
        event_trigger {11, 7}, _cba3c4

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN

        array_label EVENT_TRIGGER, MAP_PROP::MOUNTAIN_WATERFALL_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON
        event_trigger {79, 13}, _cba852
        event_trigger {79, 11}, _cba864
        event_trigger {72, 10}, _cba8f1
        event_trigger {72, 11}, _cba8e7

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_EXT_FRONT_CARS
        event_trigger {103, 8}, _cba406
        event_trigger {116, 8}, _cba63f
        event_trigger {82, 8}, _cba64e
        event_trigger {75, 8}, _cba65d
        event_trigger {66, 8}, _cba66c
        event_trigger {59, 8}, _cba694
        event_trigger {38, 8}, _cba6a5
        event_trigger {31, 7}, _cbb9d4
        event_trigger {32, 7}, _cbb9d4
        event_trigger {55, 8}, _cbad52

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_EXT_REAR_CARS
        event_trigger {72, 8}, _cba5f9
        event_trigger {74, 8}, _cba60e
        event_trigger {67, 8}, _cba623
        event_trigger {10, 8}, _cba638
        event_trigger {41, 8}, _cba67d
        event_trigger {58, 8}, _cba6e5
        event_trigger {51, 8}, _cba6f7
        event_trigger {55, 5}, _cba5e5
        event_trigger {56, 5}, _cba709
        event_trigger {40, 6}, _cbb3e6
        event_trigger {34, 5}, _cbb4d5
        event_trigger {11, 8}, _cbb5b6

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_EXT_CYANS_DREAM
        event_trigger {38, 8}, _cb93b8
        event_trigger {88, 8}, _cb9335

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM
        event_trigger {27, 5}, _cb9297
        event_trigger {23, 5}, _cb9330
        event_trigger {30, 7}, _cb9330
        event_trigger {30, 8}, _cb9330
        event_trigger {5, 6}, _cb91aa
        event_trigger {3, 6}, _cb91b6
        event_trigger {13, 8}, _cb91f0
        event_trigger {14, 8}, _cb926c
        event_trigger {15, 8}, _cb921d
        event_trigger {13, 9}, _cb924a
        event_trigger {12, 8}, _cb924a
        event_trigger {15, 9}, _cb924a
        event_trigger {9, 5}, _cb911a
        event_trigger {8, 7}, _cb8f17
        event_trigger {9, 7}, _cb8f41
        event_trigger {10, 7}, _cb8f6b
        event_trigger {8, 9}, _cb8f95
        event_trigger {9, 9}, _cb8fbf
        event_trigger {10, 9}, _cb8fe9

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_SEATING_CARS
        event_trigger {26, 10}, _cbaa26
        event_trigger {26, 11}, _cba75c
        event_trigger {1, 7}, _cbaac4
        event_trigger {30, 7}, _cbaaaf
        event_trigger {1, 8}, _cbaac4
        event_trigger {30, 8}, _cbaaaf
        event_trigger {25, 9}, _cbb399
        event_trigger {26, 8}, _cbb399
        event_trigger {27, 9}, _cbb399

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS
        event_trigger {22, 8}, _cbaef5
        event_trigger {25, 7}, _cbaf12
        event_trigger {8, 13}, _cba808
        event_trigger {7, 7}, _cbb94a
        event_trigger {8, 7}, _cbb972
        event_trigger {9, 7}, _cbb99a
        event_trigger {5, 7}, _cbb9c2
        event_trigger {5, 11}, _cbb9c2
        event_trigger {5, 12}, _cbb9c2
        event_trigger {23, 13}, _cba406
        event_trigger {20, 10}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_DINING_CAR
        event_trigger {16, 6}, _cbb014

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_EXT_LIGHT_OF_JUDGEMENT

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH
        event_trigger {24, 8}, _cba406
        event_trigger {2, 7}, _cba406
        event_trigger {2, 8}, _cba406
        event_trigger {31, 7}, _cba792
        event_trigger {31, 8}, _cba792
        event_trigger {28, 5}, _cbb645
        event_trigger {24, 6}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_CAVE_2
        event_trigger {40, 52}, _cc4b4b
        event_trigger {40, 50}, _cc4c1b

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_HALLWAY
        event_trigger {26, 8}, _cba7b1
        event_trigger {26, 9}, _cba7b1
        event_trigger {1, 8}, _cba7c6
        event_trigger {1, 9}, _cba7c6
        event_trigger {19, 7}, _cba6bd
        event_trigger {9, 7}, _cba6ca

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_CABOOSE

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_SMALL_ROOMS
        event_trigger {23, 29}, _cba839
        event_trigger {23, 12}, _cba825
        event_trigger {8, 29}, _cba81e
        event_trigger {5, 25}, _cbb7f8
        event_trigger {8, 9}, SavePoint
        event_trigger {8, 11}, _cba406
        event_trigger {8, 12}, _cb93ab

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_CAVE_1
        event_trigger {52, 57}, _cc4447
        event_trigger {52, 58}, _cc4990
        event_trigger {50, 53}, _cc4abd

        array_label EVENT_TRIGGER, MAP_PROP::BAREN_FALLS_INT
        event_trigger {10, 5}, _cb6a2f
        event_trigger {10, 4}, _cbc214

        array_label EVENT_TRIGGER, MAP_PROP::BAREN_FALLS_EXT
        event_trigger {15, 19}, _cbc027
        event_trigger {16, 20}, _cbc027
        event_trigger {14, 20}, _cbc027
        event_trigger {12, 12}, _cbbf8b
        event_trigger {13, 12}, _cbbef1
        event_trigger {14, 12}, _cbbef1
        event_trigger {15, 12}, _cbbef1
        event_trigger {16, 12}, _cbbf09
        event_trigger {17, 12}, _cbbf23
        event_trigger {11, 12}, _cbbf3d
        event_trigger {10, 12}, _cbbf57
        event_trigger {9, 12}, _cbbf71
        event_trigger {10, 10}, _cbc03f
        event_trigger {11, 10}, _cbc03f
        event_trigger {12, 10}, _cbc03f
        event_trigger {13, 10}, _cbc03f
        event_trigger {14, 10}, _cbc03f
        event_trigger {15, 10}, _cbc03f
        event_trigger {16, 10}, _cbc03f
        event_trigger {12, 21}, _cbc223
        event_trigger {13, 21}, _cbc223
        event_trigger {14, 21}, _cbc223
        event_trigger {15, 21}, _cbc223
        event_trigger {16, 21}, _cbc223
        event_trigger {17, 21}, _cbc223
        event_trigger {18, 21}, _cbc223
        event_trigger {19, 21}, _cbc223
        event_trigger {20, 21}, _cbc223
        event_trigger {21, 21}, _cbc223

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_EXT_WOB

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_EXT_WOR
        event_trigger {27, 15}, _cc43e2
        event_trigger {27, 16}, _cc43e2

        array_label EVENT_TRIGGER, MAP_PROP::BAREN_FALLS_RIVERBANK

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_INN

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_ARSENAL

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_RELIC_SHOP
        event_trigger {29, 26}, _cc5082
        event_trigger {29, 12}, _cacd17

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_MAIL_HOUSE
        event_trigger {50, 17}, _cc509a

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_ITEM_SHOP

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_OTHER_ROOMS
        event_trigger {11, 26}, _cc50b2
        event_trigger {11, 24}, _cc4b0c
        event_trigger {7, 17}, _cc4b29

        array_label EVENT_TRIGGER, MAP_PROP::BAREN_FALLS_ENTRANCE

        array_label EVENT_TRIGGER, MAP_PROP::CRESCENT_MOUNTAIN_INT
        event_trigger {12, 22}, _cbc228
        event_trigger {13, 18}, _cbc35a
        event_trigger {5, 16}, _cbc3d2
        event_trigger {10, 8}, _cbc49f
        event_trigger {25, 17}, _cbc5fb
        event_trigger {25, 26}, _cbc21e

        array_label EVENT_TRIGGER, MAP_PROP::CRESCENT_MOUNTAIN_EXT
        event_trigger {8, 11}, _cbc84d
        event_trigger {9, 11}, _cbc84d
        event_trigger {8, 8}, _cbc223
        event_trigger {9, 8}, _cbc223

        array_label EVENT_TRIGGER, MAP_PROP::NIKEAH_EXT

        array_label EVENT_TRIGGER, MAP_PROP::BAREN_FALLS_RIVERBANK_SHADOWS_DREAM

        array_label EVENT_TRIGGER, MAP_PROP::NIKEAH_INN

        array_label EVENT_TRIGGER, MAP_PROP::NIKEAH_CAFE

        array_label EVENT_TRIGGER, MAP_PROP::NIKEAH_CHOCOBO_STABLE

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_FOREST_SHADOWS_DREAM

        array_label EVENT_TRIGGER, MAP_PROP::SERPENT_TRENCH_CAVES
        event_trigger {43, 4}, _ca8c41
        event_trigger {6, 36}, _ca8c94
        event_trigger {49, 42}, _ca8cae
        event_trigger {55, 46}, _ca8ac4

        array_label EVENT_TRIGGER, MAP_PROP::MT_ZOZO_BRIDGE

        array_label EVENT_TRIGGER, MAP_PROP::MT_ZOZO_TREASURE_CLIFF

        array_label EVENT_TRIGGER, MAP_PROP::MT_ZOZO_CLIFF_TO_CYANS_CAVE

        array_label EVENT_TRIGGER, MAP_PROP::MT_ZOZO_INT
        event_trigger {48, 11}, _cc4362
        event_trigger {40, 15}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::MT_ZOZO_CYANS_CAVE
        event_trigger {44, 55}, _cc3fa7

        array_label EVENT_TRIGGER, MAP_PROP::MT_ZOZO_CYANS_CLIFF

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_EXT_SHADOWS_DREAM

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_CAVE_1_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::MOBLIZ_EXT_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::COLOSSEUM_GUYS_HOUSE_EXT

        array_label EVENT_TRIGGER, MAP_PROP::COLOSSEUM_GUYS_HOUSE_INT

        array_label EVENT_TRIGGER, MAP_PROP::NIKEAH_DOCKS
        event_trigger {17, 4}, _ca9282

        array_label EVENT_TRIGGER, MAP_PROP::KOHLINGEN_EXT_WOB

        array_label EVENT_TRIGGER, MAP_PROP::KOHLINGEN_EXT_WOR
        event_trigger {14, 6}, _cc3be2

        array_label EVENT_TRIGGER, MAP_PROP::LETE_RIVER_EXT_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::KOHLINGEN_INN
        event_trigger {17, 21}, _cc6999

        array_label EVENT_TRIGGER, MAP_PROP::KOHLINGEN_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::KOHLINGEN_UNUSED_ARSENAL

        array_label EVENT_TRIGGER, MAP_PROP::KOHLINGEN_GENERAL_STORE
        event_trigger {21, 44}, _cc697f
        event_trigger {12, 40}, _cc698c

        array_label EVENT_TRIGGER, MAP_PROP::KOHLINGEN_CRAZY_MANS_HOUSE
        event_trigger {38, 62}, _cc6965
        event_trigger {38, 51}, _cc6972
        event_trigger {13, 56}, _cc6d31

        array_label EVENT_TRIGGER, MAP_PROP::MARANDA_LOLAS_HOUSE

        array_label EVENT_TRIGGER, MAP_PROP::KOHLINGEN_RACHELS_HOUSE
        event_trigger {39, 17}, _cc6a2e
        event_trigger {39, 19}, _cc6958

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_EXT

        array_label EVENT_TRIGGER, MAP_PROP::MAP_199

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_AUCTION_HOUSE

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_ITEM_SHOP

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_RELIC_SHOP

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_ARMOR_SHOP

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_WEAPON_SHOP

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_CHOCOBO_STABLE

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_INN

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_OWZERS_BASEMENT
        event_trigger {95, 60}, _cb4962
        event_trigger {90, 50}, _cb4b86
        event_trigger {92, 50}, _cb4b86
        event_trigger {85, 50}, _cb4bb5
        event_trigger {86, 38}, _cb4bea
        event_trigger {87, 41}, SavePoint
        event_trigger {76, 52}, _cb4c47
        event_trigger {76, 51}, _cb4c94
        event_trigger {107, 56}, _cb49f3
        event_trigger {73, 54}, _cb4a4e
        event_trigger {75, 55}, _cb4a8e
        event_trigger {77, 54}, _cb4acd
        event_trigger {79, 55}, _cb4b0c

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_CHADARNOOKS
        event_trigger {80, 14}, _cb4dc6
        event_trigger {75, 20}, _cb4ce1

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_OWZERS_HOUSE
        event_trigger {99, 30}, _cb47ae
        event_trigger {111, 18}, _cb47f4
        event_trigger {111, 25}, _cb4844
        event_trigger {105, 29}, _cb4850
        event_trigger {105, 22}, _cb485c
        event_trigger {99, 16}, _cb4874
        event_trigger {105, 15}, _cb4868
        event_trigger {99, 23}, _cb4b50
        event_trigger {114, 11}, _cb4776
        event_trigger {118, 14}, _cb4930
        event_trigger {116, 17}, _cb4893

        array_label EVENT_TRIGGER, MAP_PROP::DOMA_CASTLE_EXT_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::NARSHE_CLIFFS_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::GOGOS_CAVE_BRIDGES_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::CRESCENT_MOUNTAIN_INT_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::MT_ZOZO_BRIDGE_DARILL_FLASHBACK

        array_label EVENT_TRIGGER, MAP_PROP::BLANK_FALCON_FLYING_OFF

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_WORLD_DOORS_CLOSING

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_WORLD_EXT

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_WORLD_CAVE_TO_EXIT
        event_trigger {56, 49}, _caa78f

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_WORLD_INT

        array_label EVENT_TRIGGER, MAP_PROP::SOUTH_FIGARO_DOCKS_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::ZOZO_EXT
        event_trigger {28, 39}, _ca95c6
        event_trigger {25, 39}, _ca95dc
        event_trigger {21, 39}, _ca95f2
        event_trigger {19, 39}, _ca9607
        event_trigger {28, 33}, _ca95c6
        event_trigger {25, 33}, _ca95dc
        event_trigger {21, 33}, _ca95f2
        event_trigger {19, 33}, _ca9607
        event_trigger {35, 41}, _ca963d

        array_label EVENT_TRIGGER, MAP_PROP::MAP_222

        array_label EVENT_TRIGGER, MAP_PROP::MAP_223

        array_label EVENT_TRIGGER, MAP_PROP::MAP_224

        array_label EVENT_TRIGGER, MAP_PROP::ZOZO_INT
        event_trigger {125, 46}, _ca94ff
        event_trigger {98, 59}, _ca96bd
        event_trigger {103, 55}, _ca971a

        array_label EVENT_TRIGGER, MAP_PROP::ZOZO_RAMUH

        array_label EVENT_TRIGGER, MAP_PROP::MAP_227

        array_label EVENT_TRIGGER, MAP_PROP::MAP_228

        array_label EVENT_TRIGGER, MAP_PROP::MAP_229

        array_label EVENT_TRIGGER, MAP_PROP::MAP_230

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_THEATER_WOR

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA
        event_trigger {120, 27}, _cab484
        event_trigger {118, 27}, _cab497
        event_trigger {117, 27}, _cab570
        event_trigger {116, 27}, _cab6fb

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_STAGE_FIGHT_SCENE

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_STAGE_INTRO

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_STAGE_CATWALK

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_CASTLE
        event_trigger {8, 9}, _cabe6d

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_LOBBY
        event_trigger {72, 30}, _ca5f48
        event_trigger {48, 30}, _ca5f69

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_BACKSTAGE_DURING_OPERA
        event_trigger {99, 18}, _cabae6
        event_trigger {97, 7}, _cabafd

        array_label EVENT_TRIGGER, MAP_PROP::OPERA_HOUSE_STAGE_LIGHTS_OUT

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE
        event_trigger {52, 39}, _cc8157
        event_trigger {52, 40}, _cc817f
        event_trigger {52, 41}, _cc816b
        event_trigger {58, 7}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_UPPER_CASTLE_EXT_CRANES

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_TOWN_EXT
        event_trigger {43, 38}, _cc96c9
        event_trigger {30, 59}, _cc8321
        event_trigger {31, 60}, _cc8321
        event_trigger {32, 60}, _cc8321
        event_trigger {33, 60}, _cc8321
        event_trigger {34, 59}, _cc8321
        event_trigger {56, 39}, _cc93dc
        event_trigger {57, 39}, _cc93dc
        event_trigger {58, 39}, _cc93dc

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_LOWER_CASTLE_EXT
        event_trigger {11, 25}, _cc972c
        event_trigger {15, 26}, _cc977b
        event_trigger {15, 27}, _cc9781
        event_trigger {15, 28}, _cc9781
        event_trigger {16, 28}, _cc9781
        event_trigger {17, 28}, _cc9781
        event_trigger {18, 28}, _cc9781
        event_trigger {19, 28}, _cc9781
        event_trigger {11, 26}, _cc984a
        event_trigger {12, 26}, _cc984a
        event_trigger {13, 26}, _cc984a
        event_trigger {14, 26}, _cc984a
        event_trigger {16, 26}, _cc984a
        event_trigger {17, 26}, _cc984a
        event_trigger {18, 26}, _cc984a
        event_trigger {19, 26}, _cc984a
        event_trigger {8, 18}, _cc835c
        event_trigger {11, 31}, _cc9359
        event_trigger {12, 31}, _cc9359
        event_trigger {13, 31}, _cc9359
        event_trigger {14, 31}, _cc9359
        event_trigger {15, 31}, _cc9359
        event_trigger {16, 31}, _cc9359
        event_trigger {17, 31}, _cc9359
        event_trigger {18, 31}, _cc9359
        event_trigger {19, 31}, _cc9359

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_UPPER_CASTLE_EXT

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_INN
        event_trigger {7, 58}, _cc92f5

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_WEAPON_SHOP
        event_trigger {27, 16}, _cc931d

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_CAFE
        event_trigger {47, 20}, _cc9345

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_ARMOR_SHOP
        event_trigger {8, 15}, _cc9331

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_TINY_HOUSE
        event_trigger {20, 33}, _cc9309

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_CASTLE_INT
        event_trigger {54, 16}, _cc8490
        event_trigger {53, 11}, _cc85e3
        event_trigger {55, 11}, _cc860d
        event_trigger {76, 56}, _cc83e8
        event_trigger {80, 49}, _cc8342
        event_trigger {85, 49}, _cc8342
        event_trigger {98, 49}, _cc8342
        event_trigger {51, 50}, _cc8342
        event_trigger {23, 12}, _cc91c0

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_CASTLE_DINING_ROOM
        event_trigger {80, 20}, _cc8e63

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_CASTLE_BARRACKS

        array_label EVENT_TRIGGER, MAP_PROP::VECTOR_TOWN_EXT_ON_FIRE

        array_label EVENT_TRIGGER, MAP_PROP::MAP_254

        array_label EVENT_TRIGGER, MAP_PROP::MAP_255

        array_label EVENT_TRIGGER, MAP_PROP::MAP_256

        array_label EVENT_TRIGGER, MAP_PROP::MAP_257

        array_label EVENT_TRIGGER, MAP_PROP::MAP_258

        array_label EVENT_TRIGGER, MAP_PROP::MAP_259

        array_label EVENT_TRIGGER, MAP_PROP::MAP_260

        array_label EVENT_TRIGGER, MAP_PROP::MAP_261

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_FACTORY_UPPER
        event_trigger {22, 53}, _cc7651
        event_trigger {22, 54}, _cc765f
        event_trigger {10, 54}, _cc7682
        event_trigger {6, 31}, _cc76a7
        event_trigger {4, 22}, _cc76cc
        event_trigger {9, 22}, _cc76f1
        event_trigger {5, 12}, _cc7716
        event_trigger {3, 21}, _cc772c
        event_trigger {4, 21}, _cc772c
        event_trigger {19, 24}, _cc7735
        event_trigger {19, 23}, _cc7753
        event_trigger {19, 25}, _cc7771
        event_trigger {21, 24}, _cc77b0
        event_trigger {21, 23}, _cc77ce
        event_trigger {21, 25}, _cc77ec
        event_trigger {21, 27}, _cc781b
        event_trigger {11, 17}, _cc784a
        event_trigger {11, 16}, _cc7862
        event_trigger {11, 18}, _cc787a
        event_trigger {11, 21}, _cc78a5
        event_trigger {11, 45}, _cc78d0
        event_trigger {28, 9}, _cc72c9

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_FACTORY_LOWER
        event_trigger {40, 32}, _cc7431
        event_trigger {41, 32}, _cc73e1
        event_trigger {42, 32}, _cc7409
        event_trigger {36, 44}, _cc7565
        event_trigger {37, 44}, _cc7581
        event_trigger {38, 44}, _cc7573
        event_trigger {24, 17}, _cc75bb
        event_trigger {24, 18}, _cc75c9
        event_trigger {42, 41}, _cc78e0
        event_trigger {49, 48}, _cc7905

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_FACTORY_GARBAGE_ROOM
        event_trigger {6, 6}, _cc75f6

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_FACTORY_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_RESEARCH_FACILITY_ELEVATOR

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_STAIRWAY_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_TUBE_ROOM_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_RESEARCH_FACILITY_STAIRWAY

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_FACTORY_SAVE_POINT
        event_trigger {25, 10}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_RESEARCH_FACILITY_TUBE_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM
        event_trigger {3, 55}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_RESEARCH_FACILITY_NUMBER_024

        array_label EVENT_TRIGGER, MAP_PROP::MAGITEK_RESEARCH_FACILITY_ESPER_ROOM
        event_trigger {10, 9}, _cc7a60
        event_trigger {20, 13}, _cc7f43

        array_label EVENT_TRIGGER, MAP_PROP::MAP_275

        array_label EVENT_TRIGGER, MAP_PROP::GOGOS_CAVE_FIRST_3_ROOMS
        event_trigger {48, 32}, _cb7e4c
        event_trigger {49, 32}, _cb7e4c
        event_trigger {47, 30}, _cb7e4c
        event_trigger {46, 30}, _cb7e4c
        event_trigger {44, 32}, _cb7e4c
        event_trigger {45, 32}, _cb7e4c
        event_trigger {41, 32}, _cb7e4c
        event_trigger {40, 32}, _cb7e4c
        event_trigger {39, 32}, _cb7e4c
        event_trigger {38, 32}, _cb7e4c
        event_trigger {37, 32}, _cb7e4c
        event_trigger {34, 32}, _cb7e4c
        event_trigger {33, 32}, _cb7e4c
        event_trigger {32, 32}, _cb7e4c
        event_trigger {31, 32}, _cb7e4c
        event_trigger {44, 28}, _cb7e63
        event_trigger {45, 28}, _cb7e63
        event_trigger {46, 28}, _cb7e63
        event_trigger {47, 28}, _cb7e63
        event_trigger {48, 28}, _cb7e63
        event_trigger {49, 28}, _cb7e63
        event_trigger {40, 28}, _cb7e63
        event_trigger {41, 28}, _cb7e63
        event_trigger {39, 30}, _cb7e63
        event_trigger {38, 30}, _cb7e63
        event_trigger {37, 30}, _cb7e63
        event_trigger {31, 28}, _cb7e63
        event_trigger {32, 28}, _cb7e63
        event_trigger {33, 28}, _cb7e63
        event_trigger {34, 28}, _cb7e63
        event_trigger {49, 30}, _cb7ea8
        event_trigger {48, 30}, _cb7ea8
        event_trigger {45, 30}, _cb7ea8
        event_trigger {44, 30}, _cb7ea8
        event_trigger {40, 30}, _cb7ea8
        event_trigger {41, 30}, _cb7ea8
        event_trigger {34, 30}, _cb7ea8
        event_trigger {33, 30}, _cb7ea8
        event_trigger {32, 30}, _cb7ea8
        event_trigger {31, 30}, _cb7ea8
        event_trigger {29, 32}, _cb7e7a
        event_trigger {27, 32}, _cb7e91
        event_trigger {46, 17}, _cb8062
        event_trigger {5, 6}, _cb7d9d

        array_label EVENT_TRIGGER, MAP_PROP::GOGOS_CAVE_SHORT_TUNNEL

        array_label EVENT_TRIGGER, MAP_PROP::GOGOS_CAVE_GOGOS_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::GOGOS_CAVE_SAVE_POINT
        event_trigger {24, 4}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::GOGOS_CAVE_LAST_2_ROOMS
        event_trigger {30, 42}, _cb81a2
        event_trigger {35, 46}, _cb81a2
        event_trigger {41, 44}, _cb81a2
        event_trigger {46, 48}, _cb81a2
        event_trigger {46, 49}, _cb81a2
        event_trigger {47, 48}, _cb81a2
        event_trigger {47, 49}, _cb81a2
        event_trigger {50, 43}, _cb81a2
        event_trigger {49, 43}, _cb81a2
        event_trigger {54, 45}, _cb81a2
        event_trigger {54, 46}, _cb81ab
        event_trigger {35, 47}, _cb81ab
        event_trigger {30, 43}, _cb81ab
        event_trigger {50, 44}, _cb81ab
        event_trigger {25, 49}, _cb81b4
        event_trigger {26, 49}, _cb81b4
        event_trigger {27, 48}, _cb81b4
        event_trigger {53, 48}, _cb81b4
        event_trigger {54, 48}, _cb81b4
        event_trigger {55, 48}, _cb81b4
        event_trigger {53, 49}, _cb81bd
        event_trigger {54, 49}, _cb81bd
        event_trigger {55, 49}, _cb81bd
        event_trigger {25, 50}, _cb81bd
        event_trigger {26, 50}, _cb81bd
        event_trigger {27, 49}, _cb81bd
        event_trigger {26, 54}, _cb809a
        event_trigger {54, 53}, _cb80a9
        event_trigger {26, 53}, _cb80b8
        event_trigger {54, 52}, _cb80b8
        event_trigger {14, 54}, _cb7eb1
        event_trigger {8, 52}, _cb7ed2
        event_trigger {10, 48}, _cb7f01
        event_trigger {8, 46}, _cb7f22
        event_trigger {6, 48}, _cb7f51
        event_trigger {12, 48}, _cb7e63
        event_trigger {14, 51}, _cb7e91
        event_trigger {6, 54}, _cb7f72
        event_trigger {1, 52}, _cb7f93
        event_trigger {1, 48}, _cb7fb4
        event_trigger {10, 54}, _cb7fd5
        event_trigger {2, 54}, _cb7ff6
        event_trigger {12, 50}, _cb7e4c
        event_trigger {12, 51}, _cb807e

        array_label EVENT_TRIGGER, MAP_PROP::UMAROS_CAVE_OTHER_CAVES
        event_trigger {15, 60}, _ccd8a7
        event_trigger {10, 54}, _ccd8b2
        event_trigger {11, 53}, _ccd8d4
        event_trigger {31, 9}, _ccd93a
        event_trigger {40, 12}, _ccd967

        array_label EVENT_TRIGGER, MAP_PROP::UMAROS_CAVE_SECOND_CAVE
        event_trigger {14, 30}, _ccd8f6
        event_trigger {33, 26}, _ccd918

        array_label EVENT_TRIGGER, MAP_PROP::UMAROS_CAVE_UMAROS_ROOM
        event_trigger {57, 7}, _cc3839

        array_label EVENT_TRIGGER, MAP_PROP::MARANDA_EXT

        array_label EVENT_TRIGGER, MAP_PROP::DOMA_CASTLE_EXT_WOB

        array_label EVENT_TRIGGER, MAP_PROP::MAP_286

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_AFTER_GUARDIAN
        event_trigger {36, 28}, _cc101c
        event_trigger {36, 29}, _cc1012

        array_label EVENT_TRIGGER, MAP_PROP::MARANDA_INN

        array_label EVENT_TRIGGER, MAP_PROP::MARANDA_WEAPON_SHOP

        array_label EVENT_TRIGGER, MAP_PROP::MARANDA_ARMOR_SHOP

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_GUARDIAN
        event_trigger {12, 14}, _cc1827
        event_trigger {12, 12}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_SMALL_SWITCH
        event_trigger {87, 12}, _cc1447

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_AFTER_INFERNO

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_BEFORE_GOLD_DRAGON

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_BEFORE_TUBE_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS

        array_label EVENT_TRIGGER, MAP_PROP::DARILLS_TOMB_ENTRANCE
        event_trigger {8, 10}, _ca3f83

        array_label EVENT_TRIGGER, MAP_PROP::DARILLS_TOMB_FIRST_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::DARILLS_TOMB_UPSTAIRS
        event_trigger {28, 43}, _ca41a3
        event_trigger {100, 7}, _ca435d
        event_trigger {100, 14}, _ca42f1
        event_trigger {56, 14}, _ca422e
        event_trigger {56, 20}, _ca4259
        event_trigger {75, 43}, _ca3ff3
        event_trigger {75, 38}, _ca4004
        event_trigger {79, 38}, _ca4015
        event_trigger {79, 43}, _ca4026
        event_trigger {12, 39}, _ca4037

        array_label EVENT_TRIGGER, MAP_PROP::DARILLS_TOMB_DOWNSTAIRS
        event_trigger {61, 33}, _ca41c3
        event_trigger {70, 8}, _ca41e0
        event_trigger {71, 9}, _ca4278
        event_trigger {71, 10}, _ca428d
        event_trigger {79, 6}, _ca42c0
        event_trigger {76, 10}, _ca4216
        event_trigger {122, 14}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::DARILLS_TOMB_STAIRWAY
        event_trigger {17, 16}, _ca44ba

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_EXT_ENDING

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_2_CONVEYERS
        event_trigger {7, 16}, _cc102a
        event_trigger {7, 18}, _cc1012
        event_trigger {12, 17}, _cc1008
        event_trigger {12, 19}, _cc1031

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_FIXED_DICE_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::TZEN_EXT_WOR
        event_trigger {22, 28}, _cc58d4
        event_trigger {23, 28}, _cc58d4
        event_trigger {22, 25}, _cc583e
        event_trigger {23, 25}, _cc583e
        event_trigger {16, 9}, _cc58ff

        array_label EVENT_TRIGGER, MAP_PROP::TZEN_EXT_WOB

        array_label EVENT_TRIGGER, MAP_PROP::TZEN_ITEM_SHOP
        event_trigger {34, 21}, _cc5c09

        array_label EVENT_TRIGGER, MAP_PROP::TZEN_INN
        event_trigger {18, 58}, _cc5c1d

        array_label EVENT_TRIGGER, MAP_PROP::TZEN_WEAPON_SHOP
        event_trigger {39, 51}, _cc5c31

        array_label EVENT_TRIGGER, MAP_PROP::TZEN_ARMOR_SHOP
        event_trigger {56, 52}, _cc5c45

        array_label EVENT_TRIGGER, MAP_PROP::TZEN_COLLAPSING_HOUSE
        event_trigger {123, 61}, _cc5c59
        event_trigger {117, 12}, _cc5958

        array_label EVENT_TRIGGER, MAP_PROP::TZEN_RELIC_SHOP
        event_trigger {81, 22}, _cc5c6d

        array_label EVENT_TRIGGER, MAP_PROP::PHOENIX_CAVE_DOWNSTAIRS
        event_trigger {25, 44}, _cc286a
        event_trigger {40, 38}, _cc288a
        event_trigger {36, 34}, _cc216f
        event_trigger {36, 31}, _cc2191
        event_trigger {44, 31}, _cc21b1
        event_trigger {44, 34}, _cc21b1
        event_trigger {34, 21}, _cc286a
        event_trigger {41, 27}, _cc290b
        event_trigger {46, 16}, _cc2934
        event_trigger {25, 17}, _cc21d1
        event_trigger {9, 17}, _cc21fb
        event_trigger {6, 19}, _cc2225
        event_trigger {6, 23}, _cc223f
        event_trigger {8, 25}, _cc2259
        event_trigger {16, 25}, _cc2279
        event_trigger {18, 23}, _cc2299
        event_trigger {18, 15}, _cc22b7
        event_trigger {23, 20}, _cc22d5
        event_trigger {23, 14}, _cc22f1
        event_trigger {18, 54}, _cc2b34
        event_trigger {6, 53}, _cc2b43
        event_trigger {8, 50}, _cc238d
        event_trigger {14, 50}, _cc23af
        event_trigger {14, 47}, _cc215e

        array_label EVENT_TRIGGER, MAP_PROP::PHOENIX_CAVE_DOWNSTAIRS_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::PHOENIX_CAVE_UPSTAIRS
        event_trigger {35, 55}, _cc2705
        event_trigger {34, 55}, _cc2729
        event_trigger {36, 55}, _cc2729
        event_trigger {35, 56}, _cc2729
        event_trigger {35, 52}, _cc274d
        event_trigger {35, 51}, _cc2771
        event_trigger {36, 40}, _cc2795
        event_trigger {36, 39}, _cc27a4
        event_trigger {36, 41}, _cc27a4
        event_trigger {37, 40}, _cc27a4
        event_trigger {33, 42}, _cc27b3
        event_trigger {34, 41}, _cc27b3
        event_trigger {33, 40}, _cc27b3
        event_trigger {34, 39}, _cc27b3
        event_trigger {33, 38}, _cc27b3
        event_trigger {34, 37}, _cc27b3
        event_trigger {24, 44}, _cc280e
        event_trigger {23, 49}, _cc284b
        event_trigger {43, 41}, _cc28e7
        event_trigger {43, 43}, _cc28e7
        event_trigger {43, 45}, _cc28e7
        event_trigger {42, 42}, _cc28e7
        event_trigger {42, 44}, _cc28e7
        event_trigger {49, 38}, _cc28e7
        event_trigger {50, 39}, _cc28e7
        event_trigger {51, 38}, _cc28e7
        event_trigger {46, 43}, _cc28c9
        event_trigger {45, 43}, _cc28d8
        event_trigger {47, 43}, _cc28d8
        event_trigger {46, 42}, _cc28d8
        event_trigger {46, 44}, _cc28d8
        event_trigger {39, 15}, _cc2945
        event_trigger {39, 14}, _cc2954
        event_trigger {39, 16}, _cc2954
        event_trigger {38, 15}, _cc2954
        event_trigger {40, 15}, _cc2954
        event_trigger {37, 9}, _cc2963
        event_trigger {39, 9}, _cc2963
        event_trigger {41, 9}, _cc2963
        event_trigger {43, 9}, _cc2963
        event_trigger {36, 10}, _cc2963
        event_trigger {38, 10}, _cc2963
        event_trigger {40, 10}, _cc2963
        event_trigger {42, 10}, _cc2963
        event_trigger {44, 10}, _cc2963
        event_trigger {37, 11}, _cc2963
        event_trigger {39, 11}, _cc2963
        event_trigger {41, 11}, _cc2963
        event_trigger {43, 11}, _cc2963
        event_trigger {23, 19}, _cc2987
        event_trigger {23, 18}, _cc29ab
        event_trigger {23, 20}, _cc29ab
        event_trigger {22, 19}, _cc29ab
        event_trigger {24, 19}, _cc29ab
        event_trigger {12, 23}, _cc29cf
        event_trigger {12, 22}, _cc29f7
        event_trigger {12, 24}, _cc29f7
        event_trigger {11, 23}, _cc29f7
        event_trigger {19, 10}, _cc2a1f
        event_trigger {4, 23}, _cc230d
        event_trigger {10, 23}, _cc234d
        event_trigger {10, 32}, _cc2aac
        event_trigger {12, 32}, _cc2af0
        event_trigger {37, 28}, SavePoint
        event_trigger {19, 22}, _cc23d1
        event_trigger {19, 24}, _cc23dc

        array_label EVENT_TRIGGER, MAP_PROP::PHOENIX_CAVE_UPSTAIRS_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::CYANS_DREAM_3_STOOGES
        event_trigger {25, 51}, _cb8b69
        event_trigger {28, 49}, _cb8b69
        event_trigger {15, 43}, _cb8b83
        event_trigger {19, 43}, _cb8b83
        event_trigger {46, 56}, _cb8baa
        event_trigger {47, 55}, _cb8baa
        event_trigger {45, 55}, _cb8baa
        event_trigger {46, 55}, _cb8bd1
        event_trigger {23, 53}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::PHOENIX_CAVE_ENTRANCE
        event_trigger {5, 6}, _cc20e5

        array_label EVENT_TRIGGER, MAP_PROP::CYANS_DREAM_CLIFFS
        event_trigger {14, 25}, _cb94e7
        event_trigger {24, 25}, _cb94b2

        array_label EVENT_TRIGGER, MAP_PROP::CYANS_DREAM_CAVES
        event_trigger {22, 24}, _cb94a1

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM
        event_trigger {22, 5}, _cb8dc3
        event_trigger {17, 5}, _cb8e1d
        event_trigger {14, 5}, _cb8e7d
        event_trigger {9, 5}, _cb8ec1
        event_trigger {8, 7}, _cb8f17
        event_trigger {9, 7}, _cb8f41
        event_trigger {10, 7}, _cb8f6b
        event_trigger {8, 9}, _cb8f95
        event_trigger {9, 9}, _cb8fbf
        event_trigger {10, 9}, _cb8fe9

        array_label EVENT_TRIGGER, MAP_PROP::PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM
        event_trigger {28, 5}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::ALBROOK_EXT_WOB
        event_trigger {43, 26}, _cc62f2
        event_trigger {45, 26}, _cc632d

        array_label EVENT_TRIGGER, MAP_PROP::ALBROOK_EXT_WOR

        array_label EVENT_TRIGGER, MAP_PROP::ALBROOK_INN
        event_trigger {58, 57}, _cc60d2

        array_label EVENT_TRIGGER, MAP_PROP::ALBROOK_WEAPON_SHOP
        event_trigger {4, 56}, _cc60e6

        array_label EVENT_TRIGGER, MAP_PROP::ALBROOK_ARMOR_SHOP
        event_trigger {101, 24}, _cc60fa

        array_label EVENT_TRIGGER, MAP_PROP::ALBROOK_ITEM_SHOP
        event_trigger {37, 55}, _cc610e

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_FALL_AFTER_ATMA

        array_label EVENT_TRIGGER, MAP_PROP::ALBROOK_CAFE_RELIC_SHOP
        event_trigger {31, 22}, _cc5f95
        event_trigger {37, 30}, _cc5f95
        event_trigger {31, 21}, _cc5fa2
        event_trigger {8, 27}, _cc6122
        event_trigger {37, 31}, _cc6136

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_ATMAS_ROOM
        event_trigger {81, 60}, _cc135c
        event_trigger {76, 51}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::ALBROOK_DOCKS
        event_trigger {21, 1}, _cbc87a
        event_trigger {22, 1}, _cbc87a
        event_trigger {10, 10}, _cbcb74
        event_trigger {11, 10}, _cbcbde

        array_label EVENT_TRIGGER, MAP_PROP::MAP_333

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_EXT
        event_trigger {57, 44}, _ca03ba
        event_trigger {35, 21}, _ca03c9
        event_trigger {8, 37}, _ca03d8
        event_trigger {34, 53}, _cc1480
        event_trigger {33, 54}, _cc1493
        event_trigger {30, 16}, _cc174f
        event_trigger {56, 22}, _cc0fc3
        event_trigger {41, 18}, _cc0fd4
        event_trigger {14, 17}, _cc0fe5
        event_trigger {6, 20}, _cc101c
        event_trigger {6, 21}, _cc1012
        event_trigger {7, 20}, _cc1008
        event_trigger {7, 21}, _cc1023
        event_trigger {16, 42}, _cc102a
        event_trigger {16, 44}, _cc1012
        event_trigger {11, 45}, _cc1008
        event_trigger {11, 50}, _cc1038
        event_trigger {55, 24}, _cc103f
        event_trigger {55, 28}, _cc1012
        event_trigger {56, 24}, _cc1008
        event_trigger {56, 28}, _cc1046
        event_trigger {34, 50}, _cc1008
        event_trigger {34, 51}, _cc1023
        event_trigger {39, 42}, _cc1008
        event_trigger {39, 43}, _cc1023

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_GOLD_DRAGONS_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_TOP_WITH_COINS

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_LOWER_SWITCH_ROOM
        event_trigger {4, 12}, _cc14af
        event_trigger {12, 12}, _cc14be
        event_trigger {8, 6}, _cc16ac

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_MINERVA_ROOM
        event_trigger {54, 29}, _cc1418

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_339

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_EXT_WOB
        event_trigger {54, 18}, _cc0977

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_EXT_KEFKA_ATTACK
        event_trigger {9, 29}, _cc0942
        event_trigger {9, 28}, _cc0942
        event_trigger {9, 31}, _cc0942
        event_trigger {9, 32}, _cc0942
        event_trigger {9, 33}, _cc0942
        event_trigger {9, 34}, _cc0942
        event_trigger {22, 45}, _cc094c
        event_trigger {21, 45}, _cc094c
        event_trigger {19, 46}, _cc094c
        event_trigger {20, 46}, _cc094c
        event_trigger {24, 45}, _cc094c
        event_trigger {25, 45}, _cc094c
        event_trigger {25, 16}, _cc0956
        event_trigger {24, 16}, _cc0956
        event_trigger {27, 16}, _cc0956
        event_trigger {28, 15}, _cc0956

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_EXT_BARAM_CLYDE

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_EXT_WOB_FIRST_TIME
        event_trigger {35, 15}, _cbd89f
        event_trigger {25, 12}, _cbd8f9

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_EXT_WOR
        event_trigger {54, 18}, _cc0977
        event_trigger {22, 39}, _cb75bf
        event_trigger {23, 39}, _cb75d5
        event_trigger {20, 48}, _cb7d69
        event_trigger {21, 48}, _cb7d69
        event_trigger {22, 48}, _cb7d69
        event_trigger {23, 48}, _cb7d69
        event_trigger {24, 48}, _cb7d69
        event_trigger {25, 48}, _cb7d69
        event_trigger {0, 28}, _cb7d69
        event_trigger {0, 29}, _cb7d69
        event_trigger {0, 30}, _cb7d69
        event_trigger {0, 31}, _cb7d69
        event_trigger {22, 46}, _cb7d5c
        event_trigger {24, 46}, _cb7d5c
        event_trigger {23, 45}, _cb7d5c

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_ARMORY
        event_trigger {10, 48}, _cbd30f
        event_trigger {23, 48}, _cbd336

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_INN
        event_trigger {23, 24}, _cbd35d

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_ITEM_SHOP
        event_trigger {36, 45}, _cbd384

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_ELDERS_HOUSE
        event_trigger {60, 43}, _cbd3ab

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_STRAGO_RELMS_HOUSE
        event_trigger {37, 25}, _cbec92

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_RELIC_SHOP
        event_trigger {44, 14}, _cbd3f3

        array_label EVENT_TRIGGER, MAP_PROP::THAMASA_BURNING_BUILDING
        event_trigger {4, 10}, _cbe5e4
        event_trigger {21, 22}, _cbe622
        event_trigger {46, 53}, _cbe767

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_TUBE_ROOM

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_IN_THE_VELDT
        event_trigger {57, 44}, SavePoint
        event_trigger {35, 56}, _cb799f
        event_trigger {43, 16}, _cb79e6
        event_trigger {59, 18}, _cb7a18

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_GODDESS_SKULL_DRAGON
        event_trigger {11, 32}, _cc1716
        event_trigger {12, 32}, _cc1716
        event_trigger {13, 32}, _cc1716
        event_trigger {12, 31}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_DOOM_UPPER_SWITCH
        event_trigger {35, 9}, _cc1598
        event_trigger {43, 9}, _cc15b2
        event_trigger {39, 9}, _cc15cc
        event_trigger {35, 6}, _cc15cc
        event_trigger {43, 6}, _cc15cc
        event_trigger {39, 20}, _cc1698
        event_trigger {64, 12}, _cc16d6
        event_trigger {64, 11}, SavePoint
        event_trigger {64, 10}, _cc1803
        event_trigger {64, 8}, _cc1815

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_TOP_AFTER_BATTLE

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_TOP_BEFORE_BATTLE

        array_label EVENT_TRIGGER, MAP_PROP::FLOATING_ISLAND_SAVE_POINT
        event_trigger {8, 10}, SavePoint
        event_trigger {8, 8}, _cad940

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_2ND_LEVEL

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_3RD_LEVEL

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_4TH_LEVEL

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_BOTTOM
        event_trigger {8, 12}, _cc5275
        event_trigger {7, 13}, _cc522e
        event_trigger {9, 13}, _cc5248
        event_trigger {8, 14}, _cc5262

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_1ST_LEVEL

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_TOP
        event_trigger {8, 8}, _cc544b

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_1ST_TREASURE
        event_trigger {8, 6}, _cc55a6

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_TOP_TREASURE
        event_trigger {7, 8}, _cc5440

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_2ND_TREASURE

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_3RD_TREASURE

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_4TH_TREASURE

        array_label EVENT_TRIGGER, MAP_PROP::FANATICS_TOWER_SECRET_TREASURE

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_MOUNTAIN_STATUE_CAVE
        event_trigger {15, 22}, _cbefa5
        event_trigger {15, 20}, _cbf168

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_MOUNTAIN_EXT_1

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_MOUNTAIN_EXT_2
        event_trigger {20, 17}, _cbef43

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_MOUNTAIN_EXT_3

        array_label EVENT_TRIGGER, MAP_PROP::ESPER_MOUNTAIN_CAVES
        event_trigger {53, 17}, _cbef1b
        event_trigger {47, 57}, _cbef71
        event_trigger {8, 44}, SavePoint
        event_trigger {11, 51}, _cbee8f
        event_trigger {12, 46}, _cbeebe
        event_trigger {17, 49}, _cbeeec
        event_trigger {15, 17}, _cbf2b5
        event_trigger {47, 53}, _cbee62
        event_trigger {39, 54}, _cbee71
        event_trigger {36, 53}, _cbee80

        array_label EVENT_TRIGGER, MAP_PROP::FLOATING_ISLAND_EXT_START_OF_COLLAPSE

        array_label EVENT_TRIGGER, MAP_PROP::IMPERIAL_BASE_EXT
        event_trigger {6, 16}, _cb25d6
        event_trigger {7, 17}, _cb25d6
        event_trigger {6, 18}, _cb25d6

        array_label EVENT_TRIGGER, MAP_PROP::IMPERIAL_BASE_INT

        array_label EVENT_TRIGGER, MAP_PROP::IMPERIAL_BASE_UNUSED

        array_label EVENT_TRIGGER, MAP_PROP::FLOATING_ISLAND_PARALLAX_ONLY

        array_label EVENT_TRIGGER, MAP_PROP::MAP_381

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_THE_SEALED_GATE_1ST_CAVE

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_THE_SEALED_GATE_2ND_CAVE

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        event_trigger {5, 43}, _cb2a9f
        event_trigger {40, 11}, _cb2f65
        event_trigger {46, 11}, _cb2f00
        event_trigger {58, 18}, _cb2fe7
        event_trigger {62, 11}, _cb3062
        event_trigger {66, 11}, _cb307e
        event_trigger {71, 15}, _cb3176
        event_trigger {89, 29}, _cb31f0
        event_trigger {96, 18}, _cb3251
        event_trigger {99, 18}, _cb328f
        event_trigger {104, 17}, _cb33c9
        event_trigger {112, 16}, _cb36b5
        event_trigger {99, 13}, _cb3804
        event_trigger {100, 12}, _cb3825
        event_trigger {101, 13}, _cb3846
        event_trigger {75, 28}, _cb30cf
        event_trigger {79, 30}, _cb30ed
        event_trigger {75, 34}, _cb310b
        event_trigger {71, 26}, _cb3129

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE
        event_trigger {3, 2}, _cb2aca
        event_trigger {10, 2}, _cb2ae8
        event_trigger {11, 3}, _cb2c6e
        event_trigger {13, 11}, _cb2c8c
        event_trigger {7, 2}, _cb2dbb
        event_trigger {9, 2}, _cb2dbb
        event_trigger {9, 4}, _cb2dbb
        event_trigger {5, 5}, _cb2dbb
        event_trigger {6, 5}, _cb2dbb
        event_trigger {9, 5}, _cb2dbb
        event_trigger {13, 5}, _cb2dbb
        event_trigger {13, 6}, _cb2dbb
        event_trigger {5, 7}, _cb2dbb
        event_trigger {11, 7}, _cb2dbb
        event_trigger {13, 7}, _cb2dbb
        event_trigger {14, 7}, _cb2dbb
        event_trigger {5, 8}, _cb2dbb
        event_trigger {12, 9}, _cb2dbb
        event_trigger {6, 10}, _cb2dbb
        event_trigger {14, 10}, _cb2dbb
        event_trigger {10, 11}, _cb2dbb
        event_trigger {4, 2}, _cb2dd2
        event_trigger {5, 2}, _cb2dd2
        event_trigger {6, 2}, _cb2dd2
        event_trigger {5, 3}, _cb2dd2
        event_trigger {7, 3}, _cb2dd2
        event_trigger {8, 3}, _cb2dd2
        event_trigger {9, 3}, _cb2dd2
        event_trigger {11, 4}, _cb2dd2
        event_trigger {11, 5}, _cb2dd2
        event_trigger {3, 7}, _cb2dd2
        event_trigger {10, 8}, _cb2dd2
        event_trigger {11, 8}, _cb2dd2
        event_trigger {12, 8}, _cb2dd2
        event_trigger {13, 8}, _cb2dd2
        event_trigger {14, 8}, _cb2dd2
        event_trigger {7, 9}, _cb2dd2
        event_trigger {10, 9}, _cb2dd2
        event_trigger {9, 11}, _cb2dd2
        event_trigger {15, 10}, _cb2de9

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_THE_SEALED_GATE_SAVE_POINT
        event_trigger {74, 53}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_THE_SEALED_GATE_UNUSED_1

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_THE_SEALED_GATE_UNUSED_2

        array_label EVENT_TRIGGER, MAP_PROP::MAP_389

        array_label EVENT_TRIGGER, MAP_PROP::MAP_390

        array_label EVENT_TRIGGER, MAP_PROP::CAVE_TO_THE_SEALED_GATE_GATE
        event_trigger {8, 21}, _cb39ca

        array_label EVENT_TRIGGER, MAP_PROP::JIDOOR_EXT_FLOATING_ISLAND_SHADOW

        array_label EVENT_TRIGGER, MAP_PROP::FLOATING_ISLAND_EXT_COLLAPSING
        event_trigger {73, 11}, _cae8ad
        event_trigger {86, 10}, _cae8c4
        event_trigger {90, 13}, _cae8db
        event_trigger {73, 21}, _cae480
        event_trigger {73, 22}, _cae480
        event_trigger {77, 16}, _cae49d
        event_trigger {77, 8}, _cae4da
        event_trigger {77, 9}, _cae4da
        event_trigger {80, 9}, _cae4f4
        event_trigger {80, 10}, _cae4f4
        event_trigger {87, 10}, _cae51a
        event_trigger {90, 16}, _cae529
        event_trigger {97, 16}, _cae54b
        event_trigger {99, 17}, _cae55e
        event_trigger {99, 18}, _cae55e
        event_trigger {115, 17}, _ca577e
        event_trigger {112, 15}, _cae402
        event_trigger {111, 15}, _cae40b

        array_label EVENT_TRIGGER, MAP_PROP::FLOATING_ISLAND_EXT
        event_trigger {19, 12}, _cad52b
        event_trigger {25, 19}, _cad53a
        event_trigger {40, 12}, _cad550
        event_trigger {40, 6}, _cad583
        event_trigger {32, 16}, _cad5ac
        event_trigger {44, 11}, _cad62f
        event_trigger {36, 28}, _cad645
        event_trigger {67, 39}, _cad660
        event_trigger {42, 17}, _cad697
        event_trigger {40, 24}, _cad728
        event_trigger {63, 31}, _cad752
        event_trigger {48, 22}, _cad7d6
        event_trigger {77, 31}, _cad802
        event_trigger {52, 24}, _cad888
        event_trigger {59, 39}, _cad8af
        event_trigger {82, 30}, _cad8d1
        event_trigger {63, 28}, _cad907
        event_trigger {89, 25}, _cada55
        event_trigger {70, 23}, _cadac0
        event_trigger {60, 11}, _cadd1e
        event_trigger {7, 12}, SavePoint
        event_trigger {70, 29}, _ca5a6c
        event_trigger {90, 43}, _cad916

        array_label EVENT_TRIGGER, MAP_PROP::MAP_395

        array_label EVENT_TRIGGER, MAP_PROP::SOLITARY_ISLAND_HOUSE_EXT

        array_label EVENT_TRIGGER, MAP_PROP::SOLITARY_ISLAND_HOUSE_INT

        array_label EVENT_TRIGGER, MAP_PROP::SOLITARY_ISLAND_BEACH_FISH

        array_label EVENT_TRIGGER, MAP_PROP::SOLITARY_ISLAND_CLIFF
        event_trigger {5, 31}, _ca55f9
        event_trigger {6, 31}, _ca55f9
        event_trigger {7, 31}, _ca55f9

        array_label EVENT_TRIGGER, MAP_PROP::SOLITARY_ISLAND_BEACH_RAFT

        array_label EVENT_TRIGGER, MAP_PROP::ANCIENT_CASTLE_CAVE

        array_label EVENT_TRIGGER, MAP_PROP::ANCIENT_CASTLE_SAVE_POINT_CAVE
        event_trigger {22, 51}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::SOLITARY_ISLAND_BEACH

        array_label EVENT_TRIGGER, MAP_PROP::EBOTS_ROCK_TELEPORT_CAVES
        event_trigger {3, 6}, _cb6e58
        event_trigger {15, 4}, _cb6e63
        event_trigger {25, 5}, _cb6e6e
        event_trigger {3, 16}, _cb6e79
        event_trigger {18, 16}, _cb6e84
        event_trigger {26, 17}, _cb6e8f
        event_trigger {4, 27}, _cb6e9a
        event_trigger {14, 28}, _cb6ea5
        event_trigger {28, 27}, _cb6eb0

        array_label EVENT_TRIGGER, MAP_PROP::EBOTS_ROCK_OTHER_CAVES
        event_trigger {23, 19}, _cb70c7
        event_trigger {8, 9}, _cb6ebb
        event_trigger {7, 15}, _cb6ec6
        event_trigger {23, 22}, _cb6ed7
        event_trigger {7, 5}, SavePoint
        event_trigger {23, 7}, _cb71bc
        event_trigger {7, 24}, _cb6e4b

        array_label EVENT_TRIGGER, MAP_PROP::ANCIENT_CASTLE_INT
        event_trigger {34, 14}, _cc1f8b

        array_label EVENT_TRIGGER, MAP_PROP::ANCIENT_CASTLE_EXT
        event_trigger {15, 33}, _cc1a54
        event_trigger {16, 33}, _cc1a60
        event_trigger {17, 33}, _cc1a41

        array_label EVENT_TRIGGER, MAP_PROP::ANCIENT_CASTLE_LIBRARY_BASEMENT

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_PIPE_ROOM
        event_trigger {8, 11}, _cc1803
        event_trigger {8, 9}, _cc1815
        event_trigger {5, 12}, _cc1803
        event_trigger {5, 10}, _cc1815

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_INFERNO
        event_trigger {8, 14}, _cc1398
        event_trigger {43, 23}, _cc13c6
        event_trigger {31, 18}, _cc1872
        event_trigger {37, 17}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_FINAL_SWITCHES
        event_trigger {103, 43}, _cc193f
        event_trigger {109, 40}, _cc193f
        event_trigger {115, 42}, _cc193f

        array_label EVENT_TRIGGER, MAP_PROP::KEFKAS_TOWER_BEHIND_POLTERGEIST
        event_trigger {82, 45}, _cc1326
        event_trigger {82, 47}, SavePoint

        array_label EVENT_TRIGGER, MAP_PROP::COLOSSEUM

        array_label EVENT_TRIGGER, MAP_PROP::MAP_414

        array_label EVENT_TRIGGER, MAP_PROP::COUNT

        EVENT_TRIGGER::END := *
        end_fixed_block

; ------------------------------------------------------------------------------
