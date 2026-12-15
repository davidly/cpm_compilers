@echo off
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.crl 1>nul 2>nul
del %1.com 1>nul 2>nul

ntvcm cc1 %1.c -o
echo:
ntvcm cc2 %1 -o
echo:
ntvcm clinkc %1 -s
echo:

del %1.crl 1>nul 2>nul

