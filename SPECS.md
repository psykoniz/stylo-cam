# Mise à jour A3+ v3.2.2

La variante de fabrication comporte 125 vias de 0,20 / 0,40 mm et 46 vias de 0,30 / 0,50 mm. Les neuf vias thermiques de U4 restent à 0,20 / 0,40 mm. U9 est le 74LVC1G17W5-7 (C151394). Le devis doit être recalculé avec un perçage minimal de 0,20 mm. Le gain de 34,34 $ reste à confirmer.

[Fabrication et vérifications](electronique/A3/README.md)

## Historique de la v3.2.1

# Stylo Cam A3+ v3.2.1

| Élément | Définition du prototype |
|---|---|
| Boîtier | Stylo rond, Ø 16,2 → 14,8 mm, longueur 155,5 mm. Contour PCB, positions USB, boutons et J4 inchangés par rapport à `fb23b26` |
| PCB | FR-4, quatre couches, 1,00 mm, 93,2 × 9,0/10,5 mm. Empilage demandé JLC04101H-7628. In1.Cu réservé à GND, In2.Cu mixte. 171 vias de 0,20 / 0,40 mm |
| MCU | ESP32-S3-PICO-1-N8R8 (C7545129). C10 = 1 µF sur EN. C9 à 1,11 mm de U4.3. Pad thermique 57 avec neuf vias GND remplis et métallisés à demander, seize ouvertures de pochoir |
| RF | Johanson 2450AT18A0100001E (C17430588), réserve de 6,5 × 6,5 mm avec entrée de ligne sur la face supérieure, trois vias GND en bordure, piste principale de 0,34 mm. Objectif de 50 Ω à confirmer sur l’empilage réel |
| Caméra | OV5640 AF 5 MP DVP 24 broches, nappe 78 mm, J4 F32R-1A7H1-11024 (C3167938) à contacts inférieurs. Broche 23 à la masse, broche 24 à 2,8 V par R15. Confirmer le brochage et les tensions du module livré |
| Alimentation caméra | U5 ME6211C28M5G-N (C53099) à 2,8 V, C23 = 1 µF à 1,57 mm de VIN, FB1 et 10 µF sur AVDD. U6 ME6211C15M5G-N (C53100) à 1,5 V avec R12/C18. Mesurer la séquence réelle DOVDD, AVDD, DVDD au démarrage |
| Interface | U9 SN74LVC1G17DBVR (C7836) à +90°, C24 à 1,66 mm de VCC. R16 = 33 Ω (C25105) à 1,81 mm de piste de la sortie du buffer. I²C tiré à 2,8 V. Diviseurs 1 kΩ / 5,1 kΩ sur RESET et PWDN. Ne pas piloter ces entrées au niveau haut lorsque la caméra est hors tension |
| USB-C | HRO TYPE-C-31-M-12 (C165948), USBLC6-2SC6 (C7519). D+ 40,00 mm et D− 40,50 mm entre U1 et U4 uniquement. Impédance différentielle cible 90 Ω à vérifier |
| Batterie | LiPo 401030, 4 × 10 × 32 mm, 130 mAh avec PCM, référence envisagée B0CLR34DFG. Alimentation électrique **1S uniquement**. Ne jamais connecter un pack 2S. XB5352A et R17 = 100 Ω (C25076) |
| Charge et éclairage | TP4054, R3 = 10 kΩ, courant nominal de 100 mA. Vérifier la limite de la cellule avant charge. Q3 et R21 = 100 Ω (C25076) pour la LED de visée externe |
| Non montés | U8 QMI8658C, C19, R23 et R24 au dos. C21 et C22 réservés à l’accord d’antenne |
| Fabrication | 30 références, 66 composants par carte, Top Side, 2 PCBA. Activer Epoxy Filled & Capped, Confirm Production File et Confirm Parts Placement. Faire retirer les rails avant livraison |

[Accéder aux exports, aux repères et aux contrôles de la v3.2.1](electronique/A3/README.md)
