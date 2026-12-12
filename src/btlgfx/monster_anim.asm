; ------------------------------------------------------------------------------

.enum MONSTER_EXIT_SCRIPT
        COUNT = MONSTER_ENTRY_EXIT_ANIM::COUNT
.endenum

.enum MONSTER_ENTRY_SCRIPT
        COUNT = MONSTER_ENTRY_EXIT_ANIM::COUNT
.endenum

.enum MONSTER_ANIM_SCRIPT
        COUNT = MONSTER_ANIM::COUNT
.endenum

.enum MONSTER_ANIM_CMD
        RESET_ANIM
        EXEC_ANIM
        SINGLE_ANIM
        EXIT_ANIM
        ENTRY_ANIM
        CHAR_ANIM

        COUNT ;= 6

        TERMINATE_CHAR = $fe
        TERMINATE_MONSTER = $ff
.endenum

.mac monster_anim_script script_id
        array_label MONSTER_ANIM_SCRIPT, MONSTER_ANIM::script_id
.endmac

.mac monster_entry_script script_id
        array_label MONSTER_ENTRY_SCRIPT, MONSTER_ENTRY_EXIT_ANIM::script_id
.endmac

.mac monster_exit_script script_id
        array_label MONSTER_EXIT_SCRIPT, MONSTER_ENTRY_EXIT_ANIM::script_id
.endmac

.mac reset_anim
        .byte MONSTER_ANIM_CMD::RESET_ANIM
.endmac

.mac exec_anim
        .byte MONSTER_ANIM_CMD::EXEC_ANIM
.endmac

.mac single_anim anim_id
        .byte MONSTER_ANIM_CMD::SINGLE_ANIM
        .word attack_anim_prop_offset anim_id
.endmac

.mac exit_anim anim_id
        .byte MONSTER_ANIM_CMD::EXIT_ANIM
        .word attack_anim_prop_offset anim_id
.endmac

.mac entry_anim anim_id
        .byte MONSTER_ANIM_CMD::ENTRY_ANIM
        .word attack_anim_prop_offset anim_id
.endmac

.mac char_anim anim_id
        .byte MONSTER_ANIM_CMD::CHAR_ANIM
        .word attack_anim_prop_offset anim_id
.endmac

.mac end_script_char
        .byte MONSTER_ANIM_CMD::TERMINATE_CHAR
.endmac

.mac end_script
        .byte MONSTER_ANIM_CMD::TERMINATE_MONSTER
.endmac

; ------------------------------------------------------------------------------

; pointers to monster exit animation scripts
MonsterExitScriptPtrs:
@e4eb:  ptr_tbl MONSTER_EXIT_SCRIPT

; pointers to monster entry animation scripts
MonsterEntryScriptPtrs:
@e50f:  ptr_tbl MONSTER_ENTRY_SCRIPT

; ------------------------------------------------------------------------------

; monster entry/exit animation scripts
        monster_entry_script CHADARNOOK
        reset_anim
        entry_anim CHARDARNOOK_ENTRY
        exec_anim
        end_script

        monster_exit_script CHADARNOOK
        reset_anim
        exit_anim CHARDARNOOK_EXIT
        exec_anim
        end_script

        monster_exit_script INSTANT
        monster_exit_script FLASH
        monster_exit_script KEFKA_ENTRY
        monster_exit_script SCROLL_BG
        monster_exit_script KEFKA_DEATH
        monster_entry_script INSTANT
        monster_entry_script BOSS_DEATH
        monster_entry_script FLASH
        monster_entry_script SCROLL_BG
        monster_entry_script KEFKA_DEATH
        end_script

        monster_entry_script SMOKE
        reset_anim
        entry_anim SMOKE_ENTRY
        exec_anim
        end_script

        monster_exit_script SMOKE
        reset_anim
        exit_anim SMOKE_EXIT
        exec_anim
        end_script

        monster_entry_script TOP
        reset_anim
        entry_anim TOP_ENTRY
        exec_anim
        end_script

        monster_exit_script TOP
        reset_anim
        exit_anim TOP_EXIT
        exec_anim
        end_script

        monster_entry_script SIDE
        reset_anim
        entry_anim SIDE_ENTRY
        exec_anim
        end_script

        monster_exit_script SIDE
        reset_anim
        exit_anim SIDE_EXIT
        exec_anim
        end_script

        monster_entry_script WATER
        reset_anim
        entry_anim WATER_ENTRY
        exec_anim
        end_script

        monster_exit_script WATER
        reset_anim
        exit_anim WATER_EXIT
        exec_anim
        end_script

        monster_entry_script FLOAT
        reset_anim
        entry_anim FLOAT_ENTRY
        exec_anim
        end_script

        monster_exit_script FLOAT
        reset_anim
        exit_anim FLOAT_EXIT
        exec_anim
        end_script

        monster_entry_script SAND
        reset_anim
        entry_anim SAND_ENTRY
        exec_anim
        end_script

        monster_exit_script SAND
        reset_anim
        exit_anim SAND_EXIT
        exec_anim
        end_script

        monster_entry_script FADE_DOWN
        reset_anim
        entry_anim FADE_DOWN_ENTRY
        exec_anim
        end_script

        monster_exit_script FADE_DOWN
        reset_anim
        exit_anim FADE_DOWN_EXIT
        exec_anim
        end_script

        monster_entry_script FADE_UP
        reset_anim
        entry_anim FADE_UP_ENTRY
        exec_anim
        end_script

        monster_exit_script FADE_UP
        reset_anim
        exit_anim FADE_UP_EXIT
        exec_anim
        end_script

        monster_entry_script MATERIALIZE
        reset_anim
        entry_anim MATERIALIZE_ENTRY
        exec_anim
        end_script

        monster_exit_script MATERIALIZE
        reset_anim
        exit_anim MATERIALIZE_EXIT
        exec_anim
        end_script

        monster_entry_script HORZ_FADE
        reset_anim
        entry_anim HORZ_FADE_ENTRY
        exec_anim
        end_script

        monster_exit_script HORZ_FADE
        reset_anim
        exit_anim HORZ_FADE_EXIT
        exec_anim
        end_script

        monster_exit_script BOSS_DEATH
        reset_anim
        exit_anim BOSS_DEATH
        exec_anim
        end_script

; unused, not clear what this was intended to be
        reset_anim
        .byte   $e0
        end_script

        monster_entry_script SIDE_INSTANT
        reset_anim
        entry_anim SIDE_ENTRY_INSTANT
        exec_anim
        end_script

        monster_exit_script SIDE_INSTANT
        reset_anim
        exit_anim SIDE_EXIT_INSTANT
        exec_anim
        end_script

        monster_entry_script KEFKA_ENTRY
        reset_anim
        entry_anim KEFKA_ENTRY
        exec_anim
        end_script

; ------------------------------------------------------------------------------


; pointers to misc. monster animation data
MonsterAnimScriptPtrs:
@e5d3:  ptr_tbl MONSTER_ANIM_SCRIPT

; ------------------------------------------------------------------------------

; misc. monster animation scripts (ai command $fa, command $2b)
MonsterAnimScript:

; final kefka death animation
        monster_anim_script KEFKA_DEATH
        reset_anim
        entry_anim KEFKA_DEATH
        exec_anim
        end_script

; short atma glow
        monster_anim_script GLOW_SHORT
        reset_anim
        entry_anim MONSTER_GLOW_SHORT
        exec_anim
        end_script

; long atma glow
        monster_anim_script GLOW_LONG
        reset_anim
        entry_anim MONSTER_GLOW_LONG
        exec_anim
        end_script

; final kefka disembodied head
        monster_anim_script KEFKA_HEAD
        reset_anim
        entry_anim KEFKA_HEAD
        exec_anim
        end_script

; all characters run from left to right side of screen (unused)
        monster_anim_script CHARS_RUN_RIGHT
        reset_anim
        char_anim CHARS_RUN_RIGHT
        exec_anim
        end_script_char

; all characters run from right to left side of screen (SrBehemoth)
        monster_anim_script CHARS_RUN_LEFT
        reset_anim
        char_anim CHARS_RUN_LEFT
        exec_anim
        end_script_char

; play sound effect (Telstar/Chaser/Dadaluma)
; handled manually (see below)
        monster_anim_script SFX

; flash monster red (Ultros/Umaro)
        monster_anim_script FLASH_RED
        reset_anim
        entry_anim FLASH_RED
        exec_anim
        end_script

; move monster back 8 pixels (slowly, Ultros)
        monster_anim_script MOVE_BACK_SLOW
        reset_anim
        entry_anim MOVE_BACK_SLOW
        exec_anim
        end_script

; move monster forward 8 pixels (slowly, Ultros)
        monster_anim_script MOVE_FORWARD_SLOW
        reset_anim
        entry_anim MOVE_FORWARD_SLOW
        exec_anim
        end_script

; move monster back 8 pixels (instantly, Pugs)
        monster_anim_script MOVE_BACK_8
        reset_anim
        entry_anim MOVE_BACK_8
        exec_anim
        end_script

; move monster forward 8 pixels (instantly, Pugs/Master Pug)
        monster_anim_script MOVE_FORWARD_8
        reset_anim
        entry_anim MOVE_FORWARD_8
        exec_anim
        end_script

; move monster back 64 pixels (instantly, Ultros/Pugs/Master Pug)
        monster_anim_script MOVE_BACK_64
        reset_anim
        entry_anim MOVE_BACK_64
        exec_anim
        end_script

; move monster forward 64 pixels (instantly, unused)
        monster_anim_script MOVE_FORWARD_64
        reset_anim
        entry_anim MOVE_FORWARD_64
        exec_anim
        end_script

; ------------------------------------------------------------------------------

; [ execute misc. monster animation (ai command $fa, command $2b) ]

DoMonsterAnim:
@e63d:  ldy     #2
        lda     (z76),y
        sta     near w7ee9fc       ; target monster
        dey
        lda     (z76),y     ; ai command $fa subcommand
        cmp     #MONSTER_ANIM::SFX
        bne     @e659       ; branch if not $09 (play sound effect)

; play sound effect
        iny
        lda     (z76),y     ; pan
        sta     $10
        iny
        lda     (z76),y     ; sfx id
        jsl     PlayAnimSfx_far
        rtl

; monster animation
@e659:  longa
        asl
        tax
        lda     f:MonsterAnimScriptPtrs,x
        sta     z8f
        shorta0
        bra     _e6b1

; ------------------------------------------------------------------------------

; [ execute monster entry/exit animation ]

DoMonsterEntryExit:
@e668:  jsr     WaitLine160_near
        ldy     #1
        lda     (z76),y     ; entry/exit type
        cmp     #MONSTER_ENTRY_EXIT_ANIM::FLASH
        bne     @e67a       ; branch if not $0d (flash in/out)
        jsr     _c2e806
        jmp     _c2e88e
@e67a:  cmp     #MONSTER_ENTRY_EXIT_ANIM::KEFKA_DEATH
        bne     @e691       ; branch if not $11 (final kefka death)

; final kefka death
        jsr     _c2e806
        jsl     KefkaDeathAnim_far
        lda     #$ff
        sta     near w7e6191                 ; show all monsters
        lda     near w7e2f2f
        sta     near w7e201e
        rtl

; all other monster entry/exit animations
@e691:  pha
        jsr     _c2e806
        pla
        longa
        asl
        tax
        lda     near w7ee9fb
        and     #$00ff
        beq     @e6a8       ; branch if no monsters are exiting
        lda     f:MonsterExitScriptPtrs,x
        bra     @e6ac
@e6a8:  lda     f:MonsterEntryScriptPtrs,x
@e6ac:  sta     z8f
        shorta0

mon_mode_chg_main:
_e6b1:  lda     #^*
        sta     z8f_B
@e6b5:  lda     [z8f]
        cmp     #MONSTER_ANIM_CMD::TERMINATE_MONSTER
        beq     @e6cb                   ; branch if end of data
        cmp     #MONSTER_ANIM_CMD::TERMINATE_CHAR
        beq     @e6d0
        asl
        tax
        jsr     (near MonsterAnimCmdTbl,x)
        ldy     z8f
        iny
        sty     z8f
        bra     @e6b5
@e6cb:  lda     #$ff
        sta     near w7e6191            ; show all monsters
@e6d0:  lda     near w7e2f2f
        sta     near w7e201e            ; show relevant characters
        rtl

; ------------------------------------------------------------------------------

; monster animation script command jump table
MonsterAnimCmdTbl:
        ptr_tbl MONSTER_ANIM_CMD

; ------------------------------------------------------------------------------

; [ get index of first target ]

; A: target bitmask

TargetMaskToIndex:
@e6e3:  ldx     zZero
@e6e5:  lsr
        bcs     @e6f0
        inx
        cpx     #8
        bne     @e6e5
        clr_a
        rts
@e6f0:  txa
        and     #$07
        rts

; ------------------------------------------------------------------------------

; [ monster animation script command $03: animation for exiting monsters ]

; +b1: pointer to attack animation properties (+$d07fb2)

        array_label MONSTER_ANIM_CMD, 3
@e6f4:  jsl     _c2fe21
        ldy     #1
        longa
        lda     [z8f],y
        sta     $1e
        inc     z8f
        inc     z8f
        shorta0
        lda     near w7ee9fb
        jsr     TargetMaskToIndex
        clc
        adc     #$04
        sta     near w7e2c6e + 1
        lda     near w7ee9fb
        sta     near w7e2c6e + 3
        sta     near w7e2c6e + 5
        sta     near wAnimMonsterTargets
        stz     near wAnimCharTargets
        stz     near w7e2c6e + 2
        stz     near w7e2c6e + 4
        lda     #$c0
        sta     near w7e2c6e
        jsl     InitEventAnimThreads_far
        rts

; ------------------------------------------------------------------------------

; [ monster animation script command $04: animation for entering monsters ]

; +b1: pointer to attack animation properties (+$d07fb2)

        array_label MONSTER_ANIM_CMD, 4
@e733:  jsl     _c2fe21
        ldy     #1
        longa
        lda     [z8f],y
        sta     $1e
        inc     z8f
        inc     z8f
        shorta0
        lda     near w7ee9fc
        jsr     TargetMaskToIndex
        clc
        adc     #$04
        sta     near w7e2c6e + 1
        lda     near w7ee9fc
        sta     near w7e2c6e + 3
        sta     near w7e2c6e + 5
        sta     near wAnimMonsterTargets
        stz     near wAnimCharTargets
        stz     near w7e2c6e + 2
        stz     near w7e2c6e + 4
        lda     #$c0
        sta     near w7e2c6e
        jsl     InitEventAnimThreads_far
        rts

; ------------------------------------------------------------------------------

; [ monster animation script command $05: animation for all characters ]

; +b1: pointer to attack animation properties (+$d07fb2)

        array_label MONSTER_ANIM_CMD, 5
@e772:  jsl     _c2fe21
        ldy     #1
        longa
        lda     [z8f],y
        sta     $1e
        inc     z8f
        inc     z8f
        shorta0
        stz     near w7e2c6e + 1
        lda     #$0f                    ; target all characters
        sta     near w7e2c6e + 2
        sta     near w7e2c6e + 4
        sta     near wAnimCharTargets
        stz     near wAnimMonsterTargets
        stz     near w7e2c6e + 3
        stz     near w7e2c6e + 5
        lda     #$00
        sta     near w7e2c6e
        jsl     InitEventAnimThreads_far
        rts

; ------------------------------------------------------------------------------

; [ monster animation script command $02: execute animation script ]

; unused, this command executes a single animation thread, unlike
; commands 3, 4, and 5 which execute a full multi-thread animation

; +b1: pointer to animation script (this bank)

        array_label MONSTER_ANIM_CMD, 2
@e7a7:  lda     near w7ee9fb
        sta     near w7e2c6e + 3
        sta     near w7e2c6e + 5
        sta     near wAnimMonsterTargets
        stz     near wAnimCharTargets
        stz     near w7e2c6e + 2
        stz     near w7e2c6e + 4
        jsr     TargetMaskToIndex
        pha
        clc
        adc     #$04
        sta     $10
        ora     #$80
        sta     near w7e2c6e + 1
        sta     near w7e613f
        lda     #$c0
        sta     near w7e2c6e
        pla
        longa
        asl7
        tax
        lda     #make_word 1, 1         ; 1x1 frame size
        sta     $22
        inc     z8f
        lda     [z8f]
        sta     $24
        inc     z8f
        shorta0
        lda     $10
        ora     #$80
        sta     $10
        lda     #^MonsterAnimScript
        sta     $26
        jsl     CreateStandaloneThread_far
        rts

; ------------------------------------------------------------------------------

; [ monster animation script command $00: clear animations ]

        array_label MONSTER_ANIM_CMD, 0
@e7fc:  jsl     InitEventAnim_far
        rts

; ------------------------------------------------------------------------------

; [ monster animation script command $01: execute animations ]

        array_label MONSTER_ANIM_CMD, 1
@e801:  jsl     ExecEventAnim_far
        rts

; ------------------------------------------------------------------------------

; [ init monster entry/exit animation ]

_c2e806:
get_mode_bit:
@e806:  lda     near w7e201e                   ; monsters shown
        sta     near w7ee9fa
        ldy     #2
        lda     (z76),y
        sta     near w7ee9fb                 ; monsters to hide/exit
        not_a
        sta     $10                     ; monsters not exiting
        iny
        lda     (z76),y
        sta     near w7ee9fc                 ; monsters to show/enter
        lda     near w7e201e
        and     $10
        ora     near w7ee9fc
        sta     near w7ee9fd
        lda     near w7ee9fb
        bne     @e84b                   ; return if no monsters are exiting
        lda     near w7ee9fa
        not_a
        sta     $10
        lda     near w7ee9fc                 ; monsters being shown
        and     $10                     ; remove monsters that are already shown
        sta     near w7ee9fc
        not_a
        sta     near w7e6191                 ; hide monsters that are newly entering
        lda     near w7ee9fd
        sta     near w7e201e
        sta     near w7e61ab
@e84b:  rts

; ------------------------------------------------------------------------------

; number of frames to wait to show monsters flashing out
MonsterFlashExitTbl:
@e84c:  .byte   12,11,10,9,8,7,6,7,4,3,2,2,2,2,2,2
        .byte   2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2

; number of frames to wait to show monsters flashing in
MonsterFlashEntryTbl:
@e86c:  .byte   2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2
        .byte   2,2,2,2,2,2,2,2,3,4,5,6,7,8,9,10
        .byte   11,12

; ------------------------------------------------------------------------------

; [ monster flash in/out animation ]

_c2e88e:
mode_chg_00:
@e88e:  stz     near w7eecb3
        lda     #$ff
        sta     near w7e6191                 ; show all monsters
@e896:  lda     near w7ee9fa                 ; monsters leaving
        sta     near w7e201e
        lda     near w7eecb3
        tax
        lda     f:MonsterFlashExitTbl,x
        jsl     WaitA_far
        lda     near w7ee9fc                 ; monsters entering
        sta     near w7e201e
        lda     near w7eecb3
        tax
        lda     f:MonsterFlashEntryTbl,x
        jsl     WaitA_far
        inc     near w7eecb3
        lda     near w7eecb3
        cmp     #$20
        bne     @e896
        lda     #$ff
        sta     near w7e6191                 ; show all monsters
        lda     near w7e2f2f
        sta     near w7e201e
        rtl

; ------------------------------------------------------------------------------


.delmac monster_anim_script
.delmac monster_entry_script
.delmac monster_exit_script
.delmac reset_anim
.delmac exec_anim
.delmac single_anim
.delmac exit_anim
.delmac entry_anim
.delmac char_anim
.delmac end_script
