unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus;

type
  TfrmMain = class(TForm)
    MainMenu1: TMainMenu;
    Cadastros1: TMenuItem;
    Autores1: TMenuItem;
    Editoras1: TMenuItem;
    Generos1: TMenuItem;
    Livros1: TMenuItem;
    Usuarios1: TMenuItem;
    Sair1: TMenuItem;
    procedure Autores1Click(Sender: TObject);
    procedure Editoras1Click(Sender: TObject);
    procedure Generos1Click(Sender: TObject);
    procedure Livros1Click(Sender: TObject);
    procedure Usuarios1Click(Sender: TObject);
    procedure Sair1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

uses uAutores, uEditoras, uGeneros, uLivros, uUsuarios;

procedure TfrmMain.Autores1Click(Sender: TObject);
begin
  if not Assigned(frmAutores) then
    frmAutores := TfrmAutores.Create(Application);
  frmAutores.Show;
end;

procedure TfrmMain.Editoras1Click(Sender: TObject);
begin
  if not Assigned(frmEditoras) then
    frmEditoras := TfrmEditoras.Create(Application);
  frmEditoras.Show;
end;

procedure TfrmMain.Generos1Click(Sender: TObject);
begin
  if not Assigned(frmGeneros) then
    frmGeneros := TfrmGeneros.Create(Application);
  frmGeneros.Show;
end;

procedure TfrmMain.Livros1Click(Sender: TObject);
begin
  if not Assigned(frmLivros) then
    frmLivros := TfrmLivros.Create(Application);
  frmLivros.Show;
end;

procedure TfrmMain.Usuarios1Click(Sender: TObject);
begin
  if not Assigned(frmUsuarios) then
    frmUsuarios := TfrmUsuarios.Create(Application);
  frmUsuarios.Show;
end;

procedure TfrmMain.Sair1Click(Sender: TObject);
begin
  Application.Terminate;
end;

end.
