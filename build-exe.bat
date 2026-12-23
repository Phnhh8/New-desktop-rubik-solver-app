@echo off
setlocal
echo === Building Lightweight Rubik 3x3 Solver Windows EXE (Tauri v2) ===

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is not installed. Please install Node.js 22+ from https://nodejs.org/
  pause
  exit /b 1
)

where cargo >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Rust is not installed. Please install Rust from https://rustup.rs/
  pause
  exit /b 1
)

echo [1/3] Installing project dependencies...
call npm install
if errorlevel 1 goto :error

echo [2/3] Building compact EXE with Tauri v2...
call npx --yes @tauri-apps/cli@2 build --bundles nsis
if errorlevel 1 goto :error

echo [3/3] Collecting EXE files into "release" folder...
if not exist release mkdir release
copy /y "src-tauri\target\release\bundle\nsis\*.exe" "release\" >nul
copy /y "src-tauri\target\release\rubik-3x3-solver.exe" "release\Rubik 3x3 Solver-portable.exe" >nul

echo.
echo [DONE] Lightweight EXE files generated in the "release" folder!
pause
exit /b 0

:error
echo.
echo [ERROR] Build failed. Check the output above.
pause
exit /b 1
