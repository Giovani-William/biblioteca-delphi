object frmUsuarios: TfrmUsuarios
  Left = 0
  Top = 0
  Caption = 'Cadastro de Usuarios'
  ClientHeight = 400
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnCreate = FormCreate
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 600
    Height = 41
    Align = alTop
    TabOrder = 0
    object DBNavigator1: TDBNavigator
      Left = 10
      Top = 8
      Width = 240
      Height = 25
      DataSource = DataSource1
      TabOrder = 0
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 180
    Width = 600
    Height = 220
    Align = alBottom
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object DBEdit1: TDBEdit
    Left = 24
    Top = 72
    Width = 50
    Height = 23
    DataField = 'id'
    DataSource = DataSource1
    ReadOnly = True
    TabOrder = 2
  end
  object DBEdit2: TDBEdit
    Left = 96
    Top = 72
    Width = 300
    Height = 23
    DataField = 'nome'
    DataSource = DataSource1
    TabOrder = 3
  end
  object DBEdit3: TDBEdit
    Left = 24
    Top = 120
    Width = 300
    Height = 23
    DataField = 'email'
    DataSource = DataSource1
    TabOrder = 4
  end
  object DBEdit4: TDBEdit
    Left = 340
    Top = 120
    Width = 150
    Height = 23
    DataField = 'senha'
    DataSource = DataSource1
    PasswordChar = '*'
    TabOrder = 5
  end
  object Label1: TLabel
    Left = 24
    Top = 51
    Width = 11
    Height = 15
    Caption = 'ID'
  end
  object Label2: TLabel
    Left = 96
    Top = 51
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object Label3: TLabel
    Left = 24
    Top = 99
    Width = 34
    Height = 15
    Caption = 'E-mail'
  end
  object Label4: TLabel
    Left = 340
    Top = 99
    Width = 32
    Height = 15
    Caption = 'Senha'
  end
  object DataSource1: TDataSource
    DataSet = FDQuery1
    Left = 516
    Top = 56
  end
  object FDQuery1: TFDQuery
    Connection = DM.FDConnection1
    SQL.Strings = (
      'SELECT * FROM usuarios')
    Left = 444
    Top = 56
    object FDQuery1id: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQuery1nome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 100
    end
    object FDQuery1email: TStringField
      FieldName = 'email'
      Origin = 'email'
      Size = 100
    end
    object FDQuery1senha: TStringField
      FieldName = 'senha'
      Origin = 'senha'
      Size = 50
    end
  end
end
