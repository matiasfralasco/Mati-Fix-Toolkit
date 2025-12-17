@echo off
chcp 65001 >nul
cd /d "%~dp0"
title MATI-FIX SYSTEM INFORMATION
color 1F
mode con: cols=90 lines=35

:: ================== HEADER ==================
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
echo              MATI-FIX - SYSTEM INFORMATION
echo ============================================================
echo.
echo Esta herramienta muestra informacion detallada del sistema.
echo No realiza cambios ni modificaciones en el equipo.
echo.
echo Presione ENTER para continuar...
pause >nul

:: ================== SYSTEM INFO ==================
cls
echo ============================================================
echo                   INFORMACION DEL SISTEMA
echo ============================================================
echo.

:: --- Basic System ---
powershell -NoProfile -Command "$os=Get-CimInstance Win32_OperatingSystem;$cs=Get-CimInstance Win32_ComputerSystem;$uptime=(Get-Date)-$os.LastBootUpTime;Write-Host 'Equipo        : ' $cs.Name;Write-Host 'Usuario       : ' $env:USERNAME;Write-Host 'Sistema       : ' $os.Caption '(' $os.OSArchitecture ')';Write-Host ('Uptime        : {0} dias {1} horas' -f $uptime.Days,$uptime.Hours)"

echo.
echo -------------------- HARDWARE --------------------
powershell -NoProfile -Command "$cpu=Get-CimInstance Win32_Processor|Select-Object -First 1;$ramTotal=[math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB,2);$ramFree=[math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB,2);Write-Host 'CPU           : ' $cpu.Name;Write-Host 'RAM Total     : ' $ramTotal 'GB';Write-Host 'RAM Disponible: ' $ramFree 'GB'"

echo.
echo -------------------- PLACA MADRE --------------------
powershell -NoProfile -Command "$mb=Get-CimInstance Win32_BaseBoard;$bios=Get-CimInstance Win32_BIOS;Write-Host 'Motherboard   : ' $mb.Manufacturer $mb.Product;Write-Host 'BIOS          : ' $bios.SMBIOSBIOSVersion"

echo.
echo -------------------- GRAFICOS --------------------
powershell -NoProfile -Command "$gpu=Get-CimInstance Win32_VideoController|Select-Object -First 1;Write-Host 'GPU           : ' $gpu.Name"

echo.
echo -------------------- ALMACENAMIENTO --------------------
powershell -NoProfile -Command "Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3'|ForEach-Object{$total=[math]::Round($_.Size/1GB,2);$free=[math]::Round($_.FreeSpace/1GB,2);Write-Host 'Unidad ' $_.DeviceID;Write-Host '  Total : ' $total 'GB';Write-Host '  Libre : ' $free 'GB'}"

echo.
echo -------------------- RED --------------------
powershell -NoProfile -Command "$net=Get-CimInstance Win32_NetworkAdapterConfiguration|Where-Object {$_.IPAddress -ne $null}|Select-Object -First 1;if($net){Write-Host 'Adaptador     : ' $net.Description;Write-Host 'IP Local      : ' $net.IPAddress[0]}else{Write-Host 'Adaptador     : No detectado'}"

echo.
echo ============================================================
echo        Fin del informe - MATI-FIX SYSTEM INFORMATION
echo ============================================================
echo.
echo Presione ENTER para salir...
pause >nul
exit
