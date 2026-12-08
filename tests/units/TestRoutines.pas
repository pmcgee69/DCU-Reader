unit TestRoutines;

{ A test unit for DCU32INT: routines of most kinds, an exports clause (the entry that Delphi 12
  and 13 write with one more index), and Delphi 13's conditional expression where it exists. }

interface

type
  TIntFunc = function(A: Integer): Integer;
  TNotify = procedure(Sender: TObject) of object;
  TIntRef = reference to function(A: Integer): Integer;

function Twice(A: Integer): Integer;
function Scale(A: Integer; Factor: Integer = 10): Integer; overload;
function Scale(A: Double; Factor: Double = 1.5): Double; overload;
procedure Swap(var A, B: Integer);
procedure Split(const S: string; out Head, Tail: string);
function Clamp(A, Lo, Hi: Integer): Integer; inline;
function MakeAdder(N: Integer): TIntRef;
function Sum(const Items: array of Integer): Integer;
procedure Log(const Args: array of const);
{$IF CompilerVersion >= 37.0}
function Pick(B: Boolean): Integer;
{$IFEND}

implementation

function Twice(A: Integer): Integer;
begin
  Result := A * 2;
end;

function Scale(A: Integer; Factor: Integer): Integer;
begin
  Result := A * Factor;
end;

function Scale(A: Double; Factor: Double): Double;
begin
  Result := A * Factor;
end;

procedure Swap(var A, B: Integer);
begin
  var T := A;
  A := B;
  B := T;
end;

procedure Split(const S: string; out Head, Tail: string);
begin
  Head := Copy(S, 1, 1);
  Tail := Copy(S, 2, MaxInt);
end;

function Clamp(A, Lo, Hi: Integer): Integer;
begin
  if A < Lo then
    Result := Lo
  else if A > Hi then
    Result := Hi
  else
    Result := A;
end;

function MakeAdder(N: Integer): TIntRef;
begin
  Result := function(A: Integer): Integer
    begin
      Result := A + N;
    end;
end;

function Sum(const Items: array of Integer): Integer;
begin
  Result := 0;
  for var I in Items do
    Inc(Result, I);
end;

procedure Log(const Args: array of const);
begin
end;

{$IF CompilerVersion >= 37.0}
function Pick(B: Boolean): Integer;
begin
  Result := if B then 1 else 2;
end;
{$IFEND}

exports
  Twice,
  Swap name 'SwapInts';

end.
