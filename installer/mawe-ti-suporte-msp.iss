#define AppName "MAWE TI Suporte"
#define AppVersion "1.5.3"
#define AppPublisher "MAWE TI - mawe.com.br"
#define AppURL "https://mawe.com.br/"

[Setup]
AppId={{9A3E1D7B-2F4C-48E1-B6C5-112233445566}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL=https://suporte.mawe.com.br/
DefaultDirName={autopf}\MAWE TI Suporte
DefaultGroupName={#AppName}
OutputDir=..\SignOutput
OutputBaseFilename=Setup-MAWE-TI-Suporte-MSP
SetupIconFile=..\res\icon.ico
UninstallDisplayIcon={app}\MAWE-TI-Suporte-Rapido.exe
Compression=lzma2/fast
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Tasks]
Name: "desktopicon"; Description: "Criar ícone MAWE TI Suporte na Área de Trabalho"; GroupDescription: "Atalhos:"

[Files]
Source: "..\SignOutput\MAWE-TI-Suporte-Rapido.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\res\icon.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autodesktop}\{#AppName}"; Filename: "{commonpf64}\RustDesk\rustdesk.exe"; IconFilename: "{app}\icon.ico"; Tasks: desktopicon
Name: "{group}\{#AppName}"; Filename: "{commonpf64}\RustDesk\rustdesk.exe"; IconFilename: "{app}\icon.ico"

[Run]
Filename: "{app}\MAWE-TI-Suporte-Rapido.exe"; Parameters: "--silent-install"; StatusMsg: "Instalando serviço MAWE TI Suporte..."; Flags: runhidden waituntilterminated
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -Command ""Start-Sleep -Seconds 5; Remove-Item 'C:\Users\Public\Desktop\RustDesk.lnk','$env:USERPROFILE\Desktop\RustDesk.lnk' -Force -ErrorAction SilentlyContinue; & 'C:\Program Files\RustDesk\rustdesk.exe' --config '==Qfi0TS4skeQRHWyJVcSZzNmJnUqd3ZY1ka2FWdWt2dFFUZ2cnNIR3QPt0Y3BTYiojI5V2aiwiIyJmLt92YuU2dh1mLpBXYts2clRGdzVncv8iOzBHd0hmI6ISawFmIsIici5SbvNmLldXYt5SZ0J3bwV3ciojI5FGblJnIsIici5SbvNmLldXYt5SZ0J3bwV3ciojI0N3boJye'; Start-Sleep -Seconds 2; & 'C:\Program Files\RustDesk\rustdesk.exe' --password 'MAWE@mawe'; Start-Sleep -Seconds 2"""; StatusMsg: "Configurando servidor, API e senha MAWE TI..."; Flags: runhidden waituntilterminated
Filename: "{commonpf64}\RustDesk\rustdesk.exe"; Description: "Abrir {#AppName} agora"; Flags: nowait postinstall skipifsilent
