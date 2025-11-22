program LibrarySystem;

uses
  Vcl.Forms,
  uMain in 'uMain.pas' {frmMain},
  uDM in 'uDM.pas' {DM: TDataModule},
  uAutores in 'uAutores.pas' {frmAutores},
  uEditoras in 'uEditoras.pas' {frmEditoras},
  uGeneros in 'uGeneros.pas' {frmGeneros},
  uLivros in 'uLivros.pas' {frmLivros},
  uUsuarios in 'uUsuarios.pas' {frmUsuarios};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
