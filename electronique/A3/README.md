# Stylo caméra — révision A3+ v3 Option C (`08570` 330 mAh · OV5640 5 MP AF · XB5352A · QMI8658C · Antenne céramique)

**Révision A3+ v3 validée (ERC = 0, DRC géométrique = 0, parité schéma/PCB = 0). Routage cuivre à terminer.**

- [Projet KiCad](stylo-cam-a3.kicad_pro) · [Schéma](stylo-cam-a3.kicad_sch) · [PCB](stylo-cam-a3.kicad_pcb)
- [Vue d'implantation](implantation-a3.svg) · [Nomenclature chiffrée](nomenclature-a3.csv) · [Architecture & limites](architecture-et-limites.md)
- [Rapport DRC](verification-pcb-a3.json) · [Rapport ERC](verification-schema-a3.json)

## Configuration figée — A3+ v3 Option C (`08570`, 92,0 × 9,0 / 10,5 mm)

| Bloc | Choix A3+ v3 Option C | Détail clé |
|---|---|---|
| **PCB** | **92,0 × 9,0 mm** (élargissement local **10,5 mm** sur 8,5 mm pour l'USB-C) | **100 % CMS simple face (Top)** — `SW1` centré `Y = 0` à **16,6 mm** de l'antenne RF, `SW2` RESET derrière l'USB-C, canal `+Y` dégagé devant `J4` pour le pli origami 45° FPC. |
| **USB-C & ESD** | **HRO `TYPE-C-31-M-12` (`J1`, `C165948` Preferred Extended = 0 $ frais)** + `USBLC6-2SC6` (`U1`) | Empreinte native KiCad 10 (jeu perçage `0,395 mm > 0,25 mm`), 0 erreur DRC, dépasse de `+2 mm` au raccord. |
| **Batterie** | **Cylindrique `08570`** (`Ø 8 × 57 mm`, **280–350 mAh** high-drain 5C) | **~2 000 à 2 500 scans BLE** / charge (~1–2 semaines d'usage), faible ESR anti-*brownout*. |
| **Protection PCM 1-puce** | **`XB5352A` (`U7`, `C154943`, SOT-23-5)** + `R17 = 1 kΩ` + `C16 = 100 nF` | Remplace `DW01A` + `FS8205A` (TSSOP-8) + `R18` : MOSFETs intégrés (~45 mΩ), protection sur-charge/sur-décharge/court-circuit/thermique en 1 seule puce SOT-23-5. |
| **Charge & Power-Path** | **`TP4054` (`U2`) à 196 mA** (`R3 = 5,1 kΩ`) + **`AO3401A` (`Q1`) + `1N5819WS` (`D2`, 1 A Basic) + `R5 = 5,1 kΩ`** | `R5` abaissée de `100 kΩ` à **`5,1 kΩ`** (bloque toute dérive de grille par fuite inverse Schottky à chaud jusqu'à 60 °C, tout en gardant une tenue `1 A` sur USB-C). |
| **Rail 3,3 V & Jauge** | **`TLV75533` (`U3`, dropout ~100 mV)** + **`3× 22 µF`** (`C3, C4, C6`) + **pont `2× 470 kΩ` ADC (`GPIO3`)** | Fuite permanente du pont batterie divisée par 5 (**`4,4 µA`** au lieu de `20 µA` → >2 ans en deep-sleep). |
| **MCU & Radio RF** | **`ESP32-S3-PICO-1-N8R8` (`U4`)** + **antenne céramique `Johanson 2450AT18A100` (`ANT1`, `C127691`)** + **réseau Pi RF DNP (`C21`, `C22`)** | **0 connecteur U.FL, 0 câble coax fragile** (~4 € économisés), placée en bordure `+Y` sous résine SLA libre à `16,6 mm` du pouce (`SW1`). 2 empreintes 0402 DNP (0 €) pour accord fin si besoin. Liaison **BLE 5.0 / ESP-NOW → Radxa → Tailscale → PC/IA**. |
| **IMU 6 axes** | **`QMI8658C` (`U8`, `C2842242`, LGA-14 `3 × 2,5 mm`, ~0,42 $)** sur I²C `+3V3` dédié (`GPIO40/41`) + **`INT1` sur `GPIO2` (RTC)** | Divise par 2 le coût IMU (broche 10 `RESV` laissée flottante `NC`). Réveil silencieux, anti-flou, auto-rotation vers le Radxa. |
| **Bouton & Visée** | **`SW1` (`B3U-1000P`) centré sur `Y = 0`** (`GPIO1` RTC + `R25 = 1 kΩ` ESD) + **`SW2` RESET** + **`Q3` (`AO3400A`) + `J5`** (LED blanche déportée) | Clic centré anti-basculement, redémarrage physique accessible à l'avant, halo de visée + AF. |
| **Caméra arrière** | **`OV5640 5 MP Autofocus`** (`8,5 × 8,5 mm`, nappe 50–75 mm sur `J4`) | `U5` **`RT9013-30GB` (`3,0 V`, `C3031664`)** respectant strictement `VIH ≤ DOVDD + 0,3 V` avec l'ESP32-S3 `3,3 V` + **perle ferrite `FB1` (`BLM15AG121SN1D`, Basic `C1015`) + `C20 = 10 µF`** isolant `CAM_AVDD` du bruit numérique/AF + `U6` **`RT9013-15GB` (`1,50 V`)** séquencé par RC 1 ms (`R12/C18`). |

## Vérifications KiCad 10

- **ERC schéma** : **0 erreur, 0 avertissement** ([verification-schema-a3.json](verification-schema-a3.json)).
- **Parité schéma ↔ PCB** : **0 écart** (**73 empreintes** dont 2 DNP RF `C21`/`C22`, **87 réseaux**).
- **DRC géométrique** : **0 court-circuit, 0 chevauchement de courtyards, 0 erreur de perçage/bord** ([verification-pcb-a3.json](verification-pcb-a3.json)).
- **Reste à faire** : passer le PCB en 4 couches (`0,8–1,0 mm`), router les **177 connexions** (avec zone de keep-out cuivre sous/autour de `ANT1` et sans *via-in-pad*), nettoyer la sérigraphie et exporter le pack usine (Gerber + perçages + BOM + CPL) pour comparer **NextPCB**, **JLCPCB** et **Seeed Fusion**.

## Coût estimé détaillé (2 prototypes complets livrés en France, TTC)

- **BOM CMS exacte sur PCB** : **`6,29 $` (~5,80 €) / carte** (`51` Basic Parts, `1` Preferred Extended `TYPE-C-31-M-12`, `9` Extended uniques, `1` `ESP32-S3-PICO-1-N8R8`, `2` DNP RF `0 $`).
- **2× PCBA assemblés (4 couches, simple face, livrés TTC)** : **`~45–65 €`** via NextPCB (promo SMT 1er proto) · **`~78–92 €`** via JLCPCB Standard (`~58–70 €` si Economic + coupon `-10 $`) · **`0–15 €`** via sponsoring open-source Seeed Fusion.
- **Pièces externes pour 2 stylos** : 2× OV5640 AF (`~10–14 €`) + 2× `08570` (`~6–9 €`) + 2× boîtiers résine SLA (`~14–22 €`) + quincaillerie (D1, aimants, LEDs, vitres, clips métal récupérés : `~8 €`) = **`~38–53 € TTC`**.
- **Budget total 2 stylos complets livrés** : **`~90–140 € TTC`** (`~45–70 €` / stylo), ou **`~45–65 € TTC`** avec sponsoring Seeed Fusion (~18–22 €/stylo en petite série de 10).
