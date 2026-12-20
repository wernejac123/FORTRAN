REM run C:\DEVEL\WATCOMF\OWSETENV.BAT first
REM if using Watcomf 1.9
REM creates cdq.exe instead of cquad.exe
copy cdq.exe cquad.exe
del cdq.exe

wfc cdq.f
wfc cquad.f
wfl *.obj 
