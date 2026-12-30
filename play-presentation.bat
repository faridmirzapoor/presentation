@echo off
title Horno Presentation - autoplay sound enabled
set "CHROME="
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined CHROME if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not defined CHROME if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not defined CHROME (
  echo Chrome not found - opening in default browser ^(sound may wait for the first click^).
  start "" "%~dp0index.html"
  exit /b
)
start "" "%CHROME%" --autoplay-policy=no-user-gesture-required --user-data-dir="%TEMP%\horno-autoplay-profile" --window-size=1920,1080 "%~dp0index.html"
