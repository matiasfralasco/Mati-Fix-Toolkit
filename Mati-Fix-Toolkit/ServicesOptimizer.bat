@echo off
chcp 65001 >nul
cd /d "%~dp0"
title MATI-FIX SERVICES OPTIMIZER
color 0A
mode con: cols=100 lines=35

:: ================== SPLASH ==================
cls
echo.
echo ============================================================
echo.
echo      ███╗   ███╗ █████╗ ████████╗██╗       ███████╗ ██╗ ██╗  ██╗
echo      ████╗ ████║██╔══██╗╚══██╔══╝██║       ██╔════╝ ██║ ╚██╗██╔╝
echo      ██╔████╔██║███████║   ██║   ██║ █████╗  █████╗  ██║  ╚███╔╝
echo      ██║╚██╔╝██║██╔══██║   ██║   ██║ ╚════╝  ██╔══╝  ██║  ██╔██╗
echo      ██║ ╚═╝ ██║██║  ██║   ██║   ██║       ██║      ██║ ██╔╝ ██╗
echo      ╚═╝     ╚═╝╚═╝  ╚═╝   ╚═╝   ╚═╝       ╚═╝      ╚═╝ ╚═╝  ╚═╝
echo.
echo ============================================================
echo.
echo              MATI-FIX SERVICES OPTIMIZER
echo.
echo              Version : v1.0.0
echo              Tipo    : Optimización de Servicios de Windows
echo              Autor   : Matias Fralasco
echo              Año     : 2025
echo.
echo              Instagram : @mati_fix.ok
echo              WhatsApp  : 3704308924
echo.
echo ============================================================
echo.
echo        Presione ENTER para iniciar la herramienta...
pause >nul

:: ================== ADMIN CHECK ==================
cls
net session >nul 2>&1
if not %errorlevel%==0 (
    echo.
    echo [ERROR] Este programa requiere permisos de ADMINISTRADOR.
    echo.
    pause
    exit
)

:: ================== MENU PRINCIPAL ==================
:MENU
cls
echo.
echo ============================================================
echo                  MATI-FIX SERVICES OPTIMIZER
echo ============================================================
echo.
echo  [1] Windows 10 - PC de escritorio
echo  [2] Windows 11 - PC de escritorio
echo  [3] Windows 10 - Notebook
echo  [4] Windows 11 - Notebook
echo.
echo  [0] Salir
echo.
echo ============================================================
echo.

choice /c 12340 /n /m "Seleccione una opción: "
set opt=%errorlevel%

if %opt%==1 goto WIN10_PC
if %opt%==2 goto WIN11_PC
if %opt%==3 goto WIN10_NOTEBOOK
if %opt%==4 goto WIN11_NOTEBOOK
if %opt%==5 goto EXIT

:: ================== OPCIONES ==================

:WIN10_PC
cls
echo [INFO] Ajustando servicios recomendados para Windows 10 (PC)...
echo.
call :OPTIMIZE_SERVICES "WIN10_PC"
goto BACK

:WIN11_PC
cls
echo [INFO] Ajustando servicios recomendados para Windows 11 (PC)...
echo.
call :OPTIMIZE_SERVICES "WIN11_PC"
goto BACK

:WIN10_NOTEBOOK
cls
echo [INFO] Ajustando servicios recomendados para Windows 10 (Notebook)...
echo.
call :OPTIMIZE_SERVICES "WIN10_NOTEBOOK"
goto BACK

:WIN11_NOTEBOOK
cls
echo [INFO] Ajustando servicios recomendados para Windows 11 (Notebook)...
echo.
call :OPTIMIZE_SERVICES "WIN11_NOTEBOOK"
goto BACK

:: ================== FUNCION DE OPTIMIZACION ==================
:OPTIMIZE_SERVICES
set profile=%~1

echo ============================================================
echo Perfil: %profile%
echo ============================================================

:: --- Windows 10 PC ---
if "%profile%"=="WIN10_PC" (
    echo [*] Deshabilitando servicios innecesarios...
    sc config "DiagTrack" start= disabled
    sc config "dmwappushservice" start= disabled
    sc config "MapsBroker" start= disabled
    sc config "WMPNetworkSvc" start= disabled
    sc config "RetailDemo" start= disabled
    echo [OK] Servicios optimizados para Windows 10 PC.
)

:: --- Windows 11 PC ---
if "%profile%"=="WIN11_PC" (
    echo [*] Deshabilitando servicios innecesarios...
    sc config "DiagTrack" start= disabled
    sc config "dmwappushservice" start= disabled
    sc config "MapsBroker" start= disabled
    sc config "WMPNetworkSvc" start= disabled
    sc config "RetailDemo" start= disabled
    sc config "lfsvc" start= disabled
    echo [OK] Servicios optimizados para Windows 11 PC.
)

:: --- Windows 10 Notebook ---
if "%profile%"=="WIN10_NOTEBOOK" (
    echo [*] Ajustando servicios para mejorar rendimiento y batería...
    sc config "DiagTrack" start= disabled
    sc config "dmwappushservice" start= disabled
    sc config "MapsBroker" start= disabled
    sc config "WMPNetworkSvc" start= disabled
    sc config "RetailDemo" start= disabled
    sc config "SysMain" start= manual
    sc config "WindowsSearch" start= manual
    echo [OK] Servicios optimizados para Windows 10 Notebook.
)

:: --- Windows 11 Notebook ---
if "%profile%"=="WIN11_NOTEBOOK" (
    echo [*] Ajustando servicios para mejorar rendimiento y batería...
    sc config "DiagTrack" start= disabled
    sc config "dmwappushservice" start= disabled
    sc config "MapsBroker" start= disabled
    sc config "WMPNetworkSvc" start= disabled
    sc config "RetailDemo" start= disabled
    sc config "lfsvc" start= disabled
    sc config "SysMain" start= manual
    sc config "WindowsSearch" start= manual
    echo [OK] Servicios optimizados para Windows 11 Notebook.
)

echo ============================================================
pause
goto :eof

:: ================== VOLVER AL MENU ==================
:BACK
echo.
echo Presione ENTER para volver al menu principal...
pause >nul
goto MENU

:: ================== SALIR ==================
:EXIT
cls
echo ============================================================
echo            Gracias por utilizar MATI-FIX SERVICES OPTIMIZER
echo ============================================================
echo.
echo Instagram : @mati_fix.ok
echo WhatsApp  : 3704308924
echo.
pause
exit
