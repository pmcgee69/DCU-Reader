unit AbstractFlags;

{ Which classes does a DCU flag with bit $4, the bit DCU32INT prints as
  `class abstract`? One class of each kind. }

interface

type
  TPlain = class
    procedure P; virtual;
  end;

  TDeclaredAbstract = class abstract
    procedure P; virtual;
  end;

  THasAbstractMethod = class
    procedure P; virtual; abstract;
  end;

  TOverridesAll = class(THasAbstractMethod)
    procedure P; override;
  end;

  TInheritsAbstract = class(THasAbstractMethod)
    procedure Q;
  end;

  TChildOfDeclared = class(TDeclaredAbstract)
  end;

  TSealed = class sealed
  end;

implementation

procedure TPlain.P; begin end;
procedure TDeclaredAbstract.P; begin end;
procedure TOverridesAll.P; begin end;
procedure TInheritsAbstract.Q; begin end;

end.
