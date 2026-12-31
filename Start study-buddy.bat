@echo off
setlocal
set "GAME=%~dp0."
set "GODOT="
for %%G in ("%LOCALAPPDATA%\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4*_win64.exe") do set "GODOT=%%~fG"
if not defined GODOT for /f "delims=" %%G in ('where godot 2^>nul') do if not defined GODOT set "GODOT=%%G"
if not defined GODOT (
  echo Godot was not found. Install it with:
  echo   winget install --id GodotEngine.GodotEngine --exact
  pause
  exit /b 1
)
if not exist "%GAME%\.godot\imported" "%GODOT%" --headless --path "%GAME%" --import
start "" "%GODOT%" --path "%GAME%"
