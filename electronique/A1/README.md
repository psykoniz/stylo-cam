# Stylo caméra — implantation A1

L’A1 reprend le circuit du prototype à 4 Go et ajoute l’implantation initiale dans KiCad. La carte mesure **72 mm de long**, avec **13 mm** en tête et **11 mm** au droit de la mémoire. L’épaisseur reste fixée à **0,8 mm**, sur **quatre couches**. Le connecteur FPC est orienté dans la longueur. Les composants à refondre sont sur la face avant. La face arrière reçoit le faisceau batterie et les pastilles de test.

- [Projet KiCad](stylo-cam-a1.kicad_pro), [schéma](stylo-cam-a1.kicad_sch) et [PCB](stylo-cam-a1.kicad_pcb).
- [Vue de l’implantation](implantation-a1.svg), [nomenclature de travail](nomenclature-a1.csv) et [rapport de contrôle PCB](verification-pcb-a1.json).

## État de la carte

- **76 empreintes** et **91 réseaux** importés du schéma. Les premières pistes couvrent les deux connexions entre le convertisseur et son inductance, la commande de l’interrupteur caméra et la LED.
- **ERC à zéro violation**, vérifié avec KiCad. Le DRC de la carte relève **195 connexions à terminer** et **quatre écarts d’isolation autour des trous de centrage USB-C**. L’empreinte GCT donne environ **0,194 mm** entre ces perçages et certaines pastilles de masse. La règle du projet est de **0,25 mm** et JLCPCB publie **0,20 mm** comme minimum pour un trou non métallisé à proximité du cuivre. Revoir ce point d’après le dessin de l’embase et la tolérance de l’assembleur. [GCT](https://gct.co/files/drawings/usb4105.pdf) · [JLCPCB](https://jlcpcb.com/capabilities/Capabilities)
- Le faisceau batterie se soude sur trois pastilles au dos, avec reprise de traction dans le boîtier. La charge reste désactivée sur cette révision. La fenêtre thermique de l’accu et l’autorisation de captation issue du socle restent à valider.

## Avant le routage complet

1. Confirmer l’orientation du boîtier de la NAND **ZDSD32GLQEAG**. La bibliothèque locale reprend les seize contacts et leurs huit fonctions d’après la vue électrique. Le repère triangulaire de cette vue et le repère laser du dessin mécanique doivent être rapprochés sur une pièce ou à partir d’une empreinte fournie par le fabricant. Vérifier également l’accès latéral et le sens des contacts de la nappe M0031 sur une pièce. [Zetta, pages 4 et 15](https://atta.szlcsc.com/upload/public/pdf/source/20260731/15DF4A28EFD8E18EB38928D70EC8B17F.pdf) · [Amphenol F32R](https://www.amphenol-cs.com/product/f32r1a7h111024.html)
2. Replacer les condensateurs de découplage au plus près des broches du SiP et de la NAND. Vérifier les retours de masse du convertisseur et la dissipation du chargeur. L’empreinte Espressif locale suit le dessin LGA56 et utilise une fenêtre de pâte fractionnée sur la plage de masse. La couverture de pâte, les vias thermiques et le montage doivent être revus avec l’assembleur. [Espressif, dessin du boîtier](https://documentation.espressif.com/esp32-s3-pico-1_datasheet_en.pdf#page=30) · [TI, dessin DLA0010A](https://www.ti.com/lit/ds/symlink/tps63802.pdf#page=36)
3. Récupérer l’empilement réel de l’usine, puis dimensionner les pistes USB à **90 Ω différentiels** et la piste RF à **50 Ω**. Terminer l’alimentation et ses plans, l’USB, la RF, le DVP et le SDMMC. Lancer le contrôle final de la carte et la revue mécanique avant les exports de production. [Empilements JLCPCB](https://jlcpcb.com/impedance) · [Guide matériel Espressif](https://documentation.espressif.com/projects/esp-hardware-design-guidelines/en/latest/esp32s3/schematic-checklist.html)

Les prix et les données de fabrication restent à valider pour tenir le budget de **200 € TTC pour deux prototypes**.
