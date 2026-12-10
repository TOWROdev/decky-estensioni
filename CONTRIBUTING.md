# Pubblicare un'estensione nel catalogo

Il catalogo è questo repository: `index.json` più i pacchetti in `packages/`. Decky lo legge da GitHub. Niente server, niente account, niente soldi: un'estensione in catalogo è gratis e le stelle danno solo gloria.

## Come si fa

1. **Un repository pubblico tuo per l'estensione**, con il codice. Le stelle di GitHub si danno ai repository: è lì che le riceverai.
2. **Il pacchetto:** da questa cartella lancia `./pack.sh percorso/della/estensione`. Crea `packages/<id>-<versione>.zip` e stampa la voce da mettere in `index.json`, con lo SHA-256.
3. **La pull request:** aggiungi il pacchetto e la voce, con `author` (il tuo nome, come vuoi che compaia), `github` (il tuo account GitHub) e `repo` (il tuo repository). Controlla che il file rispetti `schema/index.schema.json`.
4. Un revisore legge il codice e, se va bene, fa il merge. Da quel momento l'estensione compare nel mini store.

Per un aggiornamento: nuova versione nel manifest, nuovo pacchetto (il vecchio resta), voce aggiornata. Gli utenti scelgono quando aggiornare; se chiedi un permesso o un dominio in più, Decky chiede di nuovo il consenso.

## Che cosa controlla il revisore

- Il pacchetto contiene esattamente il codice del tuo repository, leggibile, senza offuscamento né codice minificato di cui non si trovi la fonte.
- `permissions` e `network` nella voce sono identici a quelli del manifest, e ognuno serve davvero.
- Nessuna raccolta di dati: ciò che l'estensione legge non esce da lì, salvo quando è lo scopo dichiarato e spiegato nella descrizione.
- Niente pubblicità, pagamenti, abbonamenti, richieste di denaro o link di affiliazione. Le estensioni sono gratuite.
- Il nome non imita Decky, TOWRO o altri marchi, e non impersona altre estensioni. `id` nuovo e unico.
- Fa quello che dice. Funziona nell'area di 618 × 130 punti.

Il revisore può rifiutare senza spiegazioni dettagliate e può togliere dal catalogo un'estensione già pubblicata.

## Di chi è

L'estensione è tua. Nel mini store di Decky compare con il tuo nome e il link al tuo profilo GitHub, le stelle vanno al tuo repository, e codice e licenza restano tuoi: questo repository la distribuisce e basta.

Per questo `github` deve essere l'account che apre la pull request (lo controlla un'azione automatica): nessuno può pubblicare a nome tuo, né aggiornare la tua estensione al posto tuo.

## Responsabilità

Le estensioni appartengono ai loro autori, che ne rispondono. TOWRO non ne è responsabile e non ne garantisce il funzionamento: il revisore fa un controllo di buon senso, non una certificazione. Inviando una pull request confermi di avere i diritti su ciò che pubblichi.

## Segnalazioni

Estensione malevola o che viola le regole: apri una issue. Per Decky stesso l'unico contatto ufficiale è staff@towro.it.

## Formato di `index.json`

```json
{
  "version": 1,
  "extensions": [
    {
      "id": "world-clock",
      "name": "Orologio del mondo",
      "author": "TOWRO",
      "description": "L'ora in quattro città.",
      "icon": "globe",
      "version": "1.0.0",
      "minDecky": "2.0.0",
      "permissions": ["theme", "storage"],
      "network": [],
      "download": "packages/world-clock-1.0.0.zip",
      "sha256": "…64 cifre esadecimali…",
      "repo": "autore/repository",
      "github": "autore"
    }
  ]
}
```

`download` è relativo a `index.json` (oppure un indirizzo https su GitHub). Decky scarta le voci non valide, verifica lo SHA-256 prima di aprire lo zip e rifiuta il pacchetto se id, versione, permessi o domini non coincidono con la voce.
