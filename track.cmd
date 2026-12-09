@echo off
setlocal
set NoDefaultCurrentDirectoryInExePath=1
where py >nul 2>&1
if errorlevel 1 goto python
py -3 "%~dp0track" %*
exit /b %errorlevel%
:python
python "%~dp0track" %*
exit /b %errorlevel%
