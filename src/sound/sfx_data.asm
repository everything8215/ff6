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

; c5/205e
SfxPtrs:
        spc_block

.repeat 256, i
        .addr .ident(.sprintf("SfxScript_%d_1", i)) - SfxStart + $3000
        .addr .ident(.sprintf("SfxScript_%d_2", i)) - SfxStart + $3000
.endrep

; c5/245e
SfxStart:
        .scope SfxScript_0
        .include "assets/mml/sfx/pre_lore.asm"
        .endscope
        .scope SfxScript_1
        .include "assets/mml/sfx/pre_black.asm"
        .endscope
        .scope SfxScript_2
        .include "assets/mml/sfx/pre_white_effect.asm"
        .endscope
        .scope SfxScript_3
        .include "assets/mml/sfx/pre_genju_a.asm"
        .endscope
        .scope SfxScript_4
        .include "assets/mml/sfx/escape.asm"
        .endscope
        .scope SfxScript_5
        .include "assets/mml/sfx/ultima.asm"
        .endscope
        .scope SfxScript_6
        .include "assets/mml/sfx/quake.asm"
        .endscope
        .scope SfxScript_7
        .include "assets/mml/sfx/haste.asm"
        .endscope
        .scope SfxScript_8
        .include "assets/mml/sfx/palidor.asm"
        .endscope
        .scope SfxScript_9
        .include "assets/mml/sfx/scan.asm"
        .endscope
        .scope SfxScript_10
        .include "assets/mml/sfx/rasp_a.asm"
        .endscope
        .scope SfxScript_11
        .include "assets/mml/sfx/rasp_b.asm"
        .endscope
        .scope SfxScript_12
        .include "assets/mml/sfx/shiva.asm"
        .endscope
        .scope SfxScript_13
        .include "assets/mml/sfx/miss.asm"
        .endscope
        .scope SfxScript_14
        .include "assets/mml/sfx/ramuh.asm"
        .endscope
        .scope SfxScript_15
        .include "assets/mml/sfx/siren.asm"
        .endscope
        .scope SfxScript_16
        .include "assets/mml/sfx/bum_rush.asm"
        .endscope
        .scope SfxScript_17
        .include "assets/mml/sfx/alexandr_a.asm"
        .endscope
        .scope SfxScript_18
        .include "assets/mml/sfx/alexandr_b.asm"
        .endscope
        .scope SfxScript_19
        .include "assets/mml/sfx/flare_b.asm"
        .endscope
        .scope SfxScript_20
        .include "assets/mml/sfx/phoenix.asm"
        .endscope
        .scope SfxScript_21
        .include "assets/mml/sfx/thundaga.asm"
        .endscope
        .scope SfxScript_22
        .include "assets/mml/sfx/fire.asm"
        .endscope
        .scope SfxScript_23
        .include "assets/mml/sfx/blizzard.asm"
        .endscope
        .scope SfxScript_24
        .include "assets/mml/sfx/drain.asm"
        .endscope
        .scope SfxScript_25
        .include "assets/mml/sfx/firaga.asm"
        .endscope
        .scope SfxScript_26
        .include "assets/mml/sfx/meteor.asm"
        .endscope
        .scope SfxScript_27
        .include "assets/mml/sfx/treasure_pot.asm"
        .endscope
        .scope SfxScript_28
        .include "assets/mml/sfx/air_anchor.asm"
        .endscope
        .scope SfxScript_29
        .include "assets/mml/sfx/smoke_bomb.asm"
        .endscope
        .scope SfxScript_30
        .include "assets/mml/sfx/fenix_down.asm"
        .endscope
        .scope SfxScript_31
        .include "assets/mml/sfx/demi.asm"
        .endscope
        .scope SfxScript_32
        .include "assets/mml/sfx/poison.asm"
        .endscope
        .scope SfxScript_33
        .include "assets/mml/sfx/pummel.asm"
        .endscope
        .scope SfxScript_34
        .include "assets/mml/sfx/bio.asm"
        .endscope
        .scope SfxScript_35
        .include "assets/mml/sfx/esuna.asm"
        .endscope
        .scope SfxScript_36
        .include "assets/mml/sfx/dezone.asm"
        .endscope
        .scope SfxScript_37
        .include "assets/mml/sfx/terrato.asm"
        .endscope
        .scope SfxScript_38
        .include "assets/mml/sfx/ifrit.asm"
        .endscope
        .scope SfxScript_39
        .include "assets/mml/sfx/starlet.asm"
        .endscope
        .scope SfxScript_40
        .include "assets/mml/sfx/event_jump.asm"
        .endscope
        .scope SfxScript_41
        .include "assets/mml/sfx/cure_b.asm"
        .endscope
        .scope SfxScript_42
        .include "assets/mml/sfx/cure_a.asm"
        .endscope
        .scope SfxScript_43
        .include "assets/mml/sfx/tornado.asm"
        .endscope
        .scope SfxScript_44
        .include "assets/mml/sfx/door_open.asm"
        .endscope
        .scope SfxScript_45
        .include "assets/mml/sfx/monster_death.asm"
        .endscope
        .scope SfxScript_46
        .include "assets/mml/sfx/sword.asm"
        .endscope
        .scope SfxScript_47
        .include "assets/mml/sfx/arise.asm"
        .endscope
        .scope SfxScript_48
        .include "assets/mml/sfx/grand_train.asm"
        .endscope
        .scope SfxScript_49
        .include "assets/mml/sfx/flare_a.asm"
        .endscope
        .scope SfxScript_50
        .include "assets/mml/sfx/soul_out.asm"
        .endscope
        .scope SfxScript_51
        .include "assets/mml/sfx/punch.asm"
        .endscope
        .scope SfxScript_52
        .include "assets/mml/sfx/sfx_34.asm"
        .endscope
        .scope SfxScript_53
        .include "assets/mml/sfx/dispel.asm"
        .endscope
        .scope SfxScript_54
        .include "assets/mml/sfx/blizzara_a.asm"
        .endscope
        .scope SfxScript_55
        .include "assets/mml/sfx/blizzara_b.asm"
        .endscope
        .scope SfxScript_56
        .include "assets/mml/sfx/slow.asm"
        .endscope
        .scope SfxScript_57
        .include "assets/mml/sfx/confuse.asm"
        .endscope
        .scope SfxScript_58
        .include "assets/mml/sfx/kirin.asm"
        .endscope
        .scope SfxScript_59
        .include "assets/mml/sfx/carbunkl.asm"
        .endscope
        .scope SfxScript_60
        .include "assets/mml/sfx/shoat.asm"
        .endscope
        .scope SfxScript_61
        .include "assets/mml/sfx/thundara.asm"
        .endscope
        .scope SfxScript_62
        .include "assets/mml/sfx/holy.asm"
        .endscope
        .scope SfxScript_63
        .include "assets/mml/sfx/meltdown.asm"
        .endscope
        .scope SfxScript_64
        .include "assets/mml/sfx/pre_bushido.asm"
        .endscope
        .scope SfxScript_65
        .include "assets/mml/sfx/calmness.asm"
        .endscope
        .scope SfxScript_66
        .include "assets/mml/sfx/fira.asm"
        .endscope
        .scope SfxScript_67
        .include "assets/mml/sfx/thunder.asm"
        .endscope
        .scope SfxScript_68
        .include "assets/mml/sfx/runic.asm"
        .endscope
        .scope SfxScript_69
        .include "assets/mml/sfx/shell.asm"
        .endscope
        .scope SfxScript_70
        .include "assets/mml/sfx/pre_genju_b.asm"
        .endscope
        .scope SfxScript_71
        .include "assets/mml/sfx/quick_a.asm"
        .endscope
        .scope SfxScript_72
        .include "assets/mml/sfx/safe.asm"
        .endscope
        .scope SfxScript_73
        .include "assets/mml/sfx/wrench.asm"
        .endscope
        .scope SfxScript_74
        .include "assets/mml/sfx/chainsaw.asm"
        .endscope
        .scope SfxScript_75
        .include "assets/mml/sfx/raise_a.asm"
        .endscope
        .scope SfxScript_76
        .include "assets/mml/sfx/warp.asm"
        .endscope
        .scope SfxScript_77
        .include "assets/mml/sfx/blizzaga.asm"
        .endscope
        .scope SfxScript_78
        .include "assets/mml/sfx/doom.asm"
        .endscope
        .scope SfxScript_79
        .include "assets/mml/sfx/lagomorph.asm"
        .endscope
        .scope SfxScript_80
        .include "assets/mml/sfx/shock_b.asm"
        .endscope
        .scope SfxScript_81
        .include "assets/mml/sfx/xfer.asm"
        .endscope
        .scope SfxScript_82
        .include "assets/mml/sfx/shock_a.asm"
        .endscope
        .scope SfxScript_83
        .include "assets/mml/sfx/break_a.asm"
        .endscope
        .scope SfxScript_84
        .include "assets/mml/sfx/cleave.asm"
        .endscope
        .scope SfxScript_85
        .include "assets/mml/sfx/kitty.asm"
        .endscope
        .scope SfxScript_86
        .include "assets/mml/sfx/shrapnel.asm"
        .endscope
        .scope SfxScript_87
        .include "assets/mml/sfx/mantra.asm"
        .endscope
        .scope SfxScript_88
        .include "assets/mml/sfx/sleep.asm"
        .endscope
        .scope SfxScript_89
        .include "assets/mml/sfx/vanish.asm"
        .endscope
        .scope SfxScript_90
        .include "assets/mml/sfx/runic_absorb.asm"
        .endscope
        .scope SfxScript_91
        .include "assets/mml/sfx/steal.asm"
        .endscope
        .scope SfxScript_92
        .include "assets/mml/sfx/reflect.asm"
        .endscope
        .scope SfxScript_93
        .include "assets/mml/sfx/fenrir.asm"
        .endscope
        .scope SfxScript_94
        .include "assets/mml/sfx/el_nino.asm"
        .endscope
        .scope SfxScript_95
        .include "assets/mml/sfx/cleansweep.asm"
        .endscope
        .scope SfxScript_96
        .include "assets/mml/sfx/event_hit.asm"
        .endscope
        .scope SfxScript_97
        .include "assets/mml/sfx/sketch.asm"
        .endscope
        .scope SfxScript_98
        .include "assets/mml/sfx/magitek_beam.asm"
        .endscope
        .scope SfxScript_99
        .include "assets/mml/sfx/bio_blaster.asm"
        .endscope
        .scope SfxScript_100
        .include "assets/mml/sfx/fire_dance.asm"
        .endscope
        .scope SfxScript_101
        .include "assets/mml/sfx/retort.asm"
        .endscope
        .scope SfxScript_102
        .include "assets/mml/sfx/sun_bath.asm"
        .endscope
        .scope SfxScript_103
        .include "assets/mml/sfx/berserk.asm"
        .endscope
        .scope SfxScript_104
        .include "assets/mml/sfx/lifeshaver.asm"
        .endscope
        .scope SfxScript_105
        .include "assets/mml/sfx/plasma.asm"
        .endscope
        .scope SfxScript_106
        .include "assets/mml/sfx/jump.asm"
        .endscope
        .scope SfxScript_107
        .include "assets/mml/sfx/pearl_lore.asm"
        .endscope
        .scope SfxScript_108
        .include "assets/mml/sfx/magitek_barrier.asm"
        .endscope
        .scope SfxScript_109
        .include "assets/mml/sfx/magicite.asm"
        .endscope
        .scope SfxScript_110
        .include "assets/mml/sfx/acid_rain.asm"
        .endscope
        .scope SfxScript_111
        .include "assets/mml/sfx/slash.asm"
        .endscope
        .scope SfxScript_112
        .include "assets/mml/sfx/slimer.asm"
        .endscope
        .scope SfxScript_113
        .include "assets/mml/sfx/delta_hit.asm"
        .endscope
        .scope SfxScript_114
        .include "assets/mml/sfx/surge.asm"
        .endscope
        .scope SfxScript_115
        .include "assets/mml/sfx/sand_storm.asm"
        .endscope
        .scope SfxScript_116
        .include "assets/mml/sfx/goner.asm"
        .endscope
        .scope SfxScript_117
        .include "assets/mml/sfx/land_slide.asm"
        .endscope
        .scope SfxScript_118
        .include "assets/mml/sfx/rage_dance.asm"
        .endscope
        .scope SfxScript_119
        .include "assets/mml/sfx/haste_2.asm"
        .endscope
        .scope SfxScript_120
        .include "assets/mml/sfx/magitek_step.asm"
        .endscope
        .scope SfxScript_121
        .include "assets/mml/sfx/aqua_rake.asm"
        .endscope
        .scope SfxScript_122
        .include "assets/mml/sfx/phantom.asm"
        .endscope
        .scope SfxScript_123
        .include "assets/mml/sfx/flash_rain.asm"
        .endscope
        .scope SfxScript_124
        .include "assets/mml/sfx/aura_bolt.asm"
        .endscope
        .scope SfxScript_125
        .include "assets/mml/sfx/cura.asm"
        .endscope
        .scope SfxScript_126
        .include "assets/mml/sfx/snare.asm"
        .endscope
        .scope SfxScript_127
        .include "assets/mml/sfx/odin.asm"
        .endscope
        .scope SfxScript_128
        .include "assets/mml/sfx/bahamut.asm"
        .endscope
        .scope SfxScript_129
        .include "assets/mml/sfx/bismarck.asm"
        .endscope
        .scope SfxScript_130
        .include "assets/mml/sfx/drill.asm"
        .endscope
        .scope SfxScript_131
        .include "assets/mml/sfx/chocobop.asm"
        .endscope
        .scope SfxScript_132
        .include "assets/mml/sfx/quasar.asm"
        .endscope
        .scope SfxScript_133
        .include "assets/mml/sfx/l4_flare.asm"
        .endscope
        .scope SfxScript_134
        .include "assets/mml/sfx/crusader.asm"
        .endscope
        .scope SfxScript_135
        .include "assets/mml/sfx/rippler.asm"
        .endscope
        .scope SfxScript_136
        .include "assets/mml/sfx/diffuser.asm"
        .endscope
        .scope SfxScript_137
        .include "assets/mml/sfx/burning_house.asm"
        .endscope
        .scope SfxScript_138
        .include "assets/mml/sfx/autocrossbow.asm"
        .endscope
        .scope SfxScript_139
        .include "assets/mml/sfx/claw.asm"
        .endscope
        .scope SfxScript_140
        .include "assets/mml/sfx/rod.asm"
        .endscope
        .scope SfxScript_141
        .include "assets/mml/sfx/magicite_pickup.asm"
        .endscope
        .scope SfxScript_142
        .include "assets/mml/sfx/cards.asm"
        .endscope
        .scope SfxScript_143
        .include "assets/mml/sfx/confuser.asm"
        .endscope
        .scope SfxScript_144
        .include "assets/mml/sfx/magitek_missile.asm"
        .endscope
        .scope SfxScript_145
        .include "assets/mml/sfx/needles.asm"
        .endscope
        .scope SfxScript_146
        .include "assets/mml/sfx/train_whistle.asm"
        .endscope
        .scope SfxScript_147
        .include "assets/mml/sfx/stone_a.asm"
        .endscope
        .scope SfxScript_148
        .include "assets/mml/sfx/throw.asm"
        .endscope
        .scope SfxScript_149
        .include "assets/mml/sfx/net.asm"
        .endscope
        .scope SfxScript_150
        .include "assets/mml/sfx/wall_switch.asm"
        .endscope
        .scope SfxScript_151
        .include "assets/mml/sfx/dog_bark.asm"
        .endscope
        .scope SfxScript_152
        .include "assets/mml/sfx/sfx_152.asm"
        .endscope
        .scope SfxScript_153
        .include "assets/mml/sfx/snow_footstep.asm"
        .endscope
        .scope SfxScript_154
        .include "assets/mml/sfx/sfx_154.asm"
        .endscope
        .scope SfxScript_155
        .include "assets/mml/sfx/shock_wave_a.asm"
        .endscope
        .scope SfxScript_156
        .include "assets/mml/sfx/atomic_ray_a.asm"
        .endscope
        .scope SfxScript_157
        .include "assets/mml/sfx/step_mine.asm"
        .endscope
        .scope SfxScript_158
        .include "assets/mml/sfx/regen.asm"
        .endscope
        .scope SfxScript_159
        .include "assets/mml/sfx/flash.asm"
        .endscope
        .scope SfxScript_160
        .include "assets/mml/sfx/shield_block.asm"
        .endscope
        .scope SfxScript_161
        .include "assets/mml/sfx/imp_song.asm"
        .endscope
        .scope SfxScript_162
        .include "assets/mml/sfx/gravity_bomb.asm"
        .endscope
        .scope SfxScript_163
        .include "assets/mml/sfx/blaster.asm"
        .endscope
        .scope SfxScript_164
        .include "assets/mml/sfx/sword_slash.asm"
        .endscope
        .scope SfxScript_165
        .include "assets/mml/sfx/rumble.asm"
        .endscope
        .scope SfxScript_166
        .include "assets/mml/sfx/treasure_chest.asm"
        .endscope
        .scope SfxScript_167
        .include "assets/mml/sfx/sfx_167.asm"
        .endscope
        .scope SfxScript_168
        .include "assets/mml/sfx/spear.asm"
        .endscope
        .scope SfxScript_169
        .include "assets/mml/sfx/umaro_tackle.asm"
        .endscope
        .scope SfxScript_170
        .include "assets/mml/sfx/white_wind.asm"
        .endscope
        .scope SfxScript_171
        .include "assets/mml/sfx/flare_c.asm"
        .endscope
        .scope SfxScript_172
        .include "assets/mml/sfx/quadra_slam.asm"
        .endscope
        .scope SfxScript_173
        .include "assets/mml/sfx/sfx_173.asm"
        .endscope
        .scope SfxScript_174
        .include "assets/mml/sfx/overcast.asm"
        .endscope
        .scope SfxScript_175
        .include "assets/mml/sfx/tentacle.asm"
        .endscope
        .scope SfxScript_176
        .include "assets/mml/sfx/force_field.asm"
        .endscope
        .scope SfxScript_177
        .include "assets/mml/sfx/snowstorm.asm"
        .endscope
        .scope SfxScript_178
        .include "assets/mml/sfx/mind_blast.asm"
        .endscope
        .scope SfxScript_179
        .include "assets/mml/sfx/tritoch_event.asm"
        .endscope
        .scope SfxScript_180
        .include "assets/mml/sfx/s_cross.asm"
        .endscope
        .scope SfxScript_181
        .include "assets/mml/sfx/jump_land.asm"
        .endscope
        .scope SfxScript_182
        .include "assets/mml/sfx/will_o_the_wisp.asm"
        .endscope
        .scope SfxScript_183
        .include "assets/mml/sfx/flare_star.asm"
        .endscope
        .scope SfxScript_184
        .include "assets/mml/sfx/whistle.asm"
        .endscope
        .scope SfxScript_185
        .include "assets/mml/sfx/esper_terra_scream.asm"
        .endscope
        .scope SfxScript_186
        .include "assets/mml/sfx/falling.asm"
        .endscope
        .scope SfxScript_187
        .include "assets/mml/sfx/floor_switch.asm"
        .endscope
        .scope SfxScript_188
        .include "assets/mml/sfx/revenge.asm"
        .endscope
        .scope SfxScript_189
        .include "assets/mml/sfx/maduin.asm"
        .endscope
        .scope SfxScript_190
        .include "assets/mml/sfx/odin_death.asm"
        .endscope
        .scope SfxScript_191
        .include "assets/mml/sfx/cash_register.asm"
        .endscope
        .scope SfxScript_192
        .include "assets/mml/sfx/bird_chirp.asm"
        .endscope
        .scope SfxScript_193
        .include "assets/mml/sfx/battle_sfx.asm"
        .endscope
        .scope SfxScript_194
        .include "assets/mml/sfx/parry.asm"
        .endscope
        .scope SfxScript_195
        .include "assets/mml/sfx/esper_terra_zozo.asm"
        .endscope
        .scope SfxScript_196
        .include "assets/mml/sfx/sfx_196.asm"
        .endscope
        .scope SfxScript_197
        .include "assets/mml/sfx/menu_cure.asm"
        .endscope
        .scope SfxScript_198
        .include "assets/mml/sfx/pre_blitz.asm"
        .endscope
        .scope SfxScript_199
        .include "assets/mml/sfx/sfx_199.asm"
        .endscope
        .scope SfxScript_200
        .include "assets/mml/sfx/sfx_200.asm"
        .endscope
        .scope SfxScript_201
        .include "assets/mml/sfx/reverse_polarity.asm"
        .endscope
        .scope SfxScript_202
        .include "assets/mml/sfx/stray_cat.asm"
        .endscope
        .scope SfxScript_203
        .include "assets/mml/sfx/curaga_b.asm"
        .endscope
        .scope SfxScript_204
        .include "assets/mml/sfx/security_checkpoint.asm"
        .endscope
        .scope SfxScript_205
        .include "assets/mml/sfx/kefka_laugh.asm"
        .endscope
        .scope SfxScript_206
        .include "assets/mml/sfx/splash.asm"
        .endscope
        .scope SfxScript_207
        .include "assets/mml/sfx/golem.asm"
        .endscope
        .scope SfxScript_208
        .include "assets/mml/sfx/applause.asm"
        .endscope
        .scope SfxScript_209
        .include "assets/mml/sfx/save_point.asm"
        .endscope
        .scope SfxScript_210
        .include "assets/mml/sfx/wave_cannon.asm"
        .endscope
        .scope SfxScript_211
        .include "assets/mml/sfx/tek_laser.asm"
        .endscope
        .scope SfxScript_212
        .include "assets/mml/sfx/blue_man.asm"
        .endscope
        .scope SfxScript_213
        .include "assets/mml/sfx/big_guard.asm"
        .endscope
        .scope SfxScript_214
        .include "assets/mml/sfx/blizzard_fist.asm"
        .endscope
        .scope SfxScript_215
        .include "assets/mml/sfx/bubbles.asm"
        .endscope
        .scope SfxScript_216
        .include "assets/mml/sfx/noiseblaster.asm"
        .endscope
        .scope SfxScript_217
        .include "assets/mml/sfx/chocobo.asm"
        .endscope
        .scope SfxScript_218
        .include "assets/mml/sfx/flail.asm"
        .endscope
        .scope SfxScript_219
        .include "assets/mml/sfx/sfx_219.asm"
        .endscope
        .scope SfxScript_220
        .include "assets/mml/sfx/pre_dance_a.asm"
        .endscope
        .scope SfxScript_221
        .include "assets/mml/sfx/opera_fail.asm"
        .endscope
        .scope SfxScript_222
        .include "assets/mml/sfx/mine_cart_brake.asm"
        .endscope
        .scope SfxScript_223
        .include "assets/mml/sfx/elevator.asm"
        .endscope
        .scope SfxScript_224
        .include "assets/mml/sfx/sfx_224.asm"
        .endscope
        .scope SfxScript_225
        .include "assets/mml/sfx/auction_house.asm"
        .endscope
        .scope SfxScript_226
        .include "assets/mml/sfx/sfx_226.asm"
        .endscope
        .scope SfxScript_227
        .include "assets/mml/sfx/sealed_gate_thunder.asm"
        .endscope
        .scope SfxScript_228
        .include "assets/mml/sfx/sfx_228.asm"
        .endscope
        .scope SfxScript_229
        .include "assets/mml/sfx/revivify.asm"
        .endscope
        .scope SfxScript_230
        .include "assets/mml/sfx/door_knock.asm"
        .endscope
        .scope SfxScript_231
        .include "assets/mml/sfx/sfx_231.asm"
        .endscope
        .scope SfxScript_232
        .include "assets/mml/sfx/big_footstep.asm"
        .endscope
        .scope SfxScript_233
        .include "assets/mml/sfx/recovery_spring.asm"
        .endscope
        .scope SfxScript_234
        .include "assets/mml/sfx/draining_water.asm"
        .endscope
        .scope SfxScript_235
        .include "assets/mml/sfx/filling_water.asm"
        .endscope
        .scope SfxScript_236
        .include "assets/mml/sfx/poison_dmg.asm"
        .endscope
        .scope SfxScript_237
        .include "assets/mml/sfx/sfx_237.asm"
        .endscope
        .scope SfxScript_238
        .include "assets/mml/sfx/blizzard_b.asm"
        .endscope
        .scope SfxScript_239
        .include "assets/mml/sfx/boss_death_a.asm"
        .endscope
        .scope SfxScript_240
        .include "assets/mml/sfx/cave_in.asm"
        .endscope
        .scope SfxScript_241
        .include "assets/mml/sfx/sfx_241.asm"
        .endscope
        .scope SfxScript_242
        .include "assets/mml/sfx/horz_fade_entry.asm"
        .endscope
        .scope SfxScript_243
        .include "assets/mml/sfx/sfx_243.asm"
        .endscope
        .scope SfxScript_244
        .include "assets/mml/sfx/engulf.asm"
        .endscope
        .scope SfxScript_245
        .include "assets/mml/sfx/sfx_245.asm"
        .endscope
        .scope SfxScript_246
        .include "assets/mml/sfx/boss_death_b.asm"
        .endscope
        .scope SfxScript_247
        .include "assets/mml/sfx/fire_dmg.asm"
        .endscope
        .scope SfxScript_248
        .include "assets/mml/sfx/shadow_edge.asm"
        .endscope
        .scope SfxScript_249
        .include "assets/mml/sfx/pre_dance_b.asm"
        .endscope
        .scope SfxScript_250
        .include "assets/mml/sfx/sfx_250.asm"
        .endscope
        .scope SfxScript_251
        .include "assets/mml/sfx/screams.asm"
        .endscope
        .scope SfxScript_252
        .include "assets/mml/sfx/control.asm"
        .endscope
        .scope SfxScript_253
        .endscope
        .scope SfxScript_254
        .endscope
        .scope SfxScript_255
        .endscope

; set undefined sfx pointers to zero
.repeat 256, i
        .ifdef .ident(.sprintf("SfxScript_%d", i))::Channel1
                .ident(.sprintf("SfxScript_%d_1", i)) := .ident(.sprintf("SfxScript_%d", i))::Channel1
        .else
                .ident(.sprintf("SfxScript_%d_1", i)) := SfxStart - $3000
        .endif
        .ifdef .ident(.sprintf("SfxScript_%d", i))::Channel2
                .ident(.sprintf("SfxScript_%d_2", i)) := .ident(.sprintf("SfxScript_%d", i))::Channel2
        .else
                .ident(.sprintf("SfxScript_%d_2", i)) := SfxStart - $3000
        .endif
.endrep

; c5/3c4e
        .res $10

        end_spc_block

; ------------------------------------------------------------------------------
