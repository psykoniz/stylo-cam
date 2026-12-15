# Stylo caméra — révision A3+ Option C (`08570` 330 mAh · OV5640 5 MP AF · PCM · IMU · LED visée)

**Révision de préimplantation validée (ERC = 0, DRC géométrique = 0, parité schéma/PCB = 0). Routage cuivre à terminer.**

- [Projet KiCad](stylo-cam-a3.kicad_pro) · [Schéma](stylo-cam-a3.kicad_sch) · [PCB](stylo-cam-a3.kicad_pcb)
- [Vue d'implantation](implantation-a3.svg) · [Nomenclature chiffrée](nomenclature-a3.csv) · [Architecture & limites](architecture-et-limites.md)
- [Rapport DRC](verification-pcb-a3.json) · [Rapport ERC](verification-schema-a3.json)

## Configuration figée — Option C (`08570`, Ø 12,5 mm)

| Bloc | Choix A3+ Option C | Détail clé |
|---|---|---|
| **PCB** | **92,5 × 9,0 mm** (élargissement local **10,5 mm** sur 7,8 mm pour l'USB-C) | **100 % CMS simple face (Top)** — `SW1` centré `Y = 0`, `SW2` RESET derrière l'USB-C, canal `+Y` dégagé devant `J4` pour le pli origami 45° FPC. |
| **Batterie** | **Cylindrique `08570`** (`Ø 8 × 57 mm`, **280–350 mAh** high-drain 5C) | **~2 000 à 2 500 scans BLE** / charge (~1–2 semaines d'usage), faible ESR anti-*brownout*. |
| **Protection PCM** | **`DW01A` (`U7`, Basic) + `FS8205A` (`Q2`, Basic)** sur le PCB | Protection sur-charge (>4,3 V), sur-décharge (<2,4 V) et court-circuit intégrée au PCB pour sécuriser toute cellule `08570` nue. |
| **Charge & Power-Path** | **`TP4054` (`U2`) à 196 mA** (`R3 = 5,1 kΩ`, ~0,6C → ~2 h) + **`AO3401A` (`Q1`) + `1N5819WS` (`D2`)** | USB-C interne caché au raccord du corps ; alimentation USB sans réalimenter la batterie. |
| **Rail 3,3 V & Jauge** | **`TLV75533` (`U3`, dropout ~100 mV)** + **`3× 22 µF`** (`C3, C4, C6`) + **pont `2× 100 kΩ` ADC (`GPIO3`)** | Résiste aux pics radio/AF et remonte le % batterie exact au Radxa. |
| **MCU & Radio** | **`ESP32-S3-PICO-1-N8R8` (`U4`)** + coax **`U.FL` (`J3`)** | Liaison **BLE 5.0 (2M PHY)** ou **ESP-NOW** vers le **Radxa** (relais **Tailscale** vers PC/IA). |
| **IMU 6 axes** | **`LSM6DS3TR-C` (`U8`, LGA-14 `3 × 2,5 mm`)** sur I²C `+3V3` dédié (`GPIO40/41`) + **`INT1` sur `GPIO2` (RTC)** | Réveil silencieux dès la prise en main, déclenchement anti-flou à main immobile, auto-rotation vers le Radxa. |
| **Bouton & Visée** | **`SW1` (`B3U-1000P`) centré sur `Y = 0`** (`GPIO1` RTC + `R25 = 1 kΩ` protection ESD) + **`SW2` RESET** derrière l'USB-C + **`Q3` (`AO3400A`) + `J5`** (LED blanche déportée) | Clic centré anti-basculement, redémarrage physique accessible à l'avant, halo de visée + AF. |
| **Caméra arrière** | **`OV5640 5 MP Autofocus`** (`8,5 × 8,5 mm`, nappe 40–50 mm sur `J4` `F32R-1A7H1-11024`) | `U5` (`AP2112K-2.8`, 600 mA sur `VSYS`, `GPIO17`) pour `AVDD/DOVDD/AF_VDD` (`R15 = 0 Ω`), puis `U6` (`RT9013-15GB`, **1,50 V**) séquencé par RC 1 ms (`R12/C18`) — **0 µA en veille**. |

## Vérifications KiCad 10

- **ERC schéma** : **0 erreur, 0 avertissement** ([verification-schema-a3.json](verification-schema-a3.json)).
- **Parité schéma ↔ PCB** : **0 écart** (**71 empreintes**, **90 réseaux**).
- **DRC géométrique** : **0 court-circuit, 0 chevauchement de courtyards, 0 erreur d'isolation/bord** ([verification-pcb-a3.json](verification-pcb-a3.json)).
- **Reste à faire** : passer le PCB en 4 couches (1,0–1,2 mm standard), router les **179 connexions** (sans *via-in-pad*), nettoyer la sérigraphie et exporter le pack usine (Gerber + perçages + BOM + CPL) pour comparer **NextPCB**, **JLCPCB** et **PCBWay** avec coupons.

## Coût estimé (2 prototypes complets livrés en France, avec promos/coupons)

- **Via JLCPCB Economic PCBA** (si MCU éligible Economic + coupon SMT `-10 $`) : **~50–70 € TTC** PCBA → **~85–115 € TTC total** (+ 2× OV5640 AF, 2× `08570`, 2× antennes, 2× D1).
- **Via NextPCB Standard PCBA** (remise auto jusqu'à `200 $` SMT, garde `ESP32-S3-PICO-1`) : **~60–90 € TTC** PCBA → **~95–130 € TTC total**.
