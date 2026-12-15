if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm hc %1.c stdio.lib

