@echo off
setlocal
title Subir cursores a GitHub
cd /d "%~dp0"
set "REPO=https://github.com/THEAce-17/Cursores.git"
where git >nul 2>&1
if errorlevel 1 echo No encuentro Git. Instalalo desde https://git-scm.com y vuelve a abrir este archivo.& pause & exit /b 1
if not exist ".git" git init
if errorlevel 1 goto error
git symbolic-ref HEAD refs/heads/main
git remote get-url origin >nul 2>&1
if errorlevel 1 (git remote add origin "%REPO%") else (git remote set-url origin "%REPO%")
git config user.name >nul
if errorlevel 1 git config user.name "THEAce-17"
git config user.email >nul
if errorlevel 1 git config user.email "THEAce-17@users.noreply.github.com"
git rm --cached -q --ignore-unmatch SUBIR-A-GITHUB.bat
git add -A
if errorlevel 1 goto error
git diff --cached --quiet
if errorlevel 1 git commit -m "Actualiza los packs de cursores animados"
if errorlevel 1 goto error
echo.
echo Subiendo a GitHub. Si se abre una ventana, inicia sesion con tu cuenta.
git push -u origin main
if errorlevel 1 goto error
echo.
echo Listo: ya esta en https://github.com/THEAce-17/Cursores
pause
exit /b
:error
echo.
echo No se pudo subir. Copia el mensaje de arriba y pegaselo a Claude.
pause
exit /b 1
