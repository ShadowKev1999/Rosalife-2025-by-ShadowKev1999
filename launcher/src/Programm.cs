using System;
using System.Diagnostics;
using System.Net;
using System.Reflection;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using System.Windows.Markup;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Threading;

namespace Rosalife
{
    internal static class Programm
    {
        [STAThread]
        private static void Main()
        {
            new Application().Run(new Launcher().Fenster);
        }
    }

    internal sealed class Launcher
    {
        public readonly Window Fenster;
        private readonly TextBox name;
        private readonly TextBlock ordnerText, meldung, statusText, statusDetails;
        private readonly Button spielen;
        private readonly System.Windows.Shapes.Shape punkt;
        private string ordner;

        public Launcher()
        {
            Assembly a = Assembly.GetExecutingAssembly();
            using (var s = a.GetManifestResourceStream("Fenster.xaml")) Fenster = (Window)XamlReader.Load(s);
            using (var s = a.GetManifestResourceStream("icon.ico"))
                Fenster.Icon = BitmapFrame.Create(s, BitmapCreateOptions.None, BitmapCacheOption.OnLoad);

            name = Finde<TextBox>("Spielername");
            ordnerText = Finde<TextBlock>("Ordner");
            meldung = Finde<TextBlock>("Meldung");
            statusText = Finde<TextBlock>("StatusText");
            statusDetails = Finde<TextBlock>("StatusDetails");
            spielen = Finde<Button>("Spielen");
            punkt = Finde<System.Windows.Shapes.Shape>("Punkt");

            Finde<Button>("Schliessen").Click += delegate { Fenster.Close(); };
            Finde<Button>("Minimieren").Click += delegate { Fenster.WindowState = WindowState.Minimized; };
            Finde<Button>("OrdnerWaehlen").Click += delegate { OrdnerWaehlen(); };
            Fenster.MouseLeftButtonDown += delegate(object s, MouseButtonEventArgs e)
            {
                if (e.ButtonState == MouseButtonState.Pressed) Fenster.DragMove();
            };
            spielen.Click += async delegate { await Starten(); };

            var ucp = Finde<Button>("Ucp");
            if (Einstellungen.UcpAdresse.Length > 0) ucp.Click += delegate { Oeffnen(Einstellungen.UcpAdresse); };
            else ucp.Visibility = Visibility.Collapsed;

            string alterName, alterOrdner;
            Gemerkt.Laden(out alterName, out alterOrdner);
            name.Text = alterName ?? Spielstart.SampName() ?? "";
            OrdnerSetzen(Spielstart.IstGtaOrdner(alterOrdner) ? alterOrdner : Spielstart.GtaSuchen());

            var uhr = new DispatcherTimer { Interval = TimeSpan.FromSeconds(15) };
            uhr.Tick += async delegate { await StatusLaden(); };
            Fenster.Loaded += async delegate
            {
                name.Focus();
                name.CaretIndex = name.Text.Length;
                uhr.Start();
                await StatusLaden();
            };
            Fenster.Closed += delegate { uhr.Stop(); };
        }

        private T Finde<T>(string n) where T : class { return (T)Fenster.FindName(n); }

        private void OrdnerSetzen(string neu)
        {
            ordner = neu;
            ordnerText.Text = neu ?? "GTA San Andreas nicht gefunden";
            ordnerText.ToolTip = neu;
        }

        private bool OrdnerWaehlen()
        {
            var dialog = new Microsoft.Win32.OpenFileDialog
            {
                Title = "Wähle die gta_sa.exe in deinem Ordner von GTA San Andreas",
                Filter = "GTA San Andreas|gta_sa.exe"
            };
            if (ordner != null) dialog.InitialDirectory = ordner;
            if (dialog.ShowDialog(Fenster) != true) return false;
            OrdnerSetzen(System.IO.Path.GetDirectoryName(dialog.FileName));
            Melden("", false);
            return true;
        }

        private async Task StatusLaden()
        {
            ServerStatus s = await Task.Run(() => ServerAbfrage.Abfragen(Einstellungen.ServerAdresse, Einstellungen.ServerPort));
            punkt.Fill = Farbe(s != null ? "#7FDBA0" : "#FF9D94");
            statusText.Text = s != null ? "Server ist online" : "Server ist nicht erreichbar";
            statusDetails.Text = s != null
                ? s.Spieler + " von " + s.Plaetze + " Spielern, Ping " + s.Ping + " ms"
                : "Der Launcher prüft alle 15 Sekunden neu.";
        }

        private async Task Starten()
        {
            string n = name.Text.Trim();
            string fehler = Spielstart.NamePruefen(n);
            if (fehler != null) { Melden(fehler, true); name.Focus(); return; }
            if (!Spielstart.IstGtaOrdner(ordner) && !OrdnerWaehlen())
            {
                Melden("Wähle zuerst die gta_sa.exe deines Spiels aus.", true);
                return;
            }
            if (Spielstart.SpielLaeuft()) { Melden("GTA San Andreas läuft bereits.", true); return; }
            Gemerkt.Speichern(n, ordner);

            spielen.IsEnabled = false;
            Melden("Das Spiel wird gestartet …", false);
            try
            {
                string gta = ordner;
                IPAddress ip = await Task.Run(() =>
                {
                    try { return ServerAbfrage.Aufloesen(Einstellungen.ServerAdresse); }
                    catch (Exception) { return null; }
                });
                if (ip == null) { Melden("Die Serveradresse wurde nicht gefunden. Prüfe deine Internetverbindung.", true); return; }

                Startplan plan = Spielstart.Planen(Spielstart.OpenMpSuchen(), Spielstart.OmpClientVorhanden(),
                    gta, n, ip.ToString(), Einstellungen.ServerPort);
                if (plan.Weg == Startweg.KeinClient)
                {
                    Melden("Dir fehlt noch open.mp, damit GTA online läuft. Installiere es und klicke dann wieder auf Spielen.", true);
                    if (MessageBox.Show(Fenster, "Zum Spielen brauchst du das kostenlose open.mp. Soll die Seite " +
                            Einstellungen.OpenMpSeite + " geöffnet werden?", "open.mp fehlt",
                            MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
                        Oeffnen(Einstellungen.OpenMpSeite);
                    return;
                }

                fehler = await Task.Run(() => Spielstart.Ausfuehren(plan, gta, n));
                if (fehler != null) Melden(fehler, true);
                else if (plan.Weg == Startweg.OpenMpFenster)
                    Melden("open.mp richtet beim ersten Mal noch Dateien ein. Trag dort deinen Namen ein und verbinde dich.", false);
                else
                {
                    Melden("Viel Spaß auf Rosalife!", false);
                    Fenster.WindowState = WindowState.Minimized;
                }
            }
            finally { spielen.IsEnabled = true; }
        }

        private void Melden(string text, bool fehler)
        {
            meldung.Foreground = Farbe(fehler ? "#FF9D94" : "#CFAAC2");
            meldung.Text = text;
        }

        private void Oeffnen(string adresse)
        {
            try { using (Process.Start(new ProcessStartInfo(adresse) { UseShellExecute = true })) { } }
            catch (Exception) { Melden("Der Browser ließ sich nicht öffnen: " + adresse, true); }
        }

        private static Brush Farbe(string hex) { return (Brush)new BrushConverter().ConvertFromString(hex); }
    }
}
