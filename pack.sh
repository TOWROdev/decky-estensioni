#!/bin/zsh
# Uso: ./pack.sh cartella-estensione → packages/<id>-<versione>.zip e la voce per index.json
set -euo pipefail
here="${0:A:h}"
src="${1:?Uso: pack.sh cartella-estensione}"
src="${src:A}"
[[ -f "$src/manifest.json" && -f "$src/index.html" ]] || { echo "servono manifest.json e index.html" >&2; exit 1; }
if [[ -n "$(find "$src" -type l)" ]]; then echo "collegamenti simbolici non ammessi" >&2; exit 1; fi
out="$(python3 - "$src/manifest.json" <<'PY'
import json, sys
m = json.load(open(sys.argv[1], encoding='utf-8'))
print(m['id'] + '-' + m['version'])
PY
)"
zipf="$here/packages/$out.zip"
mkdir -p "$here/packages"
rm -f "$zipf"
(cd "$src" && zip -qrX "$zipf" . -x '.*' -x '*/.*' -x '__MACOSX/*')
sha="$(shasum -a 256 "$zipf" | cut -d' ' -f1)"
python3 - "$src/manifest.json" "packages/$out.zip" "$sha" <<'PY'
import json, sys
m = json.load(open(sys.argv[1], encoding='utf-8'))
e = {k: m[k] for k in ('id', 'name', 'author', 'description', 'icon', 'version', 'minDecky', 'permissions', 'network')}
e['download'] = sys.argv[2]
e['sha256'] = sys.argv[3]
e['repo'] = 'tuo-account/tuo-repository'
e['github'] = 'tuo-account'
print(json.dumps(e, ensure_ascii=False, indent=2))
PY
