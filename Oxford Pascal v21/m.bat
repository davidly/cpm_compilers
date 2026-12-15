if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.COM 2>nul
del %1.OBJ 2>nul
del %1.PRN 2>nul
ntvcm PAS %1
ntvcm LOCATE %1
ntvcm %1
del %1.OBJ 2>nul
del %1.PRN 2>nul
