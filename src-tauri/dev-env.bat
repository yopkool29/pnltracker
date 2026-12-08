@echo off
rem Environnement de build Windows pour PnlTracker Desktop.
rem A appeler via "call dev-env.bat" : les variables definies ici restent
rem dans l'environnement du shell appelant.
rem
rem - Localise vcvars64 via vswhere (BuildTools / Community / Pro, VS 2022+)
rem - Met System32 en tete de PATH : prepare-tauri-runtime.ts attend le bsdtar
rem   de Windows ; Git Bash / MSYS mettent leur GNU tar devant, qui ne lit pas
rem   les .zip ("tar exited with code 128")
rem - Ajoute node / pnpm / cargo au PATH s'ils n'y sont pas deja

set "PATH=%SystemRoot%\System32;%SystemRoot%;%PATH%"
set "COREPACK_ENABLE_DOWNLOAD_PROMPT=0"

rem --- MSVC ---
if defined VCINSTALLDIR goto :node
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%VSWHERE%" (
	echo vswhere introuvable : installez Visual Studio Build Tools 2022+ 1>&2
	exit /b 1
)
for /f "usebackq delims=" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "VSINSTALL=%%i"
if not defined VSINSTALL (
	echo Aucune installation Visual Studio avec le workload C++ trouvee 1>&2
	exit /b 1
)
call "%VSINSTALL%\VC\Auxiliary\Build\vcvars64.bat" >nul
if errorlevel 1 exit /b 1

:node
rem --- node / pnpm / cargo ---
where node >nul 2>&1
if errorlevel 1 (
	if exist "%USERPROFILE%\nodejs\node.exe" set "PATH=%USERPROFILE%\nodejs;%PATH%"
	if exist "%ProgramFiles%\nodejs\node.exe" set "PATH=%ProgramFiles%\nodejs;%PATH%"
	if exist "%LOCALAPPDATA%\Volta\bin\node.exe" set "PATH=%LOCALAPPDATA%\Volta\bin;%PATH%"
)
where node >nul 2>&1
if errorlevel 1 (
	echo node introuvable : installez Node.js 22+ 1>&2
	exit /b 1
)
where pnpm >nul 2>&1
if errorlevel 1 (
	echo pnpm introuvable : lancez "corepack enable" ou "npm i -g pnpm" 1>&2
	exit /b 1
)
where cargo >nul 2>&1
if errorlevel 1 (
	if exist "%USERPROFILE%\.cargo\bin\cargo.exe" set "PATH=%USERPROFILE%\.cargo\bin;%PATH%"
)
where cargo >nul 2>&1
if errorlevel 1 (
	echo cargo introuvable : installez Rust via https://rustup.rs 1>&2
	exit /b 1
)
exit /b 0
