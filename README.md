# Kompas

Kompas-webapp (HTML/JS) met coördinaten, hoogte, magnetisme, opgeslagen plaatsen en instellingen.

## Android-APK

GitHub Actions bouwt bij elke push naar `main` een APK (Capacitor) en zet die in de release `latest`:

```sh
curl -fL -o kompas.apk https://github.com/K1MES-VO1D/kompas/releases/download/latest/kompas.apk
```

Open het bestand op je telefoon om te installeren (sta installatie uit onbekende bronnen toe).
Het is een debug-gesigneerde APK.

## Installeren in Termux

```sh
curl -fsSL https://raw.githubusercontent.com/K1MES-VO1D/kompas/main/install.sh | sh
```

Daarna open je `http://localhost:8080` in Chrome en tik je op **Start kompas**.
Opnieuw starten: `~/kompas/start.sh`. Andere poort: `curl -fsSL <url> | PORT=9000 sh`.
Alleen installeren zonder starten: `curl -fsSL <url> | NO_START=1 sh`.
