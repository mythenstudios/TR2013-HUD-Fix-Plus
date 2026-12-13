@echo off
rem ===========================================================================
rem  TR2013 HUD Fix+ (TR_HUD_Fix) - build script (32-bit x86, MSVC, static CRT /MT)
rem
rem  Usage:  build.bat           build build\d3d11.dll
rem          build.bat deploy    build, then copy d3d11.dll + tr_hud_fix.ini into
rem                              the game folder (env TR_GAME_DIR or build.local.cmd)
rem          build.bat release   build, then assemble two zips, files at the zip
rem                              root (mod managers), end-user ini (logging off):
rem                              release\TR2013_HUD_Fix_Plus_v<ver>_Standard.zip
rem                                (d3d11.dll proxy)
rem                              release\TR2013_HUD_Fix_Plus_v<ver>_ASI.zip
rem                                (TR_HUD_Fix.asi + Ultimate ASI Loader as
rem                                wininet.dll, SHA-256 verified)
rem                              plus release\SHA256SUMS.txt
rem          build.bat preview   dev tool only: build\menu_preview.exe (offline
rem                              render of the in-game menu to BMP frames)
rem
rem  Never links d3d11.lib / dxgi.lib (the proxy would import itself).
rem ===========================================================================
setlocal EnableExtensions
cd /d "%~dp0"
set "ROOT=%~dp0"
set "MODE=%~1"
set "PF86=%ProgramFiles(x86)%"
set "PF64=%ProgramFiles%"
if not defined PF86 set "PF86=%ProgramFiles%"

rem ---------------------------------------------------------------------------
rem  1. Toolchain: use cl.exe from PATH only if it already targets x86
rem ---------------------------------------------------------------------------
where cl.exe >nul 2>&1
if errorlevel 1 goto :find_vcvars
if /i "%VSCMD_ARG_TGT_ARCH%"=="x86" goto :have_toolchain

:find_vcvars
set "VCVARS="
set "VSWHERE=%PF86%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%VSWHERE%" goto :vcvars_fallback
for /f "usebackq tokens=* delims=" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do call :try_vs "%%i"

:vcvars_fallback
if defined VCVARS goto :call_vcvars
for %%V in (2022 2019) do for %%E in (Community Professional Enterprise BuildTools) do call :try_vs "%PF64%\Microsoft Visual Studio\%%V\%%E"
for %%V in (2022 2019) do for %%E in (Community Professional Enterprise BuildTools) do call :try_vs "%PF86%\Microsoft Visual Studio\%%V\%%E"
if defined VCVARS goto :call_vcvars
echo [ERROR] No Visual Studio 2019/2022 C++ toolchain (vcvars32.bat) found.
echo         Install "Desktop development with C++" or run from an
echo         "x86 Native Tools Command Prompt for VS".
exit /b 1

:call_vcvars
echo [INFO] Using "%VCVARS%"
call "%VCVARS%" >nul
cd /d "%ROOT%"
where cl.exe >nul 2>&1
if errorlevel 1 (
    echo [ERROR] vcvars32.bat did not provide cl.exe.
    exit /b 1
)
if /i not "%VSCMD_ARG_TGT_ARCH%"=="x86" (
    echo [ERROR] Toolchain does not target x86 ^(VSCMD_ARG_TGT_ARCH=%VSCMD_ARG_TGT_ARCH%^).
    exit /b 1
)

:have_toolchain
echo [INFO] Toolchain target: %VSCMD_ARG_TGT_ARCH%

rem ---------------------------------------------------------------------------
rem  2. Build the proxy
rem ---------------------------------------------------------------------------
if not exist "build\obj_proxy" mkdir "build\obj_proxy"
if errorlevel 1 goto :build_failed
if not exist "build\obj_imgui" mkdir "build\obj_imgui"
if errorlevel 1 goto :build_failed

set "IMGUI_DIR=third_party\imgui"
if not exist "%IMGUI_DIR%\imgui.cpp" (
    echo [ERROR] Dear ImGui sources not found in %IMGUI_DIR%
    exit /b 2
)

rem ImGui config defines: MUST be identical for the ImGui objects and dllmain.cpp
rem (they change struct layouts / declarations shared across translation units).
rem No default shell handler -> shell32.dll is no longer imported.
set "IMGUI_DEFS=/DIMGUI_IMPL_WIN32_DISABLE_GAMEPAD /DIMGUI_DISABLE_DEBUG_TOOLS /DIMGUI_DISABLE_OBSOLETE_FUNCTIONS /DIMGUI_DISABLE_DEMO_WINDOWS /DIMGUI_DISABLE_DEFAULT_SHELL_FUNCTIONS"

rem Dear ImGui (third-party, unchanged). /O1: size-optimised (menu code, not hot).
set "IMGUI_FLAGS=/nologo /c /O1 /MT /std:c++17 /EHsc /W3 /utf-8 /DWIN32 /D_WINDOWS /DNDEBUG /DUNICODE /D_UNICODE %IMGUI_DEFS% /I%IMGUI_DIR% /I%IMGUI_DIR%\backends"
set "IMGUI_SRCS=%IMGUI_DIR%\imgui.cpp %IMGUI_DIR%\imgui_draw.cpp %IMGUI_DIR%\imgui_tables.cpp %IMGUI_DIR%\imgui_widgets.cpp %IMGUI_DIR%\backends\imgui_impl_dx11.cpp %IMGUI_DIR%\backends\imgui_impl_win32.cpp"

rem Our code: /W4. d3dcompiler_47/dwmapi (pulled in by ImGui) are
rem delay-loaded so they are only touched when the menu is first opened.
set "CFLAGS=/nologo /O2 /MT /std:c++17 /EHsc /W4 /utf-8 /DWIN32 /D_WINDOWS /DNDEBUG /DUNICODE /D_UNICODE %IMGUI_DEFS% /I%IMGUI_DIR% /I%IMGUI_DIR%\backends"
set "LIBS=user32.lib gdi32.lib d3dcompiler.lib delayimp.lib /DELAYLOAD:d3dcompiler_47.dll /DELAYLOAD:dwmapi.dll"

rem Development tool (not shipped): offline menu preview EXE, own object dirs.
if /i "%MODE%"=="preview" goto :preview

echo.
echo [BUILD] Dear ImGui -^> build\obj_imgui
cl %IMGUI_FLAGS% %IMGUI_SRCS% /Fo"build\obj_imgui\\"
if errorlevel 1 goto :build_failed
set "IMGUI_OBJS=build\obj_imgui\imgui.obj build\obj_imgui\imgui_draw.obj build\obj_imgui\imgui_tables.obj build\obj_imgui\imgui_widgets.obj build\obj_imgui\imgui_impl_dx11.obj build\obj_imgui\imgui_impl_win32.obj"

echo.
echo [BUILD] build\d3d11.dll  (proxy)
cl %CFLAGS% /LD src\dllmain.cpp %IMGUI_OBJS% /Fo"build\obj_proxy\\" /Fe"build\d3d11.dll" /link /MACHINE:X86 /DEF:src\exports.def %LIBS%
if errorlevel 1 goto :build_failed

echo.
echo [OK] Build finished: build\d3d11.dll

if /i "%MODE%"=="release" goto :release
if /i not "%MODE%"=="deploy" goto :done

rem ---------------------------------------------------------------------------
rem  3. Deploy (only d3d11.dll + tr_hud_fix.ini; never overwrite foreign DLLs)
rem ---------------------------------------------------------------------------
rem Game folder: env TR_GAME_DIR, or a local, git-ignored build.local.cmd
rem containing e.g.:  set "TR_GAME_DIR=C:\Games\Tomb Raider"
if not defined TR_GAME_DIR if exist "%~dp0build.local.cmd" call "%~dp0build.local.cmd"
if not defined TR_GAME_DIR goto :deploy_no_cfg
set "GAME_DIR=%TR_GAME_DIR%"
echo.
echo [DEPLOY] Game folder: "%GAME_DIR%"

if not exist "%GAME_DIR%\" goto :deploy_no_dir
if not exist "%GAME_DIR%\TombRaider.exe" goto :deploy_no_exe
if not exist "%GAME_DIR%\d3d11.dll" goto :deploy_copy
findstr /m /c:"TR_HUD_Fix_Marker_v1" "%GAME_DIR%\d3d11.dll" >nul 2>&1
if errorlevel 1 goto :deploy_foreign

:deploy_copy
copy /y "build\d3d11.dll" "%GAME_DIR%\d3d11.dll" >nul
if errorlevel 1 goto :deploy_copy_failed
copy /y "tr_hud_fix.ini" "%GAME_DIR%\tr_hud_fix.ini" >nul
if errorlevel 1 goto :deploy_copy_failed
echo [OK] Deployed d3d11.dll and tr_hud_fix.ini to "%GAME_DIR%"
goto :done

rem ---------------------------------------------------------------------------
rem  4. Release packages: two zips with the files at the zip ROOT (no
rem     subfolder), so mod managers (Vortex) install them into the game folder.
rem       release\TR2013_HUD_Fix_Plus_v<ver>_Standard.zip  (d3d11.dll proxy)
rem       release\TR2013_HUD_Fix_Plus_v<ver>_ASI.zip       (TR_HUD_Fix.asi +
rem                                       Ultimate ASI Loader as wininet.dll)
rem     Staging: release\Standard\ and release\ASI\; checksums of both zips in
rem     release\SHA256SUMS.txt ("<hash>  <filename>").
rem ---------------------------------------------------------------------------
:release
rem Started from PowerShell 7 (pwsh), PSModulePath points to its modules and
rem Windows PowerShell 5.1 below can no longer load Get-FileHash. Clear it so
rem powershell.exe uses its own default module path (local to this script).
set "PSModulePath="
rem Bundled Ultimate ASI Loader (ASI package only): official x86 build from
rem github.com/ThirteenAG/Ultimate-ASI-Loader, release v10.1.2, asset
rem Ultimate-ASI-Loader-NoPDB.zip, dinput8.dll renamed to wininet.dll and stored
rem as tools\ual\wininet.dll. The SHA-256 pins exactly that file - when the
rem loader is updated, change UAL_VERSION and UAL_SHA256 together.
set "UAL_VERSION=10.1.2"
set "UAL_SHA256=9b6aa2a6f651b1ebd73996ecfb0d05f707cafca4cc92902035779b53999bd03a"
set "UAL_DLL=tools\ual\wininet.dll"
set "REL_STD=release\Standard"
set "REL_ASI=release\ASI"

if exist "release" rmdir /s /q "release"
if exist "release" (
    echo [ERROR] Could not remove the old release folder ^(file in use?^).
    goto :release_failed
)

set "VER="
for /f tokens^=2^ delims^=^" %%v in ('findstr /c:"kVersion =" src\dllmain.cpp') do set "VER=%%v"
if not defined VER (
    echo [ERROR] kVersion not found in src\dllmain.cpp
    goto :release_failed
)
set "ZIP_STD=release\TR2013_HUD_Fix_Plus_v%VER%_Standard.zip"
set "ZIP_ASI=release\TR2013_HUD_Fix_Plus_v%VER%_ASI.zip"

rem Verify the bundled loader before anything is packaged.
if not exist "%UAL_DLL%" (
    echo [ERROR] %UAL_DLL% not found - expected Ultimate ASI Loader v%UAL_VERSION% x86
    echo         ^(Ultimate-ASI-Loader-NoPDB.zip, dinput8.dll renamed to wininet.dll^).
    goto :release_failed
)
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $h=(Get-FileHash -Algorithm SHA256 -LiteralPath '%UAL_DLL%').Hash.ToLower(); if ($h -eq '%UAL_SHA256%') { Write-Host '[OK] %UAL_DLL%: Ultimate ASI Loader v%UAL_VERSION%, SHA-256 verified'; exit 0 }; Write-Host '[ERROR] %UAL_DLL%: SHA-256 mismatch, not the official Ultimate ASI Loader v%UAL_VERSION% x86 NoPDB build'; Write-Host '        expected %UAL_SHA256%'; Write-Host ('        actual   ' + $h); exit 1"
if errorlevel 1 goto :release_failed

mkdir "%REL_STD%\licenses" || goto :release_failed
mkdir "%REL_ASI%\licenses" || goto :release_failed

rem Standard package: d3d11.dll proxy.
copy /y "build\d3d11.dll" "%REL_STD%\d3d11.dll" >nul || goto :release_failed
copy /y "README.txt" "%REL_STD%\README.txt" >nul || goto :release_failed
copy /y "LICENSE" "%REL_STD%\licenses\TR_HUD_Fix_LICENSE.txt" >nul || goto :release_failed
copy /y "third_party\imgui\LICENSE.txt" "%REL_STD%\licenses\DearImGui_LICENSE.txt" >nul || goto :release_failed
copy /y "third_party\patchfix\LICENSE.txt" "%REL_STD%\licenses\PatchFix_LICENSE.txt" >nul || goto :release_failed

rem ASI package: the same binary as TR_HUD_Fix.asi + Ultimate ASI Loader.
copy /y "build\d3d11.dll" "%REL_ASI%\TR_HUD_Fix.asi" >nul || goto :release_failed
copy /y "%UAL_DLL%" "%REL_ASI%\wininet.dll" >nul || goto :release_failed
copy /y "README.txt" "%REL_ASI%\README.txt" >nul || goto :release_failed
copy /y "LICENSE" "%REL_ASI%\licenses\TR_HUD_Fix_LICENSE.txt" >nul || goto :release_failed
copy /y "third_party\imgui\LICENSE.txt" "%REL_ASI%\licenses\DearImGui_LICENSE.txt" >nul || goto :release_failed
copy /y "third_party\patchfix\LICENSE.txt" "%REL_ASI%\licenses\PatchFix_LICENSE.txt" >nul || goto :release_failed
copy /y "third_party\ual\LICENSE.txt" "%REL_ASI%\licenses\UltimateASILoader_LICENSE.txt" >nul || goto :release_failed

rem End-user ini (written once, copied into both packages): EnableLogging is
rem forced to 0 whatever the source says (also disables the F10 capture), and
rem the developer hotkeys BenchHotkey / PerfTestHotkey must not be set to a
rem non-zero value. Processed as raw bytes via Latin-1 (1:1 byte mapping), so
rem the source encoding is preserved byte for byte; tr_hud_fix.ini is pure
rem ASCII, so the result is plain ASCII as before.
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $e=[Text.Encoding]::GetEncoding(28591); $t=$e.GetString([IO.File]::ReadAllBytes('tr_hud_fix.ini')) -replace '(?m)^EnableLogging=\d+','EnableLogging=0'; $bad=@([regex]::Matches($t,'(?mi)^[ \t]*(BenchHotkey|PerfTestHotkey)[ \t]*=[ \t]*([^\r\n]*)') | Where-Object { $_.Groups[2].Value.Trim() -notmatch '^(0+|0x0+)?$' }); if ($bad.Count -gt 0) { foreach ($m in $bad) { Write-Host ('[ERROR] tr_hud_fix.ini sets the developer key ' + $m.Groups[1].Value + '=' + $m.Groups[2].Value.Trim() + ' (comment it out or set 0)') }; exit 1 }; [IO.File]::WriteAllBytes('%REL_STD%\tr_hud_fix.ini',$e.GetBytes($t))" || goto :release_failed
findstr /r /c:"^EnableLogging=0" "%REL_STD%\tr_hud_fix.ini" >nul || goto :release_failed
copy /y "%REL_STD%\tr_hud_fix.ini" "%REL_ASI%\tr_hud_fix.ini" >nul || goto :release_failed

rem tar.exe (Windows 10+) writes zip entries with "/" separators, so the zips
rem also extract correctly on Linux / Steam Deck (Compress-Archive may use "\").
rem -C enters the staging folder and the files are listed explicitly, so the
rem entries sit at the zip root (no "./" prefix, no subfolder).
"%SystemRoot%\System32\tar.exe" -a -c -f "%ZIP_STD%" -C "%REL_STD%" d3d11.dll tr_hud_fix.ini README.txt licenses || goto :release_failed
"%SystemRoot%\System32\tar.exe" -a -c -f "%ZIP_ASI%" -C "%REL_ASI%" TR_HUD_Fix.asi wininet.dll tr_hud_fix.ini README.txt licenses || goto :release_failed

echo.
echo [OK] Release packages (SHA-256 for the release notes):
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $l=@(); foreach ($f in @('%ZIP_STD%','%ZIP_ASI%')) { $h=(Get-FileHash -Algorithm SHA256 -LiteralPath $f).Hash.ToLower(); $l+=($h + '  ' + [IO.Path]::GetFileName($f)); Write-Host ('     ' + $f); Write-Host ('       SHA-256 ' + $h) }; [IO.File]::WriteAllText('release\SHA256SUMS.txt', ($l -join [char]10) + [char]10, [Text.Encoding]::ASCII)" || goto :release_failed
echo [OK] Checksums written to release\SHA256SUMS.txt
goto :done

rem ---------------------------------------------------------------------------
rem  5. Offline menu preview (development tool, never shipped / deployed):
rem     src\menu_preview.cpp includes dllmain.cpp with /DTRHF_MENU_PREVIEW and
rem     renders the real ImGui menu offscreen at 2560x1440 into BMP frames.
rem     Same flags/defines as the DLL, own object dirs, no exports.def, no
rem     d3d11.lib (the system d3d11.dll is loaded at run time by full path).
rem     Run:  build\menu_preview.exe [outdir]   (default build\preview)
rem ---------------------------------------------------------------------------
:preview
if not exist "build\obj_preview" mkdir "build\obj_preview"
if errorlevel 1 goto :build_failed
if not exist "build\obj_imgui_preview" mkdir "build\obj_imgui_preview"
if errorlevel 1 goto :build_failed
echo.
echo [BUILD] Dear ImGui -^> build\obj_imgui_preview
cl %IMGUI_FLAGS% %IMGUI_SRCS% /Fo"build\obj_imgui_preview\\"
if errorlevel 1 goto :build_failed
set "IMGUI_PV_OBJS=build\obj_imgui_preview\imgui.obj build\obj_imgui_preview\imgui_draw.obj build\obj_imgui_preview\imgui_tables.obj build\obj_imgui_preview\imgui_widgets.obj build\obj_imgui_preview\imgui_impl_dx11.obj build\obj_imgui_preview\imgui_impl_win32.obj"
echo.
echo [BUILD] build\menu_preview.exe  (offline menu preview, not shipped)
cl %CFLAGS% /DTRHF_MENU_PREVIEW src\menu_preview.cpp %IMGUI_PV_OBJS% /Fo"build\obj_preview\\" /Fe"build\menu_preview.exe" /link /MACHINE:X86 /SUBSYSTEM:CONSOLE %LIBS%
if errorlevel 1 goto :build_failed
echo.
echo [OK] Build finished: build\menu_preview.exe  (run: build\menu_preview.exe [outdir])
goto :done

:release_failed
echo [ERROR] Release packaging failed.
exit /b 5

:deploy_no_cfg
echo [ERROR] No game folder configured. Set TR_GAME_DIR or create build.local.cmd
echo         with:  set "TR_GAME_DIR=C:\path\to\Tomb Raider"
exit /b 3

:deploy_no_dir
echo [ERROR] Game folder not found: "%GAME_DIR%" (check TR_GAME_DIR)
exit /b 3

:deploy_no_exe
echo [ERROR] TombRaider.exe not found in "%GAME_DIR%"
exit /b 3

:deploy_foreign
echo [ERROR] "%GAME_DIR%\d3d11.dll" exists and is NOT TR2013 HUD Fix+ (DXVK/ReShade/other?).
echo         Aborting - foreign DLLs are never overwritten. Rename it to
echo         d3d11_orig.dll (auto chain-loading).
exit /b 4

:deploy_copy_failed
echo [ERROR] Copy failed (game running? missing write permission?)
exit /b 5

:build_failed
echo.
echo [ERROR] Build failed.
exit /b 2

:done
exit /b 0

rem ---------------------------------------------------------------------------
rem  Subroutine: accept a VS installation root if it contains vcvars32.bat
rem ---------------------------------------------------------------------------
:try_vs
if defined VCVARS goto :eof
if exist "%~1\VC\Auxiliary\Build\vcvars32.bat" set "VCVARS=%~1\VC\Auxiliary\Build\vcvars32.bat"
goto :eof
