@echo off
setlocal
title Cursores de Jairo
cd /d "%~dp0"
set "DEST=%LOCALAPPDATA%\CursoresJairo"
set "KEY=HKCU\Control Panel\Cursors"
:menu
cls
echo ==========================================
echo    CURSORES ANIMADOS
echo ==========================================
echo  1. Capitana Corsaria
echo  2. Guerrero del Aura
echo  3. Ninja Gato
echo  4. Kunai Shuriken
echo  5. Volver a los cursores que tenia antes
echo  6. Cambiar el tamano
echo  7. Salir
echo.
choice /c 1234567 /n /m "Elige una opcion: "
if errorlevel 7 exit /b
if errorlevel 6 goto tamano
if errorlevel 5 goto restaurar
if errorlevel 4 set "PACK=4-Kunai-Shuriken"& goto instalar
if errorlevel 3 set "PACK=3-Ninja-Gato"& goto instalar
if errorlevel 2 set "PACK=2-Guerrero-del-Aura"& goto instalar
set "PACK=1-Capitana-Corsaria"
:instalar
if not exist "%~dp0%PACK%\Arrow.ani" echo Falta la carpeta %PACK% junto a este archivo.& pause & goto menu
if not exist "%DEST%" mkdir "%DEST%"
if not exist "%DEST%\respaldo.reg" reg export "%KEY%" "%DEST%\respaldo.reg" /y >nul
if not exist "%DEST%\respaldo.reg" echo No se pudo hacer el respaldo. No se cambio nada.& pause & goto menu
xcopy "%~dp0%PACK%\*.ani" "%DEST%\%PACK%\" /e /i /y /q >nul
if errorlevel 1 echo No se pudieron copiar los cursores.& pause & goto menu
set "P=%DEST%\%PACK%"
reg add "%KEY%" /v Arrow /t REG_EXPAND_SZ /d "%P%\Arrow.ani" /f >nul
reg add "%KEY%" /v Help /t REG_EXPAND_SZ /d "%P%\Help.ani" /f >nul
reg add "%KEY%" /v AppStarting /t REG_EXPAND_SZ /d "%P%\AppStarting.ani" /f >nul
reg add "%KEY%" /v Wait /t REG_EXPAND_SZ /d "%P%\Wait.ani" /f >nul
reg add "%KEY%" /v Crosshair /t REG_EXPAND_SZ /d "%P%\Crosshair.ani" /f >nul
reg add "%KEY%" /v IBeam /t REG_EXPAND_SZ /d "%P%\IBeam.ani" /f >nul
reg add "%KEY%" /v NWPen /t REG_EXPAND_SZ /d "%P%\NWPen.ani" /f >nul
reg add "%KEY%" /v No /t REG_EXPAND_SZ /d "%P%\No.ani" /f >nul
reg add "%KEY%" /v SizeNS /t REG_EXPAND_SZ /d "%P%\SizeNS.ani" /f >nul
reg add "%KEY%" /v SizeWE /t REG_EXPAND_SZ /d "%P%\SizeWE.ani" /f >nul
reg add "%KEY%" /v SizeNWSE /t REG_EXPAND_SZ /d "%P%\SizeNWSE.ani" /f >nul
reg add "%KEY%" /v SizeNESW /t REG_EXPAND_SZ /d "%P%\SizeNESW.ani" /f >nul
reg add "%KEY%" /v SizeAll /t REG_EXPAND_SZ /d "%P%\SizeAll.ani" /f >nul
reg add "%KEY%" /v UpArrow /t REG_EXPAND_SZ /d "%P%\UpArrow.ani" /f >nul
reg add "%KEY%" /v Hand /t REG_EXPAND_SZ /d "%P%\Hand.ani" /f >nul
reg add "%KEY%" /v Pin /t REG_EXPAND_SZ /d "%P%\Pin.ani" /f >nul
reg add "%KEY%" /v Person /t REG_EXPAND_SZ /d "%P%\Person.ani" /f >nul
reg add "%KEY%" /ve /t REG_SZ /d "%PACK%" /f >nul
reg add "%KEY%" /v "Scheme Source" /t REG_DWORD /d 1 /f >nul
reg add "%KEY%\Schemes" /v "%PACK%" /t REG_EXPAND_SZ /d "%P%\Arrow.ani,%P%\Help.ani,%P%\AppStarting.ani,%P%\Wait.ani,%P%\Crosshair.ani,%P%\IBeam.ani,%P%\NWPen.ani,%P%\No.ani,%P%\SizeNS.ani,%P%\SizeWE.ani,%P%\SizeNWSE.ani,%P%\SizeNESW.ani,%P%\SizeAll.ani,%P%\UpArrow.ani,%P%\Hand.ani,%P%\Pin.ani,%P%\Person.ani" /f >nul
set "TAM=48"
if exist "%DEST%\tamano.txt" set /p TAM=<"%DEST%\tamano.txt"
reg add "%KEY%" /v CursorBaseSize /t REG_DWORD /d %TAM% /f >nul
call :aplicar
echo.
echo Listo: %PACK% instalado.
pause
goto menu
:restaurar
if not exist "%DEST%\respaldo.reg" echo No hay respaldo: aun no has instalado ninguno.& pause & goto menu
reg delete "%KEY%" /v CursorBaseSize /f >nul 2>&1
reg delete "%KEY%" /v Pin /f >nul 2>&1
reg delete "%KEY%" /v Person /f >nul 2>&1
reg import "%DEST%\respaldo.reg" >nul 2>&1
call :aplicar
echo Listo: volvieron tus cursores anteriores.
pause
goto menu
:tamano
if not exist "%DEST%\respaldo.reg" echo Primero instala un pack.& pause & goto menu
echo.
echo  1. Normal    2. Un poco mas grande    3. Grande
choice /c 123 /n /m "Elige el tamano: "
set "TAM=32"
if errorlevel 2 set "TAM=48"
if errorlevel 3 set "TAM=64"
>"%DEST%\tamano.txt" echo %TAM%
reg add "%KEY%" /v CursorBaseSize /t REG_DWORD /d %TAM% /f >nul
call :aplicar
echo Listo: tamano cambiado.
pause
goto menu
:aplicar
powershell -NoProfile -Command "$s='[DllImport(\"user32.dll\")] public static extern bool SystemParametersInfo(uint a,uint b,IntPtr c,uint d);'; $t=Add-Type -MemberDefinition $s -Name C -Namespace W -PassThru; $z=(Get-ItemProperty 'HKCU:\Control Panel\Cursors').CursorBaseSize; if(-not $z){$z=32}; Set-ItemProperty 'HKCU:\Software\Microsoft\Accessibility' CursorSize ([int]($z/16-1)) -ErrorAction SilentlyContinue; [void]$t::SystemParametersInfo(0x2029,0,[IntPtr][int]$z,1); [void]$t::SystemParametersInfo(0x57,0,[IntPtr]::Zero,3)"
exit /b
