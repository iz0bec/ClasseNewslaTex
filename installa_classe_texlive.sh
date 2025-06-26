#!/bin/bash

# Script per installare la classe newspaper.cls in TeX Live
# Questo script copia la classe nella directory texmf personale dell'utente
# e aggiorna il database di TeX

# Colori per i messaggi
ROSSO="\033[0;31m"
VERDE="\033[0;32m"
GIALLO="\033[0;33m"
BLU="\033[0;34m"
NC="\033[0m" # No Color

# Funzione per mostrare messaggi di errore e uscire
errore() {
    echo -e "${ROSSO}Errore: $1${NC}" >&2
    exit 1
}

# Funzione per mostrare messaggi informativi
info() {
    echo -e "${BLU}Info: $1${NC}"
}

# Funzione per mostrare messaggi di successo
successo() {
    echo -e "${VERDE}Successo: $1${NC}"
}

# Funzione per mostrare messaggi di avviso
avviso() {
    echo -e "${GIALLO}Avviso: $1${NC}"
}

# Verifica se siamo in un sistema macOS o Linux
if [[ "$(uname)" == "Darwin" ]]; then
    info "Sistema macOS rilevato."
    SISTEMA="macos"
elif [[ "$(uname)" == "Linux" ]]; then
    info "Sistema Linux rilevato."
    SISTEMA="linux"
else
    avviso "Sistema non riconosciuto. Si assume Linux/Unix."
    SISTEMA="altro"
fi

# Percorso del file newspaper.cls
CLASSE_ORIGINE="$(pwd)/classe/newspaper.cls"

# Verifica se il file newspaper.cls esiste
if [[ ! -f "$CLASSE_ORIGINE" ]]; then
    errore "Il file newspaper.cls non è stato trovato in $(pwd)/classe/"
fi

# Directory texmf personale dell'utente
if [[ "$SISTEMA" == "macos" ]]; then
    TEXMF_DIR="$HOME/Library/texmf/tex/latex/newspaper"
else
    TEXMF_DIR="$HOME/texmf/tex/latex/newspaper"
fi

# Crea la directory se non esiste
info "Creazione della directory $TEXMF_DIR se non esiste..."
mkdir -p "$TEXMF_DIR" || errore "Impossibile creare la directory $TEXMF_DIR"

# Copia il file newspaper.cls nella directory texmf
info "Copia del file newspaper.cls nella directory texmf..."
cp "$CLASSE_ORIGINE" "$TEXMF_DIR/" || errore "Impossibile copiare il file newspaper.cls"

# Aggiorna il database di TeX
info "Aggiornamento del database di TeX..."
if [[ "$SISTEMA" == "macos" ]]; then
    TEXMF_PATH="$HOME/Library/texmf"
else
    TEXMF_PATH="$HOME/texmf"
fi

if command -v texhash &> /dev/null; then
    texhash "$TEXMF_PATH" || avviso "Impossibile eseguire texhash. Prova a eseguirlo manualmente."
elif command -v mktexlsr &> /dev/null; then
    mktexlsr "$TEXMF_PATH" || avviso "Impossibile eseguire mktexlsr. Prova a eseguirlo manualmente."
else
    avviso "Comandi texhash e mktexlsr non trovati. Prova ad aggiornare il database manualmente."
fi

# Verifica se l'installazione è riuscita
if [[ -f "$TEXMF_DIR/newspaper.cls" ]]; then
    successo "La classe newspaper.cls è stata installata correttamente in $TEXMF_DIR"
    echo -e "\nPer utilizzare la classe nei tuoi documenti LaTeX, aggiungi:\n\n\\documentclass{newspaper}\n"
    echo -e "Ricorda che per compilare i documenti che utilizzano questa classe è necessario usare XeLaTeX o LuaLaTeX."
else
    errore "Qualcosa è andato storto durante l'installazione."
fi

exit 0