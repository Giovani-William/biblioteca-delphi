unit uUsuarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.Mask, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, uDM, Vcl.Buttons;

type
  TfrmUsuarios = class(TForm)
    pnlCadastro: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    pnlBotoes: TPanel;
    btnNovo: TBitBtn;
    btnSalvar: TBitBtn;
    btnExcluir: TBitBtn;
    btnCancelar: TBitBtn;
    btnSair: TBitBtn;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    FDQuery1: TFDQuery;
    FDQuery1id: TFDAutoIncField;
    FDQuery1nome: TStringField;
    FDQuery1email: TStringField;
    FDQuery1senha: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmUsuarios: TfrmUsuarios;

implementation

{$R *.dfm}

procedure TfrmUsuarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  frmUsuarios := nil;
end;

procedure TfrmUsuarios.FormCreate(Sender: TObject);
begin
  FDQuery1.Open;
end;

procedure TfrmUsuarios.btnNovoClick(Sender: TObject);
begin
  FDQuery1.Append;
  DBEdit2.SetFocus;
end;

procedure TfrmUsuarios.btnSalvarClick(Sender: TObject);
begin
  if FDQuery1.State in [dsEdit, dsInsert] then
  begin
    FDQuery1.Post;
    FDQuery1.Refresh;
  end;
end;

procedure TfrmUsuarios.btnExcluirClick(Sender: TObject);
begin
  if not FDQuery1.IsEmpty then
    if MessageDlg('Deseja realmente excluir?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      FDQuery1.Delete;
end;

procedure TfrmUsuarios.btnCancelarClick(Sender: TObject);
begin
  if FDQuery1.State in [dsEdit, dsInsert] then
    FDQuery1.Cancel;
end;

procedure TfrmUsuarios.btnSairClick(Sender: TObject);
begin
  Close;
end;

end.
