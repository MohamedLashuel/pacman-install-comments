#!/bin/bash

prepare() {
    if [[ "$EUID" -ne 0 ]]; then
        echo "[!] Error: you cannot run this script unless you are root"
        exit 1
    fi

	HOOK_PATH="/etc/pacman.d/hooks/"
	SCRIPT_PATH="/etc/pacman.d/scripts/"

	mkdir -vp "$HOOK_PATH" "$SCRIPT_PATH"
}

install() {
	cp -v 99-{install,remove}-comments.hook "$HOOK_PATH"
    chmod +x "$HOOK_PATH"

    cp -v {install,remove}-comments-hook "$SCRIPT_PATH"

    echo "[+] Done!"
}

prepare
install
