inherited DSalonCadastro: TDSalonCadastro
  PixelsPerInch = 120
  object Connection: TFDConnection
    Params.Strings = (
      'User_Name=root'
      'Password=newGERACAO@25db'
      'Server=localhost'
      'Database=dsalon'
      'DriverID=mySQL')
    Connected = True
    LoginPrompt = False
    Left = 72
    Top = 32
  end
  object QryPesquisa: TFDQuery
    Connection = Connection
    SQL.Strings = (
      '')
    Left = 88
    Top = 104
  end
  object QryCadastro: TFDQuery
    Connection = Connection
    Left = 152
    Top = 24
  end
  object QryRecordCount: TFDQuery
    Connection = Connection
    SQL.Strings = (
      ''
      '')
    Left = 264
    Top = 24
    object QryRecordCountCOUNTALL: TLargeintField
      FieldName = 'COUNTALL'
    end
  end
end
