program GeorgianNameTransliterator;

uses
  Vcl.Forms,
  MainForm in 'MainForm.pas' {FormMain},
  GeorgianTranslit in 'GeorgianTranslit.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
