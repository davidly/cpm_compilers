@echo off
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

rem this fortran compiler requires the input filename to be in upper case
set str=%1
call :TOUPPERCASE str
goto :compile

:TOUPPERCASE
if not defined %~1 exit /b
for %%a in ("a=A" "b=B" "c=C" "d=D" "e=E" "f=F" "g=G" "h=H" "i=I" "j=J" "k=K" "l=L" "m=M" "n=N" "o=O" "p=P" "q=Q" "r=R" "s=S" "t=T" "u=U" "v=V" "w=W" "x=X" "y=Y" "z=Z" "„=Ž" "”=™" "=š") do (
call set %~1=%%%~1:%%~a%%
)
exit /b 0

:compile
del %str%.rel 2>nul
del %str%.lst 2>nul
ntvcm FOR %str%
ntvcm LOADER %str%/M/S/L,MLIB



