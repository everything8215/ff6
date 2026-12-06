.include "src/btlgfx/attack_anim_script.inc"
.include "src/btlgfx/attack_anim_frames.inc"

.export AttackGfxProp

.include "attack_gfx_prop.mac"

; ------------------------------------------------------------------------------

.segment "attack_anim_frames"

; d1/0141
AttackAnimFrames:
        fixed_block $e997

; ------------------------------------------------------------------------------

; d4/d000
.segment "attack_gfx_prop"

AttackGfxProp:

; ------------------------------------------------------------------------------

; 0: THICK_DIAG_HIT_BG1
        attack_gfx_prop THICK_DIAG_HIT_BG1
        is_2bpp
        inc_anim_frames "thick_diag_hit_bg1", 0, 13
        tile_offset 32
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 1: THIN_DIAG_HIT_BG1
        attack_gfx_prop THIN_DIAG_HIT_BG1
        is_2bpp
        inc_anim_frames "thin_diag_hit_bg1", 0, 8
        tile_offset 34
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 2: STAB_HIT_1_BG1
        attack_gfx_prop STAB_HIT_1_BG1
        is_2bpp
        inc_anim_frames "stab_hit_1_bg1", 0, 5
        tile_offset 36
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 3: STAB_HIT_2_BG1
        attack_gfx_prop STAB_HIT_2_BG1
        is_2bpp
        inc_anim_frames "stab_hit_2_bg1", 0, 6
        tile_offset 36
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 4: STAB_HIT_3_BG1
        attack_gfx_prop STAB_HIT_3_BG1
        is_2bpp
        inc_anim_frames "stab_hit_3_bg1", 0, 4
        tile_offset 38
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 5: HORZ_HIT_BG1
        attack_gfx_prop HORZ_HIT_BG1
        is_2bpp
        inc_anim_frames "horz_hit_bg1", 0, 11
        tile_offset 44
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 6: KATANA_HIT_BG1
        attack_gfx_prop KATANA_HIT_BG1
        is_2bpp
        inc_anim_frames "katana_hit_bg1", 0, 9
        tile_offset 41
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 7: CLAW_HIT_BG1
        attack_gfx_prop CLAW_HIT_BG1
        is_2bpp
        inc_anim_frames "claw_hit_bg1", 0, 13
        tile_offset 40
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 8: UNARMED_HIT_BG1
        attack_gfx_prop UNARMED_HIT_BG1
        is_2bpp
        inc_anim_frames "unarmed_hit_bg1", 0, 15
        tile_offset 43
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 9: ROD_HIT_BG1
        attack_gfx_prop ROD_HIT_BG1
        is_2bpp
        inc_anim_frames "rod_hit_bg1", 0, 12
        tile_offset 43
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 10: CARDS_HIT_SPRITE
        attack_gfx_prop CARDS_HIT_SPRITE
        is_2bpp
        inc_anim_frames "cards_hit_sprite", 0
        tile_offset 34
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 11: DARTS_HIT_SPRITE
        attack_gfx_prop DARTS_HIT_SPRITE
        is_2bpp
        inc_anim_frames "darts_hit_sprite", 0
        tile_offset 34
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 12: SHURIKEN_HIT_SPRITE
        attack_gfx_prop SHURIKEN_HIT_SPRITE
        is_2bpp
        inc_anim_frames "shuriken_hit_sprite", 0
        tile_offset 34
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 13: NINJA_STAR_HIT_SPRITE
        attack_gfx_prop NINJA_STAR_HIT_SPRITE
        is_2bpp
        inc_anim_frames "ninja_star_hit_sprite", 0
        tile_offset 34
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 14: ATTACK_ANIM_SCRIPT_14
        attack_gfx_prop ATTACK_ANIM_SCRIPT_14
        is_2bpp
        inc_anim_frames "attack_anim_script_14", 0
        tile_offset 34
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 15: BOOMERANG_SPRITE
        attack_gfx_prop BOOMERANG_SPRITE
        inc_anim_frames "boomerang_sprite", 0, 6
        tile_offset 44
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 16: CARDS_SPRITE
        attack_gfx_prop CARDS_SPRITE
        inc_anim_frames "cards_sprite", 0, 6
        tile_offset 41
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 17: DOOM_DARTS_SPRITE
        attack_gfx_prop DOOM_DARTS_SPRITE
        inc_anim_frames "doom_darts_sprite", 0, 6
        tile_offset 41
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 18: DICE_SPRITE
        attack_gfx_prop DICE_SPRITE
        inc_anim_frames "dice_sprite", 0, 8
        tile_offset 39
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 19: DARTS_SPRITE
        attack_gfx_prop DARTS_SPRITE
        inc_anim_frames "darts_sprite", 0, 6
        tile_offset 61
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 20: TRUMP_SPRITE
        attack_gfx_prop TRUMP_SPRITE
        inc_anim_frames "trump_sprite", 0, 6
        tile_offset 61
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 21: FULL_MOON_SPRITE
        attack_gfx_prop FULL_MOON_SPRITE
        inc_anim_frames "full_moon_sprite", 0, 4
        tile_offset 61
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 22: CHOCO_BRUSH_SPRITE
        attack_gfx_prop CHOCO_BRUSH_SPRITE
        inc_anim_frames "choco_brush_sprite", 0, 4
        tile_offset 32
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 23: SHORT_BRUSH_SPRITE
        attack_gfx_prop SHORT_BRUSH_SPRITE
        inc_anim_frames "short_brush_sprite", 0, 4
        tile_offset 32
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 24: DAVINCI_BRUSH_SPRITE
        attack_gfx_prop DAVINCI_BRUSH_SPRITE
        inc_anim_frames "davinci_brush_sprite", 0, 4
        tile_offset 36
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 25: FLAIL_SPRITE
        attack_gfx_prop FLAIL_SPRITE
        inc_anim_frames "flail_sprite", 0, 4
        tile_offset 37
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 26: HAWK_EYE_SPRITE
        attack_gfx_prop HAWK_EYE_SPRITE
        inc_anim_frames "hawk_eye_sprite", 0, 4
        tile_offset 32
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 27: UNUSED_KATANA_SPRITE
        attack_gfx_prop UNUSED_KATANA_SPRITE
        inc_anim_frames "unused_katana_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 28: SHORT_KATANA_SPRITE
        attack_gfx_prop SHORT_KATANA_SPRITE
        inc_anim_frames "short_katana_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 29: LONG_KATANA_SPRITE
        attack_gfx_prop LONG_KATANA_SPRITE
        inc_anim_frames "long_katana_sprite", 0, 4
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 30: MYSTIC_SWORD_SPRITE
        attack_gfx_prop MYSTIC_SWORD_SPRITE
        inc_anim_frames "mystic_sword_sprite", 0, 4
        tile_offset 37
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 31: SOUL_SABRE_SPRITE
        attack_gfx_prop SOUL_SABRE_SPRITE
        inc_anim_frames "soul_sabre_sprite", 0, 4
        tile_offset 37
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 32: BONE_CLUB_SPRITE
        attack_gfx_prop BONE_CLUB_SPRITE
        inc_anim_frames "bone_club_sprite", 0, 4
        tile_offset 32
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 33: NINJA_SWORD_ALT_SPRITE
        attack_gfx_prop NINJA_SWORD_ALT_SPRITE
        inc_anim_frames "ninja_sword_alt_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 34: NINJA_SWORD_SPRITE
        attack_gfx_prop NINJA_SWORD_SPRITE
        inc_anim_frames "ninja_sword_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 35: MAIN_GAUCHE_SPRITE
        attack_gfx_prop MAIN_GAUCHE_SPRITE
        inc_anim_frames "main_gauche_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 36: UNARMED_SPRITE
        attack_gfx_prop UNARMED_SPRITE
        inc_anim_frames "unarmed_sprite", 0
        tile_offset 50
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 37: ATTACK_ANIM_SCRIPT_37
        attack_gfx_prop ATTACK_ANIM_SCRIPT_37
        inc_anim_frames "attack_anim_script_37", 0, 3
        tile_offset 50
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 38: AIR_LANCET_SPRITE
        attack_gfx_prop AIR_LANCET_SPRITE
        inc_anim_frames "air_lancet_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 39: KNIFE_SPRITE
        attack_gfx_prop KNIFE_SPRITE
        inc_anim_frames "knife_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 40: ROD_SPRITE
        attack_gfx_prop ROD_SPRITE
        inc_anim_frames "rod_sprite", 0, 4
        tile_offset 35
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 41: SHORT_SWORD_SPRITE
        attack_gfx_prop SHORT_SWORD_SPRITE
        inc_anim_frames "short_sword_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 42: THUNDERBLADE_SPRITE
        attack_gfx_prop THUNDERBLADE_SPRITE
        inc_anim_frames "thunderblade_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 43: RUNE_BLADE_SPRITE
        attack_gfx_prop RUNE_BLADE_SPRITE
        inc_anim_frames "rune_blade_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 44: FLAME_SABRE_SPRITE
        attack_gfx_prop FLAME_SABRE_SPRITE
        inc_anim_frames "flame_sabre_sprite", 0, 4
        tile_offset 33
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 45: SPEAR_SPRITE
        attack_gfx_prop SPEAR_SPRITE
        inc_anim_frames "spear_sprite", 0, 2
        tile_offset 40
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 46: TRIDENT_SPRITE
        attack_gfx_prop TRIDENT_SPRITE
        inc_anim_frames "trident_sprite", 0, 2
        tile_offset 40
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 47: SHURIKEN_SPRITE
        attack_gfx_prop SHURIKEN_SPRITE
        inc_anim_frames "shuriken_sprite", 0, 5
        tile_offset 41
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 48: NINJA_STAR_SPRITE
        attack_gfx_prop NINJA_STAR_SPRITE
        inc_anim_frames "ninja_star_sprite", 0, 5
        tile_offset 61
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 49: CLAW_ALT_SPRITE
        attack_gfx_prop CLAW_ALT_SPRITE
        inc_anim_frames "claw_alt_sprite", 0, 4
        tile_offset 41
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 50: CLAW_LEFT_SPRITE
        attack_gfx_prop CLAW_LEFT_SPRITE
        inc_anim_frames "claw_left_sprite", 0, 4
        tile_offset 40
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 51: CLAW_RIGHT_SPRITE
        attack_gfx_prop CLAW_RIGHT_SPRITE
        inc_anim_frames "claw_right_sprite", 0, 4
        tile_offset 40
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 52: FULL_MOON_HIT_SPRITE
        attack_gfx_prop FULL_MOON_HIT_SPRITE
        is_2bpp
        inc_anim_frames "full_moon_hit_sprite", 0
        tile_offset 34
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 53: BOOMERANG_HIT_SPRITE
        attack_gfx_prop BOOMERANG_HIT_SPRITE
        is_2bpp
        inc_anim_frames "boomerang_hit_sprite", 0
        tile_offset 34
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 54: ATMA_WEAPON_1_SPRITE
        attack_gfx_prop ATMA_WEAPON_1_SPRITE
        inc_anim_frames "atma_weapon_1_sprite", 0, 4
        tile_offset 52
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 55: ATMA_WEAPON_2_SPRITE
        attack_gfx_prop ATMA_WEAPON_2_SPRITE
        inc_anim_frames "atma_weapon_2_sprite", 0, 4
        tile_offset 51
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 56: ATMA_WEAPON_3_SPRITE
        attack_gfx_prop ATMA_WEAPON_3_SPRITE
        inc_anim_frames "atma_weapon_3_sprite", 0, 7
        tile_offset 43
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 57: GIL_TOSS_SPRITE
        attack_gfx_prop GIL_TOSS_SPRITE
        inc_anim_frames "gil_toss_sprite", 0
        tile_offset 33
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 58: GIL_TOSS_EXTRA
        attack_gfx_prop GIL_TOSS_EXTRA
        inc_anim_frames "gil_toss_extra", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 59: CHAR_GFX_BG1
        attack_gfx_prop CHAR_GFX_BG1
        is_2bpp
        inc_anim_frames "char_gfx_bg1", 0, 4
        tile_offset 32
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 60: DOOM_BG1
        attack_gfx_prop DOOM_BG1
        is_2bpp
        inc_anim_frames "doom_bg1", 0, 4
        tile_offset 32
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 61: TRIPLE_HORZ_HIT_BG1
        attack_gfx_prop TRIPLE_HORZ_HIT_BG1
        is_2bpp
        inc_anim_frames "triple_horz_hit_bg1", 0, 7
        tile_offset 45
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 62: THIN_HORZ_HIT_BG1
        attack_gfx_prop THIN_HORZ_HIT_BG1
        is_2bpp
        inc_anim_frames "thin_horz_hit_bg1", 0, 7
        tile_offset 45
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 63: JUMP_HAWK_EYE_SPRITE
        attack_gfx_prop JUMP_HAWK_EYE_SPRITE
        inc_anim_frames "jump_hawk_eye_sprite", 0
        tile_offset 32
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 64: UNARMED_BLOCK_SPRITE
        attack_gfx_prop UNARMED_BLOCK_SPRITE
        inc_anim_frames "unarmed_block_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 65: MONSTER_ATTACK_SPRITE
        attack_gfx_prop MONSTER_ATTACK_SPRITE
        inc_anim_frames "monster_attack_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 66: ATTACK_ANIM_SCRIPT_66
        attack_gfx_prop ATTACK_ANIM_SCRIPT_66
        inc_anim_frames "attack_anim_script_66", 0
        tile_offset 1
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 67: DOG_BLOCK_SPRITE
        attack_gfx_prop DOG_BLOCK_SPRITE
        inc_anim_frames "dog_block_sprite", 0
        tile_offset 228
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 68: GOLEM_BLOCK_SPRITE
        attack_gfx_prop GOLEM_BLOCK_SPRITE
        inc_anim_frames "golem_block_sprite", 0
        tile_offset 4
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 69: KNIFE_BLOCK_SPRITE
        attack_gfx_prop KNIFE_BLOCK_SPRITE
        inc_anim_frames "knife_block_sprite", 0
        tile_offset 4
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 70: SWORD_BLOCK_SPRITE
        attack_gfx_prop SWORD_BLOCK_SPRITE
        inc_anim_frames "sword_block_sprite", 0
        tile_offset 4
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 71: CAPE_BLOCK_SPRITE
        attack_gfx_prop CAPE_BLOCK_SPRITE
        inc_anim_frames "cape_block_sprite", 0, 2
        tile_offset 4
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 72: SHIELD_BLOCK_SPRITE
        attack_gfx_prop SHIELD_BLOCK_SPRITE
        inc_anim_frames "shield_block_sprite", 0
        tile_offset 1
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 73: BIO_BLASTER_SPRITE
        attack_gfx_prop BIO_BLASTER_SPRITE
        inc_anim_frames "bio_blaster_sprite", 0
        tile_offset 48
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 74: BIO_BLASTER_BG3
        attack_gfx_prop BIO_BLASTER_BG3
        is_2bpp
        inc_anim_frames "bio_blaster_bg3", 0
        tile_offset 59
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 75: AUTOCROSSBOW_BG1
        attack_gfx_prop AUTOCROSSBOW_BG1
        inc_anim_frames "autocrossbow_bg1", 0, 2
        tile_offset 45
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 76: AUTOCROSSBOW_SPRITE
        attack_gfx_prop AUTOCROSSBOW_SPRITE
        inc_anim_frames "autocrossbow_sprite", 0, 4
        tile_offset 45
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 77: NOISEBLASTER_SPRITE
        attack_gfx_prop NOISEBLASTER_SPRITE
        inc_anim_frames "noiseblaster_sprite", 0
        tile_offset 62
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 78: NOISEBLASTER_EXTRA
        attack_gfx_prop NOISEBLASTER_EXTRA
        inc_anim_frames "noiseblaster_extra", 0
        tile_offset 62
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 79: DRILL_SPRITE
        attack_gfx_prop DRILL_SPRITE
        inc_anim_frames "drill_sprite", 0
        tile_offset 47
        frame_size {4, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 80: CHAIN_SAW_SPRITE
        attack_gfx_prop CHAIN_SAW_SPRITE
        inc_anim_frames "chain_saw_sprite", 0, 4
        tile_offset 45
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 81: CHAIN_SAW_ALT_SPRITE
        attack_gfx_prop CHAIN_SAW_ALT_SPRITE
        inc_anim_frames "chain_saw_alt_sprite", 0
        tile_offset 45
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 82: FLASH_TOOL_SPRITE
        attack_gfx_prop FLASH_TOOL_SPRITE
        inc_anim_frames "flash_tool_sprite", 0
        tile_offset 48
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 83: DEBILITATOR_SPRITE
        attack_gfx_prop DEBILITATOR_SPRITE
        inc_anim_frames "debilitator_sprite", 0, 6
        tile_offset 48
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 84: DEBILITATOR_BG1
        attack_gfx_prop DEBILITATOR_BG1
        inc_anim_frames "debilitator_bg1", 0
        tile_offset 48
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 85: DEBILITATOR_BG3
        attack_gfx_prop DEBILITATOR_BG3
        is_2bpp
        inc_anim_frames "debilitator_bg3", 0
        tile_offset 54
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 86: DEBILITATOR_EXTRA
        attack_gfx_prop DEBILITATOR_EXTRA
        inc_anim_frames "debilitator_extra", 0
        tile_offset 48
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 87: AIR_ANCHOR_SPRITE
        attack_gfx_prop AIR_ANCHOR_SPRITE
        inc_anim_frames "air_anchor_sprite", 0, 2
        tile_offset 46
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 88: AIR_ANCHOR_EXTRA
        attack_gfx_prop AIR_ANCHOR_EXTRA
        inc_anim_frames "air_anchor_extra", 0
        tile_offset 46
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 89: STUNNER_BG1
        attack_gfx_prop STUNNER_BG1
        is_2bpp
        inc_anim_frames "stunner_bg1", 0
        tile_offset 32
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 90: VALIANTKNIFE_SPRITE
        attack_gfx_prop VALIANTKNIFE_SPRITE
        inc_anim_frames "valiantknife_sprite", 0, 4
        tile_offset 135
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 91: FALCHION_SPRITE
        attack_gfx_prop FALCHION_SPRITE
        inc_anim_frames "falchion_sprite", 0, 4
        tile_offset 135
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 92: ILLUMINA_SPRITE
        attack_gfx_prop ILLUMINA_SPRITE
        inc_anim_frames "illumina_sprite", 0, 4
        tile_offset 133
        frame_size {3, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 93: AURA_LANCE_SPRITE
        attack_gfx_prop AURA_LANCE_SPRITE
        inc_anim_frames "aura_lance_sprite", 0, 2
        tile_offset 40
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 94: CLAW_PUNCH_SPRITE
        attack_gfx_prop CLAW_PUNCH_SPRITE
        inc_anim_frames "claw_punch_sprite", 0
        tile_offset 44
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 95: PUNISHER_SPRITE
        attack_gfx_prop PUNISHER_SPRITE
        inc_anim_frames "punisher_sprite", 0, 4
        tile_offset 35
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 96: IMP_HALBERD_SPRITE
        attack_gfx_prop IMP_HALBERD_SPRITE
        inc_anim_frames "imp_halberd_sprite", 0, 2
        tile_offset 40
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 97: SCIMITAR_SPRITE
        attack_gfx_prop SCIMITAR_SPRITE
        inc_anim_frames "scimitar_sprite", 0, 4
        tile_offset 132
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 98: ATTACK_ANIM_SCRIPT_98
        attack_gfx_prop ATTACK_ANIM_SCRIPT_98
        inc_anim_frames "attack_anim_script_98", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 99: JUMP_UNUSED_SPRITE
        attack_gfx_prop JUMP_UNUSED_SPRITE
        inc_anim_frames "jump_unused_sprite", 0
        tile_offset 1
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 100: THROW_HAWK_EYE_SPRITE
        attack_gfx_prop THROW_HAWK_EYE_SPRITE
        inc_anim_frames "throw_hawk_eye_sprite", 0, 5
        tile_offset 32
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 101: PUMMEL_SPRITE
        attack_gfx_prop PUMMEL_SPRITE
        inc_anim_frames "pummel_sprite", 0, 3
        tile_offset 50
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 102: AURABOLT_BG1
        attack_gfx_prop AURABOLT_BG1
        inc_anim_frames "aurabolt_bg1", 0, 14
        tile_offset 55
        frame_size {16, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 103: AURABOLT_BG3
        attack_gfx_prop AURABOLT_BG3
        is_2bpp
        frame_terminator
        labeled_anim_frame AURABOLT_BG3, "aurabolt_bg3", 0
        tile_offset 57
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 104: AURABOLT_SPRITE
        attack_gfx_prop AURABOLT_SPRITE
        inc_anim_frames "aurabolt_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 105: SUPLEX_SPRITE
        attack_gfx_prop SUPLEX_SPRITE
        inc_anim_frames "suplex_sprite", 0
        tile_offset 55
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 106: FIRE_DANCE_SPRITE
        attack_gfx_prop FIRE_DANCE_SPRITE
        inc_anim_frames "fire_dance_sprite", 0, 2
        tile_offset 53
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 107: FIRE_DANCE_BG1
        attack_gfx_prop FIRE_DANCE_BG1
        inc_anim_frames "fire_dance_bg1", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 108: AIR_BLADE_SPRITE
        attack_gfx_prop AIR_BLADE_SPRITE
        is_2bpp
        inc_anim_frames "air_blade_sprite", 0, 24
        tile_offset 46
        frame_size {4, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 109: AIR_BLADE_BG1
        attack_gfx_prop AIR_BLADE_BG1
        frame_terminator
        labeled_anim_frame AIR_BLADE_BG1, "air_blade_bg1", 0
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 110: MANTRA_BG1
        attack_gfx_prop MANTRA_BG1
        inc_anim_frames "mantra_bg1", 0
        tile_offset 57
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 111: BUM_RUSH_SPRITE
        attack_gfx_prop BUM_RUSH_SPRITE
        inc_anim_frames "bum_rush_sprite", 0
        tile_offset 55
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 112: SPIRALER_BG1
        attack_gfx_prop SPIRALER_BG1
        inc_anim_frames "spiraler_bg1", 0
        tile_offset 57
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 113: ARISE_SPRITE
        attack_gfx_prop ARISE_SPRITE
        inc_anim_frames "arise_sprite", 0, 16
        tile_offset 12
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 114: SKETCH_CMD_SPRITE
        attack_gfx_prop SKETCH_CMD_SPRITE
        inc_anim_frames "sketch_cmd_sprite", 0, 8
        tile_offset 35
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 115: BLACK_MAGIC_CMD_BG1
        attack_gfx_prop BLACK_MAGIC_CMD_BG1
        inc_anim_frames "black_magic_cmd_bg1", 0
        tile_offset 60
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 116: WHITE_MAGIC_CMD_BG1
        attack_gfx_prop WHITE_MAGIC_CMD_BG1
        inc_anim_frames "white_magic_cmd_bg1", 0
        tile_offset 59
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 117: WHITE_MAGIC_CMD_SPRITE
        attack_gfx_prop WHITE_MAGIC_CMD_SPRITE
        inc_anim_frames "white_magic_cmd_sprite", 0, 3
        tile_offset 112
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 118: SUMMON_CMD_SPRITE
        attack_gfx_prop SUMMON_CMD_SPRITE
        inc_anim_frames "summon_cmd_sprite", 0
        tile_offset 54
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 119: SUMMON_CMD_BG1
        attack_gfx_prop SUMMON_CMD_BG1
        inc_anim_frames "summon_cmd_bg1", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 120: LORE_CMD_BG1
        attack_gfx_prop LORE_CMD_BG1
        inc_anim_frames "lore_cmd_bg1", 0
        tile_offset 60
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 121: MORPH_CMD_BG1
        attack_gfx_prop MORPH_CMD_BG1
        inc_anim_frames "morph_cmd_bg1", 0
        tile_offset 59
        frame_size {2, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 122: REVERT_CMD_SPRITE
        attack_gfx_prop REVERT_CMD_SPRITE
        inc_anim_frames "revert_cmd_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 123: STEAL_CMD_SPRITE
        attack_gfx_prop STEAL_CMD_SPRITE
        inc_anim_frames "steal_cmd_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 124: BUSHIDO_CMD_BG1
        attack_gfx_prop BUSHIDO_CMD_BG1
        inc_anim_frames "bushido_cmd_bg1", 0
        tile_offset 58
        frame_size {3, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 125: BLITZ_CMD_SPRITE
        attack_gfx_prop BLITZ_CMD_SPRITE
        inc_anim_frames "blitz_cmd_sprite", 0, 8
        tile_offset 109
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 126: RUNIC_CMD_SPRITE
        attack_gfx_prop RUNIC_CMD_SPRITE
        inc_anim_frames "runic_cmd_sprite", 0, 6
        tile_offset 106
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 127: DANCE_CMD_SPRITE
        attack_gfx_prop DANCE_CMD_SPRITE
        inc_anim_frames "dance_cmd_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 128: SHOCK_CMD_SPRITE
        attack_gfx_prop SHOCK_CMD_SPRITE
        inc_anim_frames "shock_cmd_sprite", 0, 11
        tile_offset 115
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 129: SHOCK_CMD_BG1
        attack_gfx_prop SHOCK_CMD_BG1
        inc_anim_frames "shock_cmd_bg1", 0
        tile_offset 112
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 130: JUMP_UNARMED_SPRITE
        attack_gfx_prop JUMP_UNARMED_SPRITE
        inc_anim_frames "jump_unarmed_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 131: JUMP_MONSTER_UP_BG1
        attack_gfx_prop JUMP_MONSTER_UP_BG1
        inc_anim_frames "jump_monster_up_bg1", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 132: JUMP_MONSTER_DOWN_BG1
        attack_gfx_prop JUMP_MONSTER_DOWN_BG1
        inc_anim_frames "jump_monster_down_bg1", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 133: JUMP_CHAR_MISS_SPRITE
        attack_gfx_prop JUMP_CHAR_MISS_SPRITE
        inc_anim_frames "jump_char_miss_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 134: JUMP_MONSTER_MISS_SPRITE
        attack_gfx_prop JUMP_MONSTER_MISS_SPRITE
        inc_anim_frames "jump_monster_miss_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 135: JUMP_THICK_KNIFE_SPRITE
        attack_gfx_prop JUMP_THICK_KNIFE_SPRITE
        inc_anim_frames "jump_thick_knife_sprite", 0, 5
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 136: JUMP_THIN_KNIFE_SPRITE
        attack_gfx_prop JUMP_THIN_KNIFE_SPRITE
        inc_anim_frames "jump_thin_knife_sprite", 0, 5
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 137: JUMP_SWORD_SPRITE
        attack_gfx_prop JUMP_SWORD_SPRITE
        inc_anim_frames "jump_sword_sprite", 0, 2
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 138: JUMP_KATANA_SPRITE
        attack_gfx_prop JUMP_KATANA_SPRITE
        inc_anim_frames "jump_katana_sprite", 0, 2
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 139: JUMP_ROD_SPRITE
        attack_gfx_prop JUMP_ROD_SPRITE
        inc_anim_frames "jump_rod_sprite", 0, 2
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 140: JUMP_SPEAR_SPRITE
        attack_gfx_prop JUMP_SPEAR_SPRITE
        inc_anim_frames "jump_spear_sprite", 0, 2
        tile_offset 129
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 141: THROW_THICK_KNIFE_SPRITE
        attack_gfx_prop THROW_THICK_KNIFE_SPRITE
        inc_anim_frames "throw_thick_knife_sprite", 0, 5
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 142: THROW_THIN_KNIFE_SPRITE
        attack_gfx_prop THROW_THIN_KNIFE_SPRITE
        inc_anim_frames "throw_thin_knife_sprite", 0, 5
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 143: THROW_SWORD_SPRITE
        attack_gfx_prop THROW_SWORD_SPRITE
        inc_anim_frames "throw_sword_sprite", 0, 2
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 144: THROW_KATANA_SPRITE
        attack_gfx_prop THROW_KATANA_SPRITE
        inc_anim_frames "throw_katana_sprite", 0, 2
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 145: THROW_ROD_SPRITE
        attack_gfx_prop THROW_ROD_SPRITE
        inc_anim_frames "throw_rod_sprite", 0, 2
        tile_offset 128
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 146: THROW_SPEAR_SPRITE
        attack_gfx_prop THROW_SPEAR_SPRITE
        inc_anim_frames "throw_spear_sprite", 0, 2
        tile_offset 129
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 147: ATTACK_ANIM_SCRIPT_147
        attack_gfx_prop ATTACK_ANIM_SCRIPT_147
        inc_anim_frames "attack_anim_script_147", 0, 2
        tile_offset 59
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 148: ATTACK_ANIM_SCRIPT_148
        attack_gfx_prop ATTACK_ANIM_SCRIPT_148
        is_2bpp
        inc_anim_frames "attack_anim_script_148", 0, 5
        tile_offset 9
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 149: ATTACK_ANIM_SCRIPT_149
        attack_gfx_prop ATTACK_ANIM_SCRIPT_149
        is_2bpp
        inc_anim_frames "attack_anim_script_149", 0, 6
        tile_offset 9
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 150: ATTACK_ANIM_SCRIPT_150
        attack_gfx_prop ATTACK_ANIM_SCRIPT_150
        is_2bpp
        labeled_anim_frame REGEN_BG3, "regen_bg3", 0
        tile_offset 59
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 151: ATTACK_ANIM_SCRIPT_151
        attack_gfx_prop ATTACK_ANIM_SCRIPT_151
        is_2bpp
        inc_anim_frames "attack_anim_script_151", 0, 5
        tile_offset 8
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 152: ATTACK_ANIM_SCRIPT_152
        attack_gfx_prop ATTACK_ANIM_SCRIPT_152
        is_2bpp
        inc_anim_frames "attack_anim_script_152", 0, 15
        tile_offset 13
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 153: FLARE_BG1
        attack_gfx_prop FLARE_BG1
        inc_anim_frames "flare_bg1", 0, 14
        tile_offset 172
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 154: RAISE_SPRITE
        attack_gfx_prop RAISE_SPRITE
        inc_anim_frames "raise_sprite", 0, 16
        tile_offset 12
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 155: RERAISE_SPRITE
        attack_gfx_prop RERAISE_SPRITE
        inc_anim_frames "reraise_sprite", 0, 13
        tile_offset 12
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 156: POISONA_SPRITE
        attack_gfx_prop POISONA_SPRITE
        inc_anim_frames "poisona_sprite", 0, 8
        tile_offset 2
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 157: REMEDY_SPRITE
        attack_gfx_prop REMEDY_SPRITE
        inc_anim_frames "remedy_sprite", 0, 23
        tile_offset 106
        frame_size {4, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 158: REMEDY_BG1
        attack_gfx_prop REMEDY_BG1
        frame_terminator
        labeled_anim_frame REMEDY_BG1, "remedy_bg1", 0
        tile_offset 86
        frame_size {16, 16}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 159: REGEN_SPRITE
        attack_gfx_prop REGEN_SPRITE
        is_2bpp
        inc_anim_frames "regen_sprite", 0, 9
        tile_offset 9
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 160: ATTACK_ANIM_SCRIPT_160
        attack_gfx_prop ATTACK_ANIM_SCRIPT_160
        is_2bpp
        inc_anim_frames "attack_anim_script_160", 0, 8
        tile_offset 9
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 161: ATTACK_ANIM_SCRIPT_161
        attack_gfx_prop ATTACK_ANIM_SCRIPT_161
        inc_anim_frames "attack_anim_script_161", 0
        tile_offset 86
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 162: SCAN_SPRITE
        attack_gfx_prop SCAN_SPRITE
        is_2bpp
        inc_anim_frames "scan_sprite", 0, 8
        tile_offset 27
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 163: SCAN_BG1
        attack_gfx_prop SCAN_BG1
        inc_anim_frames "scan_bg1", 0
        tile_offset 86
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 164: SLOW_SPRITE
        attack_gfx_prop SLOW_SPRITE
        inc_anim_frames "slow_sprite", 0, 5
        tile_offset 206
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 165: RASP_BG3
        attack_gfx_prop RASP_BG3
        is_2bpp
        inc_anim_frames "rasp_bg3", 0
        tile_offset 59
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 166: RASP_SPRITE
        attack_gfx_prop RASP_SPRITE
        is_2bpp
        inc_anim_frames "rasp_sprite", 0, 5
        tile_offset 8
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 167: STEP_MINE_BG1
        attack_gfx_prop STEP_MINE_BG1
        inc_anim_frames "step_mine_bg1", 0, 4
        tile_offset 192
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 168: SLEEP_SPRITE
        attack_gfx_prop SLEEP_SPRITE
        inc_anim_frames "sleep_sprite", 0, 8
        tile_offset 160
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 169: SAFE_SPRITE
        attack_gfx_prop SAFE_SPRITE
        inc_anim_frames "safe_sprite", 0, 6
        tile_offset 231
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 170: CONFUSE_SPRITE
        attack_gfx_prop CONFUSE_SPRITE
        inc_anim_frames "confuse_sprite", 0, 4
        tile_offset 12
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 171: CONFUSE_BG1
        attack_gfx_prop CONFUSE_BG1
        inc_anim_frames "confuse_bg1", 0, 4
        tile_offset 12
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 172: HASTE_SPRITE
        attack_gfx_prop HASTE_SPRITE
        inc_anim_frames "haste_sprite", 0, 19
        tile_offset 121
        frame_size {9, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 173: HASTE_BG3
        attack_gfx_prop HASTE_BG3
        is_2bpp
        frame_terminator
        labeled_anim_frame HASTE_BG3, "haste_bg3", 0
        tile_offset 60
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 174: STOP_SPRITE
        attack_gfx_prop STOP_SPRITE
        inc_anim_frames "stop_sprite", 0, 20
        tile_offset 121
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 175: CRUSADER_BG3
        attack_gfx_prop CRUSADER_BG3
        is_2bpp
        inc_anim_frames "crusader_bg3", 0, 8
        reuse_anim_frame AURABOLT_BG3
        tile_offset 13
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 176: BERSERK_SPRITE
        attack_gfx_prop BERSERK_SPRITE
        is_2bpp
        inc_anim_frames "berserk_sprite", 0, 12
        tile_offset 21
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 177: FLOAT_SPRITE
        attack_gfx_prop FLOAT_SPRITE
        inc_anim_frames "float_sprite", 0, 9
        tile_offset 12
        frame_size {4, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 178: IMP_SPRITE
        attack_gfx_prop IMP_SPRITE
        inc_anim_frames "imp_sprite", 0, 6
        tile_offset 245
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 179: IMP_BG1
        attack_gfx_prop IMP_BG1
        is_2bpp
        inc_anim_frames "imp_bg1", 0
        tile_offset 59
        frame_size {7, 7}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 180: REFLECT_SPRITE
        attack_gfx_prop REFLECT_SPRITE
        is_2bpp
        inc_anim_frames "reflect_sprite", 0, 4
        tile_offset 0
        frame_size {5, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 181: SHELL_BG1
        attack_gfx_prop SHELL_BG1
        inc_anim_frames "shell_bg1", 0
        tile_offset 81
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 182: TEKBARRIER_SPRITE
        attack_gfx_prop TEKBARRIER_SPRITE
        is_2bpp
        inc_anim_frames "tekbarrier_sprite", 0, 11
        tile_offset 1
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 183: TEKBARRIER_BG1
        attack_gfx_prop TEKBARRIER_BG1
        inc_anim_frames "tekbarrier_bg1", 0
        tile_offset 81
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 184: TEKBARRIER_BG3
        attack_gfx_prop TEKBARRIER_BG3
        is_2bpp
        inc_anim_frames "tekbarrier_bg3", 0
        tile_offset 59
        frame_size {7, 7}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 185: VANISH_BG1
        attack_gfx_prop VANISH_BG1
        inc_anim_frames "vanish_bg1", 0, 15
        tile_offset 272
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 186: DRAIN_SPRITE
        attack_gfx_prop DRAIN_SPRITE
        is_2bpp
        inc_anim_frames "drain_sprite", 0, 8
        tile_offset 9
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 187: DRAIN_BG1
        attack_gfx_prop DRAIN_BG1
        inc_anim_frames "drain_bg1", 0
        tile_offset 86
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 188: WARP_BG1
        attack_gfx_prop WARP_BG1
        inc_anim_frames "warp_bg1", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 189: QUICK_SPRITE
        attack_gfx_prop QUICK_SPRITE
        inc_anim_frames "quick_sprite", 0, 13
        tile_offset 16
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 190: DISPEL_SPRITE
        attack_gfx_prop DISPEL_SPRITE
        inc_anim_frames "dispel_sprite", 0, 4
        tile_offset 4
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 191: DISPEL_BG1
        attack_gfx_prop DISPEL_BG1
        inc_anim_frames "dispel_bg1", 0, 5
        tile_offset 4
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 192: REGEN_BG3
        attack_gfx_prop REGEN_BG3
        is_2bpp
        reuse_anim_frame REGEN_BG3
        ; inc_anim_frames "regen_bg3", 0
        tile_offset 59
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 193: FIRE_SPRITE
        attack_gfx_prop FIRE_SPRITE
        inc_anim_frames "fire_sprite", 0, 5
        tile_offset 28
        frame_size {2, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 194: FIRA_SPRITE
        attack_gfx_prop FIRA_SPRITE
        inc_anim_frames "fira_sprite", 0, 5
        tile_offset 141
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 195: FIRA_BG1
        attack_gfx_prop FIRA_BG1
        inc_anim_frames "fira_bg1", 0, 5
        tile_offset 142
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 196: FIRAGA_SPRITE
        attack_gfx_prop FIRAGA_SPRITE
        inc_anim_frames "firaga_sprite", 0, 4
        tile_offset 231
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 197: FIRAGA_BG1
        attack_gfx_prop FIRAGA_BG1
        inc_anim_frames "firaga_bg1", 0, 7
        tile_offset 136
        frame_size {6, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 198: THUNDER_SPRITE
        attack_gfx_prop THUNDER_SPRITE
        is_2bpp
        inc_anim_frames "thunder_sprite", 0, 16
        tile_offset 20
        frame_size {10, 9}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 199: THUNDARA_SPRITE
        attack_gfx_prop THUNDARA_SPRITE
        inc_anim_frames "thundara_sprite", 0, 27
        tile_offset 147
        frame_size {6, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

        blank_anim_frame
        blank_anim_frame
        blank_anim_frame
        blank_anim_frame
        blank_anim_frame

; ------------------------------------------------------------------------------

; 200: THUNDARA_BG1
        attack_gfx_prop THUNDARA_BG1
        inc_anim_frames "thundara_bg1", 0, 5
        tile_offset 147
        frame_size {6, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 201: BIO_SPRITE
        attack_gfx_prop BIO_SPRITE
        inc_anim_frames "bio_sprite", 0, 7
        tile_offset 156
        frame_size {3, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 202: BIO_BG1
        attack_gfx_prop BIO_BG1
        inc_anim_frames "bio_bg1", 0
        tile_offset 154
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 203: GRANDTRAIN_BG1
        attack_gfx_prop GRANDTRAIN_BG1
        frame_terminator
        labeled_anim_frame GRANDTRAIN_BG1, "grandtrain_bg1", 0
        tile_offset 64
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 204: POISON_SPRITE
        attack_gfx_prop POISON_SPRITE
        inc_anim_frames "poison_sprite", 0, 27
        tile_offset 8
        frame_size {4, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 205: DOOM_SPRITE
        attack_gfx_prop DOOM_SPRITE
        inc_anim_frames "doom_sprite", 0
        tile_offset 0
        frame_size {2, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 206: METEOR_SPRITE
        attack_gfx_prop METEOR_SPRITE
        inc_anim_frames "meteor_sprite", 0, 9
        tile_offset 74
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 207: METEOR_BG1
        attack_gfx_prop METEOR_BG1
        reuse_anim_frame GRANDTRAIN_BG1
        ; inc_anim_frames "meteor_bg1", 0
        tile_offset 64
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 208: METEOR_BG3
        attack_gfx_prop METEOR_BG3
        is_2bpp
        labeled_anim_frame METEOR_BG3, "meteor_bg3", 0
        tile_offset 53
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 209: QUAKE_BG1
        attack_gfx_prop QUAKE_BG1
        inc_anim_frames "quake_bg1", 0
        tile_offset 27
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 210: DEZONE_BG3
        attack_gfx_prop DEZONE_BG3
        is_2bpp
        reuse_anim_frame METEOR_BG3
        ; inc_anim_frames "dezone_bg3", 0
        tile_offset 53
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 211: DEMI_SPRITE
        attack_gfx_prop DEMI_SPRITE
        inc_anim_frames "demi_sprite", 0, 8
        tile_offset 231
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 212: GRANDTRAIN_BG3
        attack_gfx_prop GRANDTRAIN_BG3
        is_2bpp
        reuse_anim_frame METEOR_BG3
        ; inc_anim_frames "grandtrain_bg3", 0
        tile_offset 53
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 213: SAFE_BG1
        attack_gfx_prop SAFE_BG1
        inc_anim_frames "safe_bg1", 0
        tile_offset 79
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 214: SLOW_2_BG1
        attack_gfx_prop SLOW_2_BG1
        inc_anim_frames "slow_2_bg1", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 215: FLARE_SPRITE
        attack_gfx_prop FLARE_SPRITE
        inc_anim_frames "flare_sprite", 0, 15
        tile_offset 19
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 216: DEZONE_SPRITE
        attack_gfx_prop DEZONE_SPRITE
        inc_anim_frames "dezone_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 217: MELTDOWN_BG3
        attack_gfx_prop MELTDOWN_BG3
        is_2bpp
        inc_anim_frames "meltdown_bg3", 0
        tile_offset 59
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 218: MELTDOWN_SPRITE
        attack_gfx_prop MELTDOWN_SPRITE
        inc_anim_frames "meltdown_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 219: SKETCH_CMD_BG1
        attack_gfx_prop SKETCH_CMD_BG1
        inc_anim_frames "sketch_cmd_bg1", 0, 2
        tile_offset 32
        frame_size {8, 8}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 220: BLIZZARD_SPRITE
        attack_gfx_prop BLIZZARD_SPRITE
        inc_anim_frames "blizzard_sprite", 0, 20
        tile_offset 169
        frame_size {6, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 221: BLIZZARD_BG1
        attack_gfx_prop BLIZZARD_BG1
        inc_anim_frames "blizzard_bg1", 0, 6
        tile_offset 164
        frame_size {6, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 222: BLIZZARA_SPRITE
        attack_gfx_prop BLIZZARA_SPRITE
        inc_anim_frames "blizzara_sprite", 0, 24
        tile_offset 175
        frame_size {7, 7}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 223: BLIZZARA_BG1
        attack_gfx_prop BLIZZARA_BG1
        inc_anim_frames "blizzara_bg1", 0
        tile_offset 177
        frame_size {7, 7}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 224: BLIZZAGA_SPRITE
        attack_gfx_prop BLIZZAGA_SPRITE
        inc_anim_frames "blizzaga_sprite", 0, 23
        tile_offset 101
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 225: BLIZZAGA_BG1
        attack_gfx_prop BLIZZAGA_BG1
        inc_anim_frames "blizzaga_bg1", 0
        tile_offset 181
        frame_size {10, 11}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 226: BREAK_SPRITE
        attack_gfx_prop BREAK_SPRITE
        inc_anim_frames "break_sprite", 0, 4
        tile_offset 160
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 227: BREAK_BG1
        attack_gfx_prop BREAK_BG1
        inc_anim_frames "break_bg1", 0
        tile_offset 177
        frame_size {7, 7}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 228: HOLY_SPRITE
        attack_gfx_prop HOLY_SPRITE
        inc_anim_frames "holy_sprite", 0, 9
        tile_offset 231
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 229: HOLY_BG1
        attack_gfx_prop HOLY_BG1
        inc_anim_frames "holy_bg1", 0, 14
        tile_offset 172
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 230: HOLY_BG3
        attack_gfx_prop HOLY_BG3
        is_2bpp
        inc_anim_frames "holy_bg3", 0
        tile_offset 0
        frame_size {16, 16}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 231: ULTIMA_BG1
        attack_gfx_prop ULTIMA_BG1
        inc_anim_frames "ultima_bg1", 0
        tile_offset 86
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 232: ULTIMA_BG3
        attack_gfx_prop ULTIMA_BG3
        is_2bpp
        inc_anim_frames "ultima_bg3", 0
        tile_offset 25
        frame_size {16, 16}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 233: TORNADO_BG1
        attack_gfx_prop TORNADO_BG1
        inc_anim_frames "tornado_bg1", 0
        tile_offset 57
        frame_size {12, 12}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 234: THUNDAGA_SPRITE
        attack_gfx_prop THUNDAGA_SPRITE
        inc_anim_frames "thundaga_sprite", 0, 11
        tile_offset 147
        frame_size {7, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 235: THUNDAGA_BG1
        attack_gfx_prop THUNDAGA_BG1
        inc_anim_frames "thundaga_bg1", 0, 14
        tile_offset 172
        frame_size {8, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 236: CURE_SPRITE
        attack_gfx_prop CURE_SPRITE
        inc_anim_frames "cure_sprite", 0, 26
        tile_offset 160
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 237: SLEEP_BG1
        attack_gfx_prop SLEEP_BG1
        inc_anim_frames "sleep_bg1", 0
        tile_offset 160
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 238: IFRIT_SPRITE
        attack_gfx_prop IFRIT_SPRITE
        inc_anim_frames "ifrit_sprite", 0, 6
        tile_offset 0
        frame_size {3, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 239: IFRIT_BG1
        attack_gfx_prop IFRIT_BG1
        inc_anim_frames "ifrit_bg1", 0, 12
        tile_offset 186
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 240: IFRIT_BG3
        attack_gfx_prop IFRIT_BG3
        is_2bpp
        inc_anim_frames "ifrit_bg3", 0, 9
        tile_offset 64
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 241: SPIN_EDGE_BG1
        attack_gfx_prop SPIN_EDGE_BG1
        inc_anim_frames "spin_edge_bg1", 0, 5
        tile_offset 133
        frame_size {3, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 242: MONSTER_FIGHT_BG1
        attack_gfx_prop MONSTER_FIGHT_BG1
        blank_anim_frame
        tile_offset 192
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

        blank_anim_frame

; ------------------------------------------------------------------------------

; 243: TERRATO_BG1
        attack_gfx_prop TERRATO_BG1
        inc_anim_frames "terrato_bg1", 0
        tile_offset 27
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 244: TERRATO_BG3
        attack_gfx_prop TERRATO_BG3
        is_2bpp
        inc_anim_frames "terrato_bg3", 0, 7
        tile_offset 79
        frame_size {16, 15}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 245: TERRATO_SPRITE
        attack_gfx_prop TERRATO_SPRITE
        inc_anim_frames "terrato_sprite", 0
        tile_offset 0
        frame_size {6, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 246: BISMARK_BG1
        attack_gfx_prop BISMARK_BG1
        frame_terminator
        labeled_anim_frame BISMARK_BG1_FRAME_0, "bismark_bg1", 0
        labeled_anim_frame BISMARK_BG1_FRAME_1, "bismark_bg1", 1
        labeled_anim_frame BISMARK_BG1_FRAME_2, "bismark_bg1", 2
        labeled_anim_frame BISMARK_BG1_FRAME_3, "bismark_bg1", 3
        labeled_anim_frame BISMARK_BG1_FRAME_4, "bismark_bg1", 4
        labeled_anim_frame BISMARK_BG1_FRAME_5, "bismark_bg1", 5
        labeled_anim_frame BISMARK_BG1_FRAME_6, "bismark_bg1", 6
        labeled_anim_frame BISMARK_BG1_FRAME_7, "bismark_bg1", 7
        labeled_anim_frame BISMARK_BG1_FRAME_8, "bismark_bg1", 8
        labeled_anim_frame BISMARK_BG1_FRAME_9, "bismark_bg1", 9
        labeled_anim_frame BISMARK_BG1_FRAME_10, "bismark_bg1", 10
        inc_anim_frames "bismark_bg1", 11, 15
        tile_offset 192
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 247: BISMARK_EXTRA
        attack_gfx_prop BISMARK_EXTRA
        inc_anim_frames "bismark_extra", 0
        tile_offset 192
        frame_size {6, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 248: BISMARK_SPRITE
        attack_gfx_prop BISMARK_SPRITE
        inc_anim_frames "bismark_sprite", 0
        tile_offset 192
        frame_size {6, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 249: WALL_SPRITE
        attack_gfx_prop WALL_SPRITE
        inc_anim_frames "wall_sprite", 0, 8
        tile_offset 82
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 250: WALL_BG1
        attack_gfx_prop WALL_BG1
        inc_anim_frames "wall_bg1", 0
        tile_offset 69
        frame_size {4, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 251: RAMUH_BG3
        attack_gfx_prop RAMUH_BG3
        is_2bpp
        inc_anim_frames "ramuh_bg3", 0, 6
        tile_offset 68
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 252: RAMUH_BG1
        attack_gfx_prop RAMUH_BG1
        is_2bpp
        inc_anim_frames "ramuh_bg1", 0, 9
        tile_offset 87
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 253: RAMUH_SPRITE
        attack_gfx_prop RAMUH_SPRITE
        is_2bpp
        inc_anim_frames "ramuh_sprite", 0
        tile_offset 64
        frame_size {3, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 254: SHIVA_BG1
        attack_gfx_prop SHIVA_BG1
        frame_terminator
        labeled_anim_frame SHIVA_BG1, "shiva_bg1", 0
        inc_anim_frames "shiva_bg1", 1, 5
        tile_offset 85
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 255: SHIVA_BG3
        attack_gfx_prop SHIVA_BG3
        is_2bpp
        inc_anim_frames "shiva_bg3", 0, 7
        tile_offset 68
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 256: SHIVA_SPRITE
        attack_gfx_prop SHIVA_SPRITE
        inc_anim_frames "shiva_sprite", 0
        tile_offset 206
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 257: SIREN_SPRITE
        attack_gfx_prop SIREN_SPRITE
        is_2bpp
        inc_anim_frames "siren_sprite", 0, 4
        tile_offset 91
        frame_size {7, 9}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 258: SIREN_BG3
        attack_gfx_prop SIREN_BG3
        is_2bpp
        frame_terminator
        labeled_anim_frame SIREN_BG3, "siren_bg3", 0
        tile_offset 91
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 259: SIREN_BG1
        attack_gfx_prop SIREN_BG1
        is_2bpp
        inc_anim_frames "siren_bg1", 0
        tile_offset 91
        frame_size {2, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 260: ALEXANDR_SPRITE
        attack_gfx_prop ALEXANDR_SPRITE
        inc_anim_frames "alexandr_sprite", 0, 12
        tile_offset 196
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 261: ALEXANDR_BG3
        attack_gfx_prop ALEXANDR_BG3
        is_2bpp
        inc_anim_frames "alexandr_bg3", 0, 9
        tile_offset 83
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 262: ALEXANDR_BG1
        attack_gfx_prop ALEXANDR_BG1
        inc_anim_frames "alexandr_bg1", 0
        tile_offset 0
        frame_size {6, 8}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 263: ALEXANDR_EXTRA
        attack_gfx_prop ALEXANDR_EXTRA
        inc_anim_frames "alexandr_extra", 0
        tile_offset 196
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 264: CARBUNKL_BG1
        attack_gfx_prop CARBUNKL_BG1
        inc_anim_frames "carbunkl_bg1", 0, 6
        tile_offset 196
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 265: CARBUNKL_SPRITE
        attack_gfx_prop CARBUNKL_SPRITE
        inc_anim_frames "carbunkl_sprite", 0
        tile_offset 196
        frame_size {2, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 266: KIRIN_BG1
        attack_gfx_prop KIRIN_BG1
        is_2bpp
        reuse_anim_frame REGEN_BG3
        ; reuse_anim_frame ATTACK_ANIM_SCRIPT_150, 0
        ; inc_anim_frames "kirin_bg1", 0
        tile_offset 59
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 267: KIRIN_SPRITE
        attack_gfx_prop KIRIN_SPRITE
        inc_anim_frames "kirin_sprite", 0
        tile_offset 0
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 268: UNICORN_BG1
        attack_gfx_prop UNICORN_BG1
        inc_anim_frames "unicorn_bg1", 0
        tile_offset 85
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 269: UNICORN_BG3
        attack_gfx_prop UNICORN_BG3
        is_2bpp
        inc_anim_frames "unicorn_bg3", 0, 9
        tile_offset 13
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 270: UNICORN_SPRITE
        attack_gfx_prop UNICORN_SPRITE
        is_2bpp
        inc_anim_frames "unicorn_sprite", 0
        tile_offset 13
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 271: PHOENIX_BG3
        attack_gfx_prop PHOENIX_BG3
        is_2bpp
        inc_anim_frames "phoenix_bg3", 0, 4
        tile_offset 75
        frame_size {4, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 272: PHOENIX_BG1
        attack_gfx_prop PHOENIX_BG1
        inc_anim_frames "phoenix_bg1", 0
        tile_offset 209
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 273: PHOENIX_SPRITE
        attack_gfx_prop PHOENIX_SPRITE
        is_2bpp
        inc_anim_frames "phoenix_sprite", 0
        tile_offset 75
        frame_size {4, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 274: SRAPHIM_SPRITE
        attack_gfx_prop SRAPHIM_SPRITE
        is_2bpp
        inc_anim_frames "sraphim_sprite", 0, 14
        tile_offset 9
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 275: SRAPHIM_BG3
        attack_gfx_prop SRAPHIM_BG3
        is_2bpp
        inc_anim_frames "sraphim_bg3", 0
        tile_offset 92
        frame_size {16, 16}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 276: SRAPHIM_BG1
        attack_gfx_prop SRAPHIM_BG1
        is_2bpp
        inc_anim_frames "sraphim_bg1", 0
        tile_offset 91
        frame_size {3, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 277: STARLET_BG1
        attack_gfx_prop STARLET_BG1
        reuse_anim_frame GRANDTRAIN_BG1
        ; inc_anim_frames "starlet_bg1", 0
        tile_offset 64
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 278: STARLET_SPRITE
        attack_gfx_prop STARLET_SPRITE
        inc_anim_frames "starlet_sprite", 0
        tile_offset 64
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 279: BAHAMUT_SPRITE
        attack_gfx_prop BAHAMUT_SPRITE
        inc_anim_frames "bahamut_sprite", 0, 8
        tile_offset 234
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 280: BAHAMUT_BG3
        attack_gfx_prop BAHAMUT_BG3
        is_2bpp
        inc_anim_frames "bahamut_bg3", 0
        tile_offset 27
        frame_size {16, 16}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 281: BAHAMUT_BG1
        attack_gfx_prop BAHAMUT_BG1
        inc_anim_frames "bahamut_bg1", 0
        tile_offset 207
        frame_size {6, 8}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 282: MADUIN_BG1
        attack_gfx_prop MADUIN_BG1
        reuse_anim_frame GRANDTRAIN_BG1
        ; inc_anim_frames "maduin_bg1", 0
        tile_offset 69
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 283: MADUIN_BG3
        attack_gfx_prop MADUIN_BG3
        is_2bpp
        inc_anim_frames "maduin_bg3", 0, 9
        tile_offset 13
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 284: MADUIN_SPRITE
        attack_gfx_prop MADUIN_SPRITE
        inc_anim_frames "maduin_sprite", 0
        tile_offset 69
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 285: PALIDOR_SPRITE
        attack_gfx_prop PALIDOR_SPRITE
        inc_anim_frames "palidor_sprite", 0
        tile_offset 96
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 286: PALIDOR_BG1
        attack_gfx_prop PALIDOR_BG1
        inc_anim_frames "palidor_bg1", 0
        tile_offset 96
        frame_size {6, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 287: ODIN_BG1
        attack_gfx_prop ODIN_BG1
        inc_anim_frames "odin_bg1", 0
        tile_offset 33
        frame_size {4, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 288: ODIN_SPRITE
        attack_gfx_prop ODIN_SPRITE
        inc_anim_frames "odin_sprite", 0
        tile_offset 33
        frame_size {4, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 289: FENRIR_BG1
        attack_gfx_prop FENRIR_BG1
        inc_anim_frames "fenrir_bg1", 0
        tile_offset 91
        frame_size {3, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 290: FENRIR_SPRITE
        attack_gfx_prop FENRIR_SPRITE
        inc_anim_frames "fenrir_sprite", 0
        tile_offset 91
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 291: ATTACK_ANIM_SCRIPT_291
        attack_gfx_prop ATTACK_ANIM_SCRIPT_291
        inc_anim_frames "attack_anim_script_291", 0
        tile_offset 91
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 292: SUN_BATH_SPRITE
        attack_gfx_prop SUN_BATH_SPRITE
        inc_anim_frames "sun_bath_sprite", 0, 5
        tile_offset 160
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 293: SUN_BATH_EXTRA
        attack_gfx_prop SUN_BATH_EXTRA
        inc_anim_frames "sun_bath_extra", 0
        tile_offset 160
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 294: RAGE_BG1
        attack_gfx_prop RAGE_BG1
        is_2bpp
        inc_anim_frames "rage_bg1", 0, 3
        tile_offset 92
        frame_size {11, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 295: RAGE_BG3
        attack_gfx_prop RAGE_BG3
        is_2bpp
        inc_anim_frames "rage_bg3", 0, 3
        tile_offset 92
        frame_size {11, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 296: HARVESTER_SPRITE
        attack_gfx_prop HARVESTER_SPRITE
        inc_anim_frames "harvester_sprite", 0, 10
        tile_offset 160
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 297: HARVESTER_BG1
        attack_gfx_prop HARVESTER_BG1
        inc_anim_frames "harvester_bg1", 0
        tile_offset 166
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 298: SAND_STORM_BG1
        attack_gfx_prop SAND_STORM_BG1
        reuse_anim_frame AIR_BLADE_BG1
        ; inc_anim_frames "sand_storm_bg1", 0
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 299: ANTLION_BG1
        attack_gfx_prop ANTLION_BG1
        inc_anim_frames "antlion_bg1", 0
        tile_offset 216
        frame_size {8, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 300: ELF_FIRE_SPRITE
        attack_gfx_prop ELF_FIRE_SPRITE
        is_2bpp
        inc_anim_frames "elf_fire_sprite", 0, 4
        tile_offset 92
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 301: HARVESTER_BG3
        attack_gfx_prop HARVESTER_BG3
        is_2bpp
        inc_anim_frames "harvester_bg3", 0
        tile_offset 92
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 302: WIND_SLASH_SPRITE
        attack_gfx_prop WIND_SLASH_SPRITE
        is_2bpp
        inc_anim_frames "wind_slash_sprite", 0, 23
        tile_offset 44
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 303: WIND_SLASH_BG1
        attack_gfx_prop WIND_SLASH_BG1
        reuse_anim_frame AIR_BLADE_BG1
        ; inc_anim_frames "wind_slash_bg1", 0
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 304: SPECTER_BG1
        attack_gfx_prop SPECTER_BG1
        is_2bpp
        inc_anim_frames "specter_bg1", 0, 2
        tile_offset 92
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 305: SPECTER_SPRITE
        attack_gfx_prop SPECTER_SPRITE
        is_2bpp
        inc_anim_frames "specter_sprite", 0, 8
        tile_offset 92
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 306: LAND_SLIDE_SPRITE
        attack_gfx_prop LAND_SLIDE_SPRITE
        inc_anim_frames "land_slide_sprite", 0, 4
        tile_offset 24
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 307: WAVECANNON_BG1
        attack_gfx_prop WAVECANNON_BG1
        reuse_anim_frame GONER_BG1
        ; inc_anim_frames "wavecannon_bg1", 0
        tile_offset 92
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 308: SONIC_BOOM_SPRITE
        attack_gfx_prop SONIC_BOOM_SPRITE
        is_2bpp
        inc_anim_frames "sonic_boom_sprite", 0, 24
        tile_offset 46
        frame_size {4, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 309: EL_NINO_SPRITE
        attack_gfx_prop EL_NINO_SPRITE
        inc_anim_frames "el_nino_sprite", 0, 6
        tile_offset 192
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 310: EL_NINO_BG1
        attack_gfx_prop EL_NINO_BG1
        inc_anim_frames "el_nino_bg1", 0
        tile_offset 192
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 311: PLASMA_SPRITE
        attack_gfx_prop PLASMA_SPRITE
        inc_anim_frames "plasma_sprite", 0, 4
        tile_offset 212
        frame_size {2, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 312: CAVE_IN_SPRITE
        attack_gfx_prop CAVE_IN_SPRITE
        inc_anim_frames "cave_in_sprite", 0
        tile_offset 216
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 313: SNOWBALL_SPRITE
        attack_gfx_prop SNOWBALL_SPRITE
        inc_anim_frames "snowball_sprite", 0, 7
        tile_offset 234
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 314: SURGE_BG1
        attack_gfx_prop SURGE_BG1
        inc_anim_frames "surge_bg1", 0
        tile_offset 168
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 315: SURGE_BG3
        attack_gfx_prop SURGE_BG3
        is_2bpp
        inc_anim_frames "surge_bg3", 0
        tile_offset 2
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 316: SURGE_SPRITE
        attack_gfx_prop SURGE_SPRITE
        is_2bpp
        inc_anim_frames "surge_sprite", 0
        tile_offset 3
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 317: COKATRICE_SPRITE
        attack_gfx_prop COKATRICE_SPRITE
        inc_anim_frames "cokatrice_sprite", 0
        tile_offset 219
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 318: COKATRICE_BG1
        attack_gfx_prop COKATRICE_BG1
        is_2bpp
        inc_anim_frames "cokatrice_bg1", 0, 4
        tile_offset 43
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 319: WOMBAT_SPRITE
        attack_gfx_prop WOMBAT_SPRITE
        inc_anim_frames "wombat_sprite", 0, 2
        tile_offset 219
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 320: WOMBAT_BG1
        attack_gfx_prop WOMBAT_BG1
        is_2bpp
        inc_anim_frames "wombat_bg1", 0, 4
        tile_offset 43
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 321: WHUMP_SPRITE
        attack_gfx_prop WHUMP_SPRITE
        inc_anim_frames "whump_sprite", 0, 2
        tile_offset 219
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 322: WHUMP_BG1
        attack_gfx_prop WHUMP_BG1
        is_2bpp
        inc_anim_frames "whump_bg1", 0, 4
        tile_offset 43
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 323: LEAP_CMD_SPRITE
        attack_gfx_prop LEAP_CMD_SPRITE
        inc_anim_frames "leap_cmd_sprite", 0
        tile_offset 219
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 324: TAPIR_BG1
        attack_gfx_prop TAPIR_BG1
        inc_anim_frames "tapir_bg1", 0
        tile_offset 219
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 325: TAPIR_SPRITE
        attack_gfx_prop TAPIR_SPRITE
        is_2bpp
        inc_anim_frames "tapir_sprite", 0, 8
        tile_offset 10
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 326: POIS_FROG_BG1
        attack_gfx_prop POIS_FROG_BG1
        inc_anim_frames "pois_frog_bg1", 0, 3
        tile_offset 220
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 327: POIS_FROG_SPRITE
        attack_gfx_prop POIS_FROG_SPRITE
        inc_anim_frames "pois_frog_sprite", 0, 27
        tile_offset 8
        frame_size {4, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 328: ICE_RABBIT_BG1
        attack_gfx_prop ICE_RABBIT_BG1
        inc_anim_frames "ice_rabbit_bg1", 0, 2
        tile_offset 220
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 329: ICE_RABBIT_SPRITE
        attack_gfx_prop ICE_RABBIT_SPRITE
        is_2bpp
        inc_anim_frames "ice_rabbit_sprite", 0, 7
        tile_offset 9
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 330: LAGOMORPH_BG1
        attack_gfx_prop LAGOMORPH_BG1
        inc_anim_frames "lagomorph_bg1", 0, 2
        tile_offset 220
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 331: FIRE_BEAM_BG1
        attack_gfx_prop FIRE_BEAM_BG1
        inc_anim_frames "fire_beam_bg1", 0
        tile_offset 209
        frame_size {16, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 332: FIRE_BEAM_BG3
        attack_gfx_prop FIRE_BEAM_BG3
        is_2bpp
        inc_anim_frames "fire_beam_bg3", 0, 9
        tile_offset 17
        frame_size {16, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 333: FIRE_BEAM_SPRITE
        attack_gfx_prop FIRE_BEAM_SPRITE
        inc_anim_frames "fire_beam_sprite", 0, 6
        tile_offset 172
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 334: WILD_BEAR_SPRITE
        attack_gfx_prop WILD_BEAR_SPRITE
        inc_anim_frames "wild_bear_sprite", 0, 3
        tile_offset 218
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 335: WILD_BEAR_BG1
        attack_gfx_prop WILD_BEAR_BG1
        inc_anim_frames "wild_bear_bg1", 0
        tile_offset 86
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 336: KITTY_SPRITE
        attack_gfx_prop KITTY_SPRITE
        inc_anim_frames "kitty_sprite", 0, 9
        tile_offset 206
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 337: KITTY_BG1
        attack_gfx_prop KITTY_BG1
        inc_anim_frames "kitty_bg1", 0, 5
        tile_offset 219
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 338: SNARE_BG1
        attack_gfx_prop SNARE_BG1
        inc_anim_frames "snare_bg1", 0
        tile_offset 187
        frame_size {8, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 339: CURA_SPRITE
        attack_gfx_prop CURA_SPRITE
        is_2bpp
        inc_anim_frames "cura_sprite", 0, 14
        tile_offset 9
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 340: BOLT_BEAM_BG1
        attack_gfx_prop BOLT_BEAM_BG1
        inc_anim_frames "bolt_beam_bg1", 0, 6
        tile_offset 150
        frame_size {16, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 341: BOLT_BEAM_BG3
        attack_gfx_prop BOLT_BEAM_BG3
        is_2bpp
        inc_anim_frames "bolt_beam_bg3", 0
        tile_offset 17
        frame_size {16, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 342: BOLT_BEAM_SPRITE
        attack_gfx_prop BOLT_BEAM_SPRITE
        inc_anim_frames "bolt_beam_sprite", 0, 6
        tile_offset 172
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 343: ICE_BEAM_BG1
        attack_gfx_prop ICE_BEAM_BG1
        inc_anim_frames "ice_beam_bg1", 0
        tile_offset 168
        frame_size {16, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 344: BIO_BLAST_BG1
        attack_gfx_prop BIO_BLAST_BG1
        inc_anim_frames "bio_blast_bg1", 0
        tile_offset 79
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 345: ATTACK_ANIM_SCRIPT_345
        attack_gfx_prop ATTACK_ANIM_SCRIPT_345
        inc_anim_frames "attack_anim_script_345", 0, 7
        tile_offset 232
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 346: GRAV_BOMB_SPRITE
        attack_gfx_prop GRAV_BOMB_SPRITE
        inc_anim_frames "grav_bomb_sprite", 0, 13
        tile_offset 231
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 347: GRAV_BOMB_BG1
        attack_gfx_prop GRAV_BOMB_BG1
        inc_anim_frames "grav_bomb_bg1", 0, 12
        tile_offset 224
        frame_size {5, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 348: CONFUSER_BG3
        attack_gfx_prop CONFUSER_BG3
        is_2bpp
        inc_anim_frames "confuser_bg3", 0
        tile_offset 28
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 349: CONFUSER_BG1
        attack_gfx_prop CONFUSER_BG1
        inc_anim_frames "confuser_bg1", 0
        tile_offset 28
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 350: XFER_SPRITE
        attack_gfx_prop XFER_SPRITE
        inc_anim_frames "xfer_sprite", 0, 3
        tile_offset 167
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; these 3 frames have terminators even though they are never re-used
; this is the only place this occurs

; 351: XFER_BG3
        attack_gfx_prop XFER_BG3
        is_2bpp
        frame_terminator
        labeled_anim_frame XFER_BG3_FRAME_0, "xfer_bg3", 0
        labeled_anim_frame XFER_BG3_FRAME_1, "xfer_bg3", 1
        labeled_anim_frame XFER_BG3_FRAME_2, "xfer_bg3", 2
        tile_offset 5
        frame_size {8, 16}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 352: EXPLODER_SPRITE
        attack_gfx_prop EXPLODER_SPRITE
        inc_anim_frames "exploder_sprite", 0, 8
        tile_offset 234
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 353: EXPLODER_BG1
        attack_gfx_prop EXPLODER_BG1
        inc_anim_frames "exploder_bg1", 0, 5
        tile_offset 96
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 354: FIRE_BALL_SPRITE
        attack_gfx_prop FIRE_BALL_SPRITE
        inc_anim_frames "fire_ball_sprite", 0, 8
        tile_offset 16
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 355: ATOMIC_RAY_SPRITE
        attack_gfx_prop ATOMIC_RAY_SPRITE
        inc_anim_frames "atomic_ray_sprite", 0, 9
        tile_offset 206
        frame_size {4, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 356: ATOMIC_RAY_BG1
        attack_gfx_prop ATOMIC_RAY_BG1
        inc_anim_frames "atomic_ray_bg1", 0, 15
        tile_offset 206
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 357: TEK_LASER_BG1
        attack_gfx_prop TEK_LASER_BG1
        is_2bpp
        inc_anim_frames "tek_laser_bg1", 0, 10
        tile_offset 45
        frame_size {16, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 358: TEK_LASER_SPRITE
        attack_gfx_prop TEK_LASER_SPRITE
        inc_anim_frames "tek_laser_sprite", 0, 21
        tile_offset 206
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 359: DIFFUSER_SPRITE
        attack_gfx_prop DIFFUSER_SPRITE
        inc_anim_frames "diffuser_sprite", 0, 4
        tile_offset 206
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 360: DIFFUSER_BG1
        attack_gfx_prop DIFFUSER_BG1
        inc_anim_frames "diffuser_bg1", 0, 12
        tile_offset 169
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 361: DIFFUSER_BG3
        attack_gfx_prop DIFFUSER_BG3
        is_2bpp
        inc_anim_frames "diffuser_bg3", 0, 3
        tile_offset 13
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 362: SNOWSTORM_SPRITE
        attack_gfx_prop SNOWSTORM_SPRITE
        inc_anim_frames "snowstorm_sprite", 0, 21
        tile_offset 173
        frame_size {7, 7}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 363: SNOWSTORM_BG1
        attack_gfx_prop SNOWSTORM_BG1
        reuse_anim_frame SHIVA_BG1
        ; inc_anim_frames "snowstorm_bg1", 0
        tile_offset 85
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 364: FLASH_RAIN_BG1
        attack_gfx_prop FLASH_RAIN_BG1
        reuse_anim_frame REMEDY_BG1
        ; inc_anim_frames "flash_rain_bg1", 0
        tile_offset 86
        frame_size {16, 16}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 365: FLASH_RAIN_BG3
        attack_gfx_prop FLASH_RAIN_BG3
        is_2bpp
        inc_anim_frames "flash_rain_bg3", 0, 4
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 366: WALLCHANGE_SPRITE
        attack_gfx_prop WALLCHANGE_SPRITE
        inc_anim_frames "wallchange_sprite", 0
        tile_offset 234
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 367: ESCAPE_SPRITE
        attack_gfx_prop ESCAPE_SPRITE
        inc_anim_frames "escape_sprite", 0
        tile_offset 234
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 368: DREAD_SPRITE
        attack_gfx_prop DREAD_SPRITE
        inc_anim_frames "dread_sprite", 0, 11
        tile_offset 206
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 369: IMP_SONG_SPRITE
        attack_gfx_prop IMP_SONG_SPRITE
        inc_anim_frames "imp_song_sprite", 0, 14
        tile_offset 6
        frame_size {6, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 370: IMP_SONG_BG1
        attack_gfx_prop IMP_SONG_BG1
        is_2bpp
        reuse_anim_frame SIREN_BG3
        ; inc_anim_frames "imp_song_bg1", 0
        tile_offset 91
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 371: CLEAR_BG3
        attack_gfx_prop CLEAR_BG3
        is_2bpp
        inc_anim_frames "clear_bg3", 0
        tile_offset 92
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 372: VIRITE_SPRITE
        attack_gfx_prop VIRITE_SPRITE
        inc_anim_frames "virite_sprite", 0, 6
        tile_offset 6
        frame_size {4, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 373: CHOKESMOKE_BG1
        attack_gfx_prop CHOKESMOKE_BG1
        inc_anim_frames "chokesmoke_bg1", 0, 12
        tile_offset 118
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 374: SCHILLER_SPRITE
        attack_gfx_prop SCHILLER_SPRITE
        inc_anim_frames "schiller_sprite", 0
        tile_offset 6
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 375: LULLABY_SPRITE
        attack_gfx_prop LULLABY_SPRITE
        inc_anim_frames "lullaby_sprite", 0
        tile_offset 27
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 376: MEGAZERK_BG1
        attack_gfx_prop MEGAZERK_BG1
        inc_anim_frames "megazerk_bg1", 0
        tile_offset 206
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 377: SLIMER_BG1
        attack_gfx_prop SLIMER_BG1
        inc_anim_frames "slimer_bg1", 0
        tile_offset 57
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 378: DELTA_HIT_SPRITE
        attack_gfx_prop DELTA_HIT_SPRITE
        inc_anim_frames "delta_hit_sprite", 0, 5
        tile_offset 206
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 379: DELTA_HIT_BG1
        attack_gfx_prop DELTA_HIT_BG1
        inc_anim_frames "delta_hit_bg1", 0
        tile_offset 209
        frame_size {8, 8}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 380: RUN_AWAY_SPRITE
        attack_gfx_prop RUN_AWAY_SPRITE
        inc_anim_frames "run_away_sprite", 0
        tile_offset 33
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 381: BLASTER_SPRITE
        attack_gfx_prop BLASTER_SPRITE
        inc_anim_frames "blaster_sprite", 0, 4
        tile_offset 244
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 382: CONDEMNED_BG1
        attack_gfx_prop CONDEMNED_BG1
        inc_anim_frames "condemned_bg1", 0
        tile_offset 0
        frame_size {4, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 383: CONDEMNED_BG3
        attack_gfx_prop CONDEMNED_BG3
        is_2bpp
        inc_anim_frames "condemned_bg3", 0
        tile_offset 28
        frame_size {4, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 384: CLEANSWEEP_BG1
        attack_gfx_prop CLEANSWEEP_BG1
        reuse_anim_frame BISMARK_BG1_FRAME_0
        reuse_anim_frame BISMARK_BG1_FRAME_1
        reuse_anim_frame BISMARK_BG1_FRAME_2
        reuse_anim_frame BISMARK_BG1_FRAME_3
        reuse_anim_frame BISMARK_BG1_FRAME_4
        reuse_anim_frame BISMARK_BG1_FRAME_5
        reuse_anim_frame BISMARK_BG1_FRAME_6
        reuse_anim_frame BISMARK_BG1_FRAME_7
        reuse_anim_frame BISMARK_BG1_FRAME_8
        reuse_anim_frame BISMARK_BG1_FRAME_9
        reuse_anim_frame BISMARK_BG1_FRAME_10
        inc_anim_frames "cleansweep_bg1", 11, 15
        tile_offset 192
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 385: WAVECANNON_SPRITE
        attack_gfx_prop WAVECANNON_SPRITE
        inc_anim_frames "wavecannon_sprite", 0, 9
        tile_offset 234
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 386: ATTACK_ANIM_SCRIPT_386
        attack_gfx_prop ATTACK_ANIM_SCRIPT_386
        is_2bpp
        inc_anim_frames "attack_anim_script_386", 0, 11
        tile_offset 8
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 387: TRAIN_BG1
        attack_gfx_prop TRAIN_BG1
        reuse_anim_frame GRANDTRAIN_BG1
        ; inc_anim_frames "train_bg1", 0
        tile_offset 69
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 388: TRAIN_BG3
        attack_gfx_prop TRAIN_BG3
        is_2bpp
        reuse_anim_frame REGEN_BG3
        ; inc_anim_frames "train_bg3", 0
        tile_offset 60
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 389: L5_DOOM_SPRITE
        attack_gfx_prop L5_DOOM_SPRITE
        inc_anim_frames "l5_doom_sprite", 0, 8
        tile_offset 277
        frame_size {2, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 390: L4_FLARE_SPRITE
        attack_gfx_prop L4_FLARE_SPRITE
        inc_anim_frames "l4_flare_sprite", 0, 27
        tile_offset 171
        frame_size {11, 11}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 391: L4_FLARE_BG1
        attack_gfx_prop L4_FLARE_BG1
        inc_anim_frames "l4_flare_bg1", 0, 16
        tile_offset 171
        frame_size {11, 11}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 392: BLOW_FISH_SPRITE
        attack_gfx_prop BLOW_FISH_SPRITE
        inc_anim_frames "blow_fish_sprite", 0, 2
        tile_offset 171
        frame_size {2, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 393: PEARL_LORE_SPRITE
        attack_gfx_prop PEARL_LORE_SPRITE
        inc_anim_frames "pearl_lore_sprite", 0, 5
        tile_offset 231
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 394: PEARL_LORE_BG1
        attack_gfx_prop PEARL_LORE_BG1
        inc_anim_frames "pearl_lore_bg1", 0, 14
        tile_offset 172
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 395: STEP_MINE_SPRITE
        attack_gfx_prop STEP_MINE_SPRITE
        inc_anim_frames "step_mine_sprite", 0, 5
        tile_offset 244
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 396: TEKMISSILE_SPRITE
        attack_gfx_prop TEKMISSILE_SPRITE
        inc_anim_frames "tekmissile_sprite", 0, 5
        tile_offset 10
        frame_size {2, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 397: AERO_BG1
        attack_gfx_prop AERO_BG1
        inc_anim_frames "aero_bg1", 0
        tile_offset 57
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 398: SLOW_BG3
        attack_gfx_prop SLOW_BG3
        is_2bpp
        reuse_anim_frame HASTE_BG3
        ; inc_anim_frames "slow_bg3", 0
        tile_offset 60
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 399: AQUA_RAKE_BG1
        attack_gfx_prop AQUA_RAKE_BG1
        inc_anim_frames "aqua_rake_bg1", 0, 15
        tile_offset 192
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 400: L4_FLARE_EXTRA
        attack_gfx_prop L4_FLARE_EXTRA
        inc_anim_frames "l4_flare_extra", 0
        tile_offset 171
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 401: AERO_BG3
        attack_gfx_prop AERO_BG3
        is_2bpp
        inc_anim_frames "aero_bg3", 0
        tile_offset 26
        frame_size {8, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 402: RIPPLER_SPRITE
        attack_gfx_prop RIPPLER_SPRITE
        inc_anim_frames "rippler_sprite", 0, 5
        tile_offset 244
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 403: RIPPLER_BG1
        attack_gfx_prop RIPPLER_BG1
        inc_anim_frames "rippler_bg1", 0
        tile_offset 228
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 404: STONE_SPRITE
        attack_gfx_prop STONE_SPRITE
        inc_anim_frames "stone_sprite", 0
        tile_offset 24
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 405: STONE_BG1
        attack_gfx_prop STONE_BG1
        is_2bpp
        inc_anim_frames "stone_bg1", 0, 4
        tile_offset 43
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 406: ENTWINE_SPRITE
        attack_gfx_prop ENTWINE_SPRITE
        is_2bpp
        inc_anim_frames "entwine_sprite", 0, 19
        tile_offset 46
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 407: CYCLONIC_SPRITE
        attack_gfx_prop CYCLONIC_SPRITE
        inc_anim_frames "cyclonic_sprite", 0, 4
        tile_offset 98
        frame_size {2, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 408: CYCLONIC_BG1
        attack_gfx_prop CYCLONIC_BG1
        inc_anim_frames "cyclonic_bg1", 0
        tile_offset 241
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 409: DISCHORD_SPRITE
        attack_gfx_prop DISCHORD_SPRITE
        inc_anim_frames "dischord_sprite", 0
        tile_offset 228
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 410: R_POLARITY_BG1
        attack_gfx_prop R_POLARITY_BG1
        inc_anim_frames "r_polarity_bg1", 0
        tile_offset 228
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 411: R_POLARITY_SPRITE
        attack_gfx_prop R_POLARITY_SPRITE
        inc_anim_frames "r_polarity_sprite", 0
        tile_offset 228
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 412: PEP_UP_BG1
        attack_gfx_prop PEP_UP_BG1
        inc_anim_frames "pep_up_bg1", 0
        tile_offset 228
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 413: NET_SPRITE
        attack_gfx_prop NET_SPRITE
        inc_anim_frames "net_sprite", 0, 4
        tile_offset 241
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 414: WHITE_WIND_BG1
        attack_gfx_prop WHITE_WIND_BG1
        inc_anim_frames "white_wind_bg1", 0
        tile_offset 171
        frame_size {16, 16}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 415: QUASAR_SPRITE
        attack_gfx_prop QUASAR_SPRITE
        inc_anim_frames "quasar_sprite", 0, 29
        tile_offset 24
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 416: QUASAR_BG1
        attack_gfx_prop QUASAR_BG1
        inc_anim_frames "quasar_bg1", 0
        tile_offset 201
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 417: QUASAR_BG3
        attack_gfx_prop QUASAR_BG3
        is_2bpp
        inc_anim_frames "quasar_bg3", 0
        tile_offset 28
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 418: GONER_BG1
        attack_gfx_prop GONER_BG1
        frame_terminator
        labeled_anim_frame GONER_BG1, "goner_bg1", 0
        tile_offset 92
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 419: GONER_BG3
        attack_gfx_prop GONER_BG3
        is_2bpp
        inc_anim_frames "goner_bg3", 0, 8
        tile_offset 96
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 420: FLARE_STAR_SPRITE
        attack_gfx_prop FLARE_STAR_SPRITE
        inc_anim_frames "flare_star_sprite", 0, 21
        tile_offset 206
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 421: FLARE_STAR_BG1
        attack_gfx_prop FLARE_STAR_BG1
        inc_anim_frames "flare_star_bg1", 0
        tile_offset 28
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 422: FLARE_STAR_BG3
        attack_gfx_prop FLARE_STAR_BG3
        is_2bpp
        reuse_anim_frame METEOR_BG3
        ; inc_anim_frames "flare_star_bg3", 0
        tile_offset 53
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 423: AERO_SPRITE
        attack_gfx_prop AERO_SPRITE
        inc_anim_frames "aero_sprite", 0, 4
        tile_offset 98
        frame_size {2, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 424: ATTACK_ANIM_SCRIPT_424
        attack_gfx_prop ATTACK_ANIM_SCRIPT_424
        inc_anim_frames "attack_anim_script_424", 0
        tile_offset 24
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 425: STEP_FORWARD_MAGITEK_SPRITE
        attack_gfx_prop STEP_FORWARD_MAGITEK_SPRITE
        inc_anim_frames "step_forward_magitek_sprite", 0
        tile_offset 24
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 426: MIND_BLAST_BG1
        attack_gfx_prop MIND_BLAST_BG1
        inc_anim_frames "mind_blast_bg1", 0
        tile_offset 154
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 427: MIND_BLAST_BG3
        attack_gfx_prop MIND_BLAST_BG3
        inc_anim_frames "mind_blast_bg3", 0
        tile_offset 154
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 428: S_CROSS_SPRITE
        attack_gfx_prop S_CROSS_SPRITE
        inc_anim_frames "s_cross_sprite", 0, 5
        tile_offset 234
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 429: S_CROSS_BG1
        attack_gfx_prop S_CROSS_BG1
        inc_anim_frames "s_cross_bg1", 0
        tile_offset 234
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 430: TERRA_TRITOCH_SPRITE
        attack_gfx_prop TERRA_TRITOCH_SPRITE
        inc_anim_frames "terra_tritoch_sprite", 0, 8
        tile_offset 234
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 431: TERRA_TRITOCH_BG1
        attack_gfx_prop TERRA_TRITOCH_BG1
        inc_anim_frames "terra_tritoch_bg1", 0
        tile_offset 259
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 432: TERRA_TRITOCH_BG3
        attack_gfx_prop TERRA_TRITOCH_BG3
        is_2bpp
        inc_anim_frames "terra_tritoch_bg3", 0, 9
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 433: FORCEFIELD_BG3
        attack_gfx_prop FORCEFIELD_BG3
        is_2bpp
        reuse_anim_frame AURABOLT_BG3
        ; inc_anim_frames "forcefield_bg3", 0
        tile_offset 57
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 434: BIG_GUARD_SPRITE
        attack_gfx_prop BIG_GUARD_SPRITE
        is_2bpp
        inc_anim_frames "big_guard_sprite", 0, 11
        tile_offset 8
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 435: BIG_GUARD_BG1
        attack_gfx_prop BIG_GUARD_BG1
        inc_anim_frames "big_guard_bg1", 0
        tile_offset 73
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 436: DISASTER_SPRITE
        attack_gfx_prop DISASTER_SPRITE
        inc_anim_frames "disaster_sprite", 0
        tile_offset 0
        frame_size {2, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 437: DISASTER_BG1
        attack_gfx_prop DISASTER_BG1
        inc_anim_frames "disaster_bg1", 0
        tile_offset 0
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 438: OVERCAST_SPRITE
        attack_gfx_prop OVERCAST_SPRITE
        inc_anim_frames "overcast_sprite", 0, 11
        tile_offset 12
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 439: OVERCAST_BG1
        attack_gfx_prop OVERCAST_BG1
        inc_anim_frames "overcast_bg1", 0
        tile_offset 12
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 440: ABSOLUTE0_BG1
        attack_gfx_prop ABSOLUTE0_BG1
        inc_anim_frames "absolute0_bg1", 0
        tile_offset 177
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 441: FIFTY_GS_SPRITE
        attack_gfx_prop FIFTY_GS_SPRITE
        inc_anim_frames "fifty_gs_sprite", 0
        tile_offset 224
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 442: FIFTY_GS_BG1
        attack_gfx_prop FIFTY_GS_BG1
        inc_anim_frames "fifty_gs_bg1", 0
        tile_offset 224
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 443: MAGNITUDE8_SPRITE
        attack_gfx_prop MAGNITUDE8_SPRITE
        is_2bpp
        inc_anim_frames "magnitude8_sprite", 0
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 444: BLIZZARD_FIST_BG1
        attack_gfx_prop BLIZZARD_FIST_BG1
        reuse_anim_frame SHIVA_BG1
        ; inc_anim_frames "blizzard_fist_bg1", 0
        tile_offset 85
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 445: BLIZZARD_FIST_BG3
        attack_gfx_prop BLIZZARD_FIST_BG3
        is_2bpp
        inc_anim_frames "blizzard_fist_bg3", 0
        tile_offset 28
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 446: MUTE_SPRITE
        attack_gfx_prop MUTE_SPRITE
        inc_anim_frames "mute_sprite", 0, 5
        tile_offset 6
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 447: MUTE_BG1
        attack_gfx_prop MUTE_BG1
        inc_anim_frames "mute_bg1", 0, 2
        tile_offset 2
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 448: HEART_BURN_SPRITE
        attack_gfx_prop HEART_BURN_SPRITE
        inc_anim_frames "heart_burn_sprite", 0, 11
        tile_offset 124
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 449: ATTACK_ANIM_SCRIPT_449
        attack_gfx_prop ATTACK_ANIM_SCRIPT_449
        inc_anim_frames "attack_anim_script_449", 0
        tile_offset 212
        frame_size {5, 11}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 450: METEO_BG3
        attack_gfx_prop METEO_BG3
        is_2bpp
        inc_anim_frames "meteo_bg3", 0
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 451: LOVE_TOKEN_SPRITE
        attack_gfx_prop LOVE_TOKEN_SPRITE
        inc_anim_frames "love_token_sprite", 0, 10
        tile_offset 250
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 452: TENTACLE_SPRITE
        attack_gfx_prop TENTACLE_SPRITE
        inc_anim_frames "tentacle_sprite", 0
        tile_offset 256
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 453: METEO_SPRITE
        attack_gfx_prop METEO_SPRITE
        inc_anim_frames "meteo_sprite", 0, 6
        tile_offset 234
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 454: SHADOWFANG_BG1
        attack_gfx_prop SHADOWFANG_BG1
        is_2bpp
        inc_anim_frames "shadowfang_bg1", 0, 15
        tile_offset 51
        frame_size {6, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 455: X_METEO_BG1
        attack_gfx_prop X_METEO_BG1
        inc_anim_frames "x_meteo_bg1", 0
        tile_offset 24
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 456: ATTACK_ANIM_SCRIPT_456
        attack_gfx_prop ATTACK_ANIM_SCRIPT_456
        inc_anim_frames "attack_anim_script_456", 0, 3
        tile_offset 50
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 457: RIOT_BLADE_SPRITE
        attack_gfx_prop RIOT_BLADE_SPRITE
        is_2bpp
        inc_anim_frames "riot_blade_sprite", 0, 6
        tile_offset 32
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 458: ROYALSHOCK_BG1
        attack_gfx_prop ROYALSHOCK_BG1
        is_2bpp
        inc_anim_frames "royalshock_bg1", 0, 10
        tile_offset 54
        frame_size {2, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 459: STAR_PRISM_SPRITE
        attack_gfx_prop STAR_PRISM_SPRITE
        is_2bpp
        inc_anim_frames "star_prism_sprite", 0, 5
        tile_offset 8
        frame_size {1, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 460: TIGERBREAK_BG1
        attack_gfx_prop TIGERBREAK_BG1
        inc_anim_frames "tigerbreak_bg1", 0
        tile_offset 59
        frame_size {4, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 461: BACK_BLADE_BG3
        attack_gfx_prop BACK_BLADE_BG3
        is_2bpp
        inc_anim_frames "back_blade_bg3", 0, 8
        tile_offset 57
        frame_size {6, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 462: TERRA_TRITOCH_ALT_BG1
        attack_gfx_prop TERRA_TRITOCH_ALT_BG1
        inc_anim_frames "terra_tritoch_alt_bg1", 0
        tile_offset 259
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 463: DISPATCH_SPRITE
        attack_gfx_prop DISPATCH_SPRITE
        inc_anim_frames "dispatch_sprite", 0, 4
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 464: RETORT_SPRITE
        attack_gfx_prop RETORT_SPRITE
        inc_anim_frames "retort_sprite", 0, 4
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 465: SLASH_SPRITE
        attack_gfx_prop SLASH_SPRITE
        inc_anim_frames "slash_sprite", 0, 4
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 466: SLASH_BG3
        attack_gfx_prop SLASH_BG3
        is_2bpp
        inc_anim_frames "slash_bg3", 0
        tile_offset 59
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 467: QUADRA_SLAM_SPRITE
        attack_gfx_prop QUADRA_SLAM_SPRITE
        inc_anim_frames "quadra_slam_sprite", 0, 8
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 468: UNUSED_BUSHIDO_SPRITE
        attack_gfx_prop UNUSED_BUSHIDO_SPRITE
        inc_anim_frames "unused_bushido_sprite", 0, 8
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 469: UNUSED_BUSHIDO_BG1
        attack_gfx_prop UNUSED_BUSHIDO_BG1
        reuse_anim_frame AIR_BLADE_BG1
        ; inc_anim_frames "unused_bushido_bg1", 0
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 470: STUNNER_SPRITE
        attack_gfx_prop STUNNER_SPRITE
        inc_anim_frames "stunner_sprite", 0, 10
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 471: EMPOWERER_BG1
        attack_gfx_prop EMPOWERER_BG1
        inc_anim_frames "empowerer_bg1", 0
        tile_offset 50
        frame_size {4, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 472: EMPOWERER_SPRITE
        attack_gfx_prop EMPOWERER_SPRITE
        inc_anim_frames "empowerer_sprite", 0, 4
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 473: CLEAVE_SPRITE
        attack_gfx_prop CLEAVE_SPRITE
        inc_anim_frames "cleave_sprite", 0, 7
        tile_offset 50
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 474: STAR_PRISM_BG1
        attack_gfx_prop STAR_PRISM_BG1
        is_2bpp
        inc_anim_frames "star_prism_bg1", 0
        tile_offset 8
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 475: TIGERBREAK_SPRITE
        attack_gfx_prop TIGERBREAK_SPRITE
        inc_anim_frames "tigerbreak_sprite", 0
        tile_offset 320
        frame_size {4, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 476: SABRESOUL_BG1
        attack_gfx_prop SABRESOUL_BG1
        inc_anim_frames "sabresoul_bg1", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 477: SPIN_EDGE_SPRITE
        attack_gfx_prop SPIN_EDGE_SPRITE
        inc_anim_frames "spin_edge_sprite", 0, 3
        tile_offset 133
        frame_size {3, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 478: MIRAGER_SPRITE
        attack_gfx_prop MIRAGER_SPRITE
        inc_anim_frames "mirager_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 479: MIRAGER_BG1
        attack_gfx_prop MIRAGER_BG1
        inc_anim_frames "mirager_bg1", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 480: WILD_FANG_SPRITE
        attack_gfx_prop WILD_FANG_SPRITE
        inc_anim_frames "wild_fang_sprite", 0, 5
        tile_offset 215
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 481: JUMP_CMD_SPRITE
        attack_gfx_prop JUMP_CMD_SPRITE
        inc_anim_frames "jump_cmd_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 482: SHRAPNEL_SPRITE
        attack_gfx_prop SHRAPNEL_SPRITE
        inc_anim_frames "shrapnel_sprite", 0, 4
        tile_offset 153
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 483: SHRAPNEL_BG1
        attack_gfx_prop SHRAPNEL_BG1
        is_2bpp
        inc_anim_frames "shrapnel_bg1", 0, 13
        tile_offset 40
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 484: TAKEDOWN_SPRITE
        attack_gfx_prop TAKEDOWN_SPRITE
        inc_anim_frames "takedown_sprite", 0, 3
        tile_offset 215
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 485: TAKEDOWN_BG1
        attack_gfx_prop TAKEDOWN_BG1
        is_2bpp
        inc_anim_frames "takedown_bg1", 0, 4
        tile_offset 43
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 486: CHARM_SPRITE
        attack_gfx_prop CHARM_SPRITE
        inc_anim_frames "charm_sprite", 0, 4
        tile_offset 164
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 487: EVIL_TOOT_SPRITE
        attack_gfx_prop EVIL_TOOT_SPRITE
        inc_anim_frames "evil_toot_sprite", 0, 3
        tile_offset 4
        frame_size {6, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 488: STRAY_SPRITE
        attack_gfx_prop STRAY_SPRITE
        is_2bpp
        inc_anim_frames "stray_sprite", 0, 14
        tile_offset 9
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 489: STRAY_BG1
        attack_gfx_prop STRAY_BG1
        is_2bpp
        inc_anim_frames "stray_bg1", 0
        tile_offset 9
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 490: GOLEM_SPRITE
        attack_gfx_prop GOLEM_SPRITE
        inc_anim_frames "golem_sprite", 0, 8
        tile_offset 2
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 491: GOLEM_BG1
        attack_gfx_prop GOLEM_BG1
        inc_anim_frames "golem_bg1", 0
        tile_offset 2
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 492: RAGNAROK_SPRITE
        attack_gfx_prop RAGNAROK_SPRITE
        inc_anim_frames "ragnarok_sprite", 0, 2
        tile_offset 211
        frame_size {1, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 493: RAGNAROK_BG3
        attack_gfx_prop RAGNAROK_BG3
        is_2bpp
        inc_anim_frames "ragnarok_bg3", 0, 9
        tile_offset 13
        frame_size {10, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 494: RAGNAROK_BG1
        attack_gfx_prop RAGNAROK_BG1
        inc_anim_frames "ragnarok_bg1", 0
        tile_offset 211
        frame_size {5, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 495: RAIDEN_BG3
        attack_gfx_prop RAIDEN_BG3
        is_2bpp
        inc_anim_frames "raiden_bg3", 0, 7
        tile_offset 88
        frame_size {12, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 496: TRITOCH_BG1
        attack_gfx_prop TRITOCH_BG1
        inc_anim_frames "tritoch_bg1", 0, 14
        tile_offset 172
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 497: TRITOCH_BG3
        attack_gfx_prop TRITOCH_BG3
        is_2bpp
        inc_anim_frames "tritoch_bg3", 0, 9
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 498: TRITOCH_SPRITE
        attack_gfx_prop TRITOCH_SPRITE
        inc_anim_frames "tritoch_sprite", 0
        tile_offset 172
        frame_size {5, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 499: PHANTOM_BG1
        attack_gfx_prop PHANTOM_BG1
        inc_anim_frames "phantom_bg1", 0
        tile_offset 172
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 500: FIRE_SKEAN_BG1
        attack_gfx_prop FIRE_SKEAN_BG1
        inc_anim_frames "fire_skean_bg1", 0, 13
        tile_offset 3
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 501: WATER_EDGE_SPRITE
        attack_gfx_prop WATER_EDGE_SPRITE
        inc_anim_frames "water_edge_sprite", 0
        tile_offset 252
        frame_size {16, 9}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 502: WATER_EDGE_BG1
        attack_gfx_prop WATER_EDGE_BG1
        inc_anim_frames "water_edge_bg1", 0
        tile_offset 252
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 503: BOLT_EDGE_BG1
        attack_gfx_prop BOLT_EDGE_BG1
        is_2bpp
        inc_anim_frames "bolt_edge_bg1", 0, 9
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 504: SHADOW_EDGE_SPRITE
        attack_gfx_prop SHADOW_EDGE_SPRITE
        is_2bpp
        inc_anim_frames "shadow_edge_sprite", 0, 4
        tile_offset 32
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 505: BOLT_EDGE_BG3
        attack_gfx_prop BOLT_EDGE_BG3
        is_2bpp
        inc_anim_frames "bolt_edge_bg3", 0, 9
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 506: INVIZ_EDGE_BG1
        attack_gfx_prop INVIZ_EDGE_BG1
        is_2bpp
        inc_anim_frames "inviz_edge_bg1", 0, 3
        tile_offset 92
        frame_size {11, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 507: TONIC_SPRITE
        attack_gfx_prop TONIC_SPRITE
        inc_anim_frames "tonic_sprite", 0, 7
        tile_offset 266
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 508: POTION_SPRITE
        attack_gfx_prop POTION_SPRITE
        inc_anim_frames "potion_sprite", 0, 7
        tile_offset 266
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 509: X_POTION_SPRITE
        attack_gfx_prop X_POTION_SPRITE
        inc_anim_frames "x_potion_sprite", 0, 8
        tile_offset 265
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 510: ELIXIR_SPRITE
        attack_gfx_prop ELIXIR_SPRITE
        inc_anim_frames "elixir_sprite", 0, 8
        tile_offset 265
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 511: FENIX_DOWN_SPRITE
        attack_gfx_prop FENIX_DOWN_SPRITE
        inc_anim_frames "fenix_down_sprite", 0, 9
        tile_offset 160
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 512: ANTIDOTE_SPRITE
        attack_gfx_prop ANTIDOTE_SPRITE
        inc_anim_frames "antidote_sprite", 0, 6
        tile_offset 2
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 513: GREEN_CHERRY_SPRITE
        attack_gfx_prop GREEN_CHERRY_SPRITE
        inc_anim_frames "green_cherry_sprite", 0, 8
        tile_offset 267
        frame_size {2, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 514: REMEDY_ITEM_SPRITE
        attack_gfx_prop REMEDY_ITEM_SPRITE
        inc_anim_frames "remedy_item_sprite", 0, 4
        tile_offset 167
        frame_size {1, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 515: EYEDROP_SPRITE
        attack_gfx_prop EYEDROP_SPRITE
        inc_anim_frames "eyedrop_sprite", 0, 4
        tile_offset 239
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 516: ECHO_SCREEN_SPRITE
        attack_gfx_prop ECHO_SCREEN_SPRITE
        inc_anim_frames "echo_screen_sprite", 0, 6
        tile_offset 6
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 517: SMOKE_BOMB_SPRITE
        attack_gfx_prop SMOKE_BOMB_SPRITE
        inc_anim_frames "smoke_bomb_sprite", 0, 6
        tile_offset 6
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 518: MEGALIXIR_SPRITE
        attack_gfx_prop MEGALIXIR_SPRITE
        inc_anim_frames "megalixir_sprite", 0, 8
        tile_offset 265
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 519: X_POTION_BG3
        attack_gfx_prop X_POTION_BG3
        is_2bpp
        inc_anim_frames "x_potion_bg3", 0
        tile_offset 4
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 520: N_CROSS_BG3
        attack_gfx_prop N_CROSS_BG3
        is_2bpp
        inc_anim_frames "n_cross_bg3", 0
        tile_offset 4
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 521: SNEEZE_SPRITE
        attack_gfx_prop SNEEZE_SPRITE
        inc_anim_frames "sneeze_sprite", 0
        tile_offset 83
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 522: COLD_DUST_SPRITE
        attack_gfx_prop COLD_DUST_SPRITE
        inc_anim_frames "cold_dust_sprite", 0, 8
        tile_offset 160
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 523: COLD_DUST_BG1
        attack_gfx_prop COLD_DUST_BG1
        inc_anim_frames "cold_dust_bg1", 0, 6
        tile_offset 164
        frame_size {6, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 524: HYPERDRIVE_SPRITE
        attack_gfx_prop HYPERDRIVE_SPRITE
        inc_anim_frames "hyperdrive_sprite", 0, 7
        tile_offset 275
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 525: HYPERDRIVE_BG1
        attack_gfx_prop HYPERDRIVE_BG1
        is_2bpp
        reuse_anim_frame AURABOLT_BG3
        ; inc_anim_frames "hyperdrive_bg1", 0
        tile_offset 13
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 526: SUPER_BALL_SPRITE
        attack_gfx_prop SUPER_BALL_SPRITE
        inc_anim_frames "super_ball_sprite", 0, 3
        tile_offset 262
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 527: PHANTASM_SPRITE
        attack_gfx_prop PHANTASM_SPRITE
        inc_anim_frames "phantasm_sprite", 0, 11
        tile_offset 147
        frame_size {7, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 528: PHANTASM_BG3
        attack_gfx_prop PHANTASM_BG3
        is_2bpp
        inc_anim_frames "phantasm_bg3", 0, 2
        tile_offset 88
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 529: SHOCK_WAVE_SPRITE
        attack_gfx_prop SHOCK_WAVE_SPRITE
        inc_anim_frames "shock_wave_sprite", 0, 7
        tile_offset 140
        frame_size {8, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 530: SHOCK_WAVE_BG1
        attack_gfx_prop SHOCK_WAVE_BG1
        inc_anim_frames "shock_wave_bg1", 0, 8
        tile_offset 142
        frame_size {7, 6}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 531: SOUL_OUT_SPRITE
        attack_gfx_prop SOUL_OUT_SPRITE
        is_2bpp
        inc_anim_frames "soul_out_sprite", 0, 4
        tile_offset 92
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 532: SEIZE_SPRITE
        attack_gfx_prop SEIZE_SPRITE
        is_2bpp
        inc_anim_frames "seize_sprite", 0, 14
        tile_offset 45
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 533: ZINGER_BG1
        attack_gfx_prop ZINGER_BG1
        inc_anim_frames "zinger_bg1", 0
        tile_offset 167
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 534: SOUL_OUT_BG1
        attack_gfx_prop SOUL_OUT_BG1
        is_2bpp
        inc_anim_frames "soul_out_bg1", 0, 4
        tile_offset 32
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 535: MAGNITUDE8_BG1
        attack_gfx_prop MAGNITUDE8_BG1
        inc_anim_frames "magnitude8_bg1", 0
        tile_offset 228
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 536: REVENGER_SPRITE
        attack_gfx_prop REVENGER_SPRITE
        inc_anim_frames "revenger_sprite", 0
        tile_offset 228
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 537: CRUSADER_SPRITE
        attack_gfx_prop CRUSADER_SPRITE
        inc_anim_frames "crusader_sprite", 0, 3
        tile_offset 172
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 538: CRUSADER_BG1
        attack_gfx_prop CRUSADER_BG1
        inc_anim_frames "crusader_bg1", 0
        tile_offset 172
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 539: CHOCOBOP_SPRITE
        attack_gfx_prop CHOCOBOP_SPRITE
        inc_anim_frames "chocobop_sprite", 0, 3
        tile_offset 263
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 540: STORM_BG1
        attack_gfx_prop STORM_BG1
        reuse_anim_frame SHIVA_BG1
        ; inc_anim_frames "storm_bg1", 0
        tile_offset 85
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 541: H_BOMB_SPRITE
        attack_gfx_prop H_BOMB_SPRITE
        inc_anim_frames "h_bomb_sprite", 0, 9
        tile_offset 207
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 542: H_BOMB_BG1
        attack_gfx_prop H_BOMB_BG1
        inc_anim_frames "h_bomb_bg1", 0
        tile_offset 207
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 543: SEVEN_FLUSH_SPRITE
        attack_gfx_prop SEVEN_FLUSH_SPRITE
        inc_anim_frames "seven_flush_sprite", 0, 12
        tile_offset 268
        frame_size {1, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 544: SEVEN_FLUSH_BG1
        attack_gfx_prop SEVEN_FLUSH_BG1
        inc_anim_frames "seven_flush_bg1", 0
        tile_offset 268
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 545: STORM_SPRITE
        attack_gfx_prop STORM_SPRITE
        inc_anim_frames "storm_sprite", 0
        tile_offset 85
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 546: WATER_SPLASH_BG1
        attack_gfx_prop WATER_SPLASH_BG1
        inc_anim_frames "water_splash_bg1", 0, 7
        tile_offset 275
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 547: WATER_SPLASH_SPRITE
        attack_gfx_prop WATER_SPLASH_SPRITE
        inc_anim_frames "water_splash_sprite", 0, 7
        tile_offset 275
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 548: CURAGA_SPRITE
        attack_gfx_prop CURAGA_SPRITE
        inc_anim_frames "curaga_sprite", 0, 8
        tile_offset 265
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 549: POSSESS_BG1
        attack_gfx_prop POSSESS_BG1
        is_2bpp
        inc_anim_frames "possess_bg1", 0, 4
        tile_offset 32
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 550: UMARO_TACKLE_SPRITE
        attack_gfx_prop UMARO_TACKLE_SPRITE
        inc_anim_frames "umaro_tackle_sprite", 0
        tile_offset 44
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 551: UMARO_THROW_BG1
        attack_gfx_prop UMARO_THROW_BG1
        is_2bpp
        inc_anim_frames "umaro_throw_bg1", 0, 4
        tile_offset 32
        frame_size {1, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 552: HEAL_FORCE_SPRITE
        attack_gfx_prop HEAL_FORCE_SPRITE
        inc_anim_frames "heal_force_sprite", 0, 26
        tile_offset 160
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 553: SMOKE_ENTRY_SPRITE
        attack_gfx_prop SMOKE_ENTRY_SPRITE
        inc_anim_frames "smoke_entry_sprite", 0, 6
        tile_offset 6
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 554: CEILING_ENTRY_SPRITE
        attack_gfx_prop CEILING_ENTRY_SPRITE
        is_2bpp
        inc_anim_frames "ceiling_entry_sprite", 0
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 555: CEILING_EXIT_SPRITE
        attack_gfx_prop CEILING_EXIT_SPRITE
        is_2bpp
        inc_anim_frames "ceiling_exit_sprite", 0
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 556: SIDE_ENTRY_SPRITE
        attack_gfx_prop SIDE_ENTRY_SPRITE
        is_2bpp
        inc_anim_frames "side_entry_sprite", 0
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 557: SIDE_EXIT_SPRITE
        attack_gfx_prop SIDE_EXIT_SPRITE
        is_2bpp
        inc_anim_frames "side_exit_sprite", 0
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 558: WATER_ENTRY_SPRITE
        attack_gfx_prop WATER_ENTRY_SPRITE
        inc_anim_frames "water_entry_sprite", 0, 7
        tile_offset 275
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 559: WATER_EXIT_SPRITE
        attack_gfx_prop WATER_EXIT_SPRITE
        inc_anim_frames "water_exit_sprite", 0, 7
        tile_offset 275
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 560: EVENT_BAHAMUT_BG1
        attack_gfx_prop EVENT_BAHAMUT_BG1
        inc_anim_frames "event_bahamut_bg1", 0
        tile_offset 207
        frame_size {6, 8}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 561: EVENT_ZONESEEK_BG1
        attack_gfx_prop EVENT_ZONESEEK_BG1
        inc_anim_frames "event_zoneseek_bg1", 0
        tile_offset 69
        frame_size {4, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 562: EVENT_FENRIR_BG1
        attack_gfx_prop EVENT_FENRIR_BG1
        inc_anim_frames "event_fenrir_bg1", 0
        tile_offset 91
        frame_size {3, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 563: EVENT_TERRATO_BG1
        attack_gfx_prop EVENT_TERRATO_BG1
        inc_anim_frames "event_terrato_bg1", 0
        tile_offset 211
        frame_size {6, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 564: EVENT_SHIVA_BG1
        attack_gfx_prop EVENT_SHIVA_BG1
        inc_anim_frames "event_shiva_bg1", 0
        tile_offset 206
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 565: EVENT_KIRIN_BG1
        attack_gfx_prop EVENT_KIRIN_BG1
        inc_anim_frames "event_kirin_bg1", 0
        tile_offset 0
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 566: EVENT_BISMARK_BG1
        attack_gfx_prop EVENT_BISMARK_BG1
        inc_anim_frames "event_bismark_bg1", 0
        tile_offset 192
        frame_size {6, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 567: EVENT_CARBUNKL_BG1
        attack_gfx_prop EVENT_CARBUNKL_BG1
        inc_anim_frames "event_carbunkl_bg1", 0
        tile_offset 196
        frame_size {2, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 568: EVENT_PHANTOM_BG1
        attack_gfx_prop EVENT_PHANTOM_BG1
        inc_anim_frames "event_phantom_bg1", 0
        tile_offset 172
        frame_size {5, 5}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 569: TRANSFORM_MAGICITE_SPRITE
        attack_gfx_prop TRANSFORM_MAGICITE_SPRITE
        inc_anim_frames "transform_magicite_sprite", 0, 9
        tile_offset 160
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 570: TRANSFORM_MAGICITE_BG3
        attack_gfx_prop TRANSFORM_MAGICITE_BG3
        is_2bpp
        reuse_anim_frame METEOR_BG3
        ; inc_anim_frames "transform_magicite_bg3", 0
        tile_offset 53
        frame_size {16, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 571: FLOAT_ENTRY_SPRITE
        attack_gfx_prop FLOAT_ENTRY_SPRITE
        is_2bpp
        inc_anim_frames "float_entry_sprite", 0
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 572: FLOAT_EXIT_SPRITE
        attack_gfx_prop FLOAT_EXIT_SPRITE
        is_2bpp
        inc_anim_frames "float_exit_sprite", 0
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 573: SEIZE_BG1
        attack_gfx_prop SEIZE_BG1
        is_2bpp
        inc_anim_frames "seize_bg1", 0
        tile_offset 45
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 574: SAND_ENTRY_SPRITE
        attack_gfx_prop SAND_ENTRY_SPRITE
        inc_anim_frames "sand_entry_sprite", 0, 7
        tile_offset 275
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 575: SAND_EXIT_SPRITE
        attack_gfx_prop SAND_EXIT_SPRITE
        inc_anim_frames "sand_exit_sprite", 0, 7
        tile_offset 275
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 576: CHADARNOOK_ENTRY_SPRITE
        attack_gfx_prop CHADARNOOK_ENTRY_SPRITE
        is_2bpp
        inc_anim_frames "chadarnook_entry_sprite", 0
        tile_offset 16
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 577: CHADARNOOK_EXIT_SPRITE
        attack_gfx_prop CHADARNOOK_EXIT_SPRITE
        is_2bpp
        inc_anim_frames "chadarnook_exit_sprite", 0
        tile_offset 16
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 578: RUNIC_ABSORB_SPRITE
        attack_gfx_prop RUNIC_ABSORB_SPRITE
        inc_anim_frames "runic_absorb_sprite", 0
        tile_offset 128
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 579: STEP_FORWARD_BG1
        attack_gfx_prop STEP_FORWARD_BG1
        inc_anim_frames "step_forward_bg1", 0
        tile_offset 128
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 580: FADE_DOWN_ENTRY_BG3
        attack_gfx_prop FADE_DOWN_ENTRY_BG3
        is_2bpp
        labeled_anim_frame FADE_DOWN_ENTRY_BG3, "fade_down_entry_bg3", 0
        tile_offset 99
        frame_size {9, 13}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 581: FADE_DOWN_EXIT_BG3
        attack_gfx_prop FADE_DOWN_EXIT_BG3
        is_2bpp
        labeled_anim_frame FADE_DOWN_EXIT_BG3, "fade_down_exit_bg3", 0
        tile_offset 99
        frame_size {9, 13}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 582: LIFESHAVER_BG1
        attack_gfx_prop LIFESHAVER_BG1
        inc_anim_frames "lifeshaver_bg1", 0
        tile_offset 216
        frame_size {8, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 583: FADE_UP_ENTRY_BG3
        attack_gfx_prop FADE_UP_ENTRY_BG3
        is_2bpp
        reuse_anim_frame FADE_DOWN_EXIT_BG3
        ; inc_anim_frames "fade_up_entry_bg3", 0
        tile_offset 99
        frame_size {9, 13}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 584: FADE_UP_EXIT_BG3
        attack_gfx_prop FADE_UP_EXIT_BG3
        is_2bpp
        reuse_anim_frame FADE_DOWN_ENTRY_BG3
        ; inc_anim_frames "fade_up_exit_bg3", 0
        tile_offset 99
        frame_size {9, 13}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 585: MATERIALIZE_ENTRY_BG3
        attack_gfx_prop MATERIALIZE_ENTRY_BG3
        is_2bpp
        reuse_anim_frame MATERIALIZE_EXIT_BG3_FRAME_7
        reuse_anim_frame MATERIALIZE_EXIT_BG3_FRAME_6
        reuse_anim_frame MATERIALIZE_EXIT_BG3_FRAME_5
        reuse_anim_frame MATERIALIZE_EXIT_BG3_FRAME_4
        reuse_anim_frame MATERIALIZE_EXIT_BG3_FRAME_3
        reuse_anim_frame MATERIALIZE_EXIT_BG3_FRAME_2
        reuse_anim_frame MATERIALIZE_EXIT_BG3_FRAME_1
        reuse_anim_frame MATERIALIZE_EXIT_BG3_FRAME_0
        ; inc_anim_frames "materialize_entry_bg3", 0, 8
        tile_offset 16
        frame_size {9, 9}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 586: MATERIALIZE_EXIT_BG3
        attack_gfx_prop MATERIALIZE_EXIT_BG3
        is_2bpp
        labeled_anim_frame MATERIALIZE_EXIT_BG3_FRAME_0, "materialize_exit_bg3", 0
        labeled_anim_frame MATERIALIZE_EXIT_BG3_FRAME_1, "materialize_exit_bg3", 1
        labeled_anim_frame MATERIALIZE_EXIT_BG3_FRAME_2, "materialize_exit_bg3", 2
        labeled_anim_frame MATERIALIZE_EXIT_BG3_FRAME_3, "materialize_exit_bg3", 3
        labeled_anim_frame MATERIALIZE_EXIT_BG3_FRAME_4, "materialize_exit_bg3", 4
        labeled_anim_frame MATERIALIZE_EXIT_BG3_FRAME_5, "materialize_exit_bg3", 5
        labeled_anim_frame MATERIALIZE_EXIT_BG3_FRAME_6, "materialize_exit_bg3", 6
        labeled_anim_frame MATERIALIZE_EXIT_BG3_FRAME_7, "materialize_exit_bg3", 7
        tile_offset 16
        frame_size {9, 9}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 587: HORZ_FADE_ENTRY_BG3
        attack_gfx_prop HORZ_FADE_ENTRY_BG3
        is_2bpp
        labeled_anim_frame HORZ_FADE_ENTRY_BG3_FRAME_0, "horz_fade_entry_bg3", 0
        labeled_anim_frame HORZ_FADE_ENTRY_BG3_FRAME_1, "horz_fade_entry_bg3", 1
        tile_offset 99
        frame_size {16, 8}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 588: HORZ_FADE_EXIT_BG3
        attack_gfx_prop HORZ_FADE_EXIT_BG3
        is_2bpp
        reuse_anim_frame HORZ_FADE_ENTRY_BG3_FRAME_0
        reuse_anim_frame HORZ_FADE_ENTRY_BG3_FRAME_1
        ; inc_anim_frames "horz_fade_exit_bg3", 0, 2
        tile_offset 99
        frame_size {16, 8}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 589: FLASH_RED_BG1
        attack_gfx_prop FLASH_RED_BG1
        is_2bpp
        inc_anim_frames "flash_red_bg1", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 590: MOVE_FORWARD_SLOW_SPRITE
        attack_gfx_prop MOVE_FORWARD_SLOW_SPRITE
        is_2bpp
        inc_anim_frames "move_forward_slow_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 591: MOVE_BACK_SLOW_SPRITE
        attack_gfx_prop MOVE_BACK_SLOW_SPRITE
        is_2bpp
        inc_anim_frames "move_back_slow_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 592: DANCE_FAIL_SPRITE
        attack_gfx_prop DANCE_FAIL_SPRITE
        inc_anim_frames "dance_fail_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 593: SHOAT_BG1
        attack_gfx_prop SHOAT_BG1
        inc_anim_frames "shoat_bg1", 0, 9
        tile_offset 206
        frame_size {9, 9}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 594: SHOAT_SPRITE
        attack_gfx_prop SHOAT_SPRITE
        inc_anim_frames "shoat_sprite", 0
        tile_offset 192
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 595: MOVE_FORWARD_8_SPRITE
        attack_gfx_prop MOVE_FORWARD_8_SPRITE
        is_2bpp
        inc_anim_frames "move_forward_8_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 596: MOVE_BACK_8_SPRITE
        attack_gfx_prop MOVE_BACK_8_SPRITE
        is_2bpp
        inc_anim_frames "move_back_8_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 597: KEFKA_LEO_SMOKE_BG1
        attack_gfx_prop KEFKA_LEO_SMOKE_BG1
        inc_anim_frames "kefka_leo_smoke_bg1", 0, 4
        tile_offset 280
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 598: GESTAHL_LIGHTNING_BG1
        attack_gfx_prop GESTAHL_LIGHTNING_BG1
        inc_anim_frames "gestahl_lightning_bg1", 0, 13
        tile_offset 282
        frame_size {4, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 599: GESTAHL_BLACK_MAGIC_BG1
        attack_gfx_prop GESTAHL_BLACK_MAGIC_BG1
        inc_anim_frames "gestahl_black_magic_bg1", 0
        tile_offset 60
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 600: CAPTURE_TO_SPRITE
        attack_gfx_prop CAPTURE_TO_SPRITE
        inc_anim_frames "capture_to_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 601: CAPTURE_FROM_SPRITE
        attack_gfx_prop CAPTURE_FROM_SPRITE
        inc_anim_frames "capture_from_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 602: UMARO_THROW_SPRITE
        attack_gfx_prop UMARO_THROW_SPRITE
        inc_anim_frames "umaro_throw_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 603: DISCARD_SPRITE
        attack_gfx_prop DISCARD_SPRITE
        is_2bpp
        inc_anim_frames "discard_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 604: CHARS_RUN_LEFT_BG1
        attack_gfx_prop CHARS_RUN_LEFT_BG1
        is_2bpp
        inc_anim_frames "chars_run_left_bg1", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 605: CHARS_RUN_RIGHT_BG1
        attack_gfx_prop CHARS_RUN_RIGHT_BG1
        is_2bpp
        inc_anim_frames "chars_run_right_bg1", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 606: ENGULF_BG1
        attack_gfx_prop ENGULF_BG1
        inc_anim_frames "engulf_bg1", 0
        tile_offset 69
        frame_size {8, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 607: ENGULF_BG3
        attack_gfx_prop ENGULF_BG3
        is_2bpp
        inc_anim_frames "engulf_bg3", 0
        tile_offset 103
        frame_size {8, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 608: ENGULF_SPRITE
        attack_gfx_prop ENGULF_SPRITE
        inc_anim_frames "engulf_sprite", 0
        tile_offset 69
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 609: CONFUSER_SPRITE
        attack_gfx_prop CONFUSER_SPRITE
        is_2bpp
        inc_anim_frames "confuser_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 610: SKETCH_CMD_BG3
        attack_gfx_prop SKETCH_CMD_BG3
        is_2bpp
        inc_anim_frames "sketch_cmd_bg3", 0, 2
        tile_offset 99
        frame_size {16, 9}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 611: NEEDLE_HIT_BG1
        attack_gfx_prop NEEDLE_HIT_BG1
        inc_anim_frames "needle_hit_bg1", 0
        tile_offset 171
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 612: INK_HIT_BG1
        attack_gfx_prop INK_HIT_BG1
        inc_anim_frames "ink_hit_bg1", 0, 6
        tile_offset 6
        frame_size {4, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 613: HAMMER_HIT_BG1
        attack_gfx_prop HAMMER_HIT_BG1
        inc_anim_frames "hammer_hit_bg1", 0, 2
        tile_offset 256
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 614: BONE_HIT_BG1
        attack_gfx_prop BONE_HIT_BG1
        inc_anim_frames "bone_hit_bg1", 0, 4
        tile_offset 256
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 615: WRENCH_HIT_BG1
        attack_gfx_prop WRENCH_HIT_BG1
        inc_anim_frames "wrench_hit_bg1", 0, 4
        tile_offset 256
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 616: LIGHTNING_HIT_BG1
        attack_gfx_prop LIGHTNING_HIT_BG1
        inc_anim_frames "lightning_hit_bg1", 0, 6
        tile_offset 147
        frame_size {4, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 617: BEAM_HIT_BG1
        attack_gfx_prop BEAM_HIT_BG1
        inc_anim_frames "beam_hit_bg1", 0
        tile_offset 212
        frame_size {2, 10}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 618: ROBOT_HIT_BG1
        attack_gfx_prop ROBOT_HIT_BG1
        inc_anim_frames "robot_hit_bg1", 0
        tile_offset 45
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 619: SLIME_HIT_BG1
        attack_gfx_prop SLIME_HIT_BG1
        inc_anim_frames "slime_hit_bg1", 0, 11
        tile_offset 124
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 620: STAR_HIT_BG1
        attack_gfx_prop STAR_HIT_BG1
        is_2bpp
        inc_anim_frames "star_hit_bg1", 0, 4
        tile_offset 43
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 621: VERTICAL_HIT_BG1
        attack_gfx_prop VERTICAL_HIT_BG1
        is_2bpp
        inc_anim_frames "vertical_hit_bg1", 0, 5
        tile_offset 43
        frame_size {1, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 622: BIT_HIT_BG1
        attack_gfx_prop BIT_HIT_BG1
        is_2bpp
        inc_anim_frames "bit_hit_bg1", 0, 12
        tile_offset 43
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 623: BUBBLE_HIT_BG1
        attack_gfx_prop BUBBLE_HIT_BG1
        inc_anim_frames "bubble_hit_bg1", 0, 5
        tile_offset 192
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 624: MUSIC_HIT_BG1
        attack_gfx_prop MUSIC_HIT_BG1
        is_2bpp
        inc_anim_frames "music_hit_bg1", 0, 2
        tile_offset 92
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 625: HEART_HIT_BG1
        attack_gfx_prop HEART_HIT_BG1
        inc_anim_frames "heart_hit_bg1", 0, 4
        tile_offset 164
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 626: WHEEL_HIT_BG1
        attack_gfx_prop WHEEL_HIT_BG1
        inc_anim_frames "wheel_hit_bg1", 0, 3
        tile_offset 256
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 627: FLOWER_HIT_BG1
        attack_gfx_prop FLOWER_HIT_BG1
        inc_anim_frames "flower_hit_bg1", 0, 10
        tile_offset 250
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 628: MISSILE_HIT_BG1
        attack_gfx_prop MISSILE_HIT_BG1
        inc_anim_frames "missile_hit_bg1", 0, 5
        tile_offset 10
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 629: NET_HIT_BG1
        attack_gfx_prop NET_HIT_BG1
        inc_anim_frames "net_hit_bg1", 0, 4
        tile_offset 241
        frame_size {3, 3}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 630: DRILL_HIT_BG1
        attack_gfx_prop DRILL_HIT_BG1
        inc_anim_frames "drill_hit_bg1", 0
        tile_offset 45
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 631: BALL_HIT_BG1
        attack_gfx_prop BALL_HIT_BG1
        inc_anim_frames "ball_hit_bg1", 0
        tile_offset 232
        frame_size {2, 2}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 632: THROW_FULL_MOON_SPRITE
        attack_gfx_prop THROW_FULL_MOON_SPRITE
        inc_anim_frames "throw_full_moon_sprite", 0, 2
        tile_offset 60
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 633: THROW_BOOMERANG_SPRITE
        attack_gfx_prop THROW_BOOMERANG_SPRITE
        inc_anim_frames "throw_boomerang_sprite", 0, 6
        tile_offset 44
        frame_size {2, 1}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 634: SKULL_HIT_BG1
        attack_gfx_prop SKULL_HIT_BG1
        inc_anim_frames "skull_hit_bg1", 0, 9
        tile_offset 284
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 635: BOSS_DEATH_BG1
        attack_gfx_prop BOSS_DEATH_BG1
        is_2bpp
        inc_anim_frames "boss_death_bg1", 0
        tile_offset 16
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 636: MOVE_FORWARD_64_SPRITE
        attack_gfx_prop MOVE_FORWARD_64_SPRITE
        is_2bpp
        inc_anim_frames "move_forward_64_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 637: MOVE_BACK_64_SPRITE
        attack_gfx_prop MOVE_BACK_64_SPRITE
        is_2bpp
        inc_anim_frames "move_back_64_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 638: DUMMY_SPRITE
        attack_gfx_prop DUMMY_SPRITE
        inc_anim_frames "dummy_sprite", 0
        tile_offset 32
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 639: FLASH_BG1
        attack_gfx_prop FLASH_BG1
        is_2bpp
        inc_anim_frames "flash_bg1", 0, 4
        tile_offset 35
        frame_size {4, 4}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 640: KEFKA_ENTRY_SPRITE
        attack_gfx_prop KEFKA_ENTRY_SPRITE
        is_2bpp
        inc_anim_frames "kefka_entry_sprite", 0
        tile_offset 16
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 641: KEFKA_HEAD_BG1
        attack_gfx_prop KEFKA_HEAD_BG1
        inc_anim_frames "kefka_head_bg1", 0
        tile_offset 284
        frame_size {16, 9}
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 642: MONSTER_GLOW_LONG_BG1
        attack_gfx_prop MONSTER_GLOW_LONG_BG1
        inc_anim_frames "monster_glow_long_bg1", 0
        tile_offset 284
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 643: MONSTER_GLOW_SHORT_BG1
        attack_gfx_prop MONSTER_GLOW_SHORT_BG1
        is_2bpp
        inc_anim_frames "monster_glow_short_bg1", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 644: KEFKA_DEATH_BG1
        attack_gfx_prop KEFKA_DEATH_BG1
        is_2bpp
        inc_anim_frames "kefka_death_bg1", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 645: SUPER_BALL_EXTRA
        attack_gfx_prop SUPER_BALL_EXTRA
        is_2bpp
        inc_anim_frames "super_ball_extra", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 646: CONTROL_BG1
        attack_gfx_prop CONTROL_BG1
        is_2bpp
        inc_anim_frames "control_bg1", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 647: BABABREATH_SPRITE
        attack_gfx_prop BABABREATH_SPRITE
        is_2bpp
        inc_anim_frames "bababreath_sprite", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

; 648: MONSTER_STEAL_BG1
        attack_gfx_prop MONSTER_STEAL_BG1
        is_2bpp
        inc_anim_frames "monster_steal_bg1", 0
        tile_offset 99
        end_attack_gfx_prop

; ------------------------------------------------------------------------------

.if LANG_EN
; 649: WATER_EDGE_ALT_BG1
        attack_gfx_prop WATER_EDGE_ALT_BG1
        inc_anim_frames "water_edge_alt_bg1", 0
        tile_offset 252
        frame_size {16, 9}
        end_attack_gfx_prop
.endif

; ------------------------------------------------------------------------------

.segment "attack_anim_frames"

        ATTACK_ANIM_FRAMES::COUNT = _frame_count
        ATTACK_ANIM_FRAMES::END := * - AttackAnimFrames
        end_fixed_block

; ------------------------------------------------------------------------------

.segment "attack_anim_frames_ptrs"

; d4/df3c
AttackAnimFramesPtrs:
        ptr_tbl ATTACK_ANIM_FRAMES
        end_ptr ATTACK_ANIM_FRAMES

; ------------------------------------------------------------------------------

.include "attack_gfx_prop.mac"
