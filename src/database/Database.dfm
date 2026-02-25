object DM: TDM
  Height = 480
  Width = 640
  object FDManager1: TFDManager
    FormatOptions.AssignedValues = [fvMapRules]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <>
    Active = True
    Left = 304
    Top = 224
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'User_Name=root'
      'Password=1551'
      'Database=despesas'
      'DriverID=MySQL')
    Connected = True
    Left = 376
    Top = 360
  end
  object QryDespesas: TFDQuery
    Active = True
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT * FROM cadastro_despesas;')
    Left = 432
    Top = 264
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 
      'C:\Users\vinid\OneDrive\Desktop\[ SISTEMA DESPESAS ]\src\databas' +
      'e\lib\libmysql.dll'
    Left = 504
    Top = 352
  end
  object DS: TDataSource
    DataSet = QryDespesas
    Left = 128
    Top = 360
  end
  object QryInsert: TFDQuery
    Active = True
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT * FROM cadastro_despesas;')
    Left = 432
    Top = 176
  end
end
