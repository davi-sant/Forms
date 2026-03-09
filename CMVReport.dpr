program CMVReport;

uses
  Vcl.Forms,
  UCMVReport in 'UCMVReport.pas' {frmCMVReport};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmCMVReport, frmCMVReport);
  Application.Run;
end.
