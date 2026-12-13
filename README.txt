===============================================================================
 TR2013 HUD Fix+ 1.4.7 - Tomb Raider (2013) / GOTY - HUD position fix
 Unofficial community fix. Not affiliated with Crystal Dynamics or Square Enix.
 Thanks to PlayDay: the root cause of the HUD bug (since patch 829 HUD movies
 run their layout only on their first two frames) and the one-byte fix location
 were found by PlayDay in PatchFix (https://github.com/playday3008/PatchFix,
 MIT). HUD Fix+ 1.4.7 builds on that finding. PlayDay approved this use, the
 credit and the pointer to PatchFix. Thank you, PlayDay.
 Dank an PlayDay: Ursache des HUD-Fehlers (seit Patch 829 ordnen HUD-Movies
 ihr Layout nur in ihren ersten zwei Frames an) und die Ein-Byte-Fix-Stelle
 hat PlayDay in PatchFix gefunden (MIT). HUD Fix+ 1.4.7 baut darauf auf.
 PlayDay hat dieser Nutzung, der Nennung und dem Hinweis auf PatchFix
 zugestimmt. Danke, PlayDay.

 Download: https://github.com/mythenstudios/TR2013-HUD-Fix-Plus/releases
 Mirror:   https://www.nexusmods.com/tombraider2013/mods/251
===============================================================================

ENGLISH
-------
Supported game version:
  Tomb Raider (2013) / GOTY, current PC version: Patch 838,
  Steam build 9573671 (27 Sep 2022). Tested on Steam.
  - Epic Games Store: same version and same bugs; should work (not tested).
  - GOG: not tested. If GOG has the same game version, it should work -
    feedback welcome. If the bottom-right notifications end up in the wrong
    place, press F9 to turn the fix off.
  - Microsoft Store / Xbox app / Game Pass ("Definitive Edition"): not tested
    and probably not supported - it is a separate port with different
    shaders, so the fix most likely does nothing there. Feedback welcome.
  - Patch 829 / 838 before Sep 2022: same HUD behaviour; should work.
  - Steam beta branch "build743.0": does not have these bugs and does not
    need this fix.
  - Quick check: if EOSSDK-Win32-Shipping.dll is in your game folder, you
    have an affected version. (The launcher shows v1.01.0.0 for all builds.)

What it fixes (current game build, Steam and Epic):
  1. Notifications at the bottom right (weapon upgrade available, skill point,
     "find a base camp", ...) are pushed partly off-screen.
  2. A dark "stain" sometimes appears at the top of the screen when you pick
     up ammo or salvage (its background is drawn at the wrong position).
  3. The salvage counter is shown in the top-left corner without its "SALVAGE"
     label; it is moved back to the top right (can be disabled in the menu).
  4. Notifications and "Press [E]" prompts sometimes appear in the top-left
     corner instead of their normal place; they are moved back.
  Previously the only workaround was downgrading to Steam build 743, which is
  not possible on Epic.

How it works:
  Fixes are applied during gameplay only; menus are never modified.
  Since 1.4.7 the fix removes the root cause: one byte of TombRaider.exe
  code is changed in memory so the game lays out the HUD every frame again,
  as in build 743 (found by PlayDay, PatchFix). RelayoutEveryFrame=0 in
  tr_hud_fix.ini turns it off. If PatchFix is loaded, HUD Fix+ never writes
  this byte; PatchFix's own [UI] RelayoutEveryFrame setting decides.
  No file is changed on disk; steam_api.dll and EOSSDK-Win32-Shipping.dll are
  not touched. Only if the per-frame layout is off or not found (unknown game
  build), the older fallback correction is used: it changes how a few HUD
  elements are drawn (DirectX 11 graphics data).
  Lean mode (LeanHooks=1, default): while the per-frame layout is active,
  HUD Fix+ removes all its Direct3D 11 context hooks, so the game calls
  Direct3D 11 directly and there is no measurable FPS cost (measured at
  2560x1440: about 170 FPS without the mod, 174 FPS with 1.4.7). 1.4.6 and the
  betas kept all hooks active, which cost FPS on CPU-limited systems.

Install - two packages, use only ONE of them (not d3d11.dll and
TR_HUD_Fix.asi together):
  The files are at the zip root, so mod managers such as Vortex can install
  them. By hand, extract the zip into the game folder (the folder containing
  TombRaider.exe):
     Steam: right-click the game > Manage > Browse local files.
     Epic:  Library > ... > Manage > Installation folder (open folder).

  Option A: Standard (recommended) - TR2013_HUD_Fix_Plus_v1.4.7_Standard.zip
    Files: d3d11.dll, tr_hud_fix.ini. For most users, no loader needed.
    1. Extract the zip into the folder with TombRaider.exe.
    2. Start the game. The fix is active right away, all corrections are on
       by default.
    3. INSERT opens the optional settings menu.

  Option B: ASI - TR2013_HUD_Fix_Plus_v1.4.7_ASI.zip
    Files: TR_HUD_Fix.asi, wininet.dll, tr_hud_fix.ini. For users who also
    use other .asi plugins such as PatchFix, or whose d3d11.dll is already
    taken (for example DXVK or ReShade installed as d3d11.dll).
    1. Extract the zip into the folder with TombRaider.exe.
    2. Start the game.
    3. INSERT opens the optional settings menu.
    wininet.dll is Ultimate ASI Loader by ThirteenAG
    (https://github.com/ThirteenAG/Ultimate-ASI-Loader, MIT), the unmodified
    official v10.1.2 x86 build. It must be named wininet.dll for this game,
    because Windows applies built-in compatibility fixes to TombRaider.exe
    that load version.dll, winmm.dll and dinput8.dll from System32 first, so
    a loader with those names never starts. If another mod already ships a
    wininet.dll or an ASI loader, keep only one loader.

Linux / Steam Deck (Proton) - not tested yet, feedback welcome:
  1. Copy d3d11.dll and tr_hud_fix.ini (Option A) into the game folder as
     above.
  2. Steam: game > Properties > General > Launch options:
       WINEDLLOVERRIDES="d3d11=n,b" %command%
     (otherwise Proton ignores the d3d11.dll in the game folder).
  The native Linux version of the game (OpenGL) is not supported. To use
  the fix, force Proton under Properties > Compatibility.

Uninstall:
  Option A: delete d3d11.dll and tr_hud_fix.ini from the game folder.
  Option B: delete TR_HUD_Fix.asi and tr_hud_fix.ini, and wininet.dll if no
            other mod uses it.

In-game controls:
  INSERT  open/close the settings menu (mouse cursor shown while open)
  F9      quick toggle of the fix on/off (for comparison)
  ESC     close the menu
  The menu has tabs:
    HUD          HUD fix on/off and status of the per-frame HUD layout.
                 Only if that is not available (unknown game build): the
                 fallback options Backdrop, prompt, popup, salvage counter
    FPS          FPS limit, FPS overlay (optionally with frame time graph),
                 live frame times, address space bar, low-memory warning
    DISPLAY      Borderless, Flip model, Allow tearing (need a game restart)
    PATCHFIX     settings of PatchFix by PlayDay, if it is installed
                 (camera shake, field of view, ultrawide cutscenes, frame cap).
                 Options missing in TR.2013.PatchFix.ini are greyed out.
    KEYS         change keys (Change / Clear)
    INFO         version, how the fix was loaded, resolution, memory
  "Reset to defaults" and "Save to ini" are always visible at the bottom.

Performance / FPS:
  - Two tear-free setups for a steady 60 FPS:
    a) Exclusive fullscreen + in-game VSync (double buffer) + FPS limit 60
       (best at 120 Hz: 60 divides the refresh rate evenly).
    b) Borderless window (launcher: Fullscreen on, Exclusive off) + VSync off
       + FPS limit 60. Windows synchronises the image, so no tearing.
  - Exclusive fullscreen with VSync off always tears - the FPS limiter does
    not replace VSync.
  - In borderless mode the Windows desktop refresh rate is used (the in-game
    refresh rate setting has no effect).
  - The menu option "Borderless (experimental)": the game still minimizes on
    Alt-Tab. Prefer the launcher setting from b).

Notes:
  - Only for the fallback correction: the popup offset is
    resolution-relative (tested resolutions: see "Compatibility"). On
    ultrawide (21:9/32:9, untested) or unusual setups, set ShowAdvanced=1 in
    tr_hud_fix.ini, adjust "Offset X" in the menu if needed and press
    "Save to ini" (or edit ShiftNdcX in the ini).
  - Windows display scaling (DPI) does not cause this bug; no DPI settings are
    required.
  - Hotkeys can be changed in the menu (KEYS) or in tr_hud_fix.ini
    (MenuHotkey, ToggleHotkey) as key names (F9, INSERT, PAGE UP, NUM 5 ...)
    or virtual-key codes. MenuHotkey=0 disables the menu completely.

Using it together with DXVK, ReShade or another d3d11.dll:
  - Option A: rename the existing d3d11.dll to d3d11_orig.dll (or
    dxvk_d3d11.dll for DXVK) and then copy this d3d11.dll into the folder. It
    is loaded automatically ("chain loading"). You can also set
    ProxyDll=<file name> in tr_hud_fix.ini.
  - ReShade: install it as dxgi.dll (the default for Direct3D 11) and keep
    that name. Renamed to d3d11_orig.dll or loaded via ProxyDll, the game does
    not start.
  - Alternatively use Option B (ASI), which leaves d3d11.dll free.

Using PatchFix together with HUD Fix+:
  PatchFix by PlayDay is a separate open-source plugin (.asi) that adds
  camera shake removal, field of view, ultrawide (Hor+) cutscenes and a
  frame cap.
  1. Install HUD Fix+ as Option B (or Option A plus the loader as
     wininet.dll).
  2. Put TR.2013.PatchFix.asi and TR.2013.PatchFix.ini from the tested
     release next to TombRaider.exe.
  3. Start the game. HUD Fix+ then never writes the HUD layout byte;
     PatchFix's own [UI] RelayoutEveryFrame setting decides (if it is off,
     HUD Fix+ uses its fallback correction). The PATCHFIX tab of the HUD Fix+
     menu controls PatchFix's settings.
  Tested release: tr-2013/v0.3.0
    https://github.com/playday3008/PatchFix/releases/tag/tr-2013%2Fv0.3.0
    SHA-256 of TR.2013.PatchFix.asi:
    a57683082517c08f9724a341d7b0349b01be4d3268910b0c35f9510c9ccd5fe2
  Notes from our own review of its source code (no network access, no
  Steam/EOS access and no save-file writes were found). It is a separate
  project, please read its README:
  - AchievementSync is on by default: it unlocks in Steam/Epic the
    multiplayer achievements your local profile already has. Unlocks cannot
    be undone. Set AchievementSync=false under [Hooks] in
    TR.2013.PatchFix.ini if you do not want that (especially with a copied
    save/profile).
  - Its camera, field of view and frame cap changes are not limited to single
    player - keep them at stock values for multiplayer.
  - On a crash it writes .dmp files with process memory next to the .asi. Do
    not post them publicly; send them only to its developer if asked.
  - With tr-2013/v0.3.0, quitting with Alt+F4 during gameplay can leave
    TombRaider.exe running in the background (reported to PlayDay). Quit via
    the in-game menu instead; if Steam still shows the game as running, end
    TombRaider.exe in Task Manager.

Compatibility:
  Tested:            Steam version; 16:9 (2560x1440, 1920x1080, 1280x720),
                     16:10 (1680x1050), 5:4 (1280x1024), 4:3 (1024x768,
                     800x600); exclusive fullscreen; Steam overlay.
                     Test system: Windows 11 26H2, AMD Radeon RX 9070 XT
                     (driver 26.11.1). 1.4.7 also side by side with PatchFix
                     tr-2013/v0.3.0 and Ultimate ASI Loader v10.1.2 as
                     wininet.dll.
  Should work:       Epic and GOG version; NVIDIA / Intel GPUs; Windows 10;
                     ultrawide 21:9 / 32:9; DXVK via chain loading (see
                     above); overlays (Discord, RTSS/Afterburner, NVIDIA/AMD,
                     OBS). Not tested yet - feedback welcome.
  Not tested with 1.4.7: Epic (detection of the layout spot expected, not
                     confirmed), ultrawide, Steam Deck/Proton, ReShade.
  Not recommended:   Special K (hooks Direct3D 11 itself; may conflict).
  Other HUD/widescreen tools may change the layout: with the fallback
  correction adjust "Offset X" (ShowAdvanced=1).
  If a future game update changes the HUD shaders, the fix simply does
  nothing (no crash). The layout byte is likewise only written when the
  exact code pattern is found; otherwise nothing is written and the fallback
  correction is used.

Troubleshooting:
  - Menu does not open / problems with the menu: set MenuHotkey=0 in
    tr_hud_fix.ini. The fix keeps working.
  - Logging is off by default (EnableLogging=0: no log file, no extra work).
  - For bug reports: preferably set EnableLogging=2 in tr_hud_fix.ini
    (watchdog: small log that records HUD errors and crashes automatically).
    EnableLogging=1 writes a full analysis log. The game folder will then
    contain tr_hud_fix.log (size limit MaxLogMB, default 50 MB; set it back
    to 0 afterwards). The log of the previous start is kept as
    tr_hud_fix.prev.log - after a crash, please send that file.
  - In lean mode (default) the per-draw diagnostics in the log are paused.
    LeanHooks=0 keeps all hooks active as in earlier versions (for
    diagnostics only).
  - EnableLogging=2 also records the memory usage once per minute ([MEM]
    lines) - useful for reports about "Out of memory" errors in long sessions
    (a known engine issue of the game since 2014, not caused by this fix).
  - EnableLogging=2 also writes a list of the HUD elements seen ([INV] lines)
    - this helps a lot with reports about misplaced HUD elements.
  - Crash report: if the game crashes, the fix writes tr_hud_fix_crash.txt
    to the game folder (also with logging off; with logging on the report
    goes into tr_hud_fix.log). Please attach it to crash reports.
  - Low-memory warning: the game is a 32-bit program (max. about 4 GB of
    address space). When it runs low, a notice appears at the top of the
    screen - save and restart the game. Settings in [Memory] in
    tr_hud_fix.ini (MemWarning=0 turns it off).
  - The game also crashes now and then without this fix (known since 2013).
    Most common remedy: turn off Tessellation; if needed also TressFX or
    reduce SSAA.

Changes in 1.4.7 (summarises 1.4.7-beta1 to beta4 and the changes since):
  - Root cause fix: per-frame HUD layout as in build 743 (one byte of
    TombRaider.exe in memory, found by PlayDay/PatchFix). The matrix
    correction is now a fallback. Switch: RelayoutEveryFrame.
  - Lean mode (LeanHooks=1): no Direct3D 11 context hooks while the per-frame
    layout is active; fixes the FPS loss of 1.4.6 on CPU-limited systems.
  - PatchFix: when it is loaded, its own RelayoutEveryFrame setting decides.
    New PATCHFIX tab; options missing in TR.2013.PatchFix.ini are greyed out.
  - Two packages: Standard (d3d11.dll) and ASI (TR_HUD_Fix.asi + Ultimate ASI
    Loader as wininet.dll). Files at the zip root for mod managers.
  - Menu reworked (tabs HUD, FPS, DISPLAY, PATCHFIX, KEYS, INFO); frame time
    graph in the FPS overlay (ShowFrameGraph=1).
  - Startup crash on some Windows 10 systems fixed; HUD corrections with
    ReShade as dxgi.dll; more startup, crash and HUD position diagnostics.

Credits / licences:
  PlayDay - PatchFix: root cause and fix location of the HUD bug (patch
    location and signature) - MIT licence (licenses\PatchFix_LICENSE.txt)
  ThirteenAG - Ultimate ASI Loader, included in the ASI package - MIT
    licence (see the licenses folder)
  Omar Cornut - Dear ImGui, settings menu - MIT licence
    (licenses\DearImGui_LICENSE.txt)
  TR2013 HUD Fix+ - MIT licence (licenses\TR_HUD_Fix_LICENSE.txt)
  The menu uses the Windows system font "Bahnschrift" if available (not
  included).

  The fix is and stays free. If it helped you, you can support my work:
  https://ko-fi.com/mythenstudios - thank you.


DEUTSCH
-------
Unterstuetzte Spielversion:
  Tomb Raider (2013) / GOTY, aktuelle PC-Version: Patch 838,
  Steam-Build 9573671 (27.09.2022). Getestet mit Steam.
  - Epic Games Store: gleiche Version, gleiche Fehler; sollte funktionieren
    (nicht getestet).
  - GOG: nicht getestet. Hat GOG denselben Spielstand, sollte es
    funktionieren - Rueckmeldungen willkommen. Landen die Meldungen unten
    rechts an der falschen Stelle, mit F9 den Fix abschalten.
  - Microsoft Store / Xbox-App / Game Pass ("Definitive Edition"): nicht
    getestet und vermutlich nicht unterstuetzt - eigene Umsetzung mit anderen
    Shadern, der Fix tut dort sehr wahrscheinlich nichts. Rueckmeldungen
    trotzdem willkommen.
  - Patch 829 / 838 vor Sept. 2022: gleiches HUD-Verhalten; sollte
    funktionieren.
  - Steam-Beta-Zweig "build743.0": hat diese Fehler nicht und braucht den Fix
    nicht.
  - Schnelltest: Liegt EOSSDK-Win32-Shipping.dll im Spielordner, hast du eine
    betroffene Version. (Der Launcher zeigt bei allen Builds v1.01.0.0.)

Was behoben wird (aktueller Spiel-Build, Steam und Epic):
  1. Meldungen unten rechts (Waffenmodifizierung verfuegbar, Fertigkeitspunkt,
     "Finde ein Basislager", ...) werden teilweise aus dem Bild geschoben.
  2. Beim Aufsammeln von Munition oder Bergungsgut erscheint oben im Bild
     manchmal ein dunkler "Fleck" (sein Hintergrund wird falsch platziert).
  3. Der Bergungsgut-Zaehler wird oben links ohne seine Beschriftung
     "BERGUNGSGUT" angezeigt; er wird wieder nach oben rechts verschoben
     (im Menue abschaltbar).
  4. Meldungen und "Druecken Sie [E]"-Hinweise erscheinen manchmal oben links
     statt an ihrem normalen Platz; sie werden zurueckgesetzt.
  Bisher half nur das Downgrade auf Steam-Build 743, das auf Epic nicht
  moeglich ist.

Funktionsweise:
  Korrekturen wirken nur im Spiel; Menues werden nie veraendert.
  Seit 1.4.7 behebt der Fix die Ursache: ein Byte im Code von
  TombRaider.exe wird im Speicher geaendert, damit das Spiel das HUD wieder
  jeden Frame anordnet wie Build 743 (gefunden von PlayDay, PatchFix).
  RelayoutEveryFrame=0 in tr_hud_fix.ini schaltet das ab. Ist PatchFix
  geladen, schreibt HUD Fix+ dieses Byte nie; dann entscheidet die
  PatchFix-Einstellung [UI] RelayoutEveryFrame.
  Keine Datei wird auf der Platte veraendert; steam_api.dll und
  EOSSDK-Win32-Shipping.dll werden nicht angefasst. Nur wenn das
  Per-Frame-Layout aus ist oder nicht gefunden wird (unbekannter Spielstand),
  greift die aeltere Ersatz-Korrektur: sie aendert, wie einige HUD-Elemente
  gezeichnet werden (DirectX-11-Grafikdaten).
  Schlanker Modus (LeanHooks=1, Standard): solange das Per-Frame-Layout
  aktiv ist, entfernt HUD Fix+ alle seine Direct3D-11-Context-Hooks; das
  Spiel ruft Direct3D 11 direkt auf, es gibt keine messbaren FPS-Kosten
  (gemessen bei 2560x1440: ca. 170 FPS ohne Mod, 174 FPS mit 1.4.7). 1.4.6
  und die Betas liessen alle Hooks aktiv, was auf CPU-limitierten Systemen
  FPS kostete.

Installation - zwei Pakete, nur EINES davon verwenden (nicht d3d11.dll und
TR_HUD_Fix.asi zusammen):
  Die Dateien liegen im Zip-Stamm, Mod-Manager wie Vortex koennen sie daher
  installieren. Von Hand das Zip in den Spielordner entpacken (der Ordner mit
  TombRaider.exe):
     Steam: Rechtsklick auf das Spiel > Verwalten > Lokale Dateien durchsuchen.
     Epic:  Bibliothek > ... > Verwalten > Installationsordner oeffnen.

  Option A: Standard (empfohlen) - TR2013_HUD_Fix_Plus_v1.4.7_Standard.zip
    Dateien: d3d11.dll, tr_hud_fix.ini. Fuer die meisten, kein Loader noetig.
    1. Das Zip in den Ordner mit TombRaider.exe entpacken.
    2. Spiel starten. Der Fix ist sofort aktiv, alle Korrekturen sind
       standardmaessig an.
    3. EINFG oeffnet das optionale Einstellungsmenue.

  Option B: ASI - TR2013_HUD_Fix_Plus_v1.4.7_ASI.zip
    Dateien: TR_HUD_Fix.asi, wininet.dll, tr_hud_fix.ini. Fuer alle, die
    weitere .asi-Plugins wie PatchFix nutzen oder deren d3d11.dll schon
    belegt ist (z. B. DXVK oder ReShade als d3d11.dll installiert).
    1. Das Zip in den Ordner mit TombRaider.exe entpacken.
    2. Spiel starten.
    3. EINFG oeffnet das optionale Einstellungsmenue.
    wininet.dll ist der Ultimate ASI Loader von ThirteenAG
    (https://github.com/ThirteenAG/Ultimate-ASI-Loader, MIT), der
    unveraenderte offizielle x86-Build v10.1.2. Er muss bei diesem Spiel
    wininet.dll heissen, weil Windows auf TombRaider.exe eingebaute
    Kompatibilitaetsfixes anwendet, die version.dll, winmm.dll und dinput8.dll
    vorab aus System32 laden; ein Loader mit diesen Namen startet daher nie.
    Bringt eine andere Mod schon eine wininet.dll oder einen ASI-Loader mit,
    nur einen Loader behalten.

Linux / Steam Deck (Proton) - noch nicht getestet, Rueckmeldungen willkommen:
  1. d3d11.dll und tr_hud_fix.ini (Option A) wie oben in den Spielordner
     kopieren.
  2. Steam: Spiel > Eigenschaften > Allgemein > Startoptionen:
       WINEDLLOVERRIDES="d3d11=n,b" %command%
     (sonst ignoriert Proton die d3d11.dll im Spielordner).
  Die native Linux-Version des Spiels (OpenGL) wird nicht unterstuetzt. Fuer
  den Fix unter Eigenschaften > Kompatibilitaet Proton erzwingen.

Deinstallation:
  Option A: d3d11.dll und tr_hud_fix.ini aus dem Spielordner loeschen.
  Option B: TR_HUD_Fix.asi und tr_hud_fix.ini loeschen, wininet.dll nur, wenn
            keine andere Mod sie nutzt.

Tasten im Spiel:
  EINFG   Einstellungsmenue oeffnen/schliessen (Mauszeiger wird angezeigt)
  F9      Fix schnell ein/aus (zum Vergleichen)
  ESC     Menue schliessen
  Das Menue (englisch) hat Reiter:
    HUD          HUD-Fix an/aus und Status des Per-Frame-HUD-Layouts.
                 Nur wenn das nicht verfuegbar ist (unbekannter Spielstand):
                 die Ersatz-Optionen Backdrop, Prompt, Popup, Bergungsgut
    FPS          FPS-Begrenzung, FPS-Anzeige (wahlweise mit Frametime-Graph),
                 Live-Frametimes, Adressraum-Balken, Speicher-Warnung
    DISPLAY      Randlos, Flip-Modell, Tearing (erst nach Spiel-Neustart)
    PATCHFIX     Einstellungen von PatchFix (PlayDay), falls installiert
                 (Kamera-Wackeln, Sichtfeld, Ultrawide-Cutscenes, Frame-Cap).
                 Optionen, die in TR.2013.PatchFix.ini fehlen, sind ausgegraut.
    KEYS         Tasten aendern (Change / Clear)
    INFO         Version, Ladeart, Aufloesung, Speicher
  "Reset to defaults" und "Save to ini" sind unten immer sichtbar.

Leistung / FPS:
  - Zwei Varianten fuer gleichmaessige 60 FPS ohne Tearing:
    a) Exklusives Vollbild + VSync im Spiel (Doppelpuffer) + FPS limit 60
       (am besten bei 120 Hz: 60 teilt die Bildwiederholrate glatt).
    b) Randloses Fenster (Launcher: Vollbild an, Exklusiv aus) + VSync aus
       + FPS limit 60. Windows synchronisiert das Bild, also kein Tearing.
  - Exklusives Vollbild mit VSync aus reisst immer - die FPS-Begrenzung
    ersetzt kein VSync.
  - Im randlosen Modus gilt die Bildwiederholrate des Windows-Desktops (die
    Hz-Einstellung im Spiel wirkt dann nicht).
  - Menue-Option "Borderless (experimental)": das Spiel minimiert sich bei
    Alt-Tab weiterhin. Besser die Launcher-Einstellung aus b) nutzen.

Hinweise:
  - Nur fuer die Ersatz-Korrektur: der Popup-Versatz ist relativ zur
    Aufloesung (getestete Aufloesungen: siehe "Kompatibilitaet"). Bei
    Ultrawide (21:9/32:9, nicht getestet) oder ungewoehnlichen Setups ggf.
    ShowAdvanced=1 in tr_hud_fix.ini setzen, "Offset X" im Menue anpassen und
    "Save to ini" druecken (oder ShiftNdcX in der ini aendern).
  - Die Windows-Anzeigeskalierung (DPI) ist nicht die Ursache dieses Fehlers;
    es sind keine DPI-Einstellungen noetig.
  - Tasten koennen im Menue (KEYS) oder in tr_hud_fix.ini geaendert
    werden (MenuHotkey, ToggleHotkey) - als Tastenname (F9, EINFG/INSERT,
    BILDAUF/PAGE UP, NUM 5 ...) oder Virtual-Key-Code. MenuHotkey=0 schaltet
    das Menue ab.

Zusammen mit DXVK, ReShade oder einer anderen d3d11.dll:
  - Option A: vorhandene d3d11.dll in d3d11_orig.dll umbenennen (bei
    DXVK auch dxvk_d3d11.dll moeglich) und dann diese d3d11.dll in den Ordner
    kopieren. Sie wird automatisch nachgeladen ("Chain-Loading"). Alternativ
    ProxyDll=<Dateiname> in tr_hud_fix.ini setzen.
  - ReShade: als dxgi.dll installieren (Standard fuer Direct3D 11) und den
    Namen behalten. Als d3d11_orig.dll umbenannt oder per ProxyDll geladen
    startet das Spiel nicht.
  - Alternativ Option B (ASI) verwenden, sie laesst d3d11.dll frei.

PatchFix zusammen mit HUD Fix+ nutzen:
  PatchFix von PlayDay ist ein eigenstaendiges Open-Source-Plugin (.asi) mit
  Entfernen des Kamera-Wackelns, Sichtfeld, Ultrawide-Cutscenes (Hor+) und
  Frame-Cap.
  1. HUD Fix+ als Option B installieren (oder Option A plus den Loader als
     wininet.dll).
  2. TR.2013.PatchFix.asi und TR.2013.PatchFix.ini aus der getesteten
     Version neben TombRaider.exe legen.
  3. Spiel starten. HUD Fix+ schreibt das HUD-Layout-Byte dann nie; es
     entscheidet die PatchFix-Einstellung [UI] RelayoutEveryFrame (ist sie
     aus, nutzt HUD Fix+ seine Ersatz-Korrektur). Der Reiter PATCHFIX im
     Menue von HUD Fix+ steuert die Einstellungen von PatchFix.
  Getestete Version: tr-2013/v0.3.0
    https://github.com/playday3008/PatchFix/releases/tag/tr-2013%2Fv0.3.0
    SHA-256 von TR.2013.PatchFix.asi:
    a57683082517c08f9724a341d7b0349b01be4d3268910b0c35f9510c9ccd5fe2
  Hinweise aus unserer eigenen Durchsicht des Quellcodes (kein
  Netzwerkzugriff, kein Zugriff auf Steam/EOS und kein Schreiben von
  Spielstaenden gefunden). Es ist ein eigenes Projekt, bitte dessen README
  lesen:
  - AchievementSync ist standardmaessig an: es schaltet in Steam/Epic die
    Mehrspieler-Erfolge frei, die dein lokales Profil schon hat.
    Freischaltungen lassen sich nicht rueckgaengig machen. Wer das nicht
    moechte (besonders mit kopiertem Spielstand/Profil), setzt
    AchievementSync=false unter [Hooks] in TR.2013.PatchFix.ini.
  - Seine Kamera-, Sichtfeld- und Frame-Cap-Aenderungen sind nicht auf den
    Einzelspieler beschraenkt - fuer den Mehrspieler auf Standardwerten
    lassen.
  - Bei einem Absturz schreibt es .dmp-Dateien mit Prozessspeicher neben die
    .asi. Nicht oeffentlich posten; nur auf Nachfrage an dessen Entwickler
    schicken.
  - Mit tr-2013/v0.3.0 kann TombRaider.exe nach Alt+F4 mitten im Spiel im
    Hintergrund weiterlaufen (an PlayDay gemeldet). Besser ueber das Menue im
    Spiel beenden; zeigt Steam das Spiel noch als laufend an, TombRaider.exe
    im Task-Manager beenden.

Kompatibilitaet:
  Getestet:          Steam-Version; 16:9 (2560x1440, 1920x1080, 1280x720),
                     16:10 (1680x1050), 5:4 (1280x1024), 4:3 (1024x768,
                     800x600); exklusives Vollbild; Steam-Overlay.
                     Testsystem: Windows 11 26H2, AMD Radeon RX 9070 XT
                     (Treiber 26.11.1). 1.4.7 auch zusammen mit PatchFix
                     tr-2013/v0.3.0 und Ultimate ASI Loader v10.1.2 als
                     wininet.dll.
  Sollte gehen:      Epic- und GOG-Version; NVIDIA-/Intel-Grafikkarten;
                     Windows 10; Ultrawide 21:9 / 32:9; DXVK per
                     Chain-Loading (siehe oben); Overlays (Discord,
                     RTSS/Afterburner, NVIDIA/AMD, OBS). Noch nicht getestet -
                     Rueckmeldungen willkommen.
  Mit 1.4.7 nicht getestet: Epic (Erkennung der Layout-Stelle erwartet, nicht
                     bestaetigt), Ultrawide, Steam Deck/Proton, ReShade.
  Nicht empfohlen:   Special K (hakt sich selbst in Direct3D 11 ein; moegliche
                     Konflikte).
  Andere HUD-/Widescreen-Tools koennen das Layout veraendern: bei der
  Ersatz-Korrektur "Offset X" anpassen (ShowAdvanced=1).
  Aendert ein kuenftiges Spiel-Update die HUD-Shader, tut der Fix einfach
  nichts (kein Absturz). Das Layout-Byte wird ebenso nur geschrieben, wenn
  das exakte Code-Muster gefunden wird; sonst wird nichts geschrieben und die
  Ersatz-Korrektur greift.

Problembehebung:
  - Menue oeffnet nicht / Probleme mit dem Menue: MenuHotkey=0 in
    tr_hud_fix.ini setzen. Der Fix funktioniert weiter.
  - Logging ist standardmaessig aus (EnableLogging=0: keine Log-Datei, kein
    Mehraufwand).
  - Fuer Fehlerberichte bevorzugt EnableLogging=2 in tr_hud_fix.ini setzen
    (Waechter: kleines Log, das HUD-Fehler und Abstuerze automatisch
    festhaelt). EnableLogging=1 schreibt ein vollstaendiges Analyse-Log. Im
    Spielordner entsteht dann tr_hud_fix.log (Groessenlimit MaxLogMB, Standard
    50 MB; danach wieder auf 0 setzen). Das Log des vorherigen Starts bleibt als
    tr_hud_fix.prev.log erhalten - nach einem Absturz bitte diese Datei senden.
  - Im schlanken Modus (Standard) pausiert die Diagnose einzelner Draw-Aufrufe
    im Log. LeanHooks=0 laesst alle Hooks aktiv wie in frueheren Versionen
    (nur zur Diagnose).
  - EnableLogging=2 zeichnet zusaetzlich einmal pro Minute die
    Speicherbelegung auf ([MEM]-Zeilen) - hilfreich bei Berichten zu
    "Out of memory"-Fehlern in langen Sitzungen (bekanntes Engine-Problem des
    Spiels seit 2014, nicht durch diesen Fix verursacht).
  - EnableLogging=2 schreibt ausserdem eine Liste der gesehenen HUD-Elemente
    ([INV]-Zeilen) - das hilft sehr bei Berichten zu verschobenen HUD-Elementen.
  - Absturzbericht: Stuerzt das Spiel ab, schreibt der Fix
    tr_hud_fix_crash.txt in den Spielordner (auch bei ausgeschaltetem
    Logging; mit Logging landet der Bericht in tr_hud_fix.log). Bitte bei
    Absturzmeldungen mitschicken.
  - Speicher-Warnung: Das Spiel ist ein 32-Bit-Programm (max. ca. 4 GB
    Adressraum). Wird er knapp, erscheint oben ein Hinweis - speichern und
    das Spiel neu starten. Einstellungen unter [Memory] in tr_hud_fix.ini
    (MemWarning=0 schaltet sie ab).
  - Das Spiel stuerzt auch ohne diesen Fix gelegentlich ab (bekannt seit
    2013). Haeufigste Abhilfe: Tessellation ausschalten, ggf. auch TressFX
    oder SSAA reduzieren.

Aenderungen in 1.4.7 (fasst 1.4.7-beta1 bis beta4 und die Aenderungen
danach zusammen):
  - Ursachen-Fix: Per-Frame-HUD-Layout wie in Build 743 (ein Byte von
    TombRaider.exe im Speicher, gefunden von PlayDay/PatchFix). Die
    Matrix-Korrektur ist jetzt nur noch Ersatz. Schalter: RelayoutEveryFrame.
  - Schlanker Modus (LeanHooks=1): keine Direct3D-11-Context-Hooks, solange
    das Per-Frame-Layout aktiv ist; behebt den FPS-Verlust von 1.4.6 auf
    CPU-limitierten Systemen.
  - PatchFix: ist es geladen, entscheidet seine eigene
    RelayoutEveryFrame-Einstellung. Neuer Reiter PATCHFIX; Optionen, die in
    TR.2013.PatchFix.ini fehlen, sind ausgegraut.
  - Zwei Pakete: Standard (d3d11.dll) und ASI (TR_HUD_Fix.asi + Ultimate ASI
    Loader als wininet.dll). Dateien im Zip-Stamm fuer Mod-Manager.
  - Menue ueberarbeitet (Reiter HUD, FPS, DISPLAY, PATCHFIX, KEYS, INFO);
    Frametime-Graph in der FPS-Anzeige (ShowFrameGraph=1).
  - Startabsturz auf manchen Windows-10-Systemen behoben; HUD-Korrekturen mit
    ReShade als dxgi.dll; mehr Diagnose zu Start, Abstuerzen und
    HUD-Positionen.

Credits / Lizenzen:
  PlayDay - PatchFix: Ursache und Fix-Stelle des HUD-Fehlers (Patch-Stelle
    und Signatur) - MIT-Lizenz (licenses\PatchFix_LICENSE.txt)
  ThirteenAG - Ultimate ASI Loader, im ASI-Paket enthalten - MIT-Lizenz
    (siehe Ordner licenses)
  Omar Cornut - Dear ImGui, Einstellungsmenue - MIT-Lizenz
    (licenses\DearImGui_LICENSE.txt)
  TR2013 HUD Fix+ - MIT-Lizenz (licenses\TR_HUD_Fix_LICENSE.txt)
  Das Menue nutzt, falls vorhanden, die Windows-Systemschrift "Bahnschrift"
  (nicht enthalten).

  Der Fix ist und bleibt kostenlos. Wenn er dir geholfen hat, kannst du meine
  Arbeit unterstuetzen: https://ko-fi.com/mythenstudios - danke.
