object frmEditoras: TfrmEditoras
  Left = 0
  Top = 0
  Caption = 'Cadastro de Editoras'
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
  object pnlCadastro: TPanel
    Left = 0
    Top = 0
    Width = 600
    Height = 150
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 24
      Width = 11
      Height = 15
      Caption = 'ID'
    end
    object Label2: TLabel
      Left = 24
      Top = 70
      Width = 33
      Height = 15
      Caption = 'Nome'
    end
    object DBEdit1: TDBEdit
      Left = 24
      Top = 45
      Width = 50
      Height = 23
      DataField = 'id'
      DataSource = DataSource1
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 24
      Top = 91
      Width = 300
      Height = 23
      DataField = 'nome'
      DataSource = DataSource1
      TabOrder = 1
    end
  end
  object pnlBotoes: TPanel
    Left = 0
    Top = 150
    Width = 600
    Height = 50
    Align = alTop
    TabOrder = 1
    object btnNovo: TBitBtn
      Left = 24
      Top = 12
      Width = 75
      Height = 25
      Caption = 'Novo'
      TabOrder = 0
      OnClick = btnNovoClick
    end
    object btnSalvar: TBitBtn
      Left = 105
      Top = 12
      Width = 75
      Height = 25
      Caption = 'Salvar'
      TabOrder = 1
      OnClick = btnSalvarClick
    end
    object btnExcluir: TBitBtn
      Left = 186
      Top = 12
      Width = 75
      Height = 25
      Caption = 'Excluir'
      TabOrder = 2
      OnClick = btnExcluirClick
    end
    object btnCancelar: TBitBtn
      Left = 267
      Top = 12
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 3
      OnClick = btnCancelarClick
    end
    object btnSair: TBitBtn
      Left = 348
      Top = 12
      Width = 75
      Height = 25
      Caption = 'Sair'
      TabOrder = 4
      OnClick = btnSairClick
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 200
    Width = 600
    Height = 200
    Align = alClient
    DataSource = DataSource1
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object DataSource1: TDataSource
    DataSet = FDQuery1
    Left = 416
    Top = 56
  end
  object FDQuery1: TFDQuery
    Connection = DM.FDConnection1
    SQL.Strings = (
      'SELECT * FROM editoras')
    Left = 344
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
  end
end
