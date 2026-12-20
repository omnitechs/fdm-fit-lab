# Mesurer les ajustements avec FDM Fit Lab

[English](README.md) · [Nederlands](README.nl.md) · [Deutsch](README.de.md) · [Français](README.fr.md)

Mesurez trous, jeux et clips avec six éprouvettes OpenSCAD et une analyse CSV.

![Aperçu · Mesurer les ajustements avec FDM Fit Lab](preview.png)

## Essayer le rapport en 30 secondes

Node.js 24 suffit pour la démo, sans imprimante ni paquet supplémentaire.

```sh
node analyze.mjs data/demo.csv --lang en
```

Pour un trou vertical de 5 mm, les mesures fictives de 4,80 et 4,90 mm donnent 4,85 mm en moyenne, soit 0,15 mm de moins. À 0,20 mm par côté, une pièce coulisse et l’autre nécessite une poussée. Répétez le test. [Rapport exemple](example.md). Utilisez `--lang nl` pour les tableaux en néerlandais.

## Quelle éprouvette choisir ?

- [Trou](coupons/hole-size.scad) — plus grande pige passant librement selon l’orientation.

- [Jeu de la tige](coupons/peg-clearance.scad) — ajustement pour chaque jeu latéral.

- [Paroi](coupons/wall-thickness.scad) — épaisseur et mode de rupture.

- [Surplomb](coupons/overhang.scad) — angle par rapport à la verticale et qualité.

- [Filetage](coupons/threads.scad) — ajustement ou résultat de l’insert.

- [Clip](coupons/snap-fit.scad) — cycles et mode de rupture.

## Faire vos mesures

Gardez `lib.scad` avec les modèles. Ouvrez un fichier dans OpenSCAD 2021.01 ou plus récent, lancez le rendu avec F6, exportez en STL et vérifiez les couches. La plaque de filetages demande beaucoup de temps et de mémoire. Commencez par les trous.

Suivez le [protocole](method.md) et la [fiche](forms/measurement-record.md). Gardez le même profil. Copiez [l’en-tête CSV](data/measurements-template.csv) par imprimante, profil et lot. Utilisez le point décimal, indiquez `synthetic=no` pour les données réelles et notez les exclusions.

`node analyze.mjs data/measurements.csv --lang en --publish` produit du Markdown local et refuse les lignes synthétiques ou non déclarées. L’analyse ne vérifie pas les mesures et regroupe par caractéristique et matière. Séparez les imprimantes. Le jeu vaut uniquement pour la configuration testée.

## Tests en local

Après installation, lancez les tests à la racine du projet.

```sh
node --test
```

## Origine et documentation

Développé par [OmniTechs](https://omnitechs.nl/fr) aux Pays-Bas. [Consulter le guide](https://omnitechs.nl/fr/jeu-impression-3d)

[Versions](https://github.com/omnitechs/fdm-fit-lab/releases) · [Contribuer](CONTRIBUTING.md) · [Citer ce logiciel](CITATION.cff) · [Licence MIT](LICENSE)
