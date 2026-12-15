# Stylo caméra — révision A3 Slim (OV5640 5 MP AF · Scan arrière)

**Révision de préimplantation validée (ERC = 0, DRC géométrique = 0, parité schéma/PCB = 0). Routage cuivre à terminer.**

- [Projet KiCad](stylo-cam-a3.kicad_pro) · [Schéma](stylo-cam-a3.kicad_sch) · [PCB](stylo-cam-a3.kicad_pcb)
- [Vue d'implantation](implantation-a3.svg) · [Nomenclature chiffrée](nomenclature-a3.csv) · [Rapport DRC](verification-pcb-a3.json) · [Rapport ERC](verification-schema-a3.json)

## Ce qui change par rapport à l'A2

L'A3 Slim est repensée pour l'usage réel (**écrire sur papier puis pointer l'arrière du stylo vers la feuille et cliquer pour envoyer une photo nette en Wi-Fi à une IA sur ordinateur**), afin de tenir dans un **stylo ordinaire (Ø ~12–12,5 mm)** et de diviser le coût par ~2 :

| Critère | A2 (précédent) | A3 Slim (actuel) | Gain |
|---|---|---|---|
| **Enveloppe PCB** | 72,05 × 14,55 mm | **70,0 × 9,0 mm** (10,5 mm local USB-C) | **-4,05 mm de large** (-30 % surface) |
| **Diamètre stylo visé** | Ø 17–18 mm (marqueur) | **Ø 12–12,5 mm** (roller type Pilot G2 / Lamy) | Format stylo ordinaire |
| **Stockage** | NAND Zetta 4 Go (`10 × 9 mm`, ~50 € TTC) | **8 Mo Flash + 8 Mo PSRAM** intégrés ESP32-S3 (envoi Wi-Fi direct) | **-55 à -65 € TTC** + fin du risque pinout Zetta |
| **Caméra** | Arducam M0031 OV2640 (`12,5 mm`) | **OV5640 5 MP Autofocus** (`8,5 × 8,5 mm`) au bout arrière | **-4 mm de large**, 5 MP + autofocus net à 15–25 cm |
| **Alimentation / Charge** | BQ24074 (QFN) + TPS63802 (DFN) + L1 + 3 CI cam | **TP4054** (100 mA) + Power-Path (**AO3401A + 1N5819WS**) + 3 LDO SOT-23-5 | Plus simple, **0 via-in-pad QFN**, quasi 100 % Basic Parts |
| **Composants CMS / Réf.** | 65 composants / ~35 réf. | **45 CMS** (+ 7 pastilles cuivre) / **21 réf.** (12 Basic) | Moins de frais de chargement PCBA |
| **Port USB-C** | En bout apparent | **Caché à l'intérieur** en dévissant le corps en deux | Look 100 % stylo classique |

## Architecture électrique A3 Slim

1. **USB-C interne + ESD (`J1`, `U1`, `R1`, `R2`, `C1`)** : embase `GCT USB4105-GF-A` (empreinte `Pads_GND_Ajustes` avec dégagement 0,29 mm), tirages CC `5,1 kΩ` (Basic), protection `USBLC6-2SC6` (Basic).
2. **Charge LiPo + Power-Path automatique (`U2`, `Q1`, `D2`, `J2`, `R3–R5`, `D3`, `C2–C3`)** : chargeur `TP4054` réglé à **100 mA** (`R3 = 10 kΩ`, idéal 0,4C pour une LiPo cylindrique fine Ø 7,5–8 mm de 200–300 mAh) avec LED de charge `D3`. Le power-path `AO3401A` + `1N5819WS` alimente automatiquement la carte sur USB pendant la charge sans réalimenter la batterie.
3. **Système 3,3 V + MCU Wi-Fi (`U3`, `U4`, `J3`, `SW1`, `D1`, `TP1–TP6`)** : `AP2112K-3.3` (600 mA, Iq 55 µA), `ESP32-S3-PICO-1-N8R8` (USB natif sur GPIO19/20, sortie RF 50 Ω vers `J3` U.FL), **bouton poussoir tactile `SW1` (`B3U-1000P`) sur `GPIO1`** (réveil deep-sleep RTC pour scan en 1 clic), LED d'état `D1` sur `GPIO2`, et 6 pastilles de test au dos (`3V3`, `BOOT`, `RESET`, `TX`, `RX`, `GND`).
4. **Caméra OV5640 5 MP Autofocus (`U5`, `U6`, `J4`, `R11–R16`, `C12–C15`)** :
   - `U5` (`AP2112K-2.8`, 600 mA depuis `VSYS`, commandé par `GPIO17`) fournit `CAM_2V8` à `AVDD` (pin 4), `DOVDD` (pin 11) et **`AF_VDD` (pin 1 via cavalier `R15 = 0 Ω`, démontable si un module utilise pin 1 en STROBE)**. Alimenter la bobine VCM depuis `VSYS` évite toute chute sur le rail `+3V3` de l'ESP32 pendant l'autofocus.
   - `U6` (`RT9013-15GB`, **1,50 V** exacts requis par l'OV5640, alimenté par `CAM_2V8` et commandé par `GPIO18`) fournit `DVDD` (pin 10) avec séquencement matériel garanti et faible dissipation.
   - En veille profonde, `U5` et `U6` sont coupés par `R11/R12` (`100 kΩ` pull-down) : consommation caméra = **0 µA**.

## État des vérifications KiCad 10

- **ERC schéma** : **0 erreur, 0 avertissement** ([verification-schema-a3.json](verification-schema-a3.json)).
- **Parité schéma ↔ PCB** : **0 écart** (52 empreintes, 75 réseaux, 211 plages affectées).
- **DRC géométrique** : **0 court-circuit, 0 chevauchement de courtyards, 0 erreur d'isolation/bord** ([verification-pcb-a3.json](verification-pcb-a3.json)).
- **Reste à faire avant export usine** : router les **132 connexions** (en 4 couches 0,8 mm avec plan GND continu en `In1.Cu` et sans *via-in-pad* sous `U4`), nettoyer la sérigraphie, puis exporter Gerber + perçages + BOM + CPL.

## Estimation budgétaire (2 prototypes complets livrés en France)

Hypothèse : **JLCPCB 4 couches 0,8 mm**, assemblage simple face (2 cartes), **12 Basic Parts** (0 \$ de chargement) + **9 Extended/Standard Parts** (~27 \$ de chargement), sans *via-in-pad* ni test d'impédance payant :

| Poste (pour 2 prototypes) | Estimation HT | Estimation TTC France |
|---|---:|---:|
| PCB 4 couches 0,8 mm (5 cartes / panneau avec rails) | ~25–35 \$ | ~28–39 € |
| Assemblage 2 cartes (setup + pochoir + 9 réf. Extended + 2× X-ray ESP32) | ~40–55 \$ | ~45–61 € |
| Composants PCBA (2× ESP32-S3-PICO ~8 \$ + LDO/USB-C/FPC/U.FL/passifs ~6 \$) | ~14–18 \$ | ~16–20 € |
| Port Chine → France (économie / suivi) | ~12–18 \$ | ~13–20 € |
| **Sous-total PCBA livré (2 cartes)** | **~91–126 \$** | **~102–140 € TTC** |
| 2× modules caméra **OV5640 5 MP AF** (`8,5 × 8,5 mm`, nappe 24p) | ~16–20 € | ~16–20 € |
| 2× accus **LiPo cylindriques protégés Ø 7,5–8 mm** (200–300 mAh) + 2 antennes U.FL + 2 recharges D1 | ~14–20 € | ~14–20 € |
| **Total estimé (2 prototypes complets)** | — | **~132 à 180 € TTC** *(ou ~115–155 € TTC avec OV2640)* |

*(Marge confortable sous les **200 € TTC**, contre ~240–320 € TTC sur l'A2 avec NAND 4 Go.)*
