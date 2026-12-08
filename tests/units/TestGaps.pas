unit TestGaps;

{ A test unit for DCU32INT: one small case for each thing the reader gets wrong or loses, as
  found by the first run of the tests (9 Dec 2026). The tests (GapXxx in DCU32INT.Tests.pas)
  state what the output should say; each fails until the reader is fixed. }

interface

type
  // Win64: DCU_In's TMemStrRef, an old-style object with fields, a method and a property,
  // doesn't read ("Negative block size" / "Wrong block size"); Win32 does
  TOldObject = object
  protected
    FChars: PAnsiChar;
    FLen: Cardinal;
  public
    function S: AnsiString;
    property Len: Cardinal read FLen;
  end;

  // the same object without the property, and without the method: which part breaks it
  TOldObjectNoProp = object
  protected
    FLen: Cardinal;
  public
    function S: AnsiString;
  end;

  TOldObjectFieldsOnly = object
    FLen: Cardinal;
  end;

  // an abstract method shows as `virtual` without `abstract`
  TWithAbstract = class
  public
    procedure DoIt; virtual; abstract;
    procedure Concrete; virtual;
  end;

  // a class property shows as a plain property
  TWithClassProp = class
  private
    class var FCount: Integer;
  public
    class property Count: Integer read FCount;
  end;

  // a string property gets a `default $0` it doesn't have
  TWithProps = class
  private
    FStr: string;
    FInt: Integer;
    FIntDef: Integer;
    FIntNoDef: Integer;
  public
    property Str: string read FStr write FStr;
    property Int: Integer read FInt write FInt;
    property IntDef: Integer read FIntDef write FIntDef default 5;
    property IntNoDef: Integer read FIntNoDef write FIntNoDef nodefault;
  end;

// an out parameter shows as var
procedure GetOut(out Value: Integer);
procedure GetVar(var Value: Integer);
procedure GetOutString(out Value: string);

function MakeOld: TOldObject;

implementation

function TOldObject.S: AnsiString;
begin
  SetString(Result, FChars, FLen);
end;

function TOldObjectNoProp.S: AnsiString;
begin
  Result := '';
end;

procedure TWithAbstract.Concrete;
begin
end;

procedure GetOut(out Value: Integer);
begin
  Value := 1;
end;

procedure GetVar(var Value: Integer);
begin
  Inc(Value);
end;

procedure GetOutString(out Value: string);
begin
  Value := 'x';
end;

function MakeOld: TOldObject;
begin
  Result.FChars := nil;
  Result.FLen := 0;
end;

end.
