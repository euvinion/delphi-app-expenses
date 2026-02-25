unit uUtils;

interface

uses Vcl.StdCtrls, System.SysUtils;

procedure FormatarMoeda(Edit: TEdit);

implementation

procedure FormatarMoeda(Edit: TEdit);
var
  Valor: Currency;
  Texto: string;
begin
  if not Assigned(Edit) then
    Exit;

  Texto := Edit.Text;

  Texto := StringReplace(Texto, '.', '', [rfReplaceAll]);
  Texto := StringReplace(Texto, ',', '', [rfReplaceAll]);
  Texto := StringReplace(Texto, 'R$', '', [rfReplaceAll]);
  Texto := Trim(Texto);

  if Texto = '' then
    Exit;

  Valor := StrToCurrDef(Texto, 0) / 100;

  Edit.OnChange := nil;
  Edit.Text := FormatFloat('#,##0.00', Valor);
  Edit.SelStart := Length(Edit.Text);
end;

end.
