# Skjold OS – Docker-bilder

Alle Docker-bildene til Skjold på ett sted. Bildene ligger under «Packages» og hentes slik:

```
docker pull ghcr.io/sebastiankristo/skjold-os-images/musikk:latest
```

| Navn | Tjeneste |
|---|---|
| `musikk` | Skjold Musikk |
| `finner` | Finner høyttalere på hjemmenettet for Musikk |
| `media` | Skjold Media |
| `bilder` | Skjold Bilder |
| `bilder-ml` | Egen maskinlæring for gamle Bilder-oppsett (utgått) |
| `drive` | Skjold Drive |
| `drive-lager` | Ekstra disk for Drive på en annen maskin |
| `kontor` | Dokument, Regneark og Presentasjon |
| `notat` | Skjold Notater |
| `huske` | Skjold Huske |
| `torden` | Skjold Torden |
| `glimt` | Skjold Glimt |
| `skriv` | Skjold Skriv |
| `backup` | Skjold Backup |
| `stack` | Skjold Stack |
| `oppdaterer` | Lar tjenestene oppdatere seg fra appen |

## Slik virker det

Bildene bygges i `SebastianKristo/skjold`. `kopier.sh` kopierer de ferdige bildene hit hver natt, uten å bygge dem
på nytt, så de er identiske. Hver utgave får også en egen merkelapp, `utgave-…`, så det går an å gå tilbake.

- **Hente med en gang:** Actions → «Kopier Docker-bildene» → Run workflow.
- **Nytt bilde:** legg navnet i `images.txt`.

## Tilgang

Repoet og bildene er åpne, så en server kan hente dem uten å logge inn. De samme bildene ligger fortsatt under
`ghcr.io/sebastiankristo/skjold/`, og eksisterende oppsett henter derfra til de blir byttet over.

## Ikke med

Skjold OS lager egne utgaver av noen av appene, med Skjold-innloggingen foran. De bygges på serveren av Skjold OS
og ligger ikke her.
