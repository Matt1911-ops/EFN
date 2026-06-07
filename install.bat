@echo off
setlocal enabledelayedexpansion

echo Checking if Python is installed...
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo Python is already installed! Proceeding to EFN installation...
    goto install_efn
)

echo Python NOT found. Starting automatic installation...
echo Downloading Python installer (please wait)...

powershell -Command "Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.11.4/python-3.11.4-amd64.exe' -OutFile '%temp%\python_installer.exe'"

echo Installing Python automatically with PATH environment...
start /wait "" "%temp%\python_installer.exe" /quiet InstallAllUsers=1 PrependPath=1 Include_test=0

echo Checking Python again...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Automatic Python installation failed. Please install it manually.
    pause
    exit /b
)
echo [SUCCESS] Python installed successfully!

:install_efn
echo Creating efn shortcut...
(
echo @python "%~dp0main.py" %%*
) > "%SystemRoot%\system32\efn.bat" 2>nul

if %errorlevel% equ 0 (
    echo.
    echo [SUCCESS] EFN language installed successfully!
    echo Now you can type 'efn your_file.efn' in any command prompt.
) else (
    echo.
    echo [ERROR] Please right-click this file and choose "Run as administrator".
)

del "%temp%\python_installer.exe" >nul 2>&1
pause
