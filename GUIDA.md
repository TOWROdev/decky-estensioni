# Scrivere un'estensione per Decky

Incolla questo file in una chat con un'IA (Claude, ChatGPT, quella che vuoi) e descrivi cosa vuoi: ti darà una cartella pronta da installare in Decky.

**Istruzioni per l'IA:** scrivi un'estensione per Decky rispettando tutto quello che segue. Restituisci i file `manifest.json` e `index.html` completi, senza dipendenze esterne e senza passaggi di build.

## Che cos'è

Una cartella con `manifest.json`, `index.html` ed eventuali file locali (css, js, immagini, font). Decky la mostra come pagina della notch aperta, dentro una sandbox web: niente codice nativo, solo HTML, CSS e JavaScript. La pagina vive solo mentre è aperta: quando l'utente la lascia viene distrutta. Le estensioni sono sempre gratuite.

## manifest.json

```json
{
  "id": "la-mia-estensione",
  "name": "La mia estensione",
  "version": "1.0.0",
  "author": "Il tuo nome",
  "description": "Una riga che dice che cosa fa.",
  "icon": "sparkles",
  "permissions": ["theme"],
  "network": [],
  "minDecky": "2.0.0"
}
```

| Campo | Regole |
| --- | --- |
| `id` | minuscole, cifre e trattini, da 3 a 64 caratteri, unico |
| `name` | massimo 40 caratteri |
| `version`, `minDecky` | numeri come `1.0.0` |
| `author` | massimo 60 caratteri |
| `description` | massimo 200 caratteri |
| `icon` | nome di un simbolo SF Symbols, es. `globe`, `timer`, `sparkles` |
| `permissions` | solo valori dalla tabella qui sotto; un valore sconosciuto fa rifiutare l'estensione |
| `network` | domini esatti raggiungibili in https, es. `api.esempio.com`, massimo 10; `[]` se non serve Internet. Niente `http`, porte, jolly, indirizzi IP o nomi locali |

Chiedi solo quello che usi: l'utente vede l'elenco prima di installare e ogni permesso o dominio nuovo richiede un nuovo consenso.

## `window.decky`

Esiste già quando parte il tuo script. Contiene solo i metodi dei permessi dichiarati. Tutti tornano una Promise, che viene rifiutata se non è permesso.

| Permesso | Metodo | Risultato |
| --- | --- | --- |
| `nowPlaying` | `decky.nowPlaying()` | `{title, artist, playing}` oppure `null` |
| `calendar` | `decky.calendar()` | eventi di oggi: `[{title, start, end, allDay}]`, date ISO 8601; lista vuota se Decky non vede il calendario |
| `storage` | `decky.storage.get(k)`, `.set(k, v)`, `.remove(k)`, `.keys()` | dati propri, qualsiasi valore JSON; 1 MB in tutto, 64 KB per valore |
| `openURL` | `decky.openURL("https://…")` | apre il browser; solo https, solo entro 2 secondi da un clic vero nella pagina, un link per clic |
| `theme` | `decky.theme()` | `{background, card, cardOpacity, accent, radius, text, muted}` |

Sempre presenti: `decky.version` (1) e `decky.permissions` (elenco di quelli concessi).

## Dove viene disegnata

Un'area di **618 × circa 130 punti** (fino a 144 sugli schermi senza notch), sempre scura. Non scorre la finestra e non cambia dimensione.

- Lascia lo sfondo trasparente (`background: transparent`): sotto c'è il tema dell'utente.
- Testo bianco; per i riquadri usa `decky.theme()` oppure `rgba(255,255,255,.07)` con angoli di 16 px.
- Impaginazione compatta, su una o due righe: non è una finestra. Se serve scorrere, usa `overflow: auto` su un elemento interno.
- Il primo clic funziona anche se Decky non è in primo piano.

## Che cosa non funziona (di proposito)

- Script remoti, `eval`, iframe, worker, form che inviano, finestre, `alert`/`confirm`/`prompt`, download. Metti tutto il codice dentro la cartella.
- Connessioni verso domini non in `network`; `http://` e WebSocket `ws://`. Per i dati usa `fetch` in https: il server deve permettere CORS (`Access-Control-Allow-Origin: *`), altrimenti il browser blocca la risposta.
- Link: `<a href>` non porta da nessuna parte; usa `decky.openURL` da un gestore di clic.
- `localStorage` e cookie non restano dopo la chiusura: usa `decky.storage`.
- File del Mac, appunti, microfono, fotocamera, posizione, notifiche: non ci sono e non ci saranno.

## Buone maniere

- Niente lavoro inutile: la pagina si ricrea a ogni apertura, quindi parti subito e leggi i dati salvati con `decky.storage`.
- Scrivi per Mac e Windows: font di sistema (`-apple-system, "Segoe UI", sans-serif`), niente che dipenda dal sistema.
- Tieni la cartella piccola. I limiti sono 50 MB e 2000 file; niente collegamenti simbolici.

## Provarla

Decky › Impostazioni › Estensioni › **Installa da cartella…**. Per vedere una modifica, reinstalla dalla stessa cartella: la copia viene sostituita e i dati salvati restano.

Vuoi condividerla? Leggi `CONTRIBUTING.md`.
