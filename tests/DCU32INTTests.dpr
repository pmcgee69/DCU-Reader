program DCU32INTTests;

{ DUnitX tests for DCU32INT, by Delphi version (DCU32INT.Tests.pas).

  Build into tests\ (it finds tests\dcu and tests\expected beside itself), with 64-bit support:
    dcc32 -DI64 -U..;..\80x86;<DUnitX source> DCU32INTTests.dpr
  Run:
    DCU32INTTests                    the tests
    DCU32INTTests --write-expected   write tests\expected anew from tests\dcu; review the
                                     differences before committing them }

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  DUnitX.TestFramework,
  DUnitX.Loggers.Console,
  DCU32INT.Tests in 'DCU32INT.Tests.pas';

begin
  {$IF Declared(FormatSettings)}
  FormatSettings.DecimalSeparator := '.';
  {$IFEND}
  if (ParamCount >= 1) and SameText(ParamStr(1), '--write-expected') then
  begin
    WriteExpected;
    Exit;
  end;
  try
    var Runner := TDUnitX.CreateRunner;
    Runner.UseRTTI := True;
    Runner.AddLogger(TDUnitXConsoleLogger.Create(True));
    Runner.FailsOnNoAsserts := False;
    var Results := Runner.Execute;
    if not Results.AllPassed then
      System.ExitCode := 1;
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      System.ExitCode := 2;
    end;
  end;
end.
