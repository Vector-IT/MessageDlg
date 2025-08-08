unit MsgDlgReg;

interface

uses
  SysUtils, Windows, Graphics, Forms, Dialogs, ExtCtrls, Controls, StdCtrls,
  Buttons,  Classes, Gauges, DesignIntf, DesignEditors;

type
  TfmMsgEditor = class(TForm)
    Msg: TMemo;
    Panel1: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
  end;

 TMsgProperty = class(TStringProperty)
  public
    procedure Edit; override;
    function GetAttributes: TPropertyAttributes; override;
    function GetEditLimit: Integer; override;
  end;

procedure Register;

implementation

uses
  TypInfo, Registry, IniFiles, Math, Consts, MsgDlg;

{$R *.DFM}

{ TMsgProperty }

//------------------------------------------------------------------------------
procedure TMsgProperty.Edit;
var
  Editor: TfmMsgEditor;

begin
  Editor := TfmMsgEditor.Create(Application);

  try
    Editor.Msg.Text := GetStrValue;

    if Editor.ShowModal = mrOK then
      SetStrValue(Editor.Msg.Text);
  finally
    Editor.Free;
  end;
end;


//------------------------------------------------------------------------------
function TMsgProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paDialog,paMultiSelect,paAutoUpdate];
end;


{ TfmMsgEditor }

//------------------------------------------------------------------------------
procedure TfmMsgEditor.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then begin
    Key := #0;

    Close;
  end;
end;


//------------------------------------------------------------------------------
function TMsgProperty.GetEditLimit: Integer;
begin
  Result := 10000;
end;


//------------------------------------------------------------------------------
procedure Register;
var
  TabName: String;

begin
  TabName := '';

  with TIniFile.Create('MSGDLG.INI') do begin
    try
      TabName := ReadString('MessageDlg','ControlsTab','');

      if TabName = '' then
        TabName := InputBox('Install TMessageDlg to','Component palette tab name','Dialogs');

      if TabName = '' then
        TabName := 'Dialogs';

      WriteString('MessageDlg','ControlsTab',TabName);

    finally
      Free;
    end;
  end;

  if TabName = '' then
    TabName := 'Dialogs';

  RegisterPropertyEditor(TypeInfo(String),TMessageDlg,'Msg', TMsgProperty);
  RegisterComponents(TabName,[TMessageDlg]);
end;


end.
