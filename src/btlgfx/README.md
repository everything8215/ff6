# FF6 Battle Animation & Event Scripts

This document describes the commands for the battle animation scripts
and battle event scripts used by the battle graphics engine.

- **Macro definitions**: [`anim_script.mac`](anim_script.mac)
- **Attack animation scripts**: [`attack_anim_script.asm`](attack_anim_script.asm)
- **Battle event scripts**: [`battle_event_script.asm`](battle_event_script.asm)

## Commands by category

### Battle Event Commands

[`add_char_target`](#add_char_target),
[`all_chars_event_anim`](#all_chars_event_anim),
[`attack_event_anim`](#attack_event_anim),
[`battle_dlg`](#battle_dlg),
[`char_event_anim`](#char_event_anim),
[`close_dlg_window`](#close_dlg_window),
[`end_battle_event`](#end_battle_event),
[`exec_event_anim`](#exec_event_anim),
[`hide_char_menu`](#hide_char_menu),
[`monster_event_anim`](#monster_event_anim),
[`open_dlg_window`](#open_dlg_window),
[`remove_char_target`](#remove_char_target),
[`reset_event_anim`](#reset_event_anim),
[`show_char_menu`](#show_char_menu)

### Frame & Layer Commands

[`anim_draw_order`](#anim_draw_order),
[`anim_priority`](#anim_priority),
[`anim_sprite_pal`](#anim_sprite_pal),
[`attacker_frame`](#attacker_frame),
[`attacker_priority`](#attacker_priority),
[`auto_frame`](#auto_frame),
[`back_sprite`](#back_sprite),
[`bg_attacker_draw_order`](#bg_attacker_draw_order),
[`bg_target_draw_order`](#bg_target_draw_order),
[`blank_frame`](#blank_frame),
[`block_draw_order`](#block_draw_order),
[`change_anim_layer`](#change_anim_layer),
[`char_priority`](#char_priority),
[`clear_bg_frames`](#clear_bg_frames),
[`disable_echo_sprites`](#disable_echo_sprites),
[`enable_echo_sprites`](#enable_echo_sprites),
[`fixed_draw_order`](#fixed_draw_order),
[`frame`](#frame),
[`front_sprite`](#front_sprite),
[`hi_priority_bg3`](#hi_priority_bg3),
[`mainscreen_layers`](#mainscreen_layers),
[`monster_target_priority_zero`](#monster_target_priority_zero),
[`normal_draw_order`](#normal_draw_order),
[`rand_sprite_pal`](#rand_sprite_pal),
[`reset_frame_offset`](#reset_frame_offset),
[`sprite_priority`](#sprite_priority),
[`target_frame`](#target_frame),
[`target_priority`](#target_priority),
[`unpause_layer`](#unpause_layer),
[`update_ellipse_priority`](#update_ellipse_priority),
[`update_priority_tornado`](#update_priority_tornado)

### Control Flow & Loops

[`anim_loop`](#anim_loop),
[`anim_loop_per_thread`](#anim_loop_per_thread),
[`calc_vec_jump`](#calc_vec_jump),
[`call`](#call),
[`end_anim_loop`](#end_anim_loop),
[`end_anim_script`](#end_anim_script),
[`end_loop`](#end_loop),
[`hide_bg1_thread`](#hide_bg1_thread),
[`hide_bg3_thread`](#hide_bg3_thread),
[`init_monster_jump_pos`](#init_monster_jump_pos),
[`jump`](#jump),
[`jump_attacker`](#jump_attacker),
[`jump_battle_type`](#jump_battle_type),
[`jump_dir`](#jump_dir),
[`jump_dragon_horn`](#jump_dragon_horn),
[`jump_hit`](#jump_hit),
[`jump_magitek`](#jump_magitek),
[`jump_quad`](#jump_quad),
[`jump_step`](#jump_step),
[`jump_target`](#jump_target),
[`jump_thread`](#jump_thread),
[`loop`](#loop),
[`return`](#return),
[`set_target_char_return`](#set_target_char_return),
[`show_bg1_thread`](#show_bg1_thread),
[`show_bg3_thread`](#show_bg3_thread),
[`update_char_vec_dir_jump`](#update_char_vec_dir_jump),
[`wait_bg1_reach_target`](#wait_bg1_reach_target),
[`wait_scanline`](#wait_scanline)

### Movement & Positioning

[`align_bg3_vscroll`](#align_bg3_vscroll),
[`attacker_char_dir`](#attacker_char_dir),
[`bg_screen_pos`](#bg_screen_pos),
[`calc_vec`](#calc_vec),
[`calc_vec_boomerang`](#calc_vec_boomerang),
[`calc_vec_char`](#calc_vec_char),
[`calc_vec_grav_bomb`](#calc_vec_grav_bomb),
[`calc_vec_rand`](#calc_vec_rand),
[`calc_vec_rel`](#calc_vec_rel),
[`calc_vec_reverse`](#calc_vec_reverse),
[`calc_vec_spiral`](#calc_vec_spiral),
[`calc_vec_triangle`](#calc_vec_triangle),
[`char_pos`](#char_pos),
[`chars_run_left`](#chars_run_left),
[`chars_run_right`](#chars_run_right),
[`clear_pos_offset`](#clear_pos_offset),
[`flip_chars`](#flip_chars),
[`flip_monster`](#flip_monster),
[`flip_target_dir`](#flip_target_dir),
[`hflip_anim`](#hflip_anim),
[`ignore_char_vec_offset`](#ignore_char_vec_offset),
[`init_bum_rush_pos`](#init_bum_rush_pos),
[`init_polar`](#init_polar),
[`match_target_dir`](#match_target_dir),
[`mode7_flip`](#mode7_flip),
[`mode7_move`](#mode7_move),
[`monster_x_offset`](#monster_x_offset),
[`move_anim_to_vec`](#move_anim_to_vec),
[`move_bg1_here`](#move_bg1_here),
[`move_bg3_here`](#move_bg3_here),
[`move_block`](#move_block),
[`move_char_row`](#move_char_row),
[`move_circle`](#move_circle),
[`move_circle_to_attacker`](#move_circle_to_attacker),
[`move_circle_to_attacker_char`](#move_circle_to_attacker_char),
[`move_circle_to_target`](#move_circle_to_target),
[`move_ellipse`](#move_ellipse),
[`move_polar`](#move_polar),
[`move_rand`](#move_rand),
[`move_to_attacker`](#move_to_attacker),
[`move_to_attacker_char`](#move_to_attacker_char),
[`move_to_first_thread`](#move_to_first_thread),
[`move_to_prev_thread`](#move_to_prev_thread),
[`move_to_target`](#move_to_target),
[`move_to_weapon_attacker`](#move_to_weapon_attacker),
[`move_tornado`](#move_tornado),
[`move_tornado_to_anim`](#move_tornado_to_anim),
[`move_triangle`](#move_triangle),
[`move_triangle_here`](#move_triangle_here),
[`move_triangle_to_attacker`](#move_triangle_to_attacker),
[`move_triangle_to_target`](#move_triangle_to_target),
[`move_vec`](#move_vec),
[`move_vec_arc`](#move_vec_arc),
[`move_vec_boomerang`](#move_vec_boomerang),
[`move_vec_char`](#move_vec_char),
[`move_vec_grav_bomb`](#move_vec_grav_bomb),
[`move_vec_jump`](#move_vec_jump),
[`move_vec_monster`](#move_vec_monster),
[`move_vec_spiral`](#move_vec_spiral),
[`move_xy`](#move_xy),
[`rand_vec`](#rand_vec),
[`realign_to_target_bottom`](#realign_to_target_bottom),
[`realign_to_target_center`](#realign_to_target_center),
[`reset_char_vec_offset`](#reset_char_vec_offset),
[`reset_ellipse`](#reset_ellipse),
[`reset_pos_offset`](#reset_pos_offset),
[`reset_tornado_pos`](#reset_tornado_pos),
[`restore_attacker_char_pos`](#restore_attacker_char_pos),
[`restore_attacker_dir`](#restore_attacker_dir),
[`restore_chadarnook_pos`](#restore_chadarnook_pos),
[`restore_seize_char_pos`](#restore_seize_char_pos),
[`save_attacker_char_pos`](#save_attacker_char_pos),
[`save_attacker_dir`](#save_attacker_dir),
[`save_chadarnook_pos`](#save_chadarnook_pos),
[`save_seize_char_pos`](#save_seize_char_pos),
[`set_vec_target`](#set_vec_target),
[`update_char_vec_dir_walk`](#update_char_vec_dir_walk),
[`update_orbit_16`](#update_orbit_16),
[`update_orbit_32`](#update_orbit_32),
[`update_sketch_pos`](#update_sketch_pos),
[`update_vec_wave`](#update_vec_wave),
[`update_vec_wave_narrow`](#update_vec_wave_narrow),
[`update_vec_wave_wide`](#update_vec_wave_wide),
[`vec_offset`](#vec_offset),
[`vec_to_attacker_char_pos`](#vec_to_attacker_char_pos),
[`vflip_target_char`](#vflip_target_char)

### Character & Monster State

[`anim_target_pal`](#anim_target_pal),
[`attacker_action`](#attacker_action),
[`change_char_gfx`](#change_char_gfx),
[`copy_monster_pal_color_math`](#copy_monster_pal_color_math),
[`disable_char_pal_update`](#disable_char_pal_update),
[`disable_kefka_head_shake`](#disable_kefka_head_shake),
[`disable_menu`](#disable_menu),
[`disable_monster_color_math`](#disable_monster_color_math),
[`disable_run`](#disable_run),
[`disable_step_back`](#disable_step_back),
[`double_action_speed`](#double_action_speed),
[`enable_char_pal_update`](#enable_char_pal_update),
[`enable_kefka_head_shake`](#enable_kefka_head_shake),
[`enable_monster_color_math`](#enable_monster_color_math),
[`hide_attacker_char`](#hide_attacker_char),
[`hide_attacker_monster`](#hide_attacker_monster),
[`hide_char_indicator`](#hide_char_indicator),
[`hide_chars`](#hide_chars),
[`hide_monsters`](#hide_monsters),
[`hide_target_chars`](#hide_target_chars),
[`hide_target_monsters`](#hide_target_monsters),
[`invalidate_monster_entry`](#invalidate_monster_entry),
[`invisible_monster`](#invisible_monster),
[`load_chadarnook_bg_pal`](#load_chadarnook_bg_pal),
[`magitek_action`](#magitek_action),
[`magitek_target_action`](#magitek_target_action),
[`normal_action_speed`](#normal_action_speed),
[`restore_char_pal`](#restore_char_pal),
[`restore_target_pal`](#restore_target_pal),
[`show_attacker_char`](#show_attacker_char),
[`show_attacker_monster`](#show_attacker_monster),
[`show_char`](#show_char),
[`show_char_indicator`](#show_char_indicator),
[`show_chars`](#show_chars),
[`show_target_chars`](#show_target_chars),
[`show_target_monsters`](#show_target_monsters),
[`swap_attacker_and_target`](#swap_attacker_and_target),
[`target_imp`](#target_imp),
[`target_vanish`](#target_vanish),
[`toggle_attacker_status`](#toggle_attacker_status),
[`toggle_char_row`](#toggle_char_row),
[`update_seize_stretch`](#update_seize_stretch),
[`validate_monster_entry`](#validate_monster_entry)

### Background, Scroll & Mode 7

[`bg1_gfx_location`](#bg1_gfx_location),
[`bg1_scroll_goner`](#bg1_scroll_goner),
[`bg1_tilemap_location`](#bg1_tilemap_location),
[`bg1_window`](#bg1_window),
[`bg3_window`](#bg3_window),
[`init_bg3_hscroll_holy`](#init_bg3_hscroll_holy),
[`init_bg3_vscroll_holy`](#init_bg3_vscroll_holy),
[`init_mind_blast_scroll`](#init_mind_blast_scroll),
[`init_quasar_scroll`](#init_quasar_scroll),
[`init_scroll_wave`](#init_scroll_wave),
[`init_white_wind_scroll`](#init_white_wind_scroll),
[`load_bg1_pal`](#load_bg1_pal),
[`load_bg3_pal`](#load_bg3_pal),
[`mode7_rotate`](#mode7_rotate),
[`mode7_zoom`](#mode7_zoom),
[`mosaic`](#mosaic),
[`rand_bg3_hscroll`](#rand_bg3_hscroll),
[`reset_mind_blast_scroll`](#reset_mind_blast_scroll),
[`reset_scroll_hdma`](#reset_scroll_hdma),
[`screen_mode`](#screen_mode),
[`scroll_bg`](#scroll_bg),
[`set_scroll_hdma`](#set_scroll_hdma),
[`shake_bg`](#shake_bg),
[`update_bg3_scroll_holy`](#update_bg3_scroll_holy),
[`update_mind_blast_scroll`](#update_mind_blast_scroll),
[`update_quasar_scroll`](#update_quasar_scroll),
[`update_scroll_wave`](#update_scroll_wave),
[`update_white_wind_scroll`](#update_white_wind_scroll),
[`use_8x8_bg1_tiles`](#use_8x8_bg1_tiles)

### Palette, Color Math & Brightness

[`color_math`](#color_math),
[`cycle_pal`](#cycle_pal),
[`dec_brightness`](#dec_brightness),
[`init_blue_gradient`](#init_blue_gradient),
[`load_crusader_pal`](#load_crusader_pal),
[`load_sketch_pal`](#load_sketch_pal),
[`mod_boss_death_pal`](#mod_boss_death_pal),
[`reset_gradient`](#reset_gradient),
[`update_blue_gradient`](#update_blue_gradient),
[`update_megazerk_gradient`](#update_megazerk_gradient),
[`update_rainbow_gradient`](#update_rainbow_gradient),
[`update_rainbow_pal`](#update_rainbow_pal),
[`update_wide_blue_gradient`](#update_wide_blue_gradient)

### Shapes & Windows

[`circle_shape`](#circle_shape),
[`init_circle`](#init_circle),
[`init_triangle`](#init_triangle),
[`rotate_triangle`](#rotate_triangle),
[`update_circle`](#update_circle),
[`update_triangle_2d`](#update_triangle_2d),
[`update_triangle_3d`](#update_triangle_3d),
[`update_window_hdma`](#update_window_hdma),
[`window2_size`](#window2_size),
[`zoom_circle`](#zoom_circle),
[`zoom_triangle`](#zoom_triangle)

### Sound & Music

[`event_sfx`](#event_sfx),
[`init_moon_song_effect`](#init_moon_song_effect),
[`play_song`](#play_song),
[`set_sfx_vol`](#set_sfx_vol),
[`set_song_vol`](#set_song_vol),
[`set_sound_vol`](#set_sound_vol),
[`sfx`](#sfx),
[`unknown_sfx`](#unknown_sfx),
[`update_moon_song_effect`](#update_moon_song_effect)

### Attack-Specific Commands

[`anim_speed`](#anim_speed),
[`dice_roll`](#dice_roll),
[`disable_vertical_image`](#disable_vertical_image),
[`enable_vertical_image`](#enable_vertical_image),
[`fight_anim`](#fight_anim),
[`load_crusader_gfx`](#load_crusader_gfx),
[`rand_angle`](#rand_angle),
[`tritoch_sparkle`](#tritoch_sparkle),
[`update_bum_rush`](#update_bum_rush),
[`update_evil_toot`](#update_evil_toot),
[`update_eyedrop`](#update_eyedrop),
[`update_fire_dance`](#update_fire_dance),
[`update_genju_pre_anim`](#update_genju_pre_anim),
[`update_super_ball`](#update_super_ball),
[`update_white_pre_anim`](#update_white_pre_anim)

## Opcode tables

### Battle event commands by opcode

| Opcode | Command |
| -------- | --------- |
| 00-01 | [`battle_dlg`](#battle_dlg) |
| 03-06 | [`char_event_anim`](#char_event_anim) |
| 07-12 | [`monster_event_anim`](#monster_event_anim) |
| 13 | [`attack_event_anim`](#attack_event_anim) |
| 14 | [`reset_event_anim`](#reset_event_anim) |
| 15 | [`exec_event_anim`](#exec_event_anim) |
| 16 | [`close_dlg_window`](#close_dlg_window) |
| 17 | [`open_dlg_window`](#open_dlg_window) |
| 18 | [`all_chars_event_anim`](#all_chars_event_anim) |
| 19 | [`add_char_target`](#add_char_target), [`remove_char_target`](#remove_char_target) |
| 20 | [`show_char_menu`](#show_char_menu), [`hide_char_menu`](#hide_char_menu) |
| FF | [`end_battle_event`](#end_battle_event) |

### Animation script commands by opcode

| Opcode | Command |
| -------- | --------- |
| 00-7F | [`frame`](#frame), [`blank_frame`](#blank_frame) |
| 80 00 | [`set_target_char_return`](#set_target_char_return) |
| 80 01 | [`clear_pos_offset`](#clear_pos_offset) |
| 80 02 | [`save_attacker_dir`](#save_attacker_dir) |
| 80 03 | [`restore_attacker_dir`](#restore_attacker_dir) |
| 80 04 | [`rand_vec`](#rand_vec) |
| 80 05 | [`init_bum_rush_pos`](#init_bum_rush_pos) |
| 80 06 | [`reset_tornado_pos`](#reset_tornado_pos) |
| 80 07 | [`move_tornado_to_anim`](#move_tornado_to_anim) |
| 80 08 | [`move_anim_to_vec`](#move_anim_to_vec) |
| 80 09 | [`update_priority_tornado`](#update_priority_tornado) |
| 80 0A | [`update_white_pre_anim`](#update_white_pre_anim) |
| 80 0B | [`update_genju_pre_anim`](#update_genju_pre_anim) |
| 80 0C | [`move_to_first_thread`](#move_to_first_thread) |
| 80 0E | [`init_monster_jump_pos`](#init_monster_jump_pos) |
| 80 0F | [`calc_vec_grav_bomb`](#calc_vec_grav_bomb) |
| 80 10 | [`move_to_target`](#move_to_target) |
| 80 11 | [`rand_angle`](#rand_angle) |
| 80 12 | [`init_polar`](#init_polar) |
| 80 13 | [`target_imp`](#target_imp) |
| 80 14 | [`target_vanish`](#target_vanish) |
| 80 16 | [`reset_ellipse`](#reset_ellipse) |
| 80 17 | [`bg_target_draw_order`](#bg_target_draw_order) |
| 80 18 | [`load_sketch_pal`](#load_sketch_pal) |
| 80 19 | [`update_sketch_pos`](#update_sketch_pos) |
| 80 1A | [`validate_monster_entry`](#validate_monster_entry), [`invalidate_monster_entry`](#invalidate_monster_entry) |
| 80 1B | [`ignore_char_vec_offset`](#ignore_char_vec_offset) |
| 80 1C | [`dec_brightness`](#dec_brightness) |
| 80 1D | [`update_orbit_32`](#update_orbit_32) |
| 80 1E | [`update_bg3_scroll_holy`](#update_bg3_scroll_holy) |
| 80 1F | [`init_bg3_hscroll_holy`](#init_bg3_hscroll_holy) |
| 80 20 | [`init_bg3_vscroll_holy`](#init_bg3_vscroll_holy) |
| 80 21 | [`update_ellipse_priority`](#update_ellipse_priority) |
| 80 22 | [`init_white_wind_scroll`](#init_white_wind_scroll) |
| 80 23 | [`update_white_wind_scroll`](#update_white_wind_scroll) |
| 80 25 | [`reset_scroll_hdma`](#reset_scroll_hdma) |
| 80 26 | [`enable_char_pal_update`](#enable_char_pal_update), [`disable_char_pal_update`](#disable_char_pal_update) |
| 80 27 | [`show_chars`](#show_chars), [`hide_chars`](#hide_chars) |
| 80 28 | [`char_priority`](#char_priority) |
| 80 29 | [`show_char_indicator`](#show_char_indicator), [`hide_char_indicator`](#hide_char_indicator) |
| 80 2B | [`load_bg1_pal`](#load_bg1_pal) |
| 80 2C | [`load_bg3_pal`](#load_bg3_pal) |
| 80 2D | [`jump_battle_type`](#jump_battle_type) |
| 80 2E | [`move_xy`](#move_xy) |
| 80 31 | [`update_vec_wave_wide`](#update_vec_wave_wide) |
| 80 32 | [`jump_dir`](#jump_dir) |
| 80 33 | [`update_rainbow_gradient`](#update_rainbow_gradient) |
| 80 34 | [`copy_monster_pal_color_math`](#copy_monster_pal_color_math) |
| 80 35 | [`enable_monster_color_math`](#enable_monster_color_math) |
| 80 36 | [`disable_monster_color_math`](#disable_monster_color_math) |
| 80 37 | [`reset_gradient`](#reset_gradient) |
| 80 38 | [`hi_priority_bg3`](#hi_priority_bg3) |
| 80 39 | [`update_blue_gradient`](#update_blue_gradient) |
| 80 3A | [`init_blue_gradient`](#init_blue_gradient) |
| 80 3B | [`anim_target_pal`](#anim_target_pal) |
| 80 3C | [`restore_target_pal`](#restore_target_pal) |
| 80 3D | [`calc_vec_spiral`](#calc_vec_spiral) |
| 80 3E | [`mainscreen_layers`](#mainscreen_layers) |
| 80 3F | [`wait_bg1_reach_target`](#wait_bg1_reach_target) |
| 80 40 | [`screen_mode`](#screen_mode) |
| 80 41 | [`mode7_move`](#mode7_move), [`mode7_zoom`](#mode7_zoom) |
| 80 42 | [`mode7_flip`](#mode7_flip) |
| 80 43 | [`init_moon_song_effect`](#init_moon_song_effect), [`update_moon_song_effect`](#update_moon_song_effect) |
| 80 44 | [`move_to_prev_thread`](#move_to_prev_thread) |
| 80 45 | [`bg1_window`](#bg1_window) |
| 80 46 | [`bg1_tilemap_location`](#bg1_tilemap_location) |
| 80 47 | [`bg1_gfx_location`](#bg1_gfx_location) |
| 80 48 | [`invisible_monster`](#invisible_monster) |
| 80 49 | [`rand_sprite_pal`](#rand_sprite_pal) |
| 80 4A | [`disable_step_back`](#disable_step_back) |
| 80 4B | [`update_megazerk_gradient`](#update_megazerk_gradient) |
| 80 4C | [`move_triangle_here`](#move_triangle_here) |
| 80 4D | [`calc_vec_triangle`](#calc_vec_triangle) |
| 80 4E | [`reset_frame_offset`](#reset_frame_offset) |
| 80 4F | [`move_to_attacker_char`](#move_to_attacker_char) |
| 80 50 | [`rand_bg3_hscroll`](#rand_bg3_hscroll) |
| 80 51 | [`disable_vertical_image`](#disable_vertical_image), [`enable_vertical_image`](#enable_vertical_image) |
| 80 52 | [`update_orbit_16`](#update_orbit_16) |
| 80 53 | [`move_char_row`](#move_char_row) |
| 80 54 | [`toggle_char_row`](#toggle_char_row) |
| 80 55 | [`init_quasar_scroll`](#init_quasar_scroll), [`update_quasar_scroll`](#update_quasar_scroll) |
| 80 56 | [`bg1_scroll_goner`](#bg1_scroll_goner) |
| 80 57 | [`bg3_window`](#bg3_window) |
| 80 58 | [`circle_shape`](#circle_shape) |
| 80 59 | [`window2_size`](#window2_size) |
| 80 5A | [`update_mind_blast_scroll`](#update_mind_blast_scroll) |
| 80 5B | [`init_mind_blast_scroll`](#init_mind_blast_scroll) |
| 80 5C | [`reset_mind_blast_scroll`](#reset_mind_blast_scroll) |
| 80 5D | [`update_vec_wave`](#update_vec_wave) |
| 80 5E | [`mode7_rotate`](#mode7_rotate) |
| 80 5F | [`update_wide_blue_gradient`](#update_wide_blue_gradient) |
| 80 60 | [`toggle_attacker_status`](#toggle_attacker_status) |
| 80 61 | [`update_eyedrop`](#update_eyedrop) |
| 80 62 | [`update_evil_toot`](#update_evil_toot) |
| 80 63 | [`update_vec_wave_narrow`](#update_vec_wave_narrow) |
| 80 64 | [`use_8x8_bg1_tiles`](#use_8x8_bg1_tiles) |
| 80 65 | [`update_rainbow_pal`](#update_rainbow_pal) |
| 80 66 | [`reset_pos_offset`](#reset_pos_offset) |
| 80 67 | [`load_crusader_pal`](#load_crusader_pal) |
| 80 68 | [`load_crusader_gfx`](#load_crusader_gfx) |
| 80 69 | [`bg_attacker_draw_order`](#bg_attacker_draw_order) |
| 80 6A | [`realign_to_target_bottom`](#realign_to_target_bottom) |
| 80 6B | [`realign_to_target_center`](#realign_to_target_center) |
| 80 6C | [`clear_bg_frames`](#clear_bg_frames) |
| 80 6D | [`disable_menu`](#disable_menu) |
| 80 6F | [`update_window_hdma`](#update_window_hdma) |
| 80 70 | [`align_bg3_vscroll`](#align_bg3_vscroll) |
| 80 71 | [`restore_char_pal`](#restore_char_pal) |
| 80 72 | [`jump_hit`](#jump_hit) |
| 80 73 | [`dice_roll`](#dice_roll) |
| 80 75 | [`update_super_ball`](#update_super_ball) |
| 80 76 | [`update_seize_stretch`](#update_seize_stretch) |
| 80 77 | [`save_seize_char_pos`](#save_seize_char_pos) |
| 80 78 | [`restore_seize_char_pos`](#restore_seize_char_pos) |
| 80 79 | [`chars_run_left`](#chars_run_left) |
| 80 7A | [`chars_run_right`](#chars_run_right) |
| 80 7B | [`flip_chars`](#flip_chars) |
| 80 7C | [`swap_attacker_and_target`](#swap_attacker_and_target) |
| 80 7D | [`jump_dragon_horn`](#jump_dragon_horn) |
| 80 7E | [`vflip_target_char`](#vflip_target_char) |
| 80 7F | [`hide_monsters`](#hide_monsters) |
| 80 80 | [`mod_boss_death_pal`](#mod_boss_death_pal) |
| 80 82 | [`monster_x_offset`](#monster_x_offset) |
| 80 83 | [`save_chadarnook_pos`](#save_chadarnook_pos) |
| 80 84 | [`restore_chadarnook_pos`](#restore_chadarnook_pos) |
| 80 85 | [`load_chadarnook_bg_pal`](#load_chadarnook_bg_pal) |
| 80 88 | [`move_block`](#move_block) |
| 80 89 | [`disable_kefka_head_shake`](#disable_kefka_head_shake), [`enable_kefka_head_shake`](#enable_kefka_head_shake) |
| 80 8A | [`monster_target_priority_zero`](#monster_target_priority_zero) |
| 80 8B | [`unknown_sfx`](#unknown_sfx) |
| 81 | [`attacker_frame`](#attacker_frame) |
| 82 | [`target_frame`](#target_frame) |
| 84 | [`anim_speed`](#anim_speed) |
| 85 | [`move_to_attacker`](#move_to_attacker) |
| 88 | [`fight_anim`](#fight_anim) |
| 89 | [`loop`](#loop) |
| 8A | [`end_loop`](#end_loop) |
| 8B | [`anim_loop`](#anim_loop) |
| 8C | [`end_anim_loop`](#end_anim_loop) |
| 8E | [`anim_draw_order`](#anim_draw_order) |
| 90 | [`anim_priority`](#anim_priority) |
| 91 | [`move_to_weapon_attacker`](#move_to_weapon_attacker) |
| 92 | [`move_vec`](#move_vec) |
| 93 | [`vec_offset`](#vec_offset) |
| 94 | [`calc_vec_rand`](#calc_vec_rand) |
| 95 | [`calc_vec`](#calc_vec) |
| 96 | [`move_vec_boomerang`](#move_vec_boomerang) |
| 97 | [`calc_vec_boomerang`](#calc_vec_boomerang) |
| 98 | [`auto_frame`](#auto_frame) |
| 99 | [`anim_sprite_pal`](#anim_sprite_pal) |
| 9A | [`match_target_dir`](#match_target_dir) |
| 9B | [`block_draw_order`](#block_draw_order) |
| 9E | [`flip_target_dir`](#flip_target_dir) |
| 9F | [`anim_loop_per_thread`](#anim_loop_per_thread) |
| A0 | [`move_vec_jump`](#move_vec_jump) |
| A2 | [`hflip_anim`](#hflip_anim) |
| A3 | [`cycle_pal`](#cycle_pal) |
| A5 | [`init_circle`](#init_circle) |
| A6 | [`move_circle`](#move_circle), [`zoom_circle`](#zoom_circle) |
| A7 | [`update_circle`](#update_circle) |
| A8 | [`move_circle_to_attacker`](#move_circle_to_attacker) |
| AC | [`init_scroll_wave`](#init_scroll_wave) |
| AD | [`set_scroll_hdma`](#set_scroll_hdma) |
| AE | [`update_scroll_wave`](#update_scroll_wave) |
| BD | [`show_bg1_thread`](#show_bg1_thread), [`show_bg3_thread`](#show_bg3_thread), [`hide_bg1_thread`](#hide_bg1_thread), [`hide_bg3_thread`](#hide_bg3_thread) |
| BE | [`mosaic`](#mosaic) |
| BF | [`call`](#call) |
| C0 | [`return`](#return) |
| C1 | [`move_vec_arc`](#move_vec_arc) |
| C2 | [`unpause_layer`](#unpause_layer) |
| C3 | [`move_circle_to_target`](#move_circle_to_target) |
| C4 | [`move_bg1_here`](#move_bg1_here), [`move_bg3_here`](#move_bg3_here) |
| C5 | [`jump_quad`](#jump_quad) |
| C6 | [`move_vec_spiral`](#move_vec_spiral) |
| C7 00 | [`attacker_char_dir`](#attacker_char_dir) |
| C7 01 | [`reset_char_vec_offset`](#reset_char_vec_offset) |
| C7 02 | [`save_attacker_char_pos`](#save_attacker_char_pos) |
| C7 03 | [`restore_attacker_char_pos`](#restore_attacker_char_pos) |
| C7 04 | [`vec_to_attacker_char_pos`](#vec_to_attacker_char_pos) |
| C7 06 | [`char_pos`](#char_pos) |
| C7 07 | [`update_char_vec_dir_walk`](#update_char_vec_dir_walk) |
| C7 08 | [`calc_vec_rel`](#calc_vec_rel) |
| C7 09 | [`update_char_vec_dir_jump`](#update_char_vec_dir_jump) |
| C7 0B | [`play_song`](#play_song), [`event_sfx`](#event_sfx), [`set_sound_vol`](#set_sound_vol), [`set_song_vol`](#set_song_vol), [`set_sfx_vol`](#set_sfx_vol) |
| C7 0C | [`change_char_gfx`](#change_char_gfx) |
| C7 0D | [`tritoch_sparkle`](#tritoch_sparkle) |
| C7 0E | [`shake_bg`](#shake_bg) |
| C7 10 | [`show_char`](#show_char) |
| C7 11 | [`disable_run`](#disable_run) |
| C8 | [`attacker_action`](#attacker_action) |
| CA | [`normal_action_speed`](#normal_action_speed), [`double_action_speed`](#double_action_speed) |
| CB | [`enable_echo_sprites`](#enable_echo_sprites), [`disable_echo_sprites`](#disable_echo_sprites) |
| D0 | [`sprite_priority`](#sprite_priority) |
| D1 | [`normal_draw_order`](#normal_draw_order), [`fixed_draw_order`](#fixed_draw_order) |
| D2 | [`set_vec_target`](#set_vec_target) |
| D3 | [`move_circle_to_attacker_char`](#move_circle_to_attacker_char) |
| D4 | [`color_math`](#color_math) |
| D5 | [`flip_monster`](#flip_monster) |
| D6 | [`scroll_bg`](#scroll_bg) |
| D7 | [`update_fire_dance`](#update_fire_dance) |
| D8 | [`update_bum_rush`](#update_bum_rush) |
| D9 | [`attacker_priority`](#attacker_priority) |
| DA | [`move_tornado`](#move_tornado) |
| DB | [`jump_step`](#jump_step) |
| DC | [`update_triangle_2d`](#update_triangle_2d) |
| DD | [`init_triangle`](#init_triangle) |
| DE | [`move_triangle_to_attacker`](#move_triangle_to_attacker) |
| DF | [`move_triangle_to_target`](#move_triangle_to_target) |
| E0 | [`move_triangle`](#move_triangle), [`zoom_triangle`](#zoom_triangle), [`rotate_triangle`](#rotate_triangle) |
| E1 | [`hide_attacker_monster`](#hide_attacker_monster), [`hide_attacker_char`](#hide_attacker_char), [`show_attacker_monster`](#show_attacker_monster), [`show_attacker_char`](#show_attacker_char) |
| E2 | [`move_vec_monster`](#move_vec_monster) |
| E4 | [`calc_vec_jump`](#calc_vec_jump) |
| E5 | [`move_vec_char`](#move_vec_char) |
| E7 | [`calc_vec_char`](#calc_vec_char) |
| E8 | [`move_polar`](#move_polar) |
| E9 | [`move_rand`](#move_rand) |
| EA | [`bg_screen_pos`](#bg_screen_pos) |
| EB | [`jump_thread`](#jump_thread) |
| EC | [`change_anim_layer`](#change_anim_layer) |
| ED | [`move_vec_grav_bomb`](#move_vec_grav_bomb) |
| EE | [`target_priority`](#target_priority) |
| EF | [`move_ellipse`](#move_ellipse) |
| F0 | [`jump_target`](#jump_target) |
| F1 | [`hide_target_monsters`](#hide_target_monsters), [`hide_target_chars`](#hide_target_chars), [`show_target_monsters`](#show_target_monsters), [`show_target_chars`](#show_target_chars) |
| F2 | [`calc_vec_reverse`](#calc_vec_reverse) |
| F3 | [`jump_attacker`](#jump_attacker) |
| F4 | [`front_sprite`](#front_sprite), [`back_sprite`](#back_sprite) |
| F6 | [`update_triangle_3d`](#update_triangle_3d) |
| F7 | [`wait_scanline`](#wait_scanline) |
| F8 | [`jump_magitek`](#jump_magitek) |
| F9 | [`magitek_action`](#magitek_action), [`magitek_target_action`](#magitek_target_action) |
| FA | [`jump`](#jump) |
| FF | [`end_anim_script`](#end_anim_script) |

## Command descriptions

### Battle event command descriptions

#### `add_char_target`

Syntax: `add_char_target <val>` \
Opcodes: `BATTLE_EVENT_CMD::ADD_CHAR_TARGET`

#### `all_chars_event_anim`

Syntax: `all_chars_event_anim <_b_cmd_impl BATTLE_EVENT_CMD::ALL_CHARS_ANIM>` \
Opcodes: `BATTLE_EVENT_CMD::ALL_CHARS_ANIM`

#### `attack_event_anim`

Syntax: `attack_event_anim <anim_id>, <attacker_id>, <anim_targets>` \
Opcodes: `BATTLE_EVENT_CMD::ATTACK_ANIM`

#### `battle_dlg`

Syntax: `battle_dlg <val>, <window_pos>` \
Opcodes: `BATTLE_DLG_WINDOW_POS::BOTTOM`

#### `char_event_anim`

Syntax: `char_event_anim <slot>, <addr>, <char_id>` \
Opcodes: `BATTLE_EVENT_CMD::CHAR_1_ANIM + EVENT_ANIM_SLOT::slot`

#### `close_dlg_window`

Syntax: `close_dlg_window <_b_cmd_impl BATTLE_EVENT_CMD::CLOSE_DLG>` \
Opcodes: `BATTLE_EVENT_CMD::CLOSE_DLG`

#### `end_battle_event`

Syntax: `end_battle_event <_b_cmd_impl BATTLE_EVENT_CMD::TERMINATE>` \
Opcodes: `BATTLE_EVENT_CMD::TERMINATE`

#### `exec_event_anim`

Syntax: `exec_event_anim <_b_cmd_impl BATTLE_EVENT_CMD::EXEC_ANIM>` \
Opcodes: `BATTLE_EVENT_CMD::EXEC_ANIM`

#### `hide_char_menu`

Syntax: `hide_char_menu <val>` \
Opcodes: `BATTLE_EVENT_CMD::SHOW_CHAR_MENU`

#### `monster_event_anim`

Syntax: `monster_event_anim <slot>, <addr>, <char_id>` \
Opcodes: `BATTLE_EVENT_CMD::MONSTER_1_ANIM + EVENT_ANIM_SLOT::slot`

#### `open_dlg_window`

Syntax: `open_dlg_window <_b_cmd_impl BATTLE_EVENT_CMD::OPEN_DLG>` \
Opcodes: `BATTLE_EVENT_CMD::OPEN_DLG`

#### `remove_char_target`

Syntax: `remove_char_target <val>` \
Opcodes: `BATTLE_EVENT_CMD::ADD_CHAR_TARGET`

#### `reset_event_anim`

Syntax: `reset_event_anim <_b_cmd_impl BATTLE_EVENT_CMD::RESET_ANIM>` \
Opcodes: `BATTLE_EVENT_CMD::RESET_ANIM`

#### `show_char_menu`

Syntax: `show_char_menu <val>` \
Opcodes: `BATTLE_EVENT_CMD::SHOW_CHAR_MENU`

### Animation script command descriptions

#### `align_bg3_vscroll`

Syntax: `align_bg3_vscroll` \
Opcodes: `$80 $70`

Makes the bg3 hdma data follow the vertical position of the bg3 thread.

#### `anim_draw_order`

Syntax: `anim_draw_order <val>` \
Opcodes: `$8E`

Changes the draw order of animation sprites to one of the following:

- `FRONT`: Animation sprites are in front of character and monster sprites
- `BACK`: Animation sprites are behind character and monster sprites
- `RIGHT_HAND`: Animation sprites are shown behind character sprites if facing
left, or in front of character sprites if facing right
- `LEFT_HAND`: Animation sprites are shown in front of character sprites if facing
left, or behind character sprites if facing right (default)

#### `anim_loop`

Syntax: `anim_loop <count>` \
Opcodes: `$8B`

Start an animated loop, repeating `count` times. The loop ends
at [`end_anim_loop`](#end_anim_loop)

#### `anim_loop_per_thread`

Syntax: `anim_loop_per_thread` \
Opcodes: `$9F`

#### `anim_priority`

Syntax: `anim_priority <val>` \
Opcodes: `$90`

#### `anim_speed`

Syntax: `anim_speed <val>` \
Opcodes: `$84`

Set the animation speed. See [`frame`](#frame) for how frame durations are
calculated.

#### `anim_sprite_pal`

Syntax: `anim_sprite_pal <val>` \
Opcodes: `$99`

#### `anim_target_pal`

Syntax: `anim_target_pal` \
Opcodes: `$80 $3B`

#### `attacker_action`

Syntax: `attacker_action <val>` \
Opcodes: `$C8`

#### `attacker_char_dir`

Syntax: `attacker_char_dir <val>` \
Opcodes: `$C7 $00`

#### `attacker_frame`

Syntax: `attacker_frame <left>, <right>` \
Opcodes: `$81`

#### `attacker_priority`

Syntax: `attacker_priority <val>` \
Opcodes: `$D9`

#### `auto_frame`

Syntax: `auto_frame <speed>, <range>` \
Opcodes: `$98`

#### `back_sprite`

Syntax: `back_sprite` \
Opcodes: `$F4`

Show this sprite behind other sprites

#### `bg1_gfx_location`

Syntax: `bg1_gfx_location <val>` \
Opcodes: `$80 $47`

#### `bg1_scroll_goner`

Syntax: `bg1_scroll_goner` \
Opcodes: `$80 $56`

#### `bg1_tilemap_location`

Syntax: `bg1_tilemap_location <val>` \
Opcodes: `$80 $46`

#### `bg1_window`

Syntax: `bg1_window <val>` \
Opcodes: `$80 $45`

#### `bg3_window`

Syntax: `bg3_window <val>` \
Opcodes: `$80 $57`

#### `bg_attacker_draw_order`

Syntax: `bg_attacker_draw_order` \
Opcodes: `$80 $69`

#### `bg_screen_pos`

Syntax: `bg_screen_pos <layer>, <val>` \
Opcodes: `$EA`

#### `bg_target_draw_order`

Syntax: `bg_target_draw_order` \
Opcodes: `$80 $17`

#### `blank_frame`

Syntax: `blank_frame <count>` \
Opcodes: `$00-$7F`

#### `block_draw_order`

Syntax: `block_draw_order <val>` \
Opcodes: `$9B`

#### `calc_vec`

Syntax: `calc_vec` \
Opcodes: `$95`

#### `calc_vec_boomerang`

Syntax: `calc_vec_boomerang <val>` \
Opcodes: `$97`

#### `calc_vec_char`

Syntax: `calc_vec_char` \
Opcodes: `$E7`

#### `calc_vec_grav_bomb`

Syntax: `calc_vec_grav_bomb` \
Opcodes: `$80 $0F`

#### `calc_vec_jump`

Syntax: `calc_vec_jump` \
Opcodes: `$E4`

#### `calc_vec_rand`

Syntax: `calc_vec_rand` \
Opcodes: `$94`

#### `calc_vec_rel`

Syntax: `calc_vec_rel <xy_pos>` \
Opcodes: `$C7 $08`

#### `calc_vec_reverse`

Syntax: `calc_vec_reverse` \
Opcodes: `$F2`

#### `calc_vec_spiral`

Syntax: `calc_vec_spiral` \
Opcodes: `$80 $3D`

#### `calc_vec_triangle`

Syntax: `calc_vec_triangle` \
Opcodes: `$80 $4D`

#### `call`

Syntax: `call <addr>` \
Opcodes: `$BF`

#### `change_anim_layer`

Syntax: `change_anim_layer <val>` \
Opcodes: `$EC`

#### `change_char_gfx`

Syntax: `change_char_gfx <char_id>, <gfx_id>` \
Opcodes: `$C7 $0C`

#### `char_pos`

Syntax: `char_pos <xy_pos>` \
Opcodes: `$C7 $06`

#### `char_priority`

Syntax: `char_priority <val>` \
Opcodes: `$80 $28`

#### `chars_run_left`

Syntax: `chars_run_left` \
Opcodes: `$80 $79`

#### `chars_run_right`

Syntax: `chars_run_right` \
Opcodes: `$80 $7A`

#### `circle_shape`

Syntax: `circle_shape <val>` \
Opcodes: `$80 $58`

#### `clear_bg_frames`

Syntax: `clear_bg_frames` \
Opcodes: `$80 $6C`

#### `clear_pos_offset`

Syntax: `clear_pos_offset` \
Opcodes: `$80 $01`

#### `color_math`

Syntax: `color_math <math_flags>, <main_layers>, <sub_layers>` \
Opcodes: `$D4`

#### `copy_monster_pal_color_math`

Syntax: `copy_monster_pal_color_math` \
Opcodes: `$80 $34`

#### `cycle_pal`

Syntax: `cycle_pal <pal_id>, <rate>, <color_range>` \
Opcodes: `$A3`

#### `dec_brightness`

Syntax: `dec_brightness` \
Opcodes: `$80 $1C`

#### `dice_roll`

Syntax: `dice_roll <val>` \
Opcodes: `$80 $73`

#### `disable_char_pal_update`

Syntax: `disable_char_pal_update` \
Opcodes: `$80 $26`

#### `disable_echo_sprites`

Syntax: `disable_echo_sprites <delay>` \
Opcodes: `$CB`

#### `disable_kefka_head_shake`

Syntax: `disable_kefka_head_shake` \
Opcodes: `$80 $89`

#### `disable_menu`

Syntax: `disable_menu` \
Opcodes: `$80 $6D`

#### `disable_monster_color_math`

Syntax: `disable_monster_color_math` \
Opcodes: `$80 $36`

#### `disable_run`

Syntax: `disable_run` \
Opcodes: `$C7 $11`

#### `disable_step_back`

Syntax: `disable_step_back` \
Opcodes: `$80 $4A`

#### `disable_vertical_image`

Syntax: `disable_vertical_image` \
Opcodes: `$80 $51`

#### `double_action_speed`

Syntax: `double_action_speed` \
Opcodes: `$CA`

#### `enable_char_pal_update`

Syntax: `enable_char_pal_update` \
Opcodes: `$80 $26`

#### `enable_echo_sprites`

Syntax: `enable_echo_sprites <delay>` \
Opcodes: `$CB`

#### `enable_kefka_head_shake`

Syntax: `enable_kefka_head_shake` \
Opcodes: `$80 $89`

#### `enable_monster_color_math`

Syntax: `enable_monster_color_math` \
Opcodes: `$80 $35`

#### `enable_vertical_image`

Syntax: `enable_vertical_image` \
Opcodes: `$80 $51`

#### `end_anim_loop`

Syntax: `end_anim_loop` \
Opcodes: `$8C`

#### `end_anim_script`

Syntax: `end_anim_script` \
Opcodes: `$FF`

#### `end_loop`

Syntax: `end_loop` \
Opcodes: `$8A`

#### `event_sfx`

Syntax: `event_sfx <sfx>, <pan>` \
Opcodes: `$C7 $0B`

#### `fight_anim`

Syntax: `fight_anim <val>` \
Opcodes: `$88`

#### `fixed_draw_order`

Syntax: `fixed_draw_order` \
Opcodes: `$D1`

#### `flip_chars`

Syntax: `flip_chars` \
Opcodes: `$80 $7B`

#### `flip_monster`

Syntax: `flip_monster <val>` \
Opcodes: `$D5`

#### `flip_target_dir`

Syntax: `flip_target_dir <left>, <right>` \
Opcodes: `$9E`

#### `frame`

Syntax: `frame <frame_id>, [count=1]` \
Opcodes: `$00-$7F`

Show animation frame `frame_id`. The frame duration in seconds is
`count` * S / 60, where S is the current animation speed.

#### `front_sprite`

Syntax: `front_sprite` \
Opcodes: `$F4`

Show this sprite in front of other sprites.

#### `hflip_anim`

Syntax: `hflip_anim` \
Opcodes: `$A2`

Flip this animation horizontally.

#### `hi_priority_bg3`

Syntax: `hi_priority_bg3` \
Opcodes: `$80 $38`

Set the PPU to use high-priority BG3 mode (priority 1 BG3 tiles are drawn
in front of BG1 and BG2 tiles).

#### `hide_attacker_char`

Syntax: `hide_attacker_char` \
Opcodes: `$E1`

Hide the attacking character.

#### `hide_attacker_monster`

Syntax: `hide_attacker_monster` \
Opcodes: `$E1`

Hide the attacking monster.

#### `hide_bg1_thread`

Syntax: `hide_bg1_thread` \
Opcodes: `$BD`

Hide the BG1 animation thread.

#### `hide_bg3_thread`

Syntax: `hide_bg3_thread` \
Opcodes: `$BD`

Hide the BG3 animation thread.

#### `hide_char_indicator`

Syntax: `hide_char_indicator` \
Opcodes: `$80 $29`

Hide the triangular icon indicating the active character.

#### `hide_chars`

Syntax: `hide_chars` \
Opcodes: `$80 $27`

Hide character (used prior to a summon attack).

#### `hide_monsters`

Syntax: `hide_monsters` \
Opcodes: `$80 $7F`

Hide all monsters (used during boss death animation).

#### `hide_target_chars`

Syntax: `hide_target_chars` \
Opcodes: `$F1`

Hide all character targets.

#### `hide_target_monsters`

Syntax: `hide_target_monsters` \
Opcodes: `$F1`

Hide all monster targets.

#### `ignore_char_vec_offset`

Syntax: `ignore_char_vec_offset` \
Opcodes: `$80 $1B`

#### `init_bg3_hscroll_holy`

Syntax: `init_bg3_hscroll_holy` \
Opcodes: `$80 $1F`

#### `init_bg3_vscroll_holy`

Syntax: `init_bg3_vscroll_holy` \
Opcodes: `$80 $20`

#### `init_blue_gradient`

Syntax: `init_blue_gradient <val>` \
Opcodes: `$80 $3A`

#### `init_bum_rush_pos`

Syntax: `init_bum_rush_pos` \
Opcodes: `$80 $05`

#### `init_circle`

Syntax: `init_circle <init_xy>, <init_size>, <final_xy>, <final_size>, <speed>` \
Opcodes: `$A5`

#### `init_mind_blast_scroll`

Syntax: `init_mind_blast_scroll` \
Opcodes: `$80 $5B`

#### `init_monster_jump_pos`

Syntax: `init_monster_jump_pos` \
Opcodes: `$80 $0E`

#### `init_moon_song_effect`

Syntax: `init_moon_song_effect` \
Opcodes: `$80 $43`

#### `init_polar`

Syntax: `init_polar` \
Opcodes: `$80 $12`

#### `init_quasar_scroll`

Syntax: `init_quasar_scroll` \
Opcodes: `$80 $55`

#### `init_scroll_wave`

Syntax: `init_scroll_wave <layer>, <amplitude>, <frequency>, <direction>` \
Opcodes: `$AC`

#### `init_triangle`

Syntax: `init_triangle <xy_pos>, <size>, <angle>` \
Opcodes: `$DD`

#### `init_white_wind_scroll`

Syntax: `init_white_wind_scroll` \
Opcodes: `$80 $22`

#### `invalidate_monster_entry`

Syntax: `invalidate_monster_entry` \
Opcodes: `$80 $1A`

#### `invisible_monster`

Syntax: `invisible_monster` \
Opcodes: `$80 $48`

#### `jump`

Syntax: `jump <addr>` \
Opcodes: `$FA`

#### `jump_attacker`

Syntax: `jump_attacker <char1>, <char2>, <char3>, <char4>, <monster>` \
Opcodes: `$F3`

#### `jump_battle_type`

Syntax: `jump_battle_type <addr_normal>, <addr_back>, <addr_pincer>` \
Opcodes: `$80 $2D`

#### `jump_dir`

Syntax: `jump_dir <addr_left>, <addr_right>` \
Opcodes: `$80 $32`

#### `jump_dragon_horn`

Syntax: `jump_dragon_horn <addr>` \
Opcodes: `$80 $7D`

#### `jump_hit`

Syntax: `jump_hit <addr>` \
Opcodes: `$80 $72`

#### `jump_magitek`

Syntax: `jump_magitek <magitek_addr>, <normal_addr>` \
Opcodes: `$F8`

#### `jump_quad`

Syntax: `jump_quad <hit1>, <hit2>, <hit3>, <hit4>` \
Opcodes: `$C5`

#### `jump_step`

Syntax: `jump_step <addr>` \
Opcodes: `$DB`

#### `jump_target`

Syntax: `jump_target <char1>, <char2>, <char3>, <char4>, <monster>` \
Opcodes: `$F0`

#### `jump_thread`

Syntax: `jump_thread <t1>, <t2>, <t3>, <t4>, <t5>, <t6>, <t7>, <t8>` \
Opcodes: `$EB`

#### `load_bg1_pal`

Syntax: `load_bg1_pal <val>` \
Opcodes: `$80 $2B`

#### `load_bg3_pal`

Syntax: `load_bg3_pal <val>` \
Opcodes: `$80 $2C`

#### `load_chadarnook_bg_pal`

Syntax: `load_chadarnook_bg_pal <val>` \
Opcodes: `$80 $85`

#### `load_crusader_gfx`

Syntax: `load_crusader_gfx` \
Opcodes: `$80 $68`

#### `load_crusader_pal`

Syntax: `load_crusader_pal` \
Opcodes: `$80 $67`

#### `load_sketch_pal`

Syntax: `load_sketch_pal` \
Opcodes: `$80 $18`

#### `loop`

Syntax: `loop <count>` \
Opcodes: `$89`

#### `magitek_action`

Syntax: `magitek_action <frame>, <char_id>` \
Opcodes: `$F9`

#### `magitek_target_action`

Syntax: `magitek_target_action <frame>, <char_id>` \
Opcodes: `$F9`

#### `mainscreen_layers`

Syntax: `mainscreen_layers <val>` \
Opcodes: `$80 $3E`

#### `match_target_dir`

Syntax: `match_target_dir` \
Opcodes: `$9A`

#### `mod_boss_death_pal`

Syntax: `mod_boss_death_pal <colors>, <val>, <num_colors>, <color_offset>` \
Opcodes: `$80 $80`

#### `mode7_flip`

Syntax: `mode7_flip <val>` \
Opcodes: `$80 $42`

#### `mode7_move`

Syntax: `mode7_move <pos_xy>, <zoom_xy>` \
Opcodes: `$80 $41`

#### `mode7_rotate`

Syntax: `mode7_rotate` \
Opcodes: `$80 $5E`

#### `mode7_zoom`

Syntax: `mode7_zoom <zoom_xy>` \
Opcodes: `$80 $41`

#### `monster_target_priority_zero`

Syntax: `monster_target_priority_zero` \
Opcodes: `$80 $8A`

#### `monster_x_offset`

Syntax: `monster_x_offset <val>` \
Opcodes: `$80 $82`

#### `mosaic`

Syntax: `mosaic <layers>, <val>` \
Opcodes: `$BE`

#### `move_anim_to_vec`

Syntax: `move_anim_to_vec` \
Opcodes: `$80 $08`

#### `move_bg1_here`

Syntax: `move_bg1_here` \
Opcodes: `$C4`

#### `move_bg3_here`

Syntax: `move_bg3_here` \
Opcodes: `$C4`

#### `move_block`

Syntax: `move_block` \
Opcodes: `$80 $88`

#### `move_char_row`

Syntax: `move_char_row` \
Opcodes: `$80 $53`

#### `move_circle`

Syntax: `move_circle <xy>, <size>` \
Opcodes: `$A6`

#### `move_circle_to_attacker`

Syntax: `move_circle_to_attacker` \
Opcodes: `$A8`

#### `move_circle_to_attacker_char`

Syntax: `move_circle_to_attacker_char` \
Opcodes: `$D3`

#### `move_circle_to_target`

Syntax: `move_circle_to_target` \
Opcodes: `$C3`

#### `move_ellipse`

Syntax: `move_ellipse <radius>, <angle>` \
Opcodes: `$EF`

#### `move_polar`

Syntax: `move_polar <radius>, <angle>` \
Opcodes: `$E8`

#### `move_rand`

Syntax: `move_rand <xy>` \
Opcodes: `$E9`

#### `move_to_attacker`

Syntax: `move_to_attacker` \
Opcodes: `$85`

#### `move_to_attacker_char`

Syntax: `move_to_attacker_char` \
Opcodes: `$80 $4F`

#### `move_to_first_thread`

Syntax: `move_to_first_thread` \
Opcodes: `$80 $0C`

#### `move_to_prev_thread`

Syntax: `move_to_prev_thread` \
Opcodes: `$80 $44`

#### `move_to_target`

Syntax: `move_to_target` \
Opcodes: `$80 $10`

#### `move_to_weapon_attacker`

Syntax: `move_to_weapon_attacker` \
Opcodes: `$91`

#### `move_tornado`

Syntax: `move_tornado <xy_speed>` \
Opcodes: `$DA`

#### `move_tornado_to_anim`

Syntax: `move_tornado_to_anim` \
Opcodes: `$80 $07`

#### `move_triangle`

Syntax: `move_triangle <xy>, <size>, <angle>` \
Opcodes: `$E0`

#### `move_triangle_here`

Syntax: `move_triangle_here` \
Opcodes: `$80 $4C`

#### `move_triangle_to_attacker`

Syntax: `move_triangle_to_attacker` \
Opcodes: `$DE`

#### `move_triangle_to_target`

Syntax: `move_triangle_to_target` \
Opcodes: `$DF`

#### `move_vec`

Syntax: `move_vec <addr>, <speed>` \
Opcodes: `$92`

#### `move_vec_arc`

Syntax: `move_vec_arc <addr>, <speed>` \
Opcodes: `$C1`

#### `move_vec_boomerang`

Syntax: `move_vec_boomerang <addr>, <val>` \
Opcodes: `$96`

#### `move_vec_char`

Syntax: `move_vec_char <addr>, <speed>, <height>` \
Opcodes: `$E5`

#### `move_vec_grav_bomb`

Syntax: `move_vec_grav_bomb <addr>, <speed>` \
Opcodes: `$ED`

#### `move_vec_jump`

Syntax: `move_vec_jump <addr>, <speed>` \
Opcodes: `$A0`

#### `move_vec_monster`

Syntax: `move_vec_monster <addr>, <speed>` \
Opcodes: `$E2`

#### `move_vec_spiral`

Syntax: `move_vec_spiral <addr>, <speed>` \
Opcodes: `$C6`

#### `move_xy`

Syntax: `move_xy <xy_pos>` \
Opcodes: `$80 $2E`

#### `normal_action_speed`

Syntax: `normal_action_speed` \
Opcodes: `$CA`

#### `normal_draw_order`

Syntax: `normal_draw_order` \
Opcodes: `$D1`

#### `play_song`

Syntax: `play_song <song_id>, <volume>` \
Opcodes: `$C7 $0B`

#### `rand_angle`

Syntax: `rand_angle` \
Opcodes: `$80 $11`

#### `rand_bg3_hscroll`

Syntax: `rand_bg3_hscroll <val>` \
Opcodes: `$80 $50`

#### `rand_sprite_pal`

Syntax: `rand_sprite_pal` \
Opcodes: `$80 $49`

#### `rand_vec`

Syntax: `rand_vec` \
Opcodes: `$80 $04`

#### `realign_to_target_bottom`

Syntax: `realign_to_target_bottom` \
Opcodes: `$80 $6A`

#### `realign_to_target_center`

Syntax: `realign_to_target_center` \
Opcodes: `$80 $6B`

#### `reset_char_vec_offset`

Syntax: `reset_char_vec_offset` \
Opcodes: `$C7 $01`

#### `reset_ellipse`

Syntax: `reset_ellipse` \
Opcodes: `$80 $16`

#### `reset_frame_offset`

Syntax: `reset_frame_offset` \
Opcodes: `$80 $4E`

#### `reset_gradient`

Syntax: `reset_gradient` \
Opcodes: `$80 $37`

#### `reset_mind_blast_scroll`

Syntax: `reset_mind_blast_scroll` \
Opcodes: `$80 $5C`

#### `reset_pos_offset`

Syntax: `reset_pos_offset` \
Opcodes: `$80 $66`

#### `reset_scroll_hdma`

Syntax: `reset_scroll_hdma <layer>` \
Opcodes: `$80 $25`

#### `reset_tornado_pos`

Syntax: `reset_tornado_pos` \
Opcodes: `$80 $06`

#### `restore_attacker_char_pos`

Syntax: `restore_attacker_char_pos` \
Opcodes: `$C7 $03`

#### `restore_attacker_dir`

Syntax: `restore_attacker_dir` \
Opcodes: `$80 $03`

#### `restore_chadarnook_pos`

Syntax: `restore_chadarnook_pos` \
Opcodes: `$80 $84`

#### `restore_char_pal`

Syntax: `restore_char_pal` \
Opcodes: `$80 $71`

#### `restore_seize_char_pos`

Syntax: `restore_seize_char_pos` \
Opcodes: `$80 $78`

#### `restore_target_pal`

Syntax: `restore_target_pal` \
Opcodes: `$80 $3C`

#### `return`

Syntax: `return` \
Opcodes: `$C0`

#### `rotate_triangle`

Syntax: `rotate_triangle <angle>` \
Opcodes: `$E0`

#### `save_attacker_char_pos`

Syntax: `save_attacker_char_pos` \
Opcodes: `$C7 $02`

#### `save_attacker_dir`

Syntax: `save_attacker_dir` \
Opcodes: `$80 $02`

#### `save_chadarnook_pos`

Syntax: `save_chadarnook_pos` \
Opcodes: `$80 $83`

#### `save_seize_char_pos`

Syntax: `save_seize_char_pos` \
Opcodes: `$80 $77`

#### `screen_mode`

Syntax: `screen_mode <val>` \
Opcodes: `$80 $40`

#### `scroll_bg`

Syntax: `scroll_bg <xy>` \
Opcodes: `$D6`

#### `set_scroll_hdma`

Syntax: `set_scroll_hdma <layer>, <val>` \
Opcodes: `$AD`

#### `set_sfx_vol`

Syntax: `set_sfx_vol <val>` \
Opcodes: `$C7 $0B`

#### `set_song_vol`

Syntax: `set_song_vol <val>` \
Opcodes: `$C7 $0B`

#### `set_sound_vol`

Syntax: `set_sound_vol <val>` \
Opcodes: `$C7 $0B`

#### `set_target_char_return`

Syntax: `set_target_char_return` \
Opcodes: `$80 $00`

#### `set_vec_target`

Syntax: `set_vec_target <xy_pos>` \
Opcodes: `$D2`

#### `sfx`

Syntax: `sfx <val>, <pan>` \
Opcodes: `$80`

#### `shake_bg`

Syntax: `shake_bg <val>` \
Opcodes: `$C7 $0E`

#### `show_attacker_char`

Syntax: `show_attacker_char` \
Opcodes: `$E1`

#### `show_attacker_monster`

Syntax: `show_attacker_monster` \
Opcodes: `$E1`

#### `show_bg1_thread`

Syntax: `show_bg1_thread` \
Opcodes: `$BD`

#### `show_bg3_thread`

Syntax: `show_bg3_thread` \
Opcodes: `$BD`

#### `show_char`

Syntax: `show_char <val>` \
Opcodes: `$C7 $10`

#### `show_char_indicator`

Syntax: `show_char_indicator` \
Opcodes: `$80 $29`

#### `show_chars`

Syntax: `show_chars` \
Opcodes: `$80 $27`

#### `show_target_chars`

Syntax: `show_target_chars` \
Opcodes: `$F1`

#### `show_target_monsters`

Syntax: `show_target_monsters` \
Opcodes: `$F1`

#### `sprite_priority`

Syntax: `sprite_priority <val>` \
Opcodes: `$D0`

#### `swap_attacker_and_target`

Syntax: `swap_attacker_and_target` \
Opcodes: `$80 $7C`

#### `target_frame`

Syntax: `target_frame <left>, <right>` \
Opcodes: `$82`

#### `target_imp`

Syntax: `target_imp` \
Opcodes: `$80 $13`

#### `target_priority`

Syntax: `target_priority <val>` \
Opcodes: `$EE`

#### `target_vanish`

Syntax: `target_vanish` \
Opcodes: `$80 $14`

#### `toggle_attacker_status`

Syntax: `toggle_attacker_status <val>` \
Opcodes: `$80 $60`

#### `toggle_char_row`

Syntax: `toggle_char_row` \
Opcodes: `$80 $54`

#### `tritoch_sparkle`

Syntax: `tritoch_sparkle <val>` \
Opcodes: `$C7 $0D`

#### `unknown_sfx`

Syntax: `unknown_sfx` \
Opcodes: `$80 $8B`

#### `unpause_layer`

Syntax: `unpause_layer <val>` \
Opcodes: `$C2`

#### `update_bg3_scroll_holy`

Syntax: `update_bg3_scroll_holy` \
Opcodes: `$80 $1E`

#### `update_blue_gradient`

Syntax: `update_blue_gradient <val>` \
Opcodes: `$80 $39`

#### `update_bum_rush`

Syntax: `update_bum_rush <addr>, <x1>, <x2>` \
Opcodes: `$D8`

#### `update_char_vec_dir_jump`

Syntax: `update_char_vec_dir_jump` \
Opcodes: `$C7 $09`

#### `update_char_vec_dir_walk`

Syntax: `update_char_vec_dir_walk` \
Opcodes: `$C7 $07`

#### `update_circle`

Syntax: `update_circle` \
Opcodes: `$A7`

#### `update_ellipse_priority`

Syntax: `update_ellipse_priority` \
Opcodes: `$80 $21`

#### `update_evil_toot`

Syntax: `update_evil_toot <height>, <speed>, <angle>` \
Opcodes: `$80 $62`

#### `update_eyedrop`

Syntax: `update_eyedrop <height>, <speed>, <angle>` \
Opcodes: `$80 $61`

#### `update_fire_dance`

Syntax: `update_fire_dance <val>` \
Opcodes: `$D7`

#### `update_genju_pre_anim`

Syntax: `update_genju_pre_anim` \
Opcodes: `$80 $0B`

#### `update_megazerk_gradient`

Syntax: `update_megazerk_gradient <val>` \
Opcodes: `$80 $4B`

#### `update_mind_blast_scroll`

Syntax: `update_mind_blast_scroll` \
Opcodes: `$80 $5A`

#### `update_moon_song_effect`

Syntax: `update_moon_song_effect` \
Opcodes: `$80 $43`

#### `update_orbit_16`

Syntax: `update_orbit_16` \
Opcodes: `$80 $52`

#### `update_orbit_32`

Syntax: `update_orbit_32` \
Opcodes: `$80 $1D`

#### `update_priority_tornado`

Syntax: `update_priority_tornado` \
Opcodes: `$80 $09`

#### `update_quasar_scroll`

Syntax: `update_quasar_scroll` \
Opcodes: `$80 $55`

#### `update_rainbow_gradient`

Syntax: `update_rainbow_gradient <val>` \
Opcodes: `$80 $33`

#### `update_rainbow_pal`

Syntax: `update_rainbow_pal` \
Opcodes: `$80 $65`

#### `update_scroll_wave`

Syntax: `update_scroll_wave <layer>, <direction>` \
Opcodes: `$AE`

#### `update_seize_stretch`

Syntax: `update_seize_stretch <val>` \
Opcodes: `$80 $76`

#### `update_sketch_pos`

Syntax: `update_sketch_pos` \
Opcodes: `$80 $19`

#### `update_super_ball`

Syntax: `update_super_ball <height>, <speed>, <angle>` \
Opcodes: `$80 $75`

#### `update_triangle_2d`

Syntax: `update_triangle_2d` \
Opcodes: `$DC`

#### `update_triangle_3d`

Syntax: `update_triangle_3d` \
Opcodes: `$F6`

#### `update_vec_wave`

Syntax: `update_vec_wave` \
Opcodes: `$80 $5D`

#### `update_vec_wave_narrow`

Syntax: `update_vec_wave_narrow <val>` \
Opcodes: `$80 $63`

#### `update_vec_wave_wide`

Syntax: `update_vec_wave_wide <val>` \
Opcodes: `$80 $31`

#### `update_white_pre_anim`

Syntax: `update_white_pre_anim` \
Opcodes: `$80 $0A`

#### `update_white_wind_scroll`

Syntax: `update_white_wind_scroll` \
Opcodes: `$80 $23`

#### `update_wide_blue_gradient`

Syntax: `update_wide_blue_gradient <val>` \
Opcodes: `$80 $5F`

#### `update_window_hdma`

Syntax: `update_window_hdma` \
Opcodes: `$80 $6F`

#### `use_8x8_bg1_tiles`

Syntax: `use_8x8_bg1_tiles` \
Opcodes: `$80 $64`

#### `validate_monster_entry`

Syntax: `validate_monster_entry` \
Opcodes: `$80 $1A`

#### `vec_offset`

Syntax: `vec_offset <val>` \
Opcodes: `$93`

#### `vec_to_attacker_char_pos`

Syntax: `vec_to_attacker_char_pos` \
Opcodes: `$C7 $04`

#### `vflip_target_char`

Syntax: `vflip_target_char` \
Opcodes: `$80 $7E`

#### `wait_bg1_reach_target`

Syntax: `wait_bg1_reach_target` \
Opcodes: `$80 $3F`

#### `wait_scanline`

Syntax: `wait_scanline <val>` \
Opcodes: `$F7`

#### `window2_size`

Syntax: `window2_size <val>` \
Opcodes: `$80 $59`

#### `zoom_circle`

Syntax: `zoom_circle <size>` \
Opcodes: `$A6`

#### `zoom_triangle`

Syntax: `zoom_triangle <size>, <angle>` \
Opcodes: `$E0`
