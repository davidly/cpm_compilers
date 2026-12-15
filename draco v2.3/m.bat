@echo off

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -c draco %1
rem ntvcm -c das %1
ntvcm -c link -a %1


