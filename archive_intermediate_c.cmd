@ECHO off

FOR /f %%I in ('powershell -NoProfile -Command "Get-Date -Format 'yyyy-MM-dd'"') do set "FILEDATE=%%I"

zip -0 -r intc.ark.zip . -i *.c
zip -9 intc\%FILEDATE%-intc.zip intc.ark.zip

DEL intc.ark.zip
