# FF6 Event Script

The event script contains the storyline and scenario information used by the
event interpreters in the field and world engines.

- **Field event script interpreter** ([`src/field/event.asm`](../field/event.asm)):
  Executes event scripts on field maps via `ExecEvent`, managing the event
  program counter (`$E5-$E7`), call stack (`$E8`), pause counter (`$E3`), and
  wait flags (`$E1`) for objects, screen fades, scrolling, and background
  updates before dispatching opcodes through `EventCmdTbl`.
- **Object script interpreter** ([`src/field/obj.asm`](../field/obj.asm)):
  Executes per-object scripts via `ExecObjScript` and `ObjCmdTbl`, controlling
  individual field objects' movement, facing, animation, and speed.
- **World/vehicle event script interpreter** ([`src/world/event.asm`](../world/event.asm)):
  Executes world map and vehicle event scripts (`ExecVehicleCmd`,
  `VehicleCmdTbl`, and `WorldCmdTbl`), handling world map cutscenes, vehicle
  movement (`$00-$7F`), and world-specific flow control.

## History and background

The event engine was written primarily by lead programmer Ken Narita, who
also worked on most of the other Squaresoft RPGs of the time. Programmer
Satoshi Ogata likely wrote the portions of the event engine used on the world
map. Compared to the earlier event engines of the series, the FF6 event
engine has many new capabilities and improvements, including better
parallel execution and program flow control, as well as game-specific
commands like the rotating pyramid effect used just before the final
battle. Narita went on to develop a similar event engine for Chrono
Trigger which inherits much of the functionality of the FF6 engine.

The event script itself was likely written by Narita along with event
planners Tsuka Fujita and Keisuke Matsuhara. Although the original event
script created by the Squaresoft developers is not publicly available,
through reverse-engineering it's possible to create a public version of
the event script which can be assembled into a byte-for-byte copy of
the original. It is a very large block of data in the ROM, using almost
200 kB of space, or about 7% of the 3 MB ROM.

Special thanks to Yousei and Imzogelmo for their pioneering work in
understanding the event script format.

## Event script assembly

The event script is assembled using the `ca65` assembler, but instead of
writing raw opcodes and data bytes directly, it uses `ca65` macros (defined in
`event_cmd.mac`) to generate the binary event code.

Using assembly macros provides several benefits:

- **Readable syntax**: Commands use descriptive names and symbolic constants
  rather than raw hexadecimal opcodes and numeric IDs.
- **Automatic opcode selection**: Macros can choose the appropriate opcode or
  encoding based on arguments or context—for example, selecting between
  forward and backward branch opcodes, or choosing a shorter fixed-duration
  wait opcode when possible.
- **Compile-time validation**: Macros track the current script mode and
  validate that commands and arguments are used in valid contexts, catching
  errors at assembly time.
- **Automatic determination of addresses**: Address parameters are calculated
  automatically, and external pointers to the event script (triggers, etc.)
  get updated automatically.

## Script modes

The event engine operates in four different script modes, each with its own
set of commands and opcodes:

- **Event (`E`)**: Standard event scripts controlling storyline, dialogue,
  battles, map transitions, and overall game flow.
- **Object (`O`)**: Scripts controlling individual field objects and NPCs,
  such as movement, facing, and animation.
- **World (`W`)**: Scripts running on the world map with no vehicle.
- **Vehicle (`V`)**: Scripts controlling vehicles (airships, serpent trench, etc.)
  on the world map.

In the command descriptions below, the `Script modes:` line uses a
4-character string (for example, `E---`, `-O--`, `E-WV`, or `EOWV`) to
indicate which modes support the command. Each position corresponds to
`E`, `O`, `W`, and `V` in order, with `-` indicating that the command is not
available in that mode.

Event, world, and vehicle scripts run at 60 frames per second. Up to 24 objects
may have concurrent object scripts active. Only 6 objects get updated per
frame, so object scripts effectively run at 15 frames per second.

## Commands by category

This section provides an index of commands grouped by function.

### Character/Inventory Commands

[`and_status`](#and_status),
[`char_name`](#char_name),
[`char_party`](#char_party),
[`char_prop`](#char_prop),
[`clr_status`](#clr_status),
[`dec_hp`](#dec_hp),
[`dec_mp`](#dec_mp),
[`give_blitz`](#give_blitz),
[`give_bushido`](#give_bushido),
[`give_genju`](#give_genju),
[`give_gil`](#give_gil),
[`give_item`](#give_item),
[`inc_hp`](#inc_hp),
[`inc_mp`](#inc_mp),
[`max_hp`](#max_hp),
[`max_mp`](#max_mp),
[`norm_lvl`](#norm_lvl),
[`opt_equip`](#opt_equip),
[`remove_equip`](#remove_equip),
[`set_status`](#set_status),
[`take_genju`](#take_genju),
[`take_gil`](#take_gil),
[`take_item`](#take_item),
[`toggle_status`](#toggle_status)

### Cutscene Commands

[`cutscene`](#cutscene),
[`ending`](#ending)

### Control Commands

[`branch`](#branch),
[`call`](#call),
[`end`](#end),
`if_b_switch`,
[`if_case`](#if_case),
`if_dir`,
`if_key`,
`if_rand`,
[`if_switch`](#if_switch),
[`if_switch_any`](#if_switch_all-if_switch_any),
[`if_switch_all`](#if_switch_all-if_switch_any),
`end_loop`,
`exec`,
[`goto`](#goto),
`no_event`,
`loop`,
`loop_until`,
`return`,
`set_b_switch`,
`clr_b_switch`,
`set_case`,
[`switch`](#switch),
`start_timer`,
`stop_timer`,
`user_ctrl_on`,
`user_ctrl_off`,
[`set_var`](#set_var),
[`add_var`](#add_var),
[`sub_var`](#sub_var),
[`cmp_var`](#cmp_var),
[`wait`](#wait),
[`wait_15f`](#wait_15f), [`wait_90f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f),
[`wait_30f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f),
[`wait_45f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f),
[`wait_60f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f),
[`wait_1s`](#wait_1s-wait_2s-wait_3s-wait_4s-wait_5s-wait_6s),
[`wait_120f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f),
[`wait_2s`](#wait_1s-wait_2s-wait_3s-wait_4s-wait_5s-wait_6s)

### Dialogue Commands

[`dlg`](#dlg),
`wait_dlg`,
`wait_key`,
[`choice`](#choice)

### Map Commands

`bg_anim_speed`
`bg_anim_frame`
`load_map`, `parent_map`
`map_pal`
`mod_bg`
`wait_bg`

### Battle/Menu Commands

[`battle`](#battle)
[`colosseum_battle`](#colosseum_battle)
[`colosseum_menu`](#colosseum_menu)
`final_order`
`load_menu`
`name_menu`
[`party_menu`](#party_menu)
[`rand_battle`](#rand_battle)
`shop_menu`
[`treasure_battle`](#treasure_battle)

### Object Commands

`action`,
`anim`,
[`collision_off`](#collision_off),
[`collision_on`](#collision_on),
`create_obj`,
`delete_obj`,
`dir`,
`hide_obj`,
`jump`,
`layer`,
`move`,
`obj_gfx`,
`obj_event`,
`obj_pal`,
`pos`,
`obj_script`,
[`pass_off`](#pass_off),
[`pass_on`](#pass_on),
[`pyramid_off`](#pyramid_off),
[`pyramid_on`](#pyramid_on),
`scroll_obj`,
`show_obj`,
[`sort_obj`](#sort_obj),
[`speed`](#speed),
`update_party`,
[`vehicle`](#vehicle),
[`wait_obj`](#wait_obj)

### Party Commands

[`activate_party`](#activate_party),
`party_chars`,
`party_pos`,
`party_map`,
`reset_prev_party`,
`restore_prev_party`

### Screen Commands

`clr_overlay`,
`fade_in`,
`fade_out`,
`filter_pal`,
`fixed_color_on`,
`fixed_color_off`,
`flash`,
`flashlight`,
`lock_camera`,
`mod_pal`,
`mosaic`,
`pause_fade`,
`portrait`,
`scroll_bg`,
`shake`,
`unlock_camera`,
`wait_fade`

### Sound Commands

`play_song`,
`spc_cmd`,
`sfx`

### World Commands

`airship_pos`,
`altitude`,
`angle`,
`figaro_submerge`,
`figaro_emerge`,
`hide_arrows`,
`hide_party`,
`lock_arrows`,
`minimap_on, minimap_off`,
`move_vehicle`,
`set_origin`,
`show_arrows`,
`show_party`,
`vehicle_gfx`

## Commands by opcode

This section provides opcode-to-command lookup tables for Event, Object, World, and Vehicle modes.

### Event commands

| Opcode | Command |
| -----: | --- |
| 00-34 | [`obj_script`](#obj_script) |
| 35 | [`wait_obj`](#wait_obj) |
| 36 | [`pass_on`](#pass_on) |
| 37 | `obj_gfx` |
| 38 | `lock_camera` |
| 39 | `unlock_camera` |
| 3A | `user_ctrl_on` |
| 3B | `user_ctrl_off` |
| 3C | `party_chars` |
| 3D | `create_obj` |
| 3E | `delete_obj` |
| 3F | [`char_party`](#char_party) |
| 40 | [`char_prop`](#char_prop) |
| 41 | `show_obj` |
| 42 | `hide_obj` |
| 43 | `obj_pal` |
| 44 | [`vehicle`](#vehicle) |
| 45 | [`sort_obj`](#sort_obj) |
| 46 | [`activate_party`](#activate_party) |
| 47 | `update_party` |
| 48 | [`dlg`](#dlg) |
| 49 | `wait_dlg` |
| 4A | `wait_key` |
| 4B | [`dlg`](#dlg) |
| 4C-4D | [`battle`](#battle) |
| 4E | [`rand_battle`](#rand_battle) |
| 4F | `restore_save` |
| 50-53 | `mod_pal` |
| 54 | `fixed_clr` |
| 55 | `flash` |
| 56-57 | `fixed_clr` |
| 58 | `shake` |
| 59 | `fade_in` |
| 5A | `fade_out` |
| 5B | `pause_fade` |
| 5C | `wait_fade` |
| 5D-5F | `scroll_bg` |
| 60 | `map_pal` |
| 61 | `filter_pal` |
| 62 | `mosaic` |
| 63 | `flashlight` |
| 64 | `bg_anim_frame` |
| 65 | `bg_anim_speed` |
| 66-69 | (unused) |
| 6A-6B | `load_map` |
| 6C | `parent_map` |
| 6D-6F | (unused) |
| 70-72 | `scroll_bg` |
| 73-75 | `mod_bg` |
| 76 | (unused) |
| 77 | [`norm_lvl`](#norm_lvl) |
| 78 | [`pass_off`](#pass_off) |
| 79 | `party_map` |
| 7A | `obj_event` |
| 7B | `restore_prev_party` |
| 7C | [`collision_on`](#collision_on) |
| 7D | [`collision_off`](#collision_off) |
| 7E | `party_pos` |
| 7F | [`char_name`](#char_name) |
| 80 | [`give_item`](#give_item) |
| 81 | [`take_item`](#take_item) |
| 82 | `reset_prev_party` |
| 83 | (unused) |
| 84 | [`give_gil`](#give_gil) |
| 85 | [`take_gil`](#take_gil) |
| 86 | [`give_genju`](#give_genju) |
| 87 | [`take_genju`](#take_genju) |
| 88 | [`and_status`](#and_status), [`clr_status`](#clr_status) |
| 89 | [`set_status`](#set_status) |
| 8A | [`toggle_status`](#toggle_status) |
| 8B | [`inc_hp`](#inc_hp), [`dec_hp`](#dec_hp), [`max_hp`](#max_hp) |
| 8C | [`inc_mp`](#inc_mp), [`dec_mp`](#dec_mp), [`max_mp`](#max_mp) |
| 8D | [`remove_equip`](#remove_equip) |
| 8E | [`treasure_battle`](#treasure_battle) |
| 8F | [`give_bushido`](#give_bushido) |
| 90 | [`give_blitz`](#give_blitz) |
| 91 | [`wait_15f`](#wait_15f), [`wait_90f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f) |
| 92 | [`wait_30f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f) |
| 93 | [`wait_45f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f) |
| 94 | [`wait_60f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f), [`wait_1s`](#wait_1s-wait_2s-wait_3s-wait_4s-wait_5s-wait_6s) |
| 95 | [`wait_120f`](#wait_30f-wait_45f-wait_60f-wait_90f-wait_120f), [`wait_2s`](#wait_1s-wait_2s-wait_3s-wait_4s-wait_5s-wait_6s) |
| 96 | `fade_in` |
| 97 | `fade_out` |
| 98 | `name_menu` |
| 99 | [`party_menu`](#party_menu) |
| 9A | [`colosseum_menu`](#colosseum_menu) |
| 9B | `shop_menu` |
| 9C | [`opt_equip`](#opt_equip) |
| 9D | `final_order` |
| 9E | (unused) |
| 9F | (unused) |
| A0 | `start_timer` |
| A1 | `stop_timer` |
| A2 | `clr_overlay` |
| A3-A5 | (unused) |
| A6 | [`pyramid_off`](#pyramid_off) |
| A7 | [`pyramid_on`](#pyramid_on) |
| A8-AA | [`cutscene`](#cutscene) |
| AB | `load_menu` |
| AC | `restore_game` |
| AD-AE | [`cutscene`](#cutscene) |
| AF | [`colosseum_battle`](#colosseum_battle) |
| B0 | `loop_start` |
| B1 | `loop_end` |
| B2-B3 | [`call`](#call) |
| B4 | [`wait`](#wait) |
| B5 | [`wait_15f`](#wait_15f) |
| B6 | [`choice`](#choice) |
| B7 | `if_b_switch` |
| B8 | `set_b_switch` |
| B9 | `clr_b_switch` |
| BA | [`ending`](#ending) |
| BB | [`cutscene`](#cutscene) |
| BC | `loop_until` |
| BD | `if_rand` |
| BE | [`if_case`](#if_case) |
| BF | [`cutscene`](#cutscene) |
| C0-C7 | [`if_switch`](#if_switch), [`if_switch_any`](#if_switch_all-if_switch_any) |
| C8-CF | [`if_switch_all`](#if_switch_all-if_switch_any) |
| D0-DD | [`switch`](#switch) |
| DE-E4 | [`set_case`](#set_case) |
| E5-E6 | (unused) |
| E7 | `portrait` |
| E8 | [`set_var`](#set_var) |
| E9 | [`add_var`](#add_var) |
| EA | [`sub_var`](#sub_var) |
| EB | [`cmp_var`](#cmp_var) |
| EC-EE | (unused) |
| EF-F1 | `play_song` |
| F2 | `fade_song` |
| F3 | `resume_song` |
| F4-F5 | `sfx` |
| F6 | `spc_cmd` |
| F7 | `continue_song` |
| F8 | `wait_spc` |
| F9 | `wait_song_pos` |
| FA | `wait_song_end` |
| FB | `nop` |
| FC | (unused) |
| FD | `dummy` |
| FE | [`return`](#return) |
| FF | [`end`](#end) |

### Object commands

| Opcode | Command |
| :-----: | --- |
| 00-7F | `action` |
| 80-AB | `move` |
| AC-BF | (unused) |
| C0-C5 | [`speed`](#speed) |
| C6-C7 | `anim` |
| C8 | `layer` |
| C9 | [`vehicle`](#vehicle) |
| CA-CB | (unused) |
| CC-CF | `dir` |
| D0 | `show_obj` |
| D1 | `hide_obj` |
| D2-D4 | (unused) |
| D5 | `pos` |
| D6 | (unused) |
| D7 | `scroll_obj` |
| D8-DB | (unused) |
| DC-DD | `jump` |
| DE-DF | (unused) |
| E0 | [`wait`](#wait) |
| E1-E6 | `set_switch, clr_switch` |
| E7-F8 | (unused) |
| F9 | `exec` |
| FA-FD | [`branch`](#branch) |
| FE | (unused) |
| FF | [`end`](#end) |

### World commands

| Opcode | Command |
| :-----: | --- |
| 00-7F | `action` |
| 80-AB | `move` |
| AC-AF | (unused) |
| B0-B7 | [`if_switch`](#if_switch), [`if_switch_any`](#if_switch_all-if_switch_any) |
| B8-BF | [`if_switch_all`](#if_switch_all-if_switch_any) |
| C0-C4 | [`speed`](#speed) |
| C5-C6 | (unused) |
| C7 | `airship_pos` |
| C8-C9 | `set_switch, clr_switch` |
| CA-CB | (unused) |
| CC-CF | `dir` |
| D0 | `show_obj` |
| D1 | `hide_obj` |
| D2-D3 | `load_map` |
| D4 | `if_key` |
| D5 | `if_dir` |
| D6 | `fade_in` |
| D7 | `fade_out` |
| D8-DC | (unused) |
| DD | `minimap_off` |
| DE | (unused) |
| DF | `minimap_on` |
| E0 | [`wait`](#wait) |
| E1-FB | (unused) |
| FC | `vehicle_gfx` |
| FD | `figaro_submerge` |
| FE | `figaro_emerge` |
| FF | [`end`](#end) |

### Vehicle commands

| Opcode | Command |
| :-----: | --- |
| 00-7F | `move_vehicle` |
| 80-AF | (unused) |
| B0-B7 | [`if_switch`](#if_switch), [`if_switch_any`](#if_switch_all-if_switch_any) |
| B8-BF | [`if_switch_all`](#if_switch_all-if_switch_any) |
| C0 | `vehicle_flags` |
| C1-C4 | `angle` |
| C5 | `altitude` |
| C6 | `move_forward` |
| C7 | `airship_pos` |
| C8-C9 | `set_switch, clr_switch` |
| CA-CE | (unused, same effect as [`battle`](#battle)) |
| CF | [`battle`](#battle) |
| D0 | `show_obj` |
| D1 | `hide_obj` |
| D2-D3 | `load_map` |
| D4-D7 | (unused) |
| D8 | `fade_in` |
| D9 | `fade_out` |
| DA | `show_arrows` |
| DB | `lock_arrows` |
| DC | `hide_arrows` |
| DD | `minimap_off` |
| DE | `set_origin` |
| DF | `minimap_on` |
| E0 | [`cutscene`](#cutscene) |
| E1-F1 | (unused) |
| F2-F5 | [`cutscene`](#cutscene) |
| F6 | `?` |
| F7 | `vehicle_gfx` |
| F8-FC | [`cutscene`](#cutscene) |
| FD | `vehicle_gfx` |
| FE | [`cutscene`](#cutscene) |
| FF | [`end`](#end) |

## Command descriptions

This section is an alphabetical reference detailing each command's script
modes, syntax, opcodes, and behavior.

### `add_var`

Script modes: `E---` \
Syntax: `add_var <var_id> <value>` \
Opcodes: `$E9`

Add `value` to event variable `var_id`. The result is capped at 65535.

### `activate_party`

Script modes: `E---` \
Syntax: `activate_party <party_id>` \
Opcodes: `$46`

Gives the user control of the specified party. Unlike when the player changes
the active party with the Y button, this command does not fade the screen
or center the camera on the new party.

This command can be used even if the new party has no characters in it, or
if the [`party_id`](#party_id) is the same as the current party. Note that errors may occur
if the user is given control of an empty party.

If the current party or the new party is onscreen, this command should be
followed immediately by the [`sort_obj`](#sort_obj) command to properly display
character objects in the old and new parties.

### `and_status`

Script modes: `E---` \
Syntax: `and_status <char_id>, <status>` \
Opcodes: `$88`

Performs a bitwise AND on [`char_id`](#char_id)'s status bits with [`status`](#status), retaining
only the specified status effect(s). Only `STATUS1` and `STATUS4` enums are
valid.

### `battle`

Script modes: `E--V` \
Syntax: `battle <battle_id>, [battle_bg], [flags]` \
Opcodes: `$4C-$4D` (E), `$CF` (V)

Initiates an event battle.

In event mode, `battle_id` specifies the event battle index, `battle_bg` specifies the battle background index, and `flags` can be a single flag or a list of flags enclosed in braces:

- `NO_BLUR`: Disables the battle zoom/blur transition effect.
- `NO_SFX`: Disables the battle transition sound effect.
- `COLLISION`: Scrolls the screen to the party that collided with a collision-enabled object.

In vehicle mode, this command is available as opcode `$CF` but takes no flags.
It initiates an event battle with the specified event battle group and battle background.

### `branch`

Script modes: `-O--` \
Syntax: `branch <label>` \
Opcodes: `$FC`-`$FD`

Unconditionally branches to `label` within an object script. Uses opcode `$FC`
when branching backward and `$FD` when branching forward, with a 1-byte
relative offset.

### `call`

Script modes: `E---` \
Syntax: `call <label> [repeat]` \
Opcodes: `$B2-$B3`

Call an event subroutine `label`. The optional `repeat` parameter
determines how many times the subroutine gets repeated (255 max).

### `case`

Script modes: `E---` \
Syntax: `case <val>, <label>`

Defines a single case entry inside a multi-case [`if_case`](#if_case) block.
If the case variable equals `<val>`, execution jumps to `<label>`.

### `char_name`

Script modes: `E---` \
Syntax: `char_name <char_id>, <name_id>` \
Opcodes: `$7F`

Changes the name for character [`char_id`](#char_id). The `name_id` parameter specifies
one of the 64 character names. Character names are not initialized for a new
game, so this command must be used prior to the first time every new character
is encountered. The player may later choose to change a character's name via
the `name_menu` command or by using a Rename Card item.

### `char_party`

Script modes: `E---` \
Syntax: `char_party <char_id>, <party_id>` \
Opcodes: `$3F`

Move [`char_id`](#char_id) to [`party_id`](#party_id). If `party_id` is zero
(no party), remove that character from their current party. The character
will be placed in the first empty slot in that party. If the party is full,
the character will be placed in slot 4. This will lead to two different
characters being in the same party slot, which may lead to errors.

### `char_prop`

Script modes: `E---` \
Syntax: `char_prop <char_id>, <char_prop_id>` \
Opcodes: `$40`

Change the character properties for [`char_id`](#char_id). The `char_prop_id`
parameter specifies one of the 64 character properties.

### `choice`

Script modes: `E---` \
Syntax: `choice <label1>, [label2], ..., [label8]` \
Opcodes: `$B6`

Branches to one of up to 8 event labels based on the player's selection in
the most recent dialogue choice.

### `clr_status`

Script modes: `E---` \
Syntax: `clr_status <char_id>, <status>` \
Opcodes: `$88`

Clears the specified status effect(s) from [`char_id`](#char_id) (performs a bitwise AND
with the complement of [`status`](#status)). Only `STATUS1` and `STATUS4` enums are
valid.

### `collision_off`

Script modes: `E---` \
Syntax: `collision_off <obj_id>` \
Opcodes: `$7D`

Disables collision activation for object [`obj_id`](#obj_id).

### `collision_on`

Script modes: `E---` \
Syntax: `collision_on <obj_id>` \
Opcodes: `$7C`

Enables collision activation for object [`obj_id`](#obj_id). When enabled, touching the object with the party triggers its event script on contact without needing to press the action button.

### `colosseum_battle`

Script modes: `E---` \
Syntax: `colosseum_battle` \
Opcodes: `$AF`

Initiates a colosseum battle using settings from the [`colosseum_menu`](#colosseum_menu).

### `colosseum_menu`

Script modes: `E---` \
Syntax: `colosseum_menu` \
Opcodes: `$9A`

Opens the colosseum menu to choose an item to wager and a character to fight.
Use the [`colosseum_battle`](#colosseum_battle) command after this command to initiate the
selected colosseum battle.

### `cmp_var`

Script modes: `E---` \
Syntax: `cmp_var <var_id> <value>` \
Opcodes: `$EB`

Compare the current value of event variable `var_id` to `value`. The result of
the comparison can be determined from the case variable using an [`if_case`](#if_case)
command. The following results are possible:

- `VAR_EQUAL`: Set if `var_id` is equal to `value`
- `VAR_GREATER`: Set if `var_id` is greater than `value`
- `VAR_LESS`: Set if `var_id` is less than `value`

Two examples are shown below. The first uses an [`if_case`](#if_case) block to check the comparison result. The second checks the first case variable directly to see if the variable is equal to 50.

```text
example1:
        cmp_var VAR_1, 50
        if_case
                case VAR_EQUAL, is_equal
                case VAR_GREATER, is_greater
                case VAR_LESS, is_less
                end_case
        return

example2:
        cmp_var VAR_1, 50
        if_switch $01a0=1, is_equal
        return

is_equal:
        return

is_greater:
        return

is_less:
        return
```

### `cutscene`

Script modes: `E--V` \
Syntax: `cutscene <scene>` \
Opcodes: `$A8-$AA`, `$AD-$AE`, `$BB`, `$BF` (E); `$E0`, `$F2-$F5`, `$F8-$FC`, `$FE` (V)

Plays a pre-defined cutscene. Depending on the current script mode, `scene` resolves to a different set of constants:

Event mode (`EVENT_CUTSCENE`):

- `FLOATING_CONT` (`$A8`): Floating Continent cutscene
- `TITLE` (`$A9`): Title screen cutscene
- `INTRO` (`$AA`): Opening intro cutscene
- `RUIN` (`$AD`): World of Ruin cutscene
- `TRAIN` (`$AE`): Phantom Train cutscene
- `THE_END` (`$BB`): "The End" screen
- `FALCON_ENDING` (`$BF`): Falcon ending cutscene

Vehicle mode (`VEHICLE_CUTSCENE`):

- `FALCON_ENDING` (`$F2`): Unused Falcon ending cutscene (same as above, but with wonky palette)
- `JUDGMENT_1` (`$F3`): Light of Judgment cutscene 1
- `JUDGMENT_2` (`$F4`): Light of Judgment cutscene 2
- `JUDGMENT_3` (`$F5`): Light of Judgment cutscene 3
- `RUIN_1` (`$F8`): World of Ruin cutscene 1
- `RUIN_2` (`$F9`): Unused World of Ruin cutscene 2
- `FALCON_EMERGE` (`$FA`): Falcon emerging from the sea
- `VECTOR_APPROACH` (`$FE`): Approaching Vector

### `dlg`

Script modes: `E---` \
Syntax: `dlg <dlg_id>, [flags]` \
Opcodes: `$48`, `$4B`

Display a dialogue message. The `dlg_id` parameter specifies the dialogue index to display.

By default (opcode `$4B`), event execution pauses and waits for the player to press a key to advance and close the dialogue box (`AWAIT`).

`flags` can be a single flag or a list of flags enclosed in braces:

- `BOTTOM`: Displays the dialogue window at the bottom of the screen instead of the top.
- `TEXT_ONLY`: Displays only the dialogue text without drawing the window frame.
- `ASYNC`: Displays the dialogue message asynchronously without pausing event execution (opcode `$48`). Event execution continues immediately while the text is rendering. This is typically paired with `wait_key` or `wait_dlg` later in the script to synchronize.
- `AWAIT`: (Default) Waits for player keypress before proceeding.

### `dec_hp`

Script modes: `E---` \
Syntax: `dec_hp` `<char_id>`, `HP_<val>` \
Opcodes: `$8B`

Decrease HP for [`char_id`](#char_id). If the character would have less than 1 HP, their
HP is set to 1 instead. `val` must be one of the following: 1, 2, 4, 8, 16,
32, 64, 128 (defined in HPTbl in src/field/event.asm).

### `dec_mp`

Script modes: `E---` \
Syntax: `dec_mp` `<char_id>`, `MP_<val>` \
Opcodes: `$8C`

Decrease MP for [`char_id`](#char_id). If the character would have less than 0 MP, their
MP is set to 0 instead. Unliked `dec_hp`, there are no nonzero MP constants
defined in MPTbl in src/field/event.asm, so this instruction will have no
effect unless new values are added to MPTbl. The only valid value for `val` is
0.

### `end`

Script modes: `EOWV` \
Syntax: `end` \
Opcodes: `$FF`

Marks the end of the script. In object (O) mode, the specified object reverts
to its default behavior. The event script will resume execution if it was
waiting for that object via an `obj_wait` command or a script with the `AWAIT`
flag set.

### `end_case`

Script modes: `E---` \
Syntax: `end_case`
Opcodes: N/A

Terminates a multi-case [`if_case`](#if_case) block.

### `ending`

Script modes: `E---` \
Syntax: `ending <scene>` \
Opcodes: `$BA`

Plays an ending cutscene sequence (`ENDING_STATE`). The following constants
correspond to the first state of each sequence. The cutscene progresses through
subsequent states automatically and returns control to the event script
when finished.

- `CLOUDS_1` (`$02`): Clouds cutscene 1
- `CLOUDS_2` (`$03`): Clouds cutscene 2
- `CLOUDS_3` (`$04`): Clouds cutscene 3 (credits scene 1)
- `TINY_AIRSHIP_1` (`$09`): Tiny airship flying over clouds (credits scene 2)
- `SEA_BOAT_1` (`$0C`): Boat on the sea (credits scene 3)
- `SEA_AIRSHIP_1` (`$10`): Airship over the sea (credits scene 4)
- `LAND_BIRDS_1` (`$14`): Birds flying over land (credits scene 5)
- `LAND_1` (`$18`): Land cutscene (credits scene 6)
- `BIG_AIRSHIP_1` (`$1C`): Large airship (credits scene 7)
- `BIG_JET_1` (`$20`): Large airship jet (credits scene 8)
- `SHADOW_1` (`$28`): Shadow's ending scene
- `BOOK_1` (`$2D`): Book/letters ending scene
- `CYAN_1` (`$32`): Cyan's ending scene
- `MOG_1` (`$3C`): Mog's ending scene
- `EDGAR_SABIN_1` (`$40`): Edgar & Sabin's ending scene
- `GOGO_1` (`$46`): Gogo's ending scene
- `AND_YOU_1` (`$4A`): "...and you" ending scene
- `GAU_1` (`$50`): Gau's ending scene
- `TERRA_1` (`$5A`): Terra's ending scene
- `LOCKE_CELES_1` (`$64`): Locke & Celes's ending scene
- `RELM_1` (`$6E`): Relm's ending scene
- `STRAGO_1` (`$78`): Strago's ending scene
- `SETZER_1` (`$82`): Setzer's ending scene
- `UMARO_1` (`$87`): Umaro's ending scene

### `exec`

Script modes: `-O--` \
Syntax: `exec <label>` \
Opcodes: `$F9`

Execute the event `label` from within an object script. This command is
typically used when a script-controlled NPC reaches its destination and
triggers an event (i.e. multi-party battles in Narshe).

### `give_blitz`

Script modes: `E---` \
Syntax: `give_blitz` \
Opcodes: `$90`

Gives Sabin the Bum Rush blitz. If Sabin already has Bum Rush (either from
this event command or from reaching level 70), this command has no effect.

### `give_bushido`

Script modes: `E---` \
Syntax: `give_bushido` \
Opcodes: `$8F`

Gives Cyan all bushido abilities (SwdTech). If Cyan already has all bushido
abilities (either from this event command or from reaching level 70), this
command has no effect.

### `give_genju`

Script modes: `E---` \
Syntax: `give_genju` `<genju_id>` \
Opcodes: `$86`

Adds the specified genju (esper) to the player's inventory. Has no effect
if the player does not possess this genju.

### `give_gil`

Script modes: `E---` \
Syntax: `give_gil <gil>` \
Opcodes: `$84`

Adds the specified amount of gil (`0`-`65535`) to the party's inventory. If the
party's gil exceeds `MAX_GIL` (9,999,999), it is capped at `MAX_GIL`.

### `give_item`

Script modes: `E---` \
Syntax: `give_item <item>` \
Opcodes: `$80`

Adds one of the specified `item` (`ITEM` constant) to the party's inventory. Has
no effect if the party already has `MAX_ITEM_QTY` (99) of the item.

### `goto`

Script modes: `E-WV` \
Syntax: `goto <label>`

This instruction serves as a terminator for a conditional block of
[`switch`](#switch) statements initiated by an
[`if_switch_all`](#if_switch_all-if_switch_any) or
[`if_switch_any`](#if_switch_all-if_switch_any) instruction. If the
corresponding condition is true (all/any of the switch statements are true),
event execution jumps to `label`.

### `inc_hp`

Script modes: `E---` \
Syntax: `inc_hp` `<char_id>`, `HP_<val>` \
Opcodes: `$8B`

Increase HP for [`char_id`](#char_id). If the character would have more than their maximum
HP, their HP is set to that value instead. `val` must be one of the
following: 1, 2, 4, 8, 16, 32, 64, 128 (defined in HPTbl in
src/field/event.asm).

### `inc_mp`

Script modes: `E---` \
Syntax: `inc_mp` `<char_id>`, `MP_<val>` \
Opcodes: `$8C`

Increase MP for [`char_id`](#char_id). If the character would have more than their maximum
MP, their MP is set to that value instead. Unlike [`inc_hp`](#inc_hp), there are no
nonzero MP constants defined in MPTbl in src/field/event.asm, so this
instruction will have no effect unless new values are added to MPTbl. The only
valid value for `val` is 0.

### `obj_script`

Script modes: `E---` \
Syntax: `obj_script <obj_id> [flags]` \
Opcodes: `$00-$34`

Begin a synchronous or asynchronous script for object [`obj_id`](#obj_id). This command
automatically changes the script mode from event (E) to object (O). The `flags`
parameter may be one of the following:

- `AWAIT`: Event execution does not continue until object script terminates (default)
- `ASYNC`: Event execution continues while object script executes

### `if_case`

Script modes: `E---` \
Syntax: `if_case [<val>, <label>]` \
Opcodes: `$BE`

Conditionally branches based on the value of the case variable (set by
[`set_case`](#set_case) or [`cmp_var`](#cmp_var)).

When called with `<val>` and `<label>`, it checks a single case and jumps to
`label` if the case variable equals `val`.

When called with no arguments, it begins a multi-case block containing up to 16
[`case`](#case) statements terminated by [`end_case`](#end_case). Execution jumps to
the `label` of the first matching [`case`](#case), or continues after [`end_case`](#end_case) if none
match.

### `if_switch`

Script modes: `E-WV` \
Syntax: `if_switch <switch_id>=<0 or 1>, <label>` \
Opcodes: `$C0-$C7` (E), `$B0-$B7` (WV)

Jump to `label` if event switch `switch_id` has the value specified. This command only checks a single switch. To check multiple switches, use a `if_switch_any` or `if_switch_all` block.

### `if_switch_all`, `if_switch_any`

Script modes: `E-WV` \
Syntax: `if_switch_all` \
Opcodes: `$C8-$CF`, `$C0-$C7` (E); `$B8-$BF`, `$B0-$B7` (WV)

Starts a block of [`switch`](#switch) statements and conditionally jumps to label specified
by the [`goto`](#goto) instruction at the end of the block. For `if_switch_all`, the
jump occurs if *all* of the switch conditions are met (logical AND). For
`if_switch_all`, the jump occurs if *any* of the switch conditions are met
(logical OR).

```text
example:
        if_switch_all
                switch SWITCH_1=0
                switch SWITCH_2=1
                goto all_true
        return

; go here if both switch statements are true
all_true:
        return
```

### `max_hp`

Script modes: `E---` \
Syntax: `max_hp <char_id>` \
Opcodes: `$8B`

Set HP to max for [`char_id`](#char_id).

### `max_mp`

Script modes: `E---` \
Syntax: `max_mp <char_id>` \
Opcodes: `$8C`

Set MP to max for [`char_id`](#char_id).

### `move_vehicle`

Script modes: `---V` \
Syntax: `move_vehicle <flags>, <duration>` \
Opcodes: `$00-$7F`

Move the vehicle as though the player were controlling it for the specified
duration in frames (60 frames per second). This allows the event script to
control the vehicle's movement automatically as though the player were pressing
the specified buttons on the controller. The only exception is backward
movement, which has no equivalent button on the controller. Valid parameters
for `flags` are `UP`, `DOWN`, `LEFT`, `RIGHT`, `FORWARD`, `BACKWARD`
(or `BACK`), and `SHARP_TURNS` (makes both left and right turns twice as fast).

### `norm_lvl`

Script modes: `E---` \
Syntax: `norm_lvl <char_id>` \
Opcodes: `$77`

Normalizes the specified character's level to match the party's average level. If
the average level is greater than or equal to the character's current level,
their level is set to the average, their max HP/MP and learned abilities are
updated, and their current HP and MP are restored to maximum. If the
character's current level is already higher than the average, their level is
not reduced. In either case, their experience points are updated to match their
level.

### `opt_equip`

Script modes: `E---` \
Syntax: `opt_equip <char_id>` \
Opcodes: `$9C`

Equips the specified character with the optimal equipment currently in the
player's inventory.

### `party_menu`

Script modes: `E---` \
Syntax: `party_menu <num_parties>, [forced_chars], [flags]` \
Opcodes: `$99`

Open the party menu for the player to add charactes to a given number
of parties. `forced_chars` is a list of all characters that are required to be
included in party 1. `flags` can be either `RESET` (default) to remove all
characters from all parties or `NO_RESET` to start with characters in their
current parties. For example, the following instruction will remove all characters from their parties and open the party menu with one party,
forcing Gau and Umaro.

```text
        party_menu 1, {GAU, UMARO}
```

### `pass_off`

Script modes: `E---` \
Syntax: `pass_off <obj_id>` \
Opcodes: `$78`

Disables object passability for object [`obj_id`](#obj_id) (prevents the object from moving through other objects).

### `pass_on`

Script modes: `E---` \
Syntax: `pass_on <obj_id>` \
Opcodes: `$36`

Enables object passability for object [`obj_id`](#obj_id) (allows the object to move through other objects).

### `pyramid_off`

Script modes: `E---` \
Syntax: `pyramid_off` \
Opcodes: `$A6`

Disables the pyramid effect.

### `pyramid_on`

Script modes: `E---` \
Syntax: `pyramid_on <obj_id>` \
Opcodes: `$A7`

Enables a pyramid effect around object [`obj_id`](#obj_id) (used for Kefka before the final battle).

### `rand_battle`

Script modes: `E---` \
Syntax: `rand_battle` \
Opcodes: `$4E`

Initiates a random battle based using the map's random battle group.

### `remove_equip`

Script modes: `E---` \
Syntax: `remove_equip <obj_id>` \
Opcodes: `$8D`

Removes all equipped items from the specified character and places them in the
party's inventory.

### `return`

Script modes: `E---` \
Syntax: `return` \
Opcodes: `$FE`

Marks the end of an event subroutine and returns to the point where the
subroutine was called via the [`call`](#call) command.

### `set_case`

Script modes: `E---` \
Syntax: `set_case <case_type>` \
Opcodes: `$DE-$E4`

Initialize the case variable prior to an if_case command. The `case_type`
parameter may be one of the following:

- `PARTY_CHARS`: All characters in the currently active party
- `OBJ_CHARS`: All characters that are currently active objects
- `INIT_CHARS`: All initialized characters (name, properties, etc.)
- `AVAIL_CHARS`: All characters that are available in the party select menu
- `TOP_CHAR`: The topmost character in the party
- `ALL_PARTIES`: All characters in any party
- `CURR_PARTY`: Sets a switch for the currently active party index

### `set_status`

Script modes: `E---` \
Syntax: `set_status <char_id>, <status>` \
Opcodes: `$89`

Inflicts the specified [`status`](#status) effect(s) on [`char_id`](#char_id). Only `STATUS1` and
`STATUS4` enums are valid.

### `set_var`

Script modes: `E---` \
Syntax: `set_var <var_id> <value>` \
Opcodes: `$E8`

Set event variable `var_id` to `value`.

### `sort_obj`

Script modes: `E---` \
Syntax: `sort_obj` \
Opcodes: `$45`

Pauses event execution until active objects have been validated and sorted,
generating the list of object pointers at
`$0803-$0866` that determines the order in which objects are updated. The first
object in the list (the player object at `$0803`) is always the first character
in the active party, followed by the remaining characters in the active party,
the camera object, characters in other parties (excluding NPC characters), and
finally map NPCs. If there are no characters in the active party, the camera
object acts as the player object.

The `sort_obj` command should be used after creating or deleting
objects (`create_obj`, `delete_obj`), showing or hiding objects (`show_obj`,
`hide_obj`), or changing the active party or party members
([`activate_party`](#activate_party), [`char_party`](#char_party)), so that
the active object list and party object slots are updated immediately.

Note that objects automatically get sorted every 4 frames, so this command
only needs to be used to force an update immediately, which can prevent
the engine from drawing corrupted sprites. Objects also get sorted
automatically when a map is loaded, after exiting the party menu, when a
game is loaded, when the `party_chars` or `update_party` commands are used,
and during a collosion event.

### `speed`

Script modes: `-OW-` \
Syntax: `speed <speed>` \
Opcodes: `$C0-$C5` (O), `$C0-$C4` (W)

Set the movement speed of an object. The speed parameter must be one of the following:

- `SLOWER`: 1 pixel every 4 frames
- `SLOW`: 1 pixel every 2 frames
- `NORMAL`: 1 pixel per frame (normal walking speed)
- `FAST`: 2 pixels per frame (sprint shoes speed)
- `FASTER`: 4 pixels per frame
- `FASTEST`: 8 pixels per frame (object mode only)

### `sub_var`

Script modes: `E---` \
Syntax: `sub_var <var_id> <value>` \
Opcodes: `$EA`

Subtract `value` from event variable `var_id`. If the result is less than zero,
the variable will be set to zero.

### `switch`

Script modes: `EOWV` \
Syntax: `switch <switch_id>=<0 or 1>` \
Opcodes: `$D0-$DD`

The `switch` instruction has two different functions depending on where it
is executed. Normally, it simply sets the value of `switch_id` to the
specified value of 0 or 1. Inside of an [`if_switch_all`](#if_switch_all-if_switch_any) or [`if_switch_any`](#if_switch_all-if_switch_any)
block, the value of `switch_id` is compared to the specified value of 0 or 1
to determine whether the conditional block is true or not.

### `take_genju`

Script modes: `E---` \
Syntax: `take_genju` `<genju_id>` \
Opcodes: `$87`

Removes the specified genju (esper) from the player's inventory. Unequips any
character who has this genju equipped. Has no effect if the player does not
possess this genju.

### `take_gil`

Script modes: `E---` \
Syntax: `take_gil <gil>` \
Opcodes: `$85`

Removes the specified amount of gil (`0`-`65535`) from the party's inventory.
If the party does not have enough gil, their gil is unchanged and the "not
enough gil" flag (`$1EB7` bit 6) is set.

### `take_item`

Script modes: `E---` \
Syntax: `take_item <item>` \
Opcodes: `$81`

Removes one of the specified `item` (`ITEM` constant) from the party's
inventory. Has no effect if the party does not have the item.

### `toggle_status`

Script modes: `E---` \
Syntax: `toggle_status <char_id>, <status>` \
Opcodes: `$8A`

Toggles the specified [`status`](#status) effect(s) on [`char_id`](#char_id). Only `STATUS1` and
`STATUS4` enums are valid.

### `treasure_battle`

Script modes: `E---` \
Syntax: `treasure_battle` \
Opcodes: `$8E`

Initiates a battle based on an opened treasure chest (Monster-in-a-box).

### `vehicle`

Script modes: `EO--` \
Syntax (event mode): `vehicle <obj_id>, <vehicle>, [flags]` \
Syntax (object mode): `vehicle <vehicle>, [flags]`

Set the vehicle shown for [`obj_id`](#obj_id). The `vehicle` parameter can be one of the following: `NONE`, `CHOCOBO`, `MAGITEK`, or `RAFT`. The optional `flags` parameter can be either `HIDE_RIDER` (default) or `SHOW_RIDER` to hide or show the rider sprite.

Note that changing a character's vehicle to magitek armor has no effect in battle. To use magitek armor in battle, inflict the magitek status via the [`set_status`](#set_status) command.

When setting an object's vehicle to `NONE`, the `HIDE_RIDER` flag should normally be used. The `SHOW_RIDER` flag in conjunction with no vehicle identifies objects with special graphics, but this combination should only be used in NPC properties and not in the event script.

### `wait`

Script modes: `EOW-` \
Syntax: `wait <duration>` \
Opcodes: `$B4` (E), `$E0` (OW)

Pause event execution for a specified number of frames/time. Event (E) and
world (W) script modes operate at 60 frames per second,
so a duration of 60 frames will last 1 second in real-time. Object (O) script mode operates at 15 frames per second, so a duration of 60 frames
will last 4 seconds in real-time.

### `wait_15f`

Script modes: `E---` \
Syntax: `wait_15f [count]` \
Opcodes: `$91`, `$B5`

Pauses event execution for 15 frames (`$91`), or `15 * count` frames (`$B5`)
if `count` is specified.

### `wait_30f`, `wait_45f`, `wait_60f`, `wait_90f`, `wait_120f`

Script modes: `E---` \
Syntax: `wait_30f` / `wait_45f` / `wait_60f` / `wait_90f` / `wait_120f` \
Opcodes: `$92` (`wait_30f`), `$93` (`wait_45f`), `$94` (`wait_60f`), `$B5` (`wait_90f`), `$95` (`wait_120f`)

Pauses event execution for a fixed number of frames (30, 45, 60, 90, or 120
frames at 60 fps). `wait_90f` is a macro for `wait_15f 6`.

### `wait_1s`, `wait_2s`, `wait_3s`, `wait_4s`, `wait_5s`, `wait_6s`

Script modes: `E---` \
Syntax: `wait_1s` / `wait_2s` / `wait_3s` / `wait_4s` / `wait_5s` / `wait_6s` \
Opcodes: `$94` (`wait_1s`), `$95` (`wait_2s`), `$B5` (`wait_3s`–`wait_6s`)

Convenience macros for pausing event execution for 1 to 6 seconds at 60 fps.
`wait_1s` and `wait_2s` alias `wait_60f` and `wait_120f`, while `wait_3s`
through `wait_6s` expand to `wait_15f` with counts 12, 16, 20, and 24.

### `wait_obj`

Script modes: `E---` \
Syntax: `wait_obj <obj>` \
Opcodes: `$35`

Pause event execution until the object script for object `obj` terminates. Has
no effect if there is currently no script running for `obj`.

## Constants

This section is a reference for shared constants used by the event script.

### `char_id`

There are 16 slots available for characters who can be recruited and
controlled by the player. This includes the 14 main characters as well as
guest characters who join the party temporarily. Note that some guest
characters (moogles and ghosts) overwrite the main characters prior to when
they permanently join the party. For example, `GHOST_1` uses Strago's
character slot.

- Main characters:
`TERRA`, `LOCKE`, `CYAN`, `SHADOW`, `EDGAR`, `SABIN`, `CELES`, `STRAGO`,
`RELM`, `SETZER`, `MOG`, `GAU`, `GOGO`, `UMARO`
- Extra moogles: `KUPEK`, `KUPOP`, `KUMAMA`, `KUKU`, `KUTAN`, `KUPAN`,
`KUSHU`, `KURIN`, `KURU`, `KAMOG`
- Phantom train ghosts: `GHOST_1`, `GHOST_2`
- Other characters: `WEDGE`, `BANON`, `MADUIN`, `VICKS`, `LEO`, `KEFKA`

### `obj_id`

- Characters: same as [`char_id`](#char_id)
- NPCs: `NPC_1` through `NPC_32`
- Camera object: `CAMERA`
- Characters in the active party: `SLOT_1`, `SLOT_2`, `SLOT_3`, `SLOT_4`

### `party_id`

There are 8 different "parties" that characters can be assigned to. Party 0
is not a real party, but rather is for characters that are not currently
assigned to a party. The remaining 7 parties can be separately controlled
by the player and have up to 4 characters each. When party switching is
enabled, the Y button only cycles through parties 1, 2, and 3. Parties 4
through 7 can only be activated via the [`activate_party`](#activate_party) event command.

### `status`

The status effects below can be affected by the event script (STATUS1
and STATUS4 only). Battle-only status effects (like regen, etc.) cannot be
affected by the event script (STATUS2 and STATUS3). Commands that affect
status can include a single flag or a list of flags enclosed in braces.

- `BLIND`
- `ZOMBIE`
- `POISON`
- `MAGITEK`
- `VANISH`
- `IMP`
- `PETRIFY`
- `DEAD`
- `RAGE`
- `FROZEN`
- `RERAISE`
- `MORPH`
- `CONTROL`
- `HIDE`
- `INTERCEPTOR`
- `FLOAT`
