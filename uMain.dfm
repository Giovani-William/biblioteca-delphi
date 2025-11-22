object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'Sistema de Biblioteca'
  ClientHeight = 442
  ClientWidth = 628
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poScreenCenter
  TextHeight = 15
  object MainMenu1: TMainMenu
    Left = 296
    Top = 200
    object Cadastros1: TMenuItem
      Caption = 'Cadastros'
      object Autores1: TMenuItem
        Caption = 'Autores'
        OnClick = Autores1Click
      end
      object Editoras1: TMenuItem
        Caption = 'Editoras'
        OnClick = Editoras1Click
      end
      object Generos1: TMenuItem
        Caption = 'Generos'
        OnClick = Generos1Click
      end
      object Livros1: TMenuItem
        Caption = 'Livros'
        OnClick = Livros1Click
      end
      object Usuarios1: TMenuItem
        Caption = 'Usuarios'
        OnClick = Usuarios1Click
      end
      object Sair1: TMenuItem
        Caption = 'Sair'
        OnClick = Sair1Click
      end
    end
  end
end
