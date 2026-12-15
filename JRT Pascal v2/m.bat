if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm jrtpas2 %1
ntvcm exec %1.int
