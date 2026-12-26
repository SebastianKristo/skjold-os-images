#!/usr/bin/env bash
# Kopierer de ferdige Docker-bildene fra skjold til dette repoets register, uten å bygge dem på nytt.
# Bruk: ./kopier.sh [navn]   (uten navn: alle i images.txt)
set -uo pipefail
cd "$(dirname "$0")"
FRA=${FRA:-ghcr.io/sebastiankristo/skjold}
TIL=${TIL:-ghcr.io/sebastiankristo/skjold-os-images}
OPPSUMMERING=${GITHUB_STEP_SUMMARY:-/dev/null}

mapfile -t alle < <(grep -vE '^[[:space:]]*(#|$)' images.txt)
if [ $# -gt 0 ] && [ "$1" != alle ]; then
  printf '%s\n' "${alle[@]}" | grep -qxF -- "$1" || { echo "Ukjent bilde: $1" >&2; exit 2; }
  alle=("$1")
fi

# Sjekksummen til et bilde. Tom når bildet ikke finnes.
sum() { docker buildx imagetools inspect "$1" --format '{{.Manifest.Digest}}' 2>/dev/null; }

feil=0
printf '| Bilde | Resultat | Sjekksum |\n|---|---|---|\n' >> "$OPPSUMMERING"
for n in "${alle[@]}"; do
  kilde=$(sum "$FRA/$n:latest")
  if [ -z "$kilde" ]; then r='FEIL: finnes ikke i skjold'; feil=1
  elif [ "$(sum "$TIL/$n:latest")" = "$kilde" ]; then r='uendret'
  else
    # Egen merkelapp per utgave, så det går an å gå tilbake til en tidligere.
    merke="utgave-$(cut -c8-19 <<<"$kilde")"
    r='FEIL: kopieringen gikk ikke'
    # Registeret avviser av og til et bilde («denied») og godtar det samme like etter.
    for pause in 0 15 45; do
      sleep "$pause"
      if docker buildx imagetools create -t "$TIL/$n:latest" -t "$TIL/$n:$merke" "$FRA/$n@$kilde" >/dev/null \
        && [ "$(sum "$TIL/$n:latest")" = "$kilde" ]; then r="kopiert ($merke)"; break; fi
    done
    [[ $r == FEIL* ]] && feil=1
  fi
  echo "$n: $r ${kilde:-}"
  printf '| %s | %s | `%s` |\n' "$n" "$r" "${kilde:0:19}" >> "$OPPSUMMERING"
done
exit $feil
