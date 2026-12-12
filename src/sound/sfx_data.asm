        .include "sfx.inc"

; ------------------------------------------------------------------------------

; c5/1ec9
SfxBRR:
        spc_block
        .incbin "assets/sound/sfx_brr/sfx_0.brr"
        .incbin "assets/sound/sfx_brr/sfx_1.brr"
        .incbin "assets/sound/sfx_brr/sfx_2.brr"
        .incbin "assets/sound/sfx_brr/sfx_3.brr"
        .incbin "assets/sound/sfx_brr/sfx_4.brr"
        .incbin "assets/sound/sfx_brr/sfx_5.brr"
        .incbin "assets/sound/sfx_brr/sfx_6.brr"
        .incbin "assets/sound/sfx_brr/sfx_7.brr"
        end_spc_block

; ------------------------------------------------------------------------------

; c5/2018
SfxLoopStart:
        spc_block
        .word $4800,$4800
        .word $4824,$4824
        .word $4848,$4848
        .word $486c,$4887
        .word $48ab,$48c6
        .word $48d8,$48d8
        .word $48ea,$48ea
        .word $48fc,$4917
        end_spc_block

; c5/203a
SfxADSR:
        spc_block
        adsr 15,7,7,0
        adsr 15,7,7,0
        adsr 15,7,7,0
        adsr 15,7,7,0
        adsr 15,7,7,0
        adsr 15,7,7,0
        adsr 15,7,7,0
        adsr 15,7,7,0
        end_spc_block

; c5/204c
SfxFreqMult:
        spc_block
        .byte $e1,$a0
        .byte $e1,$a0
        .byte $e1,$a0
        .byte $e1,$a0
        .byte $00,$00
        .byte $e1,$a0
        .byte $e1,$a0
        .byte $00,$00
        end_spc_block

; ------------------------------------------------------------------------------

; array for sound effect script pointers, 2 pointers per script
.enum SFX_SCRIPT
        BASE_PTR = SfxStart - $3000
        COUNT = 512
.endenum

; macro to include a sound effect script
.mac inc_sfx_script sfx_id, filename
        _sfx_script_id .set SFX::sfx_id
        .include .sprintf("assets/mml/sfx/%s.asm", filename)
.endmac

; macros used in sound effect scripts to define 1st and 2nd script pointers
.mac sfx_ch1
        array_label SFX_SCRIPT, _sfx_script_id * 2
.endmac

.mac sfx_ch2
        array_label SFX_SCRIPT, _sfx_script_id * 2 + 1
.endmac

SfxScripts:
        spc_block

; c5/205e
        fixed_block $1c00
        ptr_tbl SFX_SCRIPT

; c5/245e
SfxStart:
        inc_sfx_script PRE_LORE, "pre_lore"
        inc_sfx_script PRE_BLACK, "pre_black"
        inc_sfx_script PRE_WHITE_EFFECT, "pre_white_effect"
        inc_sfx_script PRE_GENJU_A, "pre_genju_a"
        inc_sfx_script ESCAPE, "escape"
        inc_sfx_script ULTIMA, "ultima"
        inc_sfx_script QUAKE, "quake"
        inc_sfx_script HASTE, "haste"
        inc_sfx_script PALIDOR, "palidor"
        inc_sfx_script SCAN, "scan"
        inc_sfx_script RASP_A, "rasp_a"
        inc_sfx_script RASP_B, "rasp_b"
        inc_sfx_script SHIVA, "shiva"
        inc_sfx_script MISS, "miss"
        inc_sfx_script RAMUH, "ramuh"
        inc_sfx_script SIREN, "siren"
        inc_sfx_script BUM_RUSH, "bum_rush"
        inc_sfx_script ALEXANDR_A, "alexandr_a"
        inc_sfx_script ALEXANDR_B, "alexandr_b"
        inc_sfx_script FLARE_B, "flare_b"
        inc_sfx_script PHOENIX, "phoenix"
        inc_sfx_script THUNDAGA, "thundaga"
        inc_sfx_script FIRE, "fire"
        inc_sfx_script BLIZZARD, "blizzard"
        inc_sfx_script DRAIN, "drain"
        inc_sfx_script FIRAGA, "firaga"
        inc_sfx_script METEOR, "meteor"
        inc_sfx_script TREASURE_POT, "treasure_pot"
        inc_sfx_script AIR_ANCHOR, "air_anchor"
        inc_sfx_script SMOKE_BOMB, "smoke_bomb"
        inc_sfx_script FENIX_DOWN, "fenix_down"
        inc_sfx_script DEMI, "demi"
        inc_sfx_script POISON, "poison"
        inc_sfx_script PUMMEL, "pummel"
        inc_sfx_script BIO, "bio"
        inc_sfx_script ESUNA, "esuna"
        inc_sfx_script DEZONE, "dezone"
        inc_sfx_script TERRATO, "terrato"
        inc_sfx_script IFRIT, "ifrit"
        inc_sfx_script STARLET, "starlet"
        inc_sfx_script EVENT_JUMP, "event_jump"
        inc_sfx_script CURE_B, "cure_b"
        inc_sfx_script CURE_A, "cure_a"
        inc_sfx_script TORNADO, "tornado"
        inc_sfx_script DOOR_OPEN, "door_open"
        inc_sfx_script MONSTER_DEATH, "monster_death"
        inc_sfx_script SWORD, "sword"
        inc_sfx_script ARISE, "arise"
        inc_sfx_script GRAND_TRAIN, "grand_train"
        inc_sfx_script FLARE_A, "flare_a"
        inc_sfx_script SOUL_OUT, "soul_out"
        inc_sfx_script PUNCH, "punch"
        inc_sfx_script SFX_34, "sfx_34"
        inc_sfx_script DISPEL, "dispel"
        inc_sfx_script BLIZZARA_A, "blizzara_a"
        inc_sfx_script BLIZZARA_B, "blizzara_b"
        inc_sfx_script SLOW, "slow"
        inc_sfx_script CONFUSE, "confuse"
        inc_sfx_script KIRIN, "kirin"
        inc_sfx_script CARBUNKL, "carbunkl"
        inc_sfx_script SHOAT, "shoat"
        inc_sfx_script THUNDARA, "thundara"
        inc_sfx_script HOLY, "holy"
        inc_sfx_script MELTDOWN, "meltdown"
        inc_sfx_script PRE_BUSHIDO, "pre_bushido"
        inc_sfx_script CALMNESS, "calmness"
        inc_sfx_script FIRA, "fira"
        inc_sfx_script THUNDER, "thunder"
        inc_sfx_script RUNIC, "runic"
        inc_sfx_script SHELL, "shell"
        inc_sfx_script PRE_GENJU_B, "pre_genju_b"
        inc_sfx_script QUICK_A, "quick_a"
        inc_sfx_script SAFE, "safe"
        inc_sfx_script WRENCH, "wrench"
        inc_sfx_script CHAINSAW, "chainsaw"
        inc_sfx_script RAISE_A, "raise_a"
        inc_sfx_script WARP, "warp"
        inc_sfx_script BLIZZAGA, "blizzaga"
        inc_sfx_script DOOM, "doom"
        inc_sfx_script LAGOMORPH, "lagomorph"
        inc_sfx_script SHOCK_B, "shock_b"
        inc_sfx_script XFER, "xfer"
        inc_sfx_script SHOCK_A, "shock_a"
        inc_sfx_script BREAK_A, "break_a"
        inc_sfx_script CLEAVE, "cleave"
        inc_sfx_script KITTY, "kitty"
        inc_sfx_script SHRAPNEL, "shrapnel"
        inc_sfx_script MANTRA, "mantra"
        inc_sfx_script SLEEP, "sleep"
        inc_sfx_script VANISH, "vanish"
        inc_sfx_script RUNIC_ABSORB, "runic_absorb"
        inc_sfx_script STEAL, "steal"
        inc_sfx_script REFLECT, "reflect"
        inc_sfx_script FENRIR, "fenrir"
        inc_sfx_script EL_NINO, "el_nino"
        inc_sfx_script CLEANSWEEP, "cleansweep"
        inc_sfx_script EVENT_HIT, "event_hit"
        inc_sfx_script SKETCH, "sketch"
        inc_sfx_script MAGITEK_BEAM, "magitek_beam"
        inc_sfx_script BIO_BLASTER, "bio_blaster"
        inc_sfx_script FIRE_DANCE, "fire_dance"
        inc_sfx_script RETORT, "retort"
        inc_sfx_script SUN_BATH, "sun_bath"
        inc_sfx_script BERSERK, "berserk"
        inc_sfx_script LIFESHAVER, "lifeshaver"
        inc_sfx_script PLASMA, "plasma"
        inc_sfx_script JUMP, "jump"
        inc_sfx_script PEARL_LORE, "pearl_lore"
        inc_sfx_script MAGITEK_BARRIER, "magitek_barrier"
        inc_sfx_script MAGICITE, "magicite"
        inc_sfx_script ACID_RAIN, "acid_rain"
        inc_sfx_script SLASH, "slash"
        inc_sfx_script SLIMER, "slimer"
        inc_sfx_script DELTA_HIT, "delta_hit"
        inc_sfx_script SURGE, "surge"
        inc_sfx_script SAND_STORM, "sand_storm"
        inc_sfx_script GONER, "goner"
        inc_sfx_script LAND_SLIDE, "land_slide"
        inc_sfx_script RAGE_DANCE, "rage_dance"
        inc_sfx_script HASTE_2, "haste_2"
        inc_sfx_script MAGITEK_STEP, "magitek_step"
        inc_sfx_script AQUA_RAKE, "aqua_rake"
        inc_sfx_script PHANTOM, "phantom"
        inc_sfx_script FLASH_RAIN, "flash_rain"
        inc_sfx_script AURA_BOLT, "aura_bolt"
        inc_sfx_script CURA, "cura"
        inc_sfx_script SNARE, "snare"
        inc_sfx_script ODIN, "odin"
        inc_sfx_script BAHAMUT, "bahamut"
        inc_sfx_script BISMARCK, "bismarck"
        inc_sfx_script DRILL, "drill"
        inc_sfx_script CHOCOBOP, "chocobop"
        inc_sfx_script QUASAR, "quasar"
        inc_sfx_script L4_FLARE, "l4_flare"
        inc_sfx_script CRUSADER, "crusader"
        inc_sfx_script RIPPLER, "rippler"
        inc_sfx_script DIFFUSER, "diffuser"
        inc_sfx_script BURNING_HOUSE, "burning_house"
        inc_sfx_script AUTOCROSSBOW, "autocrossbow"
        inc_sfx_script CLAW, "claw"
        inc_sfx_script ROD, "rod"
        inc_sfx_script MAGICITE_PICKUP, "magicite_pickup"
        inc_sfx_script CARDS, "cards"
        inc_sfx_script CONFUSER, "confuser"
        inc_sfx_script MAGITEK_MISSILE, "magitek_missile"
        inc_sfx_script NEEDLES, "needles"
        inc_sfx_script TRAIN_WHISTLE, "train_whistle"
        inc_sfx_script STONE_A, "stone_a"
        inc_sfx_script THROW, "throw"
        inc_sfx_script NET, "net"
        inc_sfx_script WALL_SWITCH, "wall_switch"
        inc_sfx_script DOG_BARK, "dog_bark"
        inc_sfx_script SFX_152, "sfx_152"
        inc_sfx_script SNOW_FOOTSTEP, "snow_footstep"
        inc_sfx_script SFX_154, "sfx_154"
        inc_sfx_script SHOCK_WAVE_A, "shock_wave_a"
        inc_sfx_script ATOMIC_RAY_A, "atomic_ray_a"
        inc_sfx_script STEP_MINE, "step_mine"
        inc_sfx_script REGEN, "regen"
        inc_sfx_script FLASH, "flash"
        inc_sfx_script SHIELD_BLOCK, "shield_block"
        inc_sfx_script IMP_SONG, "imp_song"
        inc_sfx_script GRAVITY_BOMB, "gravity_bomb"
        inc_sfx_script BLASTER, "blaster"
        inc_sfx_script SWORD_SLASH, "sword_slash"
        inc_sfx_script RUMBLE, "rumble"
        inc_sfx_script TREASURE_CHEST, "treasure_chest"
        inc_sfx_script SFX_167, "sfx_167"
        inc_sfx_script SPEAR, "spear"
        inc_sfx_script UMARO_TACKLE, "umaro_tackle"
        inc_sfx_script WHITE_WIND, "white_wind"
        inc_sfx_script FLARE_C, "flare_c"
        inc_sfx_script QUADRA_SLAM, "quadra_slam"
        inc_sfx_script SFX_173, "sfx_173"
        inc_sfx_script OVERCAST, "overcast"
        inc_sfx_script TENTACLE, "tentacle"
        inc_sfx_script FORCE_FIELD, "force_field"
        inc_sfx_script SNOWSTORM, "snowstorm"
        inc_sfx_script MIND_BLAST, "mind_blast"
        inc_sfx_script TRITOCH_EVENT, "tritoch_event"
        inc_sfx_script S_CROSS, "s_cross"
        inc_sfx_script JUMP_LAND, "jump_land"
        inc_sfx_script WILL_O_THE_WISP, "will_o_the_wisp"
        inc_sfx_script FLARE_STAR, "flare_star"
        inc_sfx_script WHISTLE, "whistle"
        inc_sfx_script ESPER_TERRA_SCREAM, "esper_terra_scream"
        inc_sfx_script FALLING, "falling"
        inc_sfx_script FLOOR_SWITCH, "floor_switch"
        inc_sfx_script REVENGE, "revenge"
        inc_sfx_script MADUIN, "maduin"
        inc_sfx_script ODIN_DEATH, "odin_death"
        inc_sfx_script CASH_REGISTER, "cash_register"
        inc_sfx_script BIRD_CHIRP, "bird_chirp"
        inc_sfx_script BATTLE_SFX, "battle_sfx"
        inc_sfx_script PARRY, "parry"
        inc_sfx_script ESPER_TERRA_ZOZO, "esper_terra_zozo"
        inc_sfx_script SFX_196, "sfx_196"
        inc_sfx_script MENU_CURE, "menu_cure"
        inc_sfx_script PRE_BLITZ, "pre_blitz"
        inc_sfx_script SFX_199, "sfx_199"
        inc_sfx_script SFX_200, "sfx_200"
        inc_sfx_script REVERSE_POLARITY, "reverse_polarity"
        inc_sfx_script STRAY_CAT, "stray_cat"
        inc_sfx_script CURAGA_B, "curaga_b"
        inc_sfx_script SECURITY_CHECKPOINT, "security_checkpoint"
        inc_sfx_script KEFKA_LAUGH, "kefka_laugh"
        inc_sfx_script SPLASH, "splash"
        inc_sfx_script GOLEM, "golem"
        inc_sfx_script APPLAUSE, "applause"
        inc_sfx_script SAVE_POINT, "save_point"
        inc_sfx_script WAVE_CANNON, "wave_cannon"
        inc_sfx_script TEK_LASER, "tek_laser"
        inc_sfx_script BLUE_MAN, "blue_man"
        inc_sfx_script BIG_GUARD, "big_guard"
        inc_sfx_script BLIZZARD_FIST, "blizzard_fist"
        inc_sfx_script BUBBLES, "bubbles"
        inc_sfx_script NOISEBLASTER, "noiseblaster"
        inc_sfx_script CHOCOBO, "chocobo"
        inc_sfx_script FLAIL, "flail"
        inc_sfx_script SFX_219, "sfx_219"
        inc_sfx_script PRE_DANCE_A, "pre_dance_a"
        inc_sfx_script OPERA_FAIL, "opera_fail"
        inc_sfx_script MINE_CART_BRAKE, "mine_cart_brake"
        inc_sfx_script ELEVATOR, "elevator"
        inc_sfx_script SFX_224, "sfx_224"
        inc_sfx_script AUCTION_HOUSE, "auction_house"
        inc_sfx_script SFX_226, "sfx_226"
        inc_sfx_script SEALED_GATE_THUNDER, "sealed_gate_thunder"
        inc_sfx_script SFX_228, "sfx_228"
        inc_sfx_script REVIVIFY, "revivify"
        inc_sfx_script DOOR_KNOCK, "door_knock"
        inc_sfx_script SFX_231, "sfx_231"
        inc_sfx_script BIG_FOOTSTEP, "big_footstep"
        inc_sfx_script RECOVERY_SPRING, "recovery_spring"
        inc_sfx_script DRAINING_WATER, "draining_water"
        inc_sfx_script FILLING_WATER, "filling_water"
        inc_sfx_script POISON_DMG, "poison_dmg"
        inc_sfx_script SFX_237, "sfx_237"
        inc_sfx_script BLIZZARD_B, "blizzard_b"
        inc_sfx_script BOSS_DEATH_A, "boss_death_a"
        inc_sfx_script CAVE_IN, "cave_in"
        inc_sfx_script SFX_241, "sfx_241"
        inc_sfx_script HORZ_FADE_ENTRY, "horz_fade_entry"
        inc_sfx_script SFX_243, "sfx_243"
        inc_sfx_script ENGULF, "engulf"
        inc_sfx_script SFX_245, "sfx_245"
        inc_sfx_script BOSS_DEATH_B, "boss_death_b"
        inc_sfx_script FIRE_DMG, "fire_dmg"
        inc_sfx_script SHADOW_EDGE, "shadow_edge"
        inc_sfx_script PRE_DANCE_B, "pre_dance_b"
        inc_sfx_script SFX_250, "sfx_250"
        inc_sfx_script SCREAMS, "screams"
        inc_sfx_script CONTROL, "control"

        end_fixed_block
        end_spc_block

; set undefined sfx pointers to zero
.repeat SFX_SCRIPT::COUNT, i
        .ifndef array_item SFX_SCRIPT, i
                array_item SFX_SCRIPT, {i} := SFX_SCRIPT::BASE_PTR
        .endif
.endrep

; ------------------------------------------------------------------------------
