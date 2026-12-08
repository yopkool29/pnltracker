@echo off
rem Build desktop complet.
rem   tauri-build.bat             -> pnpm tauri:build:exe (exe + runtime)
rem   tauri-build.bat tauri:build -> pnpm tauri:build (installeur NSIS)
rem Tout argument est passe a pnpm tel quel.
call "%~dp0dev-env.bat" || exit /b 1
cd /d "%~dp0.."
if "%~1"=="" (
	pnpm tauri:build:exe
) else (
	pnpm %*
)
exit /b %errorlevel%
