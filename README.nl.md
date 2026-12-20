# Passingen meten met FDM Fit Lab

[English](README.md) · [Nederlands](README.nl.md) · [Deutsch](README.de.md) · [Français](README.fr.md)

Meet gaten, speling en klikverbindingen met zes OpenSCAD-proefstukken en een CSV-analyse.

![Voorbeeld · Passingen meten met FDM Fit Lab](preview.png)

## Probeer het rapport in 30 seconden

Gebruik Node.js 24. Voor de demo heb je geen printer of extra pakketten nodig.

```sh
node analyze.mjs data/demo.csv --lang en
```

Een verticaal gat van 5 mm met fictieve metingen van 4,80 en 4,90 mm geeft gemiddeld 4,85 mm, dus 0,15 mm te klein. Bij 0,20 mm per kant schuift het ene proefstuk en vraagt het andere druk. Herhaal de proef. [Voorbeeldrapport](example.md). Kies `--lang nl` voor Nederlandse tabellen.

## Welk proefstuk kies je?

- [Gatmaat](coupons/hole-size.scad) — grootste vrij passende pen per richting.

- [Penspel](coupons/peg-clearance.scad) — passing per speling per kant.

- [Wanddikte](coupons/wall-thickness.scad) — dikte en manier van bezwijken.

- [Overhang](coupons/overhang.scad) — hoek ten opzichte van verticaal en beoordeling.

- [Schroefdraad](coupons/threads.scad) — passing of resultaat van de inzetbus.

- [Klikverbinding](coupons/snap-fit.scad) — cycli en breukwijze.

## Zelf meten

Houd `lib.scad` bij de modellen. Open een bestand in OpenSCAD 2021.01 of nieuwer, render met F6, exporteer STL en controleer de lagen. De draadplaat kost veel tijd en geheugen. Begin met de gatenmaat.

Volg het [meetprotocol](method.md) en [meetblad](forms/measurement-record.md). Houd het profiel constant. Kopieer de [CSV-kop](data/measurements-template.csv) per printer, profiel en partij. Gebruik decimale punten, markeer echte gegevens met `synthetic=no` en noteer uitsluitingen.

`node analyze.mjs data/measurements.csv --lang en --publish` maakt lokaal Markdown en weigert synthetische of ongemarkeerde regels. De analyse kan metingen niet verifiëren en groepeert per kenmerk en materiaal. Meng geen printers. De passing geldt alleen voor de geteste opstelling.

## Lokaal testen

Voer na de installatie deze opdrachten uit in de hoofdmap van het project.

```sh
node --test
```

## Herkomst en documentatie

Ontwikkeld door [OmniTechs](https://omnitechs.nl/) in Nederland. [Lees de handleiding](https://omnitechs.nl/kennisbank/toleranties-bij-3d-printen)

[Versies](https://github.com/omnitechs/fdm-fit-lab/releases) · [Bijdragen](CONTRIBUTING.md) · [Citeren](CITATION.cff) · [MIT-licentie](LICENSE)
