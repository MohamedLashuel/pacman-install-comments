#!/bin/bash

prepare() {
    if [[ "$EUID" -ne 0 ]]; then
        echo "[!] Error: you cannot run this script unless you are root"
        exit 1
    fi
}

uninstall() {
    HOOK_DIR="/etc/pacman.d/hooks"
    SCRIPT_DIR="/etc/pacman.d/scripts"

	rm -vf "$HOOK_DIR"/99-{install,remove}-comments.hook "$SCRIPT_DIR"/{install,remove}-comments-hook

    echo "[+] Done!"
}

prepare
uninstall
