#!/bin/bash

# Script per creare, compilare e gestire le edizioni del giornale
# Uso: ./crea_edizione.sh [nome_edizione] [opzioni]
#   nome_edizione: nome dell'edizione (es. febbraio-2023)
#   opzioni: 
#     -c: solo compilazione (non pulisce i file ausiliari)
#     -p: solo pulizia (non compila)
#     -n: crea una nuova edizione dal template
#     -d: specifica una directory home personalizzata per le edizioni
#     -h: mostra questo messaggio di aiuto

# Directory base del progetto: quella che contiene questo script (modificabile con -d)
HOME_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Funzione per mostrare l'aiuto
mostra_aiuto() {
    echo "Uso: $0 [nome_edizione] [opzioni]"
    echo "  nome_edizione: nome dell'edizione (es. febbraio-2023)"
    echo "  opzioni:"
    echo "    -c: solo compilazione (non pulisce i file ausiliari)"
    echo "    -p: solo pulizia (non compila)"
    echo "    -n: crea una nuova edizione dal template"
    echo "    -d: specifica una directory home personalizzata (es. -d /percorso/personalizzato)"
    echo "    -e: apre l'edizione con l'editor (default: texstudio)"
    echo "    -E: specifica un editor diverso da quello predefinito (es. -E vscode)"
    echo "    -h: mostra questo messaggio di aiuto"
    echo ""
    echo "Esempi:"
    echo "  $0 febbraio-2023     # Compila e pulisce"
    echo "  $0 marzo-2023 -c     # Solo compilazione"
    echo "  $0 aprile-2023 -p    # Solo pulizia"
    echo "  $0 maggio-2023 -n    # Crea una nuova edizione dal template"
    echo "  $0 giugno-2023 -d /percorso/personalizzato -n    # Crea una nuova edizione in una directory personalizzata"
    echo "  $0 luglio-2023 -e    # Apre l'edizione con l'editor predefinito (texstudio)"
    echo "  $0 agosto-2023 -e -E vscode    # Apre l'edizione con Visual Studio Code"
    exit 0
}

# Funzione per creare una nuova edizione dal template
crea_nuova_edizione() {
    local edizione=$1
    local dir_base="$HOME_DIR"
    local dir_edizioni="$dir_base/edizioni"
    local dir_template="$dir_base/template"
    local dir_nuova_edizione="$dir_edizioni/$edizione"
    
    # Verifica se la directory dell'edizione esiste già
    if [ -d "$dir_nuova_edizione" ]; then
        echo "Errore: la directory $edizione esiste già."
        echo "Scegli un nome diverso o elimina la directory esistente."
        exit 1
    fi
    
    echo "Creazione di una nuova edizione: $edizione"
    
    # Crea la struttura delle cartelle
    mkdir -p "$dir_nuova_edizione"
    mkdir -p "$dir_nuova_edizione/sezioni"
    mkdir -p "$dir_nuova_edizione/editoriale"
    mkdir -p "$dir_nuova_edizione/contatti"
    
    # Copia il file principale dell'edizione
    cp "$dir_template/template-edizione-nuova-struttura.tex" "$dir_nuova_edizione/$edizione.tex"
    
    # Copia i template degli articoli nelle rispettive cartelle
    cp "$dir_template/template-editoriale.tex" "$dir_nuova_edizione/editoriale/editoriale.tex"
    cp "$dir_template/template-articolo.tex" "$dir_nuova_edizione/sezioni/articolo1.tex"
    cp "$dir_template/template-articolo.tex" "$dir_nuova_edizione/sezioni/articolo2.tex"
    cp "$dir_template/template-contatti.tex" "$dir_nuova_edizione/contatti/contatti.tex"
    
    # I percorsi di input sono già corretti nel template
    
    if [ $? -eq 0 ]; then
        echo "Nuova edizione creata con successo: $dir_nuova_edizione"
        echo "Modifica i file per personalizzare l'edizione."
    else
        echo "Errore durante la creazione della nuova edizione."
        exit 1
    fi
}

# Funzione per compilare un'edizione
compila() {
    local edizione=$1
    local dir_base="$HOME_DIR"
    local dir_edizioni="$dir_base/edizioni"
    local dir_edizione="$dir_edizioni/$edizione"
    local dir_output="$dir_base/output-edizioni"
    
    # Verifica se la directory dell'edizione esiste
    if [ ! -d "$dir_edizione" ]; then
        echo "La directory dell'edizione $edizione non esiste."
        read -p "Vuoi creare una nuova edizione? (s/n): " risposta
        if [[ "$risposta" =~ ^[Ss]$ ]]; then
            crea_nuova_edizione "$edizione"
            # Dopo aver creato l'edizione, continua con la compilazione
        else
            echo "Operazione annullata."
            exit 1
        fi
    fi
    
    # Verifica se il file principale dell'edizione esiste
    if [ ! -f "$dir_edizione/$edizione.tex" ]; then
        echo "Errore: il file principale $edizione.tex non esiste nella directory $dir_edizione."
        exit 1
    fi
    
    # Crea la directory di output se non esiste
    mkdir -p "$dir_output"
    
    echo "Compilazione di $edizione.tex..."
    cd "$dir_edizione" || { echo "Errore: impossibile accedere alla directory dell'edizione"; exit 1; }
    
    # Esegue xelatex due volte per risolvere riferimenti
    xelatex -interaction=nonstopmode -output-directory="$dir_output" "$edizione.tex"
    xelatex -interaction=nonstopmode -output-directory="$dir_output" "$edizione.tex"
    
    # Verifica se il PDF è stato generato
    if [ -f "$dir_output/$edizione.pdf" ]; then
        echo "Compilazione completata con successo."
        echo "PDF generato: $dir_output/$edizione.pdf"
    else
        echo "Errore durante la compilazione. Controlla il file di log: $dir_output/$edizione.log"
        exit 1
    fi
}

# Funzione per pulire i file ausiliari
pulisci() {
    local edizione=$1
    local dir_base="$HOME_DIR"
    local dir_output="$dir_base/output-edizioni"
    
    echo "Pulizia dei file ausiliari per $edizione..."
    cd "$dir_output" || { echo "Errore: impossibile accedere alla directory di output"; exit 1; }
    
    # Rimuove i file ausiliari
    rm -f "$edizione.aux" "$edizione.log" "$edizione.out" "$edizione.toc" "$edizione.synctex.gz"
    
    echo "Pulizia completata."
}

# Verifica se è stato fornito un nome di edizione
if [ $# -eq 0 ] || [ "$1" = "-h" ]; then
    mostra_aiuto
fi

# Estrae il nome dell'edizione
edizione=$1
shift

# Imposta le opzioni predefinite
do_compile=true
do_clean=true
do_create=false
do_edit=false
editor="texstudio"

# Analizza le opzioni
while [ $# -gt 0 ]; do
    case "$1" in
        -c) do_clean=false ;;
        -p) do_compile=false ;;
        -n) do_create=true; do_compile=false; do_clean=false ;;
        -e) do_edit=true; do_compile=false; do_clean=false ;;
        -E) 
            shift
            if [ $# -eq 0 ]; then
                echo "Errore: l'opzione -E richiede un argomento."
                exit 1
            fi
            editor="$1"
            echo "Editor impostato a: $editor"
            ;;
        -d) 
            shift
            if [ $# -eq 0 ]; then
                echo "Errore: l'opzione -d richiede un argomento."
                exit 1
            fi
            if [ ! -d "$1" ]; then
                echo "Errore: la directory $1 non esiste."
                exit 1
            fi
            HOME_DIR="$1"
            echo "Directory home impostata a: $HOME_DIR"
            ;;
        -h) mostra_aiuto ;;
        *) echo "Opzione non riconosciuta: $1"; mostra_aiuto ;;
    esac
    shift
done

# Funzione per aprire l'edizione con l'editor
apri_editor() {
    local edizione=$1
    local dir_base="$HOME_DIR"
    local dir_edizioni="$dir_base/edizioni"
    local dir_edizione="$dir_edizioni/$edizione"
    
    # Verifica se la directory dell'edizione esiste
    if [ ! -d "$dir_edizione" ]; then
        echo "La directory dell'edizione $edizione non esiste."
        read -p "Vuoi creare una nuova edizione? (s/n): " risposta
        if [[ "$risposta" =~ ^[Ss]$ ]]; then
            crea_nuova_edizione "$edizione"
            # Dopo aver creato l'edizione, continua con l'apertura dell'editor
        else
            echo "Operazione annullata."
            exit 1
        fi
    fi
    
    # Verifica se il file principale dell'edizione esiste
    if [ ! -f "$dir_edizione/$edizione.tex" ]; then
        echo "Errore: il file principale $edizione.tex non esiste nella directory $dir_edizione."
        exit 1
    fi
    
    echo "Cambio directory a $dir_edizione e apertura di $edizione.tex con $editor..."
    cd "$dir_edizione" || { echo "Errore: impossibile accedere alla directory dell'edizione"; exit 1; }
    
    # Verifica se l'editor è disponibile
    if ! command -v "$editor" &> /dev/null; then
        echo "Attenzione: l'editor $editor non è disponibile nel sistema."
        echo "Apertura del file con l'editor predefinito..."
        open "$edizione.tex"
    else
        # Apre il file con l'editor specificato
        "$editor" "$edizione.tex" &
    fi
    
    echo "Editor avviato. Directory corrente: $(pwd)"
}

# Esegue le operazioni richieste
if [ "$do_create" = true ]; then
    crea_nuova_edizione "$edizione"
    exit 0
fi

if [ "$do_edit" = true ]; then
    apri_editor "$edizione"
    exit 0
fi

if [ "$do_compile" = true ]; then
    compila "$edizione"
fi

if [ "$do_clean" = true ]; then
    pulisci "$edizione"
fi

exit 0