
; +----------------------------------------------------------------------------+
; |                                                                            |
; |                            FINAL FANTASY VI                                |
; |                                                                            |
; +----------------------------------------------------------------------------+
; | file: opening.asm                                                          |
; |                                                                            |
; | description: opening credits                                               |
; |                                                                            |
; | created: 8/2/2022                                                          |
; +----------------------------------------------------------------------------+

; ------------------------------------------------------------------------------

; [ magitek march ]

OpeningMain:
@57f3:  php
        longai
        pha
        phx
        phy
        phb
        phd
        jsr     InitCutscene
        jsr     InitOpening
        jsr     OpeningLoop
        jsr     SoundOff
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

; [ magitek march init ]

InitOpening:
@5813:  jsr     InitHWRegs
        jsr     InitOpeningPPU
        lda     #$ff                    ; master volume = max
        sta     f:$001302
        lda     #$10                    ; spc command $10 (play song)
        sta     f:$001300
        lda     #$04                    ; song $04 (opening theme 3)
        sta     f:$001301
        jsl     ExecSound_ext
        jsr     InitRAM
        jsr     ClearVRAM
        jsr     ResetTasks
        jsr     InitOpeningGfx
        rts

; ------------------------------------------------------------------------------

; [ init hardware registers (magitek march) ]

InitOpeningPPU:
@583c:  phb
        lda     #$00
        pha
        plb
        lda     #$03
        sta     hOBJSEL
        ldx     $00
        stx     hOAMADDL
        lda     #$07
        sta     hBGMODE
        lda     #$78
        sta     hBG1SC
        lda     #$7c
        sta     hBG2SC
        lda     #$74
        sta     hBG3SC
        sta     hBG4SC
        lda     #$22
        sta     hBG12NBA
        lda     #$77
        sta     hBG34NBA
        clr_a
        sta     hM7SEL
        plb
        rts

; ------------------------------------------------------------------------------

; [ magitek march main loop ]

OpeningLoop:
@5872:  clr_a
        lda     $19
        bmi     @588f
        asl
        tax
        jsr     (near OpeningStateTbl,x)
        lda     $06
        bit     #$80
        bne     @588a
        jsr     ExecTasks
        jsr     WaitVBlank
        bra     @5872
@588a:  lda     #$ff
        sta     $0200
@588f:  ldy     #15
        sty     $15
        lda     #0
        ldy     #near ScreenFadeOutTask
        jsr     CreateTask
@589c:  ldy     $15
        beq     @58a8
        jsr     ExecTasks
        jsr     WaitVBlank
        bra     @589c
@58a8:  jsl     PopMode7Vars_ext
        rts

.enum OPENING_STATE
        INIT
        FADE_IN
        SUSTAIN
        TERMINATE

        COUNT
.endenum

; magitek march jump table
OpeningStateTbl:
        ptr_tbl OPENING_STATE

; ------------------------------------------------------------------------------

; [ magitek march $00: init ]

        array_label OPENING_STATE, OPENING_STATE::INIT
@58b5:  jsr     InitOpeningMode7Vars
        jsr     InitOpeningHDMA
        phb
        lda     #$00
        pha
        plb
        jsl     PushMode7Vars_ext
        jsl     UpdateMode7Vars_ext
        plb
        jsr     _7e5c45
        jsr     ResetTasks

; clear sprite palettes
        ldx     #$3100
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$3120
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$3160
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$3180
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$31a0
        ldy     #near BlackPal
        jsr     LoadPal

; clear bg palettes
        ldx     #$3000
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$3020
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$3040
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$3060
        ldy     #near BlackPal
        jsr     LoadPal
        ldx     #$30e0
        ldy     #near BlackPal
        jsr     LoadPal

; set magitek armor x positions
        lda     #$68
        sta     $39
        lda     #$48
        sta     $3a
        lda     #$78
        sta     $3b
        lda     #$c0

; set magitek armor y positions
        sta     $3c
        lda     #$80
        sta     $3d
        lda     #$90
        sta     $3e
        stz     $29
        stz     $2a
        ldy     #$0038
        sty     $2b
        stz     $37
        stz     $38

; create magitek armor sprite tasks
        lda     #0
        ldy     #near ArmorOffsetTask
        jsr     CreateTask
        clr_a
        jsr     CreateArmorTask
        lda     #1
        jsr     CreateArmorTask
        lda     #2
        jsr     CreateArmorTask

; fade in sprite palettes
        ldx     #$3120
        ldy     #near OpeningSnowSpritePal
        lda     #1
        jsr     CreateFadePalTask
        ldx     #$3160
        ldy     #near OpeningSnowSpritePal
        lda     #2
        jsr     CreateFadePalTask
        ldx     #$3180
        ldy     #near OpeningSnowSpritePal
        lda     #4
        jsr     CreateFadePalTask
        ldx     #$31a0
        ldy     #near OpeningSnowSpritePal
        lda     #6
        jsr     CreateFadePalTask
        ldx     #$3100
        ldy     #near OpeningArmorPal
        lda     #3
        jsr     CreateFadePalTask

; fade in bg palettes
        ldx     #$3020
        ldy     #near OpeningBGPal1
        lda     #2
        jsr     CreateFadePalTask
        ldx     #$3040
        ldy     #near OpeningBGPal2
        lda     #2
        jsr     CreateFadePalTask
        ldx     #$3060
        ldy     #near OpeningBGPal3
        lda     #2
        jsr     CreateFadePalTask
        ldx     #$30e0
        ldy     #near TitleTownPal1
        lda     #4
        jsr     CreateFadePalTask

; create snow task
        lda     #0
        ldy     #near OpeningSnowTask
        jsr     CreateTask
        lda     #0
        ldy     #near OpeningScrollTask
        jsr     CreateTask
        lda     #0

; create tasks for moving magitek armor up initially
        ldy     #near ArmorMoveTask
        jsr     CreateTask
        clr_a
        sta     $3901,x
        lda     #1
        sta     $3600,x
        lda     #90
        sta     $3900,x
        longa
        lda     #near -96
        sta     $3800,x
        shorta
        lda     #0
        ldy     #near ArmorMoveTask
        jsr     CreateTask
        lda     #1
        sta     $3901,x
        lda     #10
        sta     $3600,x
        lda     #40
        sta     $3900,x
        longa
        lda     #near -160
        sta     $3800,x
        shorta
        lda     #0
        ldy     #near ArmorMoveTask
        jsr     CreateTask
        lda     #2
        sta     $3901,x
        lda     #7
        sta     $3600,x
        lda     #45
        sta     $3900,x
        longa
        lda     #near -128
        sta     $3800,x
        shorta
        inc     $19
        lda     #$01
        sta     $32
        jsr     WaitVBlank
; start credits earlier in the English version because there's two extra lines
.if LANG_EN
        ldy     #202
.else
        ldy     #322
.endif
        sty     $15
        lda     #$0f
        sta     $32
        rts

; ------------------------------------------------------------------------------

; [ magitek march $01: fade in ]

; delay before credits start

        array_label OPENING_STATE, OPENING_STATE::FADE_IN
@5a4c:  ldy     $15
        bne     @5a62
        inc     $19
; English version is longer because there's two extra lines
.if LANG_EN
        ldy     #55 * 60
.else
        ldy     #51 * 60
.endif
        sty     $15
        lda     #0
        ldy     #near CreditsTextTask
        jsr     CreateTask
        jsr     CreateTownLightsThread
@5a62:  jsr     UpdateMode7Pos
        rts

; ------------------------------------------------------------------------------

; [ magitek march $02: sustain ]

        array_label OPENING_STATE, OPENING_STATE::SUSTAIN
@5a66:  ldy     $15
        bne     @5a6c
        inc     $19
@5a6c:  jsr     UpdateMode7Pos
        rts

; ------------------------------------------------------------------------------

; [ magitek march $03: terminate ]

        array_label OPENING_STATE, OPENING_STATE::TERMINATE
@5a70:  lda     #$ff
        sta     $19
        clr_a
        sta     $0200
        rts

; ------------------------------------------------------------------------------

; [ update mode 7 XY registers ]

UpdateMode7Pos:
@5a79:  lda     $3f
        sta     f:hM7X
        lda     $40
        sta     f:hM7X
        lda     $41
        sta     f:hM7Y
        lda     $42
        sta     f:hM7Y
        rts

; ------------------------------------------------------------------------------

; [ task to move magitek armor up initially ]

ArmorMoveTask:
@5a92:  tax
        jmp     (near ArmorMoveTaskTbl,x)

.enum ARMOR_MOVE_TASK
        INIT
        DELAY
        SUSTAIN

        COUNT
.endenum

ArmorMoveTaskTbl:
        ptr_tbl ARMOR_MOVE_TASK

; ------------------------------------------------------------------------------

        array_label ARMOR_MOVE_TASK, ARMOR_MOVE_TASK::INIT
@5a9c:  ldx     $1d
        inc     $3a00,x
        clr_a
        lda     $3901,x
        tay
        lda     $003c,y
        sta     $3401,x
        stz     $3400,x

        array_label ARMOR_MOVE_TASK, ARMOR_MOVE_TASK::DELAY
@5aaf:  ldx     $1d
        lda     $3600,x
        bne     @5ac1
        inc     $3a00,x
        lda     $3900,x
        sta     $3600,x
        sec
        rts
@5ac1:  dec     $3600,x
        sec
        rts

        array_label ARMOR_MOVE_TASK, ARMOR_MOVE_TASK::SUSTAIN
@5ac6:  ldx     $1d
        lda     $3600,x
        beq     @5aeb
        longa
        lda     $3400,x
        clc
        adc     $3800,x
        sta     $3400,x
        shorta
        clr_a
        lda     $3901,x
        tay
        lda     $3401,x
        sta     $003c,y
        dec     $3600,x
        sec
        rts

; terminate task
@5aeb:  clc
        rts

; ------------------------------------------------------------------------------

; [ bg scrolling task for opening credits ]

OpeningScrollTask:
@5aed:  lda     $18
        and     #%11
        bne     @5afb
        longa
        dec     $41
        dec     $27
        shorta
@5afb:  lda     $18
        and     #%111111
        bne     @5b06
        ldy     $2b
        iny
        sty     $2b
@5b06:  sec
        rts

; ------------------------------------------------------------------------------

; [ create magitek armor task ]

; A: magitek armor index

CreateArmorTask:
@5b08:  sta     $f4
        asl3
        sta     $f3
        ldy     $00
@5b11:  phy
        lda     #2
        ldy     #near ArmorTask
        jsr     CreateTask
        lda     $f4
        sta     $3900,x
        lda     $f3
        sta     $3901,x
        ply
        longa
        lda     ArmorAnimTbl,y          ; animation pointer
        sta     $3500,x
        shorta
        iny2
        lda     ArmorAnimTbl,y          ; x offset
        sta     $3701,x
        iny
        lda     ArmorAnimTbl,y          ; y offset
        sta     $3801,x
        iny                             ; next sprite
        cpy     #sizeof_ArmorAnimTbl
        bne     @5b11
        rts

; ------------------------------------------------------------------------------

.mac armor_anim anim_ptr, x_offset, y_offset
        .addr anim_ptr
        .byte <x_offset, <y_offset
.endmac

; pointer to each animated sprite of magitek armor
ArmorAnimTbl:
@5b45:  armor_anim ArmorPelvisAnim, +4, -8
        armor_anim ArmorBodyAnim, +0, +0
        armor_anim ArmorLeftLegAnim, -3, -32
        armor_anim ArmorRightLegAnim, -5, -32
        armor_anim ArmorLeftArmAnim, +4, +8
        armor_anim ArmorRightArmAnim, +4, +8
        calc_size ArmorAnimTbl

; ------------------------------------------------------------------------------

; [ init opening credits hdma ]

InitOpeningHDMA:
@5b5d:  phb
        lda     #$00
        pha
        plb
        lda     #$17
        sta     hTM
        lda     #$02
        sta     hTS

; fixed color
        lda     #$e0
        sta     hCOLDATA
        stz     hDMA2::CTRL
        lda     #<hCOLDATA
        sta     hDMA2::HREG
        ldy     #near OpeningFixedColorHDMATbl
        sty     hDMA2::ADDR
        lda     #^OpeningFixedColorHDMATbl
        sta     hDMA2::ADDR_B
        sta     hDMA2::HDMA_B

; bg mode
        stz     hDMA3::CTRL
        lda     #<hBGMODE
        sta     hDMA3::HREG
        ldy     #near OpeningBGModeHDMATbl
        sty     hDMA3::ADDR
        lda     #^OpeningBGModeHDMATbl
        sta     hDMA3::ADDR_B
        sta     hDMA3::HDMA_B

; color math
        lda     #$01
        sta     hDMA4::CTRL
        lda     #<hCGSWSEL
        sta     hDMA4::HREG
        ldy     #near OpeningColorMathHDMATbl
        sty     hDMA4::ADDR
        lda     #^OpeningColorMathHDMATbl
        sta     hDMA4::ADDR_B
        sta     hDMA4::HDMA_B

; bg3 scroll
        sta     hDMA5::ADDR_B
        sta     hDMA5::HDMA_B
        lda     #$02
        sta     hDMA5::CTRL
        lda     #<hBG3HOFS
        sta     hDMA5::HREG
        ldy     #near OpeningBG3ScrollHDMATbl
        sty     hDMA5::ADDR

; mode7 A & B
        lda     #$43
        sta     hDMA6::CTRL
        lda     #<hM7A
        sta     hDMA6::HREG
        ldy     #near OpeningM7ABHDMATbl
        sty     hDMA6::ADDR
        lda     #^OpeningM7ABHDMATbl
        sta     hDMA6::ADDR_B
        sta     hDMA6::HDMA_B

; mode7 C & D
        lda     #$43
        sta     hDMA7::CTRL
        lda     #<hM7C
        sta     hDMA7::HREG
        ldy     #near OpeningM7CDHDMATbl
        sty     hDMA7::ADDR
        lda     #^OpeningM7CDHDMATbl
        sta     hDMA7::ADDR_B
        sta     hDMA7::HDMA_B

; enable hdma channels 2-7
        lda     #$fc
        tsb     $31
        plb
        rts

; ------------------------------------------------------------------------------

; bg3 scroll
OpeningBG3ScrollHDMATbl:
.if LANG_EN
        hdma_word 39, 0
        hdma_word 16, 0
        hdma_word 16, 0
        hdma_word 16, 0
        hdma_end
.else
        hdma_word 39, 255
        hdma_word 16, 255
        hdma_word 16, 255
        hdma_word 16, 255
        hdma_end
.endif

; color math
OpeningColorMathHDMATbl:
        hdma_2byte 84, {$82, $04}
        hdma_2byte 1, {$80, $81}
        hdma_end

; mode 7 A & B
OpeningM7ABHDMATbl:
        hdma_addr 100 | $80, $3ca0
        hdma_addr 123 | $80, $3e30
        hdma_end

; mode 7 C & D
OpeningM7CDHDMATbl:
        hdma_addr 100 | $80, $4020
        hdma_addr 123 | $80, $41b0
        hdma_end

; fixed color
OpeningFixedColorHDMATbl:
@5c23:  hdma_byte 84, $e0
        hdma_byte 1, $ed
        hdma_byte 1, $eb
        hdma_byte 1, $ea
        hdma_byte 2, $e9
        hdma_byte 3, $e8
        hdma_byte 4, $e7
        hdma_byte 5, $e6
        hdma_byte 6, $e5
        hdma_byte 7, $e4
        hdma_byte 8, $e3
        hdma_byte 12, $e2
        hdma_byte 15, $e1
        hdma_byte 30, $e0
        hdma_end

; bg mode
OpeningBGModeHDMATbl:
        hdma_byte 84, $09
        hdma_byte 1, 7
        hdma_end

; ------------------------------------------------------------------------------

; [ copy mode 7 variables from buffer to hdma data ]

_7e5c45:
m7data_marge:
@5c45:  clr_axy
        longa
@5c4a:  lda     $0300,x                 ; m7a
        sta     $3d00,y
        lda     $0680,x                 ; m7c
        sta     $4080,y
        iny2
        lda     $04c0,x                 ; m7b
        sta     $3d00,y
        lda     $0840,x                 ; m7d
        sta     $4080,y
        iny2
        inx2
        cpx     #$01c0
        bne     @5c4a
        shorta
        rts

; ------------------------------------------------------------------------------

; [ init mode 7 variables for opening credits ]

InitOpeningMode7Vars:
@5c70:  ldy     #$0100
        sty     $3f
        ldy     #$0080
        sty     $41
        sty     $25
        clr_ay
        sty     $27
        stz     $72
        stz     $73
        stz     $74
        ldy     #$00e0
        sty     $87
        ldy     #$4000
        sty     $8b
        ldy     #$0000
        sty     $8d
        ldy     #$ffff
        sty     $8f
        jsr     _7e5cb1

; clear bg3 tilemap for credits text
        ldy     #$7440                  ; destination: $7440 (vram)
        sty     $10
        ldy     #$4400                  ; source: 7e/4400
        sty     $12
        lda     #$7e
        sta     $14
        ldy     #$0280                  ; size: $0280 bytes
        sty     $0e
        rts

; ------------------------------------------------------------------------------

; [ clear bg3 tilemap buffer ]

_7e5cb1:
@5cb1:  clr_ax
@5cb3:  stz     $4400,x
        inx
        cpx     #$0280
        bne     @5cb3
        rts

; ------------------------------------------------------------------------------

; [ create narshe blinking lights thread ]

CreateTownLightsThread:
@5cbd:  lda     #0
        ldy     #near TownLightsThread
        jsr     CreateTask
        rts

; ------------------------------------------------------------------------------

; [ narshe blinking lights thread ]

TownLightsThread:
@5cc6:  lda     $18         ; frame counter
        and     #%1
        bne     @5cd7
        ldx     #$30e0
        ldy     #near TitleTownPal1
        jsr     LoadPal
        bra     @5ce0
@5cd7:  ldx     #$30e0
        ldy     #near TitleTownPal2
        jsr     LoadPal
@5ce0:  sec
        rts

; ------------------------------------------------------------------------------

; [ opening credits text task ]

CreditsTextTask:
@5ce2:  tax
        jmp     (near CreditsTextTaskTbl,x)

.enum CREDITS_TEXT_TASK
        INIT
        SUSTAIN

        COUNT
.endenum

CreditsTextTaskTbl:
        ptr_tbl CREDITS_TEXT_TASK

; ------------------------------------------------------------------------------

        array_label CREDITS_TEXT_TASK, CREDITS_TEXT_TASK::INIT
@5cea:  ldx     $1d
        inc     $3a00,x
        longa
        lda     #near CreditsTextTbl
        sta     $3500,x
        shorta
        jsr     InitAnimTask

        array_label CREDITS_TEXT_TASK, CREDITS_TEXT_TASK::SUSTAIN
@5cfc:  ldx     $1d
        lda     $3b01,x
        cmp     #$01
        bne     @5d10
        ldx     #$3000
        ldy     #near OpeningFontPal
        lda     #1
        jsr     CreateFadePalTask
@5d10:  ldx     $1d
        lda     $3b01,x
        cmp     #$20
        bne     @5d24
        ldx     #$3000
        ldy     #near BlackPal
        lda     #1
        jsr     CreateFadePalTask
@5d24:  ldx     $1d
        lda     $3b01,x
        cmp     #$fe
        beq     @5d45
        jsr     UpdateAnimData
        shorti
        lda     $3b00,x
        tay
        longa
        lda     ($eb),y
        sta     $e7
        longi
        shorta
        jsr     DrawCreditsText
        sec
        rts
@5d45:  clc
        rts

; ------------------------------------------------------------------------------

; pointers to opening credits text data
CreditsTextTbl:
@5d47:  .addr   CreditsText_00
        .byte   $01
        .addr   CreditsText_01
        .byte   $8b

        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_02
        .byte   $01
        .addr   CreditsText_03
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_04
        .byte   $01
        .addr   CreditsText_05
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_06
        .byte   $01
        .addr   CreditsText_07
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_06
        .byte   $01
        .addr   CreditsText_08
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_09
        .byte   $01
        .addr   CreditsText_0a
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_0b
        .byte   $01
        .addr   CreditsText_0c
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_0d
        .byte   $01
        .addr   CreditsText_0e
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_0f
        .byte   $01
        .addr   CreditsText_10
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_0f
        .byte   $01
        .addr   CreditsText_11
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_12
        .byte   $01
        .addr   CreditsText_13
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_14
        .byte   $01
        .addr   CreditsText_15
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_16
        .byte   $01
        .addr   CreditsText_17
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_18
        .byte   $01
        .addr   CreditsText_19
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_1a
        .byte   $01
        .addr   CreditsText_1b
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_1c
        .byte   $01
        .addr   CreditsText_1d
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_1c
        .byte   $01
        .addr   CreditsText_1e
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_1c
        .byte   $01
        .addr   CreditsText_1f
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_20
        .byte   $01
        .addr   CreditsText_21
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_22
        .byte   $01
        .addr   CreditsText_23
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_24
        .byte   $01
        .addr   CreditsText_25
        .byte   $8b
        .addr   CreditsBlankText
        .byte   $01
        .addr   CreditsText_26
        .byte   $01
        .addr   CreditsText_27
        .byte   $8b
        .addr   CreditsBlankText
.if LANG_EN
        .byte   $01
        .addr   CreditsText_28
        .byte   $01
        .addr   CreditsText_29
        .byte   $8b
        .addr   CreditsBlankText
.endif
        .byte   $01
        .addr   CreditsBlankText
        .byte   $fe

; empty lines for opening credits text (clears tile data before loading the next string)
CreditsBlankText:
@5e19:  .word   $4446

        .charmap ' ',$01
        .byte   "                           ",$fe
        .byte   "                           ",$fe
        .byte   "                           ",$fe
        .byte   "                           ",$00

; ------------------------------------------------------------------------------

; [ draw opening credits text ]

DrawCreditsText:
@5e8b:  ldx     $00
        txy
        longa
        lda     ($e7)                   ; destination address (2 bytes)
        sta     $eb
        inc     $e7
        inc     $e7
        shorta
        lda     ($e7),y                 ; tile flags
        sta     $43
        iny
        clr_a
        lda     ($e7),y                 ; scroll position (which 7e/5f07 value to use)
        iny
        jsr     UpdateOpeningBG3ScrollHDMA

; parse text
@5ea6:  lda     ($e7),y
        beq     @5ec1                   ; null-terminator
        cmp     #$fe
        beq     @5ec2
        cmp     #$ff
        beq     @5ecb
        phy
        txy
        sta     ($eb),y
        inx
        txy
        lda     $43
        sta     ($eb),y
        inx
        ply
        iny
        bra     @5ea6
@5ec1:  rts

; $fe double newline (down 2 rows)
@5ec2:  longa_clc
        lda     #$0080
        sta     $e0
        bra     @5ed2

; $ff newline (down 1 row)
@5ecb:  longa_clc
        lda     #$0040
        sta     $e0
@5ed2:  lda     $eb
        adc     $e0
        sta     $eb
        shorta
        clr_ax
        iny
        bra     @5ea6

; ------------------------------------------------------------------------------

; [ update BG3 scroll HDMA table data for opening credits ]

UpdateOpeningBG3ScrollHDMA:
@5edf:  phx
        phy
        asl2
        tax
        lda     _7e5f07,x
        not_a
        sta     OpeningBG3ScrollHDMATbl+1
        lda     _7e5f07+1,x
        not_a
        sta     OpeningBG3ScrollHDMATbl+4
        lda     _7e5f07+2,x
        not_a
        sta     OpeningBG3ScrollHDMATbl+7
        lda     _7e5f07+3,x
        not_a
        sta     OpeningBG3ScrollHDMATbl+10
        ply
        plx
        rts

; ------------------------------------------------------------------------------

_7e5f07:
@5f07:  .byte   0,0,0,0
        .byte   0,0,4,0
        .byte   4,0,0,0
        .byte   0,4,0,0
        .byte   0,4,4,0
        .byte   4,4,0,0
        .byte   4,0,4,0
        .byte   0,4,0,4

; ------------------------------------------------------------------------------

; [ snowflake animation task for opening credits ]

OpeningSnowTask:
@5f27:  lda     $1f
        cmp     #$77
        bcs     @5f6c
        lda     #$40
        trb     $33
        lda     #0
        ldy     #near DefaultAnimTask
        jsr     CreateTask
        clr_a
        lda     $18
        and     #$07
        asl
        tay
        longa
        lda     OpeningSnowAnimTbl,y
        sta     $3500,x
        shorta
        phx
        jsr     TitleRand
        plx
        sta     $3301,x
        and     #$0f
        inc
        sta     $3801,x
        phx
        jsr     TitleRand
        plx
        sta     $3401,x
        sta     $3800,x
        and     #$03
        inc
        sta     $3701,x
        sta     $3700,x
@5f6c:  sec
        rts

; ------------------------------------------------------------------------------

; snowflake animation pointers
OpeningSnowAnimTbl:
@5f6e:  .addr   OpeningSnowAnim0
        .addr   OpeningSnowAnim1
        .addr   OpeningSnowAnim2
        .addr   OpeningSnowAnim3
        .addr   OpeningSnowAnim4
        .addr   OpeningSnowAnim5
        .addr   OpeningSnowAnim6
        .addr   OpeningSnowAnim2

; ------------------------------------------------------------------------------

; [ magitek armor task ]

ArmorTask:
@5f7e:  tax
        jmp     (near ArmorTaskTbl,x)

.enum ARMOR_TASK
        INIT
        SUSTAIN

        COUNT
.endenum

ArmorTaskTbl:
        ptr_tbl ARMOR_TASK

; ------------------------------------------------------------------------------

; [ magitek armor task 0: init ]

        array_label ARMOR_TASK, ARMOR_TASK::INIT
@5f86:  ldx     $1d
        inc     $3a00,x                 ; increment thread state
        jsr     InitAnimTask
        lda     $3901,x                 ; armor index * 8 (animation delay ???)
        clc
        adc     $3b01,x
        sta     $3b01,x
; fallthrough

; ------------------------------------------------------------------------------

; [ magitek armor task 1: update ]

        array_label ARMOR_TASK, ARMOR_TASK::SUSTAIN
@5f98:  ldx     $1d
        clr_a
        lda     $3900,x                 ; armor index
        tay
        lda     $37                     ; global x-offset (always zero)
        clc
        adc     $3701,x
        tyx
        adc     $39,x                   ; armor x-position
        ldx     $1d
        sta     $3301,x                 ; set x-position
        lda     $38                     ; global y-offset
        clc
        adc     $3801,x                 ; y-velocity
        tyx
        adc     $3c,x                   ; armor y-position
        ldx     $1d
        sta     $3401,x                 ; set y-position
        jsr     UpdateAnimTask
        sec
        rts

; ------------------------------------------------------------------------------

; [ magitek armor vertical offset thread ]

ArmorOffsetTask:
@5fc0:  tax
        jmp     (near ArmorOffsetTaskTbl,x)

.enum ARMOR_OFFSET_TASK
        INIT
        SUSTAIN

        COUNT
.endenum

ArmorOffsetTaskTbl:
        ptr_tbl ARMOR_OFFSET_TASK

; ------------------------------------------------------------------------------

; [ magitek armor vertical offset state 0: init ]

        array_label ARMOR_OFFSET_TASK, ARMOR_OFFSET_TASK::INIT
@5fc8:  ldx     $1d
        inc     $3a00,x                 ; increment thread state
        longa
        lda     #near ArmorOffsetTbl
        sta     $3500,x                 ; pointer to data below
        shorta
        lda     #$08
        sta     $3b01,x
        stz     $3b00,x
; fallthrough

; ------------------------------------------------------------------------------

; [ magitek armor vertical offset state 0: update ]

        array_label ARMOR_OFFSET_TASK, ARMOR_OFFSET_TASK::SUSTAIN
@5fdf:  ldx     $1d
        jsr     UpdateArmorOffset
        clr_a
        lda     $3b00,x
        tay
        lda     ($eb),y
        sta     $38                     ; set global y-offset
        sec
        rts

; ------------------------------------------------------------------------------

; [ update magitek armor vertical offset ]

UpdateArmorOffset:
@5fef:  longa
        lda     $3500,x
        sta     $eb
        shorta
@5ff8:  lda     $3b01,x
        cmp     #$ff
        bne     @6007
        stz     $3b00,x                 ; reset pointer
        jsr     GetArmorOffsetDur
        bra     @5ff8
@6007:  lda     $3b01,x
        bne     @6017
        inc     $3b00,x
        inc     $3b00,x
        jsr     GetArmorOffsetDur
        bra     @5ff8
@6017:  dec     $3b01,x
        rts

; ------------------------------------------------------------------------------

; [ get duration for armor y-offset (2nd byte) ]

GetArmorOffsetDur:
@601b:  clr_a
        lda     $3b00,x
        tay
        iny
        lda     ($eb),y
        sta     $3b01,x
        rts

; ------------------------------------------------------------------------------

; vertical offsets for magitek armor animation
;   2 bytes each, offset then duration
ArmorOffsetTbl:
@6027:  .byte   1,4
        .byte   2,8
        .byte   1,4
        .byte   0,4
        .byte   0,$ff  ; loop

; ------------------------------------------------------------------------------

; pointers to magitek armor sprite animation data (pelvis)
ArmorPelvisAnim:
        anim_frame ArmorPelvisSprite0, 4
        anim_frame ArmorPelvisSprite1, 16
        anim_frame ArmorPelvisSprite2, 4
        anim_frame ArmorPelvisSprite3, 16
        anim_frame_loop ArmorPelvisSprite2

; pointers to magitek armor sprite animation data (pelvis)
ArmorPelvisSprite0:
        .incbin "assets/gfx/opening/armor_pelvis_0.obj"

ArmorPelvisSprite1:
        .incbin "assets/gfx/opening/armor_pelvis_1.obj"

ArmorPelvisSprite2:
        .incbin "assets/gfx/opening/armor_pelvis_2.obj"

ArmorPelvisSprite3:
        .incbin "assets/gfx/opening/armor_pelvis_3.obj"

; ------------------------------------------------------------------------------

; pointers to magitek armor sprite animation data (body)
ArmorBodyAnim:
        anim_frame ArmorBodySprite0, 20
        anim_frame ArmorBodySprite1, 20
        anim_frame_loop ArmorBodySprite1

; magitek armor sprite animation data (body)
ArmorBodySprite0:
        .incbin "assets/gfx/opening/armor_body_0.obj"

ArmorBodySprite1:
        .incbin "assets/gfx/opening/armor_body_1.obj"

; ------------------------------------------------------------------------------

; pointers to magitek armor sprite animation data (left arm)
ArmorLeftArmAnim:
@607f:  anim_frame ArmorLeftArmSprite0, 8
        anim_frame ArmorLeftArmSprite1, 4
        anim_frame ArmorLeftArmSprite2, 4
        anim_frame ArmorLeftArmSprite3, 4
        anim_frame ArmorLeftArmSprite4, 8
        anim_frame ArmorLeftArmSprite5, 4
        anim_frame ArmorLeftArmSprite2, 4
        anim_frame ArmorLeftArmSprite3, 4
        anim_frame_loop ArmorLeftArmSprite3

; magitek armor sprite animation data (left arm)
ArmorLeftArmSprite0:
        .incbin "assets/gfx/opening/armor_left_arm_0.obj"

ArmorLeftArmSprite1:
        .incbin "assets/gfx/opening/armor_left_arm_1.obj"

ArmorLeftArmSprite2:
        .incbin "assets/gfx/opening/armor_left_arm_2.obj"

ArmorLeftArmSprite3:
        .incbin "assets/gfx/opening/armor_left_arm_3.obj"

ArmorLeftArmSprite4:
        .incbin "assets/gfx/opening/armor_left_arm_4.obj"

ArmorLeftArmSprite5:
        .incbin "assets/gfx/opening/armor_left_arm_5.obj"

; ------------------------------------------------------------------------------

; pointers to magitek armor sprite animation data (right arm)
ArmorRightArmAnim:
@60d0:  anim_frame ArmorRightArmSprite4, 8
        anim_frame ArmorRightArmSprite5, 4
        anim_frame ArmorRightArmSprite2, 4
        anim_frame ArmorRightArmSprite3, 4
        anim_frame ArmorRightArmSprite0, 8
        anim_frame ArmorRightArmSprite1, 4
        anim_frame ArmorRightArmSprite2, 4
        anim_frame ArmorRightArmSprite3, 4
        anim_frame_loop ArmorRightArmSprite3

; magitek armor sprite animation data (right arm)
ArmorRightArmSprite0:
        .incbin "assets/gfx/opening/armor_right_arm_0.obj"

ArmorRightArmSprite1:
        .incbin "assets/gfx/opening/armor_right_arm_1.obj"

ArmorRightArmSprite2:
        .incbin "assets/gfx/opening/armor_right_arm_2.obj"

ArmorRightArmSprite3:
        .incbin "assets/gfx/opening/armor_right_arm_3.obj"

ArmorRightArmSprite4:
        .incbin "assets/gfx/opening/armor_right_arm_4.obj"

ArmorRightArmSprite5:
        .incbin "assets/gfx/opening/armor_right_arm_5.obj"

; ------------------------------------------------------------------------------

; pointers to magitek armor sprite animation data (left leg)
ArmorLeftLegAnim:
@6121:  anim_frame ArmorLeftLegSprite0, 4
        anim_frame ArmorLeftLegSprite1, 4
        anim_frame ArmorLeftLegSprite2, 4
        anim_frame ArmorLeftLegSprite3, 4
        anim_frame ArmorLeftLegSprite4, 4
        anim_frame ArmorLeftLegSprite5, 8
        anim_frame ArmorLeftLegSprite6, 4
        anim_frame ArmorLeftLegSprite7, 4
        anim_frame ArmorLeftLegSprite8, 4
        anim_frame_loop ArmorLeftLegSprite8

; magitek armor sprite animation data (left leg)
ArmorLeftLegSprite0:
        .incbin "assets/gfx/opening/armor_left_leg_0.obj"

ArmorLeftLegSprite1:
        .incbin "assets/gfx/opening/armor_left_leg_1.obj"

ArmorLeftLegSprite2:
        .incbin "assets/gfx/opening/armor_left_leg_2.obj"

ArmorLeftLegSprite3:
        .incbin "assets/gfx/opening/armor_left_leg_3.obj"

ArmorLeftLegSprite4:
        .incbin "assets/gfx/opening/armor_left_leg_4.obj"

ArmorLeftLegSprite5:
        .incbin "assets/gfx/opening/armor_left_leg_5.obj"

ArmorLeftLegSprite6:
        .incbin "assets/gfx/opening/armor_left_leg_6.obj"

ArmorLeftLegSprite7:
        .incbin "assets/gfx/opening/armor_left_leg_7.obj"

ArmorLeftLegSprite8:
        .incbin "assets/gfx/opening/armor_left_leg_8.obj"

; ------------------------------------------------------------------------------

; pointers to magitek armor sprite animation data (right leg)
ArmorRightLegAnim:
@6190:  anim_frame ArmorRightLegSprite0, 8
        anim_frame ArmorRightLegSprite1, 4
        anim_frame ArmorRightLegSprite2, 4
        anim_frame ArmorRightLegSprite3, 4
        anim_frame ArmorRightLegSprite4, 4
        anim_frame ArmorRightLegSprite5, 4
        anim_frame ArmorRightLegSprite6, 4
        anim_frame ArmorRightLegSprite7, 4
        anim_frame ArmorRightLegSprite8, 4
        anim_frame_loop ArmorRightLegSprite8

; magitek armor sprite animation data (right leg)
ArmorRightLegSprite0:
        .incbin "assets/gfx/opening/armor_right_leg_0.obj"

ArmorRightLegSprite1:
        .incbin "assets/gfx/opening/armor_right_leg_1.obj"

ArmorRightLegSprite2:
        .incbin "assets/gfx/opening/armor_right_leg_2.obj"

ArmorRightLegSprite3:
        .incbin "assets/gfx/opening/armor_right_leg_3.obj"

ArmorRightLegSprite4:
        .incbin "assets/gfx/opening/armor_right_leg_4.obj"

ArmorRightLegSprite5:
        .incbin "assets/gfx/opening/armor_right_leg_5.obj"

ArmorRightLegSprite6:
        .incbin "assets/gfx/opening/armor_right_leg_6.obj"

ArmorRightLegSprite7:
        .incbin "assets/gfx/opening/armor_right_leg_7.obj"

ArmorRightLegSprite8:
        .incbin "assets/gfx/opening/armor_right_leg_8.obj"

; ------------------------------------------------------------------------------

; [ load magitek march graphics ]

InitOpeningGfx:
@61ff:  jsr     LoadOpeningGfx

; load map graphics 34
        longa_clc
        lda     f:MapGfxPtrs+MAP_GFX::NARSHE_EXT_4*3
        adc     #near MapGfx
        sta     $e7
        shorta
        lda     f:MapGfxPtrs+MAP_GFX::NARSHE_EXT_4*3+2
        adc     #^MapGfx
        sta     $e9
        ldy     #$9800
        sty     $eb
        lda     #$7f
        sta     $ed
        ldy     #$0800
        sty     $ef
        jsr     CopyData

; load map graphics 31 (skip the first $0800 bytes)
        longa_clc
        lda     f:MapGfxPtrs+MAP_GFX::NARSHE_EXT_2*3
        adc     #near MapGfx + $0800
        sta     $e7
        shorta
        lda     f:MapGfxPtrs+MAP_GFX::NARSHE_EXT_2*3+2
        adc     #^(MapGfx + $0800)
        sta     $e9
        ldy     #$a000
        sty     $eb
        lda     #$7f
        sta     $ed
        ldy     #$0800
        sty     $ef
        jsr     CopyData

; load map graphics 32
        longa_clc
        lda     f:MapGfxPtrs+MAP_GFX::NARSHE_EXT_3*3
        adc     #near MapGfx
        sta     $e7
        shorta
        lda     f:MapGfxPtrs+MAP_GFX::NARSHE_EXT_3*3+2
        adc     #^MapGfx
        sta     $e9
        ldy     #$a800
        sty     $eb
        lda     #$7f
        sta     $ed
        ldy     #$0800
        sty     $ef
        jsr     CopyData

; copy upper portion of tilemap
        stz     $e4                     ;
        stz     $e5
        lda     #$80                    ; 128 tiles
        sta     $ed
        ldx     #$9800                  ; copy to upper 128x64 tilemap
        lda     #$7f
        jsr     DrawOpeningBGTiles
        jsr     InterlaceOpeningTiles
        ldy     #$b800
        sty     $e7
        lda     #$7f
        sta     $e9
        stz     $ed
        stz     $ee
        ldy     #$4000
        sty     $eb
        ldy     #$0000
        jsr     TfrVRAM

; copy lower portion of tilemap
        ldx     #$0080
        stx     $e4
        lda     #$80
        sta     $ed
        ldx     #$a800                  ; copy to lower 128x64 tilemap
        lda     #$7f
        jsr     DrawOpeningBGTiles
        jsr     InterlaceOpeningTiles
        ldy     #$b800
        sty     $e7
        lda     #$7f
        sta     $e9
        stz     $ed
        stz     $ee
        ldy     #$4000
        sty     $eb
        ldy     #$2000
        jsr     TfrVRAM
        rts

; ------------------------------------------------------------------------------

; [ copy data ]

; ++$e7: source
; ++$eb: destination
;  +$ef: size

CopyData:
@62cc:  longa
        ldy     $00
@62d0:  lda     [$e7],y
        sta     [$eb],y
        iny2
        cpy     $ef
        bne     @62d0
        shorta
        rts

; ------------------------------------------------------------------------------

; [ interlace mode 7 bg tiles for opening credits ]

InterlaceOpeningTiles:
@62dd:  clr_ax
@62df:  longa
        lda     OpeningSectorData,x
        tay
        inx2
        lda     OpeningSectorData,x
        sta     $e7
        inx2
        shorta
        phx
        jsr     InterlaceOpeningTileSector
        plx
        cpx     #$0020
        bne     @62df
        rts

; ------------------------------------------------------------------------------

; tilemap sector locations for opening mode 7 bg
OpeningSectorData:
@62fb:  .word   $0000,$0000
        .word   $0400,$0040
        .word   $0000,$0080
        .word   $0400,$00c0
        .word   $0800,$2000
        .word   $0c00,$2040
        .word   $0800,$2080
        .word   $0c00,$20c0

; ------------------------------------------------------------------------------

; [ interlace one sector of the tilemap ]

InterlaceOpeningTileSector:
@631b:  phb
        lda     #$7f
        pha
        plb
        lda     #$20
        sta     $e0
@6324:  lda     #$20
        sta     $e1
        ldx     $e7
@632a:  lda     near OpeningTiles,y
        sta     $b800,x
        iny
        inx2
        dec     $e1
        bne     @632a
        longa_clc
        lda     $e7
        adc     #$0100
        sta     $e7
        shorta
        dec     $e0
        bne     @6324
        plb
        rts

; ------------------------------------------------------------------------------

; [ draw mode 7 bg tilemap for opening credits ]

DrawOpeningBGTiles:
@6348:  sta     $e9
        stx     $e7
        phb
        lda     #$7f
        pha
        plb
        clr_ax
@6353:  lda     #$08
        sta     $e6
@6357:  longa
        ldy     #$0010
        lda     [$e7]
        sta     $f1
        lda     [$e7],y
        sta     $ef
        clr_a
        shorta
        ldy     #$0008
@636a:  clr_a
        asl     $f0
        rol
        asl     $ef
        rol
        asl     $f2
        rol
        asl     $f1
        rol
        and     #$0f
        beq     @638d
        sta     $e0
        phx
        ldx     $e4
        lda     f:OpeningTilePal,x      ; bg tile palette assignment
        plx
        asl4
        and     #$30
        ora     $e0
@638d:  sta     $b801,x
        inx2
        dey
        bne     @636a
        ldy     $e7
        iny2
        sty     $e7
        dec     $e6
        bne     @6357
        longa
        inc     $e4
        lda     $e7
        clc
        adc     #$0010
        sta     $e7
        clr_a
        shorta
        dec     $ed
        bne     @6353
        plb
        rts

; ------------------------------------------------------------------------------

; pointers to snowflake sprite animation data
OpeningSnowAnim0:
        anim_frame_stop OpeningSnowSprite0

OpeningSnowAnim1:
        anim_frame_stop OpeningSnowSprite1

OpeningSnowAnim2:
        anim_frame_stop OpeningSnowSprite2

OpeningSnowAnim3:
        anim_frame_stop OpeningSnowSprite3

OpeningSnowAnim4:
        anim_frame_stop OpeningSnowSprite4

OpeningSnowAnim5:
        anim_frame_stop OpeningSnowSprite5

OpeningSnowAnim6:
        anim_frame_stop OpeningSnowSprite6

; snowflake sprite animation data
OpeningSnowSprite0:
        .incbin "assets/gfx/opening/snow_0.obj"

OpeningSnowSprite1:
        .incbin "assets/gfx/opening/snow_1.obj"

OpeningSnowSprite2:
        .incbin "assets/gfx/opening/snow_2.obj"

OpeningSnowSprite3:
        .incbin "assets/gfx/opening/snow_3.obj"

OpeningSnowSprite4:
        .incbin "assets/gfx/opening/snow_4.obj"

OpeningSnowSprite5:
        .incbin "assets/gfx/opening/snow_5.obj"

OpeningSnowSprite6:
        .incbin "assets/gfx/opening/snow_6.obj"

; ------------------------------------------------------------------------------

; magitek march font palette
OpeningFontPal:
        .incbin "assets/gfx/opening/font.pal"

; magitek march background palettes (snow)
OpeningBGPal1:
        .incbin "assets/gfx/opening/bg_1.pal"

OpeningBGPal2:
        .incbin "assets/gfx/opening/bg_2.pal"

OpeningBGPal3:
        .incbin "assets/gfx/opening/bg_3.pal"

; magitek march sprite palette (magitek armor)
OpeningArmorPal:
        .incbin "assets/gfx/opening/armor.pal"

; magitek march sprite palette (snow)
OpeningSnowSpritePal:
        .incbin "assets/gfx/opening/snow.pal"

; narshe palette (lights off)
TitleTownPal2:
        .incbin "assets/gfx/opening/town_2.pal"

; palette rows for each bg tile
OpeningTilePal:
        .incbin "assets/gfx/opening/pal_rows.bin"

; ------------------------------------------------------------------------------

        .charmap ' ',$01

        .charmap 'A',$02
        .charmap 'B',$03
        .charmap 'C',$04
        .charmap 'D',$05
        .charmap 'E',$06
        .charmap 'F',$07
        .charmap 'G',$08
        .charmap 'H',$09
        .charmap 'I',$0a
        .charmap 'J',$0b
        .charmap 'K',$0c
        .charmap 'L',$0d
        .charmap 'M',$0e
        .charmap 'N',$0f
        .charmap 'O',$10
        .charmap 'P',$11
        .charmap 'Q',$12
        .charmap 'R',$13
        .charmap 'S',$14
        .charmap 'T',$15
        .charmap 'U',$16
        .charmap 'V',$17
        .charmap 'W',$18
        .charmap 'X',$19
        .charmap 'Y',$1a
        .charmap 'Z',$1b

        .charmap 'a',$1d
        .charmap 'b',$1e
        .charmap 'c',$1f
        .charmap 'd',$20
        .charmap 'e',$21
        .charmap 'f',$22
        .charmap 'g',$23
        .charmap 'h',$24
        .charmap 'i',$25
        .charmap 'j',$26
        .charmap 'k',$27
        .charmap 'l',$28
        .charmap 'm',$29
        .charmap 'n',$2a
        .charmap 'o',$2b
        .charmap 'p',$2c
        .charmap 'q',$2d
        .charmap 'r',$2e
        .charmap 's',$2f
        .charmap 't',$30
        .charmap 'u',$31
        .charmap 'v',$32
        .charmap 'w',$33
        .charmap 'x',$34
        .charmap 'y',$35
        .charmap 'z',$36

; opening credits text format
; ---------------------------
;     +$00: destination address
;      $02: bg tile flags
;             large text uses palette 0 (brighter)
;             small text uses palette 1 (darker)
;      $03: indentation index
;  $04-...: null-terminated text

; opening credits text
CreditsText_00:
@6598:  .word   $4458
        .byte   $24,$00
        .byte   "producer",$00

CreditsText_01:
@65a5:  .word   $44ce
        .byte   $20,$00
        .byte   "HIRONOBU SAKAGUCHI",$00

CreditsText_02:
@65bc:  .word   $4458
        .byte   $24,$01
        .byte   "director",$00

CreditsText_03:
@65c9:  .word   $44d0
        .byte   $20,$01
        .byte   "YOSHINORI KITASE",$fe
        .byte   " HIROYUKI ITOU",$00

CreditsText_04:
@65ed:  .word   $4450
        .byte   $24,$02
        .byte   "main programmer",$00

CreditsText_05:
@6601:  .word   $44d2
        .byte   $20,$02
        .byte   "  KEN NARITA",$fe
        .byte   "KIYOSHI YOSHII",$00

CreditsText_06:
@6621:  .word   $4450
        .byte   $24,$03
        .byte   "graphic director",$00

CreditsText_07:
@6636:  .word   $44ce
        .byte   $20,$03
        .byte   "TETSUYA TAKAHASHI",$fe
        .byte   "  KAZUKO SHIBUYA",$00

CreditsText_08:
@665d:  .word   $44d2
        .byte   $20,$00
        .byte   " HIDEO MINABA",$fe
        .byte   "TETSUYA NOMURA",$00

CreditsText_09:
@667e:  .word   $445a
        .byte   $24,$00
        .byte   "music",$00

CreditsText_0a:
@6688:  .word   $44d2
        .byte   $20,$00
        .byte   "NOBUO UEMATSU",$00

CreditsText_0b:
@669a:  .word   $4452
        .byte   $24,$03
        .byte   "image designer",$00

CreditsText_0c:
@66ad:  .word   $44d0
        .byte   $20,$03
        .byte   "YOSHITAKA AMANO",$00

CreditsText_0d:
@66c1:  .word   $4452
        .byte   $24,$04
        .byte   "battle planner",$00

CreditsText_0e:
@66d4:  .word   $44d0
        .byte   $20,$04
        .byte   "YASUYUKI HASEBE",$fe
        .byte   " AKIYOSHI OOTA",$00

CreditsText_0f:
@66f7:  .word   $4452
        .byte   $24,$05
        .byte   "field planner",$00

CreditsText_10:
@6709:  .word   $44ce
        .byte   $20,$05
        .byte   "YOSHIHIKO MAEKAWA",$fe
        .byte   "    KEITA ETOH",$00

CreditsText_11:
@672e:  .word   $44ce
        .byte   $20,$02
        .byte   "   SATORU TSUJI",$fe
        .byte   " HIDETOSHI KEZUKA",$00

CreditsText_12:
@6754:  .word   $4452
        .byte   $24,$06
        .byte   "event planner",$00

CreditsText_13:
@6766:  .word   $44ce
        .byte   $20,$06
        .byte   "  TSUKASA FUJITA",$fe
        .byte   "KEISUKE MATSUHARA",$00

CreditsText_14:
@678d:  .word   $444e
        .byte   $24,$06
        .byte   "effect programmer",$00

CreditsText_15:
@67a3:  .word   $44d2
        .byte   $20,$06
        .byte   "HIROSHI HARATA",$fe
        .byte   "SATOSHI OGATA",$00

CreditsText_16:
@67c4:  .word   $444e
        .byte   $24,$05
        .byte   "battle programmer",$00

CreditsText_17:
@67da:  .word   $44ce
        .byte   $20,$05
        .byte   "AKIHIRO YAMAGUCHI",$00

CreditsText_18:
@67f0:  .word   $4450
        .byte   $24,$03
        .byte   "sound programmer",$00

CreditsText_19:
@6805:  .word   $44d4
        .byte   $20,$03
        .byte   "MINORU AKAO",$00

CreditsText_1a:
@6815:  .word   $4448
        .byte   $24,$02
        .byte   "effect graphic designer",$00

CreditsText_1b:
@6831:  .word   $44d0
        .byte   $20,$02
        .byte   "HIROKATSU SASAKI",$00

CreditsText_1c:
@6846:  .word   $444a
        .byte   $24,$04
        .byte   "field graphic designer",$00

CreditsText_1d:
@6861:  .word   $44d0
        .byte   $20,$03
        .byte   "TAKAHARU MATSUO",$fe
        .byte   "  YUSUKE NAORA",$fe
        .byte   " NOBUYUKI IKEDA",$00

CreditsText_1e:
@6894:  .word   $44ce
        .byte   $20,$07
        .byte   "  TOMOE INAZAWA",$fe
        .byte   "   KAORI TANAKA",$fe
        .byte   "TAKAMICHI SHIBUYA",$00

CreditsText_1f:
@68ca:  .word   $44cc
        .byte   $20,$01
        .byte   "SHINICHIROU HAMASAKA",$fe
        .byte   "  AKIYOSHI MASUDA",$00

CreditsText_20:
@68f5:  .word   $4448
        .byte   $24,$00
        .byte   "monster graphic designer",$00

CreditsText_21:
@6912:  .word   $44d2
        .byte   $20,$00
        .byte   "HITOSHI SASAKI",$00

CreditsText_22:
@6925:  .word   $4446
        .byte   $24,$05
        .byte   "object graphic designer",$00

CreditsText_23:
@6941:  .word   $44ce
        .byte   $20,$05
        .byte   "KAZUHIRO OHKAWA",$00

CreditsText_24:
@6955:  .word   $4452
        .byte   $24,$03
        .byte   "sound engineer",$00

CreditsText_25:
@6968:  .word   $44d2
        .byte   $20,$03
        .byte   "EIJI NAKAMURA",$00

CreditsText_26:
@697a:  .word   $4452
        .byte   $24,$03
        .byte   "remake planner",$00

CreditsText_27:
@698d:  .word   $44d6
        .byte   $20,$03
        .byte   "WEIMIN LI",$fe
        .byte   " AIKO ITO",$00

.if LANG_EN

CreditsText_28:
@69a5:  .word   $4458
        .byte   $24,$03
        .byte   "translator",$00

CreditsText_29:
@69b4:  .word   $44d6
        .byte   $20,$03
        .byte   "TED WOOLSEY",$00

.endif

; ------------------------------------------------------------------------------
