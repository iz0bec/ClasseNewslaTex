\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{newspaper}[2023/11/01 Newspaper Class]

% Caricamento della classe di base
\LoadClass[a4paper,11pt]{article}

% Pacchetti necessari
\RequirePackage{geometry}       % Per impostare i margini
\RequirePackage{multicol}       % Per il layout a colonne
\RequirePackage{graphicx}       % Per gestire le immagini
\RequirePackage{xcolor}         % Per i colori
\RequirePackage{titlesec}       % Per personalizzare i titoli
\RequirePackage{fancyhdr}       % Per intestazioni e piè di pagina
\RequirePackage{fontspec}       % Per gestire i font (richiede XeLaTeX o LuaLaTeX)
\RequirePackage{microtype}      % Per miglioramenti tipografici
\RequirePackage{ragged2e}       % Per allineamento del testo
\RequirePackage{enumitem}       % Per liste personalizzate
\RequirePackage{caption}        % Per didascalie
\RequirePackage{lettrine}       % Per capilettera
\RequirePackage{setspace}       % Per interlinea
\RequirePackage{datetime2}      % Per formattazione date
\RequirePackage{seqsplit}       % Per dividere sequenze di caratteri

% Impostazione della geometria della pagina
\geometry{top=1.5cm, bottom=1.5cm, left=1.5cm, right=1.5cm}

% Impostazione del layout a colonne
\setlength{\columnsep}{0.7cm}

% Impostazione dei font (richiede XeLaTeX o LuaLaTeX)
%\setmainfont{Times New Roman}
\setmainfont{Times New Roman}[
  ItalicFont = Times New Roman Italic,
  BoldFont = Times New Roman Bold,
  BoldItalicFont = Times New Roman Bold Italic
]
\setsansfont{Arial}

% Impostazione dei colori
\definecolor{titlecolor}{RGB}{0,0,0}      % Nero per i titoli
\definecolor{subtitlecolor}{RGB}{70,70,70} % Grigio scuro per i sottotitoli
\definecolor{accentcolor}{RGB}{128,0,0}   % Bordeaux come colore di accento

% Impostazione dell'intestazione e del piè di pagina
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}
\fancyfoot[C]{\thepage}

% Definizione dei comandi per gli elementi del giornale

% Comando per l'immagine in evidenza
\newcommand{\featureimage}[2][\columnwidth]{%
  \begin{center}
    \includegraphics[width=#1]{#2}
  \end{center}
}

% Comando per il titolo principale
\newcommand{\newspapertitle}[1]{%
  \begin{center}
    \fontsize{24pt}{28pt}\selectfont\textbf{\color{titlecolor}#1}
  \end{center}
}

% Comando per il sottotitolo
\newcommand{\newspapersubtitle}[1]{%
  \begin{center}
    \fontsize{16pt}{20pt}\selectfont\textit{\color{subtitlecolor}#1}
  \end{center}
}

% Comando per l'occhiello/claim
\newcommand{\newspaperclaim}[1]{%
  \begin{center}
    \fontsize{14pt}{18pt}\selectfont\textbf{\color{accentcolor}#1}
  \end{center}
}

% Comando per data e luogo
\newcommand{\newspaperdateplace}[2]{%
  \begin{center}
    \fontsize{10pt}{12pt}\selectfont\textbf{#1, #2}
  \end{center}
}

% Comando per indicare il curatore
\newcommand{\newspapercurator}[1]{%
  \begin{center}
    \fontsize{11pt}{13pt}\selectfont\textit{A cura di: #1}
  \end{center}
}

% Comando per l'editore
\newcommand{\newspaperpublisher}[1]{%
  \begin{center}
    \fontsize{12pt}{14pt}\selectfont\textsc{#1}
  \end{center}
}

% Comando per iniziare un articolo
\newenvironment{article}[7][]{%
  % #1: opzioni (opzionale)
  % #2: immagine in evidenza
  % #3: titolo
  % #4: sottotitolo
  % #5: occhiello/claim
  % #6: data
  % #7: luogo
  \begin{center}
    \featureimage[0.95\columnwidth]{#2}
    \newspapertitle{#3}
    \newspapersubtitle{#4}
    \newspaperclaim{#5}
    \newspaperdateplace{#6}{#7}
  \end{center}
  \vspace{0.5cm}
}{%
  \vspace{1cm}
  \hrule
  \vspace{1cm}
}

% Comando per iniziare un post (versione più compatta di un articolo)
\newenvironment{post}[7][]{%
  % #1: opzioni (opzionale)
  % #2: immagine in evidenza
  % #3: titolo
  % #4: sottotitolo
  % #5: occhiello/claim
  % #6: data
  % #7: luogo
  \begin{minipage}{\linewidth}
    \featureimage[0.9\columnwidth]{#2}
    \newspapertitle{#3}
    \newspapersubtitle{#4}
    \newspaperclaim{#5}
    \newspaperdateplace{#6}{#7}
  \end{minipage}
  \vspace{0.3cm}
}{%
  \vspace{0.5cm}
  \hrule
  \vspace{0.5cm}
}

% Ambiente per l'intestazione del giornale (fuori dalle colonne)
\newenvironment{newspaper_header}[3]{%
  % #1: numero edizione
  % #2: data edizione (giorno, mese e anno)
  % #3: titolo del giornale
  \begin{center}
    % Logo e data in alto
    \vspace{0.2cm}
    \fontsize{10pt}{12pt}\selectfont\textsc{#2}
    \hfill
    \fontsize{10pt}{12pt}\selectfont\textsc{Edizione Federazione PZ MT}
    \vspace{0.3cm}
    
    % Linea sottile sopra il titolo
    \rule{\textwidth}{0.4pt}
    \vspace{0.2cm}
    
    % Titolo principale del giornale
    \fontsize{42pt}{44pt}\selectfont\textbf{\textsc{#3}}
    \vspace{0.2cm}
    
    % Motto del giornale
    \fontsize{10pt}{12pt}\selectfont\textit{" Eretta in Ente Morale con R.D. 24 giugno 1923, n. 1371"}
    \vspace{0.2cm}
    
    % Linea sottile sotto il titolo
    \rule{\textwidth}{0.4pt}
    \vspace{0.2cm}
    
    % Informazioni aggiuntive
    \fontsize{9pt}{11pt}\selectfont\textbf{Anno I, Numero #1}
    \hfill
    \fontsize{9pt}{11pt}\selectfont\textbf{www.combattentiereduci.it}
    
    % Linea finale
    \vspace{0.2cm}
    \rule{\textwidth}{1pt}
    \vspace{0.5cm}
  \end{center}
}{%
  % Nessuna azione alla chiusura dell'ambiente
}

% Comando per iniziare un editoriale
\newenvironment{editorial}[7][]{%
  % #1: opzioni (opzionale)
  % #2: immagine in evidenza
  % #3: titolo
  % #4: sottotitolo
  % #5: occhiello/claim
  % #6: data
  % #7: curatore
  \begin{center}
    \featureimage[0.7\textwidth]{#2}
    \newspapertitle{#3}
    \newspapersubtitle{#4}
    \newspaperclaim{#5}
    \newspaperdateplace{#6}{}
    \newspapercurator{#7}
  \end{center}
  \vspace{0.5cm}
}{%
  \vspace{1cm}
  \hrule
  \vspace{1cm}
}

% Non impostiamo più il layout a colonne automaticamente
% in modo da poter avere l'intestazione a tutta pagina e gestire manualmente le colonne

% Comando per iniziare una sezione con tabella di contatti
\newenvironment{section_contacts}[5]{%
  % #1: nome sezione
  % #2: luogo e provincia
  % #3: presidente
  % #4: email e telefono (formato: email, telefono)
  % #5: URL
  \begin{center}
    \begin{tabular}{|p{0.11\columnwidth}|p{0.11\columnwidth}|p{0.11\columnwidth}|p{0.25\columnwidth}|p{0.32\columnwidth}|}
      \hline
      \textbf{\small Sezione} & \textbf{\small Luogo e Provincia} & \textbf{\small Presidente} & \textbf{\small Contatti} & \textbf{\small URL} \\ \hline
      \small \textbf{#1} & \small #2 & \small #3 & {\small \raggedright #4} & \small \texttt{\seqsplit{#5}} \\ \hline
    \end{tabular}
  \end{center}
  \vspace{0.05cm}
}{%
  \vspace{0.05cm}
}

\endinput
