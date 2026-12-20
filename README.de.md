# Passungen mit FDM Fit Lab messen

[English](README.md) · [Nederlands](README.nl.md) · [Deutsch](README.de.md) · [Français](README.fr.md)

Miss Bohrungen, Spiel und Schnappverbindungen mit sechs OpenSCAD-Prüfkörpern und einer CSV-Auswertung.

![Vorschau · Passungen mit FDM Fit Lab messen](preview.png)

## Bericht in 30 Sekunden ausprobieren

Für die Demo genügt Node.js 24 ohne Drucker oder weitere Pakete.

```sh
node analyze.mjs data/demo.csv --lang en
```

Eine senkrechte 5-mm-Bohrung mit fiktiven Messwerten von 4,80 und 4,90 mm ergibt 4,85 mm im Mittel, also 0,15 mm Untermaß. Bei 0,20 mm je Seite gleitet ein Teil und ein anderes braucht Druck. Wiederhole den Versuch. [Beispielbericht](example.md). Mit `--lang nl` erhältst du niederländische Tabellen.

## Welcher Prüfkörper passt?

- [Bohrung](coupons/hole-size.scad) — größter frei passender Prüfstift je Richtung.

- [Stiftspiel](coupons/peg-clearance.scad) — Passung für jedes seitliche Spiel.

- [Wandstärke](coupons/wall-thickness.scad) — Dicke und Versagensart.

- [Überhang](coupons/overhang.scad) — Winkel zur Vertikalen und Bewertung.

- [Gewinde](coupons/threads.scad) — Passung oder Ergebnis des Einsatzes.

- [Schnapphaken](coupons/snap-fit.scad) — Zyklen und Versagensart.

## Selbst messen

Lass `lib.scad` bei den Modellen. Öffne eine Datei in OpenSCAD ab 2021.01, rendere mit F6, exportiere STL und prüfe die Schichten. Die Gewindeplatte braucht viel Zeit und Speicher. Beginne mit der Lochlehre.

Nutze [Protokoll](method.md) und [Messblatt](forms/measurement-record.md). Halte das Profil konstant. Kopiere die [CSV-Kopfzeile](data/measurements-template.csv) je Drucker, Profil und Charge. Nutze Dezimalpunkte, kennzeichne echte Daten mit `synthetic=no` und dokumentiere Ausschlüsse.

`node analyze.mjs data/measurements.csv --lang en --publish` erzeugt lokal Markdown und lehnt synthetische oder unmarkierte Zeilen ab. Das Programm kann Messungen nicht bestätigen und gruppiert nach Merkmal und Material. Trenne Drucker. Die Passung gilt nur für den getesteten Aufbau.

## Lokal testen

Führe die Tests nach der Installation im Projektverzeichnis aus.

```sh
node --test
```

## Herkunft und Dokumentation

Entwickelt von [OmniTechs](https://omnitechs.nl/de) in den Niederlanden. [Zum Leitfaden](https://omnitechs.nl/de/toleranzen-und-spiel-beim-3d-druck-teile-passend-zu-ihrem-zweck)

[Versionen](https://github.com/omnitechs/fdm-fit-lab/releases) · [Mitmachen](CONTRIBUTING.md) · [Zitieren](CITATION.cff) · [MIT-Lizenz](LICENSE)
