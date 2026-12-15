if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -c -p sbasic <%1.txt
