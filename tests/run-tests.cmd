@echo off
rem Builds the test program twice, with the reader compiled for 32 bits (dcc32) and for 64 bits
rem (dcc64), and runs both. The reader is linked into the test program, so the 64-bit run tests
rem DCU32INT built for 64 bits. Uses Delphi 13 (Studio 37.0) and its DUnitX.
rem
rem   tests\run-tests.cmd
rem
rem Exit code: 0 when both pass.

setlocal
set "HERE=%~dp0"
set "STUDIO=%ProgramFiles(x86)%\Embarcadero\Studio\37.0"
set "DUNITX=%STUDIO%\source\DUnitX"
set "OBJ=%TEMP%\dcu32int-tests"
set "OPTS=-Q -B -DI64 -NSSystem;Winapi;System.Win -U..;..\80x86;"%DUNITX%" -I..;"%DUNITX%""
set FAILED=0

pushd "%HERE%"

if not exist "%OBJ%\32" mkdir "%OBJ%\32"
if not exist "%OBJ%\64" mkdir "%OBJ%\64"

echo === 64-bit build
"%STUDIO%\bin\dcc64.exe" %OPTS% -E. -NU"%OBJ%\64" DCU32INTTests.dpr > "%OBJ%\build64.txt" || (type "%OBJ%\build64.txt" & set FAILED=1 & goto :done)
move /y DCU32INTTests.exe DCU32INTTests64.exe > nul
"%HERE%DCU32INTTests64.exe" || set FAILED=1

echo === 32-bit build
"%STUDIO%\bin\dcc32.exe" %OPTS% -E. -NU"%OBJ%\32" DCU32INTTests.dpr > "%OBJ%\build32.txt" || (type "%OBJ%\build32.txt" & set FAILED=1 & goto :done)
"%HERE%DCU32INTTests.exe" || set FAILED=1

:done
popd
if %FAILED%==1 (echo === FAILED) else (echo === both pass)
exit /b %FAILED%
