unit DCU32INT.Tests;

{ DUnitX tests for DCU32INT, one fixture per Delphi version (10.3, 11, 12, 13), each test for
  Win32 and Win64. The DCUs read are our own (tests\units and two of DCU32INT's units), built by
  tests\build-dcus.cmd into tests\dcu\<version>\<platform>; the expected outputs are in
  tests\expected\<version>\<platform>. The reader runs in-process, as DCU32INT.dpr runs it.

  Imported names are resolved from the RTL of the same Delphi version, if it is installed here
  (its lib\<platform>\release). Without it, the comparison with the expected output is skipped;
  the other tests run. }

interface

uses
  DUnitX.TestFramework;

type
  TVersionInfo = record
    Name: string;     // tests\dcu\<Name>
    Studio: string;   // Embarcadero\Studio\<Studio>
    Title: string;    // as the reader names it: 'Delphi <Title> (Win64)'
    Number: Double;   // CompilerVersion
  end;

  TReadResult = record
    Error: string;    // '' when the unit read without an exception or a '!!!' line
    Text: string;     // the output, normalised (line ends, source file dates)
  end;

  TVersionTests = class
  protected
    class function Version: TVersionInfo; virtual; abstract;
    function Read(const UnitName, Platf: string): TReadResult;
    function HasRtl(const Platf: string): Boolean;
  public
    [Test]
    [TestCase('AbstractFlags Win32', 'AbstractFlags,win32')]
    [TestCase('AbstractFlags Win64', 'AbstractFlags,win64')]
    [TestCase('TestTypes Win32', 'TestTypes,win32')]
    [TestCase('TestTypes Win64', 'TestTypes,win64')]
    [TestCase('TestGenerics Win32', 'TestGenerics,win32')]
    [TestCase('TestGenerics Win64', 'TestGenerics,win64')]
    [TestCase('TestRoutines Win32', 'TestRoutines,win32')]
    [TestCase('TestRoutines Win64', 'TestRoutines,win64')]
    [TestCase('TestAttributes Win32', 'TestAttributes,win32')]
    [TestCase('TestAttributes Win64', 'TestAttributes,win64')]
    [TestCase('DCU_In Win32', 'DCU_In,win32')]
    [TestCase('DCU_In Win64', 'DCU_In,win64')]
    [TestCase('FixUp Win32', 'FixUp,win32')]
    [TestCase('FixUp Win64', 'FixUp,win64')]
    [TestCase('TestOldObject Win32', 'TestOldObject,win32')]
    [TestCase('TestOldObject Win64', 'TestOldObject,win64')]
    [TestCase('TestGaps Win32', 'TestGaps,win32')]
    [TestCase('TestGaps Win64', 'TestGaps,win64')]
    procedure Reads(const UnitName, Platf: string);

    [Test]
    [TestCase('AbstractFlags Win32', 'AbstractFlags,win32')]
    [TestCase('AbstractFlags Win64', 'AbstractFlags,win64')]
    [TestCase('TestTypes Win32', 'TestTypes,win32')]
    [TestCase('TestTypes Win64', 'TestTypes,win64')]
    [TestCase('TestGenerics Win32', 'TestGenerics,win32')]
    [TestCase('TestGenerics Win64', 'TestGenerics,win64')]
    [TestCase('TestRoutines Win32', 'TestRoutines,win32')]
    [TestCase('TestRoutines Win64', 'TestRoutines,win64')]
    [TestCase('TestAttributes Win32', 'TestAttributes,win32')]
    [TestCase('TestAttributes Win64', 'TestAttributes,win64')]
    [TestCase('DCU_In Win32', 'DCU_In,win32')]
    [TestCase('DCU_In Win64', 'DCU_In,win64')]
    [TestCase('FixUp Win32', 'FixUp,win32')]
    [TestCase('FixUp Win64', 'FixUp,win64')]
    [TestCase('TestOldObject Win32', 'TestOldObject,win32')]
    [TestCase('TestOldObject Win64', 'TestOldObject,win64')]
    procedure MatchesExpected(const UnitName, Platf: string);

    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure NamesTheVersion(const Platf: string);

    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure AbstractIsAComment(const Platf: string);

    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure ReadsExports(const Platf: string);

    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure VersionSpecificDeclarations(const Platf: string);

    // old-style objects with alignment 2 or 8 (fixed 9 Dec 2026)
    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure OldObjectFields(const Platf: string);

    // the gaps (TestGaps.pas): each states what the output should say
    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure GapAbstractMethod(const Platf: string);

    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure GapClassProperty(const Platf: string);

    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure GapOutParameter(const Platf: string);

    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure GapStringPropertyDefault(const Platf: string);

    [Test]
    [TestCase('Win32', 'win32')]
    [TestCase('Win64', 'win64')]
    procedure GapNoDefault(const Platf: string);
  end;

  [TestFixture('Delphi 10.3')]
  TDelphi103 = class(TVersionTests)
  protected
    class function Version: TVersionInfo; override;
  end;

  [TestFixture('Delphi 11')]
  TDelphi11 = class(TVersionTests)
  protected
    class function Version: TVersionInfo; override;
  end;

  [TestFixture('Delphi 12')]
  TDelphi12 = class(TVersionTests)
  protected
    class function Version: TVersionInfo; override;
  end;

  [TestFixture('Delphi 13')]
  TDelphi13 = class(TVersionTests)
  protected
    class function Version: TVersionInfo; override;
  end;

const
  // the units with expected outputs (TestGaps has none: its output is wrong until the gaps
  // are fixed, and the Gap tests say what it should be)
  UnitNames: array[0..7] of string = ('AbstractFlags', 'TestTypes', 'TestGenerics',
    'TestRoutines', 'TestAttributes', 'DCU_In', 'FixUp', 'TestOldObject');
  Platforms: array[0..1] of string = ('win32', 'win64');

function TestsDir: string;
function AllVersions: TArray<TVersionInfo>;
function ReadUnit(const V: TVersionInfo; const UnitName, Platf: string;
  InterfaceOnly: Boolean = True): TReadResult;
function ExpectedFile(const V: TVersionInfo; const UnitName, Platf: string): string;
// --write-expected: every expected output written anew from the DCUs; review before committing
procedure WriteExpected;

implementation

uses
  System.SysUtils, System.IOUtils, System.RegularExpressions,
  DCU32, DCU_Out, DCUTbl;

function MakeVersion(const Name, Studio, Title: string; Number: Double): TVersionInfo;
begin
  Result.Name := Name;
  Result.Studio := Studio;
  Result.Title := Title;
  Result.Number := Number;
end;

function AllVersions: TArray<TVersionInfo>;
begin
  Result := [MakeVersion('10.3', '20.0', '10.3 Rio', 33), MakeVersion('11', '22.0', '11 Alexandria', 35),
    MakeVersion('12', '23.0', '12 Athens', 36), MakeVersion('13', '37.0', '13 Florence', 37)];
end;

class function TDelphi103.Version: TVersionInfo; begin Result := AllVersions[0]; end;
class function TDelphi11.Version: TVersionInfo; begin Result := AllVersions[1]; end;
class function TDelphi12.Version: TVersionInfo; begin Result := AllVersions[2]; end;
class function TDelphi13.Version: TVersionInfo; begin Result := AllVersions[3]; end;

function TestsDir: string;
begin
  // the test program is built into tests\
  Result := ExtractFilePath(ParamStr(0));
end;

function RtlDir(const V: TVersionInfo; const Platf: string): string;
begin
  Result := TPath.Combine(GetEnvironmentVariable('ProgramFiles(x86)'),
    'Embarcadero\Studio\' + V.Studio + '\lib\' + Platf + '\release');
end;

function DcuDir(const V: TVersionInfo; const Platf: string): string;
begin
  Result := TPath.Combine(TestsDir, 'dcu\' + V.Name + '\' + Platf);
end;

function ExpectedFile(const V: TVersionInfo; const UnitName, Platf: string): string;
begin
  Result := TPath.Combine(TestsDir, 'expected\' + V.Name + '\' + Platf + '\' + UnitName + '.int');
end;

function Normalise(const S: string): string;
begin
  // line ends as LF; the source file's date and time (written in this machine's date format)
  // replaced by a fixed text
  Result := S.Replace(#13#10, #10).Replace(#13, #10);
  Result := TRegEx.Replace(Result, '(\.pas) \([^)\n]*\)', '$1 (date)');
end;

function ReadUnit(const V: TVersionInfo; const UnitName, Platf: string;
  InterfaceOnly: Boolean): TReadResult;
var
  OutFile, Path: string;
  W: TBaseWriter;
  U: TUnit;
begin
  Result.Error := '';
  Result.Text := '';
  Path := DcuDir(V, Platf);
  if DirectoryExists(RtlDir(V, Platf)) then
    Path := Path + ';' + RtlDir(V, Platf);
  DCUPath := Path;
  DCU_Out.InterfaceOnly := InterfaceOnly;
  MainUnit := nil;
  OutFile := TPath.GetTempFileName;
  try
    W := InitOut(OutFile);
    try
      try
        U := nil;
        try
          U := GetDCUByName(TPath.Combine(DcuDir(V, Platf), UnitName + '.dcu'), '', 0, False,
            dcuplWin32, 0);
        finally
          if U = nil then
            U := MainUnit;
          if U <> nil then
            U.Show;
        end;
      except
        on E: Exception do
          Result.Error := E.ClassName + ': ' + E.Message;
      end;
    finally
      FreeDCU;
      FlushOut;
      W.Free;
      DCU_Out.Writer := nil;
    end;
    Result.Text := Normalise(TFile.ReadAllText(OutFile, TEncoding.ANSI));
  finally
    TFile.Delete(OutFile);
  end;
  // the reader reports some errors in its output instead of raising them
  if Result.Error = '' then
    for var Line in Result.Text.Split([#10]) do
      if Line.TrimLeft.StartsWith('!!!') then
      begin
        Result.Error := Line.Trim;
        Break;
      end;
end;

{ TVersionTests }

function TVersionTests.HasRtl(const Platf: string): Boolean;
begin
  Result := DirectoryExists(RtlDir(Version, Platf));
end;

function TVersionTests.Read(const UnitName, Platf: string): TReadResult;
begin
  Result := ReadUnit(Version, UnitName, Platf);
end;

procedure TVersionTests.Reads(const UnitName, Platf: string);
begin
  var R := Read(UnitName, Platf);
  Assert.AreEqual('', R.Error, UnitName + ' (' + Platf + ')');
end;

procedure TVersionTests.MatchesExpected(const UnitName, Platf: string);
begin
  if not HasRtl(Platf) then
  begin
    Assert.Pass('Delphi ' + Version.Name + ' ' + Platf + ' RTL not installed here: not compared');
    Exit;
  end;
  var Expected := ExpectedFile(Version, UnitName, Platf);
  Assert.IsTrue(FileExists(Expected), 'no expected output: ' + Expected);
  var R := Read(UnitName, Platf);
  Assert.AreEqual(Normalise(TFile.ReadAllText(Expected, TEncoding.UTF8)), R.Text,
    UnitName + ' (' + Platf + ') differs from ' + Expected);
end;

procedure TVersionTests.NamesTheVersion(const Platf: string);
begin
  var R := Read('TestTypes', Platf);
  var Title := 'Compiled by Delphi ' + Version.Title + ' (' + Platf.Replace('win', 'Win') + ')';
  Assert.Contains(R.Text, Title);
end;

procedure TVersionTests.AbstractIsAComment(const Platf: string);
begin
  var R := Read('AbstractFlags', Platf);
  Assert.Contains(R.Text, 'TPlain = class(TObject)');
  Assert.Contains(R.Text, 'TDeclaredAbstract = class{abstract, or with abstract methods}(TObject)');
  Assert.Contains(R.Text, 'TOverridesAll = class{abstract, or with abstract methods}(THasAbstractMethod)');
  Assert.Contains(R.Text, 'TChildOfDeclared = class(TDeclaredAbstract)');
  Assert.Contains(R.Text, 'TSealed = class sealed(TObject)');
  Assert.DoesNotContain(R.Text, 'class abstract');
end;

procedure TVersionTests.ReadsExports(const Platf: string);
begin
  // Delphi 12 and 13 write one more index in an exports entry; without the fix the unit
  // stopped there ('stop tag'). The exports clause is in the implementation: the whole unit
  var R := ReadUnit(Version, 'TestRoutines', Platf, False);
  Assert.AreEqual('', R.Error);
  Assert.Contains(R.Text, 'SwapInts');
end;

procedure TVersionTests.VersionSpecificDeclarations(const Platf: string);
begin
  // TManaged (a managed record) is in TestTypes from 10.4 on; Pick (a conditional expression)
  // in TestRoutines from 13 on
  var Types := Read('TestTypes', Platf).Text;
  var Routines := Read('TestRoutines', Platf).Text;
  if Version.Number >= 34 then
    Assert.Contains(Types, 'TManaged')
  else
    Assert.DoesNotContain(Types, 'TManaged');
  if Version.Number >= 37 then
    Assert.Contains(Routines, 'function Pick')
  else
    Assert.DoesNotContain(Routines, 'function Pick');
end;

// the first line of Text that contains Needle, or '' (Assert.Contains on it says which line)
function LineWith(const Text, Needle: string): string;
begin
  Result := '';
  for var Line in Text.Split([#10]) do
    if Line.Contains(Needle) then
      Exit(Line.Trim);
end;

procedure TVersionTests.OldObjectFields(const Platf: string);
begin
  var R := Read('TestOldObject', Platf);
  Assert.AreEqual('', R.Error);
  Assert.Contains(R.Text, 'F: Pointer;');
  Assert.Contains(R.Text, 'F: Int64;');
  Assert.Contains(R.Text, 'property Len:Cardinal read FLen;');
end;

procedure TVersionTests.GapAbstractMethod(const Platf: string);
begin
  // source: procedure DoIt; virtual; abstract;
  var Line := LineWith(Read('TestGaps', Platf).Text, 'procedure DoIt');
  Assert.Contains(Line, 'abstract', 'the line: ' + Line);
  Assert.DoesNotContain(LineWith(Read('TestGaps', Platf).Text, 'procedure Concrete'), 'abstract');
end;

procedure TVersionTests.GapClassProperty(const Platf: string);
begin
  // source: class property Count: Integer read FCount;  (a class var)
  //         class property Total: Integer read GetTotal;  (a static class method)
  // A DCU has no flag for it; but a plain property can't use a class var or a static method
  // (E2356), so such an accessor makes it a class property
  var Text := Read('TestGaps', Platf).Text;
  var Line := LineWith(Text, 'property Count');
  Assert.Contains(Line, 'class property Count', 'the line: ' + Line);
  Line := LineWith(Text, 'property Total');
  Assert.Contains(Line, 'class property Total', 'the line: ' + Line);
end;

procedure TVersionTests.GapOutParameter(const Platf: string);
begin
  // source: procedure GetOut(out Value: Integer); GetVar(var ...); GetOutString(out ...: string)
  var Text := Read('TestGaps', Platf).Text;
  Assert.Contains(LineWith(Text, 'procedure GetOut '), 'out Value', 'GetOut');
  Assert.Contains(LineWith(Text, 'procedure GetVar'), 'var Value', 'GetVar');
  Assert.Contains(LineWith(Text, 'procedure GetOutString'), 'out Value', 'GetOutString');
end;

procedure TVersionTests.GapStringPropertyDefault(const Platf: string);
begin
  // source: property Str: string read FStr write FStr;  (no default)
  var Line := LineWith(Read('TestGaps', Platf).Text, 'property Str');
  Assert.IsFalse(Line = '', 'property Str not found');
  Assert.DoesNotContain(Line, 'default', 'the line: ' + Line);
end;

procedure TVersionTests.GapNoDefault(const Platf: string);
begin
  // source: Int (no default), IntDef (default 5), IntNoDef (nodefault). `nodefault` isn't in a
  // DCU: a unit with it compiles to the same bytes as one without (checked, Delphi 13 Win64),
  // so IntNoDef can only come out as Int does
  var Text := Read('TestGaps', Platf).Text;
  Assert.DoesNotContain(LineWith(Text, 'property Int:'), 'default', 'Int');
  Assert.Contains(LineWith(Text, 'property IntDef'), 'default $5', 'IntDef');
  Assert.DoesNotContain(LineWith(Text, 'property IntNoDef'), 'default', 'IntNoDef');
end;

procedure WriteExpected;
begin
  for var V in AllVersions do
    for var P in Platforms do
    begin
      if not DirectoryExists(RtlDir(V, P)) then
      begin
        Writeln('Delphi ', V.Name, ' ', P, ': RTL not installed, skipped');
        Continue;
      end;
      for var U in UnitNames do
      begin
        var F := ExpectedFile(V, U, P);
        ForceDirectories(ExtractFilePath(F));
        var R := ReadUnit(V, U, P);
        if R.Error = '' then
          TFile.WriteAllText(F, R.Text, TUTF8Encoding.Create(False))
        else
        begin
          // a unit that doesn't read gets no expected output: its comparison fails, rather
          // than passing on output that is wrong
          if FileExists(F) then
            TFile.Delete(F);
          Writeln('Delphi ', V.Name, ' ', P, ' ', U, ': NOT WRITTEN, ', R.Error);
        end;
      end;
      Writeln('Delphi ', V.Name, ' ', P, ': written');
    end;
end;

initialization
  TDUnitX.RegisterTestFixture(TDelphi103);
  TDUnitX.RegisterTestFixture(TDelphi11);
  TDUnitX.RegisterTestFixture(TDelphi12);
  TDUnitX.RegisterTestFixture(TDelphi13);
end.
