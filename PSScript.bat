@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

REM Startordner ist das Verzeichnis, wo das Batchfile liegt
set "PSDIR=%~dp0"

REM Temporäres Reparatur-Powershellskript erzeugen
set "TMPFIX=%TEMP%\fix_ps_typo.ps1"
REM Powershell-Fixcode
> "%TMPFIX%" echo param([string]$path)
>> "%TMPFIX%" echo $raw = Get-Content $path -Raw -Encoding UTF8
>> "%TMPFIX%" echo $fixed = $raw `
>> "%TMPFIX%" echo -replace '[\u201C\u201D]', '"' `
>> "%TMPFIX%" echo -replace '[\u2018\u2019]', "'" `
>> "%TMPFIX%" echo -replace '[\u00A0]', ' ' `
>> "%TMPFIX%" echo -replace '[\u200B-\u200D\uFEFF]', '' `
>> "%TMPFIX%" echo -replace '\r?\n', "`r`n"
>> "%TMPFIX%" echo Set-Content $path $fixed -Encoding UTF8

REM Rekursiv alle .ps1-Dateien finden und in Array speichern
set i=0
echo.
echo ==============================
echo   Verfügbare .ps1-Dateien:
echo ==============================
for /f "delims=" %%F in ('dir "%PSDIR%*.ps1" /b /s /a:-d') do (
    set /a i+=1
    set "file!i!=%%F"
    echo   !i!: %%F
)

if %i%==0 (
    echo Keine .ps1-Dateien gefunden.
    pause
    exit /b
)

echo.
set /p n=Nummer des zu reparierenden Skripts (0 = Abbruch): 
if "%n%"=="0" exit /b

set "SELFILE=!file%n%!"
if not exist "!SELFILE!" (
    echo Ungültige Auswahl.
    pause
    exit /b
)

echo.
echo [INFO] Repariere: !SELFILE!
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%TMPFIX%" "!SELFILE!"

echo.
echo Fertig. Datei ist repariert.
pause
exit /b
