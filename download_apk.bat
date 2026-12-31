@echo off
title PaySafe - Build / Download APK
cd /d "%~dp0"
if not exist "apk" mkdir "apk"

echo ============================================
echo   PaySafe Android APK Folder Helper
echo   Folder: %~dp0apk
echo ============================================
echo.

where flutter >nul 2>nul
if %errorlevel%==0 (
  echo Flutter SDK detected! Building release APK...
  call flutter pub get
  call flutter build apk --release
  if exist "build\app\outputs\flutter-apk\app-release.apk" (
    copy /y "build\app\outputs\flutter-apk\app-release.apk" "apk\PaySafe-release.apk"
    echo.
    echo SUCCESS! APK saved to: %~dp0apk\PaySafe-release.apk
    explorer "%~dp0apk"
    pause
    exit /b 0
  )
)

echo Flutter SDK is not installed on this PC.
echo Downloading latest APK built by GitHub Actions into apk\PaySafe-release.apk ...
powershell -Command "try { Invoke-WebRequest -Uri 'https://github.com/suruthika25bscit-boop/pays/releases/download/latest/PaySafe-release.apk' -OutFile 'apk\PaySafe-release.apk' -UseBasicParsing; Write-Host 'SUCCESS! Saved to apk\PaySafe-release.apk' -ForegroundColor Green } catch { Write-Host 'Release APK not ready yet. Opening GitHub Actions page...' -ForegroundColor Yellow; Start-Process 'https://github.com/suruthika25bscit-boop/pays/actions' }"
echo.
explorer "%~dp0apk"
pause
