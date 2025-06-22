#!/bin/bash

# Script per compilare un'edizione del giornale e pulire i file ausiliari
# Uso: ./compila_edizione.sh [nome_edizione] [opzioni]
#   nome_edizione: nome del file senza estensione (es. edizione-febbraio)
#   opzioni: 
#     -c: solo compilazione (non pulisce i file ausiliari)
#     -p: solo pulizia (non compila)
#     -n: crea una nuova edizione dal template
#     -h: mostra questo messaggio di aiuto

# Funzione per mostrare l'aiuto
mostra_aiuto() {
    echo "Uso: $0 [nome_edizione] [opzioni]"
    echo "  nome_edizione: nome del file senza estensione (es. edizione-febbraio)"
    echo "  opzioni:"
    echo "    -c: solo compilazione (non pulisce i file ausiliari)"
    echo "    -p: solo pulizia (non compila)"
    echo "    -n: crea una nuova edizione dal template"
    echo "    -h: mostra questo messaggio di aiuto"
    echo ""
    echo "Esempi:"
    echo "  $0 edizione-febbraio     # Compila e pulisce"
    echo "  $0 edizione-marzo -c     # Solo compilazione"
    echo "  $0 edizione-aprile -p    # Solo pulizia"
    echo "  $0 edizione-maggio -n    # Crea una nuova edizione dal template"
    exit 0
}

# Funzione per creare una nuova edizione dal template
crea_nuova_edizione() {
    local edizione=$1
    local dir_edizioni="/Users/sbart64/sviluppo/Classe News laTex/edizioni"
    local dir_template="/Users/sbart64/sviluppo/Classe News laTex/edizioni/template"
    
    # Verifica se il file esiste già
    if [ -f "$dir_edizioni/$edizione.tex" ]; then
        echo "Errore: il file $edizione.tex esiste già."
        echo "Scegli un nome diverso o elimina il file esistente."
        exit 1
    fi
    
    echo "Creazione di una nuova edizione: $edizione.tex"
    cp "$dir_template/template-edizione.tex" "$dir_edizioni/$edizione.tex"
    
    if [ $? -eq 0 ]; then
        echo "Nuova edizione creata con successo: $dir_edizioni/$edizione.tex"
        echo "Modifica il file per personalizzare l'edizione."
    else
        echo "Errore durante la creazione della nuova edizione."
        exit 1
    fi
}

# Funzione per compilare un'edizione
compila() {
    local edizione=$1
    local dir_edizioni="/Users/sbart64/sviluppo/Classe News laTex/edizioni"
    local dir_output="/Users/sbart64/sviluppo/Classe News laTex/output-edizioni"
    
    echo "Compilazione di $edizione.tex..."
    cd "$dir_edizioni" || { echo "Errore: impossibile accedere alla directory delle edizioni"; exit 1; }
    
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
    local dir_output="/Users/sbart64/sviluppo/Classe News laTex/output-edizioni"
    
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

# Analizza le opzioni
while [ $# -gt 0 ]; do
    case "$1" in
        -c) do_clean=false ;;
        -p) do_compile=false ;;
        -n) do_create=true; do_compile=false; do_clean=false ;;
        -h) mostra_aiuto ;;
        *) echo "Opzione non riconosciuta: $1"; mostra_aiuto ;;
    esac
    shift
done

# Esegue le operazioni richieste
if [ "$do_create" = true ]; then
    crea_nuova_edizione "$edizione"
    exit 0
fi

if [ "$do_compile" = true ]; then
    compila "$edizione"
fi

if [ "$do_clean" = true ]; then
    pulisci "$edizione"
fi

exit 0