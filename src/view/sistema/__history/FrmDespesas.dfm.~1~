object FormDespesas: TFormDespesas
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Sistema de Despesas'
  ClientHeight = 562
  ClientWidth = 761
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clScrollBar
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object GB: TGroupBox
    Left = 16
    Top = 88
    Width = 729
    Height = 153
    Caption = ' Nova Despesa '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 520
      Top = 38
      Width = 27
      Height = 15
      Caption = 'Data:'
    end
    object Label3: TLabel
      Left = 13
      Top = 38
      Width = 54
      Height = 15
      Caption = 'Descri'#231#227'o:'
    end
    object Label4: TLabel
      Left = 397
      Top = 38
      Width = 29
      Height = 15
      Caption = 'Valor:'
    end
    object DateTime: TDateTimePicker
      Left = 520
      Top = 56
      Width = 113
      Height = 23
      Date = 46075.000000000000000000
      Time = 0.859582164353923900
      ShowCheckbox = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
    end
    object cbPago: TCheckBox
      Left = 648
      Top = 59
      Width = 49
      Height = 17
      Caption = 'Pago'
      TabOrder = 1
    end
    object EdtDesc: TEdit
      Left = 13
      Top = 56
      Width = 364
      Height = 23
      TabOrder = 2
    end
    object EdtValor: TEdit
      Left = 397
      Top = 56
      Width = 108
      Height = 23
      NumbersOnly = True
      TabOrder = 3
      TextHint = '0,00'
      OnChange = EdtValorChange
    end
    object btnCadastrar: TBitBtn
      Left = 13
      Top = 104
      Width = 364
      Height = 33
      Caption = 'Cadastrar Despesas'
      TabOrder = 4
      OnClick = btnCadastrarClick
    end
    object btnCancelar: TBitBtn
      Left = 397
      Top = 104
      Width = 108
      Height = 33
      Caption = 'Cancelar'
      TabOrder = 5
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 761
    Height = 65
    Align = alTop
    Color = clHotLight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clInactiveBorder
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 1
    object Label1: TLabel
      Left = 256
      Top = 18
      Width = 238
      Height = 28
      Caption = 'CONTROLE DE DESPESAS'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveBorder
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object GbLista: TGroupBox
    Left = 16
    Top = 264
    Width = 729
    Height = 273
    Caption = ' Lista de Despesas '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 2
    object Grid: TDBGrid
      Left = 13
      Top = 24
      Width = 700
      Height = 233
      DataSource = DM.DS
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clBlack
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
  end
end
