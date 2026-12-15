if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm mtplus %1 $Z
ntvcm linkmt %1,paslib,fpreals
rem ntvcm linkmt %1,paslib
