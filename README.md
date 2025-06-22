# Classe LaTeX per Newspaper

Questa è una classe LaTeX personalizzata per creare documenti in stile giornale (newspaper). La classe fornisce una struttura predefinita per articoli di giornale con tutti gli elementi tipici.

## Caratteristiche

La classe `newspaper` supporta i seguenti elementi:

- Immagine in evidenza
- Titolo
- Sottotitolo
- Occhiello/claim
- Data e Luogo
- Editore
- Corpo del testo

## Requisiti

Per utilizzare questa classe è necessario:

- Una distribuzione LaTeX aggiornata (TeXLive, MiKTeX, ecc.)
- XeLaTeX o LuaLaTeX per il supporto completo dei font

## Come utilizzare la classe

### Compilazione

Per compilare un documento che utilizza questa classe, si consiglia di utilizzare XeLaTeX o LuaLaTeX:

```
xelatex esempio_giornale.tex
```

oppure

```
lualatex esempio_giornale.tex
```

### Struttura di base

Ecco un esempio di struttura base per un documento che utilizza questa classe:

```latex
\documentclass{newspaper}

\begin{document}

% Intestazione del giornale
\begin{center}
  \fontsize{36pt}{40pt}\selectfont\textbf{NOME DEL GIORNALE}
  \vspace{0.2cm}
  
  \fontsize{14pt}{16pt}\selectfont\textit{Slogan del giornale}
  \vspace{0.2cm}
  
  \rule{0.8\textwidth}{1pt}
  \vspace{0.5cm}
\end{center}

% Articolo
\begin{article}
  {percorso/immagine.jpg} % Immagine in evidenza
  {Titolo dell'articolo}
  {Sottotitolo dell'articolo}
  {OCCHIELLO/CLAIM}
  {Data}
  {Luogo}
  
  Corpo dell'articolo...
\end{article}

\end{document}
```

### Comandi disponibili

- `\featureimage[larghezza]{percorso}`: Inserisce un'immagine in evidenza
- `\newspapertitle{titolo}`: Formatta il titolo principale
- `\newspapersubtitle{sottotitolo}`: Formatta il sottotitolo
- `\newspaperclaim{occhiello}`: Formatta l'occhiello o claim
- `\newspaperdateplace{data}{luogo}`: Formatta data e luogo
- `\newspaperpublisher{editore}`: Formatta il nome dell'editore

### Ambienti disponibili

- `article`: Per articoli principali con layout completo
- `post`: Per articoli più compatti

## Personalizzazione

La classe può essere personalizzata modificando i parametri nel file `newspaper.cls`. È possibile cambiare:

- Font
- Colori
- Dimensioni
- Layout delle colonne
- Spaziature

## Esempio

Vedi il file `esempio_giornale.tex` per un esempio completo di utilizzo della classe.