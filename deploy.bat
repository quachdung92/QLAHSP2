@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"
title QLVA - Cap nhat va Deploy

echo ============================================
echo   QLVA - Dong bo va Deploy len Firebase Hosting
echo ============================================
echo.

call "%~dp0kiem_tra_an_toan.bat" goi-tu-deploy
if errorlevel 1 (
    echo.
    echo   DA HUY: khong deploy gi ca vi phat hien van de o tren ^(xem canh bao^).
    echo.
    pause
    goto end
)

echo.
echo   1. Chi deploy TEST       (qlahs-sup.web.app - thu truoc khi len thiet)
echo   2. Chi deploy PRODUCTION (qlahsp2.web.app  - DU LIEU THAT, 4 can bo dang dung)
echo   3. Deploy CA HAI (test truoc, production sau)
echo   0. Huy, khong deploy gi
echo.
set /p chon="Chon (1/2/3/0): "

if "%chon%"=="1" goto sup
if "%chon%"=="2" goto prod
if "%chon%"=="3" goto both
goto end

:sup
echo.
echo Dang dong bo qlahs-sup.html va deploy len TEST (qlahs-sup.web.app)...
if not exist public-sup mkdir public-sup
copy /Y qlahs-sup.html public-sup\index.html >nul
call firebase deploy --only hosting:sup --project test
goto end

:prod
echo.
echo CANH BAO: Ban sap deploy len PRODUCTION - du lieu that, moi nguoi dang dung.
set /p xn="Go YES roi Enter de xac nhan: "
if not "%xn%"=="YES" (
  echo Da huy, khong deploy gi ca.
  goto end
)
echo Dang dong bo qlahs-sup.html va deploy len PRODUCTION (qlahsp2.web.app)...
if not exist public-prod mkdir public-prod
copy /Y qlahs-sup.html public-prod\index.html >nul
call firebase deploy --only hosting:prod --project prod
goto end

:both
echo.
echo Dang dong bo qlahs-sup.html va deploy len TEST (qlahs-sup.web.app)...
if not exist public-sup mkdir public-sup
copy /Y qlahs-sup.html public-sup\index.html >nul
call firebase deploy --only hosting:sup --project test
echo.
echo CANH BAO: Chuan bi deploy len PRODUCTION - du lieu that, moi nguoi dang dung.
set /p xn="Go YES roi Enter de xac nhan: "
if not "%xn%"=="YES" (
  echo Da huy deploy PRODUCTION. TEST da deploy xong o tren.
  goto end
)
echo Dang dong bo qlahs-sup.html va deploy len PRODUCTION (qlahsp2.web.app)...
if not exist public-prod mkdir public-prod
copy /Y qlahs-sup.html public-prod\index.html >nul
call firebase deploy --only hosting:prod --project prod
goto end

:end
echo.
pause
