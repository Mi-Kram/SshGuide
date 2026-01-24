@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set PRIVATE_KEY_FILE=sshkey
set ENV_FILE=public.env

DEL "%PRIVATE_KEY_FILE%" 2>nul
DEL "%PRIVATE_KEY_FILE%.pub" 2>nul
ssh-keygen -t ed25519 -f "%PRIVATE_KEY_FILE%" -N "" -q -C "test@key"

if %errorlevel% neq 0 (
    echo failed to generate ssh key!!
    pause
    exit /b 1
)

set "PUBLIC_KEY="
for /f "usebackq delims=" %%a in ("%PRIVATE_KEY_FILE%.pub") do (
    set "PUBLIC_KEY=%%a"
)

echo PUBLIC_KEY="!PUBLIC_KEY!" > "%ENV_FILE%"
