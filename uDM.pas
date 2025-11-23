unit uDM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.PG,
  FireDAC.Phys.PGDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Comp.UI, Vcl.Dialogs;

type
  TDM = class(TDataModule)
    FDConnection1: TFDConnection;
    FDPhysPgDriverLink1: TFDPhysPgDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  // Configure connection at runtime if needed, or rely on DFM
  FDConnection1.Params.DriverID := 'PG';
  FDConnection1.Params.Database := 'biblioteca';
  FDConnection1.Params.UserName := 'postgres';
  FDConnection1.Params.Password := 'postgres'; // Default, user should change
  FDConnection1.Params.Add('Server=localhost');
  
  try
    FDConnection1.Connected := True;
  except
    on E: Exception do
      ShowMessage('Error connecting to database: ' + E.Message);
  end;
end;

end.
