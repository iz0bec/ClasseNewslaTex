# Documentazione Dettagliata della Classe Newspaper

Questa documentazione fornisce una guida completa all'utilizzo della classe LaTeX `newspaper` per la creazione di documenti in stile giornale.

## Indice

1. [Introduzione](#introduzione)
2. [Installazione](#installazione)
3. [Elementi del Giornale](#elementi-del-giornale)
4. [Comandi Principali](#comandi-principali)
5. [Ambienti](#ambienti)
6. [Esempi Pratici](#esempi-pratici)
7. [Personalizzazione Avanzata](#personalizzazione-avanzata)
8. [Risoluzione Problemi](#risoluzione-problemi)

## Introduzione

La classe `newspaper` è stata progettata per creare documenti LaTeX con layout simile a quello di un giornale tradizionale. Offre strutture predefinite per articoli con tutti gli elementi tipici di un quotidiano.

## Installazione

1. Assicurarsi che i file `newspaper.cls` si trovi nella stessa directory del documento principale o in una directory riconosciuta dal sistema LaTeX.
2. Nel preambolo del documento, utilizzare:
   ```latex
   \documentclass{newspaper}
   ```

## Elementi del Giornale

La classe supporta i seguenti elementi per ogni articolo:

- **Immagine in evidenza**: L'immagine principale dell'articolo
- **Titolo**: Il titolo principale dell'articolo
- **Sottotitolo**: Una breve descrizione o estensione del titolo
- **Occhiello/Claim**: Una frase breve che introduce l'articolo o ne evidenzia l'importanza
- **Data e Luogo**: Informazioni su quando e dove è avvenuto l'evento
- **Editore**: Chi ha scritto o pubblicato l'articolo
- **Corpo**: Il testo principale dell'articolo

## Comandi Principali

### Immagine in Evidenza
```latex
\featureimage[larghezza]{percorso}
```
Inserisce un'immagine con la larghezza specificata (opzionale, predefinita a `\textwidth`).

Esempio:
```latex
\featureimage[0.8\textwidth]{immagini/foto_principale.jpg}
```

### Titolo
```latex
\newspapertitle{testo}
```
Formatta il titolo principale dell'articolo.

Esempio:
```latex
\newspapertitle{Importante Scoperta Scientifica}
```

### Sottotitolo
```latex
\newspapersubtitle{testo}
```
Formatta il sottotitolo dell'articolo.

Esempio:
```latex
\newspapersubtitle{Ricercatori italiani rivoluzionano il campo della medicina}
```

### Occhiello/Claim
```latex
\newspaperclaim{testo}
```
Formatta l'occhiello o claim dell'articolo.

Esempio:
```latex
\newspaperclaim{ESCLUSIVO}
```

### Data e Luogo
```latex
\newspaperdateplace{data}{luogo}
```
Formatta la data e il luogo dell'articolo.

Esempio:
```latex
\newspaperdateplace{15 Novembre 2023}{Milano}
```

### Editore
```latex
\newspaperpublisher{nome}
```
Formatta il nome dell'editore o autore dell'articolo.

Esempio:
```latex
\newspaperpublisher{Mario Rossi}
```

## Ambienti

### Ambiente `article`
```latex
\begin{article}
  {percorso/immagine.jpg} % Immagine in evidenza
  {Titolo dell'articolo}
  {Sottotitolo dell'articolo}
  {OCCHIELLO/CLAIM}
  {Data}
  {Luogo}
  
  Corpo dell'articolo...
\end{article}
```
Questo ambiente crea un articolo completo con tutti gli elementi.

### Ambiente `post`
```latex
\begin{post}
  {percorso/immagine.jpg} % Immagine in evidenza
  {Titolo del post}
  {Sottotitolo del post}
  {OCCHIELLO/CLAIM}
  {Data}
  {Luogo}
  
  Corpo del post...
\end{post}
```
Questo ambiente crea un post più compatto, ideale per notizie brevi o secondarie.

## Esempi Pratici

### Esempio di Prima Pagina

```latex
\documentclass{newspaper}

\begin{document}

% Intestazione del giornale
\begin{center}
  \fontsize{36pt}{40pt}\selectfont\textbf{IL QUOTIDIANO}
  \vspace{0.2cm}
  
  \fontsize{14pt}{16pt}\selectfont\textit{L'informazione che conta}
  \vspace{0.2cm}
  
  \rule{0.8\textwidth}{1pt}
  \vspace{0.5cm}
\end{center}

% Articolo principale
\begin{article}
  {immagini/notizia_principale.jpg}
  {Svolta nelle Trattative Internazionali}
  {Accordo storico raggiunto dopo mesi di negoziati}
  {ULTIMA ORA}
  {16 Novembre 2023}
  {Bruxelles}
  
  Dopo mesi di intense trattative, i rappresentanti delle nazioni coinvolte 
  hanno finalmente raggiunto un accordo che promette di cambiare gli equilibri 
  geopolitici. L'intesa, firmata ieri sera a Bruxelles, prevede...
\end{article}

% Articoli secondari
\begin{post}
  {immagini/economia.jpg}
  {Mercati in crescita}
  {Borsa: indici positivi per il terzo giorno consecutivo}
  {ECONOMIA}
  {16 Novembre 2023}
  {Milano}
  
  I principali indici di borsa hanno chiuso in positivo per il terzo giorno 
  consecutivo, segnando un incremento medio del 2,3\%...
\end{post}

\end{document}
```

## Personalizzazione Avanzata

### Modifica dei Font

Per cambiare i font utilizzati, modificare le seguenti righe nel file `newspaper.cls`:

```latex
\setmainfont{Times New Roman}
\setsansfont{Arial}
```

### Modifica dei Colori

Per cambiare i colori predefiniti, modificare le definizioni dei colori:

```latex
\definecolor{titlecolor}{RGB}{0,0,0}      % Colore per i titoli
\definecolor{subtitlecolor}{RGB}{70,70,70} % Colore per i sottotitoli
\definecolor{accentcolor}{RGB}{128,0,0}   % Colore di accento
```

### Modifica del Layout delle Colonne

Per cambiare il numero di colonne predefinito, modificare:

```latex
\begin{multicols}{2} % Cambiare 2 con il numero desiderato
```

## Risoluzione Problemi

### Problemi con i Font

Se si verificano errori relativi ai font, assicurarsi di:

1. Utilizzare XeLaTeX o LuaLaTeX per la compilazione
2. Avere i font specificati installati nel sistema
3. In alternativa, modificare i font nel file `.cls` con font disponibili

### Problemi con le Immagini

Se le immagini non vengono visualizzate correttamente:

1. Verificare che il percorso sia corretto
2. Assicurarsi che il formato dell'immagine sia supportato (preferibilmente JPG, PNG o PDF)
3. Controllare che il pacchetto `graphicx` sia caricato correttamente

### Problemi di Compilazione

Se si verificano errori durante la compilazione:

1. Verificare che tutti i pacchetti richiesti siano installati
2. Controllare la sintassi LaTeX per eventuali errori
3. Provare a compilare con un editor LaTeX che mostri gli errori in dettaglio