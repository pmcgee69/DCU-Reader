unit TestTypes;

{ A test unit for DCU32INT: declarations of most kinds, compiled by each Delphi version in
  tests/build-dcus.cmd. Managed records only where the compiler has them (10.4 and later). }

interface

uses
  System.SysUtils;

type
  TColour = (Red, Green, Blue);
  TCode = (cdLow = 1, cdMid = 5, cdHigh = 10);
  TColours = set of TColour;
  TPercent = 0..100;
  TLetter = 'A'..'Z';

  TPoint3 = record
    X, Y, Z: Integer;
    function Length: Double;
    class operator Add(const A, B: TPoint3): TPoint3;
    class operator Equal(const A, B: TPoint3): Boolean;
  end;

  TVariantRec = record
    Kind: Byte;
    case Integer of
      0: (AsInt: Integer);
      1: (AsSingle: Single);
  end;

{$IF CompilerVersion >= 34.0}
  TManaged = record
    Name: string;
    class operator Initialize(out Dest: TManaged);
  end;
{$IFEND}

  IShape = interface
    ['{6F1D3A52-8C11-4B6E-9A7D-1E2F3A4B5C6D}']
    function Area: Double;
  end;

  TShape = class(TInterfacedObject, IShape)
  strict private
    FName: string;
  private
    class var FCount: Integer;
  protected
    function GetItem(Index: Integer): Integer; virtual;
  public
    type
      TKind = (skRound, skSquare);
    constructor Create(const AName: string);
    destructor Destroy; override;
    function Area: Double; virtual; abstract;
    property Name: string read FName write FName;
    property Items[Index: Integer]: Integer read GetItem; default;
    class property Count: Integer read FCount;
  end;

  TCircle = class sealed(TShape)
  public
    Radius: Double;
    function Area: Double; override;
  end;

  TColourHelper = record helper for TColour
    function ToString: string;
  end;

  TShapeClass = class of TShape;
  PPoint3 = ^TPoint3;

const
  Answer = 42;
  Pi2 = 6.28318;
  Greeting = 'hello';
  Primaries: TColours = [Red, Green, Blue];
  Origin: TPoint3 = (X: 0; Y: 0; Z: 0);
  Mask = $FF00;

resourcestring
  SNotFound = 'Not found';

var
  ShapeCount: Integer;

implementation

function TPoint3.Length: Double;
begin
  Result := Sqrt(Sqr(X) + Sqr(Y) + Sqr(Z));
end;

class operator TPoint3.Add(const A, B: TPoint3): TPoint3;
begin
  Result.X := A.X + B.X; Result.Y := A.Y + B.Y; Result.Z := A.Z + B.Z;
end;

class operator TPoint3.Equal(const A, B: TPoint3): Boolean;
begin
  Result := (A.X = B.X) and (A.Y = B.Y) and (A.Z = B.Z);
end;

{$IF CompilerVersion >= 34.0}
class operator TManaged.Initialize(out Dest: TManaged);
begin
  Dest.Name := 'new';
end;
{$IFEND}

constructor TShape.Create(const AName: string);
begin
  inherited Create;
  FName := AName;
  Inc(FCount);
end;

destructor TShape.Destroy;
begin
  Dec(FCount);
  inherited;
end;

function TShape.GetItem(Index: Integer): Integer;
begin
  Result := Index;
end;

function TCircle.Area: Double;
begin
  Result := Pi * Radius * Radius;
end;

function TColourHelper.ToString: string;
const
  Names: array[TColour] of string = ('Red', 'Green', 'Blue');
begin
  Result := Names[Self];
end;

end.
