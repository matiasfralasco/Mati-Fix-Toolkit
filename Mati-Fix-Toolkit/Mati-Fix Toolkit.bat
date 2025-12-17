@echo off
chcp 65001 >nul
cd /d "%~dp0"
title MATI-FIX TOOLKIT MENU
color 0A
mode con: cols=100 lines=35

:: ================== ADMIN CHECK ==================
net session >nul 2>&1
if not %errorlevel%==0 (
    echo.
    echo [ERROR] Este programa debe ejecutarse como ADMINISTRADOR.
    echo.
    pause
    exit
)

:: ================== MENU PRINCIPAL ==================
:MENU
cls
echo.
echo   ███╗   ███╗ █████╗ ████████╗██╗      ███████╗██╗██╗  ██╗
echo   ████╗ ████║██╔══██╗╚══██╔══╝██║      ██╔════╝██║╚██╗██╔╝
echo   ██╔████╔██║███████║   ██║   ██║█████╗█████╗  ██║ ╚███╔╝
echo   ██║╚██╔╝██║██╔══██║   ██║   ██║╚════╝██╔══╝  ██║ ██╔██╗
echo   ██║ ╚═╝ ██║██║  ██║   ██║   ██║      ██║     ██║██╔╝ ██╗
echo   ╚═╝     ╚═╝╚═╝  ╚═╝   ╚═╝   ╚═╝      ╚═╝     ╚═╝╚═╝  ╚═╝
echo.
echo ============================================================
echo                     MATI-FIX TOOLKIT MENU
echo ============================================================
echo.
echo  [1] SYSTEM INFORMATION
echo  [2] QUICK REPAIR
echo  [3] PRIVACY CLEAN
echo  [4] OPTIMIZADOR DE SERVICIOS
echo  [5] ACTIVADOR WINDOWS - OFFICE
echo  [6] WIN UTIL
echo  [7] OPTIMIZADOR COMPLETO
echo.
echo  [0] Salir
echo.
echo ============================================================
echo.

choice /c 12345670 /n /m "Seleccione una opcion: "
set opt=%errorlevel%

:: ================== LLAMADAS A SCRIPTS ==================
if %opt%==1 start "" "%~dp0SystemInfo.bat"
if %opt%==2 start "" "%~dp0QuickRepair.bat"
if %opt%==3 start "" "%~dp0PrivacyClean.bat"
if %opt%==4 start "" "%~dp0ServicesOptimizer.bat"
if %opt%==5 start "" "%~dp0ACTIVADOR.bat"
if %opt%==6 start "" "%~dp0WinUtil.bat"
if %opt%==7 start "" "%~dp0Optimize_Stable_v1.0.1.bat"
if %opt%==8 goto EXIT

:: ================== VOLVER AL MENU ==================
goto MENU

:: ================== SUBMENU EXIT ==================
:EXIT
cls
echo ============================================================
echo                Gracias por utilizar MATI-FIX TOOLKIT
echo ============================================================
echo.
echo Autor      : Matias Fralasco
echo Instagram  : @mati_fix.ok
echo WhatsApp   : 3704308924
echo Version    : v1.0.1
echo Año        : 2025
echo.
echo ============================================================
echo Presione ENTER para salir...
pause >nul
exit
