@echo off
setlocal enabledelayedexpansion

pushd "%~dp0"

set "project_name=FameSystems Space Station"
set "compiler=..\ic11.exe"
set "source_dir=.\src"
set "out_dir=.\out"
set "log=%~dp0build.log"

echo [INFO] Building "%project_name%"...

if not exist "%compiler%" (
    echo [ERROR] Compiler not found: %compiler%
    popd
	endlocal
	pause
    exit /b 1
)
if not exist "%source_dir%" (
    echo [ERROR] Source directory missing: %source_dir%
    popd
	endlocal
	pause
    exit /b 1
)
if not exist "%out_dir%" mkdir "%out_dir%"

echo [INFO] Compiling sources...
"%compiler%" "%source_dir%" -w > "%log%" 2>&1
set "exitcode=%ERRORLEVEL%"

if not "%exitcode%"=="0" (
    echo [ERROR] Build failed. See "%log%".
    echo [ERROR] Exit code: %exitcode%
    popd
    endlocal
	pause
    exit /b %exitcode%
)

set "moved=0"
for %%F in ("%source_dir%\*.ic10") do (
    move /Y "%%~fF" "%out_dir%\" >nul 2>&1 && set "moved=1"
)

echo [INFO] Build succeeded.
if "%moved%"=="0" (
    echo [WARN] No *.ic10 files found to move.
)

popd
endlocal
pause
exit /b 0
