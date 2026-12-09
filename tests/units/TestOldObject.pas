unit TestOldObject;

{ A test unit for DCU32INT: old-style objects. The reader failed on an object whose alignment
  is 2 or 8 (a Word, SmallInt, Char, Double, Int64, Currency or Extended field, and on Win64 a
  pointer), on Win32 and Win64 alike: "Wrong block size" or "Negative block size in member
  list". Alignment 1 or 4 read, and so did a packed object, a record or a class. The value read
  as a compressed index is one byte (log2 of the alignment): its odd values took a second byte.
  Found through DCU_In's TMemStrRef (TFull here, the same shape; Win64 only, as its pointer is
  4-byte on Win32); narrowed and fixed on Delphi 13, 9 Dec 2026. }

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
