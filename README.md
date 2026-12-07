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

## Compatibilità con TeXstudio

La classe `newspaper.cls` è compatibile con TeXstudio, ma richiede alcune configurazioni specifiche per funzionare correttamente:

### Configurazione di TeXstudio

1. **Impostare XeLaTeX come compilatore predefinito**:
   - Vai su "Opzioni" > "Configura TeXstudio" (su macOS: "TeXstudio" > "Preferenze")
   - Nella sezione "Compilazione" > "Compilatore predefinito", seleziona "XeLaTeX"
   - Assicurati che anche la catena di compilazione (Build & View) sia impostata su "txs:///xelatex" o "txs:///compile"

2. **Verifica dell'installazione dei font**:
   - I font Linux Libertine e Linux Biolinum dovrebbero essere inclusi nella distribuzione TeX Live
   - Su macOS, puoi verificare se i font sono installati usando l'app "Font Book"

### Possibili problemi e soluzioni

1. **Errore "font-not-found"**:
   ```
   fontspec error: "font-not-found"
   The font "Linux Libertine O" cannot be found.
   ```
   
   **Soluzione**: Utilizza il pacchetto libertine che gestisce automaticamente i font:
   ```latex
   \usepackage{libertine}
   ```
   
   Oppure installa i font manualmente nel sistema.

2. **Errore "fontspec requires XeTeX or LuaTeX"**:
   
   **Soluzione**: Assicurati che TeXstudio stia utilizzando XeLaTeX o LuaLaTeX come compilatore predefinito, non pdfLaTeX.

3. **Problemi con i caratteri speciali**:
   
   **Soluzione**: Assicurati che il documento sia salvato con codifica UTF-8.
## Licenza

Distribuito con licenza [GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0).
