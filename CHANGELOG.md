# Changelog

All notable changes to this project are documented in this file.

## [Unreleased]

### Changed
- HUD: `pic: 3` (0 to 5) in a `count` of the `<stats_count>` block of a HUD frame file (`data/frame/8/*.dat`) was read as a path and ignored, so the numbers always used words0; it is now read as a number and draws the letters of `pe/words<pic>` (`ui_hud.parse_groups`). Pictures of `<effect>` layers are still paths. [NOT RUN: no way to run the game here]
- Game data with file names that hold more than letters, digits and `_ . / -` (for example `( ) + ~ & '`) stopped the game at its menu: `canonical` in `catalog.lua`, `object_data.lua` and `background.lua` refused the path (`catalog.lua:10: unsupported original resource path`, seen in openlf2.log after `[folder] read data/data.txt`). They now follow the engine's own `virtual_path` rule: printable ASCII without colons, and no empty, `.` or `..` parts. The error names the path, shown with `%q`; a name with characters outside printable ASCII is still refused by the engine [NOT RUN: no way to run the game here; the path that failed is not in the log, found by reading catalog.lua and src/core/files.cpp]
- Android: `openlf2.log` (and the previous run's `openlf2.previous.log`) is written to `/storage/emulated/0/LF2_ENGINE`, next to the games. When that folder cannot be written ("All files access" not granted yet) the log goes to `Android/data/io.github.stormpixels.lf2em/files`, and if that fails to the app's files directory. The game scan ignores the log files, because only folders and `.zip` files count as games [NOT RUN: no way to build or run the app here]
- The app is now called LF2 Engine Mobile (LF2 EM): Android package id `io.github.stormpixels.lf2em` (installs beside the official OpenLF2, with a new app folder), launcher label, window title, Android dialogs, the quit dialog (with its German and Chinese entries), log headers, the APK name `LF2EM-Android-api21-<abi>.apk` (workflow and build scripts, version name 0.1.0-alpha, version code from the run number), the fastlane texts and icon, README and release notes. Unchanged: the Java class names, `openlf2.log`, the network protocol text and the settings folder name of desktop builds [NOT RUN: no way to build the app here]
- Tipe game 4 (LF2 Neora) reads the Configuration Block of the game's own neora.dll (resource `game/neora_config`, `neora_config_text` in installer.cpp; checked against the DLL of the Neora repo: 794 x 550, shake 3, slow motion 1/65, defense limit 1000/step 100, Unlock_Teams 1, F7_for_dead 1) instead of fixed numbers; the old numbers stay as the fallback when the block cannot be read. New with it: Unlock_Teams (Stage mode keeps the team phase of the character menu, tipe game 4 only) and `shake_value` (the shake of a hit, 3 = the original). The other tipe games are untouched (shared defaults in `base/game/tipe_game.lua`). Read but not used yet: replay_switch, Menu_Picture_R, window size [NOT RUN: no way to run the game here; the C++ function was compiled and run on neora.dll, the Lua was only read]
- Tipe game 4 (LF2 Neora): the bitmaps a script asks for as `pe/<NAME>` (MENU_CLIP5, CM1, WORDS0, SCORE_BOARD1 ...) are read first from `sprite/UI/<name>.png`, as neora.dll does (DLL/external.inc), instead of from PDK.exe. Fixes the force close at `pe/MENU_CLIP5: RLE4 pixels outside the bitmap` when a Neora game (NTSD Season 6.5) was opened [NOT RUN: no way to run the game here; the log of the crash was read]
- Tipe game 4 (LF2 Neora) takes the Configuration Block of neora.dll where OpenLF2 has a counterpart: slow motion at the end of a round (`slow_motion` 1, `slow_power` 65; a system.dat tag still wins), the Battle mode defense limit 1000 and step 100 instead of 300 and 50 (`battle_defense_max`, `battle_defense_step`) and F7 after the round has ended (`f7_after_round`, Neora's F7_for_dead). The other tipe games keep their old behaviour (shared defaults in `base/game/tipe_game.lua`). Not done yet: Unlock_Teams (team choice in Stage mode), replay_switch, Neora's extra dat attributes, itr kinds, effects and states [NOT RUN: no way to run the game here; read from DLL/Main.asm and the .inc files]
- The 10 player options panel (`<menu_small>`), background, background mode and Stage rows: with the grid shut, A steps to the next value, J to the previous one and D opens the grid; J no longer steps back on the time limit and cost pool rows; A used to open it. In a grid the arrows move the blinking cell, A confirms, J closes it and D does nothing (the one-column background list reads left/right too) [BELUM DIUJI: written without a way to run the game]

### Fixed
- Android crash guard: a game was reported as "not compatible" on the next start although its menu1 had been shown. The script sends the action `menu_reached` only once, on the startup frame (`initial_frame` in `run`), and the actions of that frame were never read, so the file `loading_game` was never removed. `run` now reads them. A game that really force closes before its menu is still caught [NOT RUN: no way to build or run the app here; found by reading application.cpp and flow.lua]
- Launch, network and title screens: tipe game 1 (LF2 original) and 2 (original + mod) no longer read system.dat's `<menu_back_N>` blocks (a Darkfiren feature), so the menu picture sits at the left edge as in the original instead of where the block puts it (centred); setting `menu_back_blocks` in `base/game/tipe_game.lua`, true for tipe game 3 and 4 as before [NOT RUN: no way to run the game here; the cause is inferred from the screenshot (picture at x 239 of 794) and the code, system.dat of the game was not seen]
- Character menu: the join picture (`pe/cma`, `pe/cma2`) and the countdown numbers (`pe/cm1` to `pe/cm5`) are drawn centred in the 120 x 120 face box when the game's picture is smaller (Neora's CMA is 120 x 66, CM1 to CM5 are 51 x 58, which sat in the top left corner); a full size picture is unchanged; tipe game 3 (Darkfiren) keeps the old position (`center_face_pictures` in `base/game/tipe_game.lua`) [NOT RUN: no way to run the game here; offsets measured from screenshots (digit +34/+30, Press Attack +0/+26)]
- Tipe game 4 (LF2 Neora): force close at `named bitmap resource not found: BARS` (log: MISSING sprite/ui/bars.png, sprite/frame/bars.bmp, lf2_exe/bars.bmp, lf2_exe/bars.png). Neora keeps BARS directly in `sprite/BARS.png` (the string `sprite\BARS.png` is in PDK.exe, the Neora repo has the file there), not in `sprite/UI/`; a `pe/<n>` bitmap of a Neora game is now also looked for as `sprite/<n>.png` after `sprite/ui/<n>.png` [NOT RUN: no way to build or run the game here; found in the Neora repo and the strings of PDK.exe]
- Tipe game 4 (LF2 Neora): force close at `tipe_game_4.lua:44: attempt to call global 'setmetatable'`. The game's Lua has no setmetatable, so the Neora settings are no longer a table with `__index`; the type offers `setting(key)` and `tipe_game.get` asks it [NOT RUN: no way to run the game here; found in openlf2.log and the function list of scripts/runtime/bootstrap.lua]
- Cost mode: a beaten fighter that comes back where it fell now gets up (its lying frame goes on to its own `next`, e.g. 230 lying, 219 crouch, then standing, with the get-up blink of animation.lua) instead of being put on its feet at once with no get-up frame [NOT RUN: no way to run the game here]
- Cost mode backup mark of the character menu (wide layouts): `team_cmb_x` is counted from the slot corner as written, no longer as `x - start_x + 40` like `face_x`. The u17 mode files move `start_x`, `face_x`, `name_x`, `fighter_x`, `team_x` and `cost_x` together but keep `team_cmb_x: 147` (mode2 start_x 40, mode3 80, mode4 10), so only a corner-relative `team_cmb_x` puts the mark on the face in all three; with the old rule it sat 30 right of the face in mode4 and 40 left of it in mode3. `cost_x` is unchanged (it does move with the others) [NOT RUN: no way to run the game here; inferred from the mode files]
- The 10 player options panel, cost pool row (layer 9): the Respawn shuffle check at the right of the pool value is drawn only where the layer has `caughtact: 1` (mode4.dat). In the mode1 to mode3 layouts it was drawn at a default position next to the pool value, where the picture has no box [NOT RUN: no way to run the game here]
- The 10 player options panel, cost pool row (layer 9): J switches Respawn shuffle on or off when the layer has `caughtact: 1` (mode4.dat does; mode3.dat's `-1` does not) and the cost mode is on, as the u17 readme says ("allows J key to change random respawn on/off"). The J key had been left out [NOT RUN: no way to run the game here]
- The 10 player options panel, drops row (layer 10): the check marks of Item drops, Transform and Respawn shuffle were hidden under the focus picture of the selected box (it was drawn after them); the focus picture is drawn first now and the marks on top [NOT RUN: no way to run the game here]
- Cost mode backup mark: `team1_cmb`..`team5_cmb` (and `cost_x/y`, `team_cmb_x/y`) of `<menu_control>` were declared in the character menu but never mapped by `mode_layout.apply`, so they always stayed empty and the team pictures (`sprite\UI\cb\t1.bmp` .. `t5.bmp`) were never drawn; they are read now [NOT RUN: only the parsing was checked, with the built-in mode file]
- The BG mode grid shows each mode's `smallb:` when it has one, else the background's own `small:` (grid picture); a mode's `small:` is the preview picture only [NOT RUN]
- The background preview of the character menu shows BG_RANDOM from resource.dat (line 8) for Random, not the list thumbnail BG_GRID_RANDOM named by the mode file's <grid_bg> `small:` [NOT RUN]
- The 10 player options panel no longer shows stray pictures (PAUSE, DEMO, fighter faces) over the menu when a row is selected: a layer's `pic` with `pickedact` is not drawn [NOT RUN: no way to run the game here]
- The 10 player options panel (mode3.dat's `<menu_small>`): the "Open/Close Extra Settings" row (layer 6) now opens and closes the layers marked `kind: 1` (open when the menu is first shown, as in LF2 Darkfiren) (background mode, time, cost, drops, TU mode, Exit), which never showed; mode4.dat has no `kind`, so its 8 player panel was not affected. The TU state ("1tu"/"2tu") is drawn in a black box at the Fight! row, and the chosen background's preview at the top right is found in the PNG game too (`UI\BG_RANDOM.png` from the mode file's <grid_bg> `small:`, `UI\BG_FRAME.png` for the frame) and is on in that layout [BELUM DIUJI: written without a way to run the game]
- A mode file's `<name>` label and `<frame>` picture (e.g. mode4.dat's `8P_super_widescreen` and `sprite\sys\julian_f.bmp`) are drawn on the title menu (menu 2), at the top left of the window, as LF2 Darkfiren does, instead of on the character menu

### Added
- Cost mode follows the u17 pack more closely: a fighter's own `cost:` in its dat's `<bmp_begin>` is its price and wins over the mode file's `cost:` groups and `kind:`; a transformation keeps the dearer of the prices the fighter has had (the new fighter of a Respawn shuffle starts again with its own price); `team: 1` of `<cost>` makes the fighters of a team whose pool is spent fall at once; the `mode:` lines of `<cost>` now decide in which game modes the Cost pool row exists; a `cost_end:` closes its `cost:` group in `mode_layout.cost_settings`. [NOT RUN: no way to run the game here]
- Cost mode, the pool row names a human player by their name, a computer by "P" and its menu slot (slot 3: P3), a team "Team1" [NOT RUN]
- Cost mode: a beaten fighter whose team still has cost gets up on its feet where it fell (blinking, hp and mp as before) instead of dropping in from the sky near its teammates, as the u17 video shows [NOT RUN]
- Cost mode: a beaten fighter is paid for on the first tick it lies down, then stays down and blinks (blink 30) until blink is below 5, i.e. it comes back 27 ticks later (u17 exe: `0x40D230` blink 30, `0x41E6F1` blink below 5, `0x45FA20` revive); before it came back on the first tick. A team that is out is still beaten at once. The revive pose (on its feet, blink 20) is unchanged; the exe leaves it lying and lets it get up with blink 75 then 15 [NOT RUN: no way to run the game here]
- Cost mode, COM backup (`mark com as backup` of the u17 pack): while a computer's team is being chosen in the computer menu, key D marks it as a backup (the team's `team1_cmb`..`team5_cmb` mark is now drawn only on a marked computer, and only while a human is in its team; Versus only). With cost mode and Respawn shuffle on, a marked computer does not fight; each time a human fighter of its team comes back it comes back as the next backup of the team (one use of each backup, then the line starts again once that fighter has had them all), and the shuffle is skipped for it. [NOT RUN: no way to run the game here; the key D for the mark is a guess, the exe's own key was not found]
- Cost mode, the rest of the u17 pack: the pools are drawn as one row at the bottom ("P3: $200   Team1: $200", independent fighters first, labels at 1/(n+1) of the window width) `y:` of `<cost>` is the distance up from the bottom edge of the picture (every u17 mode file writes 38, so the row sits just above the status line; a value past the middle of the picture counts from the top); `dy:` is read but only a recording would use it, and a cost match is not recorded. The character menu writes "Cost: $N" above each portrait (price of the chosen fighter, none for Random) at `cost_x`/`cost_y` of `<menu_control>` (the left edge of the text, always light blue; unwritten: 33 right of and 17 above the face) and lays the `team1_cmb` to `team5_cmb` picture of the slot's team at `team_cmb_x`/`team_cmb_y` (unwritten: on the face) when the game has the picture [NOT RUN: the Lua was only syntax-checked]
- On-screen controls rebuilt after the NTSD Android proposal and PPSSPP: the d-pad is one control (a cross of four arrow icons; a corner holds two directions) and attack, jump and defend are icons too, the F button, SET and the show/hide button too, all from the images under `scripts/base/onscreen` (32-bit BMP with alpha). The show/hide button hangs from the very top of the window and only slides left and right. Every control has its own place, size and opacity, from 0 (invisible, still working) to 10: the d-pad, attack, jump, defend, the F button (F1-F9 grid beside it, it follows the button), the button at the top centre that shows or hides the controls, and SET at the top right. SET opens the editor: drag a control to move it, choose its size and opacity, give it a keyboard key (the d-pad one per arrow), RESET and DONE. The settings are saved in config.json (`onscreen`). A finger that starts on a control never reaches the page behind it (no click-through, the pointer does not move there). The floating stick, the digipad, the chord buttons and the pause and fast-forward buttons of the old gamepad are gone (F1 and F5 of the grid replace the last two)
- New frame command `icon` (`context.icon(resource, x, y, w, h, alpha, tint)`): a whole image stretched to a size with an alpha (0-255) and a tint, smoothly scaled; images under `mods/` keep their alpha channel (`SpriteCommand::dest_width/dest_height/alpha`)
- LF2 Darkfiren background modes: `respond` filters a background's layers and `arest` its opoints. A layer or opoint is used when the chosen mode lists its value (none given = 0); a mode without the key lets everything through. The background's first mode stands when no other is chosen (also for Random and Stage). `bg.dat` `opoint:` blocks are read (up to 50); the ones the mode lets through put their object on the stage when the round begins (position, first frame, facing, team, hp, mp, blink time; join/reserve not done)
- Modes with `respond`/`arest` are choosable in the mode grid (`fall` and `wait` still are not)
- LF2 Darkfiren background modes: `hurtable` (1 friendly fire, 2 no damage with the summary box still counting it, 3 both) and `gain_mp_a`/`gain_mp_v` (percent of a hit's injury given as MP to the attacker and the victim, characters only, MP may pass 500; the MP bar is drawn clamped to its frame)

- LF2 Darkfiren's `data/mode/mode4.dat` now sets the positions of the wide character menu: the menu picture and slot grid (`<menu_control>`), the fighter roster (`<grid_char>`), the background grid (`<grid_bg>`) and the background mode grid (`<grid_bg_mode>`). A value the file lacks keeps the built-in one; the COM label on the roster follows the file's `com_x` (7) instead of the human's 12

- LF2 Darkfiren Stage mode: `data/stage.dat` as a level list (`<stage_information>`), each level's file read as stages numbered level id * 10 + stage id (up to 200 stages). A stage plays on its own `bg:`; `when_clear_goto_stage` jumps to another stage, `end: 1` shows the credits, `end: 2` returns to the menu, and without `end:` the next visible level follows. The Background row of the menu opens a level grid (`<grid_stage>` of mode4.dat) with the levels' `small` pictures. `team:` (-1 independent, 1 to 5; not for prisoners), `pic:` (skin offset), `mp:`, `z:` and `fx:` (fixed position, without the random draw) of a stage object work. Read but not used yet: phase `time:`, `type:`/`ptype:`/`next:`/`mode:`/`respond:`/`hex:`, `command:`, the lock values of `hidden:`

- LF2 Darkfiren time limit (`<time>` of mode4.dat): the wide options menu gets a Time limit row (Off, then the listed times). When the time is up the round ends at once, the fighters lose control, and the winner follows the list's `type` (1 highest hp, 2 highest dhp, 3 most damage, 4 most kills; a tie has no winner). The time left is drawn under the HP frames. Not in Stage mode; a match with a time limit is not recorded and is not played over the network

- LF2 Darkfiren cost mode (`<cost>` of mode4.dat): the wide options menu gets a Cost pool row (Off, then 200 to 9999). Every team has one pool; a beaten fighter costs its price (`kind:`, or the `cost:` groups) and comes back at once while the pool is above 0, with hp and mp cut down when the rest does not cover its price; at 0 the team is out and the other team wins. The pools are drawn under the clock; with a time limit the team with more cost left wins. Not in Stage mode; a match with a cost pool is not recorded and not played over the network. Respawning as another fighter of the `random:` list is not done

- LF2 Darkfiren Beat the Clock (Time Battle): a stage phase's `time:` is the seconds to beat it in. The clock runs while the phase's enemies are on the stage and is drawn under the HP frames; at 0 the stage is lost and the fighters stand without control

- LF2 Darkfiren `<misc>` of mode4.dat in the wide menu: the music line takes its position (`music_x/y`) and colours (`hexf`, `hexb`) from the file, and with `background_small: 1` the chosen background's small map picture is drawn in its frame (`frame_x/y`, `small_x/y`, `pic`). Random, Lee On Road and Stage mode show none

- LF2 Darkfiren `<battle>` of mode4.dat: in the wide layout the nine soldiers of Battle mode (troop picker order) come from the file's nine `id:` lines (30 31 33 34 39 32 35 36 37 as shipped); a soldier whose id the original does not know gets 500 hp. A file without exactly nine ids, or the classic layout, keeps the built-in soldiers

- LF2 Darkfiren More options (`<menu_small>` layers 8 to 10) in the wide options menu, under Time limit and Cost pool: **Item drops** (off: no random weapon drops, no F8 fill), **Transform** (off: Louis stays Louis at state 9995) and **Respawn shuffle** (with a cost pool: a fighter chosen with Random comes back as another id of the `<cost>` `random:` list, not its own and, if possible, not one a living fighter has). A match with any of them changed is not recorded and not played over the network. **TU mode** (every mode of the wide layout): 2tu (default) reads the keys every second time unit like the original, 1tu every one, for smoother input; a 1tu match is not recorded and not played over the network

- LF2 Darkfiren's options panel (`<menu_small>` of mode4.dat) in the wide menu, with its own pictures: rows `b1` to `b12` stacked from (3,3), the selected one lit by `n1` to `n12`, values written into the boxes (background, difficulty, bg mode, time limit, cost pool and its check marks, TU mode). Layers follow their `hidden` (1 to 3 need the cheat code, 4 never) and `mode:` tags; Bg Mode and Time Limit show their disabled pictures where they do not apply. Reset Random: jump closes the eye and hides what Random gave until the match. The cost row: attack changes the pool, jump turns Respawn shuffle on or off. The More options row (layer 10: drop, transform, shuffle) shows when its `hidden` is 0. Without the pictures the classic panel stays

- LF2 Darkfiren input tags: hit_f/hit_b/hit_uz/hit_dz and hold_a/d/j/f/b/uz/dz (computer fighters never hold), hit_Faj/Uaj/Daj as the jump-key sequences' fallback.
- LF2 Darkfiren frame effects: dx/dy/dz direct movement, hp/chp/cmp, caught, hit_g landing frame and next 13XX random jumps.
- LF2 Darkfiren flow states 80/81/82, 121-139, 62-66, 85/86, 20/21, 150-159, 364X, 4xxx, 17xxx, 404 and 405.

- LF2 Darkfiren: raised the object slot capacity from 400 to 1000 and spawn up to 20 opoints per frame.
- LF2 Darkfiren: itr tags dvz, drain, gain (17xxx heals HP), recover, dbdefend 1-4 and spark (-1 / image set index).

- UI: layout baru "wide 1018" (mode2.dat); pemilihan berkas mode dan lebar dari `data/mode/mode.dat` (`game/ui_modes.lua`).
- UI: HUD membaca gaya dari `data/frame.dat` (`game/ui_hud.lua`); bar dan flag per objek dari `record.display` bila ada.
- UI: tag frame `shadow`, `bound`, `amount`/`loop`, `center_z` dan state tak terlihat (`value.st.invisible`) digambar oleh `match_screen`.

- LF2 Darkfiren: generic `game/dat_text/<path>` and `game/mode_file/<k>` resources give scripts the decrypted text of data files.
- LF2 Darkfiren: system.dat lists and settings (`system_data`), hidden/unlock rules with saves keys (`unlock.allows`).
- LF2 Darkfiren: bgm.dat track list (hidden, boss, hex, mode, respond) and sound.dat sound list.
- LF2 Darkfiren: kind.dat, fusion.dat and stage damage modifier files parsed (`sd_global`).
- LF2 Darkfiren: background mode tags width, zboundary and dvy take effect; centery and attacking are exposed as `state.bg_area`.

- LF2 Darkfiren: `hold_*` frame tags now count the key held down (about 2 seconds) across frame changes instead of inside one frame.
- LF2 Darkfiren: `hit_g` and `9xxx` landing frames also work when the previous height was less than one unit above the ground.
- LF2 Darkfiren: a fighter whose lives were set by a `4xxx` frame blinks out and gets up again, using one life, when beaten.
- LF2 Darkfiren: `6XXX` charge frames forget a key tapped right after entering and wait for the key to be pressed and held.
- LF2 Darkfiren: `5XXYY` earthquake axes written `00` do not move (so `55200` shakes along x only).

- LF2 Darkfiren: bdy kinds 1xxx / 2xxx / 1xxyyyzzzw now also work in stage mode on ordinary objects (only the criminal keeps its protection).

- UI: layout "wide 1018" kini jalan di game nyata: berkas mode game dibaca dan didekode di Lua (`game/data_text.lua`), dengan salinan bawaan (`game/mode2_builtin.lua`) dan catatan di layar bila dipakai.
- UI: gempa layar (state 5XXYY) menggeser arena di `match_screen`; `center_z` mengikuti aturan Darkfiren (z + center_z - 20000).
- UI: judul mode digambar di layar pilih karakter (layout lebar); gaya HUD bisa dipilih di Opsi (`hud_style`).

- UI: gaya HUD yang dibuat khusus untuk satu lebar (mis. Widescreen_Radar, 1018) tidak lagi digeser ke tengah, sehingga kotak HUD tidak tertimpa radar.

- LF2 Darkfiren: itr reach on the x axis raised from 1000 to 10000.
- LF2 Darkfiren: time stop objects neither attack nor are attacked; a background mode's `attacking` scales hit damage and `centery` sets the height of random weapon drops.
- LF2 Darkfiren: per-object statistics fx.killed_by, fx.last_killer, fx.combo and fx.combo_age; lethal poison counts as a kill.

- UI: lebar jendela pertandingan (`background.set_window_width`) diatur dari layout tiap pertandingan dibuat; kunci buka stage diberikan di akhir stage; pilihan tim mengikuti `constants.teams.enemies`; radar memakai gambar hidden/clone/heal; mode background width, zboundary, dvy, centery ditandai didukung.

- LF2 Darkfiren: characters made by an opoint with the creator's own record id are marked as clones (fx.clone, fx.clone_owner).
- LF2 Darkfiren: the user of a time stop can hit frozen objects; frozen objects never attack.
- LF2 Darkfiren: combo rules (respond, caughtact, effect) read from mode.dat <combo>; kills made while catching are recorded; mimic keeps who applied it (fx.status.mimic_by).
- LF2 Darkfiren: victim states 70 / 75 defend from both sides; states 601 / 602 / 603 keep the victim out of the injured / falling frames; system.dat <henry_arrow> and <john_biscuit> lists; sound calls pass the object id.

- UI: `hidden:` pada mode, level stage, panel kecil, dan gaya HUD dinilai per entri lewat `unlock.allows`; minibar karakter (`<minibar>`) digambar di bawah karakter; mode background `attacking` ditandai didukung.

- AI 2: paket uji ponsel R7 (karakter uji AI2STAT, `PANDUAN_UJI_R7.md`) dan tes otomatis `st_testpack_r7_test`; tidak ada perubahan perilaku permainan.

- LF2 Darkfiren: `ppoint` makes an object follow its owner at an offset (x, y, z).
- LF2 Darkfiren: extended `cpoint` (daction/faction/baction/uzaction/dzaction while holding, `z`, drain/gain/recover) and itr `respond` as holding time for catch itrs.

- LF2 Darkfiren: `platform.plane_at` for itr kind 30-89 platforms (landing plane for kind X0; physics.lua must call it).

- AI 2: platform (itr kind 30-89, tahap 1 = X0): `physics.lua` memakai `platform.plane_at` sebagai bidang pendaratan (`value.floor_y`); pemeriksaan "di tanah" di control/animation/frame_rules/st_frame/ai/camera/match ikut. Tanpa platform perilaku identik. Tes baru `st_platform_test`.

- AI 2: `physics.lua` memakai parameter `current` dari `platform.plane_at` (rise_limit milik AI 3); trik kaki diturunkan 24 dibuang. Tanpa perubahan perilaku.

- LF2 Darkfiren: catching itr (kind 1) frames per side (catchingact/caughtact left, pickingact/pickedact right, negative = turn around); fixes a crash on negative frames.

- AI 2: bug charge macet diperbaiki (`st_states.after_control`: charge berakhir bila frame bukan frame charge, kecuali fall -1); `st_block.lua` menyertakan prisoner (tipe 5) pada kind 60-89; dokumen jawaban pengembang Darkfiren.

- LF2 Darkfiren: platform kind 60-89 now also affect type 5 (prisoner), as added on purpose by the Darkfiren developer.
- LF2 Darkfiren: an energy ball in a state 3007 frame is stopped by a platform plane (y := plane, velocity 0) and goes to its hit_g frame.

- AI 2: bola ber-state 3007 di atas platform berhenti di bidang (match.physics_item membaca state sebelum physics.step; platform.land_ball sesudahnya).

- LF2 Darkfiren: `platform.land_ball(value, frame_before)` also works after `physics.step` has already moved a landed ball to its hit_g frame.

- LF2 Darkfiren: who-killed-whom display (`<bmp_begin>` of the mode file): one row per kill with the attacker, a picture by killer type, and the victim, in team letters with the character name, for `times` ticks, `loop` pixels apart.

- AI 2: etc_mode 1 (pesan ETC menempel pada pemain p1..p8 yang memberi perintah) di frame_rules.lua.

- (no code change) integration test for platform.land_ball with the real physics.step.

- LF2 Darkfiren: the HUD panel shows a fighter's own counters (`<stats_count>`: hp, mp, kills, damage, status timers, ...) and status pictures (`<effect>`: poison, weak, manacle, delay, confus, join, mimic, bound, facing), as the data file asks.

- LF2 Darkfiren: stage and battle display commands carry an anchor (left, centre, right) so the wide layouts place them without guessing; the stage mode shows the boss bar (`<bossbar>`) of the boss.

- AI 2: bola ber-state 3007 yang berdiri di bidang platform ikut dibawa oleh frame platform (st_block); stats.oids dari parser dites dalam bentuk aslinya.

- LF2 Darkfiren: pausing shows a summary box (the score table so far) with a check box to hide it; the transformation grid (`<phase>`) now honours `oid`, `hidden`, `caughtact`, `pickedact`, `smallt` and the D key.

- LF2 Darkfiren: state 3007 balls have their own HP (opoint `hp:`, default 500): hits damage them without turning them, below 0 they go to the frame's hit_d; frame tags `attacking` (1-3) and `cover` (1-2) work with this state (new module game/fx_ball.lua).
- LF2 Darkfiren: `<weapon_piece>` `team: 1` keeps the pieces in the broken weapon's team and owner, otherwise they are independent.

### Fixed
- Menus: no bare viewport colour is left beside or below a `<menu_back_N>` scene: a scene narrower than the viewport is repeated to both sides and the lowest opaque layer is stretched down to the bottom edge. Holes inside the scene (e.g. between two hills beyond 794) are filled with copies of the unlooped layers moved right by 794 and 1588, drawn behind. Scenes laid out for exactly 794 are not repeated or filled; a transparent picture against the scene's left or right edge stays on the screen's edge. [BELUM DIUJI] not run
- UI: the character minibar (`<minibar>`) is drawn above the head: layer `y` counts upwards from the top of the sprite instead of downwards from the ground line (it sat under the feet, over the name label). [BELUM PASTI] anchor, taken from one Darkfiren screenshot
- LF2 Darkfiren menus: the colour and pictures behind the title screen (`<menu_back_2>`) and the launch and network screens (`<menu_back_1>`) come from system.dat: `type:` 0 colour only, 1 one random picture, 2 all, 3 one random animation group; layers at `x`/`y` with `transparency`, `loop` (repeated to the right edge, at most 20) and the `cc`/`c1`/`c2` blink; without the blocks, and with the original Darkfiren system.dat, the picture is the same as before (AI5 R20, which includes R19)
- Android: the app is locked to landscape (`sensorLandscape`: both landscape directions, never portrait) in the activity's manifest entry and in `setOrientationBis`, which set `FULL_SENSOR` whatever SDL asked for (bug014)
- Locked characters follow Darkfiren: `hidden:` written in a character's `<bmp_begin>` overrides the id default (30-39 and 50-59 locked; 0 opens, 1 to 3 follow the unlock keys, 4 never), a non-empty `<id_locked>` list of system.dat replaces that default, and `kind: -1` keeps an id out of the character menu and roster while a `<phase>` list can still offer it (applied by the owner, bug013)
- Character menu: the colours of its texts come from an OpenLF2 `<TCo>` ... `<TCEnd>` block of the mode file: `Hex1:` and `Hex2:` (RRGGBB) the two colours the blinking "Join?" text moves between in 6 steps, `Hex3:` the colour of a confirmed text (name, "----", fighter, team); a colour the file lacks or writes wrongly keeps the built-in one (25, 70, 255), (175, 220, 255) and white (applied by the owner)
- Character menu of the wide layouts reads the rest of `<menu_control>`: `name_x/y` (player name, "Join?", "Computer"), `fighter_x/y`, `team_x/y`, `name` (1 hides the player name), `team0_flag` to `team4_flag` (pictures) and `bound` with `mode:` lines (0: the same fighter cannot be chosen twice); a tag the file lacks keeps the classic place; `face_x/y` of R27 are part of it (AI4 R28)
- Pictures asked for without an extension (the built-in `pe/...` ones, e.g. `menu_clip`, `menu_back3`) can be PNG files: the renderer decodes by the 8 byte PNG signature as well as by a `.png` name, so a `resource.dat` line or an `lf2_exe/` file that is a PNG loads with its alpha channel instead of failing as a BMP (bug011)
- LF2 Darkfiren: the AI, the camera focus and the starting HP of a random healing drink follow `<hp_refill>` and `<mp_refill>` of system.dat instead of the milk (122) and beer (123) ids; without those lists the old ids apply (AI2 R36)
- `data/resource.dat` is read by the order of its lines, not by file name: the Nth `pic:` line is the Nth built-in picture (LF2_CURSOR, MENU_CLIP, ... LOADING; 48 names), so changing a line's folder or name now changes where that picture is read from; a shorter file keeps the executable's bitmaps for the rest (AI1 R12)
- HUD status box: its small face is `smallb:` of the skin worn or of the header (readme "skin system.txt", alternate small image at the framebox), falling back to `small:`; the scoreboard and championship menus keep `small` (applied by the owner)
- Launch and title menus: the viewport is as wide as the window (at 550 high) instead of 794 with bars at the sides: what the menu draws is moved into the middle, the viewport is as tall as the `menu_back` picture (never below 550) and as wide as the window's shape makes it at that height, the picture is centred by its own size (read from its BMP/PNG header, so a 1018 x 550 picture or a taller one is seen whole; what is left of the viewport keeps its colour) and the pointer is given to the menu in its own coordinates (bug010; the title's own stretching of the background, bug009, is replaced by it)
- Character menu: `width:` and `height:` in a layout's `<mode_information>` of mode.dat (1 to 8192) give the picture size of its menu (a block with a `width:` and no `respond:` answers to that width); the status line sits at the picture's bottom edge (applied by the owner)
- Character menu of the wide layouts: `face_x` and `face_y` of `<menu_control>` place the first slot's face (the others follow by the slot spacing); the defaults give the same place as before (AI4 R27)
- LF2 Darkfiren: combat, opoint spawning and drinking read more system.dat lists instead of fixed ids: `<freeze_column>`, `<criminal_free>`, `<weapon_flute_sky>`, `<weapon_ww_sky>`, `<z_states>`, `<z_oid>`, `<z_movement>`, `<hp_refill>`, `<mp_refill>`; empty or missing lists keep the original LF2 ids (AI3 R34)
- LF2 Darkfiren stages: `hex:` colours the stage name, `type: 1` survival, `ptype`/`next` at the end of a stage, `max:` followers per owner, `respond:` blackout, `mode:` of a stage's background, and `<menu_back_N>` for the main menu background are read from the data (AI5 R22)
- LF2 Darkfiren `system.dat`: the `data:` and `control:` tags (names of data.txt and control.txt under `data/`) are followed by the game and by the game-folder check, which no longer refuses a folder whose data.txt was only renamed (AI5 R23)
- Object data: the closing tags of the header frame lists (`walking_frame_end:` and the others) are skipped without a diagnostic (AI1 R11)
- Object data with more than one `<bmp_begin>` header (two characters pasted together, e.g. `naruto_cloneY.dat` and `naruto_cloneO.dat`) is accepted instead of failing with `sprite sheet ... needs w:` and closing the game: the sheet position starts again at each header, so a later header's Nth `file` replaces the Nth sheet (bug008)
- Bitmaps with OS/2 core, V4/V5 and the related 52/56-byte headers (BI_BITFIELDS with the standard BGRA masks, planes 0) are rewritten to a plain one-plane header and load (applied by the owner)
- Object data: the paths and names of `file`/`head`/`small`/`name` and weapon strength and frame names may be up to 300 characters (the limits were 40, 36, 60, 30 and 20) (applied by the owner)
- Script frames: a drawing command (sprite, icon, fill, text) with a field out of range is dropped instead of ending the whole frame; the error text names the value and its range (applied by the owner)
- Integers outside 32 bits in data files saturate (as strtol in LF2) instead of being an error (applied by the owner)
- Kill display (who killed whom): the picture is centred between the end of the attacker's name and the start of the victim's name (it sat at `dx` and covered the attacker's name); at `dx` when the picture's width cannot be read (bug006)
- HUD counter type 38 (hits) is the running combo, the number of the `N_hit` display, and disappears with that display (nothing is drawn); it showed the total of hits made (bug005)
- LF2 Darkfiren HUD styles: the counters that were missing (cui3, Wcuiv1: a comment after `count:`) are shown, and `facing` of a counter ends the number at x (the number boxes of the frame pictures), so the numbers no longer cover the labels (AI4 R26)
- 8P widescreen (`wide 1018`, `mode2.dat`): the background list in the character menu is a strip of three pictures in one row (`<grid_bg>` with `centerx` above 0, panel `BOX_STAGE` at (1, 140)); it was drawn as a vertical list that ran out of the panel. Left/right (and up/down) move along it, a tap chooses a picture. The vertical list of `mode4.dat` is unchanged (bug001)
- Wide character menu: the roster no longer prints every fighter's name under its face; only the owner label (P1, COM) under a face a slot has chosen is drawn, as in LF2 Darkfiren (bug003)
- Combo display (`N_hit` above the attacker): the letters are cut from `combo_hits.bmp` every w + 1 by h + 1 pixels (the sheet's blocks are 15 x 15 with a 1 pixel green line at the right and bottom edge, so it runs every 16), not every w by h; the cuts drifted off the letters and showed the green lines (bug004)

### Changed
- The background layer limit is 1000 as in LF2 Darkfiren (was 30; Forbidden Tower has 37 layers and failed to load)

## [1.1.1] - 2026-10-18

### Added
- A fast-forward button in the top left corner of the on-screen gamepad, like the pause button on the right (it is F5)
- Escape or the back button during a fight asks "Leave the fight?" (a dialog like the exit question) and leaves like F4 on confirmation

### Changed
- Fast-forward always overlaps the simulation with rendering, whatever the draw time

### Fixed
- Typing into text fields (names, recording info, network address) on Android and iOS: Backspace and Enter taps of the soft keyboard are no longer lost, and typed characters keep their case
- Android: coming back to the app no longer leaves a black screen: the renderer is opened anew once the window surface is back (also after a lost graphics device on other platforms)

## [1.1.0] - 2026-10-17

### Added
- Windows installer (Inno Setup, English, German, Chinese) replaces the zip: optional download of the original game installer, `.lfr` file type registration, Start menu entry and uninstaller
- Language option (default, english, chinese, german): translated text is drawn with bundled TrueType fonts through SDL3_ttf, rendered once per text and cached; the default language keeps the bitmap font
- Font antialiasing option, shown when a translated language is selected
- Translation system for scripts (`i18n.tr`, one module per language) and a text draw command for the host
- Translated languages also replace the text baked into the original's menu bitmaps; `english` shows only the English part of the original's bilingual strings
- The open-file dialog for recordings, the desktop entry, the AppStream metadata and the MIME type description are translated (German, Traditional Chinese)
- Alt+Enter switches between fullscreen and window at any time (also in the setup dialogs), without any other action

### Changed
- The summary screen ends with a fresh attack or jump press of any player or a controller's south button, like the demo, so it also works in replays
- A window that leaves the maximized or fullscreen state returns to the original resolution instead of its previous size
- Without `--renderer`, xBRZ upscaling is looked for in the SDL_GPU renderer, then in OpenGL, before settling for the system's default renderer, so it is offered on Windows machines whose GPU renderer cannot run it
- Automatically overlap live simulation with rendering when the frame budget is exceeded, returning to current-frame rendering when there is enough headroom; fall back to synchronous execution when threads are unavailable
- Reduced Lua/C++ frame overhead by sending drawing, audio and control commands in one typed opcode batch
- Reduced sound scaling work with a bounded cache of volume/pan variants and faster sample rounding

## [1.0.0] - 2026-10-17

### Added
- Drag and drop `.lfr` recordings onto the launch or title menu to play them
- Open `.lfr` recordings directly from the command line or Linux file managers, with file type registration; F4 or leaving the result screen closes the application when opened this way
- Support for the alternative `lf2_v20a_Setup.exe` installer in native and browser builds, with SHA-256 verification and automatic discovery in the configuration directory
- Exit confirmation on Escape or Android's back button, controllable with keyboard, gamepad, mouse and touch
- Links to the original authors' sites in the launch menu credits
- HP bar flash while healing and remaining-lives labels above enemies, as in the original
- Demo can be ended at any time with attack from any controller or the on-screen controls

### Changed
- Reduced simulation work in crowded fights by skipping impossible collision pairs while preserving hit order and cooldown timing
- Reduced sound playback processing by reusing scaled audio buffers and bypassing scaling when no volume or pan adjustment is needed
- The expanded battlefield scrolls a window of the full screen width across the stage or the open stage section, so the stage edge is the screen edge; backgrounds continue past their pictures without scaling
- Web build uses SDL 3.4 and follows the screen size when entering fullscreen or rotating a phone
- Credits are shown on four lines
- Text colours of the scoreboard, stage and battle status lines, recording and volume messages, battle setup and control settings match the original; battle strategy lines use the team fonts

### Fixed
- Letterbox bars painted black over the picture's colours and the on-screen controls on the web
- Team order markers drawn away from the player in the expanded battlefield
- Status and text under bosses and the Stage mode scoreboard result

## [0.9.4] - 2026-10-12

### Added
- Subtle version and Git revision label on the launch menu

### Changed
- Reduced CPU work and allocations in battle simulation, collision detection, AI and rendering snapshots

### Fixed
- Weapon targeting after its holder is removed, preserving original replay behavior
- Julian and Firzen MP regeneration when HP is negative
- Stage reserve lives for recruited allies when all players are defeated
- Projectiles and effects drawing outside the battlefield

## [0.9.3] - 2026-10-11

### Added
- Optional expanded battlefield layout with support for parallax backgrounds
- Desktop window size, position and maximized state are saved and restored before showing the window; Wayland controls positioning

### Changed
- Semi-transparent on-screen controls, with no overlapping diagonal highlights on the digipad
- Options menu adjusts its layout to the available settings
- High-density rendering enabled across platforms
- Updated credits, website links and development notice
- TLS certificate verification disabled for installer downloads; installer SHA-256 verification remains enabled

### Fixed
- Keyboard and gamepad access to website links and the recording folder
- Recording help and special move links
- iOS pause button in widescreen, info bar and application exit
- Template background loading with incomplete BMP palettes
- Compiler signedness warnings; compiler warnings are now treated as errors

## [0.9.2] - 2026-10-10

### Fixed
- Black sprites with the OpenGL ES renderer
- On-screen gamepad is now also hidden when mouse force mode is active
- Launch script for ROCKNIX

## [0.9.1] - 2026-10-02

### Added
- On-screen gamepad (digipad): configurable, drawn as an overlay (also in the letterboxed area), enabled by default and larger
- On-screen special buttons and a pause button
- Touch tolerance for on-screen controls
- Support for multiple screen orientations
- Flatpak packaging
- Portmaster build

### Changed
- Linear filter is now the default (and fixed)
- All options are now shown in the config

## [0.9.0] - 2026-09-28

- Initial release
- LF2 Darkfiren: itr kinds 17 and 18, kind 14 respond 1-7; bdy zwidth, kinds 1xxx/2xxx/50-55 and 1xxyyyzzzw, weapon pickup respond.
- LF2 Darkfiren: opoint hp/team/z/mp/dvz/effect/centerx/centery/centerz/framea/reserve/attacking/pic, holding kinds 3/5/6/7 and wpoint cover 2.
- LF2 Darkfiren: itr status effects poison, manacle, delay, confus, weak, join, mimic, bound and facing (kind 0 and 9 only).
- LF2 Darkfiren: the blast and ground fires of `hit_Fa` 26 are placed on the ground even when the exploding object is in the air.
- LF2 Darkfiren: the Radar HUD style now draws the radar (base picture, one dot per object, blinking, camera frame) from the frame file's `<radar>` block.
- UI: HUD styles made for one specific width (e.g. Widescreen_Radar, 1018) are no longer shifted to the centre, so the HUD boxes are not covered by the radar.
- LF2 Darkfiren: `background.switch` and `switch_state` (states 9XX, 9XXYY, 7XX, 7XXYY) exist for background changing, and at most 20 sounds play per flush.
- LF2 Darkfiren: itr reach on the x axis raised from 1000 to 10000.
- LF2 Darkfiren: time stop objects neither attack nor are attacked; a background mode's `attacking` scales hit damage and `centery` sets the height of random weapon drops.
- LF2 Darkfiren: per-object statistics fx.killed_by, fx.last_killer, fx.combo and fx.combo_age; lethal poison counts as a kill.
- LF2 Darkfiren: weapon `<sound>` blocks are read one entry per `bound:` block (up to 100), with `bg:` and `mode:` as sets.
- LF2 Darkfiren: background mode tag `width: -1` uses the window width; mode areas also carry dicontrol, start_frame, reserve, dx, dvx, dz and dvz.
- LF2 Darkfiren: finishing a stage can unlock the next stage or level (respond key); the combo settings are read from `mode1.dat`.
- LF2 Darkfiren: sounds of items and effects outside the screen are still heard, played at the edge of the hearing area.
- LF2 Darkfiren: `sounds.weapon_path` picks a weapon sound per background and mode from the weapon `<sound>` blocks, falling back to the weapon default sound.
- UI: the match window width follows the layout, a stage's unlock key is granted when the stage ends, team choices follow the number of enemy teams, and the radar shows hidden, clone and healing marks.
- LF2 Darkfiren: background `state:` layers and `transparency: -1` paths are read; background modes can carry the team HP bar and quest settings (new module `sd_quest`).
- LF2 Darkfiren: characters made by an opoint with the creator's own record id are marked as clones (fx.clone, fx.clone_owner).
- LF2 Darkfiren: the user of a time stop can hit frozen objects; frozen objects never attack.
- LF2 Darkfiren: combo rules (respond, caughtact, effect) read from mode.dat <combo>; kills made while catching are recorded; mimic keeps who applied it (fx.status.mimic_by).
- LF2 Darkfiren: victim states 70 / 75 defend from both sides; states 601 / 602 / 603 keep the victim out of the injured / falling frames; system.dat <henry_arrow> and <john_biscuit> lists; sound calls pass the object id.
- LF2 Darkfiren: Darkfiren stages get a random stage id, and the stage unlock key is corrected.
- LF2 Darkfiren: the stage enemies are team 6 and team 5 is a normal team; ten player slots (0-9, computers picked at the menu at slot + 10).
- LF2 Darkfiren: `<stats>` caught, recmp, regen_hp, regen_dhp, regen_mp and reserve of a character's own data file now act.
- LF2 Darkfiren: itr status effects manacle, bound, facing, weak, confus and mimic now act on the control, mp and recovery code.
- LF2 Darkfiren: a player fighter takes its skin, start frame, reserve and start position (dx, dvx, dz, dvz) from its data and the background mode; the mode's centery sets the drop height of revived fighters and falling weapons.
- LF2 Darkfiren: `fx.reserve` of an opoint sets a fighter's lives; `fx.clone` marks clones (state 21); id_no_blink and the pdk control (dicontrol) are read from the data; the camera view width follows the layout (1333/1018).
- LF2 Darkfiren: stage tags `join_pic:`, `<protect>` and `max:` are read; a protected object dying ends the game at once.
- UI: `hidden:` of modes, stage levels, small panels and HUD styles is judged per entry through `unlock.allows`; character minibars (`<minibar>`) are drawn under the fighters; background mode `attacking` is marked as supported.
- LF2 Darkfiren: data-driven <armor> (types 0-4, ratio, decrease, mp, hp, recover, action, delay, spark, sounds, system.dat armor_s and defend lists); characters without it keep the original armor.
- LF2 Darkfiren: weapon strikes use the new <weapon_strength_list> keys (drain, gain, recover, dbdefend, spark, dvz, selfinjury).
- LF2 Darkfiren: the window title follows `name:` of `system.dat` (a no-op where the platform has no title bar), and the cheat words come from `cheat1:` and `cheat2:` of `system.dat` (defaults LF2.NET and HEROFIGHTER.COM).
- UI: the D key on the character select screen cycles the fighter skin (`options.slots[slot].skin`), and the face and small HUD face follow the skin.
- LF2 Darkfiren: background modes read `shadow` and `shadowsize`, and the frame interval comes from `fps_value` and `fps_value_f5` of `system.dat` (a 0 keeps the original value).
- LF2 Darkfiren: `ppoint` makes an object follow its owner at an offset (x, y, z).
- LF2 Darkfiren: extended `cpoint` (daction/faction/baction/uzaction/dzaction while holding, `z`, drain/gain/recover) and itr `respond` as holding time for catch itrs.
- UI: a combo counter ("N hit") is drawn above the attacker, read from the `<combo>` block of the mode file and `fx.combo`.
- Battle mode: the squad fall height uses the mode tag `centery` (below 0) when present; without the tag it stays -300.
- LF2 Darkfiren: itr kind 30-89 platforms (stage 1, kind X0) act as a landing plane through `platform.plane_at`, and every "on the ground" check follows that plane; without platforms nothing changes.
- LF2 Darkfiren: itr `catchingact:` and `caughtact:` read one or two numbers (LF2 2.0a writes two), and a platform keeps carrying an item standing on it when the platform rises (`physics.lua`).
- LF2 Darkfiren: combat and chase/projectile code treat the platform plane (`value.floor_y`) as the ground, and an item that starts on the ground with a `start_frame` keeps that frame instead of being replaced by the landing frame.
- LF2 Darkfiren: catching itr (kind 1) frames per side (catchingact/caughtact left, pickingact/pickedact right, negative = turn around); fixes a crash on negative frames.
- LF2 Darkfiren: team HP bars and background quests are filtered by the mode tags `wait` and `fall` (not `respond`), and a rising platform carries an item standing on it via `platform.plane_at(match, value, current)`.
- UI: the battle viewport takes the height of a taller background (`background.view_height`, at most 1000), so the whole picture and the floor are visible; the platform scales it to the window.
- LF2 Darkfiren: absolute-block platforms (itr kind X1, e.g. floor.dat frame 350 kind 31/61) push items out of the block box (`st_block.lua`).
- LF2 Darkfiren: itr bounce (`dx/dy/dz`) and per-side `pickingact`/`pickedact` for kind 1 catches.
- LF2 Darkfiren: absolute-block platforms (X1) follow the original routine: all limits exclusive, per-axis correction to the entry edge, blocked from below, speed kept, type-5 objects and balls are not blocked.
- LF2 Darkfiren: itr bounce, per-side catching frames for kind 1/3, and Leaf.F effects 8-16 (type filter, respond state, catchingact/caughtact -1/-2/-3).
- UI: layout "wide 1018 10P" (mode3.dat, only when opened by `unlock.allows`) with 10 slots on the character screen, a 10-player HUD and a 10-row score board.
- LF2 Darkfiren: unlock keys are saved to the game file `saves.txt` (path from `file:` of `system.dat`, default `data/saves.txt`), with a fallback to `config.json`; both are merged on load.
- UI: with the 10 player layout the character screen counts down once every one of the 10 slots is idle or ready (the slot count was fixed at 8).
- LF2 Darkfiren: platforms X1-X5 follow the original PDK routines (blocks, moving, resistance, bounce) and carry items; platform.plane_at and the combat code agree on the plane height.
- LF2 Darkfiren: slow motion at the end of a round from slow_motion and slow_power of system.dat (milliseconds added to the frame step; F5 fast mode is not slowed).
- UI: the mode line, FPS, volume and replay clock sit at the bottom of the real battle canvas (794, 1018 or 1333 wide, 550 to 1000 high) instead of fixed classic coordinates.
- LF2 Darkfiren: an X5 bounce platform releases a held victim (grab.release_victim) and X3/X4 platform rules follow the original routines; difficulty-gated unlock keys and the volume text (st_vol) are read; music is kept in sync after a flush.
- LF2 Darkfiren: a stuck charge (6XXX) ends when the frame is no longer a charge frame; platforms kind 60-89 also affect prisoners (type 5), and an energy ball in a 3007 frame is stopped by a platform plane.
- LF2 Darkfiren: slow motion at the end of a round now applies to every mode (demo included) and to the F5 fast step; background mode camera tags zcam, zcamera and cam_pause are read.
- LF2 Darkfiren: vertical camera state.camera_z from the mode tags zcam and zcamera (camera.lua, with the 99XXX frame object as focus for zcamera); the renderer subtracts it from the screen y. Without the tags it is 0.
- LF2 Darkfiren: platform kind 60-89 also affect prisoners (type 5), and an energy ball in a 3007 frame is stopped by a platform plane.
- UI: the battle draws with the vertical camera `match.camera_z` (zcam/zcamera), shadows follow the platform plane (`z + floor_y`), sprites beyond +-8192 are skipped, and the background preview draws BG_FRAME first.
- LF2 Darkfiren: an energy ball in a 3007 frame above a platform now really stops on the plane (`match.physics_item` reads the state before `physics.step`, `platform.land_ball` runs after it).
- LF2 Darkfiren: Leaf.F itr `sound` 1-18 plays the default sounds of effects 8-16 on characters, and `platform.land_ball` has a guard when `physics.step` has already moved a landed ball.
- LF2 Darkfiren: `fx.last_killer_type` (record kind of the object that dealt the killing blow) for the kill board.
- UI: who-killed-whom display (`<bmp_begin>` of the mode file): one row per kill with the attacker, a picture by killer type and the victim, in team letters with the character name, for `times` ticks and `loop` pixels apart.
- UI: in the wide layouts (1018, 1333) the character select puts the background preview and the music line at the right edge and its popup lists in the middle, and the match summary, stage banners, team lines, demo and function key line follow the wider picture instead of the classic 794.
- LF2 Darkfiren: confused characters get a random permutation of the seven keys (PDK 0x430e9e), and a character landing from frame 212 or state 6 goes to frame 215 without `hit_g` (PDK 0x40e783).
- LF2 Darkfiren: blood (`bpoint`) shows up to five points per frame, with width, height, colour and the HP percentage; the team order message box is as wide as the mode's `etc_width`; background mode `etc_width` and `etc_mode` are read.
- LF2 Darkfiren: weapon animations from `<stats>` of a character (normal_attack1/2, jump/run/dash_attack, light/heavy/sky_light/run_heavy_throw, weapon_drink) through `st_stats.weapon_frame`, and `<stats>` attacking/defend, ohp/omp and phase 1 (weapons stay inside the map area).
- LF2 Darkfiren: itr `bpoint` rect32 colours are read; the background preview in the character menu uses BG_FRAME as its frame.
- LF2 Darkfiren: `<stats>` reads the repeated tag `oid:` as a list (`record.data.stats.oids`, at most 50 values).
- LF2 Darkfiren: background mode `etc_mode` 1 sticks the team order message to the player p1..p8 who gave the order.
- UI: the HUD panel shows a fighter's own counters (`<stats_count>`) and status pictures (`<effect>`), as the data file asks.
- LF2 Darkfiren: `caughtact` is accepted next to `caught` (frame, stats, mode; frame wins), and `fx.deaths` counts deaths through `fx_stats.record_kill`.
- UI: the HUD counters (`stats_count`) also show invincible time, fall points, fusion time, armor hp and recovery time, defense and the number of deaths.
- LF2 Darkfiren: in a 6XXX state with too little MP while holding, the destination frame is XXX (the last three digits of the state, 6035 goes to frame 35) when that frame has no `caught`.
- LF2 Darkfiren: stage and battle display commands carry an anchor (left, centre, right), and the stage mode draws the boss bar (`<bossbar>`) from `stage_run.boss_slot`; background mode `caught` and `caughtact` are read for the character grab frame.
- LF2 Darkfiren: the `delay` effect slows an object (vx, vy, vz times 0.25 per tick), `<weapon_piece>` makes data-driven pieces when a weapon breaks (repeated `piece: N` blocks add entries to the group), and `decrease` of `<weapon_strength_list>` damages the held weapon.
- UI: the replay strip follows the right edge of wide pictures, combo `facing: 0` shows the count above the victim, the skin plays its own sound when changed, the HUD shows the player's nickname (`<name>`), and a fighter with a `<phase>` block opens a transformation grid on A.
- UI: the `<phase>` transformation grid of the character screen is placed from the top left corner of the fighter's portrait, so its frame sits just above the portrait as in LF2 Darkfiren, not in the corner of the screen.
- LF2 Darkfiren: `fx.combo_victim` (slot of the last victim of the running combo) and `fx.hits` (total counted hits) for the HUD (combo `facing: 0` above the victim, `stats_count` type 38).
- UI: `menu_face` (up to 30 layers with `cc/c1/c2` colour animations) is drawn on the character screen, the 10 player layout has its own score board, demo, replay and championship pages, and the kill board can be switched on or off in the pause menu.
- AI 2: koreksi stats senjata: pengaturan serangan dibaca dari <stats> senjata yang dipegang (bukan pemegang); weaponact di <stats> pemegang memakai tag kombinasi dari frame senjata (R34).
- AI 1: `respond:` yang berulang pada layer display (minibar dan lainnya) tidak lagi kehilangan nilai pertama; `layer.responds` memuat semua nilai, `layer.respond` tetap nilai terakhir (R10).
- AI 2: control.chord_available(value, chord, match) menghitung weaponact (tag kombinasi dari frame senjata) bila diberi match (R35).
- AI 3: poison: satu tick damage bila timer korban turun ke kelipatan 32 (T=300: tick di frame 12, 44, ...); korban mati tidak kena damage poison. Bola 3007 dihancurkan bila HP <= 0; amount pada weapon_piece = maksimum (R31-R33).
- UI: pratinjau latar memakai BG_FRAME saja; grid `<phase>`: `row` = sel per baris; papan skor memakai kanvas 550 bila perlu; PAUSE dan DEMO di tengah pada layout lebar; blok `stats_count`, `effect` dan `name` dari berkas gaya HUD dibaca (AI 4 R24).
- UI: `respond` pada layer minibar memakai tabel penuh (0 vs, 1 stage, 2 1on1, 3 2on2, 4 battle, 5 demo) dan boleh ditulis berulang (AI 4 R25).
