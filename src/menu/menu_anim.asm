
; +----------------------------------------------------------------------------+
; |                                                                            |
; |                              FINAL FANTASY VI                              |
; |                                                                            |
; +----------------------------------------------------------------------------+
; | file: menu_anim.asm                                                        |
; |                                                                            |
; | description: animation data for menu program                               |
; |                                                                            |
; | created: 9/5/2022                                                          |
; +----------------------------------------------------------------------------+

.segment "menu_data"

; ------------------------------------------------------------------------------

; d8/e800

; bg/font palettes
FontPal:

; bg palette 0
        .incbin "assets/gfx/menu_pal/pal_0.pal"  ; white (bg3 palette 0)
        .incbin "assets/gfx/menu_pal/pal_1.pal"  ; gray (bg3 palette 1)
        .incbin "assets/gfx/menu_pal/pal_2.pal"  ; yellow (bg3 palette 2)
        .incbin "assets/gfx/menu_pal/pal_3.pal"  ; teal (bg3 palette 3)

; bg palette 1
        .incbin "assets/gfx/menu_pal/pal_3.pal"  ; teal (bg3 palette 4)
        .incbin "assets/gfx/menu_pal/pal_5.pal"  ; black/white (bg3 palette 5)
        .incbin "assets/gfx/menu_pal/pal_6.pal"  ; gray/blue (bg3 palette 6)
        .incbin "assets/gfx/menu_pal/pal_3.pal"  ; teal (bg3 palette 7)

; bg palette 2 (all 4 are identical)
        .incbin "assets/gfx/menu_pal/pal_1.pal"  ; gray
        .incbin "assets/gfx/menu_pal/pal_1.pal"
        .incbin "assets/gfx/menu_pal/pal_1.pal"
        .incbin "assets/gfx/menu_pal/pal_1.pal"

; bg palette 3 (last 3 are identical)
        .incbin "assets/gfx/menu_pal/pal_12.pal"  ; gray/blue (different from bg3 gray/blue)
        .incbin "assets/gfx/menu_pal/pal_13.pal"  ; white/purple
        .incbin "assets/gfx/menu_pal/pal_13.pal"
        .incbin "assets/gfx/menu_pal/pal_13.pal"

; config color bar palette (bg palette 2/4) (all 4 are identical)
ColorBarPal:
        .incbin "assets/gfx/menu_pal/pal_16.pal"
        .incbin "assets/gfx/menu_pal/pal_16.pal"
        .incbin "assets/gfx/menu_pal/pal_16.pal"
        .incbin "assets/gfx/menu_pal/pal_16.pal"

; grayscale sprite palette (sprite palette 1, 12 color palette)
GrayscalePal:
        .incbin "assets/gfx/menu_pal/pal_20.pal"
        .incbin "assets/gfx/menu_pal/pal_21.pal"
        .incbin "assets/gfx/menu_pal/pal_22.pal"

; cursor palette (sprite palette 6, last 4 colors)
CursorPal:
        .incbin "assets/gfx/menu_pal/pal_23.pal"

; status icon palette (sprite palette 7, last 4 colors)
StatusIconPal:
        .incbin "assets/gfx/menu_pal/pal_24.pal"

; ------------------------------------------------------------------------------

; name change letters
NameChangeLetters:
        raw_text NAME_CHANGE_LETTERS_1
        raw_text NAME_CHANGE_LETTERS_2
        raw_text NAME_CHANGE_LETTERS_3
        raw_text NAME_CHANGE_LETTERS_4
        raw_text NAME_CHANGE_LETTERS_5
        raw_text NAME_CHANGE_LETTERS_6
        raw_text NAME_CHANGE_LETTERS_7
.if LANG_JP
        raw_text NAME_CHANGE_LETTERS_8
        raw_text NAME_CHANGE_LETTERS_9
        raw_text NAME_CHANGE_LETTERS_10
        raw_text NAME_CHANGE_LETTERS_11
        raw_text NAME_CHANGE_LETTERS_12
        raw_text NAME_CHANGE_LETTERS_13
        raw_text NAME_CHANGE_LETTERS_14
        raw_text NAME_CHANGE_LETTERS_15
        raw_text NAME_CHANGE_LETTERS_16
NameChangeLetters2:
        raw_text NAME_CHANGE_LETTERS_17
        raw_text NAME_CHANGE_LETTERS_18
        raw_text NAME_CHANGE_LETTERS_19
        raw_text NAME_CHANGE_LETTERS_20
.endif

; ------------------------------------------------------------------------------

; element symbols
ElementSymbols:
        raw_text ELEMENT_SYMBOLS
        calc_size ElementSymbols

; ------------------------------------------------------------------------------

; pointers to character animation data (save menu and party menu)
PartyCharAnimTbl:
@e917:  .addr   PartyCharAnim0
        .addr   PartyCharAnim1
        .addr   PartyCharAnim2
        .addr   PartyCharAnim3
        .addr   PartyCharAnim4
        .addr   PartyCharAnim5
        .addr   PartyCharAnim6
        .addr   PartyCharAnim7
        .addr   PartyCharAnim8
        .addr   PartyCharAnim9
        .addr   PartyCharAnim10
        .addr   PartyCharAnim11
        .addr   PartyCharAnim12
        .addr   PartyCharAnim13
        .addr   PartyCharAnim14
        .addr   PartyCharAnim15
        .addr   PartyCharAnim16
        .addr   PartyCharAnim17
        .addr   PartyCharAnim18
        .addr   PartyCharAnim19
        .addr   PartyCharAnim20
        .addr   PartyCharAnim21
        .addr   PartyCharAnim22

; ------------------------------------------------------------------------------

; save/party menu character animation data
PartyCharAnim0:
@e945:  anim_frame PartyCharSprite0, 16
        anim_frame PartyCharSprite0, 16
        anim_frame_loop PartyCharSprite0

; alternate animation is used for jumping characters on the shop screen
; (see ShopCharSpriteTask_01 in src/menu/shop.asm)
PartyCharAltAnim0:
@e94e:  anim_frame PartyCharSprite0, 16
        anim_frame PartyCharAltSprite0, 16
        anim_frame_loop PartyCharSprite0

PartyCharAnim1:
@e957:  anim_frame PartyCharSprite1, 16
        anim_frame PartyCharSprite1, 16
        anim_frame_loop PartyCharSprite1

@e960:  anim_frame PartyCharSprite1, 16
        anim_frame PartyCharAltSprite1, 16
        anim_frame_loop PartyCharSprite1

PartyCharAnim2:
@e969:  anim_frame PartyCharSprite2, 16
        anim_frame PartyCharSprite2, 16
        anim_frame_loop PartyCharSprite2

@e972:  anim_frame PartyCharSprite2, 16
        anim_frame PartyCharAltSprite2, 16
        anim_frame_loop PartyCharSprite2

PartyCharAnim3:
@e97b:  anim_frame PartyCharSprite3, 16
        anim_frame PartyCharSprite3, 16
        anim_frame_loop PartyCharSprite3

@e984:  anim_frame PartyCharSprite3, 16
        anim_frame PartyCharAltSprite3, 16
        anim_frame_loop PartyCharSprite3

PartyCharAnim4:
@e98d:  anim_frame PartyCharSprite4, 16
        anim_frame PartyCharSprite4, 16
        anim_frame_loop PartyCharSprite4

@e996:  anim_frame PartyCharSprite4, 16
        anim_frame PartyCharAltSprite4, 16
        anim_frame_loop PartyCharSprite4

PartyCharAnim5:
@e99f:  anim_frame PartyCharSprite5, 16
        anim_frame PartyCharSprite5, 16
        anim_frame_loop PartyCharSprite5

@e9a8:  anim_frame PartyCharSprite5, 16
        anim_frame PartyCharAltSprite5, 16
        anim_frame_loop PartyCharSprite5

PartyCharAnim6:
@e9b1:  anim_frame PartyCharSprite6, 16
        anim_frame PartyCharSprite6, 16
        anim_frame_loop PartyCharSprite6

@e9ba:  anim_frame PartyCharSprite6, 16
        anim_frame PartyCharAltSprite6, 16
        anim_frame_loop PartyCharSprite6

PartyCharAnim7:
@e9c3:  anim_frame PartyCharSprite7, 16
        anim_frame PartyCharSprite7, 16
        anim_frame_loop PartyCharSprite7

@e9cc:  anim_frame PartyCharSprite7, 16
        anim_frame PartyCharAltSprite7, 16
        anim_frame_loop PartyCharSprite7

PartyCharAnim8:
@e9d5:  anim_frame PartyCharSprite8, 16
        anim_frame PartyCharSprite8, 16
        anim_frame_loop PartyCharSprite8

@e9de:  anim_frame PartyCharSprite8, 16
        anim_frame PartyCharAltSprite8, 16
        anim_frame_loop PartyCharSprite8

PartyCharAnim9:
@e9e7:  anim_frame PartyCharSprite9, 16
        anim_frame PartyCharSprite9, 16
        anim_frame_loop PartyCharSprite9

@e9f0:  anim_frame PartyCharSprite9, 16
        anim_frame PartyCharAltSprite9, 16
        anim_frame_loop PartyCharSprite9

PartyCharAnim10:
@e9f9:  anim_frame PartyCharSprite10, 16
        anim_frame PartyCharSprite10, 16
        anim_frame_loop PartyCharSprite10

@ea02:  anim_frame PartyCharSprite10, 16
        anim_frame PartyCharAltSprite10, 16
        anim_frame_loop PartyCharSprite10

PartyCharAnim11:
@ea0b:  anim_frame PartyCharSprite11, 16
        anim_frame PartyCharSprite11, 16
        anim_frame_loop PartyCharSprite11

@ea14:  anim_frame PartyCharSprite11, 16
        anim_frame PartyCharAltSprite11, 16
        anim_frame_loop PartyCharSprite11

PartyCharAnim12:
@ea1d:  anim_frame PartyCharSprite12, 16
        anim_frame PartyCharSprite12, 16
        anim_frame_loop PartyCharSprite12

@ea26:  anim_frame PartyCharSprite12, 16
        anim_frame PartyCharAltSprite12, 16
        anim_frame_loop PartyCharSprite12

PartyCharAnim13:
@ea2f:  anim_frame PartyCharSprite13, 16
        anim_frame PartyCharSprite13, 16
        anim_frame_loop PartyCharSprite13

@ea38:  anim_frame PartyCharSprite13, 16
        anim_frame PartyCharAltSprite13, 16
        anim_frame_loop PartyCharSprite13

PartyCharAnim14:
@ea41:  anim_frame_stop PartyCharSprite14

PartyCharAnim15:
@ea44:  anim_frame_stop PartyCharSprite15

PartyCharAnim16:
@ea47:  anim_frame_stop PartyCharSprite16

PartyCharAnim17:
@ea4a:  anim_frame_stop PartyCharSprite17

PartyCharAnim18:
@ea4d:  anim_frame_stop PartyCharSprite18

PartyCharAnim19:
@ea50:  anim_frame_stop PartyCharSprite19

PartyCharAnim20:
@ea53:  anim_frame_stop PartyCharSprite20

PartyCharAnim21:
@ea56:  anim_frame_stop PartyCharSprite21

PartyCharAnim22:
@ea59:  anim_frame_stop PartyCharSprite22

; ------------------------------------------------------------------------------

; save/party menu character sprite data
PartyCharSprite0:
@ea5c:  .byte   2
        .byte   $80,$01,$00,$39
        .byte   $80,$11,$02,$39

PartyCharAltSprite0:
@ea65:  .byte   2
        .byte   $80,$00,$04,$39
        .byte   $80,$10,$06,$39

PartyCharSprite1:
@ea6e:  .byte   2
        .byte   $80,$01,$08,$37
        .byte   $80,$11,$0a,$37

PartyCharAltSprite1:
@ea77:  .byte   2
        .byte   $80,$00,$0c,$37
        .byte   $80,$10,$0e,$37

PartyCharSprite2:
@ea80:  .byte   2
        .byte   $80,$01,$20,$3d
        .byte   $80,$11,$22,$3d

PartyCharAltSprite2:
@ea89:  .byte   2
        .byte   $80,$00,$24,$3d
        .byte   $80,$10,$26,$3d

PartyCharSprite3:
@ea92:  .byte   2
        .byte   $80,$01,$28,$3d
        .byte   $80,$11,$2a,$3d

PartyCharAltSprite3:
@ea9b:  .byte   2
        .byte   $80,$00,$2c,$3d
        .byte   $80,$10,$2e,$3d

PartyCharSprite4:
@eaa4:  .byte   2
        .byte   $80,$01,$40,$35
        .byte   $80,$11,$42,$35

PartyCharAltSprite4:
@eaad:  .byte   2
        .byte   $80,$00,$44,$35
        .byte   $80,$10,$46,$35

PartyCharSprite5:
@eab6:  .byte   2
        .byte   $80,$01,$48,$35
        .byte   $80,$11,$4a,$35

PartyCharAltSprite5:
@eabf:  .byte   2
        .byte   $80,$00,$4c,$35
        .byte   $80,$10,$4e,$35

PartyCharSprite6:
@eac8:  .byte   2
        .byte   $80,$01,$60,$35
        .byte   $80,$11,$62,$35

PartyCharAltSprite6:
@ead1:  .byte   2
        .byte   $80,$00,$64,$35
        .byte   $80,$10,$66,$35

PartyCharSprite7:
@eada:  .byte   2
        .byte   $80,$01,$68,$3b
        .byte   $80,$11,$6a,$3b

PartyCharAltSprite7:
@eae3:  .byte   2
        .byte   $80,$00,$6c,$3b
        .byte   $80,$10,$6e,$3b

PartyCharSprite8:
@eaec:  .byte   2
        .byte   $80,$01,$80,$3b
        .byte   $80,$11,$82,$3b

PartyCharAltSprite8:
@eaf5:  .byte   2
        .byte   $80,$00,$84,$3b
        .byte   $80,$10,$86,$3b

PartyCharSprite9:
@eafe:  .byte   2
        .byte   $80,$01,$88,$3d
        .byte   $80,$11,$8a,$3d

PartyCharAltSprite9:
@eb07:  .byte   2
        .byte   $80,$00,$8c,$3d
        .byte   $80,$10,$8e,$3d

PartyCharSprite10:
@eb10:  .byte   2
        .byte   $80,$01,$a0,$3f
        .byte   $80,$11,$a2,$3f

PartyCharAltSprite10:
@eb19:  .byte   2
        .byte   $80,$00,$a4,$3f
        .byte   $80,$10,$a6,$3f

PartyCharSprite11:
@eb22:  .byte   2
        .byte   $80,$01,$a8,$3b
        .byte   $80,$11,$aa,$3b

PartyCharAltSprite11:
@eb2b:  .byte   2
        .byte   $80,$00,$ac,$3b
        .byte   $80,$10,$ae,$3b

PartyCharSprite12:
@eb34:  .byte   2
        .byte   $80,$01,$c0,$3b
        .byte   $80,$11,$c2,$3b

PartyCharAltSprite12:
@eb3d:  .byte   2
        .byte   $80,$00,$c4,$3b
        .byte   $80,$10,$c6,$3b

PartyCharSprite13:
@eb46:  .byte   2
        .byte   $80,$01,$c8,$3f
        .byte   $80,$11,$ca,$3f

PartyCharAltSprite13:
@eb4f:  .byte   2
        .byte   $80,$00,$cc,$3f
        .byte   $80,$10,$ce,$3f

PartyCharSprite14:
@eb58:  .byte   2
        .byte   $80,$01,$e0,$37
        .byte   $80,$11,$e2,$37

PartyCharSprite15:
@eb61:  .byte   2
        .byte   $80,$01,$e8,$35
        .byte   $80,$11,$ea,$35

PartyCharSprite16:
@eb6a:  .byte   2
        .byte   $80,$01,$04,$35
        .byte   $80,$11,$06,$35

PartyCharSprite17:
@eb73:  .byte   2
        .byte   $80,$01,$0c,$3b
        .byte   $80,$11,$0e,$3b

PartyCharSprite18:
@eb7c:  .byte   2
        .byte   $80,$01,$24,$39
        .byte   $80,$11,$26,$39

PartyCharSprite19:
@eb85:  .byte   2
        .byte   $80,$01,$2c,$37
        .byte   $80,$11,$2e,$37

PartyCharSprite20:
@eb8e:  .byte   2
        .byte   $80,$01,$44,$35
        .byte   $80,$11,$46,$35

PartyCharSprite21:
@eb97:  .byte   2
        .byte   $80,$01,$4c,$39
        .byte   $80,$11,$4e,$39

PartyCharSprite22:
@eba0:  .byte   2
        .byte   $80,$01,$e0,$35
        .byte   $80,$11,$e2,$35

; ------------------------------------------------------------------------------

; animation data for arrow under characters forced to be in the party
PartyArrowAnim:
@eba9:  anim_frame_stop PartyArrowSprite

PartyArrowSprite:
        .incbin "assets/gfx/menu_sprite/party_arrow.obj"

; ------------------------------------------------------------------------------

; shop character sprite x positions
ShopCharXTbl:
@ebb1:  .byte   $10,$30,$50,$70,$90,$b0,$d0
        .byte   $10,$30,$50,$70,$90,$b0,$d0

; shop character sprite y positions
ShopCharYTbl:
@ebbf:  .byte   $ac,$ac,$ac,$ac,$ac,$ac,$ac
        .byte   $c8,$c8,$c8,$c8,$c8,$c8,$c8

; ------------------------------------------------------------------------------

; shop equip symbol animation data

ShopEquipIconAnim:

; "E" (already equipped)
ShopEquipIconAnim1:
@ebcd:  anim_frame ShopEquipIconSprite0, 8
        anim_frame ShopEquipIconSprite0, 8
        anim_frame ShopEquipIconSprite0, 8
        anim_frame_loop ShopEquipIconSprite0

; up arrow (better)
ShopEquipIconAnim2:
@ebd9:  anim_frame ShopEquipIconSprite4, 8
        anim_frame ShopEquipIconSprite3, 8
        anim_frame ShopEquipIconSprite2, 8
        anim_frame_loop ShopEquipIconSprite2

; down arrow (worse)
ShopEquipIconAnim3:
@ebe5:  anim_frame ShopEquipIconSprite7, 8
        anim_frame ShopEquipIconSprite6, 8
        anim_frame ShopEquipIconSprite5, 8
        anim_frame_loop ShopEquipIconSprite5

; equals sign (same)
ShopEquipIconAnim4:
@ebf1:  anim_frame ShopEquipIconSprite1, 8
        anim_frame ShopEquipIconSprite1, 8
        anim_frame ShopEquipIconSprite1, 8
        anim_frame_loop ShopEquipIconSprite1

ShopEquipIconSprite0:
        .incbin "assets/gfx/menu_sprite/shop_equip_icon_0.obj"

ShopEquipIconSprite1:
        .incbin "assets/gfx/menu_sprite/shop_equip_icon_1.obj"

ShopEquipIconSprite2:
        .incbin "assets/gfx/menu_sprite/shop_equip_icon_2.obj"

ShopEquipIconSprite3:
        .incbin "assets/gfx/menu_sprite/shop_equip_icon_3.obj"

ShopEquipIconSprite4:
        .incbin "assets/gfx/menu_sprite/shop_equip_icon_4.obj"

ShopEquipIconSprite5:
        .incbin "assets/gfx/menu_sprite/shop_equip_icon_5.obj"

ShopEquipIconSprite6:
        .incbin "assets/gfx/menu_sprite/shop_equip_icon_6.obj"

ShopEquipIconSprite7:
        .incbin "assets/gfx/menu_sprite/shop_equip_icon_7.obj"

; ------------------------------------------------------------------------------

; pointers to status menu icon animation data
StatusIconAnimPtrs:
@ec25:  .addr   StatusIconAnim0
        .addr   StatusIconAnim1
        .addr   StatusIconAnim2
        .addr   StatusIconAnim3
        .addr   StatusIconAnim4
        .addr   StatusIconAnim5
        .addr   StatusIconAnim6

; status menu icon animation data
StatusIconAnim0:
        anim_frame_stop StatusIconSprite0

StatusIconAnim1:
        anim_frame_stop StatusIconSprite1

StatusIconAnim2:
        anim_frame_stop StatusIconSprite2

StatusIconAnim3:
        anim_frame_stop StatusIconSprite3

StatusIconAnim4:
        anim_frame_stop StatusIconSprite4

StatusIconAnim5:
        anim_frame_stop StatusIconSprite5

StatusIconAnim6:
        anim_frame_stop StatusIconSprite6

; status menu icon sprite data

; float
StatusIconSprite0:
        .incbin "assets/gfx/menu_sprite/status_icon_0.obj"

; petrify
StatusIconSprite1:
        .incbin "assets/gfx/menu_sprite/status_icon_1.obj"

; imp
StatusIconSprite2:
        .incbin "assets/gfx/menu_sprite/status_icon_2.obj"

; invisible
StatusIconSprite3:
        .incbin "assets/gfx/menu_sprite/status_icon_3.obj"

; poison
StatusIconSprite4:
        .incbin "assets/gfx/menu_sprite/status_icon_4.obj"

; zombie
StatusIconSprite5:
        .incbin "assets/gfx/menu_sprite/status_icon_5.obj"

; blind
StatusIconSprite6:
        .incbin "assets/gfx/menu_sprite/status_icon_6.obj"

; ------------------------------------------------------------------------------

; pointers to arrow animation data for item details
ItemDetailArrowAnimPtrs:
@ec6b:  .addr   ItemDetailArrowAnimHidden
        .addr   ItemDetailArrowAnimShown

ItemDetailArrowAnimShown:
@ec6f:  anim_frame ItemDetailArrowHidden, 16
        anim_frame ItemDetailArrowShown, 16
        anim_frame_loop ItemDetailArrowHidden

ItemDetailArrowAnimHidden:
@ec78:  anim_frame ItemDetailArrowHidden, 16
        anim_frame ItemDetailArrowHidden, 16
        anim_frame_loop ItemDetailArrowHidden

ItemDetailArrowHidden:
@ec81:  .byte   0

ItemDetailArrowShown:
        .incbin "assets/gfx/menu_sprite/item_detail_arrow.obj"

; ------------------------------------------------------------------------------

; colosseum "VS" animation data
ColosseumVSAnim:
@ec87:  anim_frame_stop ColosseumVSSprite

; colosseum "VS" sprite data
ColosseumVSSprite:
        .incbin "assets/gfx/menu_sprite/colosseum_vs.obj"

; ------------------------------------------------------------------------------

; double-headed coin animation data (Edgar's ending scene)

; do spinning animation (40 frames total)
.mac edgar_coin_spin_anim
        anim_frame EdgarCoinSprite0, 4
        anim_frame EdgarCoinSprite1, 4
        anim_frame EdgarCoinSprite2, 4
        anim_frame EdgarCoinSprite3, 4
        anim_frame EdgarCoinSprite4, 4
        anim_frame EdgarCoinSprite5, 4
        anim_frame EdgarCoinSprite1, 4
        anim_frame EdgarCoinSprite2, 4
        anim_frame EdgarCoinSprite3, 4
        anim_frame EdgarCoinSprite4, 4
.endmac

EdgarCoinAnim:
        edgar_coin_spin_anim
        edgar_coin_spin_anim
        edgar_coin_spin_anim
        edgar_coin_spin_anim
        edgar_coin_spin_anim
; stop on the edgar side of the coin
        anim_frame EdgarCoinSprite0, 180
        anim_frame EdgarCoinSprite0, 180
        anim_frame EdgarCoinSprite0, 70
        edgar_coin_spin_anim
        edgar_coin_spin_anim
; stop on the sabin side of the coin
        anim_frame_stop EdgarCoinSprite5

EdgarCoinSprite0:
        .incbin "assets/gfx/ending/sprite/edgar_coin_0.obj"

EdgarCoinSprite1:
        .incbin "assets/gfx/ending/sprite/edgar_coin_1.obj"

EdgarCoinSprite2:
        .incbin "assets/gfx/ending/sprite/edgar_coin_2.obj"

EdgarCoinSprite3:
        .incbin "assets/gfx/ending/sprite/edgar_coin_3.obj"

EdgarCoinSprite4:
        .incbin "assets/gfx/ending/sprite/edgar_coin_4.obj"

EdgarCoinSprite5:
        .incbin "assets/gfx/ending/sprite/edgar_coin_5.obj"

; ------------------------------------------------------------------------------
