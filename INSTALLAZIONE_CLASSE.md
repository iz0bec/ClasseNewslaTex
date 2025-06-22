# Installazione della Classe LaTeX Newspaper

Questo documento spiega come rendere la classe `newspaper.cls` sempre disponibile nel tuo ambiente LaTeX.

## Metodo 1: Installazione nella cartella texmf personale (consigliato)

Questo è il metodo più pulito e consigliato per installare la classe in modo che sia disponibile per tutti i tuoi progetti.

1. Crea la cartella `texmf` nella tua home directory se non esiste già:

```bash
mkdir -p ~/texmf/tex/latex/newspaper
```

2. Copia il file `newspaper.cls` nella cartella appena creata:

```bash
cp /Users/sbart64/sviluppo/Classe\ News\ laTex/newspaper.cls ~/texmf/tex/latex/newspaper/
```

3. Aggiorna il database di TeX:

```bash
texhash ~/texmf
```

Dopo questi passaggi, la classe `newspaper` sarà disponibile per tutti i tuoi documenti LaTeX, indipendentemente dalla cartella in cui ti trovi.

## Metodo 2: Copia locale nella cartella del progetto

Se preferisci mantenere la classe solo all'interno del progetto, puoi copiare il file `newspaper.cls` nella stessa cartella dei file `.tex` che lo utilizzano.

1. Per ogni nuova edizione, copia il file `newspaper.cls` nella cartella dell'edizione:

```bash
cp /Users/sbart64/sviluppo/Classe\ News\ laTex/newspaper.cls /Users/sbart64/sviluppo/Classe\ News\ laTex/edizioni/
```

Questo metodo è più semplice ma meno elegante, poiché dovrai avere una copia del file `newspaper.cls` in ogni cartella che contiene documenti che lo utilizzano.

## Metodo 3: Utilizzo di percorsi relativi

Puoi modificare la dichiarazione della classe nei file `.tex` per utilizzare un percorso relativo:

```latex
\documentclass{../newspaper}
```

Questo metodo funziona bene se la classe si trova in una cartella superiore rispetto ai file `.tex` che la utilizzano.

## Metodo 4: Impostazione della variabile TEXINPUTS

Puoi impostare la variabile d'ambiente `TEXINPUTS` per includere la cartella che contiene `newspaper.cls`:

```bash
export TEXINPUTS=/Users/sbart64/sviluppo/Classe\ News\ laTex//:$TEXINPUTS
```

Per rendere questa impostazione permanente, aggiungi la riga sopra al tuo file `.bashrc`, `.zshrc` o altro file di configurazione della shell.

## Verifica dell'installazione

Per verificare che la classe sia correttamente installata e disponibile, puoi utilizzare il comando `kpsewhich`:

```bash
kpsewhich newspaper.cls
```

Se l'installazione è avvenuta con successo, questo comando dovrebbe mostrare il percorso completo del file `newspaper.cls`.