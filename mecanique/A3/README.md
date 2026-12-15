# Modélisation 3D complète — Stylo Caméra A3+ v3 (Option C · `08570`)

Assemblage 3D paramétrique complet du **Stylo-Cam A3+ v3 Option C — Design Stylo Classique Rond** (**`155,5 mm`** de long, section **100 % circulaire** `Ø 16,2 mm` s'affinant doucement vers **`Ø 14,8 mm`** à l'arrière, pointe bille métallique en 2 étages, bagues chromées dissimulant les joints, clip courbe classique, parois **1,05 mm** résine SLA non métallique). Le port USB-C est **100 % invisible stylo fermé** (logé dans la chambre étanche du cône avant derrière la bague chromée) et dégagé de `+2,0 mm` dès qu'on retire le cône avant.

## Fichiers générés

| Fichier | Format | Usage |
|---|---|---|
| [stylo-cam-a3.scad](stylo-cam-a3.scad) | **OpenSCAD** *(source paramétrique)* | Ouvrir directement dans **OpenSCAD** (`MODE = 0` assemblé · `1` coupe · `2` éclaté · `3..6` pièces seules). |
| [pcb-a3.step](pcb-a3.step) / [pcb-a3.glb](pcb-a3.glb) | **STEP / GLB** *(export KiCad 10)* | Modèle 3D exact du PCB A3+ v3 (`92,0 × 9,0 / 10,5 mm`, 71 empreintes) pour Fusion 360 / FreeCAD / SolidWorks. |
| [stylo-cam-a3-assemble.stl](stylo-cam-a3-assemble.stl) | **STL** *(watertight, manifold)* | Assemblage complet fermé (`155,5 × 13,8 × 15,4 mm`). |
| [stylo-cam-a3-coupe.stl](stylo-cam-a3-coupe.stl) | **STL** | Coupe longitudinale montrant l'empilement réel `08570` + rails PCB + antenne céramique `ANT1` + bouton `SW1` centré + OV5640 AF + puits LED de visée. |
| [stylo-cam-a3-eclate.stl](stylo-cam-a3-eclate.stl) | **STL** | Vue éclatée 3D interactive de toutes les pièces (sans câble coaxial U.FL). |
| [boitier-1-cone-avant.stl](boitier-1-cone-avant.stl) | **STL imprimable SLA** | Cône avant + alésage recharge encre D1 (`Ø 2,55 mm`) + manchon rigide `9 mm` + baïonnette + aimants (`2× Ø 2×2 mm`). |
| [boitier-2-corps-principal.stl](boitier-2-corps-principal.stl) | **STL imprimable SLA** | Corps principal rond (résine SLA non métallique), rails PCB (`+Y` interrompu avant `J4`), berceaux `08570`, cheminée `SW1`, encoche pour clip ressort acier amovible, aucun trou `SW2` visible à l'extérieur. |
| [boitier-3-embout-camera.stl](boitier-3-embout-camera.stl) | **STL imprimable SLA** | Embout arrière + logement `OV5640 AF` (`8,75 × 8,75 mm`) + épaulement vitre (`Ø 9,2 mm`) + puits collimaté LED de visée. |
| [boitier-4-bouton.stl](boitier-4-bouton.stl) | **STL imprimable SLA** | Touche bouton poussoir `SW1` centrée et guidée avec collerette anti-éjection interne. |

## Contrôle géométrique vérifié (CAO 3D réelle — A3+ v3)

- **Longueur totale** : **155,5 mm** (10,5 mm plus court qu'un Apple Pencil 166 mm), avec pointe bille coaxiale et recharge D1 mini (`45 mm`).
- **Zéro câble RF interne** : l'antenne céramique `2450AT18A100` (`ANT1`) est soudée sur la bordure `+Y` du PCB à **`16,6 mm`** du bouton `SW1` (aucun désaccord RF par le pouce) et **`8,5 mm`** devant le clip, sous paroi résine SLA libre.
- **Port USB-C dégagé (+2,0 mm)** : l'embase HRO `TYPE-C-31-M-12` dépasse de `2,0 mm` devant le joint du corps principal → accepte n'importe quel câble USB-C une fois ouvert.
- **Joint rigide en écriture** : manchon mâle **9,0 mm** + **verrouillage baïonnette** (2 ergots/rainures) + 2 paires d'aimants néodyme `Ø 2 × 2 mm`.
- **Bouton `SW1` centré (`Y = 0`) & `SW2` RESET caché** : touche centrée discrète guidée par une cheminée interne ; le bouton `SW2` RESET n'a plus aucun trou visible sur l'extérieur (accessible à l'intérieur du raccord dès que le cône avant est ouvert).
- **Clip de poche métal amovible** : au lieu d'un clip résine SLA cassant, une encoche (`3,2 × 1,1 mm`) sous la bague chromée arrière accueille un vrai clip ressort en acier (récupéré sur un stylo à 1 €) verrouillé par l'embout arrière.
- **Canal latéral FPC `+Y`** : rail PCB côté `+Y` interrompu avant `J4` et connecteur décalé vers `-Y` pour laisser un couloir libre au pli origami 45° de la nappe caméra **50–75 mm**.
- **Imprimabilité** : les 4 pièces de boîtier sont orientées à la verticale pour impression **résine SLA** (type JLCPCB Black Resin / Imagine Black, ~5–8 € pièce).
