# Stylo Caméra — Scan manuscrit vers IA (`Stylo A3 → Radxa → Tailscale → PC`)

Conception électronique (KiCad 10) et mécanique d'un **stylo caméra au format stylo ordinaire (Ø ~12–12,5 mm)** permettant d'écrire normalement sur papier puis de pointer l'extrémité arrière vers la feuille et cliquer pour envoyer une photo nette à un relais **Radxa**, qui la transmet via **Tailscale** à un ordinateur pour transcription/frappe par IA.

![Vue éclatée axiale — Stylo Caméra A3 Slim](docs/visuels/a3-vue-eclatee-axiale.jpg)

## Révisions électroniques

| Révision | Format PCB | Architecture | État | Documentation |
|---|---|---|---|---|
| **A0** | Gabarit 65 × 9–11 mm | Schéma initial ESP32-S3 + NAND 4 Go Zetta + OV2640 + BQ24074 | Archive / revue | [electronique/README.md](electronique/README.md) |
| **A1** | 72 × 11–13 mm | Première implantation PCB 4 couches | Archive | [electronique/A1/README.md](electronique/A1/README.md) |
| **A2** | 72,05 × 14,55 mm | USB-C corrigé, 19 connexions restantes (format marqueur Ø 17–18 mm) | Travail A2 | [electronique/A2/README.md](electronique/A2/README.md) |
| **A3+ v3.2** *(prêt usine)* | **93,2 × 9,0 mm** (`10,5 mm` USB-C), **4 couches `1,0 mm` (`JLC04101H-7628`)** | **LiPo `401030` 1S 3,7 V (130 mAh)**, **OV5640 5 MP AF en `2,8 V` (`ME6211C28` + `C23` à `1,57 mm`) + `1,5 V` (`ME6211C15`)**, **buffer `SN74LVC1G17` (`Ioff`) + `R16 = 33 Ω` (`C25105`)**, **`In1.Cu` 100 % GND ininterrompu (`0,0 mm` signal)**, **keepout RF Johanson `6,5 × 6,5 mm`**, **USB `90 Ω` skew `0,50 mm`**, **9 vias thermiques `U4`**, `R17/R21 = 100 Ω`, `C10 = 1 µF`, IMU `U8` DNP | **100 % routé · ERC = 0 · DRC = 0 erreur · 0 piste ouverte · 0 *via-in-pad* · Gerbers/BOM/CPL prêts** | [electronique/A3/README.md](electronique/A3/README.md) |

## Modélisation 3D & vues mécaniques

- **Comparatif échelle des 3 options batterie** : [a3-comparatif-echelle-batteries.jpg](docs/visuels/a3-comparatif-echelle-batteries.jpg) · specs : [SPECS.md](SPECS.md)
- **Rendu studio stylo classique rond (USB-C invisible)** : [a3-stylo-classique-rond.jpg](docs/visuels/a3-stylo-classique-rond.jpg)
- **Assemblage 3D complet & STL imprimables SLA (OpenSCAD + KiCad STEP/GLB)** : [mecanique/A3/README.md](mecanique/A3/README.md) · [stylo-cam-a3.scad](mecanique/A3/stylo-cam-a3.scad) · [pcb-a3.step](mecanique/A3/pcb-a3.step)
- **Coupe longitudinale A3 Slim** : [a3-coupe-longitudinale.jpg](docs/visuels/a3-coupe-longitudinale.jpg)
- **Gros plan électronique A3 Slim** : [a3-electronique-eclatee.jpg](docs/visuels/a3-electronique-eclatee.jpg)
- **Comparatif visuel des 3 pistes** : [Option 1 (Clip ~20 €)](docs/visuels/comparatif-option1-clip.jpg) · [Option 2 (Slim A3)](docs/visuels/comparatif-option2-slim.jpg) · [Option 3 (Marqueur A2)](docs/visuels/comparatif-option3-marqueur.jpg)
- **Analyse critique, limites batterie, liaison Radxa/Tailscale & pistes A3+** : [electronique/A3/architecture-et-limites.md](electronique/A3/architecture-et-limites.md)
- **Comparatif fabricants & coupons** : [electronique/comparatif-fabricants.md](electronique/comparatif-fabricants.md)
