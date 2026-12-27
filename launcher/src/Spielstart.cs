using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using Microsoft.Win32;

namespace Rosalife
{
    internal enum Startweg { OpenMp, OpenMpFenster, Samp, KeinClient }

    internal sealed class Startplan
    {
        public Startweg Weg;
        public string Programm;
        public string Argumente;
    }

    internal static class Spielstart
    {
        private const int AbgebrochenVomBenutzer = 1223;

        /// <summary>Gibt null zurück, wenn der Name passt, sonst den Hinweis für den Spieler.</summary>
        public static string NamePruefen(string name)
        {
            if (name.Length < 3 || name.Length > 20)
                return "Der Spielername muss 3 bis 20 Zeichen lang sein.";
            if (!Regex.IsMatch(name, @"\A[A-Za-z0-9_\[\]]+\z"))
                return "Im Spielernamen sind nur Buchstaben ohne Umlaute, Ziffern und _ [ ] erlaubt.";
            return null;
        }

        public static bool IstGtaOrdner(string ordner)
        {
            return !string.IsNullOrEmpty(ordner) && File.Exists(Path.Combine(ordner, "gta_sa.exe"));
        }

        public static string GtaSuchen()
        {
            var orte = new List<string>();
            orte.Add(AppDomain.CurrentDomain.BaseDirectory);
            orte.Add(OrdnerVon(Lesen(@"HKEY_CURRENT_USER\Software\SAMP", "gta_sa_exe")));
            orte.Add(OrdnerVon(Lesen(@"HKEY_LOCAL_MACHINE\SOFTWARE\Rockstar Games\GTA San Andreas\Installation", "ExePath")));
            string programme = Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86);
            orte.Add(Path.Combine(programme, @"Rockstar Games\GTA San Andreas"));
            orte.Add(Path.Combine(programme, @"Steam\steamapps\common\Grand Theft Auto San Andreas"));
            string gefunden = orte.FirstOrDefault(IstGtaOrdner);
            return gefunden == null ? null : gefunden.TrimEnd('\\');
        }

        public static string OpenMpSuchen()
        {
            var orte = new List<string>();
            // Eintrag, mit dem open.mp seine omp://-Links öffnet: "C:\...\omp-launcher.exe "%1"
            string befehl = Lesen(@"HKEY_CLASSES_ROOT\omp\shell\open\command", "");
            if (befehl != null)
            {
                int ende = befehl.IndexOf(".exe", StringComparison.OrdinalIgnoreCase);
                if (ende > 0) orte.Add(befehl.Substring(0, ende + 4).Trim('"', ' '));
            }
            foreach (var basis in new[] {
                Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86),
                Environment.GetEnvironmentVariable("ProgramW6432"),
                Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData) })
            {
                if (!string.IsNullOrEmpty(basis))
                    orte.Add(Path.Combine(basis, @"Open Multiplayer Launcher\omp-launcher.exe"));
            }
            return orte.FirstOrDefault(File.Exists);
        }

        public static bool OmpClientVorhanden()
        {
            return File.Exists(Path.Combine(
                Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
                @"mp.open.launcher\omp\omp-client.dll"));
        }

        /// <summary>
        /// Bevorzugt open.mp, sonst SA-MP. Liegt noch keine samp.dll im Spielordner, kann open.mp nicht
        /// direkt starten; dann öffnet sich sein Fenster mit unserem Server und richtet die Dateien ein.
        /// </summary>
        public static Startplan Planen(string openMp, bool ompClient, string gta, string name, string ip, int port)
        {
            string ziel = ip + ":" + port;
            if (openMp != null && File.Exists(Path.Combine(gta, "samp.dll")))
                return new Startplan
                {
                    Weg = Startweg.OpenMp,
                    Programm = openMp,
                    Argumente = "--host " + ip + " --port " + port + " --name " + name +
                                " --gamepath \"" + gta.TrimEnd('\\') + "\"" + (ompClient ? "" : " --no-omp")
                };
            if (openMp != null)
                return new Startplan { Weg = Startweg.OpenMpFenster, Programm = openMp, Argumente = "omp://" + ziel };
            string samp = Path.Combine(gta, "samp.exe");
            if (File.Exists(samp))
                return new Startplan { Weg = Startweg.Samp, Programm = samp, Argumente = ziel };
            return new Startplan { Weg = Startweg.KeinClient };
        }

        public static bool SpielLaeuft()
        {
            Process[] p = Process.GetProcessesByName("gta_sa");
            foreach (var x in p) x.Dispose();
            return p.Length > 0;
        }

        /// <summary>Führt den Plan aus. Gibt null zurück, wenn es geklappt hat, sonst den Hinweis für den Spieler.</summary>
        public static string Ausfuehren(Startplan plan, string gta, string name)
        {
            try
            {
                if (plan.Weg == Startweg.Samp)
                {
                    // SA-MP nimmt den Namen aus der Registry.
                    Registry.SetValue(@"HKEY_CURRENT_USER\Software\SAMP", "PlayerName", name);
                    Registry.SetValue(@"HKEY_CURRENT_USER\Software\SAMP", "gta_sa_exe", Path.Combine(gta, "gta_sa.exe"));
                }
                if (plan.Weg != Startweg.OpenMp)
                {
                    using (Starten(plan, false)) { }
                    return null;
                }

                // open.mp beendet sich mit 0, sobald das Spiel läuft, und sonst mit einem Fehlercode.
                if (Erfolgreich(plan, false)) return null;
                // Meist verlangt GTA Administratorrechte. Hängt schon ein halb gestartetes Spiel, hilft das nicht.
                if (!SpielLaeuft() && Erfolgreich(plan, true)) return null;
                return "open.mp konnte das Spiel nicht starten. Beende GTA im Task-Manager, falls es dort noch läuft, und versuche es erneut.";
            }
            catch (Win32Exception e)
            {
                return e.NativeErrorCode == AbgebrochenVomBenutzer
                    ? "Start abgebrochen, weil die Administratorrechte abgelehnt wurden."
                    : "Start fehlgeschlagen: " + e.Message;
            }
            catch (Exception e)
            {
                return "Start fehlgeschlagen: " + e.Message;
            }
        }

        private static bool Erfolgreich(Startplan plan, bool alsAdmin)
        {
            using (Process p = Starten(plan, alsAdmin))
            {
                if (p == null) return true;
                if (!p.WaitForExit(60000)) return SpielLaeuft();
                return p.ExitCode == 0;
            }
        }

        private static Process Starten(Startplan plan, bool alsAdmin)
        {
            var info = new ProcessStartInfo(plan.Programm, plan.Argumente);
            info.UseShellExecute = true;
            info.WorkingDirectory = Path.GetDirectoryName(plan.Programm);
            if (alsAdmin) info.Verb = "runas";
            return Process.Start(info);
        }

        public static string SampName()
        {
            return Lesen(@"HKEY_CURRENT_USER\Software\SAMP", "PlayerName");
        }

        private static string Lesen(string schluessel, string wert)
        {
            try { return Registry.GetValue(schluessel, wert, null) as string; }
            catch (Exception) { return null; }
        }

        private static string OrdnerVon(string datei)
        {
            try { return string.IsNullOrEmpty(datei) ? null : Path.GetDirectoryName(datei.Trim('"')); }
            catch (Exception) { return null; }
        }
    }
}
