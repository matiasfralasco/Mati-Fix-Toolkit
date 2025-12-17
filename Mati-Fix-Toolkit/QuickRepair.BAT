@echo off
chcp 65001 >nul
cd /d "%~dp0"
title MATI-FIX QUICK REPAIR
color 0E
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
echo      ╚═╝     ╚═╝╚═╝  ╚═╝    ╚═╝    ╚═╝       ╚═╝      ╚═╝ ╚═╝  ╚═╝
echo.
echo ============================================================
echo.
echo                 MATI-FIX QUICK REPAIR
echo ============================================================
echo.
echo Reparaciones livianas de Windows.
echo Esta herramienta revisa la salud del sistema y realiza
echo reparaciones automatizadas.
echo.
echo Incluirá:
echo  • sfc /scannow
echo  • DISM /Online /Cleanup-Image /RestoreHealth
echo  • Check disco (solo aviso)
echo.
echo ⚠️  ADVERTENCIA: Se recomienda cerrar todos los programas antes de continuar.
echo.
pause

:: ================== ADMIN CHECK ==================
cls
net session >nul 2>&1
if not %errorlevel%==0 (
    echo.
    echo [ERROR] Ejecutar como ADMINISTRADOR.
    pause
    exit
)

:: ================== SFC / SCANNOW ==================
cls
echo ============================================================
echo             EJECUTANDO SFC /SCANNOW
echo ============================================================
echo.
echo Esto verificará y reparará archivos de sistema corruptos.
echo.
set /p confirm="Desea continuar con SFC /SCANNOW? (S/N): "
if /i "%confirm%"=="S" (
    echo Ejecutando SFC...
    sfc /scannow
) else (
    echo Se ha saltado SFC /SCANNOW.
)
echo.
pause

:: ================== DISM ==================
cls
echo ============================================================
echo     EJECUTANDO DISM /Online /Cleanup-Image /RestoreHealth
echo ============================================================
echo.
echo Esto revisará la imagen de Windows y reparará problemas.
echo.
set /p confirm="Desea continuar con DISM? (S/N): "
if /i "%confirm%"=="S" (
    echo Ejecutando DISM...
    DISM /Online /Cleanup-Image /RestoreHealth
) else (
    echo Se ha saltado DISM.
)
echo.
pause

:: ================== CHECK DISK ==================
cls
echo ============================================================
echo                 CHECK DISK (solo aviso)
echo ============================================================
echo.
echo Este chequeo revisará errores en los discos, no realizará cambios.
echo.
echo Listando unidades disponibles...
wmic logicaldisk get name, description, filesystem, size, freespace
echo.
echo Para un check completo de disco use CHKDSK manualmente si es necesario.
echo.
pause

:: ================== FIN ==================
cls
echo ============================================================
echo                QUICK REPAIR FINALIZADO
echo ============================================================
echo.
echo Recuerde revisar los logs de SFC y DISM para detalles.
echo.
echo Presione ENTER para salir...
pause >nul
exit
