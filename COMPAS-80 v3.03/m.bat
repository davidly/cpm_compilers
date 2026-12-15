@echo off
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

pushd "%~dp0" || exit /b 1
ntvcm -c COMPASCL.COM %* <nul
set "result=%errorlevel%"
popd
exit /b %result%
