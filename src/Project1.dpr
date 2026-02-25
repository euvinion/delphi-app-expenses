program Project1;

uses
  Vcl.Forms,
  FrmDespesas in 'view\sistema\FrmDespesas.pas' {FormDespesas},
  Database in 'database\Database.pas' {DM: TDataModule},
  uUtils in 'model\uUtils.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;

  Application.CreateForm(TDM, DM);
  Application.CreateForm(TFormDespesas, FormDespesas);
  Application.Run;
end.
