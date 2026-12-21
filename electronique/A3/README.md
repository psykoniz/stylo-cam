# Stylo Cam A3+ v3.2.2 — vias mixtes

Variante de la v3.2.1 avec 46 vias agrandis à 0,30 mm de perçage / 0,50 mm de cuivre. Les 125 autres restent à 0,20 / 0,40 mm, dont les neuf vias du pad thermique de U4. Les positions des composants sont conservées.

## Fabrication JLCPCB

Charger ensemble les trois fichiers de fabrication

- [Gerbers et perçages](fabrication/stylo-cam-a3-gerbers-4L.zip)
- [BOM](fabrication/BOM-JLCPCB-a3.csv)
- [CPL](fabrication/CPL-JLCPCB-a3.csv)

Demander quatre couches, 1,0 mm, assemblage Standard Top Side, deux cartes. Le perçage minimal reste 0,20 mm. Demander un remplissage métallisé adapté aux neuf vias sous U4 et confirmer le procédé avec JLCPCB. Confirmer le placement et le fichier de production. Le traitement peut entraîner des frais.

**Économie de 34,34 $ non confirmée.** Les petits vias restants peuvent maintenir le supplément. Comparer les devis complets à options identiques avant paiement.

## Vérifications

Le DRC avec remplissage des zones et parité schéma donne zéro erreur, zéro connexion ouverte et zéro divergence. Cinq avertissements de bibliothèque restent présents. L’ERC donne zéro erreur et zéro avertissement. Le ZIP contient 14 fichiers et les perçages 0,20 et 0,30 mm. La BOM et le CPL conservent 66 composants montés.

U9 utilise désormais 74LVC1G17W5-7 de Diodes Incorporated, C151394, conformément à la BOM. Vérifier son orientation sur le placement JLCPCB. La compatibilité électrique et les impédances doivent être validées sur prototype.

[Projet KiCad](stylo-cam-a3.kicad_pro) · [Rapport DRC](verification-pcb-a3.json) · [Rapport ERC](verification-schema-a3.json) · [Repères de montage](reperes-assemblage-a3.svg)

## Historique de la v3.2.1

# Stylo Cam A3+ v3.2.1

Révision de routage et de fabrication issue de `fb23b26`. Le contour, les points de fixation des connecteurs, la nomenclature montée et les connexions électriques sont conservés. Les contrôles portent sur les fichiers de conception. Les essais électriques et le contrôle de production JLCPCB restent à faire.

## Les trois fichiers à charger ensemble

1. [Gerbers et perçages 4 couches](fabrication/stylo-cam-a3-gerbers-4L.zip)
2. [BOM JLCPCB](fabrication/BOM-JLCPCB-a3.csv) — 30 références, 66 composants par carte
3. [CPL JLCPCB](fabrication/CPL-JLCPCB-a3.csv) — 66 positions, face supérieure

**Remplacer le CPL de la v3.2.** C9, C18, C24, R12 et R16 changent de position. U9 passe de −90° à +90°. C21 est déplacé mais reste non monté. Le contenu de la BOM régénérée est identique à celui de la v3.2. J2 et J5 sont des pastilles de câblage. Les points de test et les composants non montés U8, C19, R23, R24, C21 et C22 sont exclus du placement.

## Réglages pour le devis

| Champ | Choix à contrôler |
|---|---|
| PCB | FR-4, quatre couches, 1,0 mm, 93,2 × 9,0 mm avec élargissement à 10,5 mm |
| Empilage | Demander JLC04101H-7628 et confirmer les impédances avant fabrication |
| Perçage et diamètre des vias | 0,20 / 0,40 mm, 171 vias traversants |
| Via Covering | **Epoxy Filled & Capped (POFV)** à chiffrer. Exiger une surface plane sur le pad 57 de U4 |
| PCBA | Standard, Top Side, deux cartes assemblées |
| Contrôle | Activer Confirm Production File et Confirm Parts Placement |
| Rails | Prévoir la séparation avant livraison et vérifier le contour final |

Le ZIP seul ne garantit pas le traitement des vias. Voir les [finitions JLCPCB](https://jlcpcb.com/help/article/pcb-via-covering) et les [règles de fabrication](https://jlcpcb.com/capabilities/pcb-capabilities).

![Repères des composants et pochoir](reperes-assemblage-a3.svg)

Contrôler le repère physique de la broche 1 dans le [placement de production](https://jlcpcb.com/help/article/how-to-check-and-confirm-parts-placement-before-assembly). USB à gauche, U9 a sa broche 1 en bas à gauche et sa sortie 4 en haut à droite vers R16. U4 a sa broche 1 en bas à droite, près de R8. J4 a ses broches 1 et 24 respectivement à gauche et à droite. Vérifier la face de contact de la nappe et la variante AF avant alimentation.

## Contrôles effectués avec KiCad 10.0.8

| Contrôle | Résultat |
|---|---|
| [ERC](verification-schema-a3.json) | 0 erreur, 0 avertissement |
| [DRC](verification-pcb-a3.json) après remplissage, toutes erreurs de pistes, parité avec le schéma | 0 erreur, 0 connexion ouverte, 0 divergence |
| Contrôle complémentaire sur copie avec les seuils de l’audit v3.2 | 97 paires initialement signalées, 0 restante |
| Perçage vers piste et vers pastille d’un autre réseau | Seuil de 0,20 mm. Minima mesurés après arrondi Excellon de 0,2015 mm dans les deux cas sur les géométries standard |
| Pastille vers piste d’un autre réseau | Seuil de 0,10 mm. Minimum mesuré de 0,1019 mm sur les géométries standard |
| ZIP | 14 fichiers conformes à un second export, hors horodatages. 171 positions de via vérifiées dans le fichier de perçage |
| U4 | 9 vias de masse sur le pad de 4 × 4 mm. 16 ouvertures de pâte couvrant 56,6 % de sa surface sans recouvrement nominal des trous |
| Couche In1.Cu | Plan GND d’un seul tenant, aucune piste de signal |
| BOM et CPL | Concordance avec les valeurs, références LCSC, positions et rotations KiCad |

Les cinq avertissements `lib_footprint_mismatch` concernent Q3, U2, U6, U9 et ANT1. La comparaison avec les bibliothèques installées a confirmé la géométrie des pastilles. Le contrôle complémentaire de distance par géométrie standard exclut les deux pattes mécaniques de forme personnalisée de J4, qui restent contrôlées par le DRC KiCad. Le fichier [de règles](stylo-cam-a3.kicad_dru) doit rester avec le projet.

## Découplage et horloges

Les distances de découplage sont mesurées entre centres de pastilles. Les longueurs de pistes ne comprennent ni les traversées verticales ni la nappe.

| Mesure | v3.2 | v3.2.1 |
|---|---:|---:|
| U4.3 vers C9.1 | 7,92 mm | 1,11 mm |
| U9.5 vers C24.1 | 5,04 mm | 1,66 mm |
| U9.4 vers R16.1 | 11,53 mm et 2 vias | 1,81 mm et 0 via |
| PCLK sur B.Cu | 43,15 mm | 14,34 mm |
| XCLK avant U9 sur B.Cu | 23,74 mm | 3,19 mm |

Le reste du routage des horloges passe sur les faces externes. Le signal XCLK après R16 conserve 13,86 mm sur B.Cu. In2.Cu reste fragmenté. Les références de retour des portions sur B.Cu, les impédances USB et RF, l’accord d’antenne et les marges temporelles DVP restent à valider. Sur les prototypes, contrôler les alimentations sous charge, le démarrage caméra, les fronts XCLK et PCLK, les images reçues, l’USB dans les deux sens et la portée BLE en boîtier.

[Projet KiCad](stylo-cam-a3.kicad_pro) · [Schéma](stylo-cam-a3.kicad_sch) · [PCB](stylo-cam-a3.kicad_pcb) · [Implantation](implantation-a3.svg) · [Spécifications](../../SPECS.md)
