@echo off
chcp 65001 >nul
cd /d "%~dp0"
title MATI-FIX PRIVACY CLEAN
color 0B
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
echo                 MATI-FIX PRIVACY CLEAN
echo ============================================================
echo.
echo Esta herramienta limpiará rastros básicos de actividad.
echo.
echo Incluirá:
echo  • Historial de ejecución
echo  • Archivos recientes (MRU)
echo  • Historial de búsquedas
echo  • Logs básicos del sistema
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

:: ================== LIMPIEZA DE PRIVACIDAD ==================
cls
echo ============================================================
echo             LIMPIEZA DE RASTROS DEL SISTEMA
echo ============================================================
echo.

:: --- Historial de ejecución ---
echo [*] Limpiando historial de ejecución (Run History)...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /f >nul 2>&1
echo [OK] Historial de ejecución eliminado.
echo.

:: --- Archivos recientes (MRU) ---
echo [*] Limpiando lista de archivos recientes...
del /q "%APPDATA%\Microsoft\Windows\Recent\*" >nul 2>&1
echo [OK] Archivos recientes eliminados.
echo.

:: --- Historial de búsquedas ---
echo [*] Limpiando historial de búsquedas en el Explorador...
del /q "%APPDATA%\Microsoft\Windows\Recent\AutomaticDestinations\*" >nul 2>&1
del /q "%APPDATA%\Microsoft\Windows\Recent\CustomDestinations\*" >nul 2>&1
echo [OK] Historial de búsquedas eliminado.
echo.

:: --- Logs básicos ---
echo [*] Limpiando logs temporales y básicos del sistema...
del /q "%TEMP%\*" /s >nul 2>&1
echo [OK] Logs temporales eliminados.
echo.

:: ================== FIN ==================
echo ============================================================
echo                  PRIVACY CLEAN FINALIZADO
echo ============================================================
echo.
echo Se han limpiado rastros básicos del sistema.
echo.
echo Presione ENTER para salir...
pause >nul
exit
