if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm cc %1.c
ntvcm linker %1

