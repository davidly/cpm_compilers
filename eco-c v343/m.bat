@echo off
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm cp %1.c
ntvcm m80 =%1
ntvcm l80 %1,bdos,qsort,%1/N/E



