if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm mtplus %1 $Z PA
ntvcm linkmt %1,paslib,trancend,fpreals/S
rem ntvcm linkmt %1,paslib/S
