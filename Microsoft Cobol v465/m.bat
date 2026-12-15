@echo off

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.rel 2>nul
del %1.com 2>nul

rem compile
ntvcm cobol %1,%1=%1

rem link
ntvcm l80 %1,%1/N/E


