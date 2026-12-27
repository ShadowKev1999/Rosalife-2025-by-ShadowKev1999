namespace Rosalife
{
    /// <summary>
    /// Alles, was sich am Server ändern kann, steht nur hier.
    /// Nach einer Änderung bauen.cmd ausführen und die neue Rosalife-Launcher.exe verteilen.
    /// Der Launcher geht an alle Spieler: hier niemals Passwörter eintragen.
    /// </summary>
    internal static class Einstellungen
    {
        public const string ServerAdresse = "samp.rosalife.eu";
        public const int ServerPort = 7777;

        /// <summary>Adresse des UCP, z. B. "https://ucp.rosalife.eu". Solange leer, gibt es keinen UCP-Knopf.</summary>
        public const string UcpAdresse = "";

        /// <summary>Hierhin schickt der Launcher Spieler, denen open.mp fehlt.</summary>
        public const string OpenMpSeite = "https://open.mp";
    }
}
