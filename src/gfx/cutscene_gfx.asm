; ------------------------------------------------------------------------------

.export TitleOpeningGfx, FloatingContGfxLZ, CreditsGfx, EndingFontGfx
.export EndingGfx, EndingAppleGfx, EndingCardGfx, EndingCoinGfx, EndingEyesGfx

; ------------------------------------------------------------------------------

.segment "title_opening_gfx"

; d8/f000
TitleOpeningGfx:

; ------------------------------------------------------------------------------

.segment "floating_cont_gfx"

; d9/4e96
FloatingContGfxLZ:

; ------------------------------------------------------------------------------

.segment "credits_gfx"

; d9/568f
CreditsGfx:

; ------------------------------------------------------------------------------

.segment "ending_gfx_1"

; c4/ba00
EndingFontGfx:
        fixed_block $0608
        .incbin "assets/gfx/ending_font.2bpp.lz"
        end_fixed_block

; c4/c008
EndingGfx:
        fixed_block $346f
        .incbin "assets/gfx/ending_gfx.bin.lz"
        end_fixed_block

; c4/f477
EndingAppleGfx:
        fixed_block $0284
        .incbin "assets/gfx/ending/apple.4bpp.lz"
        end_fixed_block

; c4/f6fb
EndingCardGfx:
        fixed_block $0905
        .incbin "assets/gfx/ending/card.4bpp.lz"
        end_fixed_block

; ------------------------------------------------------------------------------

.segment "ending_gfx_2"

; d9/9d4b
EndingCoinGfx:
        fixed_block $079a
        .incbin "assets/gfx/ending/coin.4bpp.lz"
        end_fixed_block

; d9/a4e5
EndingEyesGfx:
        .incbin "assets/gfx/ending/eyes.2bpp.lz"

; ------------------------------------------------------------------------------
