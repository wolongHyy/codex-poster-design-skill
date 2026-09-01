@echo off
rem Codex poster-design - Windows render launcher.
rem Usage: scriptsender_poster.bat <input.html> <output.png> <width> <height>
setlocal
set "NODE_PATH=D:codex_uitest
ode_modules"
set WIDTH=%3
set HEIGHT=%4
if "%WIDTH%"=="" set WIDTH=1773
if "%HEIGHT%"=="" set HEIGHT=2364
if "%~1"=="" goto :usage
if "%~2"=="" goto :usage
node scripts\render_poster.js "%~1" "%~2" %WIDTH% %HEIGHT%
goto :eof
:usage
echo Usage: scripts\render_poster.bat ^<input.html^> ^<output.png^> [^<width^>] [^<height^>]
echo Defaults: 1773x2364 (customize to your template).
