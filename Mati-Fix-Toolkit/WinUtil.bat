@echo off
ECHO ==========================================================
ECHO  Ejecutando la Utilidad de Windows de Chris Titus Tech
ECHO  Esto abrirá una ventana de PowerShell con permisos de Admin.
ECHO  (Necesitaras aceptar la ventana de UAC)
ECHO ==========================================================

:: La siguiente linea ejecuta PowerShell con la politica de ejecucion Bypass
:: y ejecuta el comando de descarga y ejecucion del script WinUtil.
powershell -ExecutionPolicy Bypass -Command "irm christitus.com/win | iex"

pause