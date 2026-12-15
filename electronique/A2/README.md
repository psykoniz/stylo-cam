# Stylo caméra A2

**Révision de travail. Fabrication en attente de validation.**

[Projet KiCad](stylo-cam-a2.kicad_pro) · [Schéma](stylo-cam-a2.kicad_sch) · [PCB](stylo-cam-a2.kicad_pcb) · [Rapport DRC](verification-pcb-a2.json) · [Rapport ERC](verification-schema-a2.json)

## État du routage

KiCad compte **19 connexions ouvertes**, contre **195** à l’ouverture de l’A2. Les contrôles relèvent **zéro violation géométrique**, **zéro différence entre PCB et schéma** et **zéro violation ERC**. Le rapport DRC liste les deux éléments de chaque connexion ouverte. Les principales liaisons restantes se trouvent autour de l’ESP32, du bus caméra, de l’horloge et des données SD, du chargeur et de la sortie RF.

La première couche interne est réservée à un plan de masse d’un seul tenant. Le condensateur C12 a été rapproché de l’ESP32 et C10 de la NAND. Les connexions 3,3 V de l’ESP32 sont fermées. Seize vias ont été déplacés hors des plages de soudure lors de la reprise du routage. Des perçages tombent encore dans des plages de soudure ou au bord de celles-ci. La reprise du routage ou un procédé de remplissage et de planarisation chiffré par l’assembleur reste nécessaire avant série, notamment sur U1, U2, U4 et U5.

## USB-C J1

Les quatre contacts de masse A1, B12, B1 et A12 ont été raccourcis de 0,10 mm côté pions de centrage. Le dégagement mesuré par KiCad passe de **0,1944 à 0,2919 mm** sur ces quatre contacts. Les contacts d’alimentation adjacents gardent **0,2586 mm**. La règle du projet exige **0,2500 mm**. Les deux trous non métallisés de 0,65 mm, les pattes de blindage et les autres contacts suivent le dessin d’origine. L’adaptation des quatre plages de soudure est à inclure dans la revue d’assemblage. [Plan GCT USB4105](https://gct.co/files/drawings/usb4105.pdf) · [Capacités JLCPCB](https://jlcpcb.com/capabilities/pcb-capabilities)

## Sens de la mémoire U5

La référence **ZDSD32GLQEAG** désigne bien la version **32 Gbit, soit 4 Go**, en LGA16 de 10 × 9 mm. Son empreinte KiCad reprend la vue électrique de la page 4. Dans cette vue, le triangle est en haut à gauche, avec D2, D3, CLK, GND à gauche et VDD, D1, D0, CMD à droite, du haut vers le bas. Chaque fonction occupe deux contacts. [Fiche Zetta, p. 3–4](https://atta.szlcsc.com/upload/public/pdf/source/20260731/15DF4A28EFD8E18EB38928D70EC8B17F.pdf#page=4)

La page 15 montre le point laser en haut à droite sur la face du dessus. En retournant sa vue de dessous pour regarder le PCB par le dessus, le triangle physique se retrouve lui aussi en haut à droite. Les photos de la référence montrent les deux repères physiques. L’empreinte reste marquée **A_REVOIR** car l’emplacement de VDD et GND par rapport au point laser doit être confirmé. La demande précise à adresser au fournisseur est *“For ZDSD32GLQEAG, could you confirm which two land pairs are VDD and GND in the top-through-package view when the laser dot is at the upper right? Please provide a marked top-view land pattern.”* [Fiche Zetta, p. 15](https://atta.szlcsc.com/upload/public/pdf/source/20260731/15DF4A28EFD8E18EB38928D70EC8B17F.pdf#page=15) · [Face supérieure](https://assets.lcsc.com/images/lcsc/900x900/20260824_Zetta-ZDSD32GLQEAG_C55469760_front.jpg) · [Face inférieure](https://assets.lcsc.com/images/lcsc/900x900/20260824_Zetta-ZDSD32GLQEAG_C55469760_back.jpg)

## Contrôles de fabrication à fermer

1. Confirmer le repère et les paires VDD/GND de la Zetta, puis aligner le repère d’assemblage et le fichier de placement sur la réponse.
2. Terminer le routage et vérifier les connexions restantes, le découplage local, les retours du convertisseur et le cuivre de masse autour de l’ESP32. Régler la géométrie de l’USB à 90 Ω différentiels et celle de la RF à 50 Ω sur l’empilement choisi avec le fabricant. [Empilements JLCPCB](https://jlcpcb.com/impedance) · [Guide matériel Espressif](https://documentation.espressif.com/projects/esp-hardware-design-guidelines/en/latest/esp32s3/schematic-checklist.html)
3. Vérifier le sens des contacts de la nappe caméra, le montage dans le boîtier et l’interface avec le socle. R6 et R35 restent volontairement non montées. Relier la commande de charge au circuit qui la maintient désactivée sur ce prototype. La fenêtre thermique et les paramètres de charge restent à valider avant toute activation.
