<p align="center"><img src="docs/images/lf2em-icon.png" alt="LF2 Engine Mobile icon" width="160" height="160"></p>

# LF2 Engine Mobile (LF2 EM)

LF2 Engine Mobile is a fan-made, open-source Android engine for **Little Fighter 2**, based on
[OpenLF2](https://github.com/OpenLF2/OpenLF2). It runs your own copy of the original game,
mods made from it, and **LF2 Darkfiren**. **Status: alpha (0.1.0-alpha).**

Created and maintained by **StormPixels**.

## What it adds to OpenLF2

- Plays extracted game folders (or `.zip` files) from one shared folder, `LF2_ENGINE`, instead of only the installer
- Several games side by side, detected automatically (original LF2, mods of the original, LF2 Darkfiren) and chosen in **Options → Game**
- LF2 Darkfiren data: frames up to 998, `system.dat` blocks, mode files and more
- A crash guard: a game that force closes before its first menu is not opened again until you choose it again
- Touch controls, an options page, and everything else OpenLF2 offers (see [Beyond the original](#beyond-the-original))

## Getting started (Android)

**Video guide:** [How to install LF2 EM on Android](https://youtu.be/4mRteT5U5mc)

1. Download the APK (arm64-v8a, Android 5.0+) from the [Releases](../../releases) page and install it.
2. Allow **All files access** when asked. LF2 EM creates `/storage/emulated/0/LF2_ENGINE/`.
3. Put each game in its own folder inside it, for example `LF2_ENGINE/LF2_v2.0a/` (with `data`, `sprite`, ...), or as a `.zip`.
4. Start LF2 EM. With several games, pick one in **Options → Game**.
5. If something goes wrong, send `LF2_ENGINE/openlf2.log` (the previous run is in `openlf2.previous.log`).

No game files are included. Provide your own copy. If you see "LF2_ENGINE NOT INSTALLED", the folder
is empty or the permission is missing. If you see "not compatible", the selected game force closed
before its first menu; choose the game again to retry it, or pick another one.

## Supported game types

LF2 EM looks at each game folder in `LF2_ENGINE` and picks the rule set that fits it. You do not have to
choose; the detected type is written to the log (`[game] rule set: ...`).

| Game type | How it is recognised | Notes |
|---|---|---|
| **LF2 original** (extracted folder) | `lf2.exe` in the folder is exactly LF2 v2.0a (same size and SHA-256) | The classic rules |
| **LF2 with mods** (made from the original) | Original layout (`data`, `sprite`, ...) but a different `lf2.exe`, or none, and no Darkfiren files | The original rules with the mod's own data |
| **LF2 Darkfiren** | `data/system.dat` **and** `data/resource.dat` are present | Darkfiren rules: frames up to 998, `system.dat` blocks, mode files |
| **Mods made from LF2 Darkfiren** | Same as Darkfiren: they keep `data/system.dat` and `data/resource.dat` | Run with the Darkfiren rules; the name of the executable does not matter |
| **LF2 Neora** (experimental) | `neora.dll` next to the executable | Not part of the tested set yet |

If a game is detected as the wrong type (for example a Darkfiren-based mod that dropped `resource.dat`),
put a text file named `game_kind.txt` in its folder containing one word: `original`, `modded`,
`darkfiren` or `neora`. That word wins over the automatic detection.

A game folder must have non-empty `data/` and `sprite/` folders, and every file listed in its `data.txt`
must exist. Games are detected from the extracted folder (or `.zip`); an installer is not needed.

## Known limitations

- **Recording and network games have not been tested or fixed yet.** They may come in a later update.
- Tested for: the original LF2 v2.0a, mods made from it, and LF2 Darkfiren. Other kinds of games may not work.
- Only an arm64-v8a build is made.

## Beyond the original

- Keyboard, controller, and touch navigation on every menu — the original's launch
  screens are mouse-only
- An on-screen gamepad for touch devices
- An options page: upscaling filter (including an xBRZ-style shader), fullscreen toggle,
  FPS counter, controller/phone rumble, and an "unlock hidden characters" switch
- Optional CPU character shading and projected sprite shadows, with a bounded sprite cache
- A language option (English, Chinese, German) that draws the interface text with TrueType
  fonts, optionally antialiased; "default" keeps the original's bitmap font. Builds without
  SDL3_ttf offer only "default". See [Translations](#translations)

### Build from source (desktop, from upstream)

Requirements: CMake 3.25+, Ninja, a C++23 compiler, and development packages for SDL3,
LuaJIT, zlib, bzip2, OpenSSL, FFmpeg, and libcurl. SDL3_ttf is optional (translated languages).

```sh
cmake --preset debug
cmake --build --preset debug
build/debug/openlf2 --installer path/to/LF2_v2.0a.exe
```

Useful flags: `--config-dir DIR` (settings/data location), `--mod PATH` (load a mod),
`--headless` (no window), `--scripts DIR` (run from source scripts instead of the copy
beside the executable).

## Network play

Network matches connect OpenLF2-engine players to each other; compatibility with
original LF2 is not supported. **Not yet tested in LF2 Engine Mobile** (planned for a later update). Choose **Network Game** in the launch screen to host or join.
The default port is TCP 12345.

## Credits

- **StormPixels**, creator and maintainer of LF2 Engine Mobile
- [OpenLF2](https://github.com/OpenLF2/OpenLF2) and its contributors (Laserlicht, Zer0w), the base of this project (MIT)
- Marti Wong and Starsky Wong, the authors of Little Fighter 2
- Darkfiren, the author of LF2 Darkfiren, and the authors of the other mods this engine can run

## Special Thanks

- **Marti Wong and Starsky Wong**, the authors of Little Fighter 2. Their game is the reason this project exists, and it has kept a community of players and modders going for over two decades.
- **Laserlicht, Zer0w and the other OpenLF2 contributors**, for building the open-source engine that LF2 Engine Mobile is based on, and for releasing it under the MIT license so it could be taken to Android.
- **Darkfiren**, the author of LF2 Darkfiren, for the extended game system that pushed this engine well past the original, and for the many ideas that shaped how LF2 Engine Mobile detects and runs different kinds of games.

## Architecture

C++ owns engine mechanisms — state storage, rendering, audio, resource loading,
networking — behind small project-owned interfaces; platform libraries (SDL3, LuaJIT,
FFmpeg, libcurl) stay behind adapters. Lua owns gameplay and UI policy: combat rules, AI,
modes, menus, and HUD. The base game and mods share the same versioned script API.

## Modding

Mods are packages under `mods/`, declared with a `package.manifest` (id, version, required
API version, dependencies) that can add a module, extend a base module with a decorator,
replace it outright, or mount extra asset files. See
[`mods/example-character`](mods/example-character/README.md) for a working example, and
the [contribution guide](CONTRIBUTING.md) for how to propose engine changes.

## Translations

A language is a module `scripts/base/i18n/<id>.lua` returning a table of text to translation; `english`,
`chinese` and `german` are separate modules, and "default" (the original's bitmap font and bitmaps) has none.
Two kinds of text are translated:

- The scripts' own text: scripts pass English text to `i18n.tr` (`scripts/base/i18n/i18n.lua`).
- The text baked into the original's bitmaps: `scripts/base/i18n/baked.lua` lists where each string sits in
  each sheet (boxes, colors, alignment, no pixels). While a language is active, the sprite path paints the
  region over with its background color and draws the translation instead. The keys are the original's own
  strings, usually English with the Chinese in parentheses (`game start （開始遊戲）`): `english` keeps the
  English part, `chinese` the Chinese part, and "" erases a line.

A string without an entry stays as it is. To add a language, copy `german.lua`, list the module in
`scripts/base/package.manifest`, add its id to `i18n.languages`, and add the new language's name to every
existing language table. Text in a translated language is drawn by the host with `TextCommand` (SDL3_ttf;
fonts in `scripts/base/fonts/`, licenses beside them and in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)),
and each distinct text is rendered once and cached.

SDL3_ttf is optional at build time (`OPENLF2_TEXT_RENDERING`, on by default when it is found);
`-DOPENLF2_FETCH_SDL3_TTF=ON` builds it from its release archive (needs FreeType). The Web, Switch, PortMaster and
Vita builds include it.

## License

The code, scripts, and documentation of OpenLF2 and of LF2 Engine Mobile's changes are MIT-licensed ([LICENSE](LICENSE)). This
license does not cover the original game, its executable, or its assets.

## The original game

Little Fighter 2 was created by Marti Wong and Starsky Wong. Visit the
[original Little Fighter 2 website](https://www.lf2.net/en/intro.html). Support them with the
[Little Fighter 2 Remastered by Marti Wong](https://www.lf2.net/) or on its
[Steam page](https://store.steampowered.com/app/3249650/).

## Trademarks

Little Fighter 2, Nintendo Switch, PlayStation Vita, Windows, Android, macOS, and iOS
are names or marks of their respective rights holders. They are used here only to identify
the game or platforms. LF2 Engine Mobile is an independent fan-made project and is not affiliated with or
endorsed by those rights holders, nor by the authors of any mod it can run.
