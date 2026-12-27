#!/bin/bash
# Startet UCP, Cloudflare-Tunnel und Spielserver im selben Pelican-Container.
# Startbefehl im Panel: bash ucp/start_linux.sh
FRANKENPHP_URL=https://github.com/php/frankenphp/releases/download/v1.14.3/frankenphp-linux-x86_64
FRANKENPHP_SHA=dad2c1735be6715d14d97b25e4cf7f0710a52bfd4ed22ae7367bad431d93505e
CLOUDFLARED_URL=https://github.com/cloudflare/cloudflared/releases/download/2026.12.2/cloudflared-linux-amd64
CLOUDFLARED_SHA=758796d8fdea3c095a6899865e50a7a80b99d12d63a6e0e881ac14dcb1da51c2

ucp="$(cd "$(dirname "$0")" && pwd)"
lauf="$ucp/laufzeit"
haupt="$(dirname "$ucp")"

sage() { echo "[UCP] $*"; }

# hole <Datei> <Adresse> <SHA-256>: lädt nur, wenn die Datei fehlt, und nimmt sie nur mit richtiger Prüfsumme.
hole() {
    [ -f "$lauf/$1" ] && { chmod +x "$lauf/$1"; return; }
    mkdir -p "$lauf"
    sage "Lade $1, das passiert nur beim ersten Start ..."
    if command -v curl >/dev/null; then curl -fsSL --max-time 600 -o "$lauf/$1.teil" "$2"
    elif command -v wget >/dev/null; then wget -q -O "$lauf/$1.teil" "$2"
    else sage "Weder curl noch wget vorhanden. Bitte $2 selbst als ucp/laufzeit/$1 hochladen."; return 1
    fi || { sage "Download von $1 fehlgeschlagen."; rm -f "$lauf/$1.teil"; return 1; }
    if ! echo "$3  $lauf/$1.teil" | sha256sum -c >/dev/null 2>&1; then
        sage "Prüfsumme von $1 stimmt nicht, Datei verworfen."; rm -f "$lauf/$1.teil"; return 1
    fi
    chmod +x "$lauf/$1.teil" && mv "$lauf/$1.teil" "$lauf/$1"
}

# dauerhaft <Protokoll> <Befehl...>: läuft im Hintergrund und startet nach einem Absturz neu.
dauerhaft() {
    local protokoll="$ucp/$1"; shift
    : > "$protokoll"
    ( while true; do "$@"; echo "beendet, Neustart in 10 Sekunden"; sleep 10; done ) >> "$protokoll" 2>&1 < /dev/null &
}

starte_ucp() {
    [ -f "$ucp/config.php" ] || { sage "config.php fehlt, das UCP startet nicht. Siehe ucp/README.md."; return; }
    hole frankenphp "$FRANKENPHP_URL" "$FRANKENPHP_SHA" || return
    export XDG_DATA_HOME="$lauf/daten" XDG_CONFIG_HOME="$lauf/daten"
    cd "$ucp" && dauerhaft webserver.log "$lauf/frankenphp" run --config "$ucp/Caddyfile" --adapter caddyfile
    sage "Webserver gestartet."

    [ -s "$ucp/tunnel-token.txt" ] || { sage "tunnel-token.txt fehlt, das UCP ist von außen nicht erreichbar."; return; }
    hole cloudflared "$CLOUDFLARED_URL" "$CLOUDFLARED_SHA" || return
    TUNNEL_TOKEN="$(tr -d '[:space:]' < "$ucp/tunnel-token.txt")" dauerhaft tunnel.log "$lauf/cloudflared" tunnel --no-autoupdate run
    sage "Cloudflare-Tunnel gestartet."
}

# Im Hintergrund, damit ein Download oder Fehler den Spielserver nie aufhält.
starte_ucp < /dev/null &

# exec: Konsole und Stopp-Signal des Panels gehen direkt an den Spielserver.
cd "$haupt" && exec ./omp-server
