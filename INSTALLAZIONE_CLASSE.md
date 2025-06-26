# Installazione della Classe LaTeX Newspaper

Questo documento spiega come rendere la classe `newspaper.cls` sempre disponibile nel tuo ambiente LaTeX. Le istruzioni sono differenziate per le due distribuzioni LaTeX più comuni: TeX Live (incluso MacTeX su macOS) e MiKTeX.

## Differenze tra TeX Live e MiKTeX

**TeX Live** (incluso MacTeX su macOS):
- Struttura della directory personale: `~/texmf/tex/latex/`
- Comando per aggiornare il database: `texhash` o `mktexlsr`
- Comune su sistemi Unix/Linux e macOS (tramite MacTeX)

**MiKTeX**:
- Struttura della directory personale: 
  - Windows: `%USERPROFILE%\AppData\Local\MiKTeX\texmfs\install\tex\latex\`
  - macOS: `~/Library/Application Support/MiKTeX/texmfs/install/tex/latex/`
  - Linux: `~/.miktex/texmfs/install/tex/latex/`
- Aggiornamento database: tramite MiKTeX Console o `initexmf --update-fndb`
- Più comune su Windows, ma disponibile anche per macOS e Linux

## Metodo 1: Installazione nella cartella texmf personale (consigliato)

Questo è il metodo più pulito e consigliato per installare la classe in modo che sia disponibile per tutti i tuoi progetti.

### Per TeX Live (incluso MacTeX)

1. Crea la cartella `texmf` nella tua home directory se non esiste già:

```bash
mkdir -p ~/texmf/tex/latex/newspaper
```

2. Copia il file `newspaper.cls` nella cartella appena creata:

```bash
cp /Users/sbart64/sviluppo/ClasseNewslaTex/classe/newspaper.cls ~/texmf/tex/latex/newspaper/
```

3. Aggiorna il database di TeX:

```bash
texhash ~/texmf
```

### Per MiKTeX

1. Crea la cartella per la classe nella directory texmf di MiKTeX:

   - **Windows**:
   ```bash
   mkdir -p "%USERPROFILE%\AppData\Local\MiKTeX\texmfs\install\tex\latex\newspaper"
   ```
   
   - **macOS**:
   ```bash
   mkdir -p "~/Library/Application Support/MiKTeX/texmfs/install/tex/latex/newspaper"
   ```
   
   - **Linux**:
   ```bash
   mkdir -p "~/.miktex/texmfs/install/tex/latex/newspaper"
   ```

2. Copia il file `newspaper.cls` nella cartella appena creata:

   - **Windows**:
   ```bash
   copy "newspaper.cls" "%USERPROFILE%\AppData\Local\MiKTeX\texmfs\install\tex\latex\newspaper\"
   ```
   
   - **macOS**:
   ```bash
   cp /Users/sbart64/sviluppo/ClasseNewslaTex/classe/newspaper.cls "~/Library/Application Support/MiKTeX/texmfs/install/tex/latex/newspaper/"
   ```
   
   - **Linux**:
   ```bash
   cp newspaper.cls ~/.miktex/texmfs/install/tex/latex/newspaper/
   ```

3. Aggiorna il database di MiKTeX:
   - Apri MiKTeX Console
   - Vai su "Tasks" e seleziona "Refresh file name database"
   - In alternativa, da terminale:
   ```bash
   initexmf --update-fndb
   ```

Dopo questi passaggi, la classe `newspaper` sarà disponibile per tutti i tuoi documenti LaTeX, indipendentemente dalla cartella in cui ti trovi.

## Metodo 2: Copia locale nella cartella del progetto

Se preferisci mantenere la classe solo all'interno del progetto, puoi copiare il file `newspaper.cls` nella stessa cartella dei file `.tex` che lo utilizzano. Questo metodo funziona sia con TeX Live che con MiKTeX.

1. Per ogni nuova edizione, copia il file `newspaper.cls` nella cartella dell'edizione:

```bash
cp /Users/sbart64/sviluppo/ClasseNewslaTex/classe/newspaper.cls /Users/sbart64/sviluppo/ClasseNewslaTex/edizioni/
```

Questo metodo è più semplice ma meno elegante, poiché dovrai avere una copia del file `newspaper.cls` in ogni cartella che contiene documenti che lo utilizzano.

## Metodo 3: Utilizzo di percorsi relativi

Puoi modificare la dichiarazione della classe nei file `.tex` per utilizzare un percorso relativo. Questo metodo funziona sia con TeX Live che con MiKTeX.

```latex
\documentclass{../newspaper}
```

Questo metodo funziona bene se la classe si trova in una cartella superiore rispetto ai file `.tex` che la utilizzano.

## Metodo 4: Impostazione della variabile TEXINPUTS

Puoi impostare la variabile d'ambiente `TEXINPUTS` per includere la cartella che contiene `newspaper.cls`. Questo metodo funziona sia con TeX Live che con MiKTeX, ma è più comunemente utilizzato con TeX Live.

```bash
export TEXINPUTS=/Users/sbart64/sviluppo/ClasseNewslaTex/classe//:$TEXINPUTS
```

Per rendere questa impostazione permanente, aggiungi la riga sopra al tuo file `.bashrc`, `.zshrc` o altro file di configurazione della shell.

## Verifica dell'installazione

### Per TeX Live e MiKTeX

Per verificare che la classe sia correttamente installata e disponibile, puoi utilizzare il comando `kpsewhich`:

```bash
kpsewhich newspaper.cls
```

Se l'installazione è avvenuta con successo, questo comando dovrebbe mostrare il percorso completo del file `newspaper.cls`.

### Verifica specifica per MiKTeX

In MiKTeX puoi anche verificare l'installazione tramite MiKTeX Console:

1. Apri MiKTeX Console
2. Vai su "Packages"
3. Cerca "newspaper" nella barra di ricerca

Se la classe è installata correttamente, dovrebbe apparire nell'elenco dei pacchetti installati.