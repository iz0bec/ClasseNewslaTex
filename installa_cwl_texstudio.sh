#!/bin/bash

# Script per installare il file .cwl personalizzato per TeXstudio
# Questo script installa la definizione del comando \subheading

# Definizione dei percorsi
CWL_DIR="$HOME/.config/texstudio/completion/user"
CWL_FILE="newspaper.cwl"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE_FILE="$SOURCE_DIR/$CWL_FILE"

# Verifica se la directory esiste, altrimenti la crea
if [ ! -d "$CWL_DIR" ]; then
    echo "Creazione della directory $CWL_DIR..."
    mkdir -p "$CWL_DIR"
fi

# Verifica se il file .cwl esiste già nella directory di destinazione
if [ -f "$CWL_DIR/$CWL_FILE" ]; then
    echo "Il file $CWL_FILE esiste già in $CWL_DIR."
    echo "Vuoi sovrascriverlo? (s/n)"
    read risposta
    if [ "$risposta" != "s" ]; then
        echo "Installazione annullata."
        exit 0
    fi
fi

# Crea il file .cwl se non esiste nella directory sorgente
if [ ! -f "$SOURCE_FILE" ]; then
    echo "Creazione del file $CWL_FILE..."
    cat > "$SOURCE_FILE" << EOF
# newspaper.cwl for TeXstudio
# Custom commands for the newspaper class

\\subheading{text}#S
EOF
fi

# Copia il file .cwl nella directory di destinazione
echo "Installazione del file $CWL_FILE in $CWL_DIR..."
cp "$SOURCE_FILE" "$CWL_DIR/"

if [ $? -eq 0 ]; then
    echo "Installazione completata con successo."
    echo "IMPORTANTE: Riavvia TeXstudio e assicurati che il file newspaper.cwl sia abilitato nelle opzioni."
    echo "Per abilitarlo, vai su Opzioni -> Completamento -> Carica file .cwl e seleziona 'newspaper'."
else
    echo "Errore durante l'installazione."
    exit 1
fi

exit 0