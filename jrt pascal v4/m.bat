if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm pas4 %1
ntvcm exec4 %1.int
