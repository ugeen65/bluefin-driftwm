# Bluefin Dakota + driftwm
# Prende l'immagine ufficiale di Dakota e ci aggiunge driftwm, foot, fuzzel,
# xwayland-satellite, kanshi, wlr-randr, grim, slurp, wl-clipboard, swaylock, swayidle e noctalia.
# Non sostituisce nessun file di Dakota.
ARG BASE=ghcr.io/projectbluefin/dakota:stable

# 1) Una Fedora usa e getta: scarica i programmi gia' compilati
FROM registry.fedoraproject.org/fedora:44 AS fedora
RUN dnf -y install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys \
 && dnf -y install --setopt=install_weak_deps=False driftwm foot foot-terminfo fuzzel xwayland-satellite kanshi wlr-randr grim slurp wl-clipboard swaylock swayidle noctalia patchelf
RUN set -eu; \
    mkdir -p /out /libs; \
    rpm -ql driftwm foot foot-terminfo fuzzel xwayland-satellite kanshi wlr-randr grim slurp wl-clipboard swaylock swayidle noctalia > /elenco; \
    while read -r f; do \
        case "$f" in \
            /usr/share/doc/*|/usr/share/man/*) continue ;; \
            /usr/bin/*|/usr/share/*|/usr/libexec/noctalia/*|/usr/lib/systemd/user/*|/etc/*) ;; \
            *) continue ;; \
        esac; \
        if [ -d "$f" ] && [ ! -L "$f" ]; then continue; fi; \
        if [ -e "$f" ]; then cp -a --parents "$f" /out; fi; \
    done < /elenco; \
    for b in driftwm foot fuzzel xwayland-satellite kanshi wlr-randr grim slurp wl-copy wl-paste swaylock swayidle noctalia; do \
        ldd "/out/usr/bin/$b" > /ldd.txt; \
        while read -r nome freccia percorso resto; do \
            case "$percorso" in /*) cp -L "$percorso" "/libs/$nome" ;; esac; \
        done < /ldd.txt; \
        patchelf --force-rpath --set-rpath /usr/lib/driftwm "/out/usr/bin/$b"; \
    done
# Blocco schermo: le regole di Fedora non vanno bene su Dakota (passano da "login"),
# quindi si usa password-auth, lo stesso controllo della password del login di GNOME.
RUN set -eu; \
    rm -f /out/etc/pam.d/swaylock; \
    mkdir -p /out/usr/lib/pam.d; \
    printf 'auth     include  password-auth\naccount  include  password-auth\n' > /out/usr/lib/pam.d/swaylock
# Script di questo repository: schermata, driftwm-configura, driftwm-background e primo avvio
COPY files/ /out/

# 2) Controllo dentro Dakota: aggiunge solo le librerie che le mancano.
#    Se qualcosa non torna la costruzione si ferma e il PC non riceve nulla.
FROM ${BASE} AS controllo
COPY --from=fedora /out /out
COPY --from=fedora /libs /libs
RUN set -eu; \
    mkdir -p /tmp /out/usr/lib/driftwm /usr/lib/driftwm; \
    find /out ! -type d > /tmp/elenco; \
    while read -r f; do \
        if [ -e "${f#/out}" ]; then echo "gia' in Dakota, lo lascio: ${f#/out}"; rm "$f"; fi; \
    done < /tmp/elenco; \
    giro=0; \
    while :; do \
        giro=$((giro+1)); \
        : > /tmp/ldd; \
        for b in driftwm foot fuzzel xwayland-satellite kanshi wlr-randr grim slurp wl-copy wl-paste swaylock swayidle noctalia; do \
            if [ -e "/out/usr/bin/$b" ]; then ldd "/out/usr/bin/$b" >> /tmp/ldd 2>&1 || true; fi; \
        done; \
        grep -q 'not found' /tmp/ldd || break; \
        if [ "$giro" -gt 20 ]; then echo "ERRORE: librerie incompatibili"; grep 'not found' /tmp/ldd; exit 1; fi; \
        grep '=> not found' /tmp/ldd | sort -u > /tmp/manca || true; \
        while read -r nome resto; do \
            if [ ! -e "/libs/$nome" ]; then echo "ERRORE: manca $nome"; exit 1; fi; \
            echo "aggiungo la libreria $nome"; \
            cp "/libs/$nome" /out/usr/lib/driftwm/; \
            cp "/libs/$nome" /usr/lib/driftwm/; \
        done < /tmp/manca; \
    done; \
    test -e /out/usr/bin/driftwm; \
    test -e /out/usr/bin/driftwm-session; \
    test -e /out/usr/share/wayland-sessions/driftwm.desktop; \
    grep -q '=>' /tmp/ldd; \
    test -e /out/usr/lib/pam.d/swaylock; \
    test ! -e /out/etc/pam.d/swaylock; \
    test ! -e /etc/pam.d/swaylock; \
    grep -q '^auth.*pam_unix.so' /etc/pam.d/password-auth; \
    test -d /out/usr/share/noctalia; \
    test -x /out/usr/bin/schermata; \
    test -x /out/usr/bin/driftwm-configura; \
    test -x /out/usr/bin/driftwm-background; \
    test -x /out/usr/bin/driftwm-keys; \
    test -x /out/usr/bin/driftwm-lock; \
    test -x /out/usr/bin/driftwm-idle; \
    test -x /out/usr/bin/driftwm-network-fix; \
    test -e /out/usr/lib/systemd/system/uupd.service.d/10-driftwm-network.conf; \
    test -e /usr/lib/systemd/system/uupd.service; \
    command -v curl; command -v nmcli; \
    test -x /out/usr/bin/swayidle; \
    test -x /out/usr/bin/driftwm-options; \
    test -e /out/etc/xdg/autostart/driftwm-first-run.desktop; \
    /out/usr/bin/driftwm --version; \
    /out/usr/bin/noctalia --version; \
    echo "Controllo superato"

# 3) L'immagine finale: Dakota piu' un solo strato
FROM ${BASE}
COPY --from=controllo /out/ /
