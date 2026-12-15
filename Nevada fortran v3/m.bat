if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm fort %1
ntvcm frun %1.c


