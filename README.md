![bluefin-driftwm](images/header.png)

# bluefin-driftwm

**[English](#english) · [Italiano](#italiano)**

---

## English

[Bluefin Dakota](https://docs.projectbluefin.io/dakota/) with the [driftwm](https://driftwm.dev) window manager built in. You get the same immutable system, with one more session to choose at login. GNOME stays where it is.

It comes ready to use:

- **[Noctalia](https://docs.noctalia.dev) panel**: a bar at the top with network, VPN, Bluetooth, volume, battery and notifications ([more](#the-panel))
- **Backgrounds**: ten plain colors to pick from a menu, or any color you like ([more](#the-background))
- **Focus options** in a small window: follow the mouse, border, dimming ([more](#the-active-window-choose-how-it-behaves))
- **Shortcut list** always at hand with Super+K ([more](#forgot-a-shortcut))
- **Automatic setup** at the first login, with nothing to configure by hand ([more](#first-login-everything-is-set-up-for-you))

![bluefin-driftwm in use: panel, launcher and windows on the canvas](images/desktop-blue.png)

This is a personal project. It is not affiliated with Bluefin or driftwm, and so far it has been tried on two laptops: a ThinkPad T470 and a ThinkPad T16 with an external monitor.

### How it works

![How it works](images/how-it-works-en.png)

Dakota has no `dnf` and no `rpm-ostree`, so programs cannot simply be added to the system. This repository builds a new image instead:

1. The `Containerfile` starts from the official Dakota image and adds driftwm, the foot terminal, the fuzzel launcher, xwayland-satellite (for X11 apps), kanshi and wlr-randr (monitors), grim, slurp and wl-clipboard (screenshots), Noctalia (panel), swaylock and swayidle (screen lock). It never replaces a file that Dakota already ships.
2. Every night GitHub checks for a new Dakota. If there is one, it rebuilds the image.
3. If a library is missing, the build stops and nothing reaches your PC.

### Install

You need a PC that already runs `ghcr.io/projectbluefin/dakota:stable`. Check first:

```bash
sudo bootc status
```

Then switch and restart:

```bash
sudo bootc switch ghcr.io/ugeen65/bluefin-driftwm:latest
systemctl reboot
```

At login, click your name, open the gear menu at the bottom right and choose **driftwm**. The panel appears by itself. After that, update as usual with `ujust update`.

### Go back

To return to the official Bluefin:

```bash
sudo bootc switch ghcr.io/projectbluefin/dakota:stable
systemctl reboot
```

If the PC does not start, choose the previous entry in the boot menu.

### First login: everything is set up for you

The first time you enter driftwm, the image sets up your session by itself: the panel, a plain grey background, dark window title bars and the extra keys below. Apps follow the light or dark style you chose in GNOME.

When an update brings something new, it is added **by itself** at the next login: your own settings stay, your files are backed up first and a notification tells you. If you removed one of the extra keys, it may come back then. To switch this off: `touch ~/.config/driftwm/no-auto-setup`.

If you wrote your driftwm configuration yourself, nothing is touched. To add what is missing, run this inside driftwm without `sudo`, then log out and back in:

```bash
driftwm-setup
```

### The panel

![The Noctalia panel](images/panel-en.png)

driftwm only manages windows: it has no panel of its own. This image adds [Noctalia](https://docs.noctalia.dev), the bar at the top of the screen. From there you control the network and VPN, Bluetooth, volume, battery, notifications, and log out or shut down. VPNs show up if they are set up in NetworkManager, as in GNOME Settings.

<table>
<tr><td align="center" width="33%"><img src="images/panel-network.png" alt="Network and VPN"><br>Network and VPN</td><td align="center" width="33%"><img src="images/panel-audio.png" alt="Audio"><br>Audio</td><td align="center" width="33%"><img src="images/panel-power.png" alt="Power"><br>Power</td></tr>
</table>

<p align="center"><img src="images/panel-session.png" width="420" alt="Log out, restart, shut down"><br>Log out, restart, shut down</p>

To change the panel, open its own settings with `noctalia msg settings-toggle`.

| Keys | Action |
|---|---|
| Super+K | list of all shortcuts; type to search |
| Super+S | control center |
| Super+O | focus options: follow the mouse, border, dimming |
| Super+I | GNOME Settings |
| Print | screenshot of an area, or click for the whole screen |
| Shift+Print | screenshot of the whole screen |
| Alt+Print | screenshot of the active window |
| Super+L | lock the screen |

Screenshots are saved in a `Schermate` folder inside your pictures folder, and copied to the clipboard.

### Lock and suspend

Press **Super+L** to lock the screen, or use the power button in the panel: it has Lock, Log out, Suspend, Restart and Shut down. The screen turns dark grey with a circle in the middle: type your password and press Enter.

The screen also locks by itself **before every suspend**, so the password is asked when the PC wakes up. It does not lock by itself when you simply stop using the PC.

### The background

![Ten backgrounds to choose from](images/backgrounds-en.png)

Type this in a terminal, then pick a number. The color changes right away:

```bash
driftwm-background
```

<table>
<tr><td align="center" width="50%"><img src="images/desktop-grey.png" alt="Medium grey"><br>Medium grey</td><td align="center" width="50%"><img src="images/desktop-brown.png" alt="Warm brown"><br>Warm brown</td></tr>
<tr><td align="center"><img src="images/desktop-green.png" alt="Forest green"><br>Forest green</td><td align="center"><img src="images/desktop-black.png" alt="Black"><br>Black</td></tr>
</table>

You can also set any color directly, for example `driftwm-background a0b0c0`.

### The active window: choose how it behaves

![The options window](images/options-en.png)

The active window is the one that receives what you type. Press **Super+O** to open a small window with four options, and switch each one on or off:

| Option | What it does |
|---|---|
| Follow the mouse | the window under the pointer becomes active, with no need to click |
| Blue border | a border shows at a glance which window is active |
| Click brings into view | clicking a window that is partly off screen moves the view to show all of it |
| Dim the others | the windows that are not active become slightly transparent |

Changes apply right away and stay after a restart. On a new setup only the blue border is on. From a terminal, the same window opens with `driftwm-options`.

### Forgot a shortcut?

Press **Super+K**: a list of all the shortcuts opens on top of your windows. Type to search it, for example `zoom`. Esc closes it.

If you installed this image before these two keys were added, run `driftwm-setup` once, then log out and back in.

### Using driftwm

![One endless desktop](images/canvas-en.png)

![The eight keys to start with](images/keys-en.png)

If you get lost, press **Super+W** to see every window.

**[All shortcuts on one page](SHORTCUTS.md)**

<details>
<summary><b>All shortcuts</b></summary>

| Keys | Action |
|---|---|
| Super+Enter | terminal |
| Super+D | application menu |
| Super+Q | close window |
| Alt+Tab / Alt+Shift+Tab | next / previous window |
| Super+C | center window |
| Super+M | fit window to screen |
| Super+F | full screen |
| Super+T | pin window to screen |
| Super+arrows | go to nearest window |
| Super+Shift+arrows | move window |
| Super+Ctrl+arrows | move across the canvas |
| Super+Alt+arrows | send window to another monitor |
| Super+A | go to the starting point and back |
| Super+Shift+1…4 | save position |
| Super+1…4 | go to saved position |
| Super+W | show all windows |
| Super+Z or Super+0 | normal zoom |
| Super+= / Super+- | zoom in / out |
| Super+Ctrl+Shift+Q | quit |

| Mouse | Action |
|---|---|
| Alt+left drag | move window |
| Alt+right drag | resize window |
| Drag the background | move across the canvas |
| Wheel on the background | zoom |
| Super+wheel | zoom anywhere |

| Touchpad | Action |
|---|---|
| 3-finger swipe | move across the canvas |
| 3-finger pinch | zoom |
| Alt+3-finger swipe | resize window |
| 4-finger swipe | go to nearest window |
| 4-finger pinch in | show all windows |
| 4-finger pinch out | go to the starting point and back |

</details>

Your settings go in `~/.config/driftwm/config.toml`. A full example is in `/etc/driftwm/config.reference.toml`.

### Good to know

- **If the lock screen does not accept your password**, unlock from another PC over SSH with `pkill -USR1 swaylock`.
- **Updates with a VPN**: some VPNs make the system believe there is no internet, and automatic updates stop. Before each update the image checks the real connection and corrects this by itself.
- **Media keys** may not work yet.
- **The image is not signed.** Install it only if you trust this repository.
- **If the build fails**, your PC stays on the last good version and gets no security updates until the build is fixed.

### Similar projects

- **[Sunlight](https://github.com/spacefarm-digital/sunlight)**: the same idea for the Mac. It puts all your windows on an infinite canvas. Free and open source (MIT), for macOS 15 or later on Apple silicon.

This project is not affiliated with Sunlight.

---

## Italiano

[Bluefin Dakota](https://docs.projectbluefin.io/dakota/) con dentro il window manager [driftwm](https://driftwm.dev). Il sistema immutabile è lo stesso, con una sessione in più da scegliere al login. GNOME resta al suo posto.

È già pronta da usare:

- **Pannello [Noctalia](https://docs.noctalia.dev)**: una barra in alto con rete, VPN, Bluetooth, volume, batteria e notifiche ([dettagli](#il-pannello))
- **Sfondi**: dieci tinte unite da scegliere con un menu, oppure il colore che vuoi ([dettagli](#lo-sfondo))
- **Opzioni della finestra attiva** in una finestrella: segue il mouse, bordo, attenuazione ([dettagli](#la-finestra-attiva-scegli-come-si-comporta))
- **Elenco delle scorciatoie** sempre a portata di mano con Super+K ([dettagli](#non-ricordi-una-scorciatoia))
- **Configurazione automatica** al primo accesso, senza impostare nulla a mano ([dettagli](#primo-accesso-si-configura-tutto-da-solo))

![bluefin-driftwm in uso: pannello, menu e finestre sul piano](images/desktop-blue.png)

### Video

[![Video di morrolinux](https://img.youtube.com/vi/Eu3gDFLfk8s/hqdefault.jpg)](https://www.youtube.com/watch?v=Eu3gDFLfk8s)

[Video di morrolinux](https://www.youtube.com/watch?v=Eu3gDFLfk8s)

È un progetto personale. Non è legato né a Bluefin né a driftwm, e per ora è stato provato su due portatili: un ThinkPad T470 e un ThinkPad T16 con monitor esterno.

### Come funziona

![Come funziona](images/how-it-works-it.png)

Dakota non ha né `dnf` né `rpm-ostree`, quindi non si possono aggiungere programmi al sistema nel modo classico. Questo repository costruisce invece un'immagine nuova:

1. Il `Containerfile` parte dall'immagine ufficiale di Dakota e aggiunge driftwm, il terminale foot, il menu fuzzel, xwayland-satellite (per le app X11), kanshi e wlr-randr (monitor), grim, slurp e wl-clipboard (cattura schermo), Noctalia (pannello), swaylock e swayidle (blocco schermo). Non sostituisce mai un file già presente in Dakota.
2. Ogni notte GitHub controlla se è uscita una Dakota nuova. Se c'è, rifà l'immagine.
3. Se manca una libreria, la costruzione si ferma e al PC non arriva nulla.

### Installazione

Serve un PC che usa già `ghcr.io/projectbluefin/dakota:stable`. Prima controlla:

```bash
sudo bootc status
```

Poi cambia immagine e riavvia:

```bash
sudo bootc switch ghcr.io/ugeen65/bluefin-driftwm:latest
systemctl reboot
```

Al login clicca sul tuo nome, apri l'ingranaggio in basso a destra e scegli **driftwm**. Il pannello compare da solo. Da lì in poi aggiorni come sempre, con `ujust update`.

### Tornare indietro

Per tornare alla Bluefin ufficiale:

```bash
sudo bootc switch ghcr.io/projectbluefin/dakota:stable
systemctl reboot
```

Se il PC non si avvia, scegli la voce precedente nel menu di avvio.

### Primo accesso: si configura tutto da solo

La prima volta che entri in driftwm, l'immagine prepara la sessione da sola: il pannello, uno sfondo grigio a tinta unita, le barre delle finestre scure e i tasti in più qui sotto. Le app seguono lo stile chiaro o scuro che hai scelto in GNOME.

Quando un aggiornamento porta una novità, viene aggiunta **da sola** all'accesso successivo: le tue impostazioni restano, prima viene salvata una copia dei file e una notifica ti avvisa. Se avevi tolto uno dei tasti in più, in quel momento può tornare. Per spegnere questa funzione: `touch ~/.config/driftwm/no-auto-setup`.

Se la configurazione di driftwm l'hai scritta tu, non viene toccato nulla. Per aggiungere quello che manca lancia questo dentro driftwm, senza `sudo`, poi esci e rientra:

```bash
driftwm-configura
```

### Il pannello

![Il pannello Noctalia](images/panel-it.png)

driftwm gestisce solo le finestre: un pannello suo non ce l'ha. Questa immagine aggiunge [Noctalia](https://docs.noctalia.dev), la barra in alto. Da lì comandi rete e VPN, Bluetooth, volume, batteria e notifiche, ed esci o spegni il PC. Le VPN compaiono se sono impostate in NetworkManager, come nelle Impostazioni di GNOME.

<table>
<tr><td align="center" width="33%"><img src="images/panel-network.png" alt="Rete e VPN"><br>Rete e VPN</td><td align="center" width="33%"><img src="images/panel-audio.png" alt="Audio"><br>Audio</td><td align="center" width="33%"><img src="images/panel-power.png" alt="Energia"><br>Energia</td></tr>
</table>

<p align="center"><img src="images/panel-session.png" width="420" alt="Esci, riavvia, spegni"><br>Esci, riavvia, spegni</p>

Per cambiare il pannello apri le sue impostazioni con `noctalia msg settings-toggle`.

| Tasti | Cosa fa |
|---|---|
| Super+K | elenco di tutte le scorciatoie; scrivi per cercare |
| Super+S | centro di controllo |
| Super+O | opzioni della finestra attiva: segue il mouse, bordo, attenuazione |
| Super+I | Impostazioni di GNOME |
| Stamp | fotografa una zona, o tutto lo schermo con un clic |
| Shift+Stamp | fotografa tutto lo schermo |
| Alt+Stamp | fotografa la finestra attiva |
| Super+L | blocca lo schermo |

Le foto finiscono nella cartella `Schermate`, dentro quella delle immagini, e anche negli appunti.

### Bloccare e sospendere

Premi **Super+L** per bloccare lo schermo, oppure usa il pulsante di spegnimento nel pannello: ha Blocca, Disconnetti, Sospendi, Riavvia e Spegni. Lo schermo diventa grigio scuro con un cerchio al centro: scrivi la password e premi Invio.

Lo schermo si blocca da solo anche **prima di ogni sospensione**, quindi al risveglio viene chiesta la password. Non si blocca da solo se semplicemente smetti di usare il PC.

### Lo sfondo

![Dieci sfondi tra cui scegliere](images/backgrounds-it.png)

Scrivi questo in un terminale e scegli un numero. Il colore cambia subito:

```bash
sfondi
```

<table>
<tr><td align="center" width="50%"><img src="images/desktop-grey.png" alt="Grigio medio"><br>Grigio medio</td><td align="center" width="50%"><img src="images/desktop-brown.png" alt="Marrone caldo"><br>Marrone caldo</td></tr>
<tr><td align="center"><img src="images/desktop-green.png" alt="Verde bosco"><br>Verde bosco</td><td align="center"><img src="images/desktop-black.png" alt="Nero"><br>Nero</td></tr>
</table>

Puoi anche mettere un colore qualsiasi, per esempio `sfondi a0b0c0`.

### La finestra attiva: scegli come si comporta

![La finestrella delle opzioni](images/options-it.png)

La finestra attiva è quella che riceve ciò che scrivi. Premi **Super+O** per aprire una finestrella con quattro opzioni, da accendere o spegnere una per una:

| Opzione | Cosa fa |
|---|---|
| Segue il mouse | la finestra sotto il puntatore diventa attiva, senza bisogno di cliccare |
| Bordo azzurro | un bordo mostra a colpo d'occhio qual è la finestra attiva |
| Un clic la porta in vista | cliccando una finestra in parte fuori dallo schermo, la vista si sposta per mostrarla tutta |
| Attenua le altre | le finestre non attive diventano un po' trasparenti |

Le modifiche sono immediate e restano dopo il riavvio. In una configurazione nuova è acceso solo il bordo azzurro. Da terminale la stessa finestrella si apre con `opzioni`.

### Non ricordi una scorciatoia?

Premi **Super+K**: sopra le finestre si apre l'elenco di tutte le scorciatoie. Scrivi per cercare, per esempio `zoom`. Esc lo chiude.

Se hai installato l'immagine prima che arrivassero questi due tasti, lancia `driftwm-configura` una volta, poi esci e rientra.

### Usare driftwm

![Una scrivania senza fine](images/canvas-it.png)

![Gli otto tasti per cominciare](images/keys-it.png)

Se ti perdi, premi **Super+W** per rivedere tutte le finestre.

**[Tutte le scorciatoie in una pagina](SCORCIATOIE.md)**

<details>
<summary><b>Tutte le scorciatoie</b></summary>

| Tasti | Cosa fa |
|---|---|
| Super+Invio | terminale |
| Super+D | menu applicazioni |
| Super+Q | chiude la finestra |
| Alt+Tab / Alt+Shift+Tab | finestra successiva / precedente |
| Super+C | centra la finestra |
| Super+M | adatta la finestra allo schermo |
| Super+F | schermo intero |
| Super+T | fissa la finestra allo schermo |
| Super+frecce | va alla finestra più vicina |
| Super+Shift+frecce | sposta la finestra |
| Super+Ctrl+frecce | si muove sul piano |
| Super+Alt+frecce | manda la finestra a un altro monitor |
| Super+A | va al punto di partenza e ritorno |
| Super+Shift+1…4 | memorizza la posizione |
| Super+1…4 | torna alla posizione memorizzata |
| Super+W | mostra tutte le finestre |
| Super+Z o Super+0 | zoom normale |
| Super+= / Super+- | ingrandisce / rimpicciolisce |
| Super+Ctrl+Shift+Q | esce |

| Mouse | Cosa fa |
|---|---|
| Alt+trascina col sinistro | sposta la finestra |
| Alt+trascina col destro | ridimensiona la finestra |
| Trascina lo sfondo | si muove sul piano |
| Rotella sullo sfondo | zoom |
| Super+rotella | zoom ovunque |

| Touchpad | Cosa fa |
|---|---|
| 3 dita, scorri | si muove sul piano |
| 3 dita, pizzica | zoom |
| Alt+3 dita, scorri | ridimensiona la finestra |
| 4 dita, scorri | va alla finestra più vicina |
| 4 dita, chiudi | mostra tutte le finestre |
| 4 dita, apri | va al punto di partenza e ritorno |

</details>

Le tue impostazioni vanno in `~/.config/driftwm/config.toml`. Un esempio completo è in `/etc/driftwm/config.reference.toml`.

### Da sapere

- **Se lo schermo bloccato non accetta la password**, sblocca da un altro PC via SSH con `pkill -USR1 swaylock`.
- **Aggiornamenti con la VPN**: alcune VPN fanno credere al sistema che internet non ci sia, e gli aggiornamenti automatici si fermano. Prima di ogni aggiornamento l'immagine controlla la connessione vera e corregge da sola.
- **I tasti multimediali** potrebbero ancora non rispondere.
- **L'immagine non è firmata.** Installala solo se ti fidi di questo repository.
- **Se la costruzione fallisce**, il PC resta sull'ultima versione buona e non riceve aggiornamenti di sicurezza finché non viene sistemata.

### Progetti simili

- **[Sunlight](https://github.com/spacefarm-digital/sunlight)**: la stessa idea, ma per Mac. Mette tutte le finestre su un piano infinito. È gratuito e open source (MIT), per macOS 15 o successivi con processore Apple.

Questo progetto non è legato a Sunlight.

---

**Credits / Crediti:** [Bluefin](https://projectbluefin.io) · [driftwm](https://github.com/malbiruk/driftwm) (GPL-3.0-or-later) · [Terra](https://terra.fyralabs.com) · foot · fuzzel · xwayland-satellite

*Screenshots taken on a ThinkPad T16; private content is blurred and network names are replaced. The diagrams are illustrations. / Foto dello schermo fatte su un ThinkPad T16; i contenuti privati sono sfocati e i nomi delle reti sostituiti. Gli schemi sono illustrazioni.*
