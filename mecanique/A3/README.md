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

## Contrôle géométrique vérifié (par la CAO 3D réelle)

- **Longueur totale** : **150,0 mm** (quasi identique au BIC Cristal de 149 mm), avec pointe bille coaxiale et recharge D1 mini (`46 mm`).
- **Empilement vertical `08570` + PCB A3+** : cellule cylindrique `08570` (`Ø 8,0 × 57,0 mm`) calée sous le PCB sur deux berceaux dédiés (`jeu 0,30 mm` sous le PCB), PCB glissé dans deux rails internes, port **USB-C** accessible en retirant le cône avant magnétique (`4× aimants néodyme Ø 2×2 mm`).
- **Imprimabilité** : les 4 pièces de boîtier sont orientées à la verticale pour impression **résine SLA** (type JLCPCB Black Resin / Imagine Black, ~5–8 € pièce).
