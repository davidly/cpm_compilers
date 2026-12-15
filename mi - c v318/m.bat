if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm CCZ /S0 %1
ntvcm ABBRUCH %1.LST
ntvcm M80 =%1/Z
ntvcm L80 %1/N,XXXMAIN,%1,LIB/S/E
