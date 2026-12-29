# Scorciatoie di driftwm

[English](SHORTCUTS.md) · **Italiano** · [Torna al README](README.md#italiano)

Lo schermo è una finestra su un piano infinito: ci si sposta e si fa zoom. **Se ti perdi, premi Super+W** per rivedere tutte le finestre.

## Programmi e finestre

| Tasti | Cosa fa |
|---|---|
| **Super+Invio** | terminale |
| **Super+D** | menu applicazioni |
| **Super+K** | mostra le scorciatoie; scrivi per cercare |
| **Super+Q** | chiude la finestra |
| **Alt+Tab** | finestra successiva |
| **Alt+Shift+Tab** | finestra precedente |
| **Super+C** | centra la finestra |
| **Super+M** | adatta la finestra allo schermo |
| **Super+F** | schermo intero |
| **Super+T** | fissa la finestra allo schermo |
| **Super+Shift+frecce** | sposta la finestra |
| **Super+Alt+frecce** | manda la finestra a un altro monitor |
| **Super+Ctrl+Shift+Q** | esce e torna al login |

## Muoversi sul piano

| Tasti | Cosa fa |
|---|---|
| **Super+frecce** | va alla finestra più vicina |
| **Super+Ctrl+frecce** | si muove sul piano |
| **Super+A** | va al punto di partenza e ritorno |
| **Super+Shift+1…4** | memorizza la posizione |
| **Super+1…4** | torna alla posizione memorizzata |

## Zoom

| Tasti | Cosa fa |
|---|---|
| **Super+W** | mostra tutte le finestre |
| **Super+Z o Super+0** | zoom normale |
| **Super+=** | ingrandisce |
| **Super+-** | rimpicciolisce |

## Pannello e impostazioni

| Tasti | Cosa fa |
|---|---|
| **Super+S** | centro di controllo: rete, VPN, audio, batteria |
| **Super+O** | opzioni della finestra attiva: segue il mouse, bordo, attenuazione |
| **Super+I** | Impostazioni di GNOME |
| **Super+L** | blocca lo schermo (nuovo, ancora in prova) |

Con lo schermo bloccato vedi tutto nero: scrivi la password e premi Invio. Se non la accetta, sblocca da un altro PC via SSH con `pkill -USR1 swaylock`.

## Foto dello schermo

| Tasti | Cosa fa |
|---|---|
| **Stamp** | trascini una zona, oppure un clic per tutto lo schermo; Esc annulla |
| **Shift+Stamp** | tutto lo schermo |
| **Alt+Stamp** | solo la finestra attiva |

Finiscono in `Schermate`, dentro la cartella delle immagini, e negli appunti.

## Mouse

| Tasti | Cosa fa |
|---|---|
| **Alt+trascina col sinistro** | sposta la finestra |
| **Alt+trascina col destro** | ridimensiona la finestra |
| **Alt+clic centrale** | adatta la finestra allo schermo |
| **Super+clic centrale** | schermo intero |
| **Trascina lo sfondo** | si muove sul piano |
| **Super+trascina col sinistro** | si muove sul piano, anche sopra le finestre |
| **Rotella sullo sfondo** | zoom |
| **Super+rotella** | zoom ovunque |

## Touchpad

| Tasti | Cosa fa |
|---|---|
| **2 dita, scorri sullo sfondo** | si muove sul piano |
| **2 dita, pizzica sullo sfondo** | zoom |
| **3 dita, scorri** | si muove sul piano |
| **3 dita, pizzica** | zoom |
| **Alt+3 dita, scorri** | ridimensiona la finestra |
| **4 dita, scorri** | va alla finestra più vicina |
| **4 dita, chiudi** | mostra tutte le finestre |
| **4 dita, apri** | va al punto di partenza e ritorno |
| **4 dita, tieni fermo** | centra la finestra |

## Comandi da terminale

| Comando | Cosa fa |
|---|---|
| `sfondi` | sceglie il colore dello sfondo |
| `opzioni` | opzioni della finestra attiva, come Super+O |
| `scorciatoie` | elenco delle scorciatoie, come Super+K |
| `driftwm-configura` | aggiunge le impostazioni che mancano, dopo una copia |
| `driftwm --check-config` | controlla il file di configurazione |
| `ujust update` | aggiorna il sistema |

## Configurazione

I tasti si cambiano in `~/.config/driftwm/config.toml`. Un esempio completo è in `/etc/driftwm/config.reference.toml`.
