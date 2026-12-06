; ------------------------------------------------------------------------------

.export MapPalAnimColors

; ------------------------------------------------------------------------------

.segment "map_pal_anim"

; e6/f200
MapPalAnimColors:
        fixed_block $0290
        .incbin "assets/gfx/map_pal_anim/pal_0.pal"
        .incbin "assets/gfx/map_pal_anim/pal_1.pal"
        .incbin "assets/gfx/map_pal_anim/pal_2.pal"
        .incbin "assets/gfx/map_pal_anim/pal_3.pal"
        .incbin "assets/gfx/map_pal_anim/pal_4.pal"
        .incbin "assets/gfx/map_pal_anim/pal_5.pal"
        .incbin "assets/gfx/map_pal_anim/pal_6.pal"
        .incbin "assets/gfx/map_pal_anim/pal_7.pal"
        .incbin "assets/gfx/map_pal_anim/pal_8.pal"
        .incbin "assets/gfx/map_pal_anim/pal_9.pal"
        .incbin "assets/gfx/map_pal_anim/pal_10.pal"
        .incbin "assets/gfx/map_pal_anim/pal_11.pal"
        .incbin "assets/gfx/map_pal_anim/pal_12.pal"
        .incbin "assets/gfx/map_pal_anim/pal_13.pal"
        .incbin "assets/gfx/map_pal_anim/pal_14.pal"
        .incbin "assets/gfx/map_pal_anim/pal_15.pal"
        .incbin "assets/gfx/map_pal_anim/pal_16.pal"
        .incbin "assets/gfx/map_pal_anim/pal_17.pal"
        end_fixed_block

; ------------------------------------------------------------------------------
