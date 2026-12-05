@echo off
chcp 65001 >nul
title QLVA - Kiem tra an toan truoc khi lam viec
cd /d "%~dp0"
setlocal enabledelayedexpansion

REM ============================================================
REM  Cong cu 1-click: kiem tra GitHub truoc khi lam gi tiep.
REM  - Co ban MOI HON tren GitHub -> lay ve (git pull) an toan,
REM    tu cat thay doi dang lam (neu co) sang mot ben roi dan lai.
REM  - May nay va GitHub RE NHANH khac nhau (xung dot) -> CANH BAO,
REM    KHONG tu gop, de nguyen cho Claude Code xu ly.
REM  - Co the double-click chay rieng (chi kiem tra, khong deploy
REM    gi ca), hoac duoc deploy.bat / mo_qlva.bat tu goi truoc.
REM
REM  Ma ket qua (de deploy.bat/mo_qlva.bat biet co nen tiep tuc):
REM    0 = an toan, tiep tuc duoc
REM    1 = CO VAN DE (xung dot) - KHONG nen lam viec rui ro (deploy)
REM    2 = khong vao duoc mang - tiep tuc voi du lieu hien co tren may
REM ============================================================

set RESULT=0

echo ============================================
echo  QLVA - Kiem tra ban tren GitHub
echo ============================================
echo.

for /f %%b in ('git rev-parse --abbrev-ref HEAD 2^>nul') do set CURBRANCH=%%b
if not "%CURBRANCH%"=="main" (
    echo   LUU Y: may nay dang o nhanh "%CURBRANCH%", khong phai "main".
    echo   Bo qua kiem tra ^(cong cu nay chi kiem tra nhanh "main"^).
    goto ketthuc
)

echo   Dang lien he GitHub...
git fetch origin main >nul 2>&1
if errorlevel 1 (
    echo   CANH BAO: khong ket noi duoc GitHub ^(kiem tra mang, hoac Git chua cai^).
    echo   Van tiep tuc duoc voi du lieu hien co tren may, nhung chua chac
    echo   la ban moi nhat.
    set RESULT=2
    goto ketthuc
)

for /f %%i in ('git rev-parse HEAD') do set LOCALREF=%%i
for /f %%i in ('git rev-parse origin/main') do set REMOTEREF=%%i
for /f %%i in ('git merge-base HEAD origin/main') do set BASEREF=%%i

if "%LOCALREF%"=="%REMOTEREF%" (
    echo   Da la ban moi nhat, khong co gi de cap nhat.
    goto ketthuc
)

if "%LOCALREF%"=="%BASEREF%" (
    echo   Tren GitHub co ban MOI HON may nay. Nhung thay doi moi:
    echo   ----------------------------------------------
    git log --oneline HEAD..origin/main
    echo   ----------------------------------------------
    echo.
    call :laybanmoi
    set RESULT=!errorlevel!
    goto ketthuc
)

if "%REMOTEREF%"=="%BASEREF%" (
    echo   LUU Y: may nay dang co thay doi CHUA DUA LEN GitHub ^(chua push^).
    echo   Khong anh huong gi den viec tiep tuc - chi nho push len sau de
    echo   khong mat thay doi nay.
    goto ketthuc
)

echo.
echo   ============================================================
echo   CANH BAO QUAN TRONG: May nay va ban tren GitHub DA RE NHANH
echo   KHAC NHAU ^(co nguoi/may khac vua sua cung luc^). KHONG tu
echo   dong gop de tranh mat du lieu.
echo   HAY mo Claude Code va bao lai de duoc kiem tra/gop truoc khi
echo   lam tiep ^(dac biet la truoc khi Deploy^).
echo   ============================================================
set RESULT=1
goto ketthuc

:laybanmoi
git status --porcelain > "%TEMP%\qlva_status_check.txt" 2>nul
set SIZE=0
for %%A in ("%TEMP%\qlva_status_check.txt") do set SIZE=%%~zA
del "%TEMP%\qlva_status_check.txt" >nul 2>&1

if not "%SIZE%"=="0" (
    echo   May nay dang co thay doi chua luu - tam cat sang mot ben de lay
    echo   ban moi, roi dan lai ngay sau do...
    git stash push -u -m "auto_an_toan" >nul 2>&1
    git pull --ff-only
    if errorlevel 1 (
        echo   CANH BAO: lay ban moi bi loi. Thay doi cu van con trong "git stash".
        exit /b 1
    )
    git stash pop
    if errorlevel 1 (
        echo.
        echo   CANH BAO: dan lai thay doi cu bi XUNG DOT voi ban vua lay ve.
        echo   Thay doi cu VAN CON ^(xem bang lenh "git stash list"^), chua mat -
        echo   hay mo Claude Code va bao lai de duoc xu ly tiep, KHONG tu sua.
        echo.
        exit /b 1
    )
    echo   Da lay ban moi va dan lai thay doi cua ban xong, khong xung dot gi.
    exit /b 0
) else (
    git pull --ff-only
    if errorlevel 1 (
        echo   CANH BAO: lay ban moi bi loi.
        exit /b 1
    )
    echo   Da lay ban moi xong.
    exit /b 0
)

:ketthuc
if "%~1"=="" (
    echo.
    echo ============================================
    if "%RESULT%"=="0" echo  Xong - an toan, co the tiep tuc.
    if "%RESULT%"=="1" echo  CO VAN DE - xem canh bao o tren truoc khi lam gi tiep.
    if "%RESULT%"=="2" echo  Khong kiem tra duoc mang - tiep tuc voi du lieu hien co.
    echo ============================================
    pause
)
exit /b %RESULT%
