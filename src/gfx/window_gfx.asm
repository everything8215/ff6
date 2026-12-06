; ------------------------------------------------------------------------------

.export WindowGfx, WindowPal

; ------------------------------------------------------------------------------

.segment "window_gfx"

; ed/0000
WindowGfx:
        .incbin "assets/gfx/window/window_0.4bpp"
        .incbin "assets/gfx/window/window_1.4bpp"
        .incbin "assets/gfx/window/window_2.4bpp"
        .incbin "assets/gfx/window/window_3.4bpp"
        .incbin "assets/gfx/window/window_4.4bpp"
        .incbin "assets/gfx/window/window_5.4bpp"
        .incbin "assets/gfx/window/window_6.4bpp"
        .incbin "assets/gfx/window/window_7.4bpp"

; ------------------------------------------------------------------------------

; ed/1c00
WindowPal:
        .incbin "assets/gfx/window/window_0.pal"
        .incbin "assets/gfx/window/window_1.pal"
        .incbin "assets/gfx/window/window_2.pal"
        .incbin "assets/gfx/window/window_3.pal"
        .incbin "assets/gfx/window/window_4.pal"
        .incbin "assets/gfx/window/window_5.pal"
        .incbin "assets/gfx/window/window_6.pal"
        .incbin "assets/gfx/window/window_7.pal"

; ------------------------------------------------------------------------------
