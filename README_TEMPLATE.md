# Template per Nuove Edizioni del Giornale

Questo documento spiega come utilizzare il template per creare nuove edizioni del giornale e come utilizzare lo script di compilazione.

## Struttura del Progetto

- **edizioni/**: Contiene i file principali di ogni edizione
  - **template/**: Contiene i template per creare nuove edizioni
    - `template-edizione.tex`: Template per creare nuove edizioni
  - `edizione-febbraio.tex`, `edizione-marzo.tex`, ecc.: File delle edizioni specifiche
- **sezioni/**: Contiene i file delle sezioni del giornale
  - `editoriale.tex`: Editoriale del giornale
  - `articolo1.tex`, `articolo2.tex`: Articoli del giornale
  - `contatti.tex`: Sezione contatti
  - `template-articolo.tex`: Template per creare nuovi articoli
  - `template-editoriale.tex`: Template per creare nuovi editoriali
- **output-edizioni/**: Contiene i PDF generati e i file ausiliari
- **texmf/tex/latex/newspaper/**: Contiene la classe LaTeX `newspaper.cls`
- `compila_edizione.sh`: Script per compilare le edizioni, creare nuove edizioni e pulire i file ausiliari

## Creazione di una Nuova Edizione

Per creare una nuova edizione del giornale, hai due opzioni:

### Opzione 1: Utilizzare lo script di compilazione (consigliato)

Utilizza l'opzione `-n` dello script di compilazione:

```bash
./compila_edizione.sh edizione-maggio -n
```

Questo comando creerà automaticamente un nuovo file `edizione-maggio.tex` nella cartella `edizioni/` basato sul template.

### Opzione 2: Copia manuale del template

1. Copia il file template in un nuovo file:
   ```bash
   cp edizioni/template/template-edizione.tex edizioni/edizione-maggio.tex
   ```

2. Modifica il nuovo file `edizione-maggio.tex`:
   - Aggiorna il numero dell'edizione
   - Aggiorna la data
   - Personalizza il contenuto se necessario

3. Se necessario, crea o modifica i file delle sezioni nella cartella `sezioni/`

### Creazione di Nuovi Articoli o Editoriali

Per creare nuovi articoli o editoriali, puoi utilizzare i template forniti:

```bash
cp sezioni/template-articolo.tex sezioni/articolo3.tex
cp sezioni/template-editoriale.tex sezioni/editoriale-nuovo.tex
```

Modifica i nuovi file secondo le tue esigenze e includili nelle edizioni con il comando `\input`.

## Utilizzo dello Script di Compilazione

Lo script `compila_edizione.sh` permette di creare nuove edizioni, compilare un'edizione e pulire i file ausiliari generati durante la compilazione.

### Sintassi

```bash
./compila_edizione.sh [nome_edizione] [opzioni]
```

Dove:
- `nome_edizione`: nome del file senza estensione (es. edizione-febbraio)
- `opzioni`:
  - `-n`: crea una nuova edizione dal template
  - `-c`: solo compilazione (non pulisce i file ausiliari)
  - `-p`: solo pulizia (non compila)
  - `-h`: mostra il messaggio di aiuto

### Esempi

```bash
# Crea una nuova edizione basata sul template
./compila_edizione.sh edizione-maggio -n

# Compila l'edizione di febbraio e pulisce i file ausiliari
./compila_edizione.sh edizione-febbraio

# Solo compilazione dell'edizione di marzo
./compila_edizione.sh edizione-marzo -c

# Solo pulizia dei file ausiliari dell'edizione di aprile
./compila_edizione.sh edizione-aprile -p

# Mostra l'aiuto
./compila_edizione.sh -h
```

## Note Importanti

- Lo script utilizza XeLaTeX per la compilazione, assicurati che sia installato nel tuo sistema.
- La compilazione viene eseguita due volte per risolvere correttamente i riferimenti.
- I file PDF generati vengono salvati nella cartella `output-edizioni/`.
- I file ausiliari che vengono puliti sono: `.aux`, `.log`, `.out`, `.toc`, `.synctex.gz`.
- Se la compilazione fallisce, controlla il file di log nella cartella `output-edizioni/`.
- Le sezioni (articoli, editoriali, contatti) sono salvate nella cartella `sezioni/` per facilitare il backup.