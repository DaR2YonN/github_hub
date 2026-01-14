@echo off
title Git Hub - Proje Analiz Merkezi
color 0A

echo.
echo ================================================
echo           GIT HUB - PROJE ANALIZ MERKEZI
echo ================================================
echo.

REM Kullanıcıdan proje yolu al
set /p PROJECT_PATH="Proje dizin yolunu girin (veya Enter ile mevcut dizin): "

REM Eğer boş bırakılmışsa mevcut dizini kullan
if "%PROJECT_PATH%"=="" set PROJECT_PATH=%cd%

echo.
echo [1/3] Proje yolu kontrol ediliyor: %PROJECT_PATH%

REM Dizinin var olup olmadığını kontrol et
if not exist "%PROJECT_PATH%" (
    echo HATA: Belirtilen dizin bulunamadi!
    pause
    exit /b 1
)

REM Git repository olup olmadığını kontrol et
if not exist "%PROJECT_PATH%\.git" (
    echo HATA: Bu dizin bir Git repository degil!
    pause
    exit /b 1
)

echo [2/3] Git repository tespit edildi ✓

REM Python server'ı başlat
echo [3/3] Web arayüzü başlatılıyor...
cd /d "%~dp0"

REM Proje yolunu environment variable olarak ayarla
set GIT_PROJECT_PATH=%PROJECT_PATH%

echo.
echo ================================================
echo   INSTANCE BILGILERI
echo ================================================
echo   Proje: %PROJECT_PATH%
echo   Port: Otomatik seçilecek (5555-5600 arası)
echo   Web arayüzü otomatik açılacak
echo ================================================
echo.

REM Python server'ı başlat
python app.py

pause
