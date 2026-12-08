@echo off
rem Compile pnltracker-desktop.exe release sans refaire le frontend ni le bundle.
call "%~dp0dev-env.bat" || exit /b 1
cd /d "%~dp0"
cargo build --release --features desktop-production
