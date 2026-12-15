if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm c -o %1
ntvcm as %1.asm
