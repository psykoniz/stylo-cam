# A3 Slim — Architecture système, limites batterie & améliorations A3+

Ce document synthétise la revue critique du projet **Stylo-Cam A3 Slim** (conception, limites physiques/batterie, liaison **Radxa + Tailscale** et améliorations matérielles recommandées avant fabrication).

## 1. Chaîne système retenue : `Stylo A3 → Radxa → Tailscale → PC / IA`

- **Stylo A3 Slim** : capture photo à la demande (caméra arrière **OV5640 5 MP AF**, `8,5 × 8,5 mm`) + envoi local point-à-point vers le Radxa.
- **Radxa** : reçoit l'image en local, la met en file d'attente si le réseau coupe (supprime tout besoin de mémoire 4 Go embarquée sur le stylo), puis la transfère de façon sécurisée via **Tailscale** vers le PC.
- **PC / IA** : reçoit la photo, redresse/analyse l'écriture manuscrite et saisit le texte sur l'ordinateur.

### Choix radio Stylo ↔ Radxa
Si le Radxa utilise son Wi-Fi pour accéder à Internet + Tailscale (partage 4G / Wi-Fi public), éviter d'ouvrir un point d'accès Wi-Fi simultané sur la même puce radio :
1. **BLE 5.0 (2M PHY)** *(recommandé, 0 € matériel)* : laisse le Wi-Fi du Radxa 100 % libre, divise par ~3 les pics de courant batterie (~100 mA au lieu de ~380 mA) et transfère un JPEG texte de 80–120 Ko en **< 1 seconde**.
2. **Alternative ESP-NOW (~3 €)** : mini dongle ESP32-C3 USB branché sur le Radxa → transfert en **< 150 ms**, sans appairage Wi-Fi/BLE et sans interférer avec le Wi-Fi du Radxa.

## 2. Limites batterie chiffrées (corps Ø 12–12,5 mm)

| Paramètre | Valeur réaliste dans un stylo Ø 12–12,5 mm | Impact pratique |
|---|---|---|
| **Capacité logeable** | **100–150 mAh** (LiPo plate `4×9×40 mm` sous PCB) ou **200–300 mAh** (cylindrique `Ø 8 mm`, corps ~155 mm) | Très bon en mode photo ; **20–35 min max** en streaming vidéo continu. |
| **Résistance interne (ESR)** | **450–750 mΩ** (cellule < 200 mAh + PCM) | En pic Wi-Fi TX (380 mA), chute de tension de **0,25–0,35 V** → risque de *brownout reset* dès 35–40 % restants sur LDO 3,3 V. En **BLE (~100 mA)**, chute limitée à ~0,07 V. |
| **Veille** | Wi-Fi actif : 15–25 mA (**6–10 h**) · **BLE connecté** : 0,5–1,5 mA (**4–10 jours**) · *Deep sleep* + IMU : ~80 µA (**> 2 mois**) | Ne pas laisser le Wi-Fi actif en veille ; privilégier BLE ou *deep sleep* réveillé par mouvement/bouton. |
| **Énergie par capture** | ~0,11 mAh / photo (AF + LED + envoi BLE) | **~700 à 900 photos** par charge sur 150 mAh utiles. |
| **Courant de charge (`TP4054`)** | `R3 = 10 kΩ` → 100 mA (0,4C sur 250 mAh) | Si cellule 120–150 mAh retenue, passer `R3` à **15 kΩ (~65 mA, 0,5C)**. |
| **Sécurité** | Pas de sonde NTC sur `TP4054` | Charger entre 5 °C et 45 °C uniquement ; **circuit PCM obligatoire** (intégré à la cellule ou `DW01A + FS8205A` sur le PCB). |

## 3. Autres limites techniques & mécaniques à maîtriser

1. **Cadrage à l'aveugle & temps d'autofocus** : pas d'écran sur le stylo, et l'AF OV5640 prend 0,5–1,2 s → risque de flou de bougé ou texte coupé.
2. **Thermique en tube résine fermé** : aucun souci en photo ponctuelle, mais > 45–55 °C si vidéo continue (> 1 W confiné).
3. **Antenne Wi-Fi/BLE 2,4 GHz** : coque **plastique/résine obligatoire** (jamais de tube métallique autour de l'antenne) ; placer l'antenne U.FL tout en haut sous le clip, hors zone couverte par la main.
4. **Fermeture du corps dévissable** : éviter un filetage fin imprimé en FDM ; privilégier **résine SLA** + **emboîtement baïonnette / aimants néodyme Ø 2×2 mm** avec un léger **méplat** sur le corps pour tenir le stylo toujours droit.
5. **Variabilité des modules OV5640 24p** : commander les 2 caméras **avant** fabrication du PCB pour vérifier longueur de nappe (**40–50 mm**, pas 20 mm), face des contacts (dessus/dessous après pli 90°) et broche 1 (`AF_VDD` vs `STROBE`).

## 4. Améliorations matérielles recommandées pour A3+ (~+0,85 € / carte, 0 mm de largeur en plus)

1. **Micro-LED blanche « spot de visée + flash »** (MOSFET `AO3400A` + LED blanche logée dans un puits collimaté près de l'objectif) : appui maintenu = halo de visée sur la feuille + mise au point AF ; relâchement = photo éclairée et confirmation visuelle instantanée.
2. **IMU 6 axes (`QMI8658C` ou `LSM6DS3TR-C`, `2,5 × 3,0 mm`)** : réveil silencieux dès la prise en main (zéro latence radio au clic), déclenchement anti-flou à main immobile, et vecteur gravité transmis au Radxa pour redresser l'image.
3. **Protection batterie `DW01A + FS8205A` + jauge ADC (`2× 100 kΩ`) + condos réserve `2× 22 µF`** : sécurise toute LiPo (même sans PCM interne), élimine les *brownouts* et remonte le % de batterie au Radxa.

## 5. Stratégie coûts & coupons (2 prototypes livrés France)

| Option fabricant | Levier prix / coupon | PCBA livré estimé (2 cartes) | Total 2 protos complets |
|---|---|---:|---:|
| **JLCPCB Economic PCBA** | Coupon SMT `-10 $` + 4 couches 1,2/1,6 mm promo + *Basic/Preferred Parts* (`0 $/réf.`) | **~45–65 € TTC** *(si MCU éligible Economic)* | **~75–100 € TTC** |
| **NextPCB Standard PCBA** | Remise auto jusqu'à `200 $` sur le SMT (1–10 PCBA turnkey FR-4, sans contrôle d'impédance payant) | **~55–85 € TTC** *(garde `ESP32-S3-PICO-1`)* | **~85–120 € TTC** |
| **PCBWay** | Pose promo `29 $` + coupon `-10 $` (seuil 12e anniv. / codes créateurs) | **~110–125 € TTC** | **~140–160 € TTC** |
| **Seeed Fusion (sponsoring)** | Campagne open-source 2 PCBA gratuits (dépôt GitHub public) | **0 €** *(sur acceptation)* | **~30–40 € TTC** |

## 6. Améliorations intégrées dans la révision A3+ v3 (actuelle)

1. **Power-Path fiable à chaud** : `R5` abaissée de `100 kΩ` à **`5,1 kΩ`** (`C25905` Basic) avec conservation de la Schottky `1 A` **`1N5819WS`** (`C191023` Basic — préférée à la `BAT54WS` limitée à `200 mA` face aux pics `500–600 mA` sous USB-C) → grille `Q1` verrouillée même à 60 °C.
2. **Caméra OV5640 `3,0 V` + isolation `AVDD`** : `U5` passé à **`RT9013-30GB`** (`3,0 V`, `C3031664`) pour respecter strictement `VIH ≤ DOVDD + 0,3 V` avec l'ESP32-S3 (`3,3 V`), et ajout de la perle ferrite **`FB1`** (`BLM15AG121SN1D`, Basic `C1015`) + **`C20 = 10 µF`** isolant le rail analogique `CAM_AVDD` du bruit numérique et du moteur AF.
3. **Protection batterie 1-puce `XB5352A`** (`C154943`, SOT-23-5) : remplace `DW01A` + `FS8205A` (TSSOP-8 encombrant) + `R18`, avec MOSFETs intégrés (~45 mΩ).
4. **Antenne céramique `Johanson 2450AT18A100`** (`ANT1`, `C127691`) : supprime le connecteur `U.FL` et le câble coaxial fragile dans le tube (~4 € économisés), placée en bordure `+Y` à **`16,6 mm`** de `SW1` (zéro désaccord RF par le pouce).
5. **IMU `QMI8658C`** (`C2842242`, ~0,42 $) : remplace `LSM6DS3TR-C` (~0,95 $), broche 10 `RESV` strictement laissée flottante (`NC`).
6. **USB-C JLCPCB `$0` frais + ADC `470 kΩ`** : embase HRO **`TYPE-C-31-M-12`** (`C165948`, Preferred Extended, jeu NPTH `0,395 mm > 0,25 mm`) et pont batterie **`2× 470 kΩ`** (`C25790` Basic → fuite permanente divisée par 5 à **`4,4 µA`**).
