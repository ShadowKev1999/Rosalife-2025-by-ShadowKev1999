using System;
using System.IO;

namespace Rosalife
{
    /// <summary>Merkt sich Name und Spielordner in %APPDATA%\Rosalife\launcher.txt.</summary>
    internal static class Gemerkt
    {
        private static string Datei
        {
            get
            {
                return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
                    "Rosalife", "launcher.txt");
            }
        }

        public static void Laden(out string name, out string ordner)
        {
            name = ordner = null;
            try
            {
                string[] zeilen = File.ReadAllLines(Datei);
                if (zeilen.Length > 0) name = zeilen[0];
                if (zeilen.Length > 1) ordner = zeilen[1];
            }
            catch (Exception) { /* erster Start */ }
        }

        public static void Speichern(string name, string ordner)
        {
            try
            {
                Directory.CreateDirectory(Path.GetDirectoryName(Datei));
                File.WriteAllLines(Datei, new[] { name, ordner });
            }
            catch (Exception) { /* dann fragt der Launcher beim nächsten Mal erneut */ }
        }
    }
}
