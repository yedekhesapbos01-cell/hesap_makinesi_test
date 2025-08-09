@echo off
title Bilimsel Hesap Makinesi - Baslatiliyor
color 0A

echo.
echo ========================================
echo    Bilimsel Hesap Makinesi Baslatıcı
echo ========================================
echo.

:: Node.js path'ini ayarla
set PATH=%PATH%;C:\Program Files\nodejs

:: Node.js kontrolü
echo Node.js kontrol ediliyor...
"C:\Program Files\nodejs\node.exe" --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [HATA] Node.js bulunamadı!
    echo Node.js'in C:\Program Files\nodejs klasöründe kurulu olduğundan emin olun.
    echo.
    echo Node.js'i şu adresten indirebilirsiniz:
    echo https://nodejs.org/
    echo.
    pause
    exit /b 1
)

:: NPM kontrolü
echo NPM kontrol ediliyor...
"C:\Program Files\nodejs\npm.cmd" --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [HATA] NPM bulunamadı!
    echo Node.js kurulumunuzu kontrol edin.
    echo.
    pause
    exit /b 1
)

echo.
echo [OK] Node.js ve NPM bulundu!
echo.

:: Bağımlılıkları kontrol et
if not exist "node_modules" (
    echo Bağımlılıklar yükleniyor...
    "C:\Program Files\nodejs\npm.cmd" install
    if %errorlevel% neq 0 (
        echo.
        echo [HATA] Bağımlılıklar yüklenemedi!
        echo.
        pause
        exit /b 1
    )
    echo [OK] Bağımlılıklar yüklendi!
    echo.
)

:: Geliştirme sunucusunu başlat
echo Geliştirme sunucusu başlatılıyor...
echo.
echo ========================================
echo    Sunucu başlatıldı!
echo    Tarayıcınızda şu adresi açın:
echo    http://localhost:3000
echo ========================================
echo.
echo Sunucuyu durdurmak için Ctrl+C tuşlarına basın.
echo.

"C:\Program Files\nodejs\npm.cmd" run dev

:: Hata durumunda
if %errorlevel% neq 0 (
    echo.
    echo [HATA] Sunucu başlatılamadı!
    echo.
    pause
    exit /b 1
)
