@echo off

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -c asm.com %1
ntvcm -c load.com %1

