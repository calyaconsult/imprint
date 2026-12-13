@echo off
REM Usage: build.bat book-001-careful-work   (UNTESTED - written from build.sh)
set BOOK=%1
if "%BOOK%"=="" (echo Usage: build.bat ^<book-folder-name^> & exit /b 1)
set DIR=books\%BOOK%
if not exist "%DIR%\output" mkdir "%DIR%\output"
echo #import "/templates/interior.typ": *> "%DIR%\body.typ"
pandoc "%DIR%\manuscript.md" -f markdown -t typst --wrap=none >> "%DIR%\body.typ" || exit /b 1
typst compile --root . --ignore-system-fonts --input book=books/%BOOK% templates\main.typ "%DIR%\output\interior.pdf" || exit /b 1
echo Built %DIR%\output\interior.pdf
