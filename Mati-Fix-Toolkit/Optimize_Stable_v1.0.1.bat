@echo off
chcp 65001 >nul
cd /d "%~dp0"
title MATI-FIX OPTIMIZER TOOL
color 0A
mode con: cols=90 lines=32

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
echo.
echo              MATI-FIX OPTIMIZER TOOL
echo.
echo              Version : v1.0.1
echo              Tipo    : Herramienta de Mantenimiento de Windows
echo              Autor   : Matias Fralasco
echo              Año     : 2025
echo.
echo              Instagram : @mati_fix.ok
echo              WhatsApp  : 3704308924
echo.
echo ============================================================
echo.
echo        Presione ENTER para continuar...
pause >nul

:: ================== ADMIN CHECK ==================
cls
net session >nul 2>&1
if not %errorlevel%==0 (
    echo.
    echo [ERROR] Esta herramienta requiere permisos de ADMINISTRADOR.
    echo [INFO ] Cierre la ventana y ejecútela nuevamente como administrador.
    echo.
    pause
    exit
)

:: ================== MENU ==================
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
echo        MATI-FIX OPTIMIZER TOOL - MENU PRINCIPAL
echo ============================================================
echo.
echo  [1] Limpieza de archivos temporales del usuario
echo  [2] Limpieza de archivos temporales del sistema
echo  [3] Limpieza de cache Prefetch
echo  [4] Eliminación de residuos de Windows Update
echo  [5] Optimización de red (reinicio de DNS)
echo  [6] Vaciado de la Papelera de Reciclaje
echo  [7] Limpieza COMPLETA del sistema (recomendada)
echo.
echo  [0] Salir
echo.
echo ============================================================
echo  Instagram : @mati_fix.ok
echo  WhatsApp  : 3704308924
echo ============================================================
echo.

choice /c 12345670 /n /m "Seleccione una opción: "
set opt=%errorlevel%

if %opt%==1 goto TEMP_USER
if %opt%==2 goto TEMP_WIN
if %opt%==3 goto PREFETCH
if %opt%==4 goto UPDATE
if %opt%==5 goto RED
if %opt%==6 goto RECYCLE
if %opt%==7 goto FULL_CLEAN
if %opt%==8 goto EXIT

:: ================== OPCIONES ==================

:TEMP_USER
cls
echo [INFO] Iniciando limpieza de temporales del usuario...
echo.

powershell -NoProfile -Command ^
"$c = (Get-ChildItem $env:TEMP -Recurse -Force -ErrorAction SilentlyContinue).Count; ^
Remove-Item $env:TEMP\* -Recurse -Force -ErrorAction SilentlyContinue; ^
Write-Host 'Archivos eliminados:' $c"

echo.
echo [OK] Limpieza de temporales del usuario finalizada correctamente.
goto BACK

:TEMP_WIN
cls
echo [INFO] Iniciando limpieza de temporales del sistema...
powershell -NoProfile -Command ^
"$c = (Get-ChildItem 'C:\Windows\Temp' -Recurse -Force -ErrorAction SilentlyContinue).Count; ^
Remove-Item 'C:\Windows\Temp\*' -Recurse -Force -ErrorAction SilentlyContinue; ^
Write-Host 'Archivos eliminados:' $c"
echo.
echo [OK] Limpieza de temporales del sistema completada.
goto BACK

:PREFETCH
cls
echo [INFO] Limpiando cache Prefetch...
powershell -NoProfile -Command ^
"$c = (Get-ChildItem 'C:\Windows\Prefetch' -Force -ErrorAction SilentlyContinue).Count; ^
Remove-Item 'C:\Windows\Prefetch\*' -Force -ErrorAction SilentlyContinue; ^
Write-Host 'Archivos eliminados:' $c"
echo.
echo [OK] Cache Prefetch limpiada correctamente.
goto BACK

:UPDATE
cls
echo [INFO] Eliminando archivos residuales de Windows Update...
powershell -NoProfile -Command ^
"$c = (Get-ChildItem 'C:\Windows\SoftwareDistribution\Download' -Recurse -Force -ErrorAction SilentlyContinue).Count; ^
Remove-Item 'C:\Windows\SoftwareDistribution\Download\*' -Recurse -Force -ErrorAction SilentlyContinue; ^
Write-Host 'Archivos eliminados:' $c"
echo.
echo [OK] Residuos de Windows Update eliminados.
goto BACK

:RED
cls
echo [INFO] Reiniciando la caché DNS del sistema...
ipconfig /flushdns >nul
echo.
echo [OK] Caché DNS reiniciada correctamente.
goto BACK

:RECYCLE
cls
echo [ADVERTENCIA] Esta acción eliminará definitivamente los archivos de la Papelera.
echo.
pause
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue"
echo.
echo [OK] Papelera de Reciclaje vaciada correctamente.
goto BACK

:FULL_CLEAN
cls
echo [ADVERTENCIA] Se iniciará una limpieza completa del sistema.
echo Esta operación puede demorar algunos minutos.
echo.
pause

powershell -NoProfile -Command "$tf=0;$ts=0;$paths=@($env:TEMP,'C:\Windows\Temp','C:\Windows\Prefetch','C:\Windows\SoftwareDistribution\Download');foreach($p in $paths){if(Test-Path $p){$items=Get-ChildItem $p -Recurse -Force -ErrorAction SilentlyContinue;$tf+=$items.Count;$ts+=($items|Measure-Object Length -Sum).Sum;Remove-Item $p\* -Recurse -Force -ErrorAction SilentlyContinue}};Clear-RecycleBin -Force -ErrorAction SilentlyContinue;$mb=[math]::Round($ts/1MB,2);Write-Host 'Archivos eliminados:' $tf;Write-Host 'Espacio liberado:' $mb 'MB'"

echo.
echo [OK] LIMPIEZA COMPLETA FINALIZADA.
goto BACK

:BACK
echo.
echo Presione ENTER para volver al menú principal...
pause >nul
goto MENU

:EXIT
cls
echo Gracias por utilizar MATI-FIX OPTIMIZER TOOL
echo.
echo Instagram : @mati_fix.ok
echo WhatsApp  : 3704308924
echo.
pause
exit
