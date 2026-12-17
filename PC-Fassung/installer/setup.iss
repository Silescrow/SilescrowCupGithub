; SILESCROW CUP – Windows-Installationsfenster (Inno Setup)
; Kleines Fenster im Querformat: Bild vom Hauptbildschirm, Installationsbalken mit Prozentzahl.
#define AppName "SILESCROW CUP"
#ifndef AppVersion
  #define AppVersion "1.0"
#endif

[Setup]
AppId={{9C2D4E6F-1A3B-4C5D-8E7F-5C0C0F5C0C01}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=Silescrow
SetupIconFile=icon.ico
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
OutputDir=..\dist
OutputBaseFilename=SILESCROW.CUP.Setup
Compression=lzma2/max
SolidCompression=no
LZMAUseSeparateProcess=yes
WizardStyle=classic
ShowLanguageDialog=yes
LanguageDetectionMethod=uilanguage
WizardSizePercent=100
ArchitecturesInstallIn64BitMode=x64compatible
ArchitecturesAllowed=x64compatible
UninstallDisplayName={#AppName}
UninstallDisplayIcon={app}\SILESCROW CUP.exe

[Languages]
Name: "de"; MessagesFile: "compiler:Languages\German.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "tr"; MessagesFile: "compiler:Languages\Turkish.isl"
Name: "zh"; MessagesFile: "ChineseSimplified.isl"
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "fr"; MessagesFile: "compiler:Languages\French.isl"
Name: "pl"; MessagesFile: "compiler:Languages\Polish.isl"
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "pt"; MessagesFile: "compiler:Languages\Portuguese.isl"
Name: "ja"; MessagesFile: "compiler:Languages\Japanese.isl"

[CustomMessages]
de.Done=SILESCROW CUP wurde installiert. Viel Spaß!
en.Done=SILESCROW CUP has been installed. Have fun!
tr.Done=SILESCROW CUP yüklendi. İyi eğlenceler!
zh.Done=SILESCROW CUP 已安装。祝你玩得开心！
ru.Done=SILESCROW CUP установлена. Приятной игры!
fr.Done=SILESCROW CUP est installé. Amuse-toi bien !
pl.Done=SILESCROW CUP zostało zainstalowane. Miłej zabawy!
es.Done=SILESCROW CUP se ha instalado. ¡Diviértete!
pt.Done=SILESCROW CUP foi instalado. Diverte-te!
ja.Done=SILESCROW CUP のインストールが完了しました。楽しんでね！
de.StartNow=SILESCROW CUP jetzt starten
en.StartNow=Start SILESCROW CUP now
tr.StartNow=SILESCROW CUP'ı şimdi başlat
zh.StartNow=立即启动 SILESCROW CUP
ru.StartNow=Запустить SILESCROW CUP
fr.StartNow=Lancer SILESCROW CUP maintenant
pl.StartNow=Uruchom teraz SILESCROW CUP
es.StartNow=Iniciar SILESCROW CUP ahora
pt.StartNow=Iniciar SILESCROW CUP agora
ja.StartNow=今すぐ SILESCROW CUP を起動

[Files]
Source: "..\dist\win-unpacked\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "welcome.bmp"; Flags: dontcopy
Source: "install.bmp"; Flags: dontcopy
Source: "finish.bmp"; Flags: dontcopy

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\SILESCROW CUP.exe"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\SILESCROW CUP.exe"

[Run]
Filename: "{app}\SILESCROW CUP.exe"; Description: "{cm:StartNow}"; Flags: nowait postinstall skipifsilent

[Code]
var
  PctLabel: TLabel;

function Img(const FileName: String; Parent: TWinControl; L, T, W, H: Integer): TBitmapImage;
begin
  ExtractTemporaryFile(FileName);
  Result := TBitmapImage.Create(WizardForm);
  Result.Parent := Parent;
  Result.SetBounds(L, T, W, H);
  Result.Stretch := True;
  Result.Bitmap.LoadFromFile(ExpandConstant('{tmp}\') + FileName);
end;

procedure InitializeWizard;
var
  I: TBitmapImage;
begin
  // Willkommen: das ganze Bild im Querformat füllt das Fenster
  WizardForm.WizardBitmapImage.Visible := False;
  I := Img('welcome.bmp', WizardForm.WelcomePage, 0, 0, WizardForm.WelcomePage.Width, WizardForm.WelcomePage.Height);
  I.BringToFront;

  // Installieren: Bild oben, darunter Balken und Prozentzahl
  I := Img('install.bmp', WizardForm.InstallingPage, 0, 0, WizardForm.InstallingPage.Width, ScaleY(150));
  WizardForm.StatusLabel.Top := ScaleY(160);
  WizardForm.FilenameLabel.Visible := False;
  WizardForm.ProgressGauge.Top := ScaleY(182);
  WizardForm.ProgressGauge.Height := ScaleY(22);
  PctLabel := TLabel.Create(WizardForm);
  PctLabel.Parent := WizardForm.InstallingPage;
  PctLabel.AutoSize := False;
  PctLabel.Alignment := taCenter;
  PctLabel.SetBounds(0, ScaleY(210), WizardForm.InstallingPage.Width, ScaleY(22));
  PctLabel.Font.Size := 12;
  PctLabel.Font.Style := [fsBold];
  PctLabel.Caption := '0 %';

  // Fertig: Bild oben, darunter Text und „Jetzt starten“
  WizardForm.WizardBitmapImage2.Visible := False;
  I := Img('finish.bmp', WizardForm.FinishedPage, 0, 0, WizardForm.FinishedPage.Width, ScaleY(200));
  WizardForm.FinishedHeadingLabel.Visible := False;
  WizardForm.FinishedLabel.SetBounds(ScaleX(16), ScaleY(208), WizardForm.FinishedPage.Width - ScaleX(32), ScaleY(40));
  WizardForm.FinishedLabel.Caption := CustomMessage('Done');
  WizardForm.RunList.SetBounds(ScaleX(16), ScaleY(252), WizardForm.FinishedPage.Width - ScaleX(32), ScaleY(40));
end;

procedure CurInstallProgressChanged(CurProgress, MaxProgress: Integer);
begin
  if MaxProgress > 0 then
    PctLabel.Caption := IntToStr((CurProgress * 100) div MaxProgress) + ' %';
end;
