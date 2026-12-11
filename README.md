# NF1.UD6 — Gestió i Automatització de Servidors amb Bash

## Descripció
Pràctica de Sistemes Operatius en Xarxa (**EverPia Consulting**) centrada en l'automatització de tasques d'administració i manteniment en **Ubuntu Server** mitjançant scripts en **Bash**, seguint bones pràctiques (`#!/bin/bash`, variables `snake_case`, control d'errors i codis de retorn).

## Scripts inclosos

### Bloc 1 · Control de flux i validacions
- `check_root.sh`: Comprova si s'executa com a `root` (`UID 0`) i mostra usuari i directori actual.
- `check_space.sh <directori>`: Valida l'argument i mostra l'espai ocupat amb `du -sh`.

### Bloc 2 · Gestió d'usuaris
- `crea_usuari.sh <usuari> <contrasenya>`: Crea un usuari amb directori personal i contrasenya si no existeix prèviament.
- `alta_massiva.sh <fitxer>`: Llegeix un fitxer `usuari:contrasenya` línia a línia i dona d'alta els comptes massivament.

### Bloc 3 · Manteniment i automatització
- `backup_servidor.sh <origen> <desti>`: Genera còpies de seguretat comprimides (`.tar.gz`) amb marca de temps.
- `manteniment_sistema.sh`: Registra logs a `/var/log/manteniment_sox.log`, neteja fitxers de `/tmp` (>7 dies), alerta si `/` supera el 80% d'ús i inclou la programació per a `cron` (diumenges a les 02:00).

## Ús bàsic
```bash
chmod +x *.sh
sudo ./nom_script.sh [arguments]