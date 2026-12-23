@echo off
setlocal
echo === Building Rubik 3x3 Solver Windows EXE ===

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is not installed. Please install Node.js 22+ from https://nodejs.org/
  pause
  exit /b 1
)

echo [1/4] Installing project dependencies...
call npm install
if errorlevel 1 goto :error

echo [2/4] Building web assets with Vite...
call npm run build
if errorlevel 1 goto :error

echo [3/4] Installing Electron packager (devDependencies)...
call npm install --no-save electron electron-builder
if errorlevel 1 goto :error

echo [4/4] Packaging Windows EXE (installer + portable)...
call npx electron-builder --win --config electron-builder.json --publish never
if errorlevel 1 goto :error

echo.
echo [DONE] EXE files generated in the "release" folder!
pause
exit /b 0

:error
echo.
echo [ERROR] Build failed. Check the output above.
pause
exit /b 1
