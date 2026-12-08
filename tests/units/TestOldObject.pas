unit TestOldObject;

{ A test unit for DCU32INT: old-style objects. On Win64 the reader fails on an object with an
  8-byte-aligned field (Pointer, any pointer type, Int64, NativeInt): "Wrong block size" or
  "Negative block size in member list". Two Cardinals (8 bytes, 4-aligned) read, and a record,
  a class or a variable with the same field read. Win32 reads them all. Found through DCU_In's
  TMemStrRef (TFull here, the same shape); narrowed on Delphi 13, 9 Dec 2026. }

interface

type
  TCardinals = object
    F, G: Cardinal;
  end;

  TPointerField = object
    F: Pointer;
  end;

  TInt64Field = object
    F: Int64;
  end;

  TFull = object
  protected
    FChars: PAnsiChar;
    FLen: Cardinal;
  public
    function S: AnsiString;
    property Len: Cardinal read FLen;
  end;

implementation

function TFull.S: AnsiString;
begin
  SetString(Result, FChars, FLen);
end;

end.
