# Kompas

Kompas-webapp (HTML/JS) met coördinaten, hoogte, magnetisme, opgeslagen plaatsen en instellingen.

## Installeren in Termux

```sh
curl -fsSL https://raw.githubusercontent.com/K1MES-VO1D/kompas/main/install.sh | sh
```

Daarna open je `http://localhost:8080` in Chrome en tik je op **Start kompas**.
Opnieuw starten: `~/kompas/start.sh`. Andere poort: `curl -fsSL <url> | PORT=9000 sh`.
Alleen installeren zonder starten: `curl -fsSL <url> | NO_START=1 sh`.
