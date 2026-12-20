@echo off
setlocal EnableDelayedExpansion
title ADMINLR v1.0.0 - Auto Setup & Launcher
color 0C

echo ========================================================
echo          ADMINLR v1.0.0  ^|  LAYRAGA OFFICIAL
echo       Smart Auto-Detect ^& Auto-Setup (Windows)
echo ========================================================
echo.

set "APP_DIR=%~dp0"
set "APP_FILE=%APP_DIR%adminlr.php"
set "PHP_BIN="

if not exist "%APP_FILE%" (
    echo [ERROR] File adminlr.php tidak ditemukan di: %APP_DIR%
    pause
    exit /b 1
)

:: 1. Deteksi PHP di PATH sistem
where php >nul 2>nul
if %ERRORLEVEL%==0 (
    for /f "delims=" %%i in ('where php') do (
        if not defined PHP_BIN set "PHP_BIN=%%i"
    )
)

:: 2. Deteksi PHP di lokasi populer (XAMPP, Laragon, WAMP, Chocolatey, Winget)
if not defined PHP_BIN (
    for %%p in (
        "C:\xampp\php\php.exe"
        "C:\laragon\bin\php\php*\php.exe"
        "C:\tools\php\php.exe"
        "%LOCALAPPDATA%\Programs\PHP\php.exe"
        "C:\php\php.exe"
    ) do (
        for /f "delims=" %%f in ('dir /b /s %%p 2^>nul') do (
            if not defined PHP_BIN set "PHP_BIN=%%f"
        )
    )
)

:: 3. Jika PHP belum terpasang -> tawarkan instalasi otomatis via winget
if not defined PHP_BIN (
    echo [INFO] PHP belum terdeteksi di komputer ini.
    where winget >nul 2>nul
    if %ERRORLEVEL%==0 (
        set /p "INST=Pasang PHP otomatis menggunakan winget sekarang? (Y/N): "
        if /I "!INST!"=="Y" (
            echo [SETUP] Memasang PHP via winget...
            winget install --id PHP.PHP.8.3 -e --accept-package-agreements --accept-source-agreements
            if exist "C:\Program Files\PHP\php.exe" set "PHP_BIN=C:\Program Files\PHP\php.exe"
            where php >nul 2>nul
            if %ERRORLEVEL%==0 (
                for /f "delims=" %%i in ('where php') do (
                    if not defined PHP_BIN set "PHP_BIN=%%i"
                )
            )
        )
    ) else (
        echo [WARN] winget tidak tersedia. Unduh PHP dari https://windows.php.net/download/
        pause
        exit /b 1
    )
)

if not defined PHP_BIN (
    echo [ERROR] PHP belum siap digunakan. Silakan restart terminal atau pasang PHP secara manual.
    pause
    exit /b 1
)

echo [OK] PHP terdeteksi: "%PHP_BIN%"
echo [OK] Memeriksa ekstensi PDO aktif...
"%PHP_BIN%" -m | findstr /I "pdo"
echo.

:: Cari port kosong mulai dari 8080
set "PORT=8080"
netstat -ano | findstr ":%PORT% " >nul 2>nul
if %ERRORLEVEL%==0 set "PORT=8088"

set "URL=http://127.0.0.1:%PORT%"
echo [START] Menjalankan ADMINLR di %URL%
echo [INFO] Tekan Ctrl+C untuk menghentikan server.
echo.

start "" "%URL%"
"%PHP_BIN%" -S 127.0.0.1:%PORT% "%APP_FILE%"
endlocal
