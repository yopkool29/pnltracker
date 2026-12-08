@echo off
rem Typecheck du code Rust desktop (modules desktop-production inclus).
call "%~dp0dev-env.bat" || exit /b 1
cd /d "%~dp0"
cargo check --release --features desktop-production
