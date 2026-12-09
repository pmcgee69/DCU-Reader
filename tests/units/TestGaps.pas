unit TestGaps;

{ A test unit for DCU32INT: one small case for each thing the reader gets wrong or loses, as
  found in the first expected outputs of the tests (9 Dec 2026). The tests (Gap... in
  DCU32INT.Tests.pas) state what the output should say; each fails until the reader is fixed.
  (Old-style objects, first here, are in TestOldObject.) }

interface

type
  // an abstract method shows as `virtual` without `abstract`
  TWithAbstract = class
  public
    procedure DoIt; virtual; abstract;
    procedure Concrete; virtual;
  end;

  // a class property shows as a plain property: through a class var, and through a static
  // class method
  TWithClassProp = class
  private
    class var FCount: Integer;
    class function GetTotal: Integer; static;
  public
    class property Count: Integer read FCount;
    class property Total: Integer read GetTotal;
  end;

  // a string property gets a `default $0` it doesn't have. (`nodefault` isn't in a DCU at all:
  // IntNoDef compiles to the same bytes as Int)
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

implementation

procedure TWithAbstract.Concrete;
begin
end;

class function TWithClassProp.GetTotal: Integer;
begin
  Result := FCount;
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

end.
