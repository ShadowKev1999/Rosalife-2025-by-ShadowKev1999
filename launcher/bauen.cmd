@echo off
rem Baut Rosalife-Launcher.exe. Braucht nichts ausser Windows 10 oder 11.
cd /d "%~dp0"
set FW=%WINDIR%\Microsoft.NET\Framework\v4.0.30319
"%FW%\csc.exe" /nologo /codepage:65001 /target:winexe /platform:x86 /optimize+ /warnaserror+ ^
 /out:Rosalife-Launcher.exe /win32icon:src\icon.ico ^
 /resource:src\Fenster.xaml,Fenster.xaml /resource:src\icon.ico,icon.ico ^
 /lib:"%FW%\WPF" /r:WindowsBase.dll /r:PresentationCore.dll /r:PresentationFramework.dll /r:System.Xaml.dll ^
 src\*.cs
if errorlevel 1 (echo Fehler beim Bauen. & exit /b 1)
echo Fertig: %cd%\Rosalife-Launcher.exe
