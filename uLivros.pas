unit uLivros;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.Mask, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, uDM, Vcl.Buttons;

type
  TfrmLivros = class(TForm)
    pnlCadastro: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    DBLookupComboBox3: TDBLookupComboBox;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    pnlBotoes: TPanel;
    btnNovo: TBitBtn;
    btnSalvar: TBitBtn;
    btnExcluir: TBitBtn;
    btnCancelar: TBitBtn;
    btnSair: TBitBtn;
    DBGrid1: TDBGrid;
    dsLivros: TDataSource;
    qryLivros: TFDQuery;
    qryLivrosid: TFDAutoIncField;
    qryLivrostitulo: TStringField;
    qryLivrosid_editora: TIntegerField;
    qryLivrosid_autor: TIntegerField;
    qryLivrosid_genero: TIntegerField;
    qryLivrosdata_cadastro: TDateField;
    qryLivrosvalor: TBCDField;
    dsEditoras: TDataSource;
    qryEditoras: TFDQuery;
    dsAutores: TDataSource;
    qryAutores: TFDQuery;
    dsGeneros: TDataSource;
    qryGeneros: TFDQuery;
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
  frmLivros: TfrmLivros;

implementation

{$R *.dfm}

procedure TfrmLivros.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  frmLivros := nil;
end;

procedure TfrmLivros.FormCreate(Sender: TObject);
begin
  qryEditoras.Open;
  qryAutores.Open;
  qryGeneros.Open;
  qryLivros.Open;
end;

procedure TfrmLivros.btnNovoClick(Sender: TObject);
begin
  qryLivros.Append;
  DBEdit2.SetFocus;
end;

procedure TfrmLivros.btnSalvarClick(Sender: TObject);
begin
  if qryLivros.State in [dsEdit, dsInsert] then
  begin
    qryLivros.Post;
    qryLivros.Refresh;
  end;
end;

procedure TfrmLivros.btnExcluirClick(Sender: TObject);
begin
  if not qryLivros.IsEmpty then
    if MessageDlg('Deseja realmente excluir?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      qryLivros.Delete;
end;

procedure TfrmLivros.btnCancelarClick(Sender: TObject);
begin
  if qryLivros.State in [dsEdit, dsInsert] then
    qryLivros.Cancel;
end;

procedure TfrmLivros.btnSairClick(Sender: TObject);
begin
  Close;
end;

end.
