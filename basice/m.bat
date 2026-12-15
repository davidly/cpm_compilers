if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.int 1>nul 2>nul
ntvcm basic %1.bas
ntvcm -p run %1.int


