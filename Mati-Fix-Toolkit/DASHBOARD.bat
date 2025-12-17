@echo off
chcp 65001 >nul
cd /d "%~dp0"
title MATI-FIX SYSTEM DASHBOARD
color 0A
mode con: cols=100 lines=35
setlocal enabledelayedexpansion

:: ================== SPLASH ==================
cls
echo.
echo ============================================================
echo.
echo      ███╗   ███╗  █████╗  ████████╗ ██╗       ███████╗ ██╗ ██╗  ██╗
echo      ████╗ ████║ ██╔══██╗ ╚══██╔══╝ ██║       ██╔════╝ ██║ ╚██╗██╔╝
echo      ██╔████╔██║ ███████║    ██║    ██║ █████╗█████╗   ██║  ╚███╔╝
echo      ██║╚██╔╝██║ ██╔══██║    ██║    ██║ ╚════╝██╔══╝   ██║  ██╔██╗
echo      ██║ ╚═╝ ██║ ██║  ██║    ██║    ██║       ██║      ██║ ██╔╝ ██╗
echo      ╚═╝     ╚═╝ ╚═╝  ╚═╝    ╚═╝    ╚═╝       ╚═╝      ╚═╝ ╚═╝  ╚═╝
echo.
echo ============================================================
echo                MATI-FIX SYSTEM DASHBOARD
echo ============================================================
echo.
echo Autor     : Matias Fralasco
echo Instagram : https://www.instagram.com/mati_fix.ok
echo WhatsApp  : https://wa.me/3704308924
echo Version   : v1.0.1
echo.
echo Presione ENTER para continuar...
pause >nul

:LOOP
cls
echo ============================================================
echo                INFORMACION DEL SISTEMA
echo ============================================================
echo.

:: --- CPU ---
for /f "skip=1 tokens=*" %%a in ('wmic cpu get name') do (
    set "line=%%a"
    if not "!line!"=="" set "CPUName=!line!"
)
echo CPU: !CPUName!

:: --- RAM ---
for /f "skip=1 tokens=*" %%a in ('wmic computersystem get TotalPhysicalMemory') do (
    set "line=%%a"
    if not "!line!"=="" set "TotalMem=!line!"
)
for /f "skip=1 tokens=*" %%a in ('wmic OS get FreePhysicalMemory') do (
    set "line=%%a"
    if not "!line!"=="" set "FreeMem=%%a"
)
if "!TotalMem!"=="" set TotalMem=1
if "!FreeMem!"=="" set FreeMem=1
set /a UsedMem=(TotalMem/1024/1024)-(FreeMem/1024)
set /a TotalMemMB=TotalMem/1024/1024
set /a FreeMemMB=FreeMem/1024
if !TotalMemMB! EQU 0 set TotalMemMB=1
if !UsedMem! LSS 0 set UsedMem=0
echo RAM: !UsedMem! MB / !TotalMemMB! MB
call :DrawBar !UsedMem! !TotalMemMB!

:: --- Disco C ---
for /f "skip=1 tokens=*" %%a in ('wmic logicaldisk where "DeviceID='C:'" get size') do (
    set "line=%%a"
    if not "!line!"=="" set "DiskTotal=%%a"
)
for /f "skip=1 tokens=*" %%a in ('wmic logicaldisk where "DeviceID='C:'" get freespace') do (
    set "line=%%a"
    if not "!line!"=="" set "DiskFree=%%a"
)
if "!DiskTotal!"=="" set DiskTotal=1
if "!DiskFree!"=="" set DiskFree=0
set /a DiskUsed=(DiskTotal-DiskFree)/1024/1024/1024
set /a DiskTotalGB=DiskTotal/1024/1024/1024
if !DiskTotalGB! EQU 0 set DiskTotalGB=1
echo Disco C: !DiskUsed! GB / !DiskTotalGB! GB
call :DrawBar !DiskUsed! !DiskTotalGB!

echo.
echo Presione CTRL+C para salir o espere 5 segundos para refrescar...
timeout /t 5 >nul
goto LOOP

:DrawBar
set Used=%1
set Total=%2
if !Total! EQU 0 set Total=1
set /a Percent=(Used*100)/Total
if !Percent! GTR 100 set Percent=100
set Bar=
set /a Bars=(Percent/2)
for /l %%i in (1,1,!Bars!) do set Bar=!Bar!█
for /l %%i in (!Bars!,1,50) do set Bar=!Bar!░
echo Uso: !Bar! ^| !Percent!%%
goto :eof
