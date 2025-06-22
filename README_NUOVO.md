# Progetto Giornale LaTeX

## Struttura del Progetto

Il progetto è organizzato nelle seguenti cartelle:

- `edizioni/`: Contiene i file principali per ogni edizione del giornale (es. `edizione-febbraio.tex`)
- `sezioni/`: Contiene i file delle singole sezioni del giornale (editoriale, articoli, contatti)
- `texmf/`: Contiene la classe LaTeX personalizzata per il giornale

## Come Utilizzare il Progetto

### Compilazione di un'Edizione

Per compilare un'edizione del giornale, utilizzare XeLaTeX:

```bash
cd edizioni
xelatex edizione-febbraio.tex
```

### Creazione di una Nuova Edizione

Per creare una nuova edizione:

1. Copiare il file `edizione-febbraio.tex` e rinominarlo (es. `edizione-marzo.tex`)
2. Modificare le informazioni dell'intestazione (data, numero, ecc.)
3. Creare nuovi file per gli articoli nella cartella `sezioni/` o modificare quelli esistenti
4. Aggiornare i riferimenti ai file delle sezioni nel nuovo file dell'edizione

### Creazione di un Nuovo Articolo

Per creare un nuovo articolo:

1. Creare un nuovo file nella cartella `sezioni/` (es. `articolo3.tex`)
2. Utilizzare l'ambiente `article` o `post` come nei file di esempio
3. Includere il nuovo articolo nel file dell'edizione con `\input{../sezioni/articolo3}`

## Rendere la Classe LaTeX Disponibile nel Sistema

Per rendere la classe `newspaper.cls` sempre disponibile nel sistema, è possibile utilizzare uno dei seguenti metodi:

### Metodo 1: Utilizzare la Cartella texmf Locale

1. La classe è già stata copiata nella cartella `texmf/tex/latex/newspaper/` del progetto
2. Per renderla disponibile a livello di sistema, copiare la cartella `texmf` nella directory home dell'utente:

```bash
cp -r texmf ~/texmf
```

3. Aggiornare il database di TeX:

```bash
texhash ~/texmf
```

### Metodo 2: Utilizzare un Percorso Relativo

Se non si desidera installare la classe a livello di sistema, è possibile utilizzare un percorso relativo nel file dell'edizione:

```latex
\documentclass{../newspaper}
```

Oppure copiare il file `newspaper.cls` nella stessa cartella del file dell'edizione.

### Metodo 3: Impostare la Variabile TEXINPUTS

È possibile impostare la variabile d'ambiente TEXINPUTS per includere la cartella del progetto:

```bash
export TEXINPUTS=/Users/sbart64/sviluppo/Classe\ News\ laTex//:$TEXINPUTS
```

Aggiungere questa riga al file `.bashrc` o `.zshrc` per renderla permanente.

## Struttura dei File

- `newspaper.cls`: La classe LaTeX personalizzata per il giornale
- `edizioni/edizione-febbraio.tex`: File principale per l'edizione di febbraio
- `sezioni/editoriale.tex`: Editoriale del giornale
- `sezioni/articolo1.tex`: Articolo sulla cultura
- `sezioni/articolo2.tex`: Articolo sulla tecnologia
- `sezioni/contatti.tex`: Sezione dei contatti