unit TestGenerics;

{ A test unit for DCU32INT: generic types, constraints, generic methods and their instances. }

interface

uses
  System.Generics.Collections;

type
  TBox<T> = class
  private
    FValue: T;
  public
    constructor Create(const AValue: T);
    property Value: T read FValue;
  end;

  TPair2<K, V> = record
    Key: K;
    Value: V;
  end;

  TOwnerOf<T: class, constructor> = class
    function Make: T;
  end;

  ICompare<T> = interface
    function Compare(const A, B: T): Integer;
  end;

  TUtil = class
    class function Max<T>(const A, B: T; const Cmp: ICompare<T>): T; static;
    class function Count<T>(const Items: array of T): Integer; static;
  end;

  TIntBox = TBox<Integer>;
  TNames = TList<string>;

function SumAll(const Items: TList<Integer>): Integer;

implementation

constructor TBox<T>.Create(const AValue: T);
begin
  inherited Create;
  FValue := AValue;
end;

function TOwnerOf<T>.Make: T;
begin
  Result := T.Create;
end;

class function TUtil.Max<T>(const A, B: T; const Cmp: ICompare<T>): T;
begin
  if Cmp.Compare(A, B) >= 0 then
    Result := A
  else
    Result := B;
end;

class function TUtil.Count<T>(const Items: array of T): Integer;
begin
  Result := Length(Items);
end;

function SumAll(const Items: TList<Integer>): Integer;
begin
  Result := 0;
  for var I in Items do
    Inc(Result, I);
end;

end.
