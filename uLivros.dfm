object frmLivros: TfrmLivros
  Left = 0
  Top = 0
  Caption = 'Cadastro de Livros'
  ClientHeight = 450
  ClientWidth = 700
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
    Width = 700
    Height = 41
    Align = alTop
    TabOrder = 0
    object DBNavigator1: TDBNavigator
      Left = 10
      Top = 8
      Width = 240
      Height = 25
      DataSource = dsLivros
      TabOrder = 0
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 200
    Width = 700
    Height = 250
    Align = alBottom
    DataSource = dsLivros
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
    DataSource = dsLivros
    ReadOnly = True
    TabOrder = 2
  end
  object DBEdit2: TDBEdit
    Left = 96
    Top = 72
    Width = 300
    Height = 23
    DataField = 'titulo'
    DataSource = dsLivros
    TabOrder = 3
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 24
    Top = 120
    Width = 200
    Height = 23
    DataField = 'id_editora'
    DataSource = dsLivros
    KeyField = 'id'
    ListField = 'nome'
    ListSource = dsEditoras
    TabOrder = 4
  end
  object DBLookupComboBox2: TDBLookupComboBox
    Left = 240
    Top = 120
    Width = 200
    Height = 23
    DataField = 'id_autor'
    DataSource = dsLivros
    KeyField = 'id'
    ListField = 'nome'
    ListSource = dsAutores
    TabOrder = 5
  end
  object DBLookupComboBox3: TDBLookupComboBox
    Left = 460
    Top = 120
    Width = 200
    Height = 23
    DataField = 'id_genero'
    DataSource = dsLivros
    KeyField = 'id'
    ListField = 'nome'
    ListSource = dsGeneros
    TabOrder = 6
  end
  object DBEdit3: TDBEdit
    Left = 24
    Top = 168
    Width = 100
    Height = 23
    DataField = 'data_cadastro'
    DataSource = dsLivros
    TabOrder = 7
  end
  object DBEdit4: TDBEdit
    Left = 140
    Top = 168
    Width = 100
    Height = 23
    DataField = 'valor'
    DataSource = dsLivros
    TabOrder = 8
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
    Caption = 'Titulo'
  end
  object Label3: TLabel
    Left = 24
    Top = 99
    Width = 38
    Height = 15
    Caption = 'Editora'
  end
  object Label4: TLabel
    Left = 240
    Top = 99
    Width = 30
    Height = 15
    Caption = 'Autor'
  end
  object Label5: TLabel
    Left = 460
    Top = 99
    Width = 38
    Height = 15
    Caption = 'Genero'
  end
  object Label6: TLabel
    Left = 24
    Top = 147
    Width = 74
    Height = 15
    Caption = 'Data Cadastro'
  end
  object Label7: TLabel
    Left = 140
    Top = 147
    Width = 26
    Height = 15
    Caption = 'Valor'
  end
  object dsLivros: TDataSource
    DataSet = qryLivros
    Left = 600
    Top = 16
  end
  object qryLivros: TFDQuery
    Connection = DM.FDConnection1
    SQL.Strings = (
      'SELECT * FROM livros')
    Left = 536
    Top = 16
    object qryLivrosid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryLivrostitulo: TStringField
      FieldName = 'titulo'
      Origin = 'titulo'
      Required = True
      Size = 200
    end
    object qryLivrosid_editora: TIntegerField
      FieldName = 'id_editora'
      Origin = 'id_editora'
    end
    object qryLivrosid_autor: TIntegerField
      FieldName = 'id_autor'
      Origin = 'id_autor'
    end
    object qryLivrosid_genero: TIntegerField
      FieldName = 'id_genero'
      Origin = 'id_genero'
    end
    object qryLivrosdata_cadastro: TDateField
      FieldName = 'data_cadastro'
      Origin = 'data_cadastro'
    end
    object qryLivrosvalor: TBCDField
      FieldName = 'valor'
      Origin = 'valor'
      Precision = 10
      Size = 2
    end
  end
  object dsEditoras: TDataSource
    DataSet = qryEditoras
    Left = 600
    Top = 64
  end
  object qryEditoras: TFDQuery
    Connection = DM.FDConnection1
    SQL.Strings = (
      'SELECT * FROM editoras')
    Left = 536
    Top = 64
  end
  object dsAutores: TDataSource
    DataSet = qryAutores
    Left = 600
    Top = 112
  end
  object qryAutores: TFDQuery
    Connection = DM.FDConnection1
    SQL.Strings = (
      'SELECT * FROM autores')
    Left = 536
    Top = 112
  end
  object dsGeneros: TDataSource
    DataSet = qryGeneros
    Left = 600
    Top = 160
  end
  object qryGeneros: TFDQuery
    Connection = DM.FDConnection1
    SQL.Strings = (
      'SELECT * FROM generos')
    Left = 536
    Top = 160
  end
end
