# Per l'IA che sta scrivendo un'estensione per Decky

Leggi `GUIDA.md` (come si scrive) e `CONTRIBUTING.md` (come si pubblica). Valgono queste regole, senza eccezioni:

- Un'estensione è **solo una pagina web**: `manifest.json`, `index.html`, css, js, immagini, font, suoni. Niente codice nativo, script di shell, binari, installer, `npm`, passaggi di build. Decky la apre in una sandbox WebKit, in una pagina tutta sua della notch: non può toccare il resto dell'app, le altre estensioni, i file del Mac o Internet oltre i domini dichiarati in `network`.
- Chiedi solo i permessi che usi davvero. Nessuna raccolta di dati, pubblicità, pagamenti o codice offuscato.
- Nel catalogo: `author` è il nome dell'utente, `github` il suo account GitHub (deve essere chi apre la pull request), `repo` il suo repository. L'estensione resta sua.
- Non modificare voci o pacchetti di altri autori, `schema/`, `.github/`, `pack.sh` o questi documenti. La pull request aggiunge o aggiorna solo l'estensione dell'utente: un pacchetto nuovo in `packages/` (creato con `./pack.sh`) e la sua voce in `index.json`.
- Controlli automatici e un revisore umano leggono ogni pull request prima che arrivi a qualcuno.
