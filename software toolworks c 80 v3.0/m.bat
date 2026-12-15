if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm c %1.c
ntvcm as %1

