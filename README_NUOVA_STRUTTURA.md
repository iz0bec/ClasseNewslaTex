# Nuova Struttura delle Edizioni del Giornale

## Organizzazione delle Cartelle

La nuova struttura organizza ogni edizione in una cartella separata, con le seguenti sottocartelle:

```
edizioni/
  ├── nome-edizione/
  │   ├── nome-edizione.tex     # File principale dell'edizione
  │   ├── sezioni/              # Articoli e contenuti vari
  │   │   ├── articolo1.tex
  │   │   ├── articolo2.tex
  │   │   └── ...
  │   ├── editoriale/           # Contenuti dell'editoriale
  │   │   └── editoriale.tex
  │   └── contatti/             # Informazioni di contatto
  │       └── contatti.tex
  ├── altra-edizione/
  │   └── ...
  └── template/                 # Template per nuove edizioni
      ├── template-articolo.tex
      ├── template-edizione-nuova-struttura.tex
      └── ...
```

## Utilizzo del Nuovo Script

Il nuovo script `crea_edizione.sh` sostituisce il precedente `compila_edizione.sh` e offre funzionalità migliorate per gestire la nuova struttura delle cartelle.

### Funzionalità

1. **Creazione di una nuova edizione**
   - Crea una nuova cartella per l'edizione con la struttura corretta
   - Copia i template necessari nelle rispettive sottocartelle

2. **Compilazione**
   - Compila il file principale dell'edizione
   - Genera il PDF nella cartella `output-edizioni`

3. **Pulizia**
   - Rimuove i file ausiliari generati durante la compilazione

### Utilizzo

```bash
./crea_edizione.sh [nome_edizione] [opzioni]
```

#### Opzioni

- `-n`: Crea una nuova edizione dal template
- `-c`: Solo compilazione (non pulisce i file ausiliari)
- `-p`: Solo pulizia (non compila)
- `-h`: Mostra il messaggio di aiuto

#### Esempi

```bash
# Crea una nuova edizione
./crea_edizione.sh giugno-2023 -n

# Compila un'edizione esistente
./crea_edizione.sh giugno-2023

# Solo compilazione (senza pulizia)
./crea_edizione.sh giugno-2023 -c

# Solo pulizia
./crea_edizione.sh giugno-2023 -p
```

## Vantaggi della Nuova Struttura

1. **Organizzazione migliore**: Ogni edizione ha la propria cartella con tutti i file correlati
2. **Facilità di gestione**: Più semplice lavorare su più edizioni contemporaneamente
3. **Percorsi relativi**: I percorsi di input nei file .tex sono relativi alla cartella dell'edizione
4. **Modularità**: Facile aggiungere o rimuovere sezioni specifiche per ogni edizione