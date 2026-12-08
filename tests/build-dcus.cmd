@echo off
rem Builds the test DCUs: every unit in tests\units, and two of DCU32INT's own units (DCU_In,
rem FixUp), with each Delphi version installed, for Win32 and Win64, into
rem tests\dcu\<version>\<platform>. Only our own code is compiled and kept: no DCU of
rem Embarcadero's goes into this repository.
rem
rem   tests\build-dcus.cmd            all versions found
rem
rem After rebuilding, regenerate the expected outputs (tests\expected) with the test program's
rem --write-expected option and review the differences before committing them.

setlocal enabledelayedexpansion
set "HERE=%~dp0"
set "ROOT=%HERE%.."
set "STUDIO=%ProgramFiles(x86)%\Embarcadero\Studio"

for %%V in (20.0:10.3 22.0:11 23.0:12 37.0:13) do (
  for /f "tokens=1,2 delims=:" %%A in ("%%V") do (
    if exist "%STUDIO%\%%A\bin\dcc32.exe" (
      call :build "%%A" "%%B" win32 dcc32
      call :build "%%A" "%%B" win64 dcc64
    ) else (
      echo Delphi %%B not installed: skipped
    )
  )
)
exit /b 0

:build
set "BIN=%STUDIO%\%~1\bin"
set "OUT=%HERE%dcu\%~2\%~3"
set "TMP_OUT=%TEMP%\dcu32int-build-%~2-%~3"
if exist "%TMP_OUT%" rmdir /s /q "%TMP_OUT%"
mkdir "%TMP_OUT%"
if not exist "%OUT%" mkdir "%OUT%"
del /q "%OUT%\*.dcu" 2>nul
echo Delphi %~2 %~3
for %%U in ("%HERE%units\*.pas") do (
  "%BIN%\%~4.exe" -Q -NSSystem "-NU%TMP_OUT%" "%%~fU" >nul || echo   FAILED: %%~nxU
)
rem one unit compiled by itself writes only its own DCU, so DCU_In (which FixUp uses) gets its own
"%BIN%\%~4.exe" -Q -DI64 -NSSystem;Winapi "-NU%TMP_OUT%" "-U%ROOT%;%ROOT%\80x86" "%ROOT%\DCU_In.pas" >nul || echo   FAILED: DCU_In.pas
"%BIN%\%~4.exe" -Q -DI64 -NSSystem;Winapi "-NU%TMP_OUT%" "-U%TMP_OUT%;%ROOT%;%ROOT%\80x86" "%ROOT%\FixUp.pas" >nul || echo   FAILED: FixUp.pas
for %%U in ("%HERE%units\*.pas") do copy /y "%TMP_OUT%\%%~nU.dcu" "%OUT%\" >nul
copy /y "%TMP_OUT%\FixUp.dcu" "%OUT%\" >nul
copy /y "%TMP_OUT%\DCU_In.dcu" "%OUT%\" >nul
rmdir /s /q "%TMP_OUT%"
exit /b 0
