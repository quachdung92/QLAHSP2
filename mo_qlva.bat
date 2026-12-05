@echo off
chcp 65001 >nul
title QLVA - Claude Code

REM Tu dong nhan dung thu muc chua file .bat nay (bat buoc dat file .bat
REM ngay trong thu muc QLAHSP2, ngang hang voi qlahs-sup.html)
cd /d "%~dp0"

echo ============================================
echo  Thu muc lam viec: %cd%
echo ============================================
echo.

echo [1/2] Dang kiem tra va lay ban moi nhat tu GitHub...
call "%~dp0kiem_tra_an_toan.bat" goi-tu-mo-qlva
if errorlevel 1 (
    echo.
    echo CANH BAO: xem ky thong bao o tren - co the can bao Claude Code
    echo biet va xu ly truoc khi lam viec tiep.
    echo.
)

echo.
echo [2/2] Dang khoi dong Claude Code...
echo.
claude "/init"

echo.
echo ============================================
echo  Claude Code da dong. Nhan phim bat ky de thoat.
echo ============================================
pause >nul
