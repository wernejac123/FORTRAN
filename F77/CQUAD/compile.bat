REM run C:\DEVEL\WATCOMF\OWSETENV.BAT first
REM if using Watcomf 1.9
REM creates cdq.exe instead of cquad.exe
REM copy cdq.exe cquad.exe
REM del cdq.exe

wfc cdq.f
wfc cquad.f
wfl *.obj 
