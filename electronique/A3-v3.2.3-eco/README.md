# Stylo Cam A3+ v3.2.3 éco

**Variante de prototype à soumettre au contrôle de fabrication. Paiement déconseillé avant retour de JLCPCB.** Base du projet [v3.2.1, commit 9e911ab](https://github.com/psykoniz/stylo-cam/tree/9e911ab/electronique/A3). La variante garde U9 Texas Instruments SN74LVC1G17DBVR, C7836. Aucun remplacement n’a été validé.

## Fichiers à utiliser ensemble

- [ZIP Gerbers et perçages](fabrication/StyloCam-A3-v323-eco-4L.zip)
- [BOM JLCPCB, 30 lignes](fabrication/BOM-JLCPCB-a3.csv)
- [CPL JLCPCB, 66 placements côté supérieur](fabrication/CPL-JLCPCB-a3.csv)
- [Empreintes SHA-256 des fichiers](SHA256.txt)

Le CPL change pour C9 (+0,095 mm en X), C10 (−0,070 mm) et R6 (+0,060 mm). Les autres placements montés et les rotations restent identiques. La distance entre les centres de U4.3 et C9.1 passe de 1,11 à 1,20 mm. U8, C19, C21, C22, R23 et R24 restent non montés. Garder les fichiers KiCad et les bibliothèques de ce dossier ensemble.

## Résultats de la vérification

| Vérification | Résultat |
|---|---|
| [DRC KiCad 10.0.8](drc.json) avec remplissage des zones et parité schéma | 0 erreur, 0 connexion ouverte, 0 divergence. Cinq écarts de bibliothèque déjà présents pour Q3, U2, U6, U9 et ANT1 |
| [ERC KiCad](erc.json) | 0 erreur et 0 avertissement |
| Contour | Coordonnées du Gerber Edge.Cuts identiques à la v3.2.1. Longueur 93,2 mm, largeur 9,0 mm et 10,5 mm au niveau USB. Épaisseur 1,0 mm, 4 couches |
| ZIP | 14 fichiers comparés à un deuxième export hors horodatages. 169 vias traversants de 0,30 / 0,50 mm. 4 lumières métallisées et 2 trous non métallisés de J1 |
| Vérification des perçages arrondis au µm | Distance minimale bord du trou de via vers piste d’un autre réseau ≈ 0,2015 mm et vers pastille d’un autre réseau ≈ 0,2020 mm. Très faible marge sur 0,20 mm |
| U4.57 | 4 × 4 mm, 16 ouvertures de pâte inchangées. Aucun perçage dans la pastille. 7 vias GND en périphérie reliés par des pistes de 0,45 mm au pad et au plan In1.Cu d’un seul tenant |
| USB | De U1 à U4 uniquement, D+ 40,263 mm et D− 40,718 mm, écart 0,455 mm. Mesures du cuivre hors traversées verticales |
| Horloges sur B.Cu | PCLK 14,349 mm, XCLK avant U9 3,447 mm, XCLK après R16 13,873 mm |
| RF | Tracé de la ligne d’antenne conservé, zones d’exclusion inchangées. Adaptation à contrôler en boîtier |

![Détail de la pastille centrale avant et après reroutage. Seuls les ponts de cuivre de masse sont représentés parmi les pistes.](U4.svg)

## Devis pour cinq cartes nues

Le [simulateur JLCPCB](https://cart.jlcpcb.com/quote) a reconnu le ZIP en 4 couches, 10,5 × 93,2 mm. Prix affichés pour 5 cartes de 1,0 mm, empilage JLC04101H-7628, sans contrôle d’impédance facturé, cuivre externe 1 oz et interne 0,5 oz. Les prix excluent assemblage, composants, port et taxes éventuelles.

| Matériau | Finition | Vias | Prix du lot |
|---|---|---|---:|
| TG155 | HASL avec plomb | Plugged | 11,53 $ |
| TG135 | HASL avec plomb | Plugged | 8,20 $ |
| TG135 | ENIG | Plugged | 24,90 $ |
| TG135 | HASL avec plomb | Epoxy Filled & Capped | 28,18 $ |
| TG135 | ENIG | Epoxy Filled & Capped | 44,88 $ |

Les 53,25 $ correspondent à l’écart entre l’ancienne simulation à 64,78 $ et les 11,53 $ en TG155. L’écart inclut des changements d’options, notamment le test Kelvin et la métallisation. Le tarif d’assemblage Standard avec rails doit être recalculé séparément.

## Points à confirmer avant paiement

1. **Vernis et soudabilité.** Les Gerbers demandent la couverture des vias sur les deux faces. Le simulateur désactive Tented et le remplace par Plugged. Selon les [règles JLCPCB](https://jlcpcb.com/capabilities/pcb-capabilities) et le [guide des finitions](https://jlcpcb.com/help/article/pcb-via-covering), le bouchage à l’encre n’est pas garanti à moins de 0,35 mm d’une ouverture. Sur le dessin nominal, 118 vias sur 169 ont le bord du trou à moins de 0,35 mm d’une pastille, tous réseaux confondus. Minimum 0,148 mm, et 0,160 mm vis-à-vis de U4.57. Faire contrôler le masque, les risques de migration de soudure et la planéité sous le LGA au pas de 0,40 mm. Un passage à ENIG seul ne garantit pas le bouchage.
2. **Boîtier.** Le [modèle OpenSCAD](../../mecanique/A3/stylo-cam-a3.scad) reprend le même contour. Dans le modèle simplifié, le rayon intérieur est de 7,05 mm et le coin supérieur du connecteur USB atteint environ 7,029 mm de rayon. Le jeu théorique de 0,021 mm laisse très peu de marge. Contrôler le connecteur réel, la soudure, la coque et les résidus de détourage avec un gabarit avant de figer la coque. Demander des cartes séparées des rails.
3. **Vérification électrique et thermique.** La continuité de la masse ne démontre pas l’équivalence thermique avec les neuf vias centraux. Mesurer la température sous charge caméra et radio en boîtier fermé. La couche In2.Cu reste fragmentée sous les pistes de la face arrière. Vérifier les retours de courant, l’USB dans les deux sens, les horloges et les images reçues. Confirmer les objectifs 90 Ω USB et 50 Ω RF sur l’empilage réel.
4. **Assemblage.** Faire confirmer la disponibilité de C7836, les orientations de U4, U9 et J4 et le contact de la nappe avant lancement. Vérifier le fichier de production et le placement de l’usine. Le contrôle porte sur les différences de routage par rapport à la v3.2.1 et ne certifie pas la compatibilité du module caméra acheté.

### Question technique à soumettre à JLCPCB

> Please review the attached 4-layer, 1.0 mm board for Standard top-side assembly. All 169 vias are 0.30 mm drill / 0.50 mm copper diameter. Neither mask layer has via openings. U4 is a 0.40 mm pitch LGA with seven ground vias outside its 4 × 4 mm exposed pad. The minimum nominal drill-edge to pad clearance is 0.148 mm overall and 0.160 mm to the exposed pad. Can the standard Plugged process retain solder mask coverage where ink plugging is not possible, without leaving exposed holes next to the solder lands? Please confirm the finish required for U4, any added cost, and delivery depanelized to the original 93.2 × 9.0/10.5 mm outline. Please report any required changes before production.
