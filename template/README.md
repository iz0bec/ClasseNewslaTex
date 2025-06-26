# Template per ClasseNewslaTex

Questa cartella contiene i template per i diversi blocchi che possono essere utilizzati per creare un'edizione del giornale.

## Template disponibili

### Template di base

- `template-edizione-completa.tex`: Template completo per un'intera edizione del giornale, che mostra come combinare i vari elementi.

### Blocchi di contenuto

- `template-articolo.tex`: Template per un articolo standard con titolo, sottotitolo, categoria, data, luogo e corpo del testo.
- `template-editoriale.tex`: Template per l'editoriale del direttore o di un autore principale.
- `template-post.tex`: Template per un post breve (versione compatta di un articolo).
- `template-intervista.tex`: Template per un'intervista in formato domanda-risposta.
- `template-contatti.tex`: Template per la sezione contatti con tabelle per le diverse sezioni/province.

### Elementi grafici e tabelle

- `template-immagine.tex`: Template per inserire immagini con didascalia, incluse varianti per immagini affiancate.
- `template-tabella.tex`: Template per inserire tabelle di dati, con varianti per stili diversi.

## Come utilizzare i template

1. Copia il template desiderato nella cartella `sezioni` o in un'altra posizione appropriata.
2. Rinomina il file in base al contenuto (es. `articolo1.tex`, `editoriale.tex`, ecc.).
3. Modifica il contenuto sostituendo i segnaposto con il testo e le immagini reali.
4. Includi il file nell'edizione principale utilizzando il comando `\input{percorso/al/file}`.

## Esempio di utilizzo

Per creare una nuova edizione:

1. Copia `template-edizione-completa.tex` nella cartella principale delle edizioni.
2. Rinomina il file (es. `edizione-luglio-2025.tex`).
3. Crea i file per i singoli articoli, editoriali, ecc. nella cartella `sezioni`.
4. Modifica il file dell'edizione per includere i file corretti con i comandi `\input`.
5. Compila l'edizione utilizzando lo script `compila_edizione.sh`.

## Note

- I template utilizzano il pacchetto `lipsum` per generare testo fittizio. Rimuovi i comandi `\lipsum` quando inserisci il testo reale.
- Le immagini di esempio (`example-image`, `example-image-a`, ecc.) sono fornite dal pacchetto `mwe`. Sostituiscile con le immagini reali.
- Personalizza i template in base alle esigenze specifiche del tuo giornale.