rem ntvcm -p -f:%1.f camel80

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -p camel80 <%1.f


