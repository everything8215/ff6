
; +----------------------------------------------------------------------------+
; |                                                                            |
; |                              FINAL FANTASY VI                              |
; |                                                                            |
; +----------------------------------------------------------------------------+
; | file: ending_anim.asm                                                      |
; |                                                                            |
; | description: animation data for ending cutscenes                           |
; |                                                                            |
; | created: 9/5/2022                                                          |
; +----------------------------------------------------------------------------+

.segment "ending_anim1"

; ------------------------------------------------------------------------------

; credits mode 7 scrolling data (3 bytes each)
;   +$00: "buttons" pressed
;           axlrudlr by------
;             a: zoom in (move down)
;             x: increase tilt angle (pitch)
;             l: rotate left
;             r: rotate right
;             u: move forward
;             d: move backward
;             l: move left
;             r: move right
;             b: zoom out (move up)
;             y: decrease tilt angle (pitch)
;    $02: duration, $fe to terminate, $ff to repeat

; credits scene 2 (tiny airship 1)
CreditsScrollScene2:
        credits_scroll {MOVE_BACK, ZOOM_OUT}, 60
        credits_scroll {MOVE_BACK, ZOOM_OUT, START}, 60
        credits_scroll {MOVE_BACK, ZOOM_OUT, START}, 60
        credits_scroll {MOVE_BACK, START}, 30
        credits_scroll {MOVE_BACK, PITCH_DOWN, START}, 30
        credits_scroll {MOVE_BACK, PITCH_DOWN}, 30
        credits_scroll {MOVE_BACK, ZOOM_OUT, PITCH_DOWN}, 60
        credits_scroll {MOVE_BACK, PITCH_DOWN}, 60
        credits_scroll MOVE_BACK, 60
        credits_scroll {ZOOM_IN, MOVE_BACK}, 30
        credits_scroll {ZOOM_IN, MOVE_BACK, START}, 30
        credits_scroll {MOVE_BACK, START}, 120
        credits_scroll MOVE_BACK, 30
        credits_scroll {ZOOM_IN, MOVE_BACK}, 60
        credits_scroll MOVE_BACK, 180
        credits_scroll MOVE_BACK, 180
        credits_scroll MOVE_BACK, 180
        credits_scroll MOVE_BACK, 180
        credits_scroll MOVE_BACK, 180
        credits_scroll MOVE_BACK, 180
        credits_scroll {PITCH_UP, MOVE_BACK}, 30
        credits_scroll {ZOOM_IN, PITCH_UP, MOVE_BACK}, 60
        credits_scroll {PITCH_UP, MOVE_BACK}, 60
        credits_scroll MOVE_BACK, 60
        credits_scroll {MOVE_BACK, MOVE_RIGHT}, 60
        credits_scroll {MOVE_BACK, SELECT}, 120
        credits_scroll {MOVE_BACK, ZOOM_OUT}, 60
        credits_scroll MOVE_BACK, 180
        credits_scroll_stop MOVE_BACK

; unused
        credits_scroll {ZOOM_OUT, START}, 180
        credits_scroll {MOVE_BACK, START}, 180
        credits_scroll {MOVE_BACK, PITCH_DOWN, START}, 30
        credits_scroll {MOVE_BACK, PITCH_DOWN}, 180
        credits_scroll MOVE_BACK, 180
        credits_scroll_stop MOVE_BACK

; credits scene 3 (sea with boat 1)
CreditsScrollScene3:
@8ad9:  credits_scroll {MOVE_FORWARD, ZOOM_OUT, PITCH_DOWN}, 60
        credits_scroll {MOVE_FORWARD, ZOOM_OUT, PITCH_DOWN}, 60
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll SELECT, 30
        credits_scroll {MOVE_BACK, PITCH_DOWN}, 30
        credits_scroll {MOVE_BACK, ZOOM_OUT}, 60
        credits_scroll {MOVE_LEFT, SELECT}, 97
        credits_scroll {ZOOM_IN, MOVE_LEFT}, 70
        credits_scroll_stop MOVE_LEFT

; credits scene 6 (land without sprites)
CreditsScrollScene6:
@8afa:  credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 10
        credits_scroll MOVE_FORWARD, 120
        credits_scroll {MOVE_FORWARD, ZOOM_OUT, PITCH_DOWN}, 90
        credits_scroll {MOVE_FORWARD, PITCH_DOWN}, 20
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll {MOVE_FORWARD, START}, 30
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll MOVE_FORWARD, 180
        credits_scroll {MOVE_FORWARD, SELECT}, 10
        credits_scroll {MOVE_FORWARD, SELECT, PITCH_DOWN}, 30
        credits_scroll_stop  MOVE_FORWARD

; credits scene 4 (sea with airship 1)
CreditsScrollScene4:
@8b36:  credits_scroll_stop MOVE_RIGHT

; credits scene 5 (airship/land with birds 1)
CreditsScrollScene5:
@8b39:  credits_scroll_stop MOVE_BACK

; clouds 1
CreditsScrollClouds1:
@8b3c:  credits_scroll MOVE_FORWARD, 180
        credits_scroll_stop  MOVE_FORWARD

; clouds 2
CreditsScrollClouds2:
@8b42:  credits_scroll_stop {MOVE_FORWARD, ZOOM_OUT, START}

; ------------------------------------------------------------------------------

; book animation 2 ("and you")
BookAnim2:
        anim_frame BookAnimTiles1, 8
        anim_frame BookAnimTiles2, 8
        anim_frame BookAnimTiles3, 8
        anim_frame BookAnimTiles4, 8
        anim_frame_loop  BookAnimTiles4

; terminate book animation
BookAnimEnd:
        anim_frame BookAnimTiles1, 8
        anim_frame BookAnimTiles2, 8
        anim_frame BookAnimTiles3, 8
        anim_frame BookAnimTiles5, 8
        anim_frame_stop  BookAnimTiles0

; book animation 1
BookAnim1:
        anim_frame BookAnimTiles1, 8
        anim_frame BookAnimTiles2, 8
        anim_frame BookAnimTiles3, 8
        anim_frame BookAnimTiles4, 8
        anim_frame_loop  BookAnimTiles4

; book animation (Strago's ending scene)
BookAnimStrago:
        anim_frame BookAnimTiles1, 8
        anim_frame BookAnimTiles2, 8
        anim_frame BookAnimTiles3, 8
        anim_frame BookAnimTiles4, 8
        anim_frame_loop  BookAnimTiles4

; book animation tile data

.mac book_anim src_addr
        .word   14 * 2                  ; +$00 width in bytes (tiles * 2)
        .word   6                       ; +$02 height in tiles
        .addr   src_addr                ; +$04 source address
        op_pos  .word, BG1A, {8, 10}    ; +$06 destination address
.endmac

BookAnimTiles0:
        book_anim $0bc8

BookAnimTiles1:
        book_anim $0be4

BookAnimTiles2:
        book_anim $0d48

BookAnimTiles3:
        book_anim $0d64

BookAnimTiles4:
        book_anim $0ec8

BookAnimTiles5:
        book_anim $0ee4

; ------------------------------------------------------------------------------

; airship going left
AirshipLeftAnim:
        anim_frame AirshipLeftSprite0, 2
        anim_frame AirshipLeftSprite1, 2
        anim_frame_loop  AirshipLeftSprite1

AirshipLeftSprite0:
        .incbin "assets/gfx/ending/sprite/airship_left_0.obj"

AirshipLeftSprite1:
        .incbin "assets/gfx/ending/sprite/airship_left_1.obj"

; ------------------------------------------------------------------------------

; shadow under airship
AirshipShadowAnim:
        anim_frame AirshipShadowSprite0, 43
        anim_frame AirshipShadowSprite1, 43
        anim_frame AirshipShadowSprite2, 43
        anim_frame AirshipShadowSprite3, 43
        anim_frame AirshipShadowSprite2, 43
        anim_frame AirshipShadowSprite1, 43
        anim_frame_loop  AirshipShadowSprite0

AirshipShadowSprite0:
        .incbin "assets/gfx/ending/sprite/airship_shadow_0.obj"

AirshipShadowSprite1:
        .incbin "assets/gfx/ending/sprite/airship_shadow_1.obj"

AirshipShadowSprite2:
        .incbin "assets/gfx/ending/sprite/airship_shadow_2.obj"

AirshipShadowSprite3:
        .incbin "assets/gfx/ending/sprite/airship_shadow_3.obj"

; ------------------------------------------------------------------------------

; airship going right
AirshipRightAnim:
        anim_frame AirshipRightSprite0, 2
        anim_frame AirshipRightSprite1, 2
        anim_frame_loop AirshipRightSprite1

AirshipRightSprite0:
        .incbin "assets/gfx/ending/sprite/airship_right_0.obj"

AirshipRightSprite1:
        .incbin "assets/gfx/ending/sprite/airship_right_1.obj"

; ------------------------------------------------------------------------------

; big airship
BigAirshipAnim:
        anim_frame_stop BigAirshipSprite

BigAirshipSprite:
        .incbin "assets/gfx/ending/sprite/big_airship.obj"

; ------------------------------------------------------------------------------

; tiny airship
TinyAirshipAnim:
        anim_frame_stop TinyAirshipSprite

TinyAirshipSprite:
        .incbin "assets/gfx/ending/sprite/tiny_airship.obj"

TinyAirshipShadowAnim:
        anim_frame TinyAirshipShadowSprite, 1
        anim_frame CreditsBlankSprite, 1
        anim_frame_loop CreditsBlankSprite

TinyAirshipShadowSprite:
        .incbin "assets/gfx/ending/sprite/tiny_airship_shadow.obj"

CreditsBlankSprite:
@8d0a:  .byte   0

; ------------------------------------------------------------------------------

; airship splash
AirshipSplashAnim:
@8d0b:  anim_frame AirshipSplashSprite0, 6
        anim_frame AirshipSplashSprite1, 6
        anim_frame AirshipSplashSprite2, 6
        anim_frame AirshipSplashSprite3, 6
        anim_frame_stop CreditsBlankSprite

AirshipSplashSprite0:
        .incbin "assets/gfx/ending/sprite/water_splash_0.obj"

AirshipSplashSprite1:
        .incbin "assets/gfx/ending/sprite/water_splash_1.obj"

AirshipSplashSprite2:
        .incbin "assets/gfx/ending/sprite/water_splash_2.obj"

AirshipSplashSprite3:
        .incbin "assets/gfx/ending/sprite/water_splash_3.obj"

; ------------------------------------------------------------------------------

; big airship propeller (left side, cw)
AirshipPropellerLeftAnim:
@8d3e:  anim_frame AirshipPropellerLeftSprite0, 1
        anim_frame AirshipPropellerLeftSprite1, 1
        anim_frame AirshipPropellerLeftSprite2, 1
        anim_frame AirshipPropellerLeftSprite3, 1
        anim_frame_loop AirshipPropellerLeftSprite3

AirshipPropellerLeftSprite0:
        .incbin "assets/gfx/ending/sprite/propeller_left_0.obj"

AirshipPropellerLeftSprite1:
        .incbin "assets/gfx/ending/sprite/propeller_left_1.obj"

AirshipPropellerLeftSprite2:
        .incbin "assets/gfx/ending/sprite/propeller_left_2.obj"

AirshipPropellerLeftSprite3:
        .incbin "assets/gfx/ending/sprite/propeller_left_3.obj"

; ------------------------------------------------------------------------------

; big airship propeller (right side, ccw)

AirshipPropellerRightAnim:
@8d91:  anim_frame AirshipPropellerRightSprite0, 1
        anim_frame AirshipPropellerRightSprite1, 1
        anim_frame AirshipPropellerRightSprite2, 1
        anim_frame AirshipPropellerRightSprite3, 1
        anim_frame_loop AirshipPropellerRightSprite3

AirshipPropellerRightSprite0:
        .incbin "assets/gfx/ending/sprite/propeller_right_0.obj"

AirshipPropellerRightSprite1:
        .incbin "assets/gfx/ending/sprite/propeller_right_1.obj"

AirshipPropellerRightSprite2:
        .incbin "assets/gfx/ending/sprite/propeller_right_2.obj"

AirshipPropellerRightSprite3:
        .incbin "assets/gfx/ending/sprite/propeller_right_3.obj"

; ------------------------------------------------------------------------------

.macro make_ending_char_name_anim name, x1, x2
        .addr   .ident(.sprintf("Ending%sNameAnim1", name))
        .byte   x1
        .addr   .ident(.sprintf("Ending%sNameAnim2", name))
        .byte   x2
.endmac

EndingCharNameAnimList:
.if LANG_EN
@8de4:  make_ending_char_name_anim "Terra",     $40, $00
        make_ending_char_name_anim "Locke",     $4c, $8c
        make_ending_char_name_anim "Cyan",      $38, $68
        make_ending_char_name_anim "Shadow",    $60, $00
        make_ending_char_name_anim "Edgar",     $30, $98
        make_ending_char_name_anim "Sabin",     $2c, $90
        make_ending_char_name_anim "Celes",     $48, $00
        make_ending_char_name_anim "Strago",    $48, $00
        make_ending_char_name_anim "Relm",      $48, $00
        make_ending_char_name_anim "Setzer",    $38, $78
        make_ending_char_name_anim "Mog",       $6c, $00
        make_ending_char_name_anim "Gau",       $6c, $00
        make_ending_char_name_anim "Gogo",      $68, $00
        make_ending_char_name_anim "Umaro",     $64, $00
.else
        make_ending_char_name_anim "Terra",     $40, $00
        make_ending_char_name_anim "Locke",     $50, $88
        make_ending_char_name_anim "Cyan",      $30, $78
        make_ending_char_name_anim "Shadow",    $60, $00
        make_ending_char_name_anim "Edgar",     $30, $98
        make_ending_char_name_anim "Sabin",     $30, $90
        make_ending_char_name_anim "Celes",     $48, $00
        make_ending_char_name_anim "Strago",    $40, $00
        make_ending_char_name_anim "Relm",      $48, $00
        make_ending_char_name_anim "Setzer",    $38, $78
        make_ending_char_name_anim "Mog",       $6c, $00
        make_ending_char_name_anim "Gau",       $6c, $00
        make_ending_char_name_anim "Gogo",      $68, $00
        make_ending_char_name_anim "Umaro",     $64, $00
.endif

; "as"
EndingCharAsAnim:
@8e38:  anim_frame_stop EndingCharAsSprite

EndingTerraNameAnim1:
@8e3b:  anim_frame_stop EndingTerraNameSprite

EndingTerraNameAnim2:
@8e3e:  anim_frame_stop EndingBlankNameSprite

EndingLockeNameAnim1:
@8e41:  anim_frame_stop EndingLockeNameSprite

EndingLockeNameAnim2:
@8e44:  anim_frame_stop EndingBlankNameSprite

EndingCyanNameAnim1:
@8e47:  anim_frame_stop EndingCyanNameSprite1

EndingCyanNameAnim2:
@8e4a:  anim_frame_stop EndingCyanNameSprite2

EndingShadowNameAnim1:
@8e4d:  anim_frame_stop EndingShadowNameSprite

EndingShadowNameAnim2:
@8e50:  anim_frame_stop EndingBlankNameSprite

EndingEdgarNameAnim1:
@8e53:  anim_frame_stop EndingEdgarNameSprite

EndingEdgarNameAnim2:
@8e56:  anim_frame_stop EndingFigaroNameSprite

EndingSabinNameAnim1:
@8e59:  anim_frame_stop EndingSabinNameSprite

EndingSabinNameAnim2:
@8e5c:  anim_frame_stop EndingFigaroNameSprite

EndingCelesNameAnim1:
@8e5f:  anim_frame_stop EndingCelesNameSprite

EndingCelesNameAnim2:
@8e62:  anim_frame_stop EndingBlankNameSprite

EndingStragoNameAnim1:
@8e65:  anim_frame_stop EndingStragoNameSprite

EndingStragoNameAnim2:
@8e68:  anim_frame_stop EndingBlankNameSprite

EndingRelmNameAnim1:
@8e6b:  anim_frame_stop EndingRelmNameSprite

EndingRelmNameAnim2:
@8e6e:  anim_frame_stop EndingBlankNameSprite

EndingSetzerNameAnim1:
@8e71:  anim_frame_stop EndingSetzerNameSprite1

EndingSetzerNameAnim2:
@8e74:  anim_frame_stop EndingSetzerNameSprite2

EndingMogNameAnim1:
@8e77:  anim_frame_stop EndingMogNameSprite

EndingMogNameAnim2:
@8e7a:  anim_frame_stop EndingBlankNameSprite

EndingGauNameAnim1:
@8e7d:  anim_frame_stop EndingGauNameSprite

EndingGauNameAnim2:
@8e80:  anim_frame_stop EndingBlankNameSprite

EndingGogoNameAnim1:
@8e83:  anim_frame_stop EndingGogoNameSprite

EndingGogoNameAnim2:
@8e86:  anim_frame_stop EndingBlankNameSprite

EndingUmaroNameAnim1:
@8e89:  anim_frame_stop EndingUmaroNameSprite

EndingUmaroNameAnim2:
@8e8c:  anim_frame_stop EndingBlankNameSprite

; "as"
EndingCharAsSprite:
        .incbin "assets/gfx/ending/sprite/as_name.obj"

; in the japanese version it's "Tina Branford"
EndingTerraNameSprite:
        .incbin "assets/gfx/ending/sprite/terra_name.obj"

; displays "Lock Cole" [sic] in the japanese version
EndingLockeNameSprite:
        .incbin "assets/gfx/ending/sprite/locke_name.obj"

EndingBlankNameSprite:
@8f5a:  .byte   0

; in the japanese version it's "Cayenne"
EndingCyanNameSprite1:
        .incbin "assets/gfx/ending/sprite/cyan_name_1.obj"

EndingCyanNameSprite2:
        .incbin "assets/gfx/ending/sprite/cyan_name_2.obj"

EndingShadowNameSprite:
        .incbin "assets/gfx/ending/sprite/shadow_name.obj"

EndingEdgarNameSprite:
        .incbin "assets/gfx/ending/sprite/edgar_name.obj"

EndingFigaroNameSprite:
        .incbin "assets/gfx/ending/sprite/figaro_name.obj"

; in the japanese version it's "Mash Rene"
EndingSabinNameSprite:
        .incbin "assets/gfx/ending/sprite/sabin_name.obj"

EndingCelesNameSprite:
        .incbin "assets/gfx/ending/sprite/celes_name.obj"

; in the japanese version it's "Stragus"
EndingStragoNameSprite:
        .incbin "assets/gfx/ending/sprite/strago_name.obj"

EndingRelmNameSprite:
        .incbin "assets/gfx/ending/sprite/relm_name.obj"

EndingSetzerNameSprite1:
        .incbin "assets/gfx/ending/sprite/setzer_name_1.obj"

EndingSetzerNameSprite2:
        .incbin "assets/gfx/ending/sprite/setzer_name_2.obj"

EndingMogNameSprite:
        .incbin "assets/gfx/ending/sprite/mog_name.obj"

EndingGauNameSprite:
        .incbin "assets/gfx/ending/sprite/gau_name.obj"

EndingGogoNameSprite:
        .incbin "assets/gfx/ending/sprite/gogo_name.obj"

EndingUmaroNameSprite:
        .incbin "assets/gfx/ending/sprite/umaro_name.obj"

; ------------------------------------------------------------------------------

; sprite data at c2/93f7, show for 6 frames (0.1s)
SetzerCardAnim:
@92fa:  anim_frame SetzerCardSprite4, 6
        anim_frame SetzerCardSprite7, 6
        anim_frame SetzerCardSprite3, 6
        anim_frame SetzerCardSprite2, 6
        anim_frame SetzerCardSprite1, 6
        anim_frame SetzerCardSprite0, 6
        anim_frame SetzerCardSprite1, 6
        anim_frame SetzerCardSprite2, 6
        anim_frame SetzerCardSprite3, 6
        anim_frame SetzerCardSprite7, 6
        anim_frame SetzerCardSprite4, 6
        anim_frame SetzerCardSprite5, 6
        anim_frame SetzerCardSprite6, 12
        anim_frame SetzerCardSprite5, 6
        anim_frame_loop SetzerCardSprite5

SetzerCardSprite0:
        .incbin "assets/gfx/ending/sprite/setzer_card_0.obj"

SetzerCardSprite1:
        .incbin "assets/gfx/ending/sprite/setzer_card_1.obj"

SetzerCardSprite2:
        .incbin "assets/gfx/ending/sprite/setzer_card_2.obj"

SetzerCardSprite3:
        .incbin "assets/gfx/ending/sprite/setzer_card_3.obj"

SetzerCardSprite4:
        .incbin "assets/gfx/ending/sprite/setzer_card_4.obj"

SetzerCardSprite5:
        .incbin "assets/gfx/ending/sprite/setzer_card_5.obj"

SetzerCardSprite6:
        .incbin "assets/gfx/ending/sprite/setzer_card_6.obj"

SetzerCardSprite7:
        .incbin "assets/gfx/ending/sprite/setzer_card_7.obj"

; ------------------------------------------------------------------------------

; shadow apple animation data

ShadowAppleAnim:
        anim_frame ShadowAppleSprite0, 180
        anim_frame ShadowAppleSprite0, 180
        anim_frame ShadowAppleSprite0, 180
        anim_frame ShadowAppleSprite1, 16
        anim_frame ShadowAppleSprite2, 64
        anim_frame_stop ShadowAppleSprite2

ShadowAppleSprite0:
        .incbin "assets/gfx/ending/sprite/shadow_apple_0.obj"

ShadowAppleSprite1:
        .incbin "assets/gfx/ending/sprite/shadow_apple_1.obj"

ShadowAppleSprite2:
        .incbin "assets/gfx/ending/sprite/shadow_apple_2.obj"

; ------------------------------------------------------------------------------

; ending/credits bg palettes

; sky -> bg palette 0 (credits scene 4, 5, 7)
_c2953c:
        .incbin "assets/gfx/ending/sky.pal"

; glimmer -> sprite palette 4 (ending)
_c2955c:
        .incbin "assets/gfx/ending/glimmer.pal"

; gogo eye -> sprite palette 4 (ending)
_c2957c:
        .incbin "assets/gfx/ending/gogo_eye.pal"

; airship above clouds (on bg layer) -> bg palette 0, bg palette 1 (credits)
; credits scene 1 and airship with jet trails
_c2959c:
        .incbin "assets/gfx/ending/bg_airship.pal"

; bg airship palette -> bg palette 1 (credits)
; identical to previous palette except for color 0
_c295bc:
        .incbin "assets/gfx/ending/ending_4.pal"

; sea -> bg palette 2 (credits)
CreditsSeaPal:
        .incbin "assets/gfx/ending/sea.pal"

; clouds -> bg palette 3 (credits)
CreditsCloudsPal:
        .incbin "assets/gfx/ending/clouds.pal"

; trees -> bg palette 4 (credits)
CreditsForestPal:
        .incbin "assets/gfx/ending/forest.pal"

; lake -> bg palette 6 (credits)
CreditsLakePal:
        .incbin "assets/gfx/ending/lake.pal"

; grass -> bg palette 7 (credits)
CreditsGrassPal:
        .incbin "assets/gfx/ending/grass.pal"

; 8-color dark bg palette -> bg palette 1 (ending)
EndingDarkBGPal:
        .incbin "assets/gfx/ending/book.pal"

; 16-color bg palette -> bg palette 2 (ending)
EndingBGPal:
        .incbin "assets/gfx/ending/table_1.pal"

; unused ending bg palette (unused)
        .incbin "assets/gfx/ending/ending_12.pal"

; 8-color light bg palette -> bg palette 5 (ending)
EndingLightBGPal:
        .incbin "assets/gfx/ending/table_2.pal"

; fade bars gradient -> bg palette 6 (ending)
EndingGradientPal:
        .incbin "assets/gfx/ending/gradient.pal"

; unused ending bg palette (unused)
        .incbin "assets/gfx/ending/ending_15.pal"

; ------------------------------------------------------------------------------

; ending/credits font/sprite palettes

; small font -> sprite palette 5 (credits)
_c2973c:
        .incbin "assets/gfx/ending/small_font.pal"

; big font -> sprite palette 4 (credits)
_c29744:
        .incbin "assets/gfx/ending/big_font.pal"

; small font (inverted) -> sprite palette 5 (credits)
_c2974c:
        .incbin "assets/gfx/ending/small_font_inv.pal"

; big font (inverted)
;   -> sprite palette 1 and bg palette 0 (ending)
;   -> sprite palette 5 (credits)
_c29754:
        .incbin "assets/gfx/ending/big_font_inv.pal"
; @9754:  .word   $0000,$7fff,$56b4,$4c60  ; bg3 palette 0
;         .word   $0000,$7fff,$4c60,$7fff  ; bg3 palette 1
;         .word   $0000,$0000,$0000,$0000  ; bg3 palette 2
;         .word   $0000,$0000,$0000,$0000  ; bg3 palette 3

; ending sprites -> sprite palette 4 (and 2 for setzer's card sprites)
; identical to "table" bg palette except for a slight difference in color 7
EndingSpritePal:
        .incbin "assets/gfx/ending/ending_sprite.pal"

; big airship main -> sprite palette 1 (credits)
CreditsAirshipPal:
        .incbin "assets/gfx/ending/side_airship.pal"

; boat -> sprite palette 2 (credits)
CreditsShipPal:
        .incbin "assets/gfx/ending/ship.pal"

; big airship cockpit -> sprite palette 3 (credits)
CreditsBigAirshipLowerPal:
        .incbin "assets/gfx/ending/big_airship_lower.pal"

; big airship balloon -> sprite palette 0 (credits)
CreditsBigAirshipUpperPal:
        .incbin "assets/gfx/ending/big_airship_upper.pal"

; water splash -> sprite palette 7 (credits)
CreditsWaterSplashPal:
        .incbin "assets/gfx/ending/water_splash.pal"

; birds -> sprite palette 6 (credits)
CreditsBirdsPal:
        .incbin "assets/gfx/ending/birds.pal"

; ------------------------------------------------------------------------------

; data for expanding ending font to 16x16 tiles (medium size only)

ExpandCreditsFontTbl:
@9854:  .byte   $00,$01,$02,$03,$04,$05,$06,$07  ; A-H
        .byte   $10,$11,$12,$13,$14,$15,$16,$17
        .byte   $08,$09,$0a,$0b,$0c,$0d,$0e,$0f  ; I-P
        .byte   $18,$19,$1a,$1b,$1c,$1d,$1e,$1f
        .byte   $20,$21,$22,$23,$24,$25,$26,$27  ; Q-X
        .byte   $30,$31,$32,$33,$34,$35,$36,$37
        .byte   $28,$29,$2a,$2b,$2c,$2d,$2e,$2f  ; Y-Z and unused tiles
        .byte   $38,$39,$3a,$3b,$3c,$3d,$3e,$3f

; ------------------------------------------------------------------------------

; credits text sprite data (4 bytes each)
;   +$00: text location in wram buffer (+$7e0000)
;    $02: x position
;    $03: y position

.macro def_credits_sprite buf_ptr, xx, yy
        .addr   buf_ptr
        .byte   xx, yy
.endmac

; scene 1

CreditsSpritesScene1Page1:
@9894:  def_credits_sprite $9d89,$60,$88  ; producer
        def_credits_sprite $9dcf,$38,$98  ; hironobu
        def_credits_sprite $9e15,$80,$98  ; sakaguchi
        calc_size CreditsSpritesScene1Page1

; scene 2

CreditsSpritesScene2Page1:
@98a0:  def_credits_sprite $9d89,$60,$88
        def_credits_sprite $9f2d,$40,$98
        def_credits_sprite $9f73,$90,$98
        def_credits_sprite $9fb9,$4c,$ac
        def_credits_sprite $9fff,$94,$ac
        calc_size CreditsSpritesScene2Page1

CreditsSpritesScene2Page2:
@98b4:  def_credits_sprite $9dcf,$44,$88
        def_credits_sprite $9e15,$6c,$88
        def_credits_sprite $a045,$58,$98
        def_credits_sprite $a08b,$78,$98
        def_credits_sprite $a0d1,$48,$ac
        def_credits_sprite $a117,$88,$ac
        calc_size CreditsSpritesScene2Page2

CreditsSpritesScene2Page3:
@98cc:  def_credits_sprite $9e5b,$40,$88
        def_credits_sprite $9ea1,$80,$88
        def_credits_sprite $a15d,$3c,$98
        def_credits_sprite $a1a3,$7c,$98
        def_credits_sprite $a1e9,$48,$ac
        def_credits_sprite $a22f,$80,$ac
        calc_size CreditsSpritesScene2Page3

CreditsSpritesScene2Page4:
@98e4:  def_credits_sprite $9e5b,$40,$88
        def_credits_sprite $9ea1,$80,$88
        def_credits_sprite $a275,$50,$98
        def_credits_sprite $a2bb,$80,$98
        def_credits_sprite $a301,$48,$ac
        def_credits_sprite $a347,$88,$ac
        calc_size CreditsSpritesScene2Page4

CreditsSpritesScene2Page5:
@98fc:  def_credits_sprite $9ee7,$6c,$88
        def_credits_sprite $a38d,$4c,$98
        def_credits_sprite $a3d3,$7c,$98
        calc_size CreditsSpritesScene2Page5

CreditsSpritesScene2Page6:
@9908:  def_credits_sprite $a5bd,$50,$88
        def_credits_sprite $a603,$80,$88
        def_credits_sprite $a419,$44,$98
        def_credits_sprite $a45f,$94,$98
        calc_size CreditsSpritesScene2Page6

CreditsSpritesScene2Page7:
@9918:  def_credits_sprite $a649,$48,$88
        def_credits_sprite $a68f,$80,$88
        def_credits_sprite $a4a5,$44,$98
        def_credits_sprite $a4eb,$8c,$98
        def_credits_sprite $a531,$4c,$ac
        def_credits_sprite $a577,$94,$ac
        calc_size CreditsSpritesScene2Page7

; scene 3

CreditsSpritesScene3Page1:
@9930:  def_credits_sprite $9ea1,$4c,$88
        def_credits_sprite $9dcf,$7c,$88
        def_credits_sprite $9ee7,$3c,$98
        def_credits_sprite $9f2d,$8c,$98
        def_credits_sprite $9f73,$58,$ac
        def_credits_sprite $9fb9,$88,$ac
        def_credits_sprite $9fff,$50,$c0
        def_credits_sprite $a045,$88,$c0
        calc_size CreditsSpritesScene3Page1

CreditsSpritesScene3Page2:
@9950:  def_credits_sprite $9d89,$4c,$88
        def_credits_sprite $9dcf,$7c,$88
        def_credits_sprite $a08b,$48,$98
        def_credits_sprite $a0d1,$88,$98
        def_credits_sprite $a117,$3c,$ac
        def_credits_sprite $a15d,$7c,$ac
        calc_size CreditsSpritesScene3Page2

CreditsSpritesScene3Page3:
@9968:  def_credits_sprite $9e15,$3c,$88
        def_credits_sprite $9e5b,$74,$88
        def_credits_sprite $a1a3,$48,$98
        def_credits_sprite $a1e9,$88,$98
        def_credits_sprite $a22f,$4c,$ac
        def_credits_sprite $a275,$8c,$ac
        calc_size CreditsSpritesScene3Page3

CreditsSpritesScene3Page4:
@9980:  def_credits_sprite $a68f,$3c,$88
        def_credits_sprite $9e5b,$74,$88
        def_credits_sprite $a2bb,$3c,$98
        def_credits_sprite $a301,$7c,$98
        calc_size CreditsSpritesScene3Page4

; scene 4

CreditsSpritesScene4Page1:
@9990:  def_credits_sprite $9d89,$40,$88
        def_credits_sprite $9dcf,$70,$88
        def_credits_sprite $9fb9,$54,$98
        def_credits_sprite $9fff,$8c,$98
        calc_size CreditsSpritesScene4Page1

CreditsSpritesScene4Page2:
@99a0:  def_credits_sprite $9e15,$24,$88
        def_credits_sprite $9e5b,$5c,$88
        def_credits_sprite $9ea1,$9c,$88
        def_credits_sprite $a045,$40,$98
        def_credits_sprite $a08b,$90,$98
        calc_size CreditsSpritesScene4Page2

CreditsSpritesScene4Page3:
@99b4:  def_credits_sprite $9ee7,$28,$88
        def_credits_sprite $9e5b,$58,$88
        def_credits_sprite $9ea1,$98,$88
        def_credits_sprite $a0d1,$44,$98
        def_credits_sprite $a117,$8c,$98
        def_credits_sprite $a15d,$4c,$ac
        def_credits_sprite $a1a3,$8c,$ac
        def_credits_sprite $a1e9,$48,$c0
        def_credits_sprite $a22f,$90,$c0
        calc_size CreditsSpritesScene4Page3

CreditsSpritesScene4Page4:
@99d8:  def_credits_sprite $9ee7,$28,$88
        def_credits_sprite $9e5b,$58,$88
        def_credits_sprite $9ea1,$98,$88
        def_credits_sprite $a275,$4c,$98
        def_credits_sprite $a2bb,$7c,$98
        def_credits_sprite $a301,$50,$ac
        def_credits_sprite $a347,$80,$ac
        def_credits_sprite $a38d,$3c,$c0
        def_credits_sprite $a3d3,$8c,$c0
        calc_size CreditsSpritesScene4Page4

CreditsSpritesScene4Page5:
@99fc:  def_credits_sprite $9ee7,$28,$88
        def_credits_sprite $9e5b,$58,$88
        def_credits_sprite $9ea1,$98,$88
        def_credits_sprite $a531,$38,$98
        def_credits_sprite $a45f,$88,$98
        def_credits_sprite $a4a5,$44,$ac
        def_credits_sprite $a4eb,$8c,$ac
        def_credits_sprite $a419,$40,$c0
        def_credits_sprite $a5bd,$90,$c0
        calc_size CreditsSpritesScene4Page5

CreditsSpritesScene4Page6:
@9a20:  def_credits_sprite $9f2d,$1c,$88
        def_credits_sprite $9e5b,$5c,$88
        def_credits_sprite $9ea1,$9c,$88
        def_credits_sprite $a603,$48,$98
        def_credits_sprite $a08b,$88,$98
        calc_size CreditsSpritesScene4Page6

CreditsSpritesScene4Page7:
@9a34:  def_credits_sprite $9f73,$24,$88
        def_credits_sprite $9e5b,$5c,$88
        def_credits_sprite $9ea1,$9c,$88
        def_credits_sprite $a649,$44,$98
        def_credits_sprite $a68f,$8c,$98
        calc_size CreditsSpritesScene4Page7

; scene 5

CreditsSpritesScene5Page1:
@9a48:  def_credits_sprite $9d89,$48,$88
        def_credits_sprite $9dcf,$78,$88
        def_credits_sprite $9fb9,$4c,$98
        def_credits_sprite $9fff,$74,$98
        calc_size CreditsSpritesScene5Page1

CreditsSpritesScene5Page2:
@9a58:  def_credits_sprite $9d89,$50,$88
        def_credits_sprite $9e15,$80,$88
        def_credits_sprite $a045,$4c,$98
        def_credits_sprite $a08b,$84,$98
        def_credits_sprite $a0d1,$40,$ac
        def_credits_sprite $a117,$90,$ac
        calc_size CreditsSpritesScene5Page2

CreditsSpritesScene5Page3:
@9a70:  def_credits_sprite $9d89,$50,$88
        def_credits_sprite $9e15,$80,$88
        def_credits_sprite $a15d,$40,$98
        def_credits_sprite $a1a3,$88,$98
        def_credits_sprite $a1e9,$54,$ac
        def_credits_sprite $a22f,$7c,$ac
        calc_size CreditsSpritesScene5Page3

CreditsSpritesScene5Page4:
@9a88:  def_credits_sprite $9e5b,$48,$88
        def_credits_sprite $9ea1,$80,$88
.if ::LANG_EN
        def_credits_sprite $a275,$5c,$94
        def_credits_sprite $a2bb,$94,$94
        def_credits_sprite $a301,$60,$a8
        def_credits_sprite $a347,$88,$a8
; translator Ted Woolsey added in English translation
        def_credits_sprite $a7ed,$58,$bc
        def_credits_sprite $a761,$54,$c8
        def_credits_sprite $a7a7,$74,$c8
.else
        def_credits_sprite $a275,$5c,$98
        def_credits_sprite $a2bb,$94,$98
        def_credits_sprite $a301,$60,$ac
        def_credits_sprite $a347,$88,$ac
.endif
        calc_size CreditsSpritesScene5Page4

CreditsSpritesScene5Page5:
@9aac:  def_credits_sprite $9ee7,$44,$88
        def_credits_sprite $9dcf,$7c,$88
        def_credits_sprite $a38d,$3c,$98
        def_credits_sprite $a3d3,$84,$98
        def_credits_sprite $a419,$50,$ac
        def_credits_sprite $a45f,$88,$ac
        calc_size CreditsSpritesScene5Page5

CreditsSpritesScene5Page6:
@9ac4:  def_credits_sprite $9ee7,$44,$88
        def_credits_sprite $9dcf,$7c,$88
        def_credits_sprite $a4a5,$40,$98
        def_credits_sprite $a4eb,$88,$98
        def_credits_sprite $a531,$48,$ac
        def_credits_sprite $a577,$80,$ac
        calc_size CreditsSpritesScene5Page6

CreditsSpritesScene5Page7:
@9adc:  def_credits_sprite $9f2d,$38,$88
        def_credits_sprite $9f73,$88,$88
        def_credits_sprite $a649,$4c,$98
        def_credits_sprite $a68f,$84,$98
        def_credits_sprite $a6d5,$40,$ac
        def_credits_sprite $a71b,$80,$ac
        calc_size CreditsSpritesScene5Page7

; scene 6

CreditsSpritesScene6Page1:
@9af4:  def_credits_sprite $9d89,$40,$40
        def_credits_sprite $9dcf,$68,$40
        def_credits_sprite $9f73,$60,$54
        def_credits_sprite $9fb9,$60,$60
        def_credits_sprite $9fff,$60,$6c
        def_credits_sprite $a045,$60,$78
        def_credits_sprite $a08b,$60,$84
        def_credits_sprite $a0d1,$60,$90
        def_credits_sprite $a117,$60,$9c
        def_credits_sprite $a15d,$60,$a8
        calc_size CreditsSpritesScene6Page1

CreditsSpritesScene6Page2:
@9b1c:  def_credits_sprite $9e15,$3c,$40
        def_credits_sprite $9e5b,$7c,$40
        def_credits_sprite $9ea1,$b4,$40
        def_credits_sprite $a1a3,$60,$54
        def_credits_sprite $a1e9,$60,$60
        def_credits_sprite $a22f,$60,$6c
        def_credits_sprite $a991,$60,$84
        def_credits_sprite $b139,$60,$90
        def_credits_sprite $b17f,$60,$9c
        def_credits_sprite $b1c5,$60,$a8
        calc_size CreditsSpritesScene6Page2

CreditsSpritesScene6Page3:
@9b44:  def_credits_sprite $a275,$60,$54
        def_credits_sprite $a2bb,$60,$60
        def_credits_sprite $a301,$60,$6c
        def_credits_sprite $a347,$60,$78
        def_credits_sprite $a38d,$60,$84
        def_credits_sprite $a3d3,$60,$90
        def_credits_sprite $a419,$60,$9c
        def_credits_sprite $b20b,$60,$a8
        def_credits_sprite $b251,$60,$b4
        calc_size CreditsSpritesScene6Page3

CreditsSpritesScene6Page4:
@9b68:  def_credits_sprite $b297,$60,$54
        def_credits_sprite $b2dd,$60,$60
        def_credits_sprite $b323,$60,$6c
        def_credits_sprite $b369,$60,$78
        def_credits_sprite $a45f,$60,$84
        def_credits_sprite $a4a5,$60,$90
        def_credits_sprite $b4c7,$60,$a8
        def_credits_sprite $b50d,$60,$b4
        calc_size CreditsSpritesScene6Page4

CreditsSpritesScene6Page5:
@9b88:  def_credits_sprite $a4eb,$60,$54
        def_credits_sprite $a531,$60,$60
        def_credits_sprite $a577,$60,$6c
        def_credits_sprite $a5bd,$60,$78
        def_credits_sprite $a603,$60,$84
        def_credits_sprite $a649,$60,$90
        calc_size CreditsSpritesScene6Page5

CreditsSpritesScene6Page6:
@9ba0:  def_credits_sprite $a68f,$60,$54
        def_credits_sprite $a6d5,$60,$60
        def_credits_sprite $b021,$60,$6c
        def_credits_sprite $b067,$60,$78
        def_credits_sprite $b0ad,$60,$84
        calc_size CreditsSpritesScene6Page6

CreditsSpritesScene6Page7:
@9bb4:  def_credits_sprite $ae7d,$60,$54
        def_credits_sprite $aec3,$60,$60
        def_credits_sprite $af09,$60,$6c
        def_credits_sprite $a9d7,$60,$78
        def_credits_sprite $aa1d,$60,$84
        def_credits_sprite $aa63,$60,$90
.if ::LANG_EN
        def_credits_sprite $aaef,$60,$9c
        def_credits_sprite $ab35,$60,$a8
        def_credits_sprite $ab7b,$60,$b4
.else
        def_credits_sprite $aaa9,$60,$9c
        def_credits_sprite $aaef,$60,$a8
        def_credits_sprite $ab35,$60,$b4
        def_credits_sprite $ab7b,$60,$c0
.endif
        calc_size CreditsSpritesScene6Page7

; scene 7

CreditsSpritesScene7Page1:
@9bd8:  def_credits_sprite $a7ed,$60,$6c
        def_credits_sprite $a833,$60,$78
        def_credits_sprite $a879,$60,$84
        def_credits_sprite $a8bf,$60,$90
        def_credits_sprite $a905,$60,$9c
        def_credits_sprite $a94b,$60,$a8
        calc_size CreditsSpritesScene7Page1

CreditsSpritesScene7Page2:
.if ::LANG_EN
@9bf0:  def_credits_sprite $afdb,$60,$6c
        def_credits_sprite $b021,$60,$78
        def_credits_sprite $b067,$60,$84
.else
        def_credits_sprite $af4f,$60,$6c
        def_credits_sprite $af95,$60,$78
        def_credits_sprite $afdb,$60,$84
.endif
        def_credits_sprite $a71b,$60,$90
        def_credits_sprite $a761,$60,$9c
        def_credits_sprite $a7a7,$60,$a8
        calc_size CreditsSpritesScene7Page2

CreditsSpritesScene7Page3:
.if ::LANG_EN
@9c08:  def_credits_sprite $abc1,$54,$6c
        def_credits_sprite $ac07,$5c,$78
        def_credits_sprite $ac4d,$58,$84
        def_credits_sprite $adf1,$60,$90
        def_credits_sprite $acd9,$58,$9c
.else
        def_credits_sprite $abc1,$60,$6c
        def_credits_sprite $ac07,$60,$78
        def_credits_sprite $ac4d,$60,$84
        def_credits_sprite $ac93,$60,$90
        def_credits_sprite $acd9,$60,$9c
        def_credits_sprite $ad1f,$60,$a8
        def_credits_sprite $ad65,$60,$b4
.endif
        calc_size CreditsSpritesScene7Page3

CreditsSpritesScene7Page4:
.if ::LANG_EN
@9c1c:  def_credits_sprite $ad1f,$58,$6c
        def_credits_sprite $ad65,$54,$78
        def_credits_sprite $adab,$4c,$84
        def_credits_sprite $ac93,$44,$90
        def_credits_sprite $ae37,$4c,$9c
.else
        def_credits_sprite $adab,$60,$6c
        def_credits_sprite $adf1,$60,$78
        def_credits_sprite $ae37,$60,$84
        def_credits_sprite $b3af,$60,$9c
        def_credits_sprite $b3f5,$60,$a8
        def_credits_sprite $b43b,$60,$b4
        def_credits_sprite $b481,$60,$c0
.endif
        calc_size CreditsSpritesScene7Page4

.if LANG_EN
CreditsSpritesScene7Page5:
@9c30:  def_credits_sprite $ae7d,$48,$6c
        def_credits_sprite $aec3,$50,$78
        def_credits_sprite $af09,$58,$84
        def_credits_sprite $af4f,$48,$90
        def_credits_sprite $af95,$58,$9c
        calc_size CreditsSpritesScene7Page5
.endif

; ------------------------------------------------------------------------------

; pointers to credits text
;   each line of text is two 16-bit words
;   +$00: pointer to text (+$c30000)
;   +$02: destination address (+$7e0000)

; credits big text

; scene 1
;   hironobu sakaguchi
BigCreditsTextPtrs1:
@9c44:  .addr   _9fa1,$9dcf,_9faa,$9e15

; scene 2
;   yoshinori kitase
;   hiroyuki itou
;   ken narita
;   kiyoshi yoshii
;   tetsuya takahashi
;   kazuko shibuya
;   hideo minaba
;   tetsuya nomura
;   nobuo uematsu
;   yoshitaka amano
;   yasuyuki hasebe
;   akiyoshi oota
BigCreditsTextPtrs2:
@9c4c:  .addr   _9fbd,$9f2d,_9fc7,$9f73,_9fce,$9fb9,_9fd7,$9fff
        .addr   _9fec,$a045,_9ff0,$a08b,_9ff7,$a0d1,_9fff,$a117
        .addr   _a017,$a15d,_a01f,$a1a3,_a029,$a1e9,_a030,$a22f
        .addr   _a038,$a275,_a03e,$a2bb,_a017,$a301,_a045,$a347
        .addr   _a052,$a38d,_a058,$a3d3,_a06d,$a419,_a077,$a45f
        .addr   _a08c,$a4a5,_a095,$a4eb,_a09c,$a531,_a0a5,$a577

; scene 3
;   yoshihiko maekawa
;   keita etoh
;   satoru tsuji
;   tsukasa fujita
;   keisuke matsuhara
;   hiroshi harata
;   satoshi ogata
;   akihiro yamaguchi
BigCreditsTextPtrs3:
@9cac:  .addr   _a0b0,$9ee7,_a0ba,$9f2d,_a0c2,$9f73,_a0c8,$9fb9
        .addr   _a0cd,$9fff,_a0d4,$a045,_a0e0,$a08b,_a0e8,$a0d1
        .addr   _a0ef,$a117,_a0f7,$a15d,_a108,$a1a3,_a110,$a1e9
        .addr   _a117,$a22f,_a11f,$a275,_a125,$a2bb,_a12d,$a301

; scene 4
BigCreditsTextPtrs4:
@9cec:  .addr   _a13d,$9fb9,_a144,$9fff,_a152,$a045,_a15c,$a08b
        .addr   _a163,$a0d1,_a16c,$a117,_a173,$a15d,_a17b,$a1a3
        .addr   _a181,$a1e9,_a18a,$a22f,_a190,$a275,_a196,$a2bb
        .addr   _a19e,$a301,_a1a4,$a347,_a1ab,$a38d,_a1b5,$a3d3
        .addr   _a1bd,$a531,_a1c7,$a45f,_a1d0,$a4a5,_a1d9,$a4eb
        .addr   _a1e0,$a419,_a1ea,$a5bd,_a1f9,$a603,_a208,$a649
        .addr   _a211,$a68f

; scene 5
BigCreditsTextPtrs5:
@9d50:  .addr   _a221,$9fb9,_a226,$9fff,_a22f,$a045,_a236,$a08b
        .addr   _a23d,$a0d1,_a247,$a117,_a24e,$a15d,_a257,$a1a3
        .addr   _a25f,$a1e9,_a264,$a22f,_a272,$a275,_a279,$a2bb
        .addr   _a27c,$a301,_a281,$a347
.if LANG_EN
        .addr   _a285,$a761,_a289,$a7a7
.endif
        .addr   _a298,$a38d,_a2a1,$a3d3,_a2aa,$a419,_a2b1,$a45f
        .addr   _a2b7,$a4a5,_a2c0,$a4eb,_a2c8,$a531,_a2cf,$a577
        .addr   _a2e1,$a649,_a2e8,$a68f,_a2ef,$a6d5,_a2f7,$a71b

; ------------------------------------------------------------------------------

; credits small text

; scene 1 (mode 7 airship)
; producer
SmallCreditsTextPtrs1:
@9dc0:  .addr   _9f98,$9d89

; scene 2 (tiny airship)
; director
; main programmer
SmallCreditsTextPtrs2:
@9dc4:  .addr   _9fb4,$9d89,_9fdc,$9dcf,_9fe1,$9e15,_a006,$9e5b
        .addr   _a00e,$9ea1,_a04c,$9ee7,_a060,$a5bd,_a066,$a603
        .addr   _a07d,$a649,_a084,$a68f

; scene 3
SmallCreditsTextPtrs3:
@9dec:  .addr   _a0aa,$9ea1,_a0da,$9d89,_a084,$9dcf,_a101,$9e15
        .addr   _9fe1,$9e5b,_a07d,$a68f

; scene 4
SmallCreditsTextPtrs4:
@9e04:  .addr   _a137,$9d89,_9fe1,$9dcf,_a101,$9e15,_a006,$9e5b
        .addr   _a149,$9ea1,_a0aa,$9ee7,_a1f1,$9f2d,_a201,$9f73

; scene 5
SmallCreditsTextPtrs5:
@9e24:  .addr   _a137,$9d89,_a218,$9dcf,_a101,$9e15,_a26b,$9e5b
        .addr   _a084,$9ea1,_a291,$9ee7,_a2d7,$9f2d,_9f98,$9f73
.if LANG_EN
        .addr   _a64f,$a7ed
.endif

; scene 6 (land with no sprites)
SmallCreditsTextPtrs6:
@9e48:  .addr   _a300,$9d89,_a305,$9dcf,_a359,$9e15,_a361,$9e5b
        .addr   _a368,$9ea1,_a311,$9f73,_a31c,$9fb9,_a324,$9fff
        .addr   _a32c,$a045,_a335,$a08b,_a33e,$a0d1,_a346,$a117
        .addr   _a350,$a15d,_a36b,$a1a3,_a376,$a1e9,_a382,$a22f
        .addr   _a38e,$a275,_a397,$a2bb,_a3a0,$a301,_a3a9,$a347
        .addr   _a3b5,$a38d,_a3be,$a3d3,_a3c8,$a419,_a408,$a45f
        .addr   _a40f,$a4a5,_a418,$a4eb,_a421,$a531,_a42d,$a577
        .addr   _a436,$a5bd,_a441,$a603,_a44a,$a649,_a451,$a68f
        .addr   _a459,$a6d5,_a51c,$ae7d,_a527,$aec3,_a530,$af09
        .addr   _a539,$a9d7,_a543,$aa1d,_a54f,$aa63
.if !LANG_EN
        .addr   _a52c,$aaa9
.endif
        .addr   _a558,$aaef
        .addr   _a561,$ab35,_a56b,$ab7b,_a4f5,$a991,_a466,$b021
        .addr   _a46f,$b067,_a47c,$b0ad,_a4fe,$b139,_a508,$b17f
        .addr   _a511,$b1c5,_a3d1,$b20b,_a3dc,$b251,_a3e4,$b297
        .addr   _a3ef,$b2dd,_a3f7,$b323,_a3ff,$b369,_a63c,$b4c7
        .addr   _a648,$b50d

; scene 7 (big airship)
SmallCreditsTextPtrs7:
@9f2c:  .addr   _a4a4,$a71b,_a4ab,$a761,_a4b2,$a7a7
.if LANG_EN
        .addr   _a486,$afdb,_a492,$b021,_a49c,$b067
.else
        .addr   _a486,$af4f,_a492,$af95,_a49c,$afdb
.endif
        .addr   _a4bb,$a7ed,_a4c4,$a833
        .addr   _a4cf,$a879,_a4d6,$a8bf,_a4e1,$a905,_a4ea,$a94b
        .addr   _a575,$abc1,_a583,$ac07,_a58f,$ac4d,_a59c,$ac93
        .addr   _a5ac,$acd9,_a5b9,$ad1f,_a5c4,$ad65,_a5d0,$adab
        .addr   _a5de,$adf1,_a5e9,$ae37
.if LANG_EN
        .addr   _a5f7,$ae7d,_a607,$aec3,_a615,$af09,_a621,$af4f
        .addr   _a631,$af95
.else
        .addr   _a5f7,$b3af,_a607,$b3f5,_a615,$b43b,_a621,$b481
.endif

; ------------------------------------------------------------------------------

; credits text (big and small text are mixed together)
; strings are (roughly) in the order that they are displayed, but
; repeated strings are re-used

.charmap 'A', $40
.charmap 'B', $42
.charmap 'C', $44
.charmap 'D', $46
.charmap 'E', $48
.charmap 'F', $4a
.charmap 'G', $4c
.charmap 'H', $4e
.charmap 'I', $60
.charmap 'J', $62
.charmap 'K', $64
.charmap 'L', $66
.charmap 'M', $68
.charmap 'N', $6a
.charmap 'O', $6c
.charmap 'P', $6e
.charmap 'Q', $80
.charmap 'R', $82
.charmap 'S', $84
.charmap 'T', $86
.charmap 'U', $88
.charmap 'V', $8a
.charmap 'W', $8c
.charmap 'X', $8e
.charmap 'Y', $a0
.charmap 'Z', $a2

.charmap 'a', $e0
.charmap 'b', $e1
.charmap 'c', $e2
.charmap 'd', $e3
.charmap 'e', $e4
.charmap 'f', $e5
.charmap 'g', $e6
.charmap 'h', $e7
.charmap 'i', $e8
.charmap 'j', $e9
.charmap 'k', $ea
.charmap 'l', $eb
.charmap 'm', $ec
.charmap 'n', $ed
.charmap 'o', $ee
.charmap 'p', $ef
.charmap 'q', $f0
.charmap 'r', $f1
.charmap 's', $f2
.charmap 't', $f3
.charmap 'u', $f4
.charmap 'v', $f5
.charmap 'w', $f6
.charmap 'x', $f7
.charmap 'y', $f8
.charmap 'z', $f9
.charmap '.', $fa
.charmap ' ', $fb

CreditsText:
_9f98:  .asciiz "producer"
_9fa1:  .asciiz "HIRONOBU"
_9faa:  .asciiz "SAKAGUCHI"
_9fb4:  .asciiz "director"
_9fbd:  .asciiz "YOSHINORI"
_9fc7:  .asciiz "KITASE"
_9fce:  .asciiz "HIROYUKI"
_9fd7:  .asciiz "ITOU"
_9fdc:  .asciiz "main"
_9fe1:  .asciiz "programmer"
_9fec:  .asciiz "KEN"
_9ff0:  .asciiz "NARITA"
_9ff7:  .asciiz "KIYOSHI"
_9fff:  .asciiz "YOSHII"
_a006:  .asciiz "graphic"
_a00e:  .asciiz "director"
_a017:  .asciiz "TETSUYA"
_a01f:  .asciiz "TAKAHASHI"
_a029:  .asciiz "KAZUKO"
_a030:  .asciiz "SHIBUYA"
_a038:  .asciiz "HIDEO"
_a03e:  .asciiz "MINABA"
_a045:  .asciiz "NOMURA"
_a04c:  .asciiz "music"
_a052:  .asciiz "NOBUO"
_a058:  .asciiz "UEMATSU"
_a060:  .asciiz "image"
_a066:  .asciiz "design"
_a06d:  .asciiz "YOSHITAKA"
_a077:  .asciiz "AMANO"
_a07d:  .asciiz "battle"
_a084:  .asciiz "planner"
_a08c:  .asciiz "YASUYUKI"
_a095:  .asciiz "HASEBE"
_a09c:  .asciiz "AKIYOSHI"
_a0a5:  .asciiz "OOTA"
_a0aa:  .asciiz "field"
_a0b0:  .asciiz "YOSHIHIKO"
_a0ba:  .asciiz "MAEKAWA"
_a0c2:  .asciiz "KEITA"
_a0c8:  .asciiz "ETOH"
_a0cd:  .asciiz "SATORU"
_a0d4:  .asciiz "TSUJI"
_a0da:  .asciiz "event"
_a0e0:  .asciiz "TSUKASA"
_a0e8:  .asciiz "FUJITA"
_a0ef:  .asciiz "KEISUKE"
_a0f7:  .asciiz "MATSUHARA"
_a101:  .asciiz "effect"
_a108:  .asciiz "HIROSHI"
_a110:  .asciiz "HARATA"
_a117:  .asciiz "SATOSHI"
_a11f:  .asciiz "OGATA"
_a125:  .asciiz "AKIHIRO"
_a12d:  .asciiz "YAMAGUCHI"
_a137:  .asciiz "sound"
_a13d:  .asciiz "MINORU"
_a144:  .asciiz "AKAO"
_a149:  .asciiz "designer"
_a152:  .asciiz "HIROKATSU"
_a15c:  .asciiz "SASAKI"
_a163:  .asciiz "TAKAHARU"
_a16c:  .asciiz "MATSUO"
_a173:  .asciiz "YUUSUKE"
_a17b:  .asciiz "NAORA"
_a181:  .asciiz "NOBUYUKI"
_a18a:  .asciiz "IKEDA"
_a190:  .asciiz "TOMOE"
_a196:  .asciiz "INAZAWA"
_a19e:  .asciiz "KAORI"
_a1a4:  .asciiz "TANAKA"
_a1ab:  .asciiz "TAKAMICHI"
_a1b5:  .asciiz "SHIBUYA"
_a1bd:  .asciiz "SINITIROU"
_a1c7:  .asciiz "HAMASAKA"
_a1d0:  .asciiz "AKIYOSHI"
_a1d9:  .asciiz "MASUDA"
_a1e0:  .asciiz "HIDETOSHI"
_a1ea:  .asciiz "KEZUKA"
_a1f1:  .asciiz "monster"
_a1f9:  .asciiz "HITOSHI"
_a201:  .asciiz "object"
_a208:  .asciiz "KAZUHIRO"
_a211:  .asciiz "OHKAWA"
_a218:  .asciiz "engineer"
_a221:  .asciiz "EIJI"
_a226:  .asciiz "NAKAMURA"
_a22f:  .asciiz "KAZUMI"
_a236:  .asciiz "MITOME"
_a23d:  .asciiz "YOSHITAKA"
_a247:  .asciiz "HIROTA"
_a24e:  .asciiz "YASUMASA"
_a257:  .asciiz "OKAMOTO"
_a25f:  .asciiz "SHUN"
_a264:  .asciiz "OHKUBO"
_a26b:  .asciiz "remake"
_a272:  .asciiz "WEIMIN"
_a279:  .asciiz "LI"
_a27c:  .asciiz "AIKO"
_a281:  .asciiz "ITO"
.if LANG_EN
_a285:  .asciiz "TED"
_a289:  .asciiz "WOOLSEY"
.endif
_a291:  .asciiz "system"
_a298:  .asciiz "MASAHIRO"
_a2a1:  .asciiz "NAKAJIMA"
_a2aa:  .asciiz "MITSUO"
_a2b1:  .asciiz "OGURA"
_a2b7:  .asciiz "YASUNORI"
_a2c0:  .asciiz "ORIKASA"
_a2c8:  .asciiz "YUTAKA"
_a2cf:  .asciiz "OHDAIRA"
_a2d7:  .asciiz "executive"
_a2e1:  .asciiz "TETSUO"
_a2e8:  .asciiz "MIZUNO"
_a2ef:  .asciiz "HITOSHI"
_a2f7:  .asciiz "TAKEMURA"
_a300:  .asciiz "test"
.if LANG_EN
_a305:  .asciiz "coordinator"
.else
_a305:  .asciiz "coordinater"           ; typo in the japanese version
.endif
_a311:  .asciiz "s.kajitani"
_a31c:  .asciiz "r.kouda"
_a324:  .asciiz "k.inagi"
_a32c:  .asciiz "n.hanada"
_a335:  .asciiz "h.masuda"
_a33e:  .asciiz "n.kanai"
_a346:  .asciiz "h.sakurai"
_a350:  .asciiz "h.suzuki"
_a359:  .asciiz "special"
_a361:  .asciiz "thanks"
_a368:  .asciiz "to"
_a36b:  .asciiz "m.miyamoto"
_a376:  .asciiz "k.torishima"
_a382:  .asciiz "h.hashimoto"
_a38e:  .asciiz "y.hirata"
_a397:  .asciiz "t.nomura"
_a3a0:  .asciiz "k.sousui"
_a3a9:  .asciiz "t.tsuruzono"
_a3b5:  .asciiz "y.ishida"
_a3be:  .asciiz "m.okamiya"
_a3c8:  .asciiz "k.hirata"
_a3d1:  .asciiz "n.watanabe"
_a3dc:  .asciiz "k.maeda"
_a3e4:  .asciiz "k.tanikawa"
_a3ef:  .asciiz "j.saito"
_a3f7:  .asciiz "m.denno"
_a3ff:  .asciiz "s.hidaki"
_a408:  .asciiz "k.oogo"
_a40f:  .asciiz "h.suzuki"
_a418:  .asciiz "h.yokota"
_a421:  .asciiz "k.yamashita"
_a42d:  .asciiz "m.yumoto"
_a436:  .asciiz "n.ishikawa"
_a441:  .asciiz "h.kizuka"
_a44a:  .asciiz "s.arai"
_a451:  .asciiz "m.kouno"
_a459:  .asciiz "r.tsukakoshi"
_a466:  .asciiz "k.kaneko"
_a46f:  .asciiz "h.shimodaira"
_a47c:  .asciiz "m.noumura"
_a486:  .asciiz "m.kaneshige"
_a492:  .asciiz "h.noguchi"
_a49c:  .asciiz "m.horie"
_a4a4:  .asciiz "m.mori"
_a4ab:  .asciiz "t.ohno"
_a4b2:  .asciiz "m.someno"
_a4bb:  .asciiz "t.morita"
_a4c4:  .asciiz "y.suemitsu"
_a4cf:  .asciiz "w.sato"
_a4d6:  .asciiz "h.nakamura"
_a4e1:  .asciiz "s.aoyama"
_a4ea:  .asciiz "h.nagahara"
_a4f5:  .asciiz "k.adachi"
_a4fe:  .asciiz "y.uenishi"
_a508:  .asciiz "y.ohkawa"
_a511:  .asciiz "y.kuwahara"
_a51c:  .asciiz "k.miyamoto"
_a527:  .asciiz "h.suzuki"
_a530:  .asciiz "a.kawazu"
_a539:  .asciiz "c.fujioka"
_a543:  .asciiz "h.kobayashi"
_a54f:  .asciiz "h.tanaka"
.if !LANG_EN
_a52c:  .asciiz "t.horii"
.endif
_a558:  .asciiz "t.mikasa"
_a561:  .asciiz "h.nishida"
_a56b:  .asciiz "t.takechi"
.if LANG_EN
_a575:  .asciiz "rich silveira"
_a583:  .asciiz "toshi horii"
_a58f:  .asciiz "j.yanagihara"
_a59c:  .asciiz "nathan williams"
_a5ac:  .asciiz "james gillis"
_a5b9:  .asciiz "chris budd"
_a5c4:  .asciiz "mike markey"
_a5d0:  .asciiz "mirko freguia"
_a5de:  .asciiz "doug smith"
_a5e9:  .asciiz "dalen abraham"
_a5f7:  .asciiz "rebecca coffman"
_a607:  .asciiz "brian fehdrau"
_a615:  .asciiz "jeff petkau"
_a621:  .asciiz "george sinfield"
_a631:  .asciiz "alan weiss"
.else
_a575:  .asciiz "t.miyake"
_a583:  .asciiz "m.oohara"
_a58f:  .asciiz "f.nishikawa"
_a59c:  .asciiz "a.takahashi"
_a5ac:  .asciiz "m.nagai"
_a5b9:  .asciiz "y.koyama"
_a5c4:  .asciiz "k.shinoda"

_a5d0:  .asciiz "t.kondo"
_a5de:  .asciiz "h.kasuga"
_a5e9:  .asciiz "t.tsuyuzaki"
_a5f7:  .asciiz "j.chihara"
_a607:  .asciiz "t.yamazaki"
_a615:  .asciiz "r.sakakibara"
_a621:  .asciiz "n.shimamura"

.endif

_a63c:  .asciiz "y.matsumura"
_a648:  .asciiz "a.ueda"

.if LANG_EN
_a64f:  .asciiz "translator"
.endif

; ------------------------------------------------------------------------------

.segment "ending_anim2"

; ------------------------------------------------------------------------------

; helmet eyes animation data (Gogo's ending scene)
GogoGlimmerAnim:
        anim_frame_stop GogoGlimmerSprite

; helmet eyes sprite data
GogoGlimmerSprite:
        .incbin "assets/gfx/ending/sprite/gogo_glimmer.obj"

; ------------------------------------------------------------------------------

; mini-moogle animation data (Umaro's ending scene)
MiniMoogleAnim1:
@f458:  anim_frame MiniMoogleSprite0, 4
        anim_frame MiniMoogleSprite2, 4
        anim_frame MiniMoogleSprite4, 4
        anim_frame MiniMoogleSprite5, 4
        anim_frame MiniMoogleSprite6, 4
        anim_frame MiniMoogleSprite13, 4
        anim_frame MiniMoogleSprite12, 4
        anim_frame MiniMoogleSprite10, 4
        anim_frame_loop MiniMoogleSprite10

MiniMoogleAnim2:
@f473:  anim_frame MiniMoogleSprite10, 4
        anim_frame MiniMoogleSprite11, 4
        anim_frame_loop MiniMoogleSprite11

MiniMoogleAnim3:
@f47c:  anim_frame_stop MiniMoogleSprite4

MiniMoogleAnim4:
@f47f:  anim_frame MiniMoogleSprite7, 80
        anim_frame_stop MiniMoogleSprite8

MiniMoogleAnim5:
@f485:  anim_frame MiniMoogleSprite6, 60
        anim_frame_stop MiniMoogleSprite8

MiniMoogleAnim6:
@f48b:  anim_frame MiniMoogleSprite6, 40
        anim_frame_stop MiniMoogleSprite8

MiniMoogleAnim7:
@f491:  anim_frame MiniMoogleSprite6, 20
        anim_frame_stop MiniMoogleSprite8

MiniMoogleSprite0:
        .incbin "assets/gfx/ending/sprite/mini_moogle_0.obj"

; unused
MiniMoogleSprite1:
        .incbin "assets/gfx/ending/sprite/mini_moogle_1.obj"

MiniMoogleSprite2:
        .incbin "assets/gfx/ending/sprite/mini_moogle_2.obj"

; unused
MiniMoogleSprite3:
        .incbin "assets/gfx/ending/sprite/mini_moogle_3.obj"

MiniMoogleSprite4:
        .incbin "assets/gfx/ending/sprite/mini_moogle_4.obj"

MiniMoogleSprite5:
        .incbin "assets/gfx/ending/sprite/mini_moogle_5.obj"

MiniMoogleSprite6:
        .incbin "assets/gfx/ending/sprite/mini_moogle_6.obj"

MiniMoogleSprite7:
        .incbin "assets/gfx/ending/sprite/mini_moogle_7.obj"

MiniMoogleSprite8:
        .incbin "assets/gfx/ending/sprite/mini_moogle_8.obj"

; unused
MiniMoogleSprite9:
        .incbin "assets/gfx/ending/sprite/mini_moogle_9.obj"

MiniMoogleSprite10:
        .incbin "assets/gfx/ending/sprite/mini_moogle_10.obj"

MiniMoogleSprite11:
        .incbin "assets/gfx/ending/sprite/mini_moogle_11.obj"

MiniMoogleSprite12:
        .incbin "assets/gfx/ending/sprite/mini_moogle_12.obj"

MiniMoogleSprite13:
        .incbin "assets/gfx/ending/sprite/mini_moogle_13.obj"

; ------------------------------------------------------------------------------

; music box key animation (Mog's ending scene)
MusicBoxKeyAnim:
@f515:  anim_frame MusicBoxKeySprite0, 4
        anim_frame MusicBoxKeySprite1, 4
        anim_frame MusicBoxKeySprite2, 4
        anim_frame MusicBoxKeySprite3, 4
        anim_frame MusicBoxKeySprite2, 4
        anim_frame MusicBoxKeySprite1, 4
        anim_frame_loop MusicBoxKeySprite0

MusicBoxKeySprite0:
        .incbin "assets/gfx/ending/sprite/music_box_key_0.obj"

MusicBoxKeySprite1:
        .incbin "assets/gfx/ending/sprite/music_box_key_1.obj"

MusicBoxKeySprite2:
        .incbin "assets/gfx/ending/sprite/music_box_key_2.obj"

MusicBoxKeySprite3:
        .incbin "assets/gfx/ending/sprite/music_box_key_3.obj"

; ------------------------------------------------------------------------------

; y-offset for jumping mini-moogle
MiniMoogleJumpOffset:
@f55e:  .lobytes   -2, -2, -2, -1, -1, -1, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4

; ------------------------------------------------------------------------------

; skull animation data (Umaro's ending scene)
UmaroSkullAnim:
@f56e:  anim_frame UmaroSkullSprite0, 180
        anim_frame UmaroSkullSprite0, 180
        anim_frame UmaroSkullSprite0, 60
        anim_frame_stop UmaroSkullSprite1

UmaroSkullSprite0:
        .incbin "assets/gfx/ending/sprite/umaro_skull_0.obj"

UmaroSkullSprite1:
        .incbin "assets/gfx/ending/sprite/umaro_skull_1.obj"

; ------------------------------------------------------------------------------

; pendant/paintbrush glimmer animation data (Terra and Relm's ending scenes)
TerraPendantAnim:
@f5b4:  anim_frame EndingBlankSprite, 16
        anim_frame TerraPendantSprite0, 4
        anim_frame TerraPendantSprite1, 4
        anim_frame TerraPendantSprite2, 4
        anim_frame TerraPendantSprite3, 4
        anim_frame TerraPendantSprite4, 4
        anim_frame TerraPendantSprite3, 4
        anim_frame TerraPendantSprite2, 4
        anim_frame TerraPendantSprite1, 4
        anim_frame TerraPendantSprite0, 4
        anim_frame_stop EndingBlankSprite

TerraPendantSprite0:
        .incbin "assets/gfx/ending/sprite/terra_pendant_0.obj"

TerraPendantSprite1:
        .incbin "assets/gfx/ending/sprite/terra_pendant_1.obj"

TerraPendantSprite2:
        .incbin "assets/gfx/ending/sprite/terra_pendant_2.obj"

TerraPendantSprite3:
        .incbin "assets/gfx/ending/sprite/terra_pendant_3.obj"

TerraPendantSprite4:
        .incbin "assets/gfx/ending/sprite/terra_pendant_4.obj"

; ------------------------------------------------------------------------------

; katana animation data (Cyan's ending scene)
CyanKatanaAnim:
@f5fa:  anim_frame CyanKatanaSprite0, 4
        anim_frame CyanKatanaSprite1, 4
        anim_frame CyanKatanaSprite2, 4
        anim_frame CyanKatanaSprite3, 4
        anim_frame CyanKatanaSprite2, 4
        anim_frame CyanKatanaSprite1, 4
        anim_frame CyanKatanaSprite0, 4
        anim_frame_stop EndingBlankSprite

EndingBlankSprite:
@f612:  .byte   0

CyanKatanaSprite0:
        .incbin "assets/gfx/ending/sprite/cyan_katana_0.obj"

CyanKatanaSprite1:
        .incbin "assets/gfx/ending/sprite/cyan_katana_1.obj"

CyanKatanaSprite2:
        .incbin "assets/gfx/ending/sprite/cyan_katana_2.obj"

CyanKatanaSprite3:
        .incbin "assets/gfx/ending/sprite/cyan_katana_3.obj"

; ------------------------------------------------------------------------------

; helmet eyes animation data (Gau's ending scene)
GauEyesAnim:
        anim_frame EndingBlankSprite, 180
        anim_frame GauEyesSprite3, 2
        anim_frame GauEyesSprite2, 2
        anim_frame GauEyesSprite1, 2
        anim_frame GauEyesSprite0, 10
        anim_frame GauEyesSprite1, 2
        anim_frame GauEyesSprite2, 2
        anim_frame GauEyesSprite3, 1
        anim_frame GauEyesSprite2, 1
        anim_frame GauEyesSprite1, 1
        anim_frame GauEyesSprite0, 30
        anim_frame GauEyesSprite1, 2
        anim_frame GauEyesSprite2, 2
        anim_frame GauEyesSprite3, 1
        anim_frame GauEyesSprite2, 1
        anim_frame GauEyesSprite1, 1
        anim_frame GauEyesSprite0, 30
        anim_frame GauEyesSprite1, 4
        anim_frame GauEyesSprite2, 4
        anim_frame GauEyesSprite3, 2
        anim_frame GauEyesSprite4, 4
        anim_frame GauEyesSprite5, 4
        anim_frame GauEyesSprite6, 4
        anim_frame GauEyesSprite7, 4
        anim_frame GauEyesSprite6, 4
        anim_frame GauEyesSprite5, 4
        anim_frame GauEyesSprite4, 4
        anim_frame GauEyesSprite3, 2
        anim_frame_stop GauEyesSprite3

GauEyesSprite0:
        .incbin "assets/gfx/ending/sprite/gau_eyes_0.obj"

GauEyesSprite1:
        .incbin "assets/gfx/ending/sprite/gau_eyes_1.obj"

GauEyesSprite2:
        .incbin "assets/gfx/ending/sprite/gau_eyes_2.obj"

GauEyesSprite3:
        .incbin "assets/gfx/ending/sprite/gau_eyes_3.obj"

GauEyesSprite4:
        .incbin "assets/gfx/ending/sprite/gau_eyes_4.obj"

GauEyesSprite5:
        .incbin "assets/gfx/ending/sprite/gau_eyes_5.obj"

GauEyesSprite6:
        .incbin "assets/gfx/ending/sprite/gau_eyes_6.obj"

GauEyesSprite7:
        .incbin "assets/gfx/ending/sprite/gau_eyes_7.obj"

; ------------------------------------------------------------------------------

; bird 1
CreditsBird1Anim:
@f706:  anim_frame CreditsBird1Sprite0, 8
        anim_frame CreditsBird1Sprite1, 8
        anim_frame CreditsBird1Sprite2, 8
        anim_frame CreditsBird1Sprite3, 8
        anim_frame_loop CreditsBird1Sprite3

CreditsBird1Sprite0:
        .incbin "assets/gfx/ending/sprite/bird_1_0.obj"

CreditsBird1Sprite1:
        .incbin "assets/gfx/ending/sprite/bird_1_1.obj"

CreditsBird1Sprite2:
        .incbin "assets/gfx/ending/sprite/bird_1_2.obj"

CreditsBird1Sprite3:
        .incbin "assets/gfx/ending/sprite/bird_1_3.obj"

; ------------------------------------------------------------------------------

; bird 2
CreditsBird2Anim:
@f729:  anim_frame CreditsBird2Sprite0, 8
        anim_frame CreditsBird2Sprite1, 8
        anim_frame CreditsBird2Sprite0, 8
        anim_frame CreditsBird2Sprite2, 8
        anim_frame_loop CreditsBird2Sprite2

CreditsBird2Sprite0:
        .incbin "assets/gfx/ending/sprite/bird_2_0.obj"

CreditsBird2Sprite1:
        .incbin "assets/gfx/ending/sprite/bird_2_1.obj"

CreditsBird2Sprite2:
        .incbin "assets/gfx/ending/sprite/bird_2_2.obj"

; ------------------------------------------------------------------------------

; bird 3 (unused)
CreditsBird3Anim:
        anim_frame_stop CreditsBird3Sprite

CreditsBird3Sprite:
        .incbin "assets/gfx/ending/sprite/bird_3.obj"

; ------------------------------------------------------------------------------

; bird 4
CreditsBird4Anim:
@f74f:  anim_frame CreditsBird4Sprite0, 8
        anim_frame CreditsBird4Sprite1, 8
        anim_frame CreditsBird4Sprite2, 8
        anim_frame CreditsBird4Sprite3, 8
        anim_frame_loop CreditsBird4Sprite3, 8

CreditsBird4Sprite0:
        .incbin "assets/gfx/ending/sprite/bird_4_0.obj"

CreditsBird4Sprite1:
        .incbin "assets/gfx/ending/sprite/bird_4_1.obj"

CreditsBird4Sprite2:
        .incbin "assets/gfx/ending/sprite/bird_4_2.obj"

CreditsBird4Sprite3:
        .incbin "assets/gfx/ending/sprite/bird_4_3.obj"

; ------------------------------------------------------------------------------

; bird 5
CreditsBird5Anim:
@f772:  anim_frame CreditsBird5Sprite0, 8
        anim_frame CreditsBird5Sprite1, 8
        anim_frame CreditsBird5Sprite2, 8
        anim_frame CreditsBird5Sprite3, 8
        anim_frame_loop CreditsBird5Sprite3

CreditsBird5Sprite0:
        .incbin "assets/gfx/ending/sprite/bird_5_0.obj"

CreditsBird5Sprite1:
        .incbin "assets/gfx/ending/sprite/bird_5_1.obj"

CreditsBird5Sprite2:
        .incbin "assets/gfx/ending/sprite/bird_5_2.obj"

CreditsBird5Sprite3:
        .incbin "assets/gfx/ending/sprite/bird_5_3.obj"

; ------------------------------------------------------------------------------

; birds for ending scene with ship
ShipBirdsList:
@f7b5:  .addr   CreditsBird1Anim
        .byte   $f0, $18
        .addr   CreditsBird2Anim
        .byte   $20, $70
        .addr   CreditsBird4Anim
        .byte   $b0, $68
        .addr   CreditsBird4Anim
        .byte   $c8, $50
        .addr   CreditsBird1Anim
        .byte   $28, $40
        .addr   CreditsBird5Anim
        .byte   $58, $a0

; birds for ending scene with airship over sea
SeaBirdList:
@f7cd:  .addr   CreditsBird1Anim
        .byte   $f0, $18
        .addr   CreditsBird2Anim
        .byte   $20, $70
        .addr   CreditsBird4Anim
        .byte   $b0, $68
        .addr   CreditsBird4Anim
        .byte   $c8, $50
        .addr   CreditsBird1Anim
        .byte   $28, $40
        .addr   CreditsBird5Anim
        .byte   $50, $50

; birds for ending scene with airship over land
LandBirdsList:
@f7e5:  .addr   CreditsBird2Anim
        .byte   $a0, $50
        .addr   CreditsBird4Anim
        .byte   $20, $60
        .addr   CreditsBird4Anim
        .byte   $c0, $78
        .addr   CreditsBird4Anim
        .byte   $d0, $48
        .addr   CreditsBird1Anim
        .byte   $28, $70
        .addr   CreditsBird4Anim
        .byte   $50, $60

; ------------------------------------------------------------------------------

; ship animation data (front)
CreditsShipFrontAnim:
@f7fd:  anim_frame CreditsShipFrontSprite0, 8
        anim_frame CreditsShipFrontSprite1, 8
        anim_frame CreditsShipFrontSprite2, 8
        anim_frame_loop CreditsShipFrontSprite2

; ship animation data (back)
; all 3 frames are identical
CreditsShipBackAnim:
@f809:  anim_frame CreditsShipBackSprite0, 8
        anim_frame CreditsShipBackSprite1, 8
        anim_frame CreditsShipBackSprite2, 8
        anim_frame_loop CreditsShipBackSprite2

CreditsShipFrontSprite0:
        .incbin "assets/gfx/ending/sprite/ship_front_0.obj"

CreditsShipBackSprite0:
        .incbin "assets/gfx/ending/sprite/ship_back.obj"

CreditsShipFrontSprite1:
        .incbin "assets/gfx/ending/sprite/ship_front_1.obj"

CreditsShipBackSprite1:
        .incbin "assets/gfx/ending/sprite/ship_back.obj"

CreditsShipFrontSprite2:
        .incbin "assets/gfx/ending/sprite/ship_front_2.obj"

CreditsShipBackSprite2:
        .incbin "assets/gfx/ending/sprite/ship_back.obj"

; ------------------------------------------------------------------------------

; "And you" animation data
AndYouAnim:
        anim_frame_stop AndYouSprite

AndYouSprite:
; *** bug *** length should be 12, not 24
; The 48 bytes after this get treated as 12 additional sprites.
; This probably wasn't noticed because the unintentional sprites either
; have a priority of 0 (so they're shown behind the bg layers) or they
; use a graphics tile that is blank (so they are not visible).
; If you do load sprite graphics then some glitchy sprites will appear.
        .incbin "assets/gfx/ending/sprite/and_you.obj"

; ------------------------------------------------------------------------------

; character graphics pose offsets
MenuCharPoseOffsets:
@f8df:  .word   $03c0
        .word   $0500
        .word   $0540

; character graphics VRAM pointers
CharGfxVRAMAddr:
@f8e5:  .word   $3000
        .word   $3080
        .word   $3200
        .word   $3280
        .word   $3400
        .word   $3480
        .word   $3600
        .word   $3680
        .word   $3800
        .word   $3880
        .word   $3a00
        .word   $3a80
        .word   $3c00
        .word   $3c80
        .word   $3e00
        .word   $3e80
        .word   $3040
        .word   $30c0
        .word   $3240
        .word   $32c0
        .word   $3440
        .word   $34c0

; ------------------------------------------------------------------------------

.include "src/gfx/map_sprite_gfx.inc"

; pointers to character graphics
MenuCharGfxPtrs:
        .repeat 22, i
        .word   .bankbyte(array_item MapSpriteGfx, i)
        .addr   array_item MapSpriteGfx, i
        .endrep

; ------------------------------------------------------------------------------

; airship/clouds palette assignment

CreditsCloudsPalRows:
        .incbin "assets/gfx/ending/clouds_pal_rows.bin"

; land/sea palette assignment
CreditsLandSeaPalRows:
        .incbin "assets/gfx/ending/land_sea_pal_rows.bin"

; ------------------------------------------------------------------------------

; data to determine how to copy mode 7 tilemap data to vram
; first word is an offset to the decompressed tilemap data
; second word tells where to copy that tilemap to (+$b800)

; each option defines either the upper or lower 128x64 tile part of the
; full 128x128 mode 7 tilemap, and each is made up of eight 32x32 sectors

; single tilemap everywhere (sea with no ship, clouds)
CreditsSingleSectorData:
@faa9:  .word   $0000,$0000
        .word   $0000,$0040
        .word   $0000,$0080
        .word   $0000,$00c0
        .word   $0000,$2000
        .word   $0000,$2040
        .word   $0000,$2080
        .word   $0000,$20c0

; sea with one ship
CreditsShipSectorData:
@fac9:  .word   $0000,$0000             ; sea tilemap
        .word   $0000,$0040
        .word   $0000,$0080
        .word   $0000,$00c0
        .word   $0000,$2000
        .word   $0400,$2040             ; there's only one ship
        .word   $0000,$2080
        .word   $0000,$20c0

; 4 different tilemaps (land, airship with jets)
CreditsQuadSectorData:
@fae9:  .word   $0000,$0000
        .word   $0400,$0040
        .word   $0000,$0080
        .word   $0400,$00c0
        .word   $0800,$2000
        .word   $0c00,$2040
        .word   $0800,$2080
        .word   $0c00,$20c0

; bg airship above clouds
CreditsAirshipSectorData:
@fb09:  .word   $0400,$0000             ; this is the airship part
        .word   $0400,$0040
        .word   $0400,$0080
        .word   $0400,$00c0
        .word   $0000,$2000             ; this is the clouds
        .word   $0000,$2040
        .word   $0000,$2080
        .word   $0000,$20c0

; ------------------------------------------------------------------------------
