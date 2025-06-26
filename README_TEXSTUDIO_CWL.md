# Risoluzione del problema "Undefined control sequence" in TeXstudio

Questo documento spiega come risolvere il problema del comando `\subheading` che viene segnalato come "Undefined control sequence" in TeXstudio, nonostante sia correttamente definito nel file `newspaper.cls` e funzioni correttamente quando si compila da riga di comando.

## Il problema

TeXstudio non riconosce automaticamente il comando `\subheading` definito nel file della classe `newspaper.cls`, anche se la classe è stata installata correttamente nel sistema TeX. Questo causa:

1. Errori di evidenziazione (il comando appare in rosso nell'editor)
2. Messaggi di errore durante la compilazione all'interno di TeXstudio
3. Mancanza di autocompletamento per il comando

## La soluzione

Per risolvere questo problema, è necessario creare un file `.cwl` (Completion Word List) personalizzato che informi TeXstudio dell'esistenza del comando `\subheading`. I file `.cwl` sono utilizzati da TeXstudio per riconoscere comandi LaTeX validi e fornire funzionalità come l'autocompletamento e la verifica della sintassi.

### Installazione manuale

1. Crea la directory per i file `.cwl` personalizzati (se non esiste già):
   ```bash
   mkdir -p ~/.config/texstudio/completion/user
   ```

2. Crea un file chiamato `newspaper.cwl` in questa directory con il seguente contenuto:
   ```
   # newspaper.cwl for TeXstudio
   # Custom commands for the newspaper class
   
   \subheading{text}#S
   ```

3. Riavvia TeXstudio

4. Abilita il file `.cwl` in TeXstudio:
   - Vai su **Opzioni** → **Completamento** → **Carica file .cwl**
   - Cerca e seleziona `newspaper` nella lista

### Installazione automatica

Per semplificare il processo, è stato creato uno script di installazione:

1. Esegui lo script `installa_cwl_texstudio.sh` dalla directory del progetto:
   ```bash
   ./installa_cwl_texstudio.sh
   ```

2. Riavvia TeXstudio

3. Abilita il file `.cwl` come descritto sopra

## Note aggiuntive

- Se modifichi la definizione del comando `\subheading` nel file `newspaper.cls`, dovrai aggiornare anche il file `.cwl` per riflettere eventuali cambiamenti nella sintassi o nei parametri.

- Se aggiungi nuovi comandi personalizzati alla classe `newspaper.cls`, puoi aggiungerli anche al file `.cwl` seguendo lo stesso formato.

- Il formato base per definire un comando in un file `.cwl` è:
  ```
  \nomecomando{parametro}#S
  ```
  dove `#S` indica che si tratta di un comando di sezione.

## Riferimenti

- [Documentazione TeXstudio sui file .cwl](https://texstudio-org.github.io/background.html)
- [FAQ di TeXstudio](https://sourceforge.net/p/texstudio/wiki/Frequently%20Asked%20Questions/)