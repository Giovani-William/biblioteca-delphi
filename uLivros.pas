unit uLivros;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.Mask, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, uDM;

type
  TfrmLivros = class(TForm)
    Panel1: TPanel;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Label4: TLabel;
    DBLookupComboBox2: TDBLookupComboBox;
    Label5: TLabel;
    DBLookupComboBox3: TDBLookupComboBox;
    Label6: TLabel;
    DBEdit3: TDBEdit;
    Label7: TLabel;
    DBEdit4: TDBEdit;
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

end.
