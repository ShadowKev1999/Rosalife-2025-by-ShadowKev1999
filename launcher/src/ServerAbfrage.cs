using System;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Sockets;
using System.Text;

namespace Rosalife
{
    internal sealed class ServerStatus
    {
        public string Name;
        public int Spieler;
        public int Plaetze;
        public long Ping;
    }

    /// <summary>Fragt den Server über das SA-MP-Query-Protokoll ab (Opcode "i").</summary>
    internal static class ServerAbfrage
    {
        public static IPAddress Aufloesen(string adresse)
        {
            return Dns.GetHostAddresses(adresse).First(a => a.AddressFamily == AddressFamily.InterNetwork);
        }

        /// <summary>Liefert null, wenn der Server nicht erreichbar ist.</summary>
        public static ServerStatus Abfragen(string adresse, int port)
        {
            try
            {
                IPAddress ip = Aufloesen(adresse);
                byte[] paket = Encoding.ASCII.GetBytes("SAMP")
                    .Concat(ip.GetAddressBytes())
                    .Concat(new[] { (byte)(port & 0xFF), (byte)(port >> 8), (byte)'i' })
                    .ToArray();

                // UDP darf Pakete verlieren, darum ein zweiter Versuch.
                for (int versuch = 0; versuch < 2; versuch++)
                {
                    using (var udp = new UdpClient())
                    {
                        udp.Client.ReceiveTimeout = 2000;
                        udp.Connect(ip, port);
                        Stopwatch uhr = Stopwatch.StartNew();
                        udp.Send(paket, paket.Length);
                        try
                        {
                            IPEndPoint absender = null;
                            byte[] antwort = udp.Receive(ref absender);
                            uhr.Stop();
                            return Lesen(antwort, uhr.ElapsedMilliseconds);
                        }
                        catch (SocketException) { }
                    }
                }
            }
            catch (Exception) { /* kein Internet, DNS-Fehler oder unlesbare Antwort: gilt als nicht erreichbar */ }
            return null;
        }

        private static ServerStatus Lesen(byte[] antwort, long ping)
        {
            using (var r = new BinaryReader(new MemoryStream(antwort)))
            {
                r.ReadBytes(11);
                r.ReadByte(); // Serverpasswort ja/nein
                var s = new ServerStatus { Ping = ping };
                s.Spieler = r.ReadUInt16();
                s.Plaetze = r.ReadUInt16();
                int laenge = Math.Max(0, Math.Min(r.ReadInt32(), antwort.Length));
                s.Name = Encoding.GetEncoding(1252).GetString(r.ReadBytes(laenge)).Trim();
                return s;
            }
        }
    }
}
