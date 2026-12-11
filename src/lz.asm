; ------------------------------------------------------------------------------

; c2/686c
.segment "cutscene_lz"
        .incbin "bin/cutscene.bin.lz"

; ------------------------------------------------------------------------------

; d8/f000
.segment "title_opening_gfx"
        .incbin "bin/title_opening_gfx.bin.lz"

; ------------------------------------------------------------------------------

; d9/4e96
.segment "floating_cont_gfx"
        .incbin "bin/floating_cont_gfx.bin.lz"
        ; .res 3

; ------------------------------------------------------------------------------

; ec/e900
.segment "ruin_cutscene_gfx"
        .incbin "bin/ruin_cutscene_gfx.bin.lz"

; ------------------------------------------------------------------------------

; d9/568f
.segment "credits_gfx"
        .incbin "bin/credits_gfx.bin.lz"

; ------------------------------------------------------------------------------
