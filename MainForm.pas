unit MainForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, GeorgianTranslit;

type
  TFormMain = class(TForm)
    lblFirstName: TLabel;
    lblLastName: TLabel;
    edtFirstName: TEdit;
    edtLastName: TEdit;
    btnTransliterate: TButton;
    lblResult: TLabel;
    edtResult: TEdit;
    memoExamples: TMemo;
    lblExamples: TLabel;
    procedure btnTransliterateClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMain: TFormMain;

implementation

{$R *.dfm}

procedure TFormMain.FormCreate(Sender: TObject);
begin
  memoExamples.Lines.Clear;
  memoExamples.Lines.Add('Examples of Georgian names:');
  memoExamples.Lines.Add('');
  memoExamples.Lines.Add('გიორგი ჩიქოვანი -> Giorgi Chiqovani');
  memoExamples.Lines.Add('შალვა მხეცაძე -> Shalva Mkhetsadze');
  memoExamples.Lines.Add('თამარ ბერიძე -> Tamar Beridze');
  memoExamples.Lines.Add('ნინო ღვინჯილია -> Nino Ghvinjilia');
  memoExamples.Lines.Add('ზურაბ ჟვანია -> Zurab Zhvania');
end;

procedure TFormMain.btnTransliterateClick(Sender: TObject);
var
  FirstName, LastName: string;
  TranslitResult: string;
begin
  FirstName := edtFirstName.Text;
  LastName := edtLastName.Text;

  if (Trim(FirstName) = '') or (Trim(LastName) = '') then
  begin
    ShowMessage('Please enter both first name and last name');
    Exit;
  end;

  TranslitResult := TGeorgianTransliterator.TransliterateName(FirstName, LastName);
  edtResult.Text := TranslitResult;
end;

end.
