
; +----------------------------------------------------------------------------+
; |                                                                            |
; |                            FINAL FANTASY VI                                |
; |                                                                            |
; +----------------------------------------------------------------------------+
; | file: ruin.asm                                                             |
; |                                                                            |
; | description: world of ruin cutscene                                        |
; |                                                                            |
; | created: 8/2/2022                                                          |
; +----------------------------------------------------------------------------+

.import RuinCutsceneGfxLZ

; ------------------------------------------------------------------------------

; [ world of ruin ]

WorldOfRuinMain:
@6cf2:  php
        longai
        pha
        phx
        phy
        phb
        phd
        jsr     InitCutscene
        jsr     InitWorldOfRuin
        jsr     WorldOfRuinLoop
        jsr     DisableInterrupts
        longai
        pld
        plb
        ply
        plx
        pla
        plp
        rtl

.a8

; ------------------------------------------------------------------------------

; [ init world of ruin cutscene ]

InitWorldOfRuin:
@6d0f:  jsr     InitHWRegs
        jsr     InitWorldOfRuinPPU
        jsr     InitRAM
        jsr     ClearVRAM
        jsr     ResetTasks
        jsr     LoadWorldOfRuinGfx
        rts

; ------------------------------------------------------------------------------

; [ init ppu registers for world of ruin cutscene ]

InitWorldOfRuinPPU:
@6d22:  phb
        lda     #$00
        pha
        plb
        lda     #$03
        sta     hOBJSEL
        lda     #$82
        sta     hCGSWSEL
        lda     #$50
        sta     hCGADSUB
        lda     #$17
        sta     hTM
        lda     #$01
        sta     hTS
        lda     #$e0
        sta     hCOLDATA
        plb
        rts

; ------------------------------------------------------------------------------

; [ world of ruin cutscene main loop ]

WorldOfRuinLoop:
@6d47:  clr_a
        lda     $19
        bmi     @6d59
        asl
        tax
        jsr     (near RuinCutsceneStateTbl,x)
        jsr     ExecTasks
        jsr     WaitVBlank
        bra     @6d47
@6d59:  ldy     #15
        sty     $15
        lda     #0
        ldy     #near ScreenFadeOutTask
        jsr     CreateTask
@6d66:  ldy     $15
        beq     @6d72
        jsr     ExecTasks
        jsr     WaitVBlank
        bra     @6d66
@6d72:  rts

.enum RUIN_CUTSCENE_STATE
        INIT
        EXPLOSIONS
        FADE_OUT
        SUSTAIN
        TERMINATE

        COUNT
.endenum

RuinCutsceneStateTbl:
        ptr_tbl RUIN_CUTSCENE_STATE

; ------------------------------------------------------------------------------

; [ world of ruin state 0: init ]

        array_label RUIN_CUTSCENE_STATE, RUIN_CUTSCENE_STATE::INIT
@6d7d:  stz     $34
        lda     #$80
        sta     $35
        ldx     #$3000
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$3180
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$31a0
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$3000
        ldy     #near RuinPlanetPalette
        lda     #$04
        jsr     CreateFadePalTask
        ldx     #$3180
        ldy     #near RuinLandPal
        lda     #$04
        jsr     CreateFadePalTask
        ldx     #$31a0
        ldy     #near RuinExpPal
        lda     #$04
        jsr     CreateFadePalTask

; create upper land thread
        lda     #2
        ldy     #near RuinLandThread
        jsr     CreateTask
        longa
        lda     #near RuinLandUpperAnim
        sta     $3500,x

; set movement rate
        lda     #near -4
        sta     $3800,x
        lda     #4
        sta     $3700,x

; 6 second delay before moving
        lda     #6 * 60
        sta     $3600,x
        shorta
        lda     #$72
        sta     $3301,x
        lda     #$80
        sta     $3401,x

; create lower land thread
        lda     #2
        ldy     #near RuinLandThread
        jsr     CreateTask
        longa
        lda     #near RuinLandLowerAnim
        sta     $3500,x

; set movement rate
        lda     #4
        sta     $3800,x
        lda     #near -2
        sta     $3700,x

; 6 second delay before moving
        lda     #6 * 60
        sta     $3600,x
        shorta
        lda     #$50
        sta     $3301,x
        lda     #$a0
        sta     $3401,x
        inc     $19
        lda     #$0f                    ; screen brightness
        sta     $32
        ldy     #3 * 60
        sty     $15
        rts

; ------------------------------------------------------------------------------

; [ world of ruin state 1: start fire and explosion threads ]

        array_label RUIN_CUTSCENE_STATE, RUIN_CUTSCENE_STATE::EXPLOSIONS
@6e27:  ldy     $15
        bne     @6e3a
        inc     $19
        ldy     #18 * 60
        sty     $15
        lda     #0
        ldy     #near RuinFireThread
        jsr     CreateTask
@6e3a:  jsr     UpdateRuinRoundExp
        jsr     UpdateRuinArcExp
        rts

; ------------------------------------------------------------------------------

; [ world of ruin state 2: start fading out ]

        array_label RUIN_CUTSCENE_STATE, RUIN_CUTSCENE_STATE::FADE_OUT
@6e41:  ldy     $15
        bne     @6e6d
        inc     $19
        ldy     #3 * 60
        sty     $15
        ldx     #$3000
        ldy     #near BlackPal
        lda     #$08
        jsr     CreateFadePalTask
        ldx     #$3180
        ldy     #near BlackPal
        lda     #$08
        jsr     CreateFadePalTask
        ldx     #$31a0
        ldy     #near BlackPal
        lda     #$08
        jsr     CreateFadePalTask
@6e6d:  jsr     UpdateRuinRoundExp
        jsr     UpdateRuinArcExp
        rts

; ------------------------------------------------------------------------------

; [ world of ruin state 3: continue fade out ]

        array_label RUIN_CUTSCENE_STATE, RUIN_CUTSCENE_STATE::SUSTAIN
@6e74:  ldy     $15
        bne     @6e7a
        inc     $19
@6e7a:  jsr     UpdateRuinRoundExp
        jsr     UpdateRuinArcExp
        rts

; ------------------------------------------------------------------------------

; [ world of ruin state 4: terminate ]

        array_label RUIN_CUTSCENE_STATE, RUIN_CUTSCENE_STATE::TERMINATE
@6e81:  lda     #$ff
        sta     $19
        clr_a
        sta     $0200
        rts

; ------------------------------------------------------------------------------

; [ world of ruin cutscene fire sprite thread ]

RuinFireThread:
@6e8a:  tax
        jmp     (near RuinFireThreadTbl,x)

.enum RUIN_FIRE_THREAD
        INIT
        SUSTAIN

        COUNT
.endenum

RuinFireThreadTbl:
        ptr_tbl RUIN_FIRE_THREAD

; ------------------------------------------------------------------------------

        array_label RUIN_FIRE_THREAD, RUIN_FIRE_THREAD::INIT
@6e92:  ldx     $1d
        inc     $3a00,x

        array_label RUIN_FIRE_THREAD, RUIN_FIRE_THREAD::SUSTAIN
@6e97:  ldx     $1d
        lda     $3600,x
        bne     @6ed7
        ldy     $3900,x
        phy
        lda     #0
        ldy     #near DefaultAnimTask
        jsr     CreateTask
        ply
        longa
        lda     #near RuinFireAnim
        sta     $3500,x
        shorta
        lda     RuinFirePosTbl,y
        sta     $3301,x
        iny
        lda     RuinFirePosTbl,y
        sta     $3401,x
        iny
        cpy     #$0014
        beq     @6ede
        ldx     $1d
        longa
        tya
        sta     $3900,x
        shorta
        lda     #$10
        sta     $3600,x
@6ed7:  ldx     $1d
        dec     $3600,x
        sec
        rts
@6ede:  ldx     #$3180
        ldy     #near RuinLandFirePal
        jsr     LoadPal
        clc
        rts

; (x,y) positions for fire sprites
RuinFirePosTbl:
@6ee9:  .byte   $70,$9d,$74,$a0,$78,$9e,$7c,$9d,$80,$9c
        .byte   $84,$9f,$88,$a0,$8c,$9f,$90,$a4,$94,$a5

; ------------------------------------------------------------------------------

; [ world of ruin land sprite thread ]

RuinLandThread:
@6efd:  tax
        jmp     (near RuinLandThreadTbl,x)

.enum RUIN_LAND_THREAD
        INIT
        SUSTAIN

        COUNT
.endenum

RuinLandThreadTbl:
        ptr_tbl RUIN_LAND_THREAD

; ------------------------------------------------------------------------------

        array_label RUIN_LAND_THREAD, RUIN_LAND_THREAD::INIT
@6f05:  ldx     $1d
        inc     $3a00,x
        jsr     InitAnimTask
        longa
        lda     #$0294
        sta     $3900,x

        array_label RUIN_LAND_THREAD, RUIN_LAND_THREAD::SUSTAIN
@6f15:  ldx     $1d
        ldy     $3900,x
        beq     @6f47
        ldy     $3600,x
        bne     @6f38
        longa_clc
        lda     $3300,x
        adc     $3700,x
        sta     $3300,x
        lda     $3400,x
        clc
        adc     $3800,x
        sta     $3400,x
        shorta
@6f38:  longa
        dec     $3900,x
        lda     $3600,x
        beq     @6f45
        dec     $3600,x
@6f45:  shorta
@6f47:  jsr     UpdateAnimTask
        sec
        rts

; ------------------------------------------------------------------------------

; [  ]

UpdateRuinArcExp:
@6f4c:  jsr     RuinRand
        and     #%11111
        bne     @6f7a
        lda     #0
        ldy     #near RuinExplosionThread
        jsr     CreateTask
        longa
        lda     #near RuinArcExpAnim
        sta     $3500,x
        shorta
        phx
        jsr     RuinRand
        and     #%11
        asl
        tay
        plx
        lda     _7e6f7b,y
        sta     $3301,x
        lda     _7e6f7b+1,y
        sta     $3401,x
@6f7a:  rts

; (x,y) positions for arc explosions
_7e6f7b:
@6f7b:  .byte   $72,$9a,$7a,$92,$62,$aa,$52,$ba

; ------------------------------------------------------------------------------

; [ get random number (world of ruin cutscene) ]

RuinRand:
@6f83:  clr_a
        inc     $34
        lda     $34
        tax
        lda     f:RNGTbl,x
        sta     $35
        tax
        lda     f:RNGTbl,x
        adc     $35
        rts

; ------------------------------------------------------------------------------

; [ create round explosion ]

UpdateRuinRoundExp:
@6f97:  jsr     RuinRand
        and     #%111
        bne     @6fc8
        lda     #0
        ldy     #near RuinExplosionThread
        jsr     CreateTask
        longa
        lda     #near RuinRoundExpAnim
        sta     $3500,x
        shorta
        phx
        jsr     RuinRand
        plx
        and     #%111111
        adc     #$68
        sta     $3301,x
        phx
        jsr     RuinRand
        plx
        and     #%111111
        adc     #$98
        sta     $3401,x
@6fc8:  rts

; ------------------------------------------------------------------------------

; [ crack animation ]

; unused

@6fc9:  jsr     RuinRand
        and     #%1111
        bne     @6ffa
        lda     #0
        ldy     #near RuinExplosionThread
        jsr     CreateTask
        longa
        lda     #near RuinCrackAnim
        sta     $3500,x
        shorta
        phx
        jsr     RuinRand
        plx
        and     #%11111
        adc     #$68
        sta     $3301,x
        phx
        jsr     RuinRand
        plx
        and     #%11111
        adc     #$98
        sta     $3401,x
@6ffa:  rts

; ------------------------------------------------------------------------------

; [ load graphics for world of ruin cutscene ]

LoadWorldOfRuinGfx:
@6ffb:  ldy     #near RuinCutsceneGfxLZ
        sty     $f3
        lda     #^RuinCutsceneGfxLZ
        sta     $f5
        ldy     #near RuinCutsceneGfxBuf
        sty     $f6
        lda     #^RuinCutsceneGfxBuf
        sta     $f8
        jsl     Decompress_ext
        ldy     #near RuinCutsceneBGGfx
        sty     $e7
        lda     #^RuinCutsceneBGGfx
        sta     $e9
        stz     $ed
        stz     $ee
        ldy     #sizeof_RuinCutsceneBGGfx
        sty     $eb
        ldy     #$3000
        jsr     TfrVRAM
        ldy     #near RuinCutsceneBGTiles
        sty     $e7
        lda     #^RuinCutsceneBGTiles
        sta     $e9
        stz     $ed
        stz     $ee
        ldy     #sizeof_RuinCutsceneBGTiles
        sty     $eb
        ldy     #$0000
        jsr     TfrVRAM
        ldy     #near RuinCutsceneSpriteGfx
        sty     $e7
        lda     #^RuinCutsceneSpriteGfx
        sta     $e9
        stz     $ed
        stz     $ee
        ldy     #sizeof_RuinCutsceneSpriteGfx
        sty     $eb
        ldy     #$6000
        jsr     TfrVRAM
        rts

; ------------------------------------------------------------------------------

; [ world of ruin cutscene explosion sprite thread ]

RuinExplosionThread:
@705a:  tax
        jmp     (near RuinExplosionThreadTbl,x)

RuinExplosionThreadTbl:
@705e:  .addr   _7e7062
        .addr   _7e706a

; ------------------------------------------------------------------------------

; [  ]

_7e7062:
@7062:  ldx     $1d
        inc     $3a00,x
        jsr     InitAnimTask


_7e706a:
@706a:  ldx     $1d
        lda     $3b01,x
        cmp     #$fe
        beq     @7078
        jsr     UpdateAnimTask
        sec
        rts
@7078:  clc
        rts

; ------------------------------------------------------------------------------

RuinLandUpperAnim:
        anim_frame_stop RuinLandUpperSprite

RuinLandUpperSprite:
        .incbin "assets/gfx/ruin_cutscene/land_upper.obj"

; ------------------------------------------------------------------------------

RuinLandLowerAnim:
        anim_frame_stop RuinLandLowerSprite

RuinLandLowerSprite:
        .incbin "assets/gfx/ruin_cutscene/land_lower.obj"

; ------------------------------------------------------------------------------

; round explosion
RuinRoundExpAnim:
        anim_frame RuinRoundExpSprite0, 8
        anim_frame RuinRoundExpSprite1, 8
        anim_frame RuinRoundExpSprite2, 8
        anim_frame_stop RuinBlankSprite

RuinBlankSprite:
@70e6:  .byte   0

RuinRoundExpSprite0:
        .incbin "assets/gfx/ruin_cutscene/round_exp_0.obj"

RuinRoundExpSprite1:
        .incbin "assets/gfx/ruin_cutscene/round_exp_1.obj"

RuinRoundExpSprite2:
        .incbin "assets/gfx/ruin_cutscene/round_exp_2.obj"

; ------------------------------------------------------------------------------

; arc explosion
RuinArcExpAnim:
@70f6:  anim_frame RuinArcExpSprite0, 8
        anim_frame RuinArcExpSprite1, 8
        anim_frame RuinArcExpSprite2, 8
        anim_frame_stop RuinArcExpSprite2

RuinArcExpSprite0:
        .incbin "assets/gfx/ruin_cutscene/arc_exp_0.obj"

RuinArcExpSprite1:
        .incbin "assets/gfx/ruin_cutscene/arc_exp_1.obj"

RuinArcExpSprite2:
        .incbin "assets/gfx/ruin_cutscene/arc_exp_2.obj"

; ------------------------------------------------------------------------------

; fire
RuinFireAnim:
@7119:  anim_frame RuinFireSprite0, 8
        anim_frame RuinFireSprite1, 8
        anim_frame RuinFireSprite2, 8
        anim_frame RuinFireSprite3, 8
        anim_frame RuinFireSprite2, 8
        anim_frame RuinFireSprite1, 8
        anim_frame_loop RuinFireSprite0

RuinFireSprite0:
        .incbin "assets/gfx/ruin_cutscene/fire_0.obj"

RuinFireSprite1:
        .incbin "assets/gfx/ruin_cutscene/fire_1.obj"

RuinFireSprite2:
        .incbin "assets/gfx/ruin_cutscene/fire_2.obj"

RuinFireSprite3:
        .incbin "assets/gfx/ruin_cutscene/fire_3.obj"

; ------------------------------------------------------------------------------

; crack (unused)
RuinCrackAnim:
@7142:  anim_frame RuinCrackSprite0, 8
        anim_frame RuinCrackSprite1, 8
        anim_frame RuinCrackSprite2, 8
        anim_frame RuinCrackSprite3, 8
        anim_frame_stop RuinCrackSprite3

RuinCrackSprite0:
        .incbin "assets/gfx/ruin_cutscene/crack_0.obj"

RuinCrackSprite1:
        .incbin "assets/gfx/ruin_cutscene/crack_1.obj"

RuinCrackSprite2:
        .incbin "assets/gfx/ruin_cutscene/crack_2.obj"

; *** bug: number of sprites is 3, should be 4 ***
RuinCrackSprite3:
        .incbin "assets/gfx/ruin_cutscene/crack_3.obj"

; ------------------------------------------------------------------------------

; planet palette (blue)
RuinPlanetPalette:
        .incbin "assets/gfx/ruin_cutscene/planet.pal"

; land palette (green with red edges)
RuinLandFirePal:
        .incbin "assets/gfx/ruin_cutscene/land_fire.pal"

; land palette (green)
RuinLandPal:
        .incbin "assets/gfx/ruin_cutscene/land.pal"

; explosion palette (red)
RuinExpPal:
        .incbin "assets/gfx/ruin_cutscene/explosion.pal"

; ------------------------------------------------------------------------------

.pushseg
.segment "ruin_cutscene_gfx_wram"

RuinCutsceneGfxBuf:

; 7f/0000
RuinCutsceneBGGfx:
        .incbin "assets/gfx/ruin_cutscene_bg.4bpp"
        calc_size RuinCutsceneBGGfx

; 7f/0fe0
RuinCutsceneBGTiles:
        .incbin "assets/gfx/ruin_cutscene_bg.scr"
        calc_size RuinCutsceneBGTiles

; 7f/16e0
RuinCutsceneSpriteGfx:
        .incbin "assets/gfx/ruin_cutscene_sprite.4bpp"
        calc_size RuinCutsceneSpriteGfx

.popseg

; ------------------------------------------------------------------------------
