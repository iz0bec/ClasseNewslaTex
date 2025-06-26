# Script di Installazione e Aggiornamento per la Classe LaTeX Newspaper

Questo documento spiega come utilizzare gli script forniti per installare e aggiornare la classe LaTeX `newspaper.cls` nel tuo ambiente TeX Live.

## Prerequisiti

- Una distribuzione TeX Live installata (incluso MacTeX su macOS)
- Permessi di scrittura nella directory `~/texmf`

## Script Disponibili

Sono disponibili due script:

1. `installa_classe_texlive.sh`: Per la prima installazione della classe
2. `aggiorna_classe_texlive.sh`: Per aggiornare la classe quando viene modificata

## Come Utilizzare gli Script

### Prima Installazione

Per installare la classe `newspaper.cls` per la prima volta, esegui:

```bash
./installa_classe_texlive.sh
```

Questo script:
1. Crea la directory `~/texmf/tex/latex/newspaper` se non esiste
2. Copia il file `newspaper.cls` in questa directory
3. Aggiorna il database di TeX con `texhash` o `mktexlsr`

### Aggiornamento della Classe

Dopo aver modificato il file `newspaper.cls`, per aggiornare la versione installata, esegui:

```bash
./aggiorna_classe_texlive.sh
```

Questo script:
1. Verifica se la classe è già installata
2. Confronta la data di modifica del file sorgente con quella del file installato
3. Aggiorna il file se necessario
4. Aggiorna il database di TeX

## Risoluzione dei Problemi

### Permessi di Esecuzione

Se non riesci ad eseguire gli script, potrebbe essere necessario renderli eseguibili:

```bash
chmod +x installa_classe_texlive.sh
chmod +x aggiorna_classe_texlive.sh
```

### Aggiornamento Manuale del Database

Se gli script non riescono ad aggiornare il database di TeX, puoi farlo manualmente:

```bash
texhash ~/texmf
```

oppure

```bash
mktexlsr ~/texmf
```

### Verifica dell'Installazione

Per verificare che la classe sia installata correttamente, puoi creare un documento di test:

```latex
\documentclass{newspaper}
\begin{document}
Test della classe newspaper.
\end{document}
```

Compila questo documento con XeLaTeX o LuaLaTeX:

```bash
xelatex test.tex
```

## Note Importanti

- La classe `newspaper.cls` richiede XeLaTeX o LuaLaTeX per la compilazione a causa dell'uso di `fontspec` e altre funzionalità avanzate.
- Gli script sono progettati per funzionare su macOS e Linux. Su Windows, potrebbe essere necessario adattarli o seguire le istruzioni manuali nel file `INSTALLAZIONE_CLASSE.md`.

## Ulteriori Informazioni

Per informazioni più dettagliate sull'installazione manuale o su come installare la classe con MiKTeX, consulta il file `INSTALLAZIONE_CLASSE.md`.