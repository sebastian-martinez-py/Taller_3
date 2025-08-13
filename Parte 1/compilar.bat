@echo off
nasm -f win64 holamundo.asm
gcc -m64 holamundo.obj -o holamundo.exe
echo Compilación terminada. Ejecutando...
holamundo.exe
pause
