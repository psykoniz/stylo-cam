# Stylo caméra — révision A3+ v3.2 (4 couches `1,0 mm` `JLC04101H-7628` · OV5640 `2,8 V` + `SN74LVC1G17` · `In1.Cu` 100 % GND · RF Johanson `6,5 × 6,5 mm`)

**Révision A3+ v3.2 100 % routée en 4 couches (ERC = 0 · DRC = 0 erreur · 0 piste ouverte · `In1.Cu` = `0,0 mm` de piste signal · 0 *via-in-pad* hors pad thermique · parité BOM ↔ CPL = 100 %). Tous les points bloquants et orange de l'audit v3.1 sont corrigés.**

- [Projet KiCad](stylo-cam-a3.kicad_pro) · [Schéma](stylo-cam-a3.kicad_sch) · [PCB 4 couches routé](stylo-cam-a3.kicad_pcb)
- **Dossier fabrication usine** : [Gerbers 4L + Perçages ZIP](fabrication/stylo-cam-a3-gerbers-4L.zip) · [BOM JLCPCB](fabrication/BOM-JLCPCB-a3.csv) · [BOM PCBWay](fabrication/BOM-PCBWay-a3.csv) · [CPL JLCPCB](fabrication/CPL-JLCPCB-a3.csv)
- [Vue d'implantation & routage 4L](implantation-a3.svg) · [Nomenclature chiffrée](nomenclature-a3.csv) · [Architecture & limites](architecture-et-limites.md)
- [Rapport DRC](verification-pcb-a3.json) · [Rapport ERC](verification-schema-a3.json)

## Correctifs majeurs intégrés en A3+ v3.2 (vs v3.1)

| Point d'audit v3.1 | Correction vérifiée en A3+ v3.2 |
|---|---|
| `R16` à `330 Ω` (`C25104`) et partagée avec `R21` | **`R16 = 33 Ω` (`C25105`, Basic)** isolée sur `CAM_XCLK` ; **`R21 = 100 Ω` (`C25076`, Basic, `28,9 mW < 62,5 mW`)** dédiée à la LED de visée `J5`. |
| Alimentation caméra `3,0 V ±2 %` à la limite haute + niveaux `3,3 V` | **`U5 = ME6211C28M5G-N` (`2,8 V ±2 %`, `C53099`)** + **`U6 = ME6211C15M5G-N` (`1,5 V`, `C53100`)**. Buffer **`U9 = SN74LVC1G17DBVR` (`C7836`, isolation `Ioff` anti-back-powering)** sur `CAM_XCLK`, ponts diviseurs `1 kΩ / 5,1 kΩ` (`R26–R29`) sur `RESET`/`PWDN`, I²C pull-up `2,8 V`, broches `J4` renommées dans `StyloCam.kicad_sym`. |
| `U5` sans condensateur d'entrée local (`29 mm`) | **`C23 = 1 µF` (`C52923`)** placé à **`1,57 mm`** de `U5/VIN` avec piste `VSYS` directe `0,30 mm`. |
| Plan de masse `In1.Cu` coupé par `PCLK` et signaux | **`In1.Cu` = `0,0 mm` de piste signal** (plan GND 100 % continu). **`XCLK` et `PCLK` 100 % sur couches externes (`F.Cu`/`B.Cu`)**. |
| Zone keepout RF Johanson trop petite (`4,1 × 2,6 mm`) & piste RF sans masse | **Keepout RF complet `6,50 × 6,50 mm` (`X = 150,70..157,20`, `Y = 78,00..84,50`) sur les 4 couches** + barrière de 3 vias GND (`X = 150,25`) + piste microstrip `50 Ω` (`0,34 mm` pour `JLC04101H-7628`) 100 % sur `F.Cu` au-dessus de `In1.Cu` GND jusqu'à la frontière antenne (`6,44 / 7,67 mm` hors zone antenne). |
| Paire USB déséquilibrée (`10,63 mm` d'écart) | Paire différentielle `90 Ω` (`0,18 mm`, couche `B.Cu`) appariée : **`D+ = 40,00 mm`**, **`D- = 40,50 mm`** (**skew = `0,50 mm`**). |
| `ESP32-S3` : 1 seul via de masse | **Grille `3×3` de 9 vias GND (`0,20 / 0,40 mm`)** dans le pad thermique `U4` (Pad 57) + **57/57 pads GND** raccordés directement à `In1.Cu`. |
| `XB5352A` `R17 = 1 kΩ` & `ESP32 EN` `C10 = 100 nF` | **`R17 = 100 Ω` (`C25076`)** conforme datasheet `XB5352A` ; **`C10 = 1 µF` (`C52923`)** conforme guidelines Espressif. |
| `U8` (`QMI8658C`), `J4`, `U3` désynchronisés dans la BOM | `U8/C19/R23/R24` marqués **DNP** (face `B.Cu`, 0 coût), `J4 = C3167938`, `U3 = C404027`, `U4 = C7545129`, `ANT1 = C17430588`, `SW1/SW2 = C231329` tous synchronisés dans le schéma, le PCB et la BOM (`30` lignes / `66` composants Top-side). |
| Vias `0,20 mm` vs commande JLCPCB réglée à `0,30 mm` | Tous les **`173` vias** sont uniformément en **`0,20 mm` perçage / `0,40 mm` pastille** (capacité 4 couches standard JLCPCB `$0`). |

## Paramètres obligatoires à sélectionner lors de la commande JLCPCB

1. **Layers** : `4 Layers` · **PCB Thickness** : `1.0 mm` · **Layer Order / Stackup** : **`JLC04101H-7628`** (impédance microstrip `50 Ω` = `0,34 mm` sur `F.Cu`/`In1.Cu`).
2. **Min Via Hole Size / Diameter** : **`0.2mm / (0.3/0.35/0.4mm)`** (`$0` en 4 couches — indispensable pour correspondre aux `173` vias `0,20 / 0,40 mm`).
3. **PCBA Type** : `Standard` (requis pour `ESP32-S3-PICO-1-N8R8`), **Assembly Side** : **`Top Side`** uniquement (`66` composants CMS), **PCBA Qty** : `2`.
4. **Confirm Parts Placement** : **`Yes`** (obligatoire pour contrôler visuellement l'orientation de `U4`, `J4`, `J1`, `U5`, `U6`, `U9`, `ANT1` avant brasage).
5. **Edge Rails / Tooling Holes** : activer la **découpe des rails avant livraison** (*Remove Breakaway Rails / V-Cut / Routing*) pour recevoir les cartes aux cotes exactes `93,2 × 9,0 / 10,5 mm`.

## Vérifications KiCad 10 (v3.2)

- **ERC schéma** : **0 erreur, 0 avertissement** ([verification-schema-a3.json](verification-schema-a3.json)).
- **DRC PCB 4 couches** : **0 erreur**, **0 connexion non routée**, **0 *via-in-pad* hors pad thermique `U4`**, **0 via flottant**, uniquement 5 avertissements cosmétiques `lib_footprint_mismatch` (sérigraphie bord déplacée sur `F.Fab`) ([verification-pcb-a3.json](verification-pcb-a3.json)).
- **Compatibilité mécanique boîtier 3D** : contour `93,2 × 9,0 / 10,5 mm` et positions de `J1`, `SW2`, `SW1`, `D1`, `U4`, `J4` **strictement inchangées** (0 modification sur `mecanique/A3/stylo-cam-a3.scad`).
