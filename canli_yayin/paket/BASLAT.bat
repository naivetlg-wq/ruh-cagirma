@echo off
chcp 65001 >nul
title Ruh Cagirma - Canli Yayin
cd /d "%~dp0"
echo.
echo   RUH CAGIRMA - CANLI YAYIN
echo   1) Kontrol programi aciliyor (yonetim paneli tarayicida acilacak)
start "Ruh Cagirma Kontrol" "Kontrol\RuhCagirmaKontrol.exe"
timeout /t 4 /nobreak >nul
echo   2) Oyun aciliyor (canli yayin modu)
start "" "Oyun\RuhCagirma.exe" --canli
echo.
echo   Hazir. Bu pencereyi kapatabilirsin.
timeout /t 5 >nul
exit
