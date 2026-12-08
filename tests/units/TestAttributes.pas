unit TestAttributes;

{ A test unit for DCU32INT: a custom attribute, and attributes on a class and its members. }

interface

type
  CaptionAttribute = class(TCustomAttribute)
  private
    FText: string;
  public
    constructor Create(const AText: string);
    property Text: string read FText;
  end;

  [Caption('a person')]
  TPerson = class
  private
    [Caption('the name')]
    FName: string;
    [Weak] FFriend: TPerson;
  public
    [Caption('greets')]
    procedure Greet;
    property Name: string read FName write FName;
  end;

implementation

constructor CaptionAttribute.Create(const AText: string);
begin
  inherited Create;
  FText := AText;
end;

procedure TPerson.Greet;
begin
end;

end.
