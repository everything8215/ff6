.include "map_parallax.inc"
.include "src/text/map_title.inc"
.include "src/field/sub_tilemap.inc"
.include "src/field/map_tileset.inc"
.include "src/field/map_tile_prop.inc"
.include "src/field/overlay_prop.inc"
.include "src/gfx/battle_bg.inc"
.include "src/gfx/map_gfx.inc"
.include "src/gfx/map_gfx_bg3.inc"
.include "src/gfx/map_pal.inc"
.include "src/sound/song_script.inc"

.include "map_prop.inc"
.include "map_prop.mac"

; ------------------------------------------------------------------------------

; ed/8f00
.segment "map_prop"

MapProp:
        fixed_block $3580

; ------------------------------------------------------------------------------

; 0: WORLD_OF_BALANCE
        map_prop WORLD_OF_BALANCE
        end_map_prop

; ------------------------------------------------------------------------------

; 1: WORLD_OF_RUIN
        map_prop WORLD_OF_RUIN
        end_map_prop

; ------------------------------------------------------------------------------

; 2: SERPENT_TRENCH
        map_prop SERPENT_TRENCH
        end_map_prop

; ------------------------------------------------------------------------------

; 2: EMPTY
        map_prop EMPTY
        bg1_tilemap EMPTY_BG1
        bg1_tileset TRAIN_INT_BG1
        tile_prop TRAIN_INT
        overlay TRAIN_INT
        bg2_tileset TRAIN_INT_BG2
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        pal TRAIN_INT
        enable_battles
        battle_bg AIRSHIP_WOB
        size {31, 14}
        unknown_24 15
        end_map_prop

; ------------------------------------------------------------------------------

; 4: SHADOWS_DREAM
        map_prop SHADOWS_DREAM
        bg1_tilemap EMPTY_BG1
        bg1_tileset TRAIN_INT_BG1
        tile_prop TRAIN_INT
        overlay TRAIN_INT
        bg2_tileset TRAIN_INT_BG2
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg3_priority
        pal TRAIN_INT
        bg1_size {16, 16}
        size {31, 14}
        enable_battles
        battle_bg DARILLS_TOMB
        unknown_24 15
        end_map_prop

; ------------------------------------------------------------------------------

; 5: MOG_NARRATION
        map_prop MOG_NARRATION
        bg1_tilemap EMPTY_BG1
        bg1_tileset TRAIN_INT_BG1
        tile_prop TRAIN_INT
        overlay TRAIN_INT
        bg2_tileset TRAIN_INT_BG2
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg3_priority
        pal TRAIN_INT
        bg1_size {16, 16}
        size {31, 14}
        battle_bg TRAIN_INT
        unknown_24 15
        end_map_prop

; ------------------------------------------------------------------------------

; 6: BLACKJACK_EXT
        map_prop BLACKJACK_EXT
        tile_prop AIRSHIP_EXT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_4
        bg_gfx_3 AIRSHIP_5
        bg_gfx_4 AIRSHIP_4
        bg1_tileset AIRSHIP_EXT_BG1
        bg2_tileset AIRSHIP_EXT_BG2
        bg1_tilemap BLACKJACK_EXT_BG1
        bg2_tilemap CLOUDS_PARALLAX_BG2
        overlay AIRSHIP_EXT
        parallax AIRSHIP
        bg1_size {32, 32}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 14
        pal AIRSHIP_EXT_1
        bg_anim 10
        size {31, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 7: BLACKJACK_INT
        map_prop BLACKJACK_INT
        tile_prop AIRSHIP_INT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_1
        bg_gfx_3 AIRSHIP_2
        bg_gfx_4 AIRSHIP_2
        bg1_tileset AIRSHIP_INT
        bg2_tileset AIRSHIP_INT
        bg1_tilemap AIRSHIP_INT_BG1
        bg2_tilemap AIRSHIP_INT_BG2
        overlay AIRSHIP_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal AIRSHIP_INT
        bg_anim 9
        end_map_prop

; ------------------------------------------------------------------------------

; 8: BLACKJACK_PARLOR
        map_prop BLACKJACK_PARLOR
        title WEAPON_SHOP
        tile_prop AIRSHIP_INT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_1
        bg_gfx_3 AIRSHIP_2
        bg_gfx_4 AIRSHIP_2
        bg1_tileset AIRSHIP_INT
        bg2_tileset AIRSHIP_INT
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        overlay AIRSHIP_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal AIRSHIP_INT
        bg_anim 9
        end_map_prop

; ------------------------------------------------------------------------------

; 9: THREE_SCENARIOS
        map_prop THREE_SCENARIOS
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap EMPTY_BG1
        overlay TRAIN_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal TRAIN_INT
        bg_anim 0
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 10: BLACKJACK_EXT_CUTSCENES
        map_prop BLACKJACK_EXT_CUTSCENES
        tile_prop AIRSHIP_EXT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_4
        bg_gfx_3 AIRSHIP_5
        bg_gfx_4 AIRSHIP_4
        bg1_tileset AIRSHIP_EXT_BG1
        bg2_tileset AIRSHIP_EXT_BG2
        bg1_tilemap BLACKJACK_EXT_BG1
        bg2_tilemap CLOUDS_PARALLAX_BG2
        overlay AIRSHIP_EXT
        parallax AIRSHIP
        bg1_size {32, 32}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 14
        pal AIRSHIP_EXT_1
        bg_anim 10
        size {31, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 11: FALCON_EXT
        map_prop FALCON_EXT
        tile_prop AIRSHIP_EXT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_4
        bg_gfx_3 AIRSHIP_5
        bg_gfx_4 AIRSHIP_4
        bg1_tileset AIRSHIP_EXT_BG1
        bg2_tileset AIRSHIP_EXT_BG2
        bg1_tilemap FALCON_EXT_BG1
        bg2_tilemap CLOUDS_PARALLAX_BG2
        overlay AIRSHIP_EXT
        bg2_offset {0, -2}
        parallax AIRSHIP
        bg1_size {64, 32}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 6
        pal AIRSHIP_EXT_2
        bg_anim 10
        song SEARCHING_FOR_FRIENDS
        size {31, 16}
        end_map_prop

; ------------------------------------------------------------------------------

; 12: FALCON_INT
        map_prop FALCON_INT
        tile_prop AIRSHIP_INT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_1
        bg_gfx_3 AIRSHIP_2
        bg_gfx_4 AIRSHIP_4
        bg1_tileset AIRSHIP_INT
        bg2_tileset AIRSHIP_INT
        bg1_tilemap AIRSHIP_INT_BG1
        bg2_tilemap AIRSHIP_INT_BG2
        overlay AIRSHIP_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal AIRSHIP_INT
        bg_anim 9
        song SETZER
        end_map_prop

; ------------------------------------------------------------------------------

; 13: BLACKJACK_EXT_CRASHING
        map_prop BLACKJACK_EXT_CRASHING
        tile_prop AIRSHIP_EXT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_4
        bg_gfx_3 AIRSHIP_5
        bg_gfx_4 AIRSHIP_4
        bg3_gfx CLOUDS
        bg1_tileset AIRSHIP_EXT_BG1
        bg2_tileset AIRSHIP_EXT_BG1
        bg1_tilemap BLACKJACK_EXT_BG1
        overlay AIRSHIP_EXT
        parallax AIRSHIP_CRASHING
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal AIRSHIP_EXT_1
        bg_anim 10
        size {31, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 14: CHOC_STABLE_EXT_WOB
        map_prop CHOC_STABLE_EXT_WOB
        title CHOCOBO_STABLE
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap CHOCOBO_STABLE_EXT_BG1
        bg2_tilemap CHOCOBO_STABLE_EXT_BG2
        overlay VILLAGE_EXT_2
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_2
        bg_anim 7
        song KIDS_RUN_THROUGH_THE_CITY
        size {15, 14}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 15: CHOC_STABLE_INT
        map_prop CHOC_STABLE_INT
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 16: CHOC_STABLE_EXT_WOR
        map_prop CHOC_STABLE_EXT_WOR
        title CHOCOBO_STABLE
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap CHOCOBO_STABLE_EXT_BG1
        bg2_tilemap CHOCOBO_STABLE_EXT_BG2
        overlay VILLAGE_EXT_2
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 7
        song KIDS_RUN_THROUGH_THE_CITY
        size {15, 14}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 17: FALCON_EXT_CUTSCENES
        map_prop FALCON_EXT_CUTSCENES
        tile_prop AIRSHIP_EXT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_4
        bg_gfx_3 AIRSHIP_5
        bg_gfx_4 AIRSHIP_4
        bg1_tileset AIRSHIP_EXT_BG1
        bg2_tileset AIRSHIP_EXT_BG2
        bg1_tilemap FALCON_EXT_BG1
        bg2_tilemap CLOUDS_PARALLAX_BG2
        overlay AIRSHIP_EXT
        bg2_offset {0, -2}
        parallax AIRSHIP
        bg1_size {64, 32}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 6
        pal AIRSHIP_EXT_2
        bg_anim 10
        size {31, 16}
        end_map_prop

; ------------------------------------------------------------------------------

; 18: NARSHE_MOUNTAIN_INTRO
        map_prop NARSHE_MOUNTAIN_INTRO
        tile_prop SNOWFIELDS
        bg_gfx_1 NARSHE_EXT_4
        bg_gfx_2 CASTLE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg1_tileset SNOWFIELDS
        bg2_tileset NARSHE_CLIFFS_PARALLAX
        bg1_tilemap NARSHE_MOUNTAINTOP_BG1
        bg2_tilemap NARSHE_PARALLAX_BG2
        bg2_offset {7, 7}
        parallax FOG_PARALLAX
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal SNOWFIELDS
        bg_anim 0
        song NARSHE
        size {0, 23}
        end_map_prop

; ------------------------------------------------------------------------------

; 19: NARSHE_SOUTH_EXT_INTRO
        map_prop NARSHE_SOUTH_EXT_INTRO
        title NARSHE
        battle_bg NARSHE_EXT
        bg3_priority
        tile_prop NARSHE_INTRO
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 NARSHE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx NARSHE_STEAM
        bg1_tileset NARSHE_INTRO_BG1
        bg2_tileset NARSHE_EXT_BG2
        bg1_tilemap NARSHE_SOUTH_EXT_BG1
        bg2_tilemap NARSHE_SOUTH_EXT_BG2
        bg3_tilemap NARSHE_SOUTH_EXT_BG3
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal NARSHE_EXT
        pal_anim 8
        bg_anim 3
        bg3_anim 6
        song WIND
        size {61, 62}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 20: NARSHE_SOUTH_EXT_WOB
        map_prop NARSHE_SOUTH_EXT_WOB
        title NARSHE
        battle_bg NARSHE_EXT
        bg3_priority
        tile_prop NARSHE_EXT
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 NARSHE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx NARSHE_STEAM
        bg1_tileset NARSHE_EXT_BG1
        bg2_tileset NARSHE_EXT_BG2
        bg1_tilemap NARSHE_SOUTH_EXT_BG1
        bg2_tilemap NARSHE_SOUTH_EXT_BG2
        bg3_tilemap NARSHE_SOUTH_EXT_BG3
        overlay NARSHE_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal NARSHE_EXT
        pal_anim 8
        bg_anim 3
        bg3_anim 6
        song NARSHE
        size {61, 62}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 21: NARSHE_NORTH_EXT_WOB
        map_prop NARSHE_NORTH_EXT_WOB
        battle_bg NARSHE_EXT
        bg3_priority
        tile_prop NARSHE_EXT
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 NARSHE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx NARSHE_STEAM
        bg1_tileset NARSHE_EXT_BG1
        bg2_tileset NARSHE_EXT_BG2
        bg1_tilemap NARSHE_NORTH_EXT_BG1
        bg2_tilemap NARSHE_NORTH_EXT_BG2
        bg3_tilemap NARSHE_NORTH_EXT_BG3
        overlay NARSHE_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal NARSHE_EXT
        pal_anim 8
        bg_anim 3
        bg3_anim 6
        song NARSHE
        size {44, 52}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 22: NARSHE_HILLS_MAZE_WOB
        map_prop NARSHE_HILLS_MAZE_WOB
        battle_bg SNOWFIELDS
        bg3_priority
        tile_prop SNOWFIELDS
        bg_gfx_1 NARSHE_EXT_4
        bg_gfx_2 CASTLE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg1_tileset SNOWFIELDS
        bg2_tileset SNOWFIELDS
        bg1_tilemap NARSHE_HILLS_MAZE_BG1
        bg2_tilemap NARSHE_HILLS_MAZE_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal SNOWFIELDS
        bg_anim 0
        song NARSHE
        size {41, 41}
        end_map_prop

; ------------------------------------------------------------------------------

; 23: NARSHE_CLIFFS_WOB
        map_prop NARSHE_CLIFFS_WOB
        battle_bg SNOWFIELDS
        bg3_priority
        tile_prop SNOWFIELDS
        bg_gfx_1 NARSHE_EXT_4
        bg_gfx_2 CASTLE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset SNOWFIELDS
        bg2_tileset NARSHE_CLIFFS_PARALLAX
        bg1_tilemap NARSHE_CLIFFS_BG1
        bg2_tilemap NARSHE_PARALLAX_BG2
        bg3_tilemap NARSHE_CLIFFS_BG3
        overlay SNOWFIELDS
        bg2_offset {11, 6}
        parallax PARALLAX
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal SNOWFIELDS
        bg_anim 0
        song NARSHE
        size {31, 32}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 24: NARSHE_WEAPON_SHOP
        map_prop NARSHE_WEAPON_SHOP
        title WEAPON_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 25: NARSHE_ARMOR_SHOP
        map_prop NARSHE_ARMOR_SHOP
        title ARMOR_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 26: NARSHE_ITEM_SHOP
        map_prop NARSHE_ITEM_SHOP
        title ITEM_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 27: NARSHE_RELIC_SHOP
        map_prop NARSHE_RELIC_SHOP
        title RELICS
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 28: NARSHE_INN
        map_prop NARSHE_INN
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 29: NARSHE_CAFE
        map_prop NARSHE_CAFE
        title CAFE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 30: NARSHE_OTHER_ROOMS
        map_prop NARSHE_OTHER_ROOMS
        title ELDERS_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 31: NARSHE_CHOCOBO_STABLE
        map_prop NARSHE_CHOCOBO_STABLE
        title CHOCOBO_STABLE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        song NARSHE
        end_map_prop

; ------------------------------------------------------------------------------

; 32: NARSHE_SOUTH_EXT_WOR
        map_prop NARSHE_SOUTH_EXT_WOR
        title NARSHE
        flags ENABLE_WARP
        battle_bg NARSHE_EXT
        bg3_priority
        tile_prop NARSHE_EXT
        enable_battles
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 NARSHE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx CLOUDS
        bg1_tileset NARSHE_EXT_BG1
        bg2_tileset NARSHE_EXT_BG2
        bg1_tilemap NARSHE_SOUTH_EXT_BG1
        bg2_tilemap NARSHE_SOUTH_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay NARSHE_EXT
        parallax FOG
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {32, 32}
        unknown_24 7
        pal NARSHE_EXT
        bg_anim 3
        song DARK_WORLD
        size {61, 62}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 33: NARSHE_NORTH_EXT_WOR
        map_prop NARSHE_NORTH_EXT_WOR
        flags ENABLE_WARP
        battle_bg NARSHE_EXT
        bg3_priority
        tile_prop NARSHE_EXT
        enable_battles
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 NARSHE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx CLOUDS
        bg1_tileset NARSHE_EXT_BG1
        bg2_tileset NARSHE_EXT_BG2
        bg1_tilemap NARSHE_NORTH_EXT_BG1
        bg2_tilemap NARSHE_NORTH_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay NARSHE_EXT
        parallax FOG
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {32, 32}
        unknown_24 7
        pal NARSHE_EXT
        bg_anim 3
        song DARK_WORLD
        size {44, 52}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 34: NARSHE_HILLS_MAZE_WOR
        map_prop NARSHE_HILLS_MAZE_WOR
        flags ENABLE_WARP
        battle_bg SNOWFIELDS
        bg3_priority
        tile_prop SNOWFIELDS
        enable_battles
        bg_gfx_1 NARSHE_EXT_4
        bg_gfx_2 CASTLE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg1_tileset SNOWFIELDS
        bg2_tileset SNOWFIELDS
        bg1_tilemap NARSHE_HILLS_MAZE_BG1
        bg2_tilemap NARSHE_HILLS_MAZE_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal SNOWFIELDS
        bg_anim 0
        song DARK_WORLD
        size {41, 41}
        end_map_prop

; ------------------------------------------------------------------------------

; 35: NARSHE_CLIFFS_WOR
        map_prop NARSHE_CLIFFS_WOR
        flags ENABLE_WARP
        battle_bg SNOWFIELDS
        bg3_priority
        tile_prop SNOWFIELDS
        enable_battles
        bg_gfx_1 NARSHE_EXT_4
        bg_gfx_2 CASTLE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset SNOWFIELDS
        bg2_tileset NARSHE_CLIFFS_PARALLAX
        bg1_tilemap NARSHE_CLIFFS_BG1
        bg2_tilemap NARSHE_PARALLAX_BG2
        bg3_tilemap NARSHE_CLIFFS_BG3
        overlay SNOWFIELDS
        bg2_offset {11, 6}
        parallax PARALLAX
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal SNOWFIELDS
        bg_anim 0
        song DARK_WORLD
        size {31, 32}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 36: NARSHE_NORTH_CAVES_WOR
        map_prop NARSHE_NORTH_CAVES_WOR
        flags ENABLE_WARP
        battle_bg NARSHE_CAVES_1
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_NORTH_CAVES_BG1
        bg2_tilemap NARSHE_NORTH_CAVES_BG2
        bg3_tilemap NARSHE_NORTH_CAVES_BG3
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song DARK_WORLD
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 37: NARSHE_3_PARTY_CAVE_WOR
        map_prop NARSHE_3_PARTY_CAVE_WOR
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_1
        bg_anim 0
        song DARK_WORLD
        end_map_prop

; ------------------------------------------------------------------------------

; 38: NARSHE_SOUTH_CAVES_WOR
        map_prop NARSHE_SOUTH_CAVES_WOR
        title MOOGLES_CAVE
        flags ENABLE_WARP
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        bg3_tilemap NARSHE_SOUTH_CAVES_BG3
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song DARK_WORLD
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 39: NARSHE_NORTH_EXT_INTRO
        map_prop NARSHE_NORTH_EXT_INTRO
        battle_bg NARSHE_EXT
        bg3_priority
        tile_prop NARSHE_INTRO
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 NARSHE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx NARSHE_STEAM
        bg1_tileset NARSHE_INTRO_BG1
        bg2_tileset NARSHE_EXT_BG2
        bg1_tilemap NARSHE_NORTH_EXT_BG1
        bg2_tilemap NARSHE_NORTH_EXT_BG2
        bg3_tilemap NARSHE_NORTH_EXT_BG3
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal NARSHE_EXT
        pal_anim 8
        bg_anim 3
        bg3_anim 6
        song WIND
        size {63, 53}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 40: NARSHE_CAVES_UNUSED
        map_prop NARSHE_CAVES_UNUSED
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_NORTH_CAVES_BG1
        bg2_tilemap NARSHE_NORTH_CAVES_BG2
        bg3_tilemap NARSHE_NORTH_CAVES_BG3
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song NARSHE
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 41: NARSHE_WHELK_CAVE_INTRO
        map_prop NARSHE_WHELK_CAVE_INTRO
        battle_bg NARSHE_CAVES_1
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_NORTH_CAVES_BG1
        bg2_tilemap NARSHE_NORTH_CAVES_BG2
        bg3_tilemap NARSHE_NORTH_CAVES_BG3
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song NARSHE
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 42: NARSHE_TRITOCHS_CAVE_INTRO
        map_prop NARSHE_TRITOCHS_CAVE_INTRO
        battle_bg NARSHE_CAVES_1
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_NORTH_CAVES_BG1
        bg2_tilemap NARSHE_NORTH_CAVES_BG2
        bg3_tilemap NARSHE_NORTH_CAVES_BG3
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        song NARSHE
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 43: NARSHE_TRITOCHS_CAVE_WOB
        map_prop NARSHE_TRITOCHS_CAVE_WOB
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_NORTH_CAVES_BG1
        bg2_tilemap NARSHE_NORTH_CAVES_BG2
        bg3_tilemap NARSHE_NORTH_CAVES_BG3
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song NARSHE
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 44: NARSHE_MOOGLE_CAVE_WOR
        map_prop NARSHE_MOOGLE_CAVE_WOR
        flags ENABLE_WARP
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_1
        bg_anim 0
        song DARK_WORLD
        end_map_prop

; ------------------------------------------------------------------------------

; 45: MAP_45
        map_prop MAP_45
        song NARSHE
        end_map_prop

; ------------------------------------------------------------------------------

; 46: MAP_46
        map_prop MAP_46
        song NARSHE
        end_map_prop

; ------------------------------------------------------------------------------

; 47: SOUTH_FIGARO_EXT_SNEAKING_OUT
        map_prop SOUTH_FIGARO_EXT_SNEAKING_OUT
        title SOUTH_FIGARO
        flags WAVY_BG3
        bg3_priority
        tile_prop TOWN_EXT
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_4
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx TOWN_WATER
        bg1_tileset TOWN_EXT_BG1
        bg2_tileset TOWN_EXT_BG2
        bg1_tilemap SOUTH_FIGARO_EXT_BG1
        bg2_tilemap SOUTH_FIGARO_EXT_BG2
        bg3_tilemap SOUTH_FIGARO_EXT_BG3
        overlay TOWN_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal TOWN_EXT_1
        bg_anim 4
        song NARSHE
        size {55, 55}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 48: NARSHE_CAVE_TO_CHECKPOINT_WOB
        map_prop NARSHE_CAVE_TO_CHECKPOINT_WOB
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        bg3_tilemap NARSHE_SOUTH_CAVES_BG3
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song NARSHE
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 49: NARSHE_CHECKPOINT_CAVE_WOB
        map_prop NARSHE_CHECKPOINT_CAVE_WOB
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        song NARSHE
        end_map_prop

; ------------------------------------------------------------------------------

; 50: NARSHE_SOUTH_CAVES_WOB
        map_prop NARSHE_SOUTH_CAVES_WOB
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        bg3_tilemap NARSHE_SOUTH_CAVES_BG3
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song NARSHE
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 51: NARSHE_3_PARTY_CAVE_WOB
        map_prop NARSHE_3_PARTY_CAVE_WOB
        title MOOGLES_CAVE
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_1
        bg_anim 0
        song NARSHE
        end_map_prop

; ------------------------------------------------------------------------------

; 52: NARSHE_MOOGLE_CAVE_WOB
        map_prop NARSHE_MOOGLE_CAVE_WOB
        flags ENABLE_WARP
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_1
        bg_anim 0
        song MOG
        end_map_prop

; ------------------------------------------------------------------------------

; 53: CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL
        map_prop CAVE_TO_SOUTH_FIGARO_SIEGFRIEDS_TUNNEL
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap SERPENT_TRENCH_CAVES_BG1
        bg2_tilemap SERPENT_TRENCH_CAVES_BG2
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 54: FIGARO_CASTLE_SUBMERGING
        map_prop FIGARO_CASTLE_SUBMERGING
        bg3_priority
        tile_prop FIGARO_CASTLE
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_2
        bg_gfx_3 CASTLE_EXT_3
        bg_gfx_4 OPERA_1
        bg3_gfx FIRE_WATER
        bg1_tileset FIGARO_CASTLE
        bg2_tileset FIGARO_CASTLE
        bg1_tilemap FIGARO_SUBMERGING_BG1
        bg2_tilemap FIGARO_SUBMERGING_BG2
        overlay FIGARO_CASTLE_EXT
        bg1_size {64, 32}
        bg2_size {64, 32}
        bg3_size {64, 64}
        unknown_24 7
        pal FIGARO
        bg_anim 6
        bg3_anim 2
        song NARSHE
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 55: FIGARO_CASTLE_EXT
        map_prop FIGARO_CASTLE_EXT
        title FIGARO_CASTLE
        bg3_priority
        tile_prop FIGARO_CASTLE
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_2
        bg_gfx_3 CASTLE_EXT_3
        bg_gfx_4 OPERA_1
        bg3_gfx FIRE_WATER
        bg1_tileset FIGARO_CASTLE
        bg2_tileset FIGARO_CASTLE
        bg1_tilemap FIGARO_CASTLE_EXT_BG1
        bg2_tilemap FIGARO_CASTLE_EXT_BG2
        overlay FIGARO_CASTLE_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal FIGARO
        bg_anim 6
        bg3_anim 2
        song FIGARO
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 56: FIGARO_CASTLE_DESERT
        map_prop FIGARO_CASTLE_DESERT
        tile_prop FIGARO_CASTLE
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_2
        bg_gfx_3 CASTLE_EXT_3
        bg_gfx_4 OPERA_1
        bg1_tileset FIGARO_CASTLE
        bg2_tileset FIGARO_CASTLE
        bg1_tilemap FIGARO_EMPTY_DESERT_BG1
        bg1_size {32, 32}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 7
        pal FIGARO
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 57: FIGARO_CASTLE_WEST_TOWER
        map_prop FIGARO_CASTLE_WEST_TOWER
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap FIGARO_CASTLE_INT_BG1
        bg2_tilemap FIGARO_CASTLE_INT_BG2
        overlay CASTLE_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 11
        song FIGARO
        end_map_prop

; ------------------------------------------------------------------------------

; 58: FIGARO_CASTLE_THRONE_ROOM
        map_prop FIGARO_CASTLE_THRONE_ROOM
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap FIGARO_CASTLE_INT_BG1
        bg2_tilemap FIGARO_CASTLE_INT_BG2
        overlay CASTLE_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 11
        song FIGARO
        end_map_prop

; ------------------------------------------------------------------------------

; 59: FIGARO_CASTLE_OTHER_ROOMS
        map_prop FIGARO_CASTLE_OTHER_ROOMS
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap FIGARO_CASTLE_INT_BG1
        bg2_tilemap FIGARO_CASTLE_INT_BG2
        overlay CASTLE_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 11
        song FIGARO
        end_map_prop

; ------------------------------------------------------------------------------

; 60: FIGARO_CASTLE_LIBRARY
        map_prop FIGARO_CASTLE_LIBRARY
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap FIGARO_CASTLE_INT_BG1
        bg2_tilemap FIGARO_CASTLE_INT_BG2
        overlay CASTLE_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 11
        song FIGARO
        end_map_prop

; ------------------------------------------------------------------------------

; 61: FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON
        map_prop FIGARO_CASTLE_SWITCH_ROOM_AND_PRISON
        title BASEMENT_1
        tile_prop CASTLE_BASEMENT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_BASEMENT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 11
        song FIGARO
        end_map_prop

; ------------------------------------------------------------------------------

; 62: FIGARO_CASTLE_UPPER_BASEMENT
        map_prop FIGARO_CASTLE_UPPER_BASEMENT
        title BASEMENT_2
        battle_bg CASTLE_INT
        bg3_priority
        tile_prop CASTLE_BASEMENT
        enable_battles
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_BASEMENT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        song RETURNERS
        end_map_prop

; ------------------------------------------------------------------------------

; 63: FIGARO_CASTLE_LOWER_BASEMENT
        map_prop FIGARO_CASTLE_LOWER_BASEMENT
        title BASEMENT_3
        battle_bg CASTLE_INT
        bg3_priority
        tile_prop CASTLE_BASEMENT
        enable_battles
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_BASEMENT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        song RETURNERS
        end_map_prop

; ------------------------------------------------------------------------------

; 64: FIGARO_CASTLE_ENGINE_ROOM
        map_prop FIGARO_CASTLE_ENGINE_ROOM
        title ENGINE_ROOM
        battle_bg CASTLE_INT
        bg3_priority
        tile_prop CASTLE_BASEMENT
        enable_battles
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_BASEMENT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        song RETURNERS
        end_map_prop

; ------------------------------------------------------------------------------

; 65: FIGARO_CASTLE_TREASURY
        map_prop FIGARO_CASTLE_TREASURY
        tile_prop CASTLE_BASEMENT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_BASEMENT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        song RETURNERS
        end_map_prop

; ------------------------------------------------------------------------------

; 66: FIGARO_CASTLE_BASEMENT_TREASURE_ROOM
        map_prop FIGARO_CASTLE_BASEMENT_TREASURE_ROOM
        title BASEMENT_1
        tile_prop CASTLE_BASEMENT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        song RETURNERS
        end_map_prop

; ------------------------------------------------------------------------------

; 67: FIGARO_CASTLE_NIGHT
        map_prop FIGARO_CASTLE_NIGHT
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 WATERFALL_PARALLAX_2
        bg1_tileset FIGARO_CASTLE
        bg2_tileset WATERFALL_SKY_PARALLAX
        bg1_tilemap FIGARO_SUBMERGING_BG1
        bg2_tilemap SKY_PARALLAX_BG2
        bg2_offset {0, -21}
        parallax FOG_PARALLAX
        bg1_size {64, 32}
        bg2_size {16, 32}
        bg3_size {16, 16}
        unknown_24 11
        pal FIGARO
        bg_anim 6
        end_map_prop

; ------------------------------------------------------------------------------

; 68: CAVE_TO_SOUTH_FIGARO_WOR
        map_prop CAVE_TO_SOUTH_FIGARO_WOR
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap CAVE_TO_SOUTH_FIGARO_BG1
        bg2_tilemap CAVE_TO_SOUTH_FIGARO_BG2
        bg3_tilemap CAVE_TO_SOUTH_FIGARO_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 69: CAVE_TO_SOUTH_FIGARO_WOB_2
        map_prop CAVE_TO_SOUTH_FIGARO_WOB_2
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap CAVE_TO_SOUTH_FIGARO_BG1
        bg2_tilemap CAVE_TO_SOUTH_FIGARO_BG2
        bg3_tilemap CAVE_TO_SOUTH_FIGARO_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 70: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2
        map_prop CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_2
        flags {ENABLE_WARP, WAVY_BG3}
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap CAVE_TO_SOUTH_FIGARO_BG1
        bg2_tilemap CAVE_TO_SOUTH_FIGARO_BG2
        bg3_tilemap CAVE_TO_SOUTH_FIGARO_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        song PHANTOM_FOREST
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 71: CAVE_TO_SOUTH_FIGARO_OUTSIDE
        map_prop CAVE_TO_SOUTH_FIGARO_OUTSIDE
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 0
        song TERRA
        size {23, 56}
        end_map_prop

; ------------------------------------------------------------------------------

; 72: CAVE_TO_SOUTH_FIGARO_WOB_1
        map_prop CAVE_TO_SOUTH_FIGARO_WOB_1
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap CAVE_TO_SOUTH_FIGARO_BG1
        bg2_tilemap CAVE_TO_SOUTH_FIGARO_BG2
        bg3_tilemap CAVE_TO_SOUTH_FIGARO_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 73: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1
        map_prop CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOB_1
        flags WAVY_BG3
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap CAVE_TO_SOUTH_FIGARO_BG1
        bg2_tilemap CAVE_TO_SOUTH_FIGARO_BG2
        bg3_tilemap CAVE_TO_SOUTH_FIGARO_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        song PHANTOM_FOREST
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 74: SOUTH_FIGARO_EXT_WOR
        map_prop SOUTH_FIGARO_EXT_WOR
        title SOUTH_FIGARO
        flags WAVY_BG3
        bg3_priority
        tile_prop TOWN_EXT
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_4
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx TOWN_WATER
        bg1_tileset TOWN_EXT_BG1
        bg2_tileset TOWN_EXT_BG2
        bg1_tilemap SOUTH_FIGARO_EXT_BG1
        bg2_tilemap SOUTH_FIGARO_EXT_BG2
        bg3_tilemap SOUTH_FIGARO_EXT_BG3
        overlay TOWN_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal TOWN_EXT_2
        bg_anim 4
        song KIDS_RUN_THROUGH_THE_CITY
        size {55, 55}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 75: SOUTH_FIGARO_EXT_WOB
        map_prop SOUTH_FIGARO_EXT_WOB
        title SOUTH_FIGARO
        flags WAVY_BG3
        bg3_priority
        tile_prop TOWN_EXT
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_4
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx TOWN_WATER
        bg1_tileset TOWN_EXT_BG1
        bg2_tileset TOWN_EXT_BG2
        bg1_tilemap SOUTH_FIGARO_EXT_BG1
        bg2_tilemap SOUTH_FIGARO_EXT_BG2
        bg3_tilemap SOUTH_FIGARO_EXT_BG3
        overlay TOWN_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal TOWN_EXT_1
        bg_anim 4
        song KIDS_RUN_THROUGH_THE_CITY
        size {55, 55}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 76: SOUTH_FIGARO_INN_RELIC_SHOP
        map_prop SOUTH_FIGARO_INN_RELIC_SHOP
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 77: SOUTH_FIGARO_ARSENAL
        map_prop SOUTH_FIGARO_ARSENAL
        title ARSENAL
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 78: SOUTH_FIGARO_CAFE
        map_prop SOUTH_FIGARO_CAFE
        title CAFE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 79: SOUTH_FIGARO_UNUSED
        map_prop SOUTH_FIGARO_UNUSED
        title RELICS
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 80: SOUTH_FIGARO_CHOCOBO_STABLE
        map_prop SOUTH_FIGARO_CHOCOBO_STABLE
        title CHOCOBO_STABLE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 81: SOUTH_FIGARO_RICH_MANS_HOUSE
        map_prop SOUTH_FIGARO_RICH_MANS_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NIKEAH_INT_BG1
        bg2_tilemap NIKEAH_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 82: SOUTH_FIGARO_INT_UNUSED
        map_prop SOUTH_FIGARO_INT_UNUSED
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NIKEAH_INT_BG1
        bg2_tilemap NIKEAH_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 83: SOUTH_FIGARO_BASEMENT
        map_prop SOUTH_FIGARO_BASEMENT
        title BASEMENT_1
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_BASEMENT_BG1
        bg2_tilemap SOUTH_FIGARO_BASEMENT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 84: SOUTH_FIGARO_CLOCK_ROOM
        map_prop SOUTH_FIGARO_CLOCK_ROOM
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_BASEMENT_BG1
        bg2_tilemap SOUTH_FIGARO_BASEMENT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 85: SOUTH_FIGARO_ITEM_SHOP
        map_prop SOUTH_FIGARO_ITEM_SHOP
        title ITEM_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 86: SOUTH_FIGARO_OTHER_ROOMS
        map_prop SOUTH_FIGARO_OTHER_ROOMS
        title DUNCANS_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 87: SOUTH_FIGARO_ESCAPE_TUNNEL
        map_prop SOUTH_FIGARO_ESCAPE_TUNNEL
        title BASEMENT_1
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_BASEMENT_BG1
        bg2_tilemap SOUTH_FIGARO_BASEMENT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 88: SOUTH_FIGARO_BASEMENT_SAVE_POINT
        map_prop SOUTH_FIGARO_BASEMENT_SAVE_POINT
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NIKEAH_INT_BG1
        bg2_tilemap NIKEAH_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 0
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 89: SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS
        map_prop SOUTH_FIGARO_BASEMENT_TREASURE_ROOMS
        title BASEMENT_2
        tile_prop CASTLE_BASEMENT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_BASEMENT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 90: CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR
        map_prop CAVE_TO_SOUTH_FIGARO_TURTLE_ROOM_WOR
        flags {ENABLE_WARP, WAVY_BG3}
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap CAVE_TO_SOUTH_FIGARO_BG1
        bg2_tilemap CAVE_TO_SOUTH_FIGARO_BG2
        bg3_tilemap CAVE_TO_SOUTH_FIGARO_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        song PHANTOM_FOREST
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 91: SOUTH_FIGARO_DOCKS
        map_prop SOUTH_FIGARO_DOCKS
        flags WAVY_BG3
        bg3_priority
        tile_prop DOCKS
        bg_gfx_1 DOCKS_1
        bg_gfx_2 DOCKS_2
        bg_gfx_3 TOWN_EXT_5
        bg_gfx_4 DOCKS_3
        bg3_gfx TOWN_WATER
        bg1_tileset DOCKS_BG1
        bg2_tileset DOCKS_BG2
        bg1_tilemap SOUTH_FIGARO_DOCKS_BG1
        bg2_tilemap SOUTH_FIGARO_DOCKS_BG2
        bg3_tilemap SOUTH_FIGARO_DOCKS_BG3
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal DOCKS
        bg_anim 8
        song KIDS_RUN_THROUGH_THE_CITY
        size {15, 15}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 92: CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE
        map_prop CAVE_TO_SOUTH_FIGARO_BEHIND_TURTLE
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_1
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 93: SABINS_HOUSE_EXT
        map_prop SABINS_HOUSE_EXT
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap SABINS_HOUSE_EXT_BG1
        bg2_tilemap SABINS_HOUSE_EXT_BG2
        overlay VILLAGE_EXT_1
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 7
        song KIDS_RUN_THROUGH_THE_CITY
        size {15, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 94: SABINS_HOUSE_INT
        map_prop SABINS_HOUSE_INT
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 95: MT_KOLTS_ENTRANCE
        map_prop MT_KOLTS_ENTRANCE
        title MT_KOLTS
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg1_size {64, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        size {27, 37}
        end_map_prop

; ------------------------------------------------------------------------------

; 96: MT_KOLTS_LOWER_EXT
        map_prop MT_KOLTS_LOWER_EXT
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg2_offset {-10, 11}
        parallax FOG_PARALLAX
        bg1_size {64, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 97: MT_KOLTS_UPPER_EXT
        map_prop MT_KOLTS_UPPER_EXT
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay MOUNTAINS_EXT_1
        bg2_offset {5, 7}
        parallax FOG_PARALLAX
        bg1_size {64, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 98: MT_KOLTS_VARGAS_AREA
        map_prop MT_KOLTS_VARGAS_AREA
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_EXT_BG2
        bg1_tilemap MT_KOLTS_VARGAS_AREA_BG1
        bg2_tilemap MT_KOLTS_VARGAS_AREA_BG2
        overlay MOUNTAINS_EXT_2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 99: MT_KOLTS_UNUSED
        map_prop MT_KOLTS_UNUSED
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay MOUNTAINS_EXT_1
        bg1_size {64, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        size {24, 56}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 100: MT_KOLTS_INT
        map_prop MT_KOLTS_INT
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        enable_battles
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap MT_KOLTS_INT_BG1
        bg2_tilemap MT_KOLTS_INT_BG2
        bg3_tilemap MT_KOLTS_INT_BG3
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_INT
        bg_anim 0
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 101: MT_KOLTS_EXIT
        map_prop MT_KOLTS_EXIT
        title MT_KOLTS
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        window_mask EBOTS_ROCK_FLASHLIGHT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg2_offset {0, 26}
        parallax FOG_PARALLAX
        bg1_size {64, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        size {22, 57}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 102: MT_KOLTS_BACK_SIDE_EXT
        map_prop MT_KOLTS_BACK_SIDE_EXT
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg2_offset {9, 2}
        parallax FOG_PARALLAX
        bg1_size {64, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 103: MT_KOLTS_SAVE_POINT
        map_prop MT_KOLTS_SAVE_POINT
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap NARSHE_NORTH_EXT_BG1
        bg2_tilemap NARSHE_NORTH_EXT_BG2
        bg3_tilemap NARSHE_NORTH_EXT_BG3
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_INT
        bg_anim 0
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 104: NARSHE_BEGINNERS_HOUSE_MAIN
        map_prop NARSHE_BEGINNERS_HOUSE_MAIN
        title CLASSROOM
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap DARILLS_TOMB_BG1
        bg2_tilemap DARILLS_TOMB_BG2
        bg3_tilemap DARILLS_TOMB_BG3
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal NARSHE_INT
        bg_anim 11
        song PRELUDE
        end_map_prop

; ------------------------------------------------------------------------------

; 105: NARSHE_BEGINNERS_HOUSE_LEFT
        map_prop NARSHE_BEGINNERS_HOUSE_LEFT
        title ADV_BATTLE_TACTICS
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal NARSHE_INT
        bg_anim 11
        song PRELUDE
        end_map_prop

; ------------------------------------------------------------------------------

; 106: NARSHE_BEGINNERS_HOUSE_MIDDLE
        map_prop NARSHE_BEGINNERS_HOUSE_MIDDLE
        title BATTLE_TACTICS
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal NARSHE_INT
        bg_anim 11
        song PRELUDE
        end_map_prop

; ------------------------------------------------------------------------------

; 107: NARSHE_BEGINNERS_HOUSE_RIGHT
        map_prop NARSHE_BEGINNERS_HOUSE_RIGHT
        title ENVIRONMENTAL_SCIENCE
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal NARSHE_INT
        bg_anim 11
        song PRELUDE
        end_map_prop

; ------------------------------------------------------------------------------

; 108: RETURNERS_HIDEOUT_ENTRANCE
        map_prop RETURNERS_HIDEOUT_ENTRANCE
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 0
        size {22, 57}
        end_map_prop

; ------------------------------------------------------------------------------

; 109: RETURNERS_HIDEOUT_MAIN_ROOM
        map_prop RETURNERS_HIDEOUT_MAIN_ROOM
        title RETURNERS_HIDEOUT
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 CAVES
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 CASTLE_INT_4
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_FURNITURE
        bg2_tileset CAVES_FURNITURE
        bg1_tilemap RETURNERS_HIDEOUT_BG1
        bg2_tilemap RETURNERS_HIDEOUT_BG2
        bg3_tilemap RETURNERS_HIDEOUT_BG3
        overlay CAVES_FURNITURE
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_2
        bg_anim 19
        bg3_anim 4
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 110: RETURNERS_HIDEOUT_OTHER_ROOMS
        map_prop RETURNERS_HIDEOUT_OTHER_ROOMS
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 CAVES
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 CASTLE_INT_4
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_FURNITURE
        bg2_tileset CAVES_FURNITURE
        bg1_tilemap RETURNERS_HIDEOUT_BG1
        bg2_tilemap RETURNERS_HIDEOUT_BG2
        bg3_tilemap RETURNERS_HIDEOUT_BG3
        overlay CAVES_FURNITURE
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_2
        bg_anim 19
        bg3_anim 4
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 111: RETURNERS_HIDEOUT_INN
        map_prop RETURNERS_HIDEOUT_INN
        title INN
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 CAVES
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 CASTLE_INT_4
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_FURNITURE
        bg2_tileset CAVES_FURNITURE
        bg1_tilemap NARSHE_SOUTH_CAVES_BG1
        bg2_tilemap NARSHE_SOUTH_CAVES_BG2
        overlay CAVES_FURNITURE
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_2
        bg_anim 19
        bg3_anim 4
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 112: RETURNERS_HIDEOUT_TUNNEL_TO_RIVER
        map_prop RETURNERS_HIDEOUT_TUNNEL_TO_RIVER
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 CAVES
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 CASTLE_INT_4
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_FURNITURE
        bg2_tileset CAVES_FURNITURE
        bg1_tilemap RETURNERS_HIDEOUT_BG1
        bg2_tilemap RETURNERS_HIDEOUT_BG2
        bg3_tilemap RETURNERS_HIDEOUT_BG3
        overlay CAVES_FURNITURE
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_2
        bg_anim 0
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 113: LETE_RIVER_EXT
        map_prop LETE_RIVER_EXT
        title LETE_RIVER
        battle_bg RIVER
        bg3_priority
        tile_prop RIVER
        bg_gfx_1 RIVER
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_2
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx RIVER
        bg1_tileset RIVER
        bg2_tileset RIVER
        bg1_tilemap LETE_RIVER_EXT_BG1
        bg2_tilemap LETE_RIVER_EXT_BG2
        bg3_tilemap LETE_RIVER_EXT_BG3
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal RIVER
        pal_anim 1
        bg_anim 1
        bg3_anim 1
        song WATERFALL
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 114: LETE_RIVER_INT
        map_prop LETE_RIVER_INT
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx RIVER
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap LETE_RIVER_CAVES_BG1
        bg2_tilemap LETE_RIVER_CAVES_BG2
        bg3_tilemap LETE_RIVER_CAVES_BG3
        overlay CAVES
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal CAVES_1
        bg_anim 1
        bg3_anim 1
        color_math 8
        end_map_prop

; ------------------------------------------------------------------------------

; 115: CRAZY_OLD_MANS_HOUSE_EXT_WOB
        map_prop CRAZY_OLD_MANS_HOUSE_EXT_WOB
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap CRAZY_OLD_MANS_HOUSE_EXT_BG1
        bg2_tilemap CRAZY_OLD_MANS_HOUSE_EXT_BG2
        overlay VILLAGE_EXT_1
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 7
        size {15, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 116: CRAZY_OLD_MANS_HOUSE_INT
        map_prop CRAZY_OLD_MANS_HOUSE_INT
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 117: IMPERIAL_CAMP_ON_FOOT
        map_prop IMPERIAL_CAMP_ON_FOOT
        title IMPERIAL_CAMP
        battle_bg IMP_CAMP
        bg3_priority
        tile_prop IMP_CAMP
        window_mask IMP_CAMP_FLASHLIGHT
        bg_gfx_1 IMP_CAMP_1
        bg_gfx_2 IMP_CAMP_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx CLOUDS
        bg1_tileset IMP_CAMP_BG1
        bg2_tileset IMP_CAMP_BG2
        bg1_tilemap IMP_CAMP_ON_FOOT_BG1
        bg2_tilemap IMP_CAMP_ON_FOOT_BG2
        overlay IMP_CAMP
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal IMP_CAMP
        pal_anim 3
        bg_anim 2
        song TROOPS_MARCH_ON
        size {47, 48}
        end_map_prop

; ------------------------------------------------------------------------------

; 118: MAP_118
        map_prop MAP_118
        title IMPERIAL_CAMP
        battle_bg IMP_CAMP
        bg3_priority
        bg_gfx_1 IMP_CAMP_1
        bg_gfx_2 IMP_CAMP_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset IMP_CAMP_BG1
        bg2_tileset IMP_CAMP_BG2
        bg1_tilemap PHOENIX_CAVE_UPSTAIRS_BG1
        bg2_tilemap PHOENIX_CAVE_UPSTAIRS_BG2
        overlay IMP_CAMP
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CAMP
        pal_anim 3
        bg_anim 2
        song TROOPS_MARCH_ON
        end_map_prop

; ------------------------------------------------------------------------------

; 119: IMPERIAL_CAMP_MAGITEK_ARMOR
        map_prop IMPERIAL_CAMP_MAGITEK_ARMOR
        battle_bg IMP_CAMP
        bg3_priority
        tile_prop IMP_CAMP
        bg_gfx_1 IMP_CAMP_1
        bg_gfx_2 IMP_CAMP_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset IMP_CAMP_BG1
        bg2_tileset IMP_CAMP_BG2
        bg1_tilemap IMP_CAMP_MAGITEK_BG1
        bg2_tilemap IMP_CAMP_MAGITEK_BG2
        overlay IMP_CAMP
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal IMP_CAMP
        pal_anim 3
        bg_anim 2
        size {47, 48}
        end_map_prop

; ------------------------------------------------------------------------------

; 120: DOMA_CASTLE_EXT_IMPERIAL_SIEGE
        map_prop DOMA_CASTLE_EXT_IMPERIAL_SIEGE
        title DOMA_CASTLE
        battle_bg CASTLE_EXT
        bg3_priority
        tile_prop DOMA_CASTLE
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_5
        bg_gfx_3 CASTLE_EXT_4
        bg_gfx_4 CASTLE_EXT_2
        bg1_tileset DOMA_CASTLE_BG1
        bg2_tileset DOMA_CASTLE_BG2
        bg1_tilemap DOMA_CASTLE_EXT_BG1
        bg2_tilemap DOMA_CASTLE_EXT_BG2
        overlay DOMA_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal DOMA
        pal_anim 6
        bg_anim 6
        song CYAN
        size {63, 63}
        end_map_prop

; ------------------------------------------------------------------------------

; 121: DOMA_CASTLE_EXT_POISONING
        map_prop DOMA_CASTLE_EXT_POISONING
        title DOMA_CASTLE
        battle_bg CASTLE_EXT
        bg3_priority
        tile_prop DOMA_CASTLE
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_5
        bg_gfx_3 CASTLE_EXT_4
        bg_gfx_4 CASTLE_EXT_2
        bg1_tileset DOMA_CASTLE_BG1
        bg2_tileset DOMA_CASTLE_BG2
        bg1_tilemap DOMA_CASTLE_EXT_BG1
        bg2_tilemap DOMA_CASTLE_EXT_BG2
        overlay DOMA_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal DOMA
        bg_anim 6
        song CYAN
        size {63, 63}
        end_map_prop

; ------------------------------------------------------------------------------

; 122: MAP_122
        map_prop MAP_122
        tile_prop DOCKS
        bg_gfx_1 DOCKS_1
        bg_gfx_2 DOCKS_2
        bg_gfx_3 TOWN_EXT_5
        bg_gfx_4 DOCKS_3
        bg1_tileset DOCKS_BG1
        bg2_tileset DOCKS_BG2
        bg1_tilemap DARILLS_TOMB_ENTRANCE_BG1
        bg2_tilemap DARILLS_TOMB_ENTRANCE_BG2
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal DOCKS
        bg_anim 8
        song CYAN
        size {14, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 123: DOMA_CASTLE_INT
        map_prop DOMA_CASTLE_INT
        title KINGS_ROOM
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap DOMA_CASTLE_INT_BG1
        bg2_tilemap DOMA_CASTLE_INT_BG2
        overlay CASTLE_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CASTLE_INT
        bg_anim 11
        song CYAN
        end_map_prop

; ------------------------------------------------------------------------------

; 124: DOMA_CASTLE_CYANS_ROOM
        map_prop DOMA_CASTLE_CYANS_ROOM
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap DOMA_CASTLE_INT_BG1
        bg2_tilemap DOMA_CASTLE_INT_BG2
        overlay CASTLE_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CASTLE_INT
        bg_anim 11
        song CYAN
        end_map_prop

; ------------------------------------------------------------------------------

; 125: DOMA_CASTLE_EXT_CYANS_DREAM
        map_prop DOMA_CASTLE_EXT_CYANS_DREAM
        battle_bg CASTLE_EXT
        bg3_priority
        tile_prop DOMA_CASTLE
        enable_battles
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_5
        bg_gfx_3 CASTLE_EXT_4
        bg_gfx_4 CASTLE_EXT_2
        bg1_tileset DOMA_CASTLE_BG1
        bg2_tileset DOMA_CASTLE_BG2
        bg1_tilemap DOMA_CASTLE_EXT_BG1
        bg2_tilemap DOMA_CASTLE_EXT_BG2
        overlay DOMA_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal DOMA
        bg_anim 6
        song CYAN
        size {63, 63}
        end_map_prop

; ------------------------------------------------------------------------------

; 126: DOMA_CASTLE_INT_CYANS_DREAM
        map_prop DOMA_CASTLE_INT_CYANS_DREAM
        battle_bg CASTLE_INT
        bg3_priority
        tile_prop CASTLE_INT
        enable_battles
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap DOMA_CASTLE_INT_BG1
        bg2_tilemap DOMA_CASTLE_INT_BG2
        overlay CASTLE_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CASTLE_INT
        bg_anim 11
        song CYAN
        end_map_prop

; ------------------------------------------------------------------------------

; 127: DUNCANS_HOUSE_EXT
        map_prop DUNCANS_HOUSE_EXT
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap SABINS_HOUSE_EXT_BG1
        bg2_tilemap SABINS_HOUSE_EXT_BG2
        overlay VILLAGE_EXT_1
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 7
        song MT_KOLTS
        size {15, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 128: DUNCANS_HOUSE_INT
        map_prop DUNCANS_HOUSE_INT
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        song MT_KOLTS
        end_map_prop

; ------------------------------------------------------------------------------

; 129: MOUNTAINTOP_ENDING
        map_prop MOUNTAINTOP_ENDING
        bg3_priority
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MOUNTAINTOP_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg2_offset {10, 7}
        parallax FOG_PARALLAX
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song CYAN
        size {21, 21}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 130: PHANTOM_FOREST_ENDING
        map_prop PHANTOM_FOREST_ENDING
        battle_bg FOREST_WOB
        bg3_priority
        tile_prop FOREST
        enable_battles
        bg_gfx_1 FOREST_2
        bg_gfx_2 FOREST_1
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_INT_4
        bg3_gfx FOREST
        bg1_tileset FOREST_BG1
        bg2_tileset FOREST_BG2
        bg1_tilemap PHANTOM_FOREST_SPRING_BG1
        bg2_tilemap FOREST_PARALLAX_BG2
        bg3_tilemap FOREST_PARALLAX_BG3
        overlay FOREST
        bg2_offset {4, 7}
        bg3_offset {-5, 9}
        parallax PHANTOM_FOREST
        bg1_size {32, 16}
        bg2_size {64, 16}
        bg3_size {64, 16}
        unknown_24 7
        pal FOREST
        bg_anim 0
        song CYAN
        size {23, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 131: CRAZY_OLD_MANS_HOUSE_EXT_WOR
        map_prop CRAZY_OLD_MANS_HOUSE_EXT_WOR
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap CRAZY_OLD_MANS_HOUSE_EXT_BG1
        bg2_tilemap CRAZY_OLD_MANS_HOUSE_EXT_BG2
        overlay VILLAGE_EXT_1
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 7
        size {15, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 132: PHANTOM_FOREST_MAIN_AREA
        map_prop PHANTOM_FOREST_MAIN_AREA
        title PHANTOM_FOREST
        flags ENABLE_WARP
        battle_bg FOREST_WOB
        bg3_priority
        tile_prop FOREST
        enable_battles
        bg_gfx_1 FOREST_2
        bg_gfx_2 FOREST_1
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_INT_4
        bg3_gfx FOREST
        bg1_tileset FOREST_BG1
        bg2_tileset FOREST_BG2
        bg1_tilemap PHANTOM_FOREST_MAIN_AREA_BG1
        bg2_tilemap FOREST_PARALLAX_BG2
        bg3_tilemap FOREST_PARALLAX_BG3
        overlay FOREST
        bg2_offset {35, 6}
        bg3_offset {2, 8}
        parallax PHANTOM_FOREST
        bg1_size {32, 16}
        bg2_size {64, 16}
        bg3_size {64, 16}
        unknown_24 7
        pal FOREST
        bg_anim 0
        song PHANTOM_FOREST
        size {31, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 133: PHANTOM_FOREST_RECOVERY_SPRING
        map_prop PHANTOM_FOREST_RECOVERY_SPRING
        flags ENABLE_WARP
        battle_bg FOREST_WOB
        bg3_priority
        tile_prop FOREST
        enable_battles
        bg_gfx_1 FOREST_2
        bg_gfx_2 FOREST_1
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_INT_4
        bg3_gfx FOREST
        bg1_tileset FOREST_BG1
        bg2_tileset FOREST_BG2
        bg1_tilemap PHANTOM_FOREST_SPRING_BG1
        bg2_tilemap FOREST_PARALLAX_BG2
        bg3_tilemap FOREST_PARALLAX_BG3
        overlay FOREST
        bg2_offset {4, 7}
        bg3_offset {-5, 9}
        parallax PHANTOM_FOREST
        bg1_size {32, 16}
        bg2_size {64, 16}
        bg3_size {64, 16}
        unknown_24 7
        pal FOREST
        bg_anim 0
        song PHANTOM_FOREST
        size {23, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 134: PHANTOM_FOREST_FORK
        map_prop PHANTOM_FOREST_FORK
        title PHANTOM_FOREST
        flags ENABLE_WARP
        battle_bg FOREST_WOB
        bg3_priority
        tile_prop FOREST
        enable_battles
        bg_gfx_1 FOREST_2
        bg_gfx_2 FOREST_1
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_INT_4
        bg3_gfx FOREST
        bg1_tileset FOREST_BG1
        bg2_tileset FOREST_BG2
        bg1_tilemap PHANTOM_FOREST_FORK_BG1
        bg2_tilemap FOREST_PARALLAX_BG2
        bg3_tilemap FOREST_PARALLAX_BG3
        overlay FOREST
        bg2_offset {-30, 0}
        bg3_offset {-30, 0}
        bg1_size {16, 16}
        bg2_size {64, 16}
        bg3_size {64, 16}
        unknown_24 7
        pal FOREST
        bg_anim 0
        song PHANTOM_FOREST
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 135: PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN
        map_prop PHANTOM_FOREST_PATH_TO_PHANTOM_TRAIN
        flags ENABLE_WARP
        battle_bg FOREST_WOB
        bg3_priority
        tile_prop FOREST
        enable_battles
        bg_gfx_1 FOREST_2
        bg_gfx_2 FOREST_1
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_INT_4
        bg3_gfx FOREST
        bg1_tileset FOREST_BG1
        bg2_tileset FOREST_BG2
        bg1_tilemap PHANTOM_FOREST_PATH_BG1
        bg2_tilemap FOREST_PARALLAX_BG2
        bg3_tilemap FOREST_PARALLAX_BG3
        overlay FOREST
        bg2_offset {-20, 7}
        bg3_offset {-15, 8}
        parallax PHANTOM_FOREST
        bg1_size {32, 16}
        bg2_size {64, 16}
        bg3_size {64, 16}
        unknown_24 7
        pal FOREST
        bg_anim 0
        song PHANTOM_FOREST
        size {31, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 136: MOUNTAIN_WATERFALL_ENDING
        map_prop MOUNTAIN_WATERFALL_ENDING
        bg3_priority
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 WATERFALL_PARALLAX_2
        bg3_gfx WATERFALL
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset WATERFALL_SKY_PARALLAX
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap WATERFALL_PARALLAX_BG2
        bg3_tilemap WATERFALL_PARALLAX_BG3
        overlay MOUNTAINS_EXT_1
        bg2_offset {-8, 3}
        bg3_offset {-8, 3}
        parallax WATERFALL
        bg1_size {64, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        pal_anim 7
        bg_anim 13
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 137: PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES
        map_prop PHANTOM_TRAIN_PLATFORM_AFTER_TRAIN_LEAVES
        tile_prop TRAIN_EXT
        bg_gfx_1 TRAIN_EXT_1
        bg_gfx_2 TRAIN_EXT_2
        bg_gfx_3 TRAIN_EXT_3
        bg_gfx_4 TRAIN_PARALLAX
        bg3_gfx UNUSED_TRAIN
        bg1_tileset TRAIN_EXT_BG1
        bg2_tileset TRAIN_EXT_BG2
        bg2_tilemap PHANTOM_TRAIN_PLATFORM_BG2
        bg2_offset {-2, -1}
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {16, 16}
        unknown_24 7
        pal TRAIN_EXT
        bg_anim 5
        size {31, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 138: PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF
        map_prop PHANTOM_TRAIN_PLATFORM_PARTY_GETS_OFF
        tile_prop TRAIN_EXT
        bg_gfx_1 TRAIN_EXT_1
        bg_gfx_2 TRAIN_EXT_2
        bg_gfx_3 TRAIN_EXT_3
        bg_gfx_4 TRAIN_PARALLAX
        bg3_gfx UNUSED_TRAIN
        bg1_tileset TRAIN_EXT_BG1
        bg2_tileset TRAIN_EXT_BG2
        bg1_tilemap PHANTOM_TRAIN_FRONT_CARS_BG1
        bg2_tilemap PHANTOM_TRAIN_PLATFORM_BG2
        overlay TRAIN_EXT
        bg2_offset {-10, -1}
        bg1_size {128, 16}
        bg2_size {32, 16}
        bg3_size {16, 16}
        unknown_24 7
        pal TRAIN_EXT
        bg_anim 5
        end_map_prop

; ------------------------------------------------------------------------------

; 139: PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON
        map_prop PHANTOM_TRAIN_PLATFORM_DEAD_PEOPLE_GET_ON
        tile_prop TRAIN_EXT
        bg_gfx_1 TRAIN_EXT_1
        bg_gfx_2 TRAIN_EXT_2
        bg_gfx_3 TRAIN_EXT_3
        bg_gfx_4 TRAIN_PARALLAX
        bg3_gfx UNUSED_TRAIN
        bg1_tileset TRAIN_EXT_BG1
        bg2_tileset TRAIN_EXT_BG2
        bg1_tilemap PHANTOM_TRAIN_FRONT_CARS_BG1
        bg2_tilemap PHANTOM_TRAIN_PLATFORM_BG2
        bg2_offset {-41, -1}
        bg1_size {128, 16}
        bg2_size {32, 16}
        bg3_size {16, 16}
        unknown_24 7
        pal TRAIN_EXT
        bg_anim 5
        end_map_prop

; ------------------------------------------------------------------------------

; 140: PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON
        map_prop PHANTOM_TRAIN_PLATFORM_PARTY_GETS_ON
        tile_prop TRAIN_EXT
        bg_gfx_1 TRAIN_EXT_1
        bg_gfx_2 TRAIN_EXT_2
        bg_gfx_3 TRAIN_EXT_3
        bg_gfx_4 TRAIN_PARALLAX
        bg3_gfx UNUSED_TRAIN
        bg1_tileset TRAIN_EXT_BG1
        bg2_tileset TRAIN_EXT_BG2
        bg1_tilemap PHANTOM_TRAIN_REAR_CARS_BG1
        bg2_tilemap PHANTOM_TRAIN_PLATFORM_BG2
        bg2_offset {9, -1}
        bg1_size {128, 16}
        bg2_size {32, 16}
        bg3_size {16, 16}
        unknown_24 7
        pal TRAIN_EXT
        bg_anim 5
        size {87, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 141: PHANTOM_TRAIN_EXT_FRONT_CARS
        map_prop PHANTOM_TRAIN_EXT_FRONT_CARS
        battle_bg TRAIN_EXT
        bg3_priority
        tile_prop TRAIN_EXT
        enable_battles
        bg_gfx_1 TRAIN_EXT_1
        bg_gfx_2 TRAIN_EXT_2
        bg_gfx_3 TRAIN_EXT_3
        bg_gfx_4 TRAIN_PARALLAX
        bg3_gfx UNUSED_TRAIN
        bg1_tileset TRAIN_EXT_BG1
        bg2_tileset TRAIN_EXT_BG2
        bg1_tilemap PHANTOM_TRAIN_FRONT_CARS_BG1
        bg2_tilemap PHANTOM_TRAIN_PARALLAX_BG2
        overlay TRAIN_EXT
        bg2_offset {0, -1}
        parallax TRAIN
        bg1_size {128, 16}
        bg2_size {16, 16}
        bg3_size {32, 16}
        unknown_24 3
        pal TRAIN_EXT
        bg_anim 5
        song PHANTOM_TRAIN
        size {128, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 142: PHANTOM_TRAIN_EXT_REAR_CARS
        map_prop PHANTOM_TRAIN_EXT_REAR_CARS
        battle_bg TRAIN_EXT
        bg3_priority
        tile_prop TRAIN_EXT
        enable_battles
        bg_gfx_1 TRAIN_EXT_1
        bg_gfx_2 TRAIN_EXT_2
        bg_gfx_3 TRAIN_EXT_3
        bg_gfx_4 TRAIN_PARALLAX
        bg3_gfx UNUSED_TRAIN
        bg1_tileset TRAIN_EXT_BG1
        bg2_tileset TRAIN_EXT_BG2
        bg1_tilemap PHANTOM_TRAIN_REAR_CARS_BG1
        bg2_tilemap PHANTOM_TRAIN_PARALLAX_BG2
        overlay TRAIN_EXT
        bg2_offset {0, -1}
        parallax TRAIN
        bg1_size {128, 16}
        bg2_size {16, 16}
        bg3_size {32, 16}
        unknown_24 3
        pal TRAIN_EXT
        bg_anim 5
        song PHANTOM_TRAIN
        size {128, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 143: PHANTOM_TRAIN_EXT_CYANS_DREAM
        map_prop PHANTOM_TRAIN_EXT_CYANS_DREAM
        battle_bg TRAIN_EXT
        bg3_priority
        tile_prop TRAIN_EXT
        bg_gfx_1 TRAIN_EXT_1
        bg_gfx_2 TRAIN_EXT_2
        bg_gfx_3 TRAIN_EXT_3
        bg_gfx_4 TRAIN_PARALLAX
        bg3_gfx UNUSED_TRAIN
        bg1_tileset TRAIN_EXT_BG1
        bg2_tileset TRAIN_EXT_BG2
        bg1_tilemap PHANTOM_TRAIN_FRONT_CARS_BG1
        bg2_tilemap PHANTOM_TRAIN_TORCHES_BG2
        overlay TRAIN_EXT
        bg2_offset {0, -1}
        parallax TRAIN
        bg1_size {128, 16}
        bg2_size {16, 16}
        bg3_size {32, 16}
        unknown_24 3
        pal TRAIN_EXT
        bg_anim 5
        song PHANTOM_TRAIN
        size {128, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 144: PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM
        map_prop PHANTOM_TRAIN_2ND_TRAIN_CAR_CYANS_DREAM
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        enable_battles
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap CYANS_DREAM_TRAIN_CAR_1_BG1
        bg2_tilemap CYANS_DREAM_TRAIN_CAR_1_BG2
        overlay TRAIN_INT
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {30, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 145: PHANTOM_TRAIN_SEATING_CARS
        map_prop PHANTOM_TRAIN_SEATING_CARS
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        enable_battles
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap PHANTOM_TRAIN_SEATING_BG1
        bg2_tilemap PHANTOM_TRAIN_SEATING_BG2
        overlay TRAIN_INT
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {30, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 146: PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS
        map_prop PHANTOM_TRAIN_CABOOSE_AND_ENGINE_ROOMS
        tile_prop TRAIN_INT
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap PHANTOM_TRAIN_ENGINE_BG1
        bg2_tilemap PHANTOM_TRAIN_ENGINE_BG2
        overlay TRAIN_INT
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {32, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 147: PHANTOM_TRAIN_DINING_CAR
        map_prop PHANTOM_TRAIN_DINING_CAR
        tile_prop TRAIN_INT
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap PHANTOM_TRAIN_DINING_CAR_BG1
        bg2_tilemap PHANTOM_TRAIN_DINING_CAR_BG2
        overlay TRAIN_INT
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {26, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 148: MOBLIZ_EXT_LIGHT_OF_JUDGEMENT
        map_prop MOBLIZ_EXT_LIGHT_OF_JUDGEMENT
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap MOBLIZ_EXT_BG1
        bg2_tilemap MOBLIZ_EXT_BG2
        bg3_tilemap MOBLIZ_EXT_BG3
        overlay VILLAGE_EXT_2
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal VILLAGE_EXT_2
        bg_anim 7
        song PHANTOM_TRAIN
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 149: PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH
        map_prop PHANTOM_TRAIN_SEATING_CAR_WITH_SWITCH
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        enable_battles
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap PHANTOM_TRAIN_SWITCH_CAR_BG1
        bg2_tilemap PHANTOM_TRAIN_SWITCH_CAR_BG2
        overlay TRAIN_INT
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {31, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 150: MOBLIZ_CAVE_2
        map_prop MOBLIZ_CAVE_2
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 CAVES
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 CASTLE_INT_4
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_FURNITURE
        bg2_tileset CAVES_FURNITURE
        bg1_tilemap CAVE_TO_SOUTH_FIGARO_BG1
        bg2_tilemap CAVE_TO_SOUTH_FIGARO_BG2
        bg3_tilemap CAVE_TO_SOUTH_FIGARO_BG3
        overlay CAVES_FURNITURE
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_2
        bg_anim 11
        bg3_anim 4
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 151: PHANTOM_TRAIN_HALLWAY
        map_prop PHANTOM_TRAIN_HALLWAY
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        enable_battles
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap PHANTOM_TRAIN_HALLWAY_BG1
        bg2_tilemap PHANTOM_TRAIN_HALLWAY_BG2
        overlay TRAIN_INT
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {28, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 152: PHANTOM_TRAIN_CABOOSE
        map_prop PHANTOM_TRAIN_CABOOSE
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        enable_battles
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap PHANTOM_TRAIN_CABOOSE_BG1
        bg2_tilemap PHANTOM_TRAIN_CABOOSE_BG2
        overlay TRAIN_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {14, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 153: PHANTOM_TRAIN_SMALL_ROOMS
        map_prop PHANTOM_TRAIN_SMALL_ROOMS
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap PHANTOM_TRAIN_ROOMS_BG1
        bg2_tilemap PHANTOM_TRAIN_ROOMS_BG2
        overlay TRAIN_INT
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        end_map_prop

; ------------------------------------------------------------------------------

; 154: MOBLIZ_CAVE_1
        map_prop MOBLIZ_CAVE_1
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 CAVES
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 CASTLE_INT_4
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_FURNITURE
        bg2_tileset CAVES_FURNITURE
        bg1_tilemap NARSHE_NORTH_CAVES_BG1
        bg2_tilemap NARSHE_NORTH_CAVES_BG2
        bg3_tilemap NARSHE_NORTH_CAVES_BG3
        overlay CAVES_FURNITURE
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_2
        bg_anim 11
        bg3_anim 4
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 155: BAREN_FALLS_INT
        map_prop BAREN_FALLS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap BAREN_FALLS_INT_BG1
        bg2_tilemap BAREN_FALLS_INT_BG2
        bg3_tilemap BAREN_FALLS_INT_BG3
        overlay MOUNTAINS_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal MOUNTAINS_INT
        bg_anim 0
        size {240, 14}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 156: BAREN_FALLS_EXT
        map_prop BAREN_FALLS_EXT
        title BAREN_FALLS
        battle_bg WATERFALL
        bg3_priority
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 WATERFALL_PARALLAX_2
        bg3_gfx WATERFALL
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset WATERFALL_SKY_PARALLAX
        bg1_tilemap MOUNTAINTOP_BG1
        bg2_tilemap WATERFALL_PARALLAX_BG2
        bg3_tilemap WATERFALL_PARALLAX_BG3
        overlay MOUNTAINS_EXT_1
        bg2_offset {8, 3}
        bg3_offset {8, 3}
        parallax WATERFALL
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal MOUNTAINS_EXT_1
        pal_anim 7
        bg_anim 13
        size {21, 21}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 157: MOBLIZ_EXT_WOB
        map_prop MOBLIZ_EXT_WOB
        title MOBLIZ
        flags WAVY_BG3
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap MOBLIZ_EXT_BG1
        bg2_tilemap MOBLIZ_EXT_BG2
        bg3_tilemap MOBLIZ_EXT_BG3
        overlay VILLAGE_EXT_2
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal VILLAGE_EXT_2
        bg_anim 7
        song KIDS_RUN_THROUGH_THE_CITY
        size {31, 42}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 158: MOBLIZ_EXT_WOR
        map_prop MOBLIZ_EXT_WOR
        title MOBLIZ
        flags WAVY_BG3
        battle_bg FIELD_WOR
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap MOBLIZ_WOR_EXT_BG1
        bg2_tilemap MOBLIZ_WOR_EXT_BG2
        bg3_tilemap MOBLIZ_WOR_EXT_BG3
        overlay VILLAGE_EXT_2
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 7
        size {31, 31}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 159: BAREN_FALLS_RIVERBANK
        map_prop BAREN_FALLS_RIVERBANK
        flags WAVY_BG3
        bg3_priority
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap RIVERBANK_BG1
        bg2_tilemap RIVERBANK_BG2
        bg3_tilemap RIVERBANK_BG3
        overlay VILLAGE_EXT_1
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 7
        size {14, 14}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 160: MOBLIZ_INN
        map_prop MOBLIZ_INN
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 161: MOBLIZ_ARSENAL
        map_prop MOBLIZ_ARSENAL
        title ARSENAL
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 162: MOBLIZ_RELIC_SHOP
        map_prop MOBLIZ_RELIC_SHOP
        title RELICS
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap MOBLIZ_INT_BG1
        bg2_tilemap MOBLIZ_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 163: MOBLIZ_MAIL_HOUSE
        map_prop MOBLIZ_MAIL_HOUSE
        title ARMOR_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap MOBLIZ_INT_BG1
        bg2_tilemap MOBLIZ_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 164: MOBLIZ_ITEM_SHOP
        map_prop MOBLIZ_ITEM_SHOP
        title ITEM_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap MOBLIZ_INT_BG1
        bg2_tilemap MOBLIZ_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        song KIDS_RUN_THROUGH_THE_CITY
        end_map_prop

; ------------------------------------------------------------------------------

; 165: MOBLIZ_OTHER_ROOMS
        map_prop MOBLIZ_OTHER_ROOMS
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap MOBLIZ_INT_BG1
        bg2_tilemap MOBLIZ_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 166: BAREN_FALLS_ENTRANCE
        map_prop BAREN_FALLS_ENTRANCE
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_EXT_BG2
        bg1_tilemap BAREN_FALLS_ENTRANCE_BG1
        bg2_tilemap BAREN_FALLS_ENTRANCE_BG2
        overlay MOUNTAINS_EXT_1
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal MOUNTAINS_EXT_1
        bg_anim 0
        song TERRA
        size {15, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 167: CRESCENT_MOUNTAIN_INT
        map_prop CRESCENT_MOUNTAIN_INT
        title MT_CRESCENT
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap CRESCENT_MOUNTAIN_INT_BG1
        bg2_tilemap CRESCENT_MOUNTAIN_INT_BG2
        overlay MOUNTAINS_INT
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_INT
        bg_anim 0
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 168: CRESCENT_MOUNTAIN_EXT
        map_prop CRESCENT_MOUNTAIN_EXT
        bg3_priority
        tile_prop RIVER
        bg_gfx_1 RIVER
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_2
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx RIVER
        bg1_tileset RIVER
        bg2_tileset RIVER
        bg1_tilemap CRESCENT_MOUNTAIN_EXT_BG1
        bg2_tilemap CRESCENT_MOUNTAIN_EXT_BG2
        bg3_tilemap CRESCENT_MOUNTAIN_EXT_BG3
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal RIVER
        pal_anim 1
        bg_anim 1
        bg3_anim 1
        song WATERFALL
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 169: NIKEAH_EXT
        map_prop NIKEAH_EXT
        title NIKEAH
        flags WAVY_BG3
        bg3_priority
        tile_prop TOWN_EXT
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_4
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx TOWN_WATER
        bg1_tileset TOWN_EXT_BG1
        bg2_tileset TOWN_EXT_BG2
        bg1_tilemap NIKEAH_EXT_BG1
        bg2_tilemap NIKEAH_EXT_BG2
        bg3_tilemap NIKEAH_EXT_BG3
        overlay TOWN_EXT
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 15
        pal TOWN_EXT_1
        bg_anim 4
        size {30, 63}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 170: BAREN_FALLS_RIVERBANK_SHADOWS_DREAM
        map_prop BAREN_FALLS_RIVERBANK_SHADOWS_DREAM
        bg3_priority
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx TOWN_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap RIVERBANK_BG1
        bg2_tilemap RIVERBANK_BG2
        overlay VILLAGE_EXT_1
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 7
        song KIDS_RUN_THROUGH_THE_CITY
        size {14, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 171: NIKEAH_INN
        map_prop NIKEAH_INN
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NIKEAH_INT_BG1
        bg2_tilemap NIKEAH_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 172: NIKEAH_CAFE
        map_prop NIKEAH_CAFE
        title CAFE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NIKEAH_INT_BG1
        bg2_tilemap NIKEAH_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 173: NIKEAH_CHOCOBO_STABLE
        map_prop NIKEAH_CHOCOBO_STABLE
        title CHOCOBO_STABLE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 174: PHANTOM_FOREST_SHADOWS_DREAM
        map_prop PHANTOM_FOREST_SHADOWS_DREAM
        battle_bg FOREST_WOB
        bg3_priority
        tile_prop FOREST
        enable_battles
        bg_gfx_1 FOREST_2
        bg_gfx_2 FOREST_1
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_INT_4
        bg3_gfx FOREST
        bg1_tileset FOREST_BG1
        bg2_tileset FOREST_BG2
        bg1_tilemap PHANTOM_FOREST_PATH_BG1
        bg2_tilemap FOREST_PARALLAX_BG2
        bg3_tilemap FOREST_PARALLAX_BG3
        overlay FOREST
        bg2_offset {-20, 6}
        bg3_offset {-15, 8}
        parallax PHANTOM_FOREST
        bg1_size {32, 16}
        bg2_size {64, 16}
        bg3_size {64, 16}
        unknown_24 7
        pal FOREST
        bg_anim 0
        size {31, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 175: SERPENT_TRENCH_CAVES
        map_prop SERPENT_TRENCH_CAVES
        flags WAVY_BG3
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap SERPENT_TRENCH_CAVES_BG1
        bg2_tilemap SERPENT_TRENCH_CAVES_BG2
        bg3_tilemap SERPENT_TRENCH_CAVES_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_3
        bg_anim 0
        song SERPENT_TRENCH
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 176: MT_ZOZO_BRIDGE
        map_prop MT_ZOZO_BRIDGE
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_ZOZO_BRIDGE_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay MOUNTAINS_EXT_1
        bg2_offset {9, 6}
        parallax FOG_PARALLAX
        bg1_size {64, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 177: MT_ZOZO_TREASURE_CLIFF
        map_prop MT_ZOZO_TREASURE_CLIFF
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_EXT_BG2
        bg1_tilemap MT_ZOZO_CLIFF_1_BG1
        bg2_tilemap MT_ZOZO_CLIFF_1_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay MOUNTAINS_EXT_1
        parallax MAP_PARALLAX_20
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_EXT_1
        bg_anim 0
        song MT_KOLTS
        size {14, 14}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 178: MT_ZOZO_CLIFF_TO_CYANS_CAVE
        map_prop MT_ZOZO_CLIFF_TO_CYANS_CAVE
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_ZOZO_CLIFF_2_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay MOUNTAINS_EXT_1
        bg2_offset {-2, 8}
        parallax FOG_PARALLAX
        bg1_size {32, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_EXT_1
        bg_anim 0
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 179: MT_ZOZO_INT
        map_prop MT_ZOZO_INT
        title MT_ZOZO
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        enable_battles
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap MT_ZOZO_INT_BG1
        bg2_tilemap MT_ZOZO_INT_BG2
        bg3_tilemap MT_ZOZO_INT_BG3
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_INT
        bg_anim 0
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 180: MT_ZOZO_CYANS_CAVE
        map_prop MT_ZOZO_CYANS_CAVE
        title MT_ZOZO
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap MT_ZOZO_INT_BG1
        bg2_tilemap MT_ZOZO_INT_BG2
        bg3_tilemap MT_ZOZO_INT_BG3
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_INT
        bg_anim 0
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 181: MT_ZOZO_CYANS_CLIFF
        map_prop MT_ZOZO_CYANS_CLIFF
        flags ENABLE_WARP
        bg3_priority
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MOUNTAINTOP_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg2_offset {10, 7}
        parallax FOG_PARALLAX
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        size {21, 21}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 182: THAMASA_EXT_SHADOWS_DREAM
        map_prop THAMASA_EXT_SHADOWS_DREAM
        title THAMASA
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap THAMASA_EXT_BG1
        bg2_tilemap THAMASA_EXT_BG2
        overlay VILLAGE_EXT_2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 0
        song KIDS_RUN_THROUGH_THE_CITY
        size {63, 48}
        end_map_prop

; ------------------------------------------------------------------------------

; 183: MOBLIZ_CAVE_1_ENDING
        map_prop MOBLIZ_CAVE_1_ENDING
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 CAVES
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 CASTLE_INT_4
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_FURNITURE
        bg2_tileset CAVES_FURNITURE
        bg1_tilemap NARSHE_NORTH_CAVES_BG1
        bg2_tilemap NARSHE_NORTH_CAVES_BG2
        bg3_tilemap NARSHE_NORTH_CAVES_BG3
        overlay CAVES_FURNITURE
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_2
        bg_anim 11
        bg3_anim 4
        song KIDS_RUN_THROUGH_THE_CITY
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 184: MOBLIZ_EXT_ENDING
        map_prop MOBLIZ_EXT_ENDING
        title MOBLIZ
        flags WAVY_BG3
        battle_bg FIELD_WOR
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap MOBLIZ_WOR_EXT_BG1
        bg2_tilemap MOBLIZ_WOR_EXT_BG2
        bg3_tilemap MOBLIZ_WOR_EXT_BG3
        overlay VILLAGE_EXT_2
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 7
        song KIDS_RUN_THROUGH_THE_CITY
        size {31, 31}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 185: COLOSSEUM_GUYS_HOUSE_EXT
        map_prop COLOSSEUM_GUYS_HOUSE_EXT
        flags WAVY_BG3
        bg3_priority
        tile_prop VILLAGE_EXT_1
        unknown_6_7
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap COLOSSEUM_GUY_EXT_BG1
        bg2_tilemap COLOSSEUM_GUY_EXT_BG2
        bg3_tilemap COLOSSEUM_GUY_EXT_BG3
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 7
        song HUH
        size {14, 15}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 186: COLOSSEUM_GUYS_HOUSE_INT
        map_prop COLOSSEUM_GUYS_HOUSE_INT
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 0
        song HUH
        end_map_prop

; ------------------------------------------------------------------------------

; 187: NIKEAH_DOCKS
        map_prop NIKEAH_DOCKS
        flags WAVY_BG3
        bg3_priority
        tile_prop DOCKS
        bg_gfx_1 DOCKS_1
        bg_gfx_2 DOCKS_2
        bg_gfx_3 TOWN_EXT_5
        bg_gfx_4 DOCKS_3
        bg3_gfx TOWN_WATER
        bg1_tileset DOCKS_BG1
        bg2_tileset DOCKS_BG2
        bg1_tilemap NIKEAH_DOCKS_BG1
        bg2_tilemap NIKEAH_DOCKS_BG2
        bg3_tilemap NIKEAH_DOCKS_BG3
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal DOCKS
        bg_anim 8
        size {31, 31}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 188: KOHLINGEN_EXT_WOB
        map_prop KOHLINGEN_EXT_WOB
        title KOHLINGEN
        flags WAVY_BG3
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap KOHLINGEN_EXT_BG1
        bg2_tilemap KOHLINGEN_EXT_BG2
        bg3_tilemap KOHLINGEN_EXT_BG3
        overlay VILLAGE_EXT_2
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal VILLAGE_EXT_2
        bg_anim 7
        song KIDS_RUN_THROUGH_THE_CITY
        size {31, 31}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 189: KOHLINGEN_EXT_WOR
        map_prop KOHLINGEN_EXT_WOR
        title KOHLINGEN
        flags WAVY_BG3
        battle_bg FIELD_WOR
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap KOHLINGEN_EXT_BG1
        bg2_tilemap KOHLINGEN_EXT_BG2
        bg3_tilemap KOHLINGEN_EXT_BG3
        overlay VILLAGE_EXT_2
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 7
        size {31, 31}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 190: LETE_RIVER_EXT_ENDING
        map_prop LETE_RIVER_EXT_ENDING
        title LETE_RIVER
        battle_bg RIVER
        bg3_priority
        tile_prop RIVER
        bg_gfx_1 RIVER
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_2
        bg_gfx_4 TOWN_EXT_2
        bg3_gfx RIVER
        bg1_tileset RIVER
        bg2_tileset RIVER
        bg1_tilemap LETE_RIVER_EXT_BG1
        bg2_tilemap LETE_RIVER_EXT_BG2
        bg3_tilemap LETE_RIVER_EXT_BG3
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal RIVER
        pal_anim 1
        bg_anim 1
        bg3_anim 1
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 191: KOHLINGEN_INN
        map_prop KOHLINGEN_INN
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 192: KOHLINGEN_UNUSED
        map_prop KOHLINGEN_UNUSED
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 193: KOHLINGEN_UNUSED_ARSENAL
        map_prop KOHLINGEN_UNUSED_ARSENAL
        title ARSENAL
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 194: KOHLINGEN_GENERAL_STORE
        map_prop KOHLINGEN_GENERAL_STORE
        title GENERAL_STORE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 195: KOHLINGEN_CRAZY_MANS_HOUSE
        map_prop KOHLINGEN_CRAZY_MANS_HOUSE
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg3_gfx CLOUDS
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        bg3_tilemap KOHLINGEN_PHOENIX_BG3
        overlay TOWN_INT
        bg3_offset {0, -48}
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {16, 32}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        song HUH
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 196: MARANDA_LOLAS_HOUSE
        map_prop MARANDA_LOLAS_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 197: KOHLINGEN_RACHELS_HOUSE
        map_prop KOHLINGEN_RACHELS_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap KOHLINGEN_INT_BG1
        bg2_tilemap KOHLINGEN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 198: JIDOOR_EXT
        map_prop JIDOOR_EXT
        title JIDOOR
        tile_prop TOWN_EXT
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_4
        bg_gfx_4 TOWN_EXT_5
        bg1_tileset TOWN_EXT_BG1
        bg2_tileset TOWN_EXT_BG2
        bg1_tilemap JIDOOR_EXT_BG1
        bg2_tilemap JIDOOR_EXT_BG2
        overlay TOWN_EXT
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal TOWN_EXT_1
        bg_anim 0
        size {31, 63}
        end_map_prop

; ------------------------------------------------------------------------------

; 199: MAP_199
        map_prop MAP_199
        end_map_prop

; ------------------------------------------------------------------------------

; 200: JIDOOR_AUCTION_HOUSE
        map_prop JIDOOR_AUCTION_HOUSE
        title AUCTION_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 201: JIDOOR_ITEM_SHOP
        map_prop JIDOOR_ITEM_SHOP
        title ITEM_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 202: JIDOOR_RELIC_SHOP
        map_prop JIDOOR_RELIC_SHOP
        title RELICS
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 203: JIDOOR_ARMOR_SHOP
        map_prop JIDOOR_ARMOR_SHOP
        title ARMOR_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 204: JIDOOR_WEAPON_SHOP
        map_prop JIDOOR_WEAPON_SHOP
        title WEAPON_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 205: JIDOOR_CHOCOBO_STABLE
        map_prop JIDOOR_CHOCOBO_STABLE
        title CHOCOBO_STABLE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap SOUTH_FIGARO_INT_BG1
        bg2_tilemap SOUTH_FIGARO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 206: JIDOOR_INN
        map_prop JIDOOR_INN
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 207: JIDOOR_OWZERS_BASEMENT
        map_prop JIDOOR_OWZERS_BASEMENT
        title OWZERS_HOUSE
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 208: JIDOOR_CHADARNOOKS
        map_prop JIDOOR_CHADARNOOKS
        title OWZERS_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 209: JIDOOR_OWZERS_HOUSE
        map_prop JIDOOR_OWZERS_HOUSE
        title OWZERS_HOUSE
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 210: DOMA_CASTLE_EXT_ENDING
        map_prop DOMA_CASTLE_EXT_ENDING
        title DOMA_CASTLE
        battle_bg CASTLE_EXT
        bg3_priority
        tile_prop DOMA_CASTLE
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_5
        bg_gfx_3 CASTLE_EXT_4
        bg_gfx_4 CASTLE_EXT_2
        bg1_tileset DOMA_CASTLE_BG1
        bg2_tileset DOMA_CASTLE_BG2
        bg1_tilemap DOMA_CASTLE_EXT_BG1
        bg2_tilemap DOMA_CASTLE_EXT_BG2
        overlay DOMA_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal DOMA
        pal_anim 6
        bg_anim 6
        song KIDS_RUN_THROUGH_THE_CITY
        size {63, 63}
        end_map_prop

; ------------------------------------------------------------------------------

; 211: NARSHE_CLIFFS_ENDING
        map_prop NARSHE_CLIFFS_ENDING
        tile_prop SNOWFIELDS
        bg_gfx_1 NARSHE_EXT_4
        bg_gfx_2 CASTLE_EXT_1
        bg_gfx_3 NARSHE_EXT_2
        bg_gfx_4 NARSHE_EXT_3
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset SNOWFIELDS
        bg2_tileset NARSHE_CLIFFS_PARALLAX
        bg1_tilemap NARSHE_CLIFFS_BG1
        bg2_tilemap NARSHE_PARALLAX_BG2
        overlay SNOWFIELDS
        bg2_offset {11, 6}
        parallax PARALLAX
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal SNOWFIELDS
        bg_anim 0
        song KIDS_RUN_THROUGH_THE_CITY
        size {31, 32}
        end_map_prop

; ------------------------------------------------------------------------------

; 212: GOGOS_CAVE_BRIDGES_ENDING
        map_prop GOGOS_CAVE_BRIDGES_ENDING
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap GOGOS_CAVE_BG1
        bg2_tilemap GOGOS_CAVE_BG2
        bg3_tilemap GOGOS_CAVE_BG3
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 7
        pal MOUNTAINS_INT
        bg_anim 0
        song KIDS_RUN_THROUGH_THE_CITY
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 213: CRESCENT_MOUNTAIN_INT_ENDING
        map_prop CRESCENT_MOUNTAIN_INT_ENDING
        title MT_CRESCENT
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap CRESCENT_MOUNTAIN_INT_BG1
        bg2_tilemap CRESCENT_MOUNTAIN_INT_BG2
        overlay MOUNTAINS_INT
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_INT
        bg_anim 0
        song KIDS_RUN_THROUGH_THE_CITY
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 214: MT_ZOZO_BRIDGE_DARILL_FLASHBACK
        map_prop MT_ZOZO_BRIDGE_DARILL_FLASHBACK
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap MT_ZOZO_BRIDGE_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg2_offset {9, 6}
        parallax FOG_PARALLAX
        bg1_size {64, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_EXT_2
        bg_anim 13
        end_map_prop

; ------------------------------------------------------------------------------

; 215: BLANK_FALCON_FLYING_OFF
        map_prop BLANK_FALCON_FLYING_OFF
        tile_prop AIRSHIP_EXT
        bg_gfx_1 AIRSHIP_3
        bg_gfx_2 AIRSHIP_4
        bg_gfx_3 AIRSHIP_5
        bg_gfx_4 AIRSHIP_4
        bg1_tileset AIRSHIP_EXT_BG1
        bg2_tileset AIRSHIP_EXT_BG2
        bg2_tilemap CLOUDS_PARALLAX_BG2
        overlay AIRSHIP_EXT
        parallax AIRSHIP
        bg1_size {32, 32}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 14
        pal AIRSHIP_EXT_1
        bg_anim 10
        size {31, 15}
        end_map_prop

; ------------------------------------------------------------------------------

; 216: ESPER_WORLD_DOORS_CLOSING
        map_prop ESPER_WORLD_DOORS_CLOSING
        battle_bg FOREST_WOB
        bg3_priority
        bg_gfx_1 FOREST_2
        bg_gfx_2 FOREST_1
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_INT_4
        bg3_gfx FOREST
        bg1_tileset FOREST_BG1
        bg2_tileset FOREST_BG2
        bg1_tilemap ESPER_WORLD_DOORS_BG1
        bg2_tilemap FOREST_PARALLAX_BG2
        bg3_tilemap ESPER_WORLD_DOORS_BG3
        bg2_offset {32, 0}
        bg3_offset {14, 0}
        bg1_size {32, 16}
        bg2_size {64, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal FOREST
        bg_anim 0
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 217: ESPER_WORLD_EXT
        map_prop ESPER_WORLD_EXT
        title ESPERVILLE
        flags WAVY_BG3
        bg3_priority
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap ESPER_WORLD_EXT_BG1
        bg2_tilemap ESPER_WORLD_EXT_BG2
        bg3_tilemap ESPER_WORLD_EXT_BG3
        overlay VILLAGE_EXT_1
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal VILLAGE_EXT_3
        bg_anim 7
        song ESPER_WORLD
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 218: ESPER_WORLD_CAVE_TO_EXIT
        map_prop ESPER_WORLD_CAVE_TO_EXIT
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap NARSHE_NORTH_EXT_BG1
        bg2_tilemap NARSHE_NORTH_EXT_BG2
        bg3_tilemap NARSHE_NORTH_EXT_BG3
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_INT
        bg_anim 0
        song ESPER_WORLD
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 219: ESPER_WORLD_INT
        map_prop ESPER_WORLD_INT
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 CAVES
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 CASTLE_INT_4
        bg_gfx_4 TOWN_EXT_1
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_FURNITURE
        bg2_tileset CAVES_FURNITURE
        bg1_tilemap ESPER_WORLD_INT_BG1
        bg2_tilemap ESPER_WORLD_INT_BG2
        bg3_tilemap ESPER_WORLD_INT_BG3
        overlay CAVES_FURNITURE
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_2
        bg_anim 11
        bg3_anim 4
        song ESPER_WORLD
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 220: SOUTH_FIGARO_DOCKS_UNUSED
        map_prop SOUTH_FIGARO_DOCKS_UNUSED
        tile_prop DOCKS
        bg_gfx_1 DOCKS_1
        bg_gfx_2 DOCKS_2
        bg_gfx_3 TOWN_EXT_5
        bg_gfx_4 DOCKS_3
        bg3_gfx TOWN_WATER
        bg1_tileset DOCKS_BG1
        bg2_tileset DOCKS_BG2
        bg1_tilemap SOUTH_FIGARO_DOCKS_BG1
        bg2_tilemap SOUTH_FIGARO_DOCKS_BG2
        bg3_tilemap SOUTH_FIGARO_DOCKS_BG3
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal DOCKS
        bg_anim 8
        song KIDS_RUN_THROUGH_THE_CITY
        size {15, 15}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 221: ZOZO_EXT
        map_prop ZOZO_EXT
        title ZOZO
        flags ENABLE_WARP
        battle_bg ZOZO
        bg3_priority
        tile_prop ZOZO
        enable_battles
        bg_gfx_1 ZOZO_EXT_1
        bg_gfx_2 ZOZO_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx RAIN
        bg1_tileset ZOZO_BG1
        bg2_tileset ZOZO_BG2
        bg1_tilemap ZOZO_EXT_BG1
        bg2_tilemap ZOZO_EXT_BG2
        bg3_tilemap ZOZO_EXT_BG3
        overlay ZOZO_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {16, 16}
        unknown_24 15
        pal ZOZO_EXT_1
        bg_anim 0
        bg3_anim 3
        song SLAM_SHUFFLE
        size {62, 64}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 222: MAP_222
        map_prop MAP_222
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 223: MAP_223
        map_prop MAP_223
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 224: MAP_224
        map_prop MAP_224
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 225: ZOZO_INT
        map_prop ZOZO_INT
        flags ENABLE_WARP
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ZOZO_INT_BG1
        bg2_tilemap ZOZO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal ZOZO_INT
        bg_anim 11
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 226: ZOZO_RAMUH
        map_prop ZOZO_RAMUH
        flags ENABLE_WARP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ZOZO_INT_BG1
        bg2_tilemap ZOZO_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal ZOZO_INT
        bg_anim 11
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 227: MAP_227
        map_prop MAP_227
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 228: MAP_228
        map_prop MAP_228
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 229: MAP_229
        map_prop MAP_229
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 230: MAP_230
        map_prop MAP_230
        song SLAM_SHUFFLE
        end_map_prop

; ------------------------------------------------------------------------------

; 231: OPERA_HOUSE_THEATER_WOR
        map_prop OPERA_HOUSE_THEATER_WOR
        flags SHOW_TIMER
        battle_bg OPERA_STAGE
        bg3_priority
        tile_prop OPERA_HOUSE
        bg_gfx_1 OPERA_2
        bg_gfx_2 OPERA_1
        bg_gfx_3 CASTLE_INT_1
        bg_gfx_4 CASTLE_INT_1
        bg1_tileset OPERA_HOUSE_BG1
        bg2_tileset OPERA_HOUSE_BG2
        bg1_tilemap OPERA_THEATER_BG1
        bg2_tilemap OPERA_THEATER_BG2
        overlay OPERA_HOUSE
        bg2_offset {0, 3}
        parallax OPERA_HOUSE
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal OPERA_1
        bg_anim 15
        song SPINACH_RAG
        size {32, 64}
        end_map_prop

; ------------------------------------------------------------------------------

; 232: OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA
        map_prop OPERA_HOUSE_BACKSTAGE_BEFORE_OPERA
        flags SHOW_TIMER
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 233: OPERA_HOUSE_STAGE_FIGHT_SCENE
        map_prop OPERA_HOUSE_STAGE_FIGHT_SCENE
        battle_bg OPERA_STAGE
        bg3_priority
        tile_prop OPERA_HOUSE
        bg_gfx_1 OPERA_2
        bg_gfx_2 OPERA_1
        bg_gfx_3 CASTLE_INT_1
        bg_gfx_4 CASTLE_INT_1
        bg1_tileset OPERA_HOUSE_BG1
        bg2_tileset OPERA_HOUSE_BG2
        bg1_tilemap OPERA_THEATER_BG1
        bg2_tilemap OPERA_THEATER_BG2
        overlay OPERA_HOUSE
        bg2_offset {0, 3}
        parallax OPERA_HOUSE
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal OPERA_1
        bg_anim 15
        song SPINACH_RAG
        size {32, 64}
        end_map_prop

; ------------------------------------------------------------------------------

; 234: OPERA_HOUSE_STAGE_INTRO
        map_prop OPERA_HOUSE_STAGE_INTRO
        battle_bg OPERA_CATWALK
        bg3_priority
        tile_prop OPERA_HOUSE
        bg_gfx_1 OPERA_2
        bg_gfx_2 OPERA_1
        bg_gfx_3 SEALED_GATE_1
        bg_gfx_4 SEALED_GATE_1
        bg1_tileset OPERA_HOUSE_BG1
        bg2_tileset OPERA_HOUSE_BG2
        bg1_tilemap OPERA_THEATER_BG1
        bg2_tilemap OPERA_THEATER_BG2
        overlay OPERA_HOUSE
        bg2_offset {0, 3}
        parallax OPERA_HOUSE
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal OPERA_2
        bg_anim 15
        song SPINACH_RAG
        size {32, 64}
        end_map_prop

; ------------------------------------------------------------------------------

; 235: OPERA_HOUSE_STAGE_CATWALK
        map_prop OPERA_HOUSE_STAGE_CATWALK
        flags SHOW_TIMER
        battle_bg OPERA_CATWALK
        bg3_priority
        tile_prop OPERA_HOUSE
        bg_gfx_1 OPERA_2
        bg_gfx_2 OPERA_1
        bg_gfx_3 CASTLE_INT_1
        bg_gfx_4 CASTLE_INT_1
        bg1_tileset OPERA_HOUSE_BG1
        bg2_tileset OPERA_HOUSE_BG2
        bg1_tilemap OPERA_THEATER_BG1
        bg2_tilemap OPERA_THEATER_BG2
        overlay OPERA_HOUSE
        bg2_offset {0, 9}
        parallax OPERA_HOUSE
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal OPERA_1
        bg_anim 15
        song SPINACH_RAG
        size {32, 64}
        end_map_prop

; ------------------------------------------------------------------------------

; 236: OPERA_HOUSE_CASTLE
        map_prop OPERA_HOUSE_CASTLE
        battle_bg OPERA_CATWALK
        bg3_priority
        tile_prop OPERA_LOBBY
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 WATERFALL_PARALLAX_2
        bg1_tileset FIGARO_CASTLE
        bg2_tileset WATERFALL_SKY_PARALLAX
        bg1_tilemap OPERA_STAGE_CASTLE_BG1
        bg2_tilemap OPERA_STAGE_SKY_PARALLAX_BG2
        bg2_offset {7, 6}
        parallax FOG_PARALLAX
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {16, 32}
        unknown_24 11
        pal FIGARO
        bg_anim 0
        song SPINACH_RAG
        size {15, 31}
        end_map_prop

; ------------------------------------------------------------------------------

; 237: OPERA_HOUSE_LOBBY
        map_prop OPERA_HOUSE_LOBBY
        title OPERA_HOUSE
        flags SHOW_TIMER
        battle_bg OPERA_CATWALK
        bg3_priority
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        song SPINACH_RAG
        end_map_prop

; ------------------------------------------------------------------------------

; 238: OPERA_HOUSE_BACKSTAGE_DURING_OPERA
        map_prop OPERA_HOUSE_BACKSTAGE_DURING_OPERA
        flags SHOW_TIMER
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap FIGARO_CASTLE_BASEMENT_BG1
        bg2_tilemap FIGARO_CASTLE_BASEMENT_BG2
        overlay CASTLE_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 0
        song SPINACH_RAG
        end_map_prop

; ------------------------------------------------------------------------------

; 239: OPERA_HOUSE_STAGE_LIGHTS_OUT
        map_prop OPERA_HOUSE_STAGE_LIGHTS_OUT
        flags SHOW_TIMER
        battle_bg OPERA_STAGE
        bg3_priority
        tile_prop OPERA_HOUSE
        bg_gfx_1 OPERA_2
        bg_gfx_2 OPERA_1
        bg_gfx_3 CASTLE_INT_1
        bg_gfx_4 CASTLE_INT_1
        bg1_tileset OPERA_HOUSE_BG1
        bg2_tileset OPERA_HOUSE_BG2
        bg1_tilemap OPERA_THEATER_BG1
        bg2_tilemap OPERA_THEATER_BG2
        overlay OPERA_HOUSE
        bg2_offset {0, 3}
        parallax OPERA_HOUSE
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal OPERA_1
        bg_anim 15
        song SPINACH_RAG
        size {32, 64}
        end_map_prop

; ------------------------------------------------------------------------------

; 240: VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE
        map_prop VECTOR_TOWN_EXT_AFTER_TRAIN_RIDE
        battle_bg TOWN_EXT
        bg3_priority
        tile_prop VECTOR
        enable_battles
        bg_gfx_1 VECTOR_EXT
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 FACTORY_4
        bg_gfx_4 TOWN_EXT_5
        bg1_tileset VECTOR_BG1
        bg2_tileset VECTOR_BG2
        bg1_tilemap VECTOR_EXT_BG1
        bg2_tilemap VECTOR_EXT_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal VECTOR
        bg_anim 16
        song SAVE_THEM
        size {63, 63}
        end_map_prop

; ------------------------------------------------------------------------------

; 241: VECTOR_UPPER_CASTLE_EXT_CRANES
        map_prop VECTOR_UPPER_CASTLE_EXT_CRANES
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_EXT
        bg_gfx_1 IMP_CASTLE_EXT_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 IMP_CASTLE_PARALLAX_1
        bg_gfx_4 IMP_CASTLE_PARALLAX_2
        bg1_tileset IMP_CASTLE_EXT_BG1
        bg2_tileset IMP_CASTLE_EXT_2_BG2
        bg1_tilemap VECTOR_UPPER_CASTLE_EXT_BG1
        bg2_tilemap VECTOR_UPPER_CASTLE_EXT_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal IMP_CASTLE_EXT
        bg_anim 16
        end_map_prop

; ------------------------------------------------------------------------------

; 242: VECTOR_TOWN_EXT
        map_prop VECTOR_TOWN_EXT
        title VECTOR
        flags ENABLE_WARP
        battle_bg TOWN_EXT
        bg3_priority
        tile_prop VECTOR
        bg_gfx_1 VECTOR_EXT
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 FACTORY_4
        bg_gfx_4 TOWN_EXT_5
        bg1_tileset VECTOR_BG1
        bg2_tileset VECTOR_BG2
        bg1_tilemap VECTOR_EXT_BG1
        bg2_tilemap VECTOR_EXT_BG2
        overlay VECTOR_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal VECTOR
        bg_anim 16
        song GESTAHL
        size {63, 63}
        end_map_prop

; ------------------------------------------------------------------------------

; 243: VECTOR_LOWER_CASTLE_EXT
        map_prop VECTOR_LOWER_CASTLE_EXT
        title IMPERIAL_CASTLE
        flags SHOW_TIMER
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_EXT
        bg_gfx_1 IMP_CASTLE_EXT_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 IMP_CASTLE_EXT_2
        bg_gfx_4 FACTORY_4
        bg1_tileset IMP_CASTLE_EXT_BG1
        bg2_tileset IMP_CASTLE_EXT_1_BG2
        bg1_tilemap VECTOR_LOWER_CASTLE_EXT_BG1
        bg2_tilemap VECTOR_LOWER_CASTLE_EXT_BG2
        overlay IMP_CASTLE_EXT
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal IMP_CASTLE_EXT
        bg_anim 16
        song GESTAHL
        size {31, 31}
        end_map_prop

; ------------------------------------------------------------------------------

; 244: VECTOR_UPPER_CASTLE_EXT
        map_prop VECTOR_UPPER_CASTLE_EXT
        flags SHOW_TIMER
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_EXT
        bg_gfx_1 IMP_CASTLE_EXT_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 IMP_CASTLE_PARALLAX_1
        bg_gfx_4 IMP_CASTLE_PARALLAX_2
        bg1_tileset IMP_CASTLE_EXT_BG1
        bg2_tileset IMP_CASTLE_EXT_2_BG2
        bg1_tilemap VECTOR_UPPER_CASTLE_EXT_BG1
        bg2_tilemap VECTOR_UPPER_CASTLE_EXT_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal IMP_CASTLE_EXT
        bg_anim 16
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 245: VECTOR_INN
        map_prop VECTOR_INN
        title INN
        flags ENABLE_WARP
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap VECTOR_TOWN_INT_BG1
        bg2_tilemap VECTOR_TOWN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 246: VECTOR_WEAPON_SHOP
        map_prop VECTOR_WEAPON_SHOP
        title WEAPON_SHOP
        flags ENABLE_WARP
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap VECTOR_TOWN_INT_BG1
        bg2_tilemap VECTOR_TOWN_INT_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 247: VECTOR_CAFE
        map_prop VECTOR_CAFE
        title CAFE
        flags ENABLE_WARP
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap VECTOR_TOWN_INT_BG1
        bg2_tilemap VECTOR_TOWN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 248: VECTOR_ARMOR_SHOP
        map_prop VECTOR_ARMOR_SHOP
        title ARMOR_SHOP
        flags ENABLE_WARP
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap VECTOR_TOWN_INT_BG1
        bg2_tilemap VECTOR_TOWN_INT_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 249: VECTOR_TINY_HOUSE
        map_prop VECTOR_TINY_HOUSE
        flags ENABLE_WARP
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap VECTOR_TOWN_INT_BG1
        bg2_tilemap VECTOR_TOWN_INT_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 250: VECTOR_CASTLE_INT
        map_prop VECTOR_CASTLE_INT
        flags SHOW_TIMER
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap VECTOR_CASTLE_INT_BG1
        bg2_tilemap VECTOR_CASTLE_INT_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 0
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 251: VECTOR_CASTLE_DINING_ROOM
        map_prop VECTOR_CASTLE_DINING_ROOM
        flags SHOW_TIMER
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap VECTOR_CASTLE_INT_BG1
        bg2_tilemap VECTOR_CASTLE_INT_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 0
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 252: VECTOR_CASTLE_BARRACKS
        map_prop VECTOR_CASTLE_BARRACKS
        flags SHOW_TIMER
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap VECTOR_CASTLE_INT_BG1
        bg2_tilemap VECTOR_CASTLE_INT_BG2
        overlay IMP_CASTLE_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 0
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 253: VECTOR_TOWN_EXT_ON_FIRE
        map_prop VECTOR_TOWN_EXT_ON_FIRE
        title VECTOR
        battle_bg TOWN_EXT
        bg3_priority
        tile_prop VECTOR
        bg_gfx_1 VECTOR_EXT
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 FACTORY_4
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx FIRE_WATER
        bg1_tileset VECTOR_BG1
        bg2_tileset VECTOR_BG2
        bg1_tilemap VECTOR_FIRE_BG1
        bg2_tilemap VECTOR_FIRE_BG2
        bg3_tilemap VECTOR_TOWN_ON_FIRE_BG3
        overlay VECTOR_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal VECTOR
        bg_anim 16
        bg3_anim 2
        song GESTAHL
        size {63, 63}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 254: MAP_254
        map_prop MAP_254
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal MAGITEK_FACTORY
        bg_anim 14
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 255: MAP_255
        map_prop MAP_255
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 14
        end_map_prop

; ------------------------------------------------------------------------------

; 256: MAP_256
        map_prop MAP_256
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_MISC_ROOMS_BG1
        bg2_tilemap KEFKAS_TOWER_MISC_ROOMS_BG2
        overlay KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal KEFKAS_TOWER_1
        bg_anim 18
        end_map_prop

; ------------------------------------------------------------------------------

; 257: MAP_257
        map_prop MAP_257
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_EXT
        bg_gfx_1 IMP_CASTLE_EXT_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 IMP_CASTLE_EXT_2
        bg_gfx_4 FACTORY_4
        bg1_tileset IMP_CASTLE_EXT_BG1
        bg2_tileset IMP_CASTLE_EXT_1_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_EXT
        bg_anim 16
        end_map_prop

; ------------------------------------------------------------------------------

; 258: MAP_258
        map_prop MAP_258
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_EXT
        bg_gfx_1 IMP_CASTLE_EXT_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 IMP_CASTLE_EXT_2
        bg_gfx_4 FACTORY_4
        bg1_tileset IMP_CASTLE_EXT_BG1
        bg2_tileset IMP_CASTLE_EXT_1_BG2
        bg1_tilemap KEFKAS_TOWER_ENDING_1_BG1
        bg2_tilemap KEFKAS_TOWER_ENDING_1_BG2
        bg2_offset {0, 5}
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal IMP_CASTLE_EXT
        bg_anim 16
        end_map_prop

; ------------------------------------------------------------------------------

; 259: MAP_259
        map_prop MAP_259
        bg3_priority
        tile_prop KEFKAS_TOWER_2
        window_mask KEFKAS_TOWER_SPOTLIGHT
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset KEFKAS_TOWER_BG2
        bg2_tileset KEFKAS_TOWER_BG1
        bg1_tilemap KEFKAS_TOWER_AIRSHIP_BG1
        bg2_tilemap KEFKAS_TOWER_AIRSHIP_BG2
        bg3_tilemap KEFKAS_TOWER_AIRSHIP_BG3
        bg3_offset {0, 8}
        bg1_size {16, 16}
        bg2_size {32, 16}
        bg3_size {16, 16}
        unknown_24 7
        pal KEFKAS_TOWER_1
        bg_anim 0
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 260: MAP_260
        map_prop MAP_260
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_EXT
        bg_gfx_1 IMP_CASTLE_EXT_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 IMP_CASTLE_EXT_2
        bg_gfx_4 FACTORY_4
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset IMP_CASTLE_EXT_BG1
        bg2_tileset IMP_CASTLE_EXT_1_BG2
        bg1_tilemap KEFKAS_TOWER_ENDING_2_BG1
        bg2_tilemap KEFKAS_TOWER_ENDING_2_BG2
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal IMP_CASTLE_EXT
        bg_anim 16
        end_map_prop

; ------------------------------------------------------------------------------

; 261: MAP_261
        map_prop MAP_261
        tile_prop KEFKAS_TOWER_1
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_4
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_EXT_BG1
        bg2_tilemap KEFKAS_TOWER_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        parallax KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {32, 32}
        unknown_24 7
        pal KEFKAS_TOWER_1
        bg_anim 18
        end_map_prop

; ------------------------------------------------------------------------------

; 262: MAGITEK_FACTORY_UPPER
        map_prop MAGITEK_FACTORY_UPPER
        title MAGITEK_FACTORY
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_FACTORY
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_4
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_FACTORY_BG1
        bg2_tileset MAGITEK_FACTORY_BG2
        bg1_tilemap MAGITEK_FACTORY_UPPER_BG1
        bg2_tilemap MAGITEK_FACTORY_UPPER_BG2
        bg3_tilemap MAGITEK_FACTORY_UPPER_BG3
        overlay MAGITEK_FACTORY
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        size {32, 64}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 263: MAGITEK_FACTORY_LOWER
        map_prop MAGITEK_FACTORY_LOWER
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_FACTORY
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_4
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_FACTORY_BG1
        bg2_tileset MAGITEK_FACTORY_BG2
        bg1_tilemap MAGITEK_FACTORY_LOWER_BG1
        bg2_tilemap MAGITEK_FACTORY_LOWER_BG2
        bg3_tilemap MAGITEK_FACTORY_LOWER_BG3
        overlay MAGITEK_FACTORY
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        size {64, 64}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 264: MAGITEK_FACTORY_GARBAGE_ROOM
        map_prop MAGITEK_FACTORY_GARBAGE_ROOM
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_2
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_6
        bg1_tileset MAGITEK_LAB_2_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 265: MAGITEK_FACTORY_UNUSED
        map_prop MAGITEK_FACTORY_UNUSED
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_FACTORY
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg1_tileset MAGITEK_FACTORY_BG1
        bg2_tileset MAGITEK_FACTORY_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        overlay MAGITEK_FACTORY
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        end_map_prop

; ------------------------------------------------------------------------------

; 266: MAGITEK_RESEARCH_FACILITY_ELEVATOR
        map_prop MAGITEK_RESEARCH_FACILITY_ELEVATOR
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_FACTORY
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_4
        bg1_tileset MAGITEK_FACTORY_BG1
        bg2_tileset MAGITEK_FACTORY_BG2
        bg1_tilemap MAGITEK_ELEVATOR_BG1
        bg2_tilemap MAGITEK_ELEVATOR_BG2
        overlay MAGITEK_FACTORY
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        end_map_prop

; ------------------------------------------------------------------------------

; 267: KEFKAS_TOWER_STAIRWAY_UNUSED
        map_prop KEFKAS_TOWER_STAIRWAY_UNUSED
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_TUBES
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg3_tilemap MAGITEK_TUBE_ROOM_BG3
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 268: KEFKAS_TOWER_TUBE_ROOM_ENDING
        map_prop KEFKAS_TOWER_TUBE_ROOM_ENDING
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_TUBES
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg3_tilemap MAGITEK_LAB_BROKEN_TUBES_BG3
        bg3_offset {-8, -23}
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {32, 32}
        unknown_24 7
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 269: MAGITEK_RESEARCH_FACILITY_STAIRWAY
        map_prop MAGITEK_RESEARCH_FACILITY_STAIRWAY
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_TUBES
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg3_tilemap MAGITEK_TUBE_ROOM_BG3
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 270: MAGITEK_FACTORY_SAVE_POINT
        map_prop MAGITEK_FACTORY_SAVE_POINT
        flags ENABLE_WARP
        battle_bg MAGITEK_LAB
        bg3_priority
        tile_prop MAGITEK_LAB_1
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        end_map_prop

; ------------------------------------------------------------------------------

; 271: MAGITEK_RESEARCH_FACILITY_TUBE_ROOM
        map_prop MAGITEK_RESEARCH_FACILITY_TUBE_ROOM
        title MAGITEK_RES_FACILITY
        flags ENABLE_WARP
        battle_bg MAGITEK_LAB
        bg3_priority
        tile_prop MAGITEK_LAB_1
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_TUBES
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg3_tilemap MAGITEK_TUBE_ROOM_BG3
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 272: MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM
        map_prop MAGITEK_RESEARCH_FACILITY_TRAIN_ROOM
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        size {15, 0}
        end_map_prop

; ------------------------------------------------------------------------------

; 273: MAGITEK_RESEARCH_FACILITY_NUMBER_024
        map_prop MAGITEK_RESEARCH_FACILITY_NUMBER_024
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song DEVILS_LAB
        end_map_prop

; ------------------------------------------------------------------------------

; 274: MAGITEK_RESEARCH_FACILITY_ESPER_ROOM
        map_prop MAGITEK_RESEARCH_FACILITY_ESPER_ROOM
        battle_bg MAGITEK_LAB
        bg3_priority
        tile_prop MAGITEK_LAB_1
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_TUBES
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_ESPER_ROOM_BG1
        bg2_tilemap MAGITEK_ESPER_ROOM_BG2
        bg3_tilemap MAGITEK_ESPER_ROOM_BG3
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal MAGITEK_FACTORY
        bg_anim 14
        song ESPER_WORLD
        size {24, 28}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 275: MAP_275
        map_prop MAP_275
        title BASEMENT_3
        battle_bg FIRE_CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CLOUDS
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap CAVE_IN_THE_VELDT_BG1
        bg2_tilemap CAVE_IN_THE_VELDT_BG2
        bg3_tilemap KEFKAS_TOWER_EXT_BG1
        overlay CAVES
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal CAVES_4
        bg_anim 0
        song DEVILS_LAB
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 276: GOGOS_CAVE_FIRST_3_ROOMS
        map_prop GOGOS_CAVE_FIRST_3_ROOMS
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        enable_battles
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap GOGOS_CAVE_BG1
        bg2_tilemap GOGOS_CAVE_BG2
        bg3_tilemap GOGOS_CAVE_BG3
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 7
        pal MOUNTAINS_INT
        bg_anim 0
        song GOGO
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 277: GOGOS_CAVE_SHORT_TUNNEL
        map_prop GOGOS_CAVE_SHORT_TUNNEL
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        enable_battles
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap SOUTH_FIGARO_BASEMENT_BG1
        bg2_tilemap SOUTH_FIGARO_BASEMENT_BG2
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 7
        pal MOUNTAINS_INT
        bg_anim 0
        song GOGO
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 278: GOGOS_CAVE_GOGOS_ROOM
        map_prop GOGOS_CAVE_GOGOS_ROOM
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        enable_battles
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap GOGOS_ROOM_BG1
        bg2_tilemap GOGOS_ROOM_BG2
        bg3_tilemap GOGOS_ROOM_BG3
        overlay MOUNTAINS_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal MOUNTAINS_INT
        bg_anim 0
        song GOGO
        size {15, 14}
        color_math 3
        end_map_prop

; ------------------------------------------------------------------------------

; 279: GOGOS_CAVE_SAVE_POINT
        map_prop GOGOS_CAVE_SAVE_POINT
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap GOGOS_CAVE_BG1
        bg2_tilemap GOGOS_CAVE_BG2
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 7
        pal MOUNTAINS_INT
        bg_anim 0
        song GOGO
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 280: GOGOS_CAVE_LAST_2_ROOMS
        map_prop GOGOS_CAVE_LAST_2_ROOMS
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap GOGOS_CAVE_BG1
        bg2_tilemap GOGOS_CAVE_BG2
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 7
        pal MOUNTAINS_INT
        bg_anim 0
        song GOGO
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 281: UMAROS_CAVE_OTHER_CAVES
        map_prop UMAROS_CAVE_OTHER_CAVES
        flags ENABLE_WARP
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap UMAROS_CAVE_BG1
        bg2_tilemap UMAROS_CAVE_BG2
        bg3_tilemap UMAROS_CAVE_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song UMARO
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 282: UMAROS_CAVE_SECOND_CAVE
        map_prop UMAROS_CAVE_SECOND_CAVE
        flags ENABLE_WARP
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap UMAROS_CAVE_BG1
        bg2_tilemap UMAROS_CAVE_BG2
        bg3_tilemap UMAROS_CAVE_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song UMARO
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 283: UMAROS_CAVE_UMAROS_ROOM
        map_prop UMAROS_CAVE_UMAROS_ROOM
        flags ENABLE_WARP
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap UMAROS_CAVE_BG1
        bg2_tilemap UMAROS_CAVE_BG2
        bg3_tilemap UMAROS_CAVE_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song UMARO
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 284: MARANDA_EXT
        map_prop MARANDA_EXT
        title MARANDA
        flags WAVY_BG3
        bg3_priority
        tile_prop DESTROYED_TOWN
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_8
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx TOWN_WATER
        bg1_tileset DESTROYED_TOWN_BG1
        bg2_tileset DESTROYED_TOWN_BG2
        bg1_tilemap MARANDA_EXT_BG1
        bg2_tilemap MARANDA_EXT_BG2
        bg3_tilemap MARANDA_EXT_BG3
        overlay DESTROYED_TOWN
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal TOWN_EXT_1
        bg_anim 0
        size {31, 31}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 285: DOMA_CASTLE_EXT_WOB
        map_prop DOMA_CASTLE_EXT_WOB
        title DOMA_CASTLE
        battle_bg CASTLE_EXT
        bg3_priority
        tile_prop DOMA_CASTLE
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_5
        bg_gfx_3 CASTLE_EXT_4
        bg_gfx_4 CASTLE_EXT_2
        bg1_tileset DOMA_CASTLE_BG1
        bg2_tileset DOMA_CASTLE_BG2
        bg1_tilemap DOMA_CASTLE_EXT_BG1
        bg2_tilemap DOMA_CASTLE_EXT_BG2
        overlay DOMA_EXT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal DOMA
        pal_anim 6
        bg_anim 6
        song CYAN
        size {63, 63}
        end_map_prop

; ------------------------------------------------------------------------------

; 286: MAP_286
        map_prop MAP_286
        song UNDER_MARTIAL_LAW
        end_map_prop

; ------------------------------------------------------------------------------

; 287: KEFKAS_TOWER_AFTER_GUARDIAN
        map_prop KEFKAS_TOWER_AFTER_GUARDIAN
        flags ENABLE_WARP
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        enable_battles
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_MISC_ROOMS_BG1
        bg2_tilemap KEFKAS_TOWER_MISC_ROOMS_BG2
        overlay KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal KEFKAS_TOWER_1
        pal_anim 9
        bg_anim 18
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 288: MARANDA_INN
        map_prop MARANDA_INN
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NIKEAH_INT_BG1
        bg2_tilemap NIKEAH_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 289: MARANDA_WEAPON_SHOP
        map_prop MARANDA_WEAPON_SHOP
        title WEAPON_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 290: MARANDA_ARMOR_SHOP
        map_prop MARANDA_ARMOR_SHOP
        title ARMOR_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 291: KEFKAS_TOWER_GUARDIAN
        map_prop KEFKAS_TOWER_GUARDIAN
        flags ENABLE_WARP
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        enable_battles
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 14
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 292: KEFKAS_TOWER_SMALL_SWITCH
        map_prop KEFKAS_TOWER_SMALL_SWITCH
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg3_tilemap KEFKAS_TOWER_CASTLE_BG3
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal MAGITEK_FACTORY
        bg_anim 14
        song LAST_DUNGEON
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 293: KEFKAS_TOWER_AFTER_INFERNO
        map_prop KEFKAS_TOWER_AFTER_INFERNO
        flags ENABLE_WARP
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        enable_battles
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_MISC_ROOMS_BG1
        bg2_tilemap KEFKAS_TOWER_MISC_ROOMS_BG2
        overlay KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal KEFKAS_TOWER_1
        pal_anim 9
        bg_anim 18
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 294: KEFKAS_TOWER_BEFORE_GOLD_DRAGON
        map_prop KEFKAS_TOWER_BEFORE_GOLD_DRAGON
        flags ENABLE_WARP
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        enable_battles
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_MISC_ROOMS_BG1
        bg2_tilemap KEFKAS_TOWER_MISC_ROOMS_BG2
        overlay KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal KEFKAS_TOWER_1
        pal_anim 9
        bg_anim 18
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 295: KEFKAS_TOWER_BEFORE_TUBE_ROOM
        map_prop KEFKAS_TOWER_BEFORE_TUBE_ROOM
        flags ENABLE_WARP
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        enable_battles
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_MISC_ROOMS_BG1
        bg2_tilemap KEFKAS_TOWER_MISC_ROOMS_BG2
        overlay KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal KEFKAS_TOWER_1
        pal_anim 9
        bg_anim 18
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 296: KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS
        map_prop KEFKAS_TOWER_INFERNOS_ROOM_UPSTAIRS
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_FACTORY
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_4
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_FACTORY_BG1
        bg2_tileset MAGITEK_FACTORY_BG2
        bg1_tilemap KEFKAS_TOWER_FACTORY_BG1
        bg2_tilemap KEFKAS_TOWER_FACTORY_BG2
        bg3_tilemap KEFKAS_TOWER_FACTORY_BG3
        overlay MAGITEK_FACTORY
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song LAST_DUNGEON
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 297: DARILLS_TOMB_ENTRANCE
        map_prop DARILLS_TOMB_ENTRANCE
        bg3_priority
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap DARILLS_TOMB_ENTRANCE_BG1
        bg2_tilemap DARILLS_TOMB_ENTRANCE_BG2
        overlay VILLAGE_EXT_2
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 7
        song PHANTOM_FOREST
        size {15, 14}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 298: DARILLS_TOMB_FIRST_ROOM
        map_prop DARILLS_TOMB_FIRST_ROOM
        title DARILLS_TOMB_B1
        flags {ENABLE_WARP, WAVY_BG3}
        battle_bg DARILLS_TOMB
        bg3_priority
        tile_prop DARILLS_TOMB
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 DARILLS_TOMB_1
        bg_gfx_3 DARILLS_TOMB_2
        bg_gfx_4 CASTLE_INT_3
        bg3_gfx DARILLS_TOMB
        bg1_tileset DARILLS_TOMB_BG1
        bg2_tileset DARILLS_TOMB_BG2
        bg1_tilemap DARILLS_TOMB_BG1
        bg2_tilemap DARILLS_TOMB_BG2
        bg3_tilemap DARILLS_TOMB_BG3
        overlay DARILLS_TOMB
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal DARILLS_TOMB_1
        pal_anim 10
        bg_anim 11
        song PHANTOM_FOREST
        color_math 15
        end_map_prop

; ------------------------------------------------------------------------------

; 299: DARILLS_TOMB_UPSTAIRS
        map_prop DARILLS_TOMB_UPSTAIRS
        title BASEMENT_2
        flags {ENABLE_WARP, WAVY_BG3}
        battle_bg DARILLS_TOMB
        bg3_priority
        tile_prop DARILLS_TOMB
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 DARILLS_TOMB_1
        bg_gfx_3 DARILLS_TOMB_2
        bg_gfx_4 CASTLE_INT_3
        bg3_gfx DARILLS_TOMB
        bg1_tileset DARILLS_TOMB_BG1
        bg2_tileset DARILLS_TOMB_BG2
        bg1_tilemap DARILLS_TOMB_BG1
        bg2_tilemap DARILLS_TOMB_BG2
        bg3_tilemap DARILLS_TOMB_BG3
        overlay DARILLS_TOMB
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal DARILLS_TOMB_1
        pal_anim 10
        bg_anim 11
        song PHANTOM_FOREST
        color_math 8
        end_map_prop

; ------------------------------------------------------------------------------

; 300: DARILLS_TOMB_DOWNSTAIRS
        map_prop DARILLS_TOMB_DOWNSTAIRS
        title BASEMENT_3
        flags {ENABLE_WARP, WAVY_BG3}
        battle_bg DARILLS_TOMB
        bg3_priority
        tile_prop DARILLS_TOMB
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 DARILLS_TOMB_1
        bg_gfx_3 DARILLS_TOMB_2
        bg_gfx_4 CASTLE_INT_3
        bg3_gfx DARILLS_TOMB
        bg1_tileset DARILLS_TOMB_BG1
        bg2_tileset DARILLS_TOMB_BG2
        bg1_tilemap DARILLS_TOMB_BG1
        bg2_tilemap DARILLS_TOMB_BG2
        bg3_tilemap DARILLS_TOMB_BG3
        overlay DARILLS_TOMB
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal DARILLS_TOMB_1
        pal_anim 10
        bg_anim 11
        song PHANTOM_FOREST
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 301: DARILLS_TOMB_STAIRWAY
        map_prop DARILLS_TOMB_STAIRWAY
        title BASEMENT_2
        flags WAVY_BG3
        battle_bg DARILLS_TOMB
        bg3_priority
        tile_prop DARILLS_TOMB
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 DARILLS_TOMB_1
        bg_gfx_3 DARILLS_TOMB_2
        bg_gfx_4 CASTLE_INT_3
        bg3_gfx DARILLS_TOMB
        bg1_tileset DARILLS_TOMB_BG1
        bg2_tileset DARILLS_TOMB_BG2
        bg1_tilemap DARILLS_TOMB_STAIRWAY_BG1
        bg2_tilemap DARILLS_TOMB_STAIRWAY_BG2
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal DARILLS_TOMB_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 302: THAMASA_EXT_ENDING
        map_prop THAMASA_EXT_ENDING
        title THAMASA
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap THAMASA_EXT_BG1
        bg2_tilemap THAMASA_EXT_BG2
        overlay VILLAGE_EXT_2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 0
        size {63, 48}
        end_map_prop

; ------------------------------------------------------------------------------

; 303: KEFKAS_TOWER_2_CONVEYERS
        map_prop KEFKAS_TOWER_2_CONVEYERS
        flags ENABLE_WARP
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        enable_battles
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_MISC_ROOMS_BG1
        bg2_tilemap KEFKAS_TOWER_MISC_ROOMS_BG2
        overlay KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal KEFKAS_TOWER_1
        pal_anim 9
        bg_anim 18
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 304: KEFKAS_TOWER_FIXED_DICE_ROOM
        map_prop KEFKAS_TOWER_FIXED_DICE_ROOM
        flags ENABLE_WARP
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        enable_battles
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 14
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 305: TZEN_EXT_WOR
        map_prop TZEN_EXT_WOR
        title TZEN
        flags SHOW_TIMER
        tile_prop DESTROYED_TOWN
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_8
        bg_gfx_4 TOWN_EXT_5
        bg1_tileset DESTROYED_TOWN_BG1
        bg2_tileset DESTROYED_TOWN_BG2
        bg1_tilemap TZEN_EXT_BG1
        bg2_tilemap TZEN_EXT_BG2
        overlay DESTROYED_TOWN
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal TOWN_EXT_2
        bg_anim 0
        song DAY_AFTER
        size {31, 32}
        end_map_prop

; ------------------------------------------------------------------------------

; 306: TZEN_EXT_WOB
        map_prop TZEN_EXT_WOB
        title TZEN
        flags SHOW_TIMER
        tile_prop DESTROYED_TOWN
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_8
        bg_gfx_4 TOWN_EXT_5
        bg1_tileset DESTROYED_TOWN_BG1
        bg2_tileset DESTROYED_TOWN_BG2
        bg1_tilemap TZEN_EXT_BG1
        bg2_tilemap TZEN_EXT_BG2
        overlay DESTROYED_TOWN
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal TOWN_EXT_1
        bg_anim 0
        size {31, 32}
        end_map_prop

; ------------------------------------------------------------------------------

; 307: TZEN_ITEM_SHOP
        map_prop TZEN_ITEM_SHOP
        title ITEM_SHOP
        flags SHOW_TIMER
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 308: TZEN_INN
        map_prop TZEN_INN
        title INN
        flags SHOW_TIMER
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 309: TZEN_WEAPON_SHOP
        map_prop TZEN_WEAPON_SHOP
        title WEAPON_SHOP
        flags SHOW_TIMER
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 310: TZEN_ARMOR_SHOP
        map_prop TZEN_ARMOR_SHOP
        title ARMOR_SHOP
        flags SHOW_TIMER
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap JIDOOR_INT_BG1
        bg2_tilemap JIDOOR_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 311: TZEN_COLLAPSING_HOUSE
        map_prop TZEN_COLLAPSING_HOUSE
        flags SHOW_TIMER
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 312: TZEN_RELIC_SHOP
        map_prop TZEN_RELIC_SHOP
        title RELICS
        flags SHOW_TIMER
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 313: PHOENIX_CAVE_DOWNSTAIRS
        map_prop PHOENIX_CAVE_DOWNSTAIRS
        flags WAVY_BG3
        battle_bg FIRE_CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CLOUDS
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap PHOENIX_CAVE_DOWNSTAIRS_BG1
        bg2_tilemap PHOENIX_CAVE_DOWNSTAIRS_BG2
        bg3_tilemap SMALL_FOG_PARALLAX_BG3
        overlay CAVES
        parallax SLOW_FOG
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {16, 16}
        unknown_24 15
        pal CAVES_4
        pal_anim 2
        bg_anim 0
        song ESPER_WORLD
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 314: PHOENIX_CAVE_DOWNSTAIRS_UNUSED
        map_prop PHOENIX_CAVE_DOWNSTAIRS_UNUSED
        battle_bg FIRE_CAVES
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CLOUDS
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap PHOENIX_CAVE_DOWNSTAIRS_BG1
        bg2_tilemap PHOENIX_CAVE_DOWNSTAIRS_BG2
        bg3_tilemap SMALL_FOG_PARALLAX_BG3
        overlay CAVES
        parallax SLOW_FOG
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {16, 16}
        unknown_24 15
        pal CAVES_4
        pal_anim 2
        bg_anim 0
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 315: PHOENIX_CAVE_UPSTAIRS
        map_prop PHOENIX_CAVE_UPSTAIRS
        title PHOENIX_CAVE
        flags WAVY_BG3
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap PHOENIX_CAVE_UPSTAIRS_BG1
        bg2_tilemap PHOENIX_CAVE_UPSTAIRS_BG2
        bg3_tilemap PHOENIX_CAVE_UPSTAIRS_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        song ESPER_WORLD
        color_math 3
        end_map_prop

; ------------------------------------------------------------------------------

; 316: PHOENIX_CAVE_UPSTAIRS_UNUSED
        map_prop PHOENIX_CAVE_UPSTAIRS_UNUSED
        flags WAVY_BG3
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_ICE_WATER
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap PHOENIX_CAVE_UPSTAIRS_BG1
        bg2_tilemap PHOENIX_CAVE_UPSTAIRS_BG2
        bg3_tilemap PHOENIX_CAVE_UPSTAIRS_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        pal_anim 2
        bg_anim 0
        color_math 3
        end_map_prop

; ------------------------------------------------------------------------------

; 317: CYANS_DREAM_3_STOOGES
        map_prop CYANS_DREAM_3_STOOGES
        flags WAVY_BG2
        battle_bg CYANS_DREAM
        bg3_priority
        tile_prop CYANS_DREAM
        enable_battles
        bg_gfx_1 CYANS_DREAM
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset CYANS_DREAM
        bg2_tileset CYANS_DREAM
        bg1_tilemap CYANS_DREAM_3_STOOGES_BG1
        bg2_tilemap CYANS_DREAM_3_STOOGES_BG2
        bg1_size {64, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 3
        pal CYANS_DREAM
        pal_anim 2
        bg_anim 0
        song PHANTOM_FOREST
        color_math 6
        end_map_prop

; ------------------------------------------------------------------------------

; 318: PHOENIX_CAVE_ENTRANCE
        map_prop PHOENIX_CAVE_ENTRANCE
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_EXT_BG2
        bg1_tilemap MT_ZOZO_CLIFF_1_BG1
        bg2_tilemap MT_ZOZO_CLIFF_1_BG2
        overlay MOUNTAINS_EXT_1
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal MOUNTAINS_EXT_1
        bg_anim 0
        song WIND
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 319: CYANS_DREAM_CLIFFS
        map_prop CYANS_DREAM_CLIFFS
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap CYANS_DREAM_CLIFFS_BG1
        bg2_tilemap CYANS_DREAM_CLIFFS_BG2
        overlay CAVES
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 320: CYANS_DREAM_CAVES
        map_prop CYANS_DREAM_CAVES
        battle_bg NARSHE_CAVES_2
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap CYANS_DREAM_CAVES_BG1
        bg2_tilemap CYANS_DREAM_CAVES_BG2
        bg3_tilemap CYANS_DREAM_CAVES_BG3
        overlay CAVES
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal CAVES_3
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 321: PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM
        map_prop PHANTOM_TRAIN_3RD_TRAIN_CAR_CYANS_DREAM
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        enable_battles
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap CYANS_DREAM_TRAIN_CAR_3_BG1
        bg2_tilemap CYANS_DREAM_TRAIN_CAR_3_BG2
        overlay TRAIN_INT
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {31, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 322: PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM
        map_prop PHANTOM_TRAIN_1ST_TRAIN_CAR_CYANS_DREAM
        battle_bg TRAIN_INT
        bg3_priority
        tile_prop TRAIN_INT
        enable_battles
        bg_gfx_1 TRAIN_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset TRAIN_INT_BG1
        bg2_tileset TRAIN_INT_BG2
        bg1_tilemap PHANTOM_TRAIN_SEATING_BG1
        bg2_tilemap PHANTOM_TRAIN_SEATING_BG2
        overlay TRAIN_INT
        bg1_size {32, 16}
        bg2_size {32, 16}
        bg3_size {32, 16}
        unknown_24 7
        pal TRAIN_INT
        bg_anim 0
        song PHANTOM_TRAIN
        size {31, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 323: ALBROOK_EXT_WOB
        map_prop ALBROOK_EXT_WOB
        title ALBROOK
        flags WAVY_BG3
        bg3_priority
        tile_prop DESTROYED_TOWN
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_8
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx TOWN_WATER
        bg1_tileset DESTROYED_TOWN_BG1
        bg2_tileset DESTROYED_TOWN_BG2
        bg1_tilemap ALBROOK_EXT_BG1
        bg2_tilemap ALBROOK_EXT_BG2
        bg3_tilemap ALBROOK_EXT_BG3
        overlay DESTROYED_TOWN
        bg1_size {64, 32}
        bg2_size {64, 32}
        bg3_size {64, 32}
        unknown_24 7
        pal TOWN_EXT_1
        bg_anim 0
        size {60, 29}
        color_math 8
        end_map_prop

; ------------------------------------------------------------------------------

; 324: ALBROOK_EXT_WOR
        map_prop ALBROOK_EXT_WOR
        title ALBROOK
        flags WAVY_BG3
        bg3_priority
        tile_prop DESTROYED_TOWN
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_8
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx TOWN_WATER
        bg1_tileset DESTROYED_TOWN_BG1
        bg2_tileset DESTROYED_TOWN_BG2
        bg1_tilemap ALBROOK_EXT_BG1
        bg2_tilemap ALBROOK_EXT_BG2
        bg3_tilemap ALBROOK_EXT_BG3
        overlay DESTROYED_TOWN
        bg1_size {64, 32}
        bg2_size {64, 32}
        bg3_size {64, 32}
        unknown_24 7
        pal TOWN_EXT_2
        bg_anim 0
        song DAY_AFTER
        size {60, 29}
        color_math 8
        end_map_prop

; ------------------------------------------------------------------------------

; 325: ALBROOK_INN
        map_prop ALBROOK_INN
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 326: ALBROOK_WEAPON_SHOP
        map_prop ALBROOK_WEAPON_SHOP
        title WEAPON_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 327: ALBROOK_ARMOR_SHOP
        map_prop ALBROOK_ARMOR_SHOP
        title ARMOR_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 328: ALBROOK_ITEM_SHOP
        map_prop ALBROOK_ITEM_SHOP
        title ITEM_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 329: KEFKAS_TOWER_FALL_AFTER_ATMA
        map_prop KEFKAS_TOWER_FALL_AFTER_ATMA
        flags ENABLE_WARP
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_EXT
        enable_battles
        bg_gfx_1 IMP_CASTLE_EXT_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 IMP_CASTLE_EXT_2
        bg_gfx_4 FACTORY_4
        bg1_tileset IMP_CASTLE_EXT_BG1
        bg2_tileset IMP_CASTLE_EXT_1_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_EXT
        bg_anim 16
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 330: ALBROOK_CAFE_RELIC_SHOP
        map_prop ALBROOK_CAFE_RELIC_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_1
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 331: KEFKAS_TOWER_ATMAS_ROOM
        map_prop KEFKAS_TOWER_ATMAS_ROOM
        flags ENABLE_WARP
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        enable_battles
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap VECTOR_CASTLE_INT_BG1
        bg2_tilemap VECTOR_CASTLE_INT_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 0
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 332: ALBROOK_DOCKS
        map_prop ALBROOK_DOCKS
        flags WAVY_BG3
        bg3_priority
        tile_prop DOCKS
        bg_gfx_1 DOCKS_1
        bg_gfx_2 DOCKS_2
        bg_gfx_3 TOWN_EXT_5
        bg_gfx_4 DOCKS_3
        bg3_gfx TOWN_WATER
        bg1_tileset DOCKS_BG1
        bg2_tileset DOCKS_BG2
        bg1_tilemap ALBROOK_DOCKS_BG1
        bg2_tilemap ALBROOK_DOCKS_BG2
        bg3_tilemap ALBROOK_DOCKS_BG3
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal DOCKS
        bg_anim 8
        size {32, 32}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 333: MAP_333
        map_prop MAP_333
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_FACTORY
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_4
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_FACTORY_BG1
        bg2_tileset MAGITEK_FACTORY_BG2
        bg1_tilemap KEFKAS_TOWER_FACTORY_BG3
        bg2_tilemap MAGITEK_LAB_BROKEN_TUBES_BG3
        bg3_tilemap MAP_333_BG3
        overlay MAGITEK_FACTORY
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal MAGITEK_FACTORY
        bg_anim 14
        song LAST_DUNGEON
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 334: KEFKAS_TOWER_EXT
        map_prop KEFKAS_TOWER_EXT
        flags {ENABLE_WARP, ENABLE_SPOTLIGHTS}
        battle_bg KEFKAS_TOWER_EXT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        enable_battles
        window_mask KEFKAS_TOWER_SPOTLIGHT
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_4
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_EXT_BG1
        bg2_tilemap KEFKAS_TOWER_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        parallax KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {32, 32}
        unknown_24 7
        pal KEFKAS_TOWER_1
        pal_anim 9
        bg_anim 18
        song LAST_DUNGEON
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 335: KEFKAS_TOWER_GOLD_DRAGONS_ROOM
        map_prop KEFKAS_TOWER_GOLD_DRAGONS_ROOM
        flags ENABLE_WARP
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        enable_battles
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg3_tilemap KEFKAS_TOWER_CASTLE_BG3
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 14
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 336: KEFKAS_TOWER_TOP_WITH_COINS
        map_prop KEFKAS_TOWER_TOP_WITH_COINS
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        window_mask KEFKAS_TOWER_SPOTLIGHT
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 WATERFALL_PARALLAX_1
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG2
        bg2_tileset KEFKAS_TOWER_PARALLAX
        bg1_tilemap KEFKAS_TOWER_TOP_BG1
        bg2_tilemap KEFKAS_TOWER_TOP_PARALLAX_BG2
        bg3_tilemap SMALL_FOG_PARALLAX_BG3
        bg2_offset {7, 3}
        parallax KEFKAS_TOWER_TOP
        bg1_size {32, 32}
        bg2_size {16, 32}
        bg3_size {16, 16}
        unknown_24 7
        pal KEFKAS_TOWER_1
        bg_anim 18
        song FANATICS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 337: KEFKAS_TOWER_LOWER_SWITCH_ROOM
        map_prop KEFKAS_TOWER_LOWER_SWITCH_ROOM
        flags ENABLE_WARP
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_EXT
        bg_gfx_1 IMP_CASTLE_EXT_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 IMP_CASTLE_EXT_2
        bg_gfx_4 FACTORY_4
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset IMP_CASTLE_EXT_BG1
        bg2_tileset IMP_CASTLE_EXT_1_BG2
        bg1_tilemap KEFKAS_TOWER_SWITCHES_BG1
        bg2_tilemap KEFKAS_TOWER_SWITCHES_BG2
        bg3_tilemap KEFKAS_TOWER_SWITCHES_BG3
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {16, 32}
        unknown_24 11
        pal IMP_CASTLE_EXT
        bg_anim 0
        song LAST_DUNGEON
        size {15, 31}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 338: KEFKAS_TOWER_MINERVA_ROOM
        map_prop KEFKAS_TOWER_MINERVA_ROOM
        flags ENABLE_WARP
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        enable_battles
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_MISC_ROOMS_BG1
        bg2_tilemap KEFKAS_TOWER_MISC_ROOMS_BG2
        overlay KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal KEFKAS_TOWER_1
        pal_anim 9
        bg_anim 18
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 339: KEFKAS_TOWER_339
        map_prop KEFKAS_TOWER_339
        flags ENABLE_WARP
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        enable_battles
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_MISC_ROOMS_BG1
        bg2_tilemap KEFKAS_TOWER_MISC_ROOMS_BG2
        overlay KEFKAS_TOWER
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal KEFKAS_TOWER_1
        pal_anim 9
        bg_anim 18
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 340: THAMASA_EXT_WOB
        map_prop THAMASA_EXT_WOB
        title THAMASA
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap THAMASA_EXT_BG1
        bg2_tilemap THAMASA_EXT_BG2
        overlay VILLAGE_EXT_2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 0
        size {63, 48}
        end_map_prop

; ------------------------------------------------------------------------------

; 341: THAMASA_EXT_KEFKA_ATTACK
        map_prop THAMASA_EXT_KEFKA_ATTACK
        title THAMASA
        battle_bg VILLAGE_EXT
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap THAMASA_EXT_BG1
        bg2_tilemap THAMASA_EXT_BG2
        overlay VILLAGE_EXT_2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 0
        size {51, 48}
        end_map_prop

; ------------------------------------------------------------------------------

; 342: THAMASA_EXT_BARAM_CLYDE
        map_prop THAMASA_EXT_BARAM_CLYDE
        title THAMASA
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap THAMASA_EXT_BG1
        bg2_tilemap THAMASA_EXT_BG2
        overlay VILLAGE_EXT_2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal VILLAGE_EXT_1
        bg_anim 0
        size {51, 48}
        end_map_prop

; ------------------------------------------------------------------------------

; 343: THAMASA_EXT_WOB_FIRST_TIME
        map_prop THAMASA_EXT_WOB_FIRST_TIME
        title THAMASA
        bg3_priority
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap THAMASA_EXT_BG1
        bg2_tilemap THAMASA_EXT_BG2
        bg3_tilemap THAMASA_HOUSE_ON_FIRE_BG3
        overlay VILLAGE_EXT_2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal VILLAGE_EXT_2
        bg_anim 7
        bg3_anim 2
        size {51, 48}
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 344: THAMASA_EXT_WOR
        map_prop THAMASA_EXT_WOR
        title THAMASA
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap THAMASA_EXT_BG1
        bg2_tilemap THAMASA_EXT_BG2
        overlay VILLAGE_EXT_2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 0
        song STRAGO
        size {63, 48}
        end_map_prop

; ------------------------------------------------------------------------------

; 345: THAMASA_ARMORY
        map_prop THAMASA_ARMORY
        title ARSENAL
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 346: THAMASA_INN
        map_prop THAMASA_INN
        title INN
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 347: THAMASA_ITEM_SHOP
        map_prop THAMASA_ITEM_SHOP
        title ITEM_SHOP
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 348: THAMASA_ELDERS_HOUSE
        map_prop THAMASA_ELDERS_HOUSE
        title ELDERS_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 349: THAMASA_STRAGO_RELMS_HOUSE
        map_prop THAMASA_STRAGO_RELMS_HOUSE
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 350: THAMASA_RELIC_SHOP
        map_prop THAMASA_RELIC_SHOP
        title RELICS
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap NARSHE_INT_BG1
        bg2_tilemap NARSHE_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 11
        end_map_prop

; ------------------------------------------------------------------------------

; 351: THAMASA_BURNING_BUILDING
        map_prop THAMASA_BURNING_BUILDING
        flags {WAVY_BG2, WAVY_BG1}
        battle_bg BURNING_BUILDING
        tile_prop BURNING_BUILDING
        bg_gfx_1 BURNING_BUILDING
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx BURNING_BUILDING
        bg1_tileset BURNING_BUILDING
        bg2_tileset BURNING_BUILDING
        bg1_tilemap THAMASA_BURNING_BUILDING_BG1
        bg2_tilemap THAMASA_BURNING_BUILDING_BG2
        bg3_tilemap THAMASA_BURNING_BUILDING_BG3
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal BURNING_BUILDING
        bg_anim 0
        song BURNING_HOUSE
        color_math 17
        end_map_prop

; ------------------------------------------------------------------------------

; 352: KEFKAS_TOWER_TUBE_ROOM
        map_prop KEFKAS_TOWER_TUBE_ROOM
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_TUBES
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap MAGITEK_FACTORY_OTHER_BG1
        bg2_tilemap MAGITEK_FACTORY_OTHER_BG2
        bg3_tilemap MAGITEK_LAB_BROKEN_TUBES_BG3
        bg3_offset {-8, -23}
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {32, 32}
        unknown_24 7
        pal MAGITEK_FACTORY
        bg_anim 14
        song LAST_DUNGEON
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 353: CAVE_IN_THE_VELDT
        map_prop CAVE_IN_THE_VELDT
        title CAVE_IN_THE_VELDT
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap CAVE_IN_THE_VELDT_BG1
        bg2_tilemap CAVE_IN_THE_VELDT_BG2
        bg3_tilemap CAVE_IN_THE_VELDT_BG3
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 354: KEFKAS_TOWER_GODDESS_SKULL_DRAGON
        map_prop KEFKAS_TOWER_GODDESS_SKULL_DRAGON
        flags ENABLE_WARP
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        enable_battles
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 14
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 355: KEFKAS_TOWER_DOOM_UPPER_SWITCH
        map_prop KEFKAS_TOWER_DOOM_UPPER_SWITCH
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_LAB_1
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_5
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_LAB_1_BG1
        bg2_tileset MAGITEK_LAB_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg3_tilemap KEFKAS_TOWER_CASTLE_BG3
        overlay MAGITEK_LAB
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal MAGITEK_FACTORY
        bg_anim 0
        song LAST_DUNGEON
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 356: KEFKAS_TOWER_TOP_AFTER_BATTLE
        map_prop KEFKAS_TOWER_TOP_AFTER_BATTLE
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_2
        window_mask KEFKAS_TOWER_SPOTLIGHT
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 WATERFALL_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset KEFKAS_TOWER_BG2
        bg2_tileset KEFKAS_TOWER_PARALLAX
        bg1_tilemap KEFKAS_TOWER_TOP_BG1
        bg2_tilemap KEFKAS_TOWER_WATERFALL_BG2
        bg3_tilemap SMALL_FOG_PARALLAX_BG3
        bg2_offset {7, 4}
        parallax KEFKAS_TOWER_TOP
        bg1_size {32, 32}
        bg2_size {16, 32}
        bg3_size {16, 16}
        unknown_24 7
        pal KEFKAS_TOWER_2
        bg_anim 0
        song FANATICS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 357: KEFKAS_TOWER_TOP_BEFORE_BATTLE
        map_prop KEFKAS_TOWER_TOP_BEFORE_BATTLE
        battle_bg KEFKAS_TOWER_INT
        bg3_priority
        tile_prop KEFKAS_TOWER_2
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx FIRE_WATER
        bg1_tileset KEFKAS_TOWER_BG2
        bg2_tileset KEFKAS_TOWER_BG1
        bg1_tilemap KEFKAS_TOWER_TOP_BG1
        bg2_tilemap KEFKAS_TOWER_TOP_BG2
        bg3_tilemap KEFKAS_TOWER_TOP_BG2
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal KEFKAS_TOWER_1
        bg_anim 0
        bg3_anim 2
        song FANATICS
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 358: FLOATING_ISLAND_SAVE_POINT
        map_prop FLOATING_ISLAND_SAVE_POINT
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_BG2
        bg1_tilemap FLOATING_ISLAND_INT_BG1
        bg2_tilemap FLOATING_ISLAND_INT_BG2
        bg3_tilemap FLOATING_ISLAND_INT_BG3
        overlay CAVES
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal CAVES_1
        bg_anim 0
        song NEW_CONTINENT
        size {15, 14}
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 359: FANATICS_TOWER_2ND_LEVEL
        map_prop FANATICS_TOWER_2ND_LEVEL
        battle_bg FANATICS_TOWER
        bg3_priority
        tile_prop ZOZO
        enable_battles
        bg_gfx_1 ZOZO_EXT_1
        bg_gfx_2 ZOZO_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx CLOUDS
        bg1_tileset ZOZO_BG1
        bg2_tileset ZOZO_BG2
        bg1_tilemap FANATICS_TOWER_EXT_BG1
        bg2_tilemap FANATICS_TOWER_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay ZOZO_EXT
        parallax FANATICS_TOWER
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal ZOZO_EXT_2
        bg_anim 0
        song FANATICS
        size {15, 29}
        color_math 12
        end_map_prop

; ------------------------------------------------------------------------------

; 360: FANATICS_TOWER_3RD_LEVEL
        map_prop FANATICS_TOWER_3RD_LEVEL
        battle_bg FANATICS_TOWER
        bg3_priority
        tile_prop ZOZO
        enable_battles
        bg_gfx_1 ZOZO_EXT_1
        bg_gfx_2 ZOZO_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx CLOUDS
        bg1_tileset ZOZO_BG1
        bg2_tileset ZOZO_BG2
        bg1_tilemap FANATICS_TOWER_EXT_BG1
        bg2_tilemap FANATICS_TOWER_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay ZOZO_EXT
        parallax FANATICS_TOWER
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal ZOZO_EXT_2
        bg_anim 0
        song FANATICS
        size {15, 29}
        color_math 12
        end_map_prop

; ------------------------------------------------------------------------------

; 361: FANATICS_TOWER_4TH_LEVEL
        map_prop FANATICS_TOWER_4TH_LEVEL
        battle_bg FANATICS_TOWER
        bg3_priority
        tile_prop ZOZO
        enable_battles
        bg_gfx_1 ZOZO_EXT_1
        bg_gfx_2 ZOZO_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx CLOUDS
        bg1_tileset ZOZO_BG1
        bg2_tileset ZOZO_BG2
        bg1_tilemap FANATICS_TOWER_EXT_BG1
        bg2_tilemap FANATICS_TOWER_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay ZOZO_EXT
        parallax FANATICS_TOWER
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal ZOZO_EXT_2
        bg_anim 0
        song FANATICS
        size {15, 29}
        color_math 12
        end_map_prop

; ------------------------------------------------------------------------------

; 362: FANATICS_TOWER_BOTTOM
        map_prop FANATICS_TOWER_BOTTOM
        battle_bg FANATICS_TOWER
        bg3_priority
        tile_prop ZOZO
        bg_gfx_1 ZOZO_EXT_1
        bg_gfx_2 ZOZO_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx CLOUDS
        bg1_tileset ZOZO_BG1
        bg2_tileset ZOZO_BG2
        bg1_tilemap FANATICS_TOWER_BOTTOM_BG1
        bg2_tilemap FANATICS_TOWER_BOTTOM_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay ZOZO_EXT
        parallax FANATICS_TOWER
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal ZOZO_EXT_2
        bg_anim 0
        song FANATICS
        size {15, 15}
        color_math 12
        end_map_prop

; ------------------------------------------------------------------------------

; 363: FANATICS_TOWER_1ST_LEVEL
        map_prop FANATICS_TOWER_1ST_LEVEL
        battle_bg FANATICS_TOWER
        bg3_priority
        tile_prop ZOZO
        enable_battles
        bg_gfx_1 ZOZO_EXT_1
        bg_gfx_2 ZOZO_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx CLOUDS
        bg1_tileset ZOZO_BG1
        bg2_tileset ZOZO_BG2
        bg1_tilemap FANATICS_TOWER_EXT_BG1
        bg2_tilemap FANATICS_TOWER_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay ZOZO_EXT
        parallax FANATICS_TOWER
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal ZOZO_EXT_2
        bg_anim 0
        song FANATICS
        size {15, 29}
        color_math 12
        end_map_prop

; ------------------------------------------------------------------------------

; 364: FANATICS_TOWER_TOP
        map_prop FANATICS_TOWER_TOP
        battle_bg FANATICS_TOWER
        bg3_priority
        tile_prop ZOZO
        enable_battles
        bg_gfx_1 ZOZO_EXT_1
        bg_gfx_2 ZOZO_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx CLOUDS
        bg1_tileset ZOZO_BG1
        bg2_tileset ZOZO_BG2
        bg1_tilemap FANATICS_TOWER_TOP_EXT_BG1
        bg2_tilemap FANATICS_TOWER_TOP_EXT_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay ZOZO_EXT
        parallax FANATICS_TOWER
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal ZOZO_EXT_2
        bg_anim 0
        song FANATICS
        size {15, 14}
        color_math 12
        end_map_prop

; ------------------------------------------------------------------------------

; 365: FANATICS_TOWER_1ST_TREASURE
        map_prop FANATICS_TOWER_1ST_TREASURE
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap FANATICS_TOWER_INT_BG1
        bg2_tilemap FANATICS_TOWER_INT_BG2
        overlay TOWN_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal ZOZO_INT
        bg_anim 11
        song FANATICS
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 366: FANATICS_TOWER_TOP_TREASURE
        map_prop FANATICS_TOWER_TOP_TREASURE
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap FANATICS_TOWER_TOP_INT_BG1
        bg2_tilemap FANATICS_TOWER_TOP_INT_BG2
        overlay TOWN_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal ZOZO_INT
        bg_anim 11
        song FANATICS
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 367: FANATICS_TOWER_2ND_TREASURE
        map_prop FANATICS_TOWER_2ND_TREASURE
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap FANATICS_TOWER_INT_BG1
        bg2_tilemap FANATICS_TOWER_INT_BG2
        overlay TOWN_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal ZOZO_INT
        bg_anim 11
        song FANATICS
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 368: FANATICS_TOWER_3RD_TREASURE
        map_prop FANATICS_TOWER_3RD_TREASURE
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap FANATICS_TOWER_INT_BG1
        bg2_tilemap FANATICS_TOWER_INT_BG2
        overlay TOWN_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal ZOZO_INT
        bg_anim 11
        song FANATICS
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 369: FANATICS_TOWER_4TH_TREASURE
        map_prop FANATICS_TOWER_4TH_TREASURE
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap FANATICS_TOWER_INT_BG1
        bg2_tilemap FANATICS_TOWER_INT_BG2
        overlay TOWN_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal ZOZO_INT
        bg_anim 11
        song FANATICS
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 370: FANATICS_TOWER_SECRET_TREASURE
        map_prop FANATICS_TOWER_SECRET_TREASURE
        battle_bg ZOZO_INT
        bg3_priority
        tile_prop TOWN_INT
        enable_battles
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap FANATICS_TOWER_INT_BG1
        bg2_tilemap FANATICS_TOWER_INT_BG2
        overlay TOWN_INT
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal ZOZO_INT
        bg_anim 11
        song FANATICS
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 371: ESPER_MOUNTAIN_STATUE_CAVE
        map_prop ESPER_MOUNTAIN_STATUE_CAVE
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap ESPER_MOUNTAIN_STATUES_BG1
        bg2_tilemap ESPER_MOUNTAIN_STATUES_BG2
        bg3_tilemap ESPER_MOUNTAIN_STATUES_BG3
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_INT
        bg_anim 0
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 372: ESPER_MOUNTAIN_EXT_1
        map_prop ESPER_MOUNTAIN_EXT_1
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_EXT_BG2
        bg1_tilemap ESPER_MOUNTAIN_STATUES_BG1
        bg2_tilemap ESPER_MOUNTAIN_STATUES_BG2
        overlay MOUNTAINS_EXT_1
        parallax MAP_PARALLAX_20
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        end_map_prop

; ------------------------------------------------------------------------------

; 373: ESPER_MOUNTAIN_EXT_2
        map_prop ESPER_MOUNTAIN_EXT_2
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 WATERFALL_PARALLAX_1
        bg_gfx_4 WATERFALL_PARALLAX_2
        bg3_gfx WATERFALL
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset WATERFALL_SKY_PARALLAX
        bg1_tilemap ESPER_MOUNTAIN_EXT_B_BG1
        bg2_tilemap WATERFALL_PARALLAX_BG2
        bg3_tilemap WATERFALL_PARALLAX_BG3
        overlay MOUNTAINS_EXT_1
        bg2_offset {12, 3}
        bg3_offset {12, 3}
        parallax WATERFALL
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_EXT_1
        pal_anim 7
        bg_anim 0
        song MT_KOLTS
        size {31, 64}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 374: ESPER_MOUNTAIN_EXT_3
        map_prop ESPER_MOUNTAIN_EXT_3
        flags ENABLE_WARP
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_PARALLAX
        bg1_tilemap ESPER_MOUNTAIN_EXT_C_BG1
        bg2_tilemap MOUNTAINS_PARALLAX_BG2
        overlay MOUNTAINS_EXT_1
        bg2_offset {4, 10}
        parallax FOG_PARALLAX
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal MOUNTAINS_EXT_1
        bg_anim 0
        song MT_KOLTS
        end_map_prop

; ------------------------------------------------------------------------------

; 375: ESPER_MOUNTAIN_CAVES
        map_prop ESPER_MOUNTAIN_CAVES
        flags ENABLE_WARP
        battle_bg MOUNTAINS_INT
        bg3_priority
        tile_prop MOUNTAINS_INT
        enable_battles
        bg_gfx_1 MOUNTAIN_INT_1
        bg_gfx_2 MOUNTAIN_INT_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_INT_3
        bg1_tileset MOUNTAINS_INT
        bg2_tileset MOUNTAINS_INT
        bg1_tilemap ESPER_MOUNTAIN_INT_BG1
        bg2_tilemap ESPER_MOUNTAIN_INT_BG2
        bg3_tilemap ESPER_MOUNTAIN_INT_BG3
        overlay MOUNTAINS_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_INT
        bg_anim 0
        song MT_KOLTS
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 376: FLOATING_ISLAND_EXT_START_OF_COLLAPSE
        map_prop FLOATING_ISLAND_EXT_START_OF_COLLAPSE
        battle_bg FLOATING_ISLAND
        bg3_priority
        unknown_3 21
        tile_prop FLOATING_ISLAND
        enable_battles
        bg_gfx_1 FLOATING_ISLAND_1
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx CLOUDS
        bg1_tileset FLOATING_ISLAND_BG1
        bg2_tileset FLOATING_ISLAND_BG2
        bg1_tilemap FLOATING_ISLAND_EXT_BG1
        bg2_tilemap WORLD_PARALLAX_BG2
        parallax FOG_PARALLAX
        bg1_size {128, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal FLOATING_ISLAND
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 377: IMPERIAL_BASE_EXT
        map_prop IMPERIAL_BASE_EXT
        title IMPERIAL_BASE
        battle_bg TOWN_EXT
        bg3_priority
        tile_prop VECTOR
        bg_gfx_1 VECTOR_EXT
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 FACTORY_4
        bg_gfx_4 TOWN_EXT_5
        bg1_tileset VECTOR_BG1
        bg2_tileset VECTOR_BG2
        bg1_tilemap IMPERIAL_BASE_EXT_BG1
        bg2_tilemap IMPERIAL_BASE_EXT_BG2
        overlay VECTOR_EXT
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal VECTOR
        bg_anim 16
        song GESTAHL
        size {30, 32}
        end_map_prop

; ------------------------------------------------------------------------------

; 378: IMPERIAL_BASE_INT
        map_prop IMPERIAL_BASE_INT
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap VECTOR_TOWN_INT_BG1
        bg2_tilemap VECTOR_TOWN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 379: IMPERIAL_BASE_UNUSED
        map_prop IMPERIAL_BASE_UNUSED
        battle_bg TOWN_INT
        bg3_priority
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap VECTOR_TOWN_INT_BG1
        bg2_tilemap VECTOR_TOWN_INT_BG2
        overlay TOWN_INT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal TOWN_INT_1
        bg_anim 11
        song GESTAHL
        end_map_prop

; ------------------------------------------------------------------------------

; 380: FLOATING_ISLAND_PARALLAX_ONLY
        map_prop FLOATING_ISLAND_PARALLAX_ONLY
        battle_bg FLOATING_ISLAND
        bg3_priority
        unknown_3 21
        tile_prop FLOATING_ISLAND
        enable_battles
        bg_gfx_1 FLOATING_ISLAND_1
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx CLOUDS
        bg1_tileset FLOATING_ISLAND_BG1
        bg2_tileset FLOATING_ISLAND_BG2
        bg2_tilemap WORLD_PARALLAX_BG2
        bg1_size {128, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal FLOATING_ISLAND
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 381: MAP_381
        map_prop MAP_381
        battle_bg MOUNTAINS_EXT
        bg3_priority
        tile_prop MOUNTAINS_EXT
        enable_battles
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 MOUNTAINS_PARALLAX_1
        bg_gfx_4 MOUNTAINS_PARALLAX_2
        bg3_gfx CLOUDS
        bg1_tileset MOUNTAINS_EXT_BG1
        bg2_tileset MOUNTAINS_EXT_BG1
        bg1_tilemap MT_KOLTS_EXT_BG1
        bg2_tilemap MT_KOLTS_EXT_BG1
        overlay MOUNTAINS_EXT_1
        bg2_offset {5, 0}
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MOUNTAINS_EXT_1
        bg_anim 13
        song MT_KOLTS
        end_map_prop

; ------------------------------------------------------------------------------

; 382: CAVE_TO_THE_SEALED_GATE_1ST_CAVE
        map_prop CAVE_TO_THE_SEALED_GATE_1ST_CAVE
        title CAVE_TO_THE_SEALED_GATE
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap CAVE_TO_SEALED_GATE_BG1
        bg2_tilemap CAVE_TO_SEALED_GATE_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_1
        pal_anim 2
        bg_anim 0
        song ESPER_WORLD
        end_map_prop

; ------------------------------------------------------------------------------

; 383: CAVE_TO_THE_SEALED_GATE_2ND_CAVE
        map_prop CAVE_TO_THE_SEALED_GATE_2ND_CAVE
        title BASEMENT_1
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap CAVE_TO_SEALED_GATE_BG1
        bg2_tilemap CAVE_TO_SEALED_GATE_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_1
        pal_anim 2
        bg_anim 0
        song ESPER_WORLD
        end_map_prop

; ------------------------------------------------------------------------------

; 384: CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        map_prop CAVE_TO_THE_SEALED_GATE_OTHER_CAVES
        title BASEMENT_3
        flags ENABLE_WARP
        battle_bg FIRE_CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap CAVE_TO_SEALED_GATE_BG1
        bg2_tilemap CAVE_TO_SEALED_GATE_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_4
        pal_anim 2
        bg_anim 0
        bg3_anim 4
        song ESPER_WORLD
        end_map_prop

; ------------------------------------------------------------------------------

; 385: CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE
        map_prop CAVE_TO_THE_SEALED_GATE_LAVA_PUZZLE
        title BASEMENT_2
        flags ENABLE_WARP
        battle_bg FIRE_CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap CAVE_TO_SEALED_GATE_BG1
        bg2_tilemap CAVE_TO_SEALED_GATE_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_4
        pal_anim 2
        bg_anim 0
        bg3_anim 4
        song ESPER_WORLD
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 386: CAVE_TO_THE_SEALED_GATE_SAVE_POINT
        map_prop CAVE_TO_THE_SEALED_GATE_SAVE_POINT
        title BASEMENT_4
        flags ENABLE_WARP
        battle_bg FIRE_CAVES
        bg3_priority
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap CAVE_TO_SEALED_GATE_BG1
        bg2_tilemap CAVE_TO_SEALED_GATE_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_4
        bg_anim 0
        song ESPER_WORLD
        end_map_prop

; ------------------------------------------------------------------------------

; 387: CAVE_TO_THE_SEALED_GATE_UNUSED_1
        map_prop CAVE_TO_THE_SEALED_GATE_UNUSED_1
        title BASEMENT_4
        flags ENABLE_WARP
        battle_bg FIRE_CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap CAVE_TO_SEALED_GATE_BG1
        bg2_tilemap CAVE_TO_SEALED_GATE_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_4
        pal_anim 2
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 388: CAVE_TO_THE_SEALED_GATE_UNUSED_2
        map_prop CAVE_TO_THE_SEALED_GATE_UNUSED_2
        flags ENABLE_WARP
        battle_bg FIRE_CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap CAVE_TO_SEALED_GATE_BG1
        bg2_tilemap CAVE_TO_SEALED_GATE_BG2
        overlay CAVES
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal CAVES_4
        pal_anim 2
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 389: MAP_389
        map_prop MAP_389
        bg3_priority
        tile_prop CAVES_FURNITURE
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_3
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx CLOUDS
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap RUIN_SCENE_2_BG1
        bg2_tilemap RUIN_SCENE_2_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        parallax FAST_FOG
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal VILLAGE_EXT_1
        bg_anim 0
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 390: MAP_390
        map_prop MAP_390
        tile_prop RIVER
        bg_gfx_1 RIVER
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_2
        bg_gfx_4 TOWN_EXT_2
        bg1_tileset RIVER
        bg2_tileset RIVER
        bg1_tilemap RUIN_SCENE_1_BG1
        bg2_tilemap RUIN_SCENE_1_BG2
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal RIVER
        bg_anim 1
        end_map_prop

; ------------------------------------------------------------------------------

; 391: CAVE_TO_THE_SEALED_GATE_GATE
        map_prop CAVE_TO_THE_SEALED_GATE_GATE
        title SEALED_GATE
        battle_bg SEALED_GATE
        bg3_priority
        tile_prop SEALED_GATE
        bg_gfx_1 SEALED_GATE_1
        bg_gfx_2 SEALED_GATE_2
        bg_gfx_3 CAVES
        bg_gfx_4 SEALED_GATE_3
        bg1_tileset SEALED_GATE_BG1
        bg2_tileset SEALED_GATE_BG2
        bg1_tilemap SEALED_GATE_BG1
        bg2_tilemap SEALED_GATE_BG2
        bg2_offset {0, 4}
        parallax SEALED_GATE
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal SEALED_GATE
        bg_anim 0
        size {15, 22}
        end_map_prop

; ------------------------------------------------------------------------------

; 392: JIDOOR_EXT_FLOATING_ISLAND_SHADOW
        map_prop JIDOOR_EXT_FLOATING_ISLAND_SHADOW
        bg3_priority
        tile_prop TOWN_EXT
        bg_gfx_1 TOWN_EXT_6
        bg_gfx_2 TOWN_EXT_7
        bg_gfx_3 TOWN_EXT_4
        bg_gfx_4 TOWN_EXT_5
        bg3_gfx CLOUDS
        bg1_tileset TOWN_EXT_BG1
        bg2_tileset TOWN_EXT_BG2
        bg1_tilemap JIDOOR_EXT_BG1
        bg2_tilemap JIDOOR_EXT_BG2
        bg3_tilemap JIDOOR_ISLAND_SHADOW_BG3
        overlay TOWN_EXT
        bg3_offset {10, 14}
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {16, 32}
        unknown_24 7
        pal TOWN_EXT_1
        bg_anim 4
        size {55, 55}
        color_math 13
        end_map_prop

; ------------------------------------------------------------------------------

; 393: FLOATING_ISLAND_EXT_COLLAPSING
        map_prop FLOATING_ISLAND_EXT_COLLAPSING
        flags SHOW_TIMER
        battle_bg FLOATING_ISLAND
        tile_prop FLOATING_ISLAND
        enable_battles
        bg_gfx_1 FLOATING_ISLAND_1
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx CLOUDS
        bg1_tileset FLOATING_ISLAND_BG1
        bg2_tileset FLOATING_ISLAND_BG1
        bg1_tilemap FLOATING_ISLAND_EXT_BG1
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay FLOATING_ISLAND
        parallax FOG
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {32, 32}
        unknown_24 7
        pal FLOATING_ISLAND
        bg_anim 0
        color_math 12
        end_map_prop

; ------------------------------------------------------------------------------

; 394: FLOATING_ISLAND_EXT
        map_prop FLOATING_ISLAND_EXT
        title THE_FLOATING_LAND
        battle_bg FLOATING_ISLAND
        bg3_priority
        unknown_3 21
        tile_prop FLOATING_ISLAND
        enable_battles
        bg_gfx_1 FLOATING_ISLAND_1
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx CLOUDS
        bg1_tileset FLOATING_ISLAND_BG1
        bg2_tileset FLOATING_ISLAND_BG2
        bg1_tilemap FLOATING_ISLAND_EXT_BG1
        bg2_tilemap WORLD_PARALLAX_BG2
        bg3_tilemap BIG_FOG_PARALLAX_BG3
        overlay FLOATING_ISLAND
        parallax FLOATING_ISLAND
        bg1_size {128, 64}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 7
        pal FLOATING_ISLAND
        bg_anim 0
        song NEW_CONTINENT
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

; 395: MAP_395
        map_prop MAP_395
        tile_prop CAVES_FURNITURE
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap RUIN_SCENE_2_BG1
        bg2_tilemap RUIN_SCENE_2_BG2
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {16, 16}
        unknown_24 7
        pal VILLAGE_EXT_2
        bg_anim 0
        end_map_prop

; ------------------------------------------------------------------------------

; 396: SOLITARY_ISLAND_HOUSE_EXT
        map_prop SOLITARY_ISLAND_HOUSE_EXT
        tile_prop VILLAGE_EXT_2
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg1_tileset VILLAGE_EXT_2_BG1
        bg2_tileset VILLAGE_EXT_2_BG2
        bg1_tilemap SOLITARY_HOUSE_EXT_BG1
        bg2_tilemap SOLITARY_HOUSE_EXT_BG2
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal VILLAGE_EXT_3
        bg_anim 0
        song WINDY_SHORES
        size {15, 14}
        end_map_prop

; ------------------------------------------------------------------------------

; 397: SOLITARY_ISLAND_HOUSE_INT
        map_prop SOLITARY_ISLAND_HOUSE_INT
        tile_prop TOWN_INT
        bg_gfx_1 TOWN_INT_1
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 TOWN_INT_2
        bg1_tileset TOWN_INT_BG1
        bg2_tileset TOWN_INT_BG2
        bg1_tilemap ALBROOK_INT_BG1
        bg2_tilemap ALBROOK_INT_BG2
        overlay TOWN_INT
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal TOWN_INT_2
        bg_anim 0
        song WINDY_SHORES
        end_map_prop

; ------------------------------------------------------------------------------

; 398: SOLITARY_ISLAND_BEACH_FISH
        map_prop SOLITARY_ISLAND_BEACH_FISH
        bg3_priority
        tile_prop BEACH
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 BEACH
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx BEACH
        bg1_tileset BEACH
        bg2_tileset BEACH
        bg1_tilemap SOLITARY_BEACH_BG1
        bg2_tilemap SOLITARY_BEACH_BG2
        bg3_tilemap SOLITARY_BEACH_BG3
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal BEACH
        pal_anim 4
        bg_anim 0
        bg3_anim 5
        song WINDY_SHORES
        size {15, 14}
        color_math 14
        end_map_prop

; ------------------------------------------------------------------------------

; 399: SOLITARY_ISLAND_CLIFF
        map_prop SOLITARY_ISLAND_CLIFF
        tile_prop MOUNTAINS_EXT
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 MOUNTAIN_EXT_2
        bg_gfx_3 BEACH_PARALLAX
        bg_gfx_4 CASTLE_EXT_1
        bg1_tileset MOUNTAINS_EXT_BG2
        bg2_tileset MOUNTAINS_EXT_BG2
        bg1_tilemap SOLITARY_CLIFF_BG1
        bg2_tilemap SOLITARY_CLIFF_BG2
        overlay MOUNTAINS_EXT_1
        bg2_offset {0, 15}
        parallax FOG_PARALLAX
        bg1_size {16, 32}
        bg2_size {16, 64}
        bg3_size {16, 16}
        unknown_24 7
        pal CLIFFS
        bg_anim 13
        song WINDY_SHORES
        size {14, 31}
        end_map_prop

; ------------------------------------------------------------------------------

; 400: SOLITARY_ISLAND_BEACH_RAFT
        map_prop SOLITARY_ISLAND_BEACH_RAFT
        bg3_priority
        tile_prop BEACH
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 BEACH
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx BEACH
        bg1_tileset BEACH
        bg2_tileset BEACH
        bg1_tilemap SOLITARY_BEACH_BG1
        bg2_tilemap SOLITARY_BEACH_BG2
        bg3_tilemap SOLITARY_BEACH_BG3
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal BEACH
        pal_anim 4
        bg_anim 0
        bg3_anim 5
        song WINDY_SHORES
        size {15, 14}
        color_math 7
        end_map_prop

; ------------------------------------------------------------------------------

; 401: ANCIENT_CASTLE_CAVE
        map_prop ANCIENT_CASTLE_CAVE
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap ANCIENT_CASTLE_CAVE_BG1
        bg2_tilemap ANCIENT_CASTLE_CAVE_BG2
        overlay CAVES
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        song SERPENT_TRENCH
        end_map_prop

; ------------------------------------------------------------------------------

; 402: ANCIENT_CASTLE_SAVE_POINT_CAVE
        map_prop ANCIENT_CASTLE_SAVE_POINT_CAVE
        tile_prop CAVES
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg1_tileset CAVES_BG1
        bg2_tileset CAVES_LAVA_BG2
        bg1_tilemap ANCIENT_CASTLE_CAVE_BG1
        bg2_tilemap ANCIENT_CASTLE_CAVE_BG2
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CAVES_1
        bg_anim 0
        song SERPENT_TRENCH
        end_map_prop

; ------------------------------------------------------------------------------

; 403: SOLITARY_ISLAND_BEACH
        map_prop SOLITARY_ISLAND_BEACH
        bg3_priority
        tile_prop BEACH
        bg_gfx_1 MOUNTAIN_EXT_1
        bg_gfx_2 BEACH
        bg_gfx_3 CASTLE_EXT_1
        bg_gfx_4 CASTLE_EXT_1
        bg3_gfx BEACH
        bg1_tileset BEACH
        bg2_tileset BEACH
        bg1_tilemap SOLITARY_BEACH_BG1
        bg2_tilemap SOLITARY_BEACH_BG2
        bg3_tilemap SOLITARY_BEACH_BG3
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal BEACH
        bg_anim 0
        size {15, 14}
        color_math 8
        end_map_prop

; ------------------------------------------------------------------------------

; 404: EBOTS_ROCK_TELEPORT_CAVES
        map_prop EBOTS_ROCK_TELEPORT_CAVES
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        window_mask EBOTS_ROCK_FLASHLIGHT
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CLOUDS
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap EBOTS_ROCK_MAZE_BG1
        bg2_tilemap EBOTS_ROCK_MAZE_BG2
        overlay CAVES
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal CAVES_1
        bg_anim 0
        bg3_anim 4
        song PHANTOM_FOREST
        end_map_prop

; ------------------------------------------------------------------------------

; 405: EBOTS_ROCK_OTHER_CAVES
        map_prop EBOTS_ROCK_OTHER_CAVES
        flags ENABLE_WARP
        battle_bg CAVES
        bg3_priority
        tile_prop CAVES
        enable_battles
        window_mask EBOTS_ROCK_FLASHLIGHT
        bg_gfx_1 CAVES
        bg_gfx_2 FLOATING_ISLAND_2
        bg_gfx_3 CAVES
        bg_gfx_4 CAVES
        bg3_gfx CAVES_TORCH
        bg1_tileset CAVES_BG1
        bg2_tileset NARSHE_CAVES_BG2
        bg1_tilemap EBOTS_ROCK_OTHER_BG1
        bg2_tilemap EBOTS_ROCK_OTHER_BG2
        overlay CAVES
        bg1_size {32, 32}
        bg2_size {32, 32}
        bg3_size {32, 32}
        unknown_24 15
        pal CAVES_1
        bg_anim 0
        song PHANTOM_FOREST
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 406: ANCIENT_CASTLE_INT
        map_prop ANCIENT_CASTLE_INT
        title BASEMENT_1
        battle_bg CASTLE_INT
        bg3_priority
        tile_prop CASTLE_BASEMENT
        enable_battles
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap ANCIENT_CASTLE_INT_BG1
        bg2_tilemap ANCIENT_CASTLE_INT_BG2
        overlay CASTLE_BASEMENT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CASTLE_INT
        bg_anim 0
        song SERPENT_TRENCH
        end_map_prop

; ------------------------------------------------------------------------------

; 407: ANCIENT_CASTLE_EXT
        map_prop ANCIENT_CASTLE_EXT
        battle_bg CASTLE_EXT
        bg3_priority
        tile_prop DOMA_CASTLE
        enable_battles
        bg_gfx_1 CASTLE_EXT_1
        bg_gfx_2 CASTLE_EXT_5
        bg_gfx_3 CASTLE_EXT_4
        bg_gfx_4 CASTLE_EXT_2
        bg1_tileset DOMA_CASTLE_BG1
        bg2_tileset DOMA_CASTLE_BG2
        bg1_tilemap ANCIENT_CASTLE_EXT_BG1
        bg2_tilemap ANCIENT_CASTLE_EXT_BG2
        overlay DOMA_EXT
        bg1_size {32, 64}
        bg2_size {32, 64}
        bg3_size {32, 64}
        unknown_24 6
        pal DOMA
        bg_anim 6
        song SERPENT_TRENCH
        size {31, 47}
        end_map_prop

; ------------------------------------------------------------------------------

; 408: ANCIENT_CASTLE_LIBRARY_BASEMENT
        map_prop ANCIENT_CASTLE_LIBRARY_BASEMENT
        title BASEMENT_1
        battle_bg CASTLE_INT
        bg3_priority
        tile_prop CASTLE_BASEMENT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_BASEMENT_BG1
        bg2_tileset CASTLE_BASEMENT_BG2
        bg1_tilemap ANCIENT_CASTLE_INT_BG1
        bg2_tilemap ANCIENT_CASTLE_INT_BG2
        overlay CASTLE_BASEMENT
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal CASTLE_INT
        bg_anim 0
        song SERPENT_TRENCH
        end_map_prop

; ------------------------------------------------------------------------------

; 409: KEFKAS_TOWER_PIPE_ROOM
        map_prop KEFKAS_TOWER_PIPE_ROOM
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_FACTORY
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_4
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_FACTORY_BG1
        bg2_tileset MAGITEK_FACTORY_BG2
        bg1_tilemap KEFKAS_TOWER_TUBES_BG1
        bg2_tilemap KEFKAS_TOWER_TUBES_BG2
        overlay MAGITEK_FACTORY
        bg1_size {16, 16}
        bg2_size {16, 16}
        bg3_size {16, 16}
        unknown_24 15
        pal MAGITEK_FACTORY
        bg_anim 14
        song LAST_DUNGEON
        size {15, 16}
        end_map_prop

; ------------------------------------------------------------------------------

; 410: KEFKAS_TOWER_INFERNO
        map_prop KEFKAS_TOWER_INFERNO
        flags ENABLE_WARP
        battle_bg MAGITEK_FACTORY
        bg3_priority
        tile_prop MAGITEK_FACTORY
        enable_battles
        bg_gfx_1 FACTORY_1
        bg_gfx_2 FACTORY_2
        bg_gfx_3 FACTORY_3
        bg_gfx_4 FACTORY_4
        bg3_gfx MAGITEK_FACTORY
        bg1_tileset MAGITEK_FACTORY_BG1
        bg2_tileset MAGITEK_FACTORY_BG2
        bg1_tilemap KEFKAS_TOWER_FACTORY_BG1
        bg2_tilemap KEFKAS_TOWER_FACTORY_BG2
        bg3_tilemap KEFKAS_TOWER_FACTORY_BG3
        overlay MAGITEK_FACTORY
        bg1_size {64, 64}
        bg2_size {64, 64}
        bg3_size {64, 64}
        unknown_24 3
        pal MAGITEK_FACTORY
        bg_anim 14
        song LAST_DUNGEON
        color_math 1
        end_map_prop

; ------------------------------------------------------------------------------

; 411: KEFKAS_TOWER_FINAL_SWITCHES
        map_prop KEFKAS_TOWER_FINAL_SWITCHES
        flags ENABLE_WARP
        bg3_priority
        tile_prop KEFKAS_TOWER_1
        bg_gfx_1 KEFKAS_TOWER_1
        bg_gfx_2 KEFKAS_TOWER_2
        bg_gfx_3 KEFKAS_TOWER_3
        bg_gfx_4 AIRSHIP_5
        bg1_tileset KEFKAS_TOWER_BG1
        bg2_tileset KEFKAS_TOWER_BG2
        bg1_tilemap KEFKAS_TOWER_CASTLE_BG1
        bg2_tilemap KEFKAS_TOWER_CASTLE_BG2
        bg3_tilemap KEFKAS_TOWER_CASTLE_BG3
        overlay KEFKAS_TOWER
        bg3_offset {0, 12}
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal KEFKAS_TOWER_1
        bg_anim 18
        song LAST_DUNGEON
        color_math 5
        end_map_prop

; ------------------------------------------------------------------------------

; 412: KEFKAS_TOWER_BEHIND_POLTERGEIST
        map_prop KEFKAS_TOWER_BEHIND_POLTERGEIST
        flags ENABLE_WARP
        battle_bg IMP_CASTLE
        bg3_priority
        tile_prop IMP_CASTLE_INT
        bg_gfx_1 IMP_CASTLE_INT
        bg_gfx_2 CASTLE_INT_3
        bg_gfx_3 TOWN_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset IMP_CASTLE_INT_BG1
        bg2_tileset IMP_CASTLE_INT_BG2
        bg1_tilemap THAMASA_INT_BG1
        bg2_tilemap THAMASA_INT_BG2
        bg1_size {128, 64}
        bg2_size {128, 64}
        bg3_size {128, 64}
        unknown_24 7
        pal IMP_CASTLE_INT
        bg_anim 14
        song LAST_DUNGEON
        end_map_prop

; ------------------------------------------------------------------------------

; 413: COLOSSEUM
        map_prop COLOSSEUM
        title COLOSSEUM
        tile_prop CASTLE_INT
        bg_gfx_1 CASTLE_INT_1
        bg_gfx_2 CASTLE_INT_2
        bg_gfx_3 CASTLE_INT_3
        bg_gfx_4 CASTLE_INT_4
        bg1_tileset CASTLE_INT_BG1
        bg2_tileset CASTLE_INT_BG2
        bg1_tilemap COLOSSEUM_BG1
        bg2_tilemap COLOSSEUM_BG2
        overlay CASTLE_INT
        bg1_size {64, 32}
        bg2_size {64, 32}
        bg3_size {64, 32}
        unknown_24 7
        pal CASTLE_INT
        bg_anim 11
        song JOHNNY_C_BAD
        end_map_prop

; ------------------------------------------------------------------------------

; 414: MAP_414
        map_prop MAP_414
        title SERPENT_TRENCH
        bg3_priority
        tile_prop VILLAGE_EXT_1
        bg_gfx_1 TOWN_EXT_1
        bg_gfx_2 TOWN_EXT_2
        bg_gfx_3 TOWN_EXT_9
        bg_gfx_4 TOWN_EXT_4
        bg3_gfx FIRE_WATER
        bg1_tileset VILLAGE_EXT_1_BG1
        bg2_tileset VILLAGE_EXT_1_BG2
        bg1_tilemap FANATICS_TOWER_TOP_EXT_BG2
        bg2_tilemap FANATICS_TOWER_INT_BG1
        overlay VILLAGE_EXT_1
        bg1_size {16, 32}
        bg2_size {16, 32}
        bg3_size {16, 16}
        unknown_24 7
        pal VILLAGE_EXT_3
        bg_anim 7
        song FANATICS
        size {15, 31}
        color_math 4
        end_map_prop

; ------------------------------------------------------------------------------

        end_fixed_block

.include "map_prop.mac"
