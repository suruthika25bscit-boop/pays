@echo off
title PaySafe - Localhost 8080 Preview
cd /d "%~dp0"

echo ============================================
echo   PaySafe Preview Launcher (localhost:8080)
echo ============================================
echo.

where node >nul 2>nul
if %errorlevel%==0 (
  if exist "build\web\index.html" (
    echo Serving compiled Flutter Web build on http://localhost:8080 ...
  ) else (
    echo Flutter Web build not found - serving interactive PaySafe preview on http://localhost:8080 ...
  )
  node server.js --open
  goto :end
)

where flutter >nul 2>nul
if %errorlevel%==0 (
  echo Running Flutter Web on http://localhost:8080 ...
  flutter run -d chrome --web-hostname localhost --web-port 8080
  goto :end
)

echo Neither Node.js nor Flutter was found.
echo Opening preview\index.html directly in your browser...
start "" "%~dp0preview\index.html"

:end
pause
