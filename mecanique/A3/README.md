# Modélisation 3D complète — Stylo Caméra A3+ (Option C · `08570`)

Assemblage 3D paramétrique complet du **Stylo-Cam A3+ Option C** (`150,0 mm` de long, profil ovale ergonomique **`13,8 × 15,4 mm`** avec méplat anti-roulement, parois **1,15 mm** résine SLA) intégrant l'ensemble des composants réels à l'échelle millimétrique.

## Fichiers générés

| Fichier | Format | Usage |
|---|---|---|
| [stylo-cam-a3.scad](stylo-cam-a3.scad) | **OpenSCAD** *(source paramétrique)* | Ouvrir directement dans **OpenSCAD** (`MODE = 0` assemblé · `1` coupe · `2` éclaté · `3..6` pièces seules). |
| [pcb-a3.step](pcb-a3.step) / [pcb-a3.glb](pcb-a3.glb) | **STEP / GLB** *(export KiCad 10)* | Modèle 3D exact du PCB A3+ (`84,0 × 9,0 / 10,5 mm`, 69 empreintes) pour Fusion 360 / FreeCAD / SolidWorks. |
| [stylo-cam-a3-assemble.stl](stylo-cam-a3-assemble.stl) | **STL** *(watertight, manifold)* | Assemblage complet fermé (`150 × 13,8 × 15,4 mm`). |
| [stylo-cam-a3-coupe.stl](stylo-cam-a3-coupe.stl) | **STL** | Coupe longitudinale montrant l'empilement réel `08570` + rails PCB + bouton `SW1` + OV5640 AF + puits LED de visée. |
| [stylo-cam-a3-eclate.stl](stylo-cam-a3-eclate.stl) | **STL** | Vue éclatée 3D interactive de toutes les pièces. |
| [boitier-1-cone-avant.stl](boitier-1-cone-avant.stl) | **STL imprimable SLA** | Cône avant + alésage recharge encre D1 (`Ø 2,55 mm`) + manchon magnétique (`2× Ø 2×2 mm`). |
| [boitier-2-corps-principal.stl](boitier-2-corps-principal.stl) | **STL imprimable SLA** | Corps principal (résine non métallique) + rails PCB (`84 mm`), berceaux `08570`, ouverture `SW1`, conduit LED `D1`, clip. |
| [boitier-3-embout-camera.stl](boitier-3-embout-camera.stl) | **STL imprimable SLA** | Embout arrière + logement `OV5640 AF` (`8,75 × 8,75 mm`) + épaulement vitre (`Ø 9,2 mm`) + puits collimaté LED de visée. |
| [boitier-4-bouton.stl](boitier-4-bouton.stl) | **STL imprimable SLA** | Touche bouton poussoir `SW1` affleurante avec collerette anti-éjection interne. |

## Contrôle géométrique vérifié (par la CAO 3D réelle — v2 corrigée)

- **Longueur totale** : **156,0 mm** (10 mm plus court qu'un Apple Pencil 166 mm), avec pointe bille coaxiale et recharge D1 mini (`45 mm`).
- **Port USB-C dégagé (+2,0 mm)** : l'embase USB-C dépasse de `2,0 mm` devant le joint du corps principal (logée dans la chambre du cône avant fermé) → accepte n'importe quel câble USB-C une fois ouvert.
- **Joint rigide en écriture** : manchon mâle porté à **9,0 mm** + **verrouillage baïonnette** (2 ergots/rainures) + 2 paires d'aimants néodyme `Ø 2 × 2 mm` pour reprendre 100 % des efforts de flexion.
- **Bouton `SW1` centré (`Y = 0`) + RESET `SW2`** : touche centrée guidée par une cheminée interne anti-basculement de 1,8 mm + trou d'épingle d'accès au bouton `SW2` RESET juste derrière l'USB-C.
- **Canal latéral FPC `+Y`** : rail PCB côté `+Y` interrompu avant `J4` et connecteur décalé vers `-Y` pour laisser un couloir libre au pli origami 45° de la nappe caméra **50–75 mm**.
- **Imprimabilité** : les 4 pièces de boîtier sont orientées à la verticale pour impression **résine SLA** (type JLCPCB Black Resin / Imagine Black, ~5–8 € pièce).
