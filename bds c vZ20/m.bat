@echo off
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm cc %1.c -o
echo:
ntvcm clink %1 -sw
echo:

