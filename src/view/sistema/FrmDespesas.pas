unit FrmDespesas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  Vcl.Buttons, Vcl.ComCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Database, uUtils;

type
  TFormDespesas = class(TForm)
    GB: TGroupBox;
    Panel1: TPanel;
    Label1: TLabel;
    DateTime: TDateTimePicker;
    cbPago: TCheckBox;
    Label2: TLabel;
    GbLista: TGroupBox;
    Grid: TDBGrid;
    EdtDesc: TEdit;
    EdtValor: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    btnCadastrar: TBitBtn;
    btnCancelar: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure EdtValorChange(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormDespesas: TFormDespesas;

implementation

{$R *.dfm}

procedure TFormDespesas.btnCadastrarClick(Sender: TObject);
var
  Valor: Double;
begin
  if EdtDesc.Text = '' then
  begin
    ShowMessage('Descrição incorreta!');
    EdtDesc.SetFocus;
    Exit;
  end;

  if EdtValor.Text = '' then
  begin
    ShowMessage('Valor incorreto!');
    EdtValor.SetFocus;
    Exit;
  end;

  Valor := StrToFloat(StringReplace(EdtValor.Text, 'R$', '', [rfReplaceAll]));

  try
    DM.QryInsert.Close;
    DM.QryInsert.SQL.Text :=
      'INSERT INTO cadastro_despesas (descricao, valor, data_pagamento, paga) ' +
      'VALUES (:descricao, :valor, :data_pagamento, :paga)';

    DM.QryInsert.ParamByName('descricao').AsString := EdtDesc.Text;
    DM.QryInsert.ParamByName('valor').AsFloat := Valor;
    DM.QryInsert.ParamByName('data_pagamento').AsDate := DateTime.Date;
    DM.QryInsert.ParamByName('paga').AsBoolean := cbPago.Checked;

    DM.QryInsert.ExecSQL;
    DM.QryDespesas.Refresh;

    ShowMessage('Despesa cadastrada com sucesso!');

    EdtDesc.Clear;
    EdtValor.Clear;
    DateTime.Date := Date;
    cbPago.Checked := False;

  except
    on E: Exception do
      ShowMessage('Erro ao cadastrar: ' + E.Message);
  end;
end;

procedure TFormDespesas.EdtValorChange(Sender: TObject);
begin
  EdtValor.OnChange := nil;
  try
    FormatarMoeda(EdtValor);
  finally
    EdtValor.OnChange := EdtValorChange;
  end;
end;

procedure TFormDespesas.FormCreate(Sender: TObject);
begin
  if Assigned(DM) and Assigned(DM.FDConnection1) then
  begin
    if DM.FDConnection1.Connected then
    begin
      DM.QryDespesas.Close;
      DM.QryDespesas.SQL.Text := 'SELECT * FROM cadastro_despesas';
      DM.QryDespesas.Open;
    end
    else
      ShowMessage('Não está conectado no banco de dados!');
  end
  else
    ShowMessage('DataModule não foi criado!');

  DateTime.Date := Date;
end;

end.
