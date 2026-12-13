# TR2013 HUD Fix+

![TR2013 HUD Fix+](branding/graphics/tr2013-hudfix_github_1280x640.png)

Unofficial, multiplayer-safe community fix for HUD bugs in **Tomb Raider (2013) / GOTY** on PC (current build, Steam and Epic). It is not affiliated with Crystal Dynamics or Square Enix.

Before this fix, the only workaround was to downgrade to Steam build 743, and that is not possible on Epic.

Current version: **1.4.7** ([download](https://github.com/mythenstudios/TR2013-HUD-Fix-Plus/releases/latest); mirror on [Nexus Mods](https://www.nexusmods.com/tombraider2013/mods/251)). It fixes the root cause, see [How it works](#how-it-works).

> **Thanks to PlayDay.** The root cause of the HUD bug (since patch 829, HUD movies run their layout only on their first two frames) and the one-byte fix location were found by PlayDay in [PatchFix](https://github.com/playday3008/PatchFix) (MIT), an open-source plugin for Tomb Raider (2013) with further fixes (camera shake, field of view, ultrawide cutscenes, frame cap and more). HUD Fix+ 1.4.7 builds on that finding, and both mods run side by side (see [Using PatchFix together with HUD Fix+](#using-patchfix-together-with-hud-fix)). PlayDay approved this use, the credit and the pointer to PatchFix. Thank you, PlayDay.

## Supported game version

**Tomb Raider (2013) / GOTY, current PC version: Patch 838, Steam build 9573671 (27 Sep 2022).** Tested on Steam.

| Version | Status |
|---|---|
| Steam, public branch (Patch 838, build 9573671) | Tested |
| Epic Games Store | Same version and bugs, should work (not tested) |
| GOG | Not tested. If GOG has the same game version, it should work. Feedback welcome. If the bottom-right notifications end up in the wrong place, press F9 to turn the fix off. |
| Microsoft Store / Xbox app / Game Pass (*Definitive Edition*) | Not tested and probably not supported: the Definitive Edition is a separate port with different shaders, so the fix most likely does nothing there. Feedback welcome. |
| Patch 829 (Oct 2021) / 838 (Nov 2021) before the Sep 2022 auth fix | Same HUD behaviour, should work |
| Steam beta branch `build743.0` | Not affected, fix not needed |

Quick check: if `EOSSDK-Win32-Shipping.dll` is in your game folder, you have an affected version. The launcher shows `v1.01.0.0` for all builds, so it cannot tell them apart.

Version history (from the official Steam patch notes): Patch 829.0 (18 Oct 2021) added Epic Online Services; Patch 838 (18 Nov 2021) re-released it and moved the old version to the beta branch `build743.0`; the 27 Sep 2022 update (build 9573671) only fixed the online authentication (`EOSSDK-Win32-Shipping.dll`, `TombRaider.exe` −528 bytes), so the HUD behaviour is unchanged since 838.

## Fixed bugs

Fixes are applied during gameplay only; menus are never modified.

All four have one cause: since patch 829 each HUD element runs its screen layout only on its first two frames, so elements created before the layout settles keep a wrong position. Since 1.4.7 the fix removes that cause, so every HUD element is placed by the game itself again, as in build 743, at any resolution and aspect ratio. Older versions corrected the listed elements one by one.

1. **Off-screen notifications.** Notifications at the bottom right (weapon upgrade, skill point, "find a base camp", tomb and map popups, ...) are pushed partly off-screen.
2. **Popups and prompts at the origin.** Notifications and interaction prompts ("PRESS [E] ...") are sometimes drawn at the HUD origin in the top-left corner. They are moved back to their original place.
3. **Black stain.** When you pick up ammo or salvage, the background of the pickup notification is sometimes drawn at the wrong position and shows up as a dark stain at the top of the screen.
4. **Salvage counter.** The salvage counter is shown in the top-left corner without its "SALVAGE" label. It is moved back to its original top-right position (pre-2021 layout; can be disabled in the menu).

## Extras

![TR2013 HUD Fix+ settings overlay](branding/graphics/tr2013-hudfix_menu.gif)

- **In-game menu** (Dear ImGui, **INSERT**): adjust all settings live and save them to `tr_hud_fix.ini`. Tabs: HUD, FPS, DISPLAY, PATCHFIX, KEYS, INFO.
- **Quick toggle:** **F9** switches the fix on or off for comparison. With the root cause fix the change shows on HUD elements that appear after the switch; elements already on screen keep their position.
- **FPS limiter and FPS overlay**, with frame time statistics and a graph (also in the overlay: `ShowFrameGraph=1`).
- **PatchFix settings:** if [PatchFix](https://github.com/playday3008/PatchFix) by PlayDay is installed, the PATCHFIX tab shows its camera shake, field of view, ultrawide cutscene and frame cap options and writes them to its ini. Options whose key is missing in `TR.2013.PatchFix.ini` (newer or older PatchFix versions) are greyed out instead of being written.
- **Borderless window and flip model** (experimental, need a game restart).
- **Low-memory warning:** the game is a 32-bit program (about 4 GB of address space). When it runs low, a notice asks you to save and restart; the FPS tab shows an address space bar. `[Memory]` in `tr_hud_fix.ini`.
- **Hotkey rebinding** in the menu or in `tr_hud_fix.ini`, as key names (`F9`, `INSERT`, `PAGE UP`, `NUM 5`, ...) or virtual-key codes (`MenuHotkey=0` disables the menu completely).
- **Advanced sliders** for the bottom-right notification offset/scale of the fallback correction are hidden by default (the values are calibrated); `ShowAdvanced=1` in `[Menu]` shows them.

## Install

Download from [GitHub Releases](https://github.com/mythenstudios/TR2013-HUD-Fix-Plus/releases/latest) (mirror: [Nexus Mods](https://www.nexusmods.com/tombraider2013/mods/251)). There are two packages. **Use only one of them**, not `d3d11.dll` and `TR_HUD_Fix.asi` at the same time. The files are at the zip root, so mod managers such as Vortex can install them; by hand, extract the zip into the game folder (the folder containing `TombRaider.exe`):

- Steam: right-click the game > Manage > Browse local files.
- Epic: Library > ... > Manage > Installation folder.

Which one?

- **Only the HUD fix:** Option A.
- **HUD fix plus further quality-of-life fixes** (camera shake, field of view, ultrawide cutscenes, frame cap): Option B together with [PatchFix](#using-patchfix-together-with-hud-fix) by PlayDay - recommended for this setup.

### Option A: Standard (HUD fix only)

`TR2013_HUD_Fix_Plus_v1.4.7_Standard.zip`: `d3d11.dll`, `tr_hud_fix.ini`, `README.txt`, licenses. No loader needed.

1. Extract the zip into the folder with `TombRaider.exe`.
2. Start the game. The fix is active right away, all corrections are on by default.
3. **INSERT** opens the optional settings menu; **F9** turns the fix off and on for comparison.

### Option B: ASI (recommended with PatchFix)

`TR2013_HUD_Fix_Plus_v1.4.7_ASI.zip`: `TR_HUD_Fix.asi`, `wininet.dll`, `tr_hud_fix.ini`, `README.txt`, licenses. For users who want further quality-of-life fixes with [PatchFix](#using-patchfix-together-with-hud-fix) or other `.asi` plugins, or whose `d3d11.dll` slot is already taken (for example DXVK or ReShade installed as `d3d11.dll`).

1. Extract the zip into the folder with `TombRaider.exe`.
2. Optional: add PatchFix, see [Using PatchFix together with HUD Fix+](#using-patchfix-together-with-hud-fix).
3. Start the game. **INSERT** opens the optional settings menu; with PatchFix installed, its PATCHFIX tab controls PatchFix's settings.

**Already using Ultimate ASI Loader** (for example for PatchFix)? Copy only `TR_HUD_Fix.asi` and `tr_hud_fix.ini` from the zip and keep your existing loader. Do not replace a `wininet.dll` that belongs to another mod.

`wininet.dll` is [Ultimate ASI Loader](https://github.com/ThirteenAG/Ultimate-ASI-Loader) by ThirteenAG (MIT), the unmodified official v10.1.2 x86 build. It must be named `wininet.dll` for this game, because Windows applies built-in compatibility fixes to `TombRaider.exe` that load `version.dll`, `winmm.dll` and `dinput8.dll` from System32 first, so a loader with those names never starts.

The INFO tab of the menu shows how the fix was loaded.

### Other DirectX tools

**Option A with DXVK or another `d3d11.dll`:** rename the existing file to `d3d11_orig.dll` (or `dxvk_d3d11.dll` for DXVK) before copying, or set `ProxyDll=<file name>` in `tr_hud_fix.ini`. The fix then loads it automatically (chain loading).

**ReShade:** install ReShade as `dxgi.dll` (the default for Direct3D 10/11/12) and keep that name. Do not rename it to `d3d11_orig.dll` or load it via `ProxyDll`, the game will not start. See [Known issues](#known-issues).

### Linux / Steam Deck (Proton)

Not tested yet, feedback welcome. Use Option A (the fix runs inside the Windows version of the game):

1. Copy `d3d11.dll` and `tr_hud_fix.ini` into the game folder as above.
2. In Steam: game > Properties > General > Launch options:
   `WINEDLLOVERRIDES="d3d11=n,b" %command%`
   (otherwise Proton ignores the `d3d11.dll` in the game folder).

The native Linux version of the game (OpenGL) is not supported. To use the fix, force Proton under Properties > Compatibility.

See [README.txt](README.txt) for details (English and German).

## Uninstall

- Option A: delete `d3d11.dll` and `tr_hud_fix.ini` from the game folder.
- Option B: delete `TR_HUD_Fix.asi` and `tr_hud_fix.ini`, and `wininet.dll` if no other mod uses it.

## Using PatchFix together with HUD Fix+

[PatchFix](https://github.com/playday3008/PatchFix) by PlayDay is a separate open-source plugin that adds camera shake removal, field of view, ultrawide (Hor+) cutscenes and a frame cap.

1. Install HUD Fix+ as Option B (recommended; it already contains the loader as `wininet.dll`).
2. Put `TR.2013.PatchFix.asi` and `TR.2013.PatchFix.ini` from the tested release next to `TombRaider.exe`.
3. Start the game. HUD Fix+ then never writes the HUD layout byte itself; PatchFix's own `[UI] RelayoutEveryFrame` setting decides (if it is off, HUD Fix+ uses its fallback correction). The PATCHFIX tab in the HUD Fix+ menu controls PatchFix's settings.

Tested release: [tr-2013/v0.3.0](https://github.com/playday3008/PatchFix/releases/tag/tr-2013%2Fv0.3.0). SHA-256 of the tested `TR.2013.PatchFix.asi`: `a57683082517c08f9724a341d7b0349b01be4d3268910b0c35f9510c9ccd5fe2`

Notes from our own review of the PatchFix source code (no network access, no Steam/EOS access and no save-file writes were found). It is a separate project, please read its README:

- Its `AchievementSync` option is on by default. It unlocks in Steam/Epic the multiplayer achievements your local profile already has; unlocks cannot be undone. Set `AchievementSync=false` under `[Hooks]` in `TR.2013.PatchFix.ini` if you do not want that, especially with a copied save or profile.
- Its camera, field of view and frame cap changes are not limited to single player. Keep them at stock values for multiplayer.
- On a crash it writes `.dmp` files with process memory next to the `.asi`. Do not post them publicly; send them only to its developer if asked.
- With tr-2013/v0.3.0, quitting with Alt+F4 during gameplay can leave `TombRaider.exe` running in the background (reported to PlayDay). Quit via the in-game menu instead; if Steam still shows the game as running, end `TombRaider.exe` in Task Manager.

## Compatibility

| Status | Setups |
|---|---|
| Tested | Steam version; 16:9 (2560x1440, 1920x1080, 1280x720), 16:10 (1680x1050), 5:4 (1280x1024), 4:3 (1024x768, 800x600); exclusive fullscreen; Steam overlay. Test system: Windows 11 26H2, AMD Radeon RX 9070 XT (driver 26.11.1). 1.4.7 also side by side with PatchFix tr-2013/v0.3.0 and Ultimate ASI Loader v10.1.2 as `wininet.dll` (Steam, Windows 11). |
| Should work (untested) | Epic and GOG version; NVIDIA / Intel GPUs; Windows 10; ultrawide 21:9 / 32:9; DXVK via chain loading (`d3d11_orig.dll` or `ProxyDll=`); common overlays |
| Known issues | ReShade (as `dxgi.dll`); some systems where the HUD corrections of 1.4.6 do not apply, see [Known issues](#known-issues) |
| Untested, feedback welcome | Linux / Steam Deck via Proton (launch option `WINEDLLOVERRIDES="d3d11=n,b" %command%`, see [Install](#install)) |
| Not supported | Native Linux version (OpenGL); Microsoft Store / Game Pass *Definitive Edition* (separate port) |
| Not recommended | Special K (it hooks Direct3D 11 itself and may conflict) |
| ASI loaders | Ultimate ASI Loader as `wininet.dll` (included in the ASI package). Under the names `version.dll`, `winmm.dll` or `dinput8.dll` it does not start with this game. |
| PatchFix (PlayDay) | Tested side by side (see [Using PatchFix together with HUD Fix+](#using-patchfix-together-with-hud-fix)) |

If a future game update changes the HUD shaders, the fix simply does nothing (no crash). The layout byte is likewise only written when the exact code pattern is found; otherwise nothing is written and the fallback correction is used.

## Known issues

**Not tested with 1.4.7:** Epic Games Store (detection of the layout spot is expected to work, not confirmed), ultrawide, Steam Deck / Proton, ReShade. Feedback welcome.

**Lower FPS on CPU-limited systems (1.4.6 and the betas)**
- These versions kept all Direct3D 11 hooks active, which cost FPS on CPU-limited systems (one report: 170 to 135 FPS with 1.4.6).
- Fixed in 1.4.7 by lean mode, see [How it works](#how-it-works).

**HUD corrections do not apply on some systems (1.4.6)**
- On some systems the game places the HUD at a slightly different internal value (for example on ultrawide displays), so 1.4.6 does not recognize it. The menu (INSERT), the FPS limiter and the other features still work.
- 1.4.7 no longer depends on that value: the game lays out the HUD itself again. Not yet confirmed on an affected system.
- If this affects you, please post your `tr_hud_fix.log` (see [Diagnostics](#diagnostics)).

**ReShade**
- With 1.4.6 and ReShade installed as `dxgi.dll`, the game runs, but the HUD corrections may not apply. 1.4.7 contains a fix for this, and with the root cause fix it should no longer matter. Not yet confirmed with ReShade.
- Renaming ReShade to `d3d11_orig.dll` or loading it via `ProxyDll` does not work, the game does not start. Chain loading is meant for DXVK; keep ReShade as `dxgi.dll`.

**Startup crash on some Windows 10 systems (1.4.6)**
- Fixed since v1.4.7-beta1 (included in 1.4.7).
- With 1.4.6, ticking "Disable fullscreen optimizations" for `TombRaider.exe` (Properties > Compatibility) can help.

## How it works

`d3d11.dll` is a DirectX 11 proxy. It forwards to the system `d3d11.dll` (or a chained one). Loaded as `TR_HUD_Fix.asi`, it hooks `D3D11CreateDevice` in memory instead.

Since 1.4.7 the fix removes the root cause. Since patch 829 each HUD element runs its screen layout only on its first two frames, so elements created before the layout settles keep a wrong position. The fix changes one byte of `TombRaider.exe` code in memory (at the layout gate added in patch 829) so the layout runs every frame again, as in build 743. `RelayoutEveryFrame=0` in `[Fix]` turns it off. If PatchFix is loaded, HUD Fix+ never writes this byte; PatchFix's own setting decides. The cause and the patch location were found by PlayDay ([PatchFix](https://github.com/playday3008/PatchFix)).

**Lean mode** (`LeanHooks=1` in `[Fix]`, default): while the per-frame layout is active (from HUD Fix+ or from PatchFix), HUD Fix+ removes all its `ID3D11DeviceContext` hooks, so the game calls Direct3D 11 directly. Measured at 2560x1440 with an external Present-based FPS meter at the same spot: about 170 FPS without the mod, 174 FPS with 1.4.7, so no measurable cost. The hooks are re-installed automatically only for the fallback correction or the F10 analysis capture. `LeanHooks=0` keeps all hooks active as in earlier versions (for diagnostics only).

**Fallback correction:** up to 1.4.6 this was the only fix. The fix recognises the affected HUD draws by their shader bytecode hashes and, for those draws only, binds a corrected copy of the HUD transform constant buffer from its own buffer. Since 1.4.7 it is only used when the layout spot is not found or the per-frame layout is off.

No game files are changed on disk. `steam_api.dll` and `EOSSDK-Win32-Shipping.dll` are not touched, on disk or in memory.

## Changes

### 1.4.7

Summarises the pre-releases 1.4.7-beta1 to beta4 and the changes since.

- Root cause fix: the game lays out the HUD every frame again, as in build 743 (one byte of `TombRaider.exe` in memory, found by PlayDay in PatchFix). The per-element matrix correction is now a fallback. Switch: `RelayoutEveryFrame`.
- Lean mode (`LeanHooks=1`): no Direct3D 11 context hooks while the per-frame layout is active, no measurable FPS cost. Fixes the FPS loss of 1.4.6 on CPU-limited systems.
- PatchFix: when it is loaded, HUD Fix+ leaves the layout byte to PatchFix's `[UI] RelayoutEveryFrame` setting. New PATCHFIX tab for its settings; options whose key is missing in `TR.2013.PatchFix.ini` are greyed out.
- Two packages: Standard (`d3d11.dll`) and ASI (`TR_HUD_Fix.asi` + Ultimate ASI Loader v10.1.2 as `wininet.dll`). Files at the zip root for mod managers.
- Menu reworked: tabs HUD, FPS, DISPLAY, PATCHFIX, KEYS, INFO; frame time graph in the FPS overlay (`ShowFrameGraph=1`).
- Startup crash on some Windows 10 systems fixed (beta1); more startup and crash diagnostics.
- HUD corrections with ReShade as `dxgi.dll` (beta2); final on-screen positions of HUD elements in the `[INV]` log lines (beta3).

Older versions: see [Releases](https://github.com/mythenstudios/TR2013-HUD-Fix-Plus/releases).

## Build

Requirements:
- Visual Studio 2019 or 2022 (Build Tools are enough) with the MSVC x86/x64 toolset.
- No other dependencies. Dear ImGui 1.93.0 is vendored in `third_party/imgui`.

```bat
build.bat            :: builds build\d3d11.dll, 32-bit, /MT
build.bat release    :: builds and creates release\TR2013_HUD_Fix_Plus\ + zip (logging off)
build.bat deploy     :: builds and copies d3d11.dll + tr_hud_fix.ini to the game folder
```

`deploy` needs the game folder in `TR_GAME_DIR` (environment variable) or in a local, git-ignored `build.local.cmd` file:

```bat
set "TR_GAME_DIR=C:\path\to\Tomb Raider"
```

The `deploy` step never overwrites a foreign `d3d11.dll` (for example DXVK or ReShade).

## Diagnostics

Logging is off by default (`EnableLogging=0`: no log file and no diagnostic work).

- **`EnableLogging=2` (recommended for bug reports):** watchdog mode. It writes a small `tr_hud_fix.log` to the game folder that records off-screen HUD elements, crashes, memory usage (`[MEM]`) and the HUD elements seen (`[INV]`). The log of the previous start is kept as `tr_hud_fix.prev.log`. After a crash, please send that file.
- **`EnableLogging=1`:** full analysis log. In modes 1 and 2, **F10** records 3 complete frames: every draw call, its shaders, constant-buffer contents and the decoded vertex bounds. This is how the bugs were located.
- In lean mode (default) the per-draw diagnostics in the log are paused; F10 re-installs the hooks for the capture. `LeanHooks=0` keeps them running.

The log size is limited by `MaxLogMB` (default 50 MB).

**Crash report (always on):** if the game crashes, the fix writes `tr_hud_fix_crash.txt` to the game folder (with logging on, the report goes into `tr_hud_fix.log`). It records where the crash happened, the caller, the address space state and the last display events. Please attach it to crash reports.

**Game crashes without the fix too.** Tomb Raider (2013) has crashed now and then since release. The most common remedy is to turn off Tessellation; if needed, also TressFX or reduce SSAA.

## Credits and license

- PlayDay, [PatchFix](https://github.com/playday3008/PatchFix): root cause and fix location of the HUD bug (patch location and signature). MIT License, Copyright (c) 2026 PlayDay.
- ThirteenAG, [Ultimate ASI Loader](https://github.com/ThirteenAG/Ultimate-ASI-Loader): included in the ASI package. MIT, see `third_party/ual/LICENSE.txt`.
- Omar Cornut, Dear ImGui: settings menu. MIT, see `third_party/imgui/LICENSE.txt`.
- TR2013 HUD Fix+: MIT, see [LICENSE](LICENSE).

---

The fix is and stays free. If it helped you, a coffee helps me keep building. Thank you.

<a href="https://ko-fi.com/mythenstudios">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="branding/graphics/kofi-dark.svg">
    <img alt="Support on Ko-fi" src="branding/graphics/kofi-light.svg" height="40">
  </picture>
</a>
