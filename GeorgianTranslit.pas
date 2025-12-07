unit GeorgianTranslit;

interface

uses
  System.SysUtils, System.Classes;

type
  TGeorgianTransliterator = class
  private
    class function GetCharTranslit(const GeorgianChar: string): string;
  public
    class function Transliterate(const GeorgianText: string): string;
    class function TransliterateName(const FirstName, LastName: string): string;
  end;

implementation

class function TGeorgianTransliterator.GetCharTranslit(const GeorgianChar: string): string;
begin
  // Georgian to Latin transliteration (National/BGN system)
  case GeorgianChar of
    'ა': Result := 'a';
    'ბ': Result := 'b';
    'გ': Result := 'g';
    'დ': Result := 'd';
    'ე': Result := 'e';
    'ვ': Result := 'v';
    'ზ': Result := 'z';
    'თ': Result := 't';
    'ი': Result := 'i';
    'კ': Result := 'k';
    'ლ': Result := 'l';
    'მ': Result := 'm';
    'ნ': Result := 'n';
    'ო': Result := 'o';
    'პ': Result := 'p';
    'ჟ': Result := 'zh';
    'რ': Result := 'r';
    'ს': Result := 's';
    'ტ': Result := 't';
    'უ': Result := 'u';
    'ფ': Result := 'p';
    'ქ': Result := 'k';
    'ღ': Result := 'gh';
    'ყ': Result := 'q';
    'შ': Result := 'sh';
    'ჩ': Result := 'ch';
    'ც': Result := 'ts';
    'ძ': Result := 'dz';
    'წ': Result := 'ts';
    'ჭ': Result := 'ch';
    'ხ': Result := 'kh';
    'ჯ': Result := 'j';
    'ჰ': Result := 'h';
  else
    Result := GeorgianChar; // Keep non-Georgian characters as is
  end;
end;

class function TGeorgianTransliterator.Transliterate(const GeorgianText: string): string;
var
  i: Integer;
  CurrentChar: string;
  TranslitChar: string;
begin
  Result := '';
  i := 1;

  while i <= Length(GeorgianText) do
  begin
    // Get current character (handles multi-byte UTF-8)
    CurrentChar := GeorgianText[i];

    // For UTF-8, Georgian characters might be multi-byte
    if Ord(GeorgianText[i]) > 127 then
    begin
      // Handle multi-byte character
      if i < Length(GeorgianText) then
      begin
        CurrentChar := Copy(GeorgianText, i, 2);
        Inc(i);
      end;
    end;

    TranslitChar := GetCharTranslit(CurrentChar);

    // Capitalize first letter of each word
    if (i = 1) or ((i > 1) and (GeorgianText[i-1] = ' ')) then
    begin
      if Length(TranslitChar) > 0 then
        TranslitChar := UpCase(TranslitChar[1]) + Copy(TranslitChar, 2, Length(TranslitChar) - 1);
    end;

    Result := Result + TranslitChar;
    Inc(i);
  end;
end;

class function TGeorgianTransliterator.TransliterateName(const FirstName, LastName: string): string;
var
  TranslitFirstName, TranslitLastName: string;
begin
  TranslitFirstName := Transliterate(Trim(FirstName));
  TranslitLastName := Transliterate(Trim(LastName));

  // Ensure first letters are capitalized
  if Length(TranslitFirstName) > 0 then
    TranslitFirstName := UpCase(TranslitFirstName[1]) + Copy(TranslitFirstName, 2, Length(TranslitFirstName) - 1);

  if Length(TranslitLastName) > 0 then
    TranslitLastName := UpCase(TranslitLastName[1]) + Copy(TranslitLastName, 2, Length(TranslitLastName) - 1);

  Result := TranslitFirstName + ' ' + TranslitLastName;
end;

end.
