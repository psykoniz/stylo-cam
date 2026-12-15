// ============================================================================
// Stylo Camera A3+ (Option C: 08570 330mAh + OV5640 5MP AF + PCB 84x9-10.5mm)
// Assemblage mecanique parametrique complet - pret pour impression resine SLA
// Unites : millimetres (mm)
// ============================================================================

$fn = 72;

// Mode numerique (pratique en CLI/OpenSCAD) :
// 0 = assemble, 1 = coupe longitudinale, 2 = vue eclatee,
// 3 = cone avant (STL), 4 = corps principal (STL), 5 = embout camera (STL), 6 = bouton (STL)
MODE = 0;

// --- Parametres dimensionnels nommes (mm) ---
WALL          = 1.15;    // Epaisseur paroi resine SLA
CLEARANCE     = 0.20;    // Jeu mecanique SLA
BARREL_W      = 13.80;   // Largeur exterieure (axe Y, profil ovale ergonomique)
BARREL_H      = 15.40;   // Hauteur exterieure (axe Z)
INNER_W       = BARREL_W - 2 * WALL; // 11.50 mm (accepte tab USB-C 10.5 mm + jeu)
INNER_H       = BARREL_H - 2 * WALL; // 13.10 mm (accepte 08570 8.0 mm + PCB + USB-C)

// Repartition axiale (axe X = 0 pointe -> 150 mm vitre arriere)
X_TIP_END     = 18.0;    // Fin du cone metallique/resine avant
X_JOINT       = 49.0;    // Plan de separation magnetique (expose l'USB-C)
X_PCB_START   = 50.0;    // Debut PCB A3+ (bord USB-C)
PCB_LEN       = 84.0;    // Longueur exacte PCB A3+ (stylo-cam-a3.kicad_pcb)
PCB_THK       = 0.80;    // Epaisseur FR-4 4 couches
PCB_W_MAIN    = 9.00;    // Largeur nominale PCB
PCB_W_USB     = 10.50;   // Largeur locale PCB au droit de l'USB-C (0..7.8 mm)
PCB_Z         = 1.95;    // Cote Z face inferieure PCB (jeu 0.30 mm au-dessus de l'accu)

BAT_D         = 8.00;    // Diametre cellule cylindrique 08570
BAT_LEN       = 57.00;   // Longueur cellule 08570 (300-350 mAh)
BAT_X_START   = 59.0;    // Debut accu 08570 (derriere l'USB-C qui fait 8.5 mm)
BAT_Z         = -2.35;   // Centre Z accu -> Z = -6.35 .. +1.65 mm (jeu 0.30 mm sous PCB)

D1_D          = 2.30;    // Diametre recharge encre D1 mini
D1_LEN        = 46.0;    // Recharge D1 recoupee proprement dans le demi-corps avant

X_REAR_JOINT  = 139.0;   // Debut embout optique arriere
X_TOTAL       = 150.0;   // Longueur totale du stylo (identique BIC Cristal 149 mm)

CAM_BOX       = 8.50;    // Module OV5640 5 MP AF (8.5 x 8.5 mm)
CAM_DEPTH     = 5.20;    // Epaisseur bloc capteur + barillet AF
GLASS_D       = 9.20;    // Vitre de protection arriere
GLASS_THK     = 0.80;

MAG_D         = 2.00;    // Aimants neodyme Ø 2 x 2 mm
MAG_H         = 2.00;

// Position exacte bouton SW1 sur le PCB A3+ (x=150.2 - 100 = 50.2 mm depuis bord USB-C)
SW1_X         = X_PCB_START + 50.2;
SW1_Y         = -2.60;   // (77.4 - 80.0 = -2.60 mm)

// Position LED statut D1 sur PCB A3+ (x=164.8 - 100 = 64.8 mm)
LED_STAT_X    = X_PCB_START + 64.8;
LED_STAT_Y    = -3.60;

// ============================================================================
// Profils 2D de section (plan YZ, centre sur Y=0, Z=0)
// ============================================================================
module outer_profile_2d(shrink = 0) {
    w = BARREL_W - 2 * shrink;
    h = BARREL_H - 2 * shrink;
    difference() {
        scale([w / 2, h / 2]) circle(r = 1);
        // Meplat ergonomique anti-roulement sur le dessous (aligne la camera)
        translate([0, -h / 2 - 4.6 + 0.45]) square([w + 4, 10], center = true);
    }
}

module inner_cavity_2d() {
    outer_profile_2d(shrink = WALL);
}

// Extrusion le long de l'axe X (de x0 a x1) : x2d -> +Y, y2d -> +Z, h -> +X
module extrude_x(x0, x1) {
    translate([x0, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = x1 - x0)
                children();
}

// ============================================================================
// PIECE 1 : Demi-corps avant + cone d'ecriture + raccord magnetique (X = 0..54)
// ============================================================================
module part_front_cone() {
    color([0.16, 0.17, 0.20])
    difference() {
        union() {
            // Cone avant (X = 0..18)
            hull() {
                translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(d = 3.4, h = 0.5);
                extrude_x(X_TIP_END - 0.5, X_TIP_END) outer_profile_2d(0);
            }
            // Corps de prise en main avant (X = 18..49)
            extrude_x(X_TIP_END, X_JOINT) outer_profile_2d(0);
            // Manchon male d'emboitement dans le corps principal (X = 49..53.5)
            extrude_x(X_JOINT, X_JOINT + 4.5) outer_profile_2d(WALL + CLEARANCE);
        }

        // Alesage interne pour la recharge D1 mini (X = -1..48)
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(d = D1_D + 0.25, h = 49.5);
        // Evidement interne d'allegement et de passage de la tete USB-C (X = 44..54)
        extrude_x(45.0, X_JOINT + 5.5) outer_profile_2d(WALL + 1.35);

        // 2 logements d'aimants neodyme Ø 2x2 mm sur la face de joint (X = 47..49.2)
        for (sy = [-1, 1]) {
            translate([X_JOINT - MAG_H - 0.1, sy * 4.3, -2.5])
                rotate([0, 90, 0]) cylinder(d = MAG_D + 0.15, h = MAG_H + 0.3);
        }
    }
}

// ============================================================================
// PIECE 2 : Corps principal resine SLA (X = 49..139) + rails PCB + clip
// ============================================================================
module part_main_barrel() {
    color([0.20, 0.22, 0.26])
    difference() {
        union() {
            // Tube principal
            extrude_x(X_JOINT, X_REAR_JOINT) outer_profile_2d(0);

            // Clip de poche sur le dessus (zone antenne Wi-Fi/BLE degagee dessous)
            translate([106, 0, BARREL_H / 2 - 0.5]) {
                // Pied du clip ancre dans la coque
                translate([24, 0, 1.0]) cube([6, 3.0, 2.2], center = true);
                // Lame du clip
                translate([8, 0, 1.9]) cube([36, 3.0, 0.9], center = true);
                // Bec avant du clip
                translate([-9.5, 0, 1.4]) cube([2.2, 3.0, 1.3], center = true);
            }
        }

        // Cavite interne principale (X = 48.5..139.5)
        extrude_x(X_JOINT - 0.5, X_REAR_JOINT + 0.5) inner_cavity_2d();

        // Logements femelles d'aimants sur la face avant (X = 49..51.2)
        for (sy = [-1, 1]) {
            translate([X_JOINT - 0.1, sy * 4.3, -2.5])
                rotate([0, 90, 0]) cylinder(d = MAG_D + 0.15, h = MAG_H + 0.25);
        }

        // Ouverture bouton poussoir SW1 sur le dessus (X = SW1_X)
        translate([SW1_X, SW1_Y, BARREL_H / 2 - 1.5])
            cylinder(d = 3.8, h = 4.0);

        // Micro-trou conduit lumineux LED statut D1 (Ø 1.0 mm)
        translate([LED_STAT_X, LED_STAT_Y, BARREL_H / 2 - 1.5])
            cylinder(d = 1.0, h = 4.0);
    }

    // Rails internes de guidage du PCB A3+ (X = 59..134, fente 1.0 mm autour de PCB_Z)
    color([0.25, 0.27, 0.31])
    for (sy = [-1, 1]) {
        // Rail inferieur sous le PCB
        translate([59.5, sy * (PCB_W_MAIN / 2 + 0.35), PCB_Z - 0.85])
            cube([73.0, 0.85, 0.80]);
        // Butee superieure de maintien PCB
        translate([59.5, sy * (PCB_W_MAIN / 2 + 0.35), PCB_Z + PCB_THK + 0.15])
            cube([73.0, 0.85, 0.70]);
    }

    // Berceaux de maintien de l'accu cylindrique 08570 (2 nervures internes)
    color([0.25, 0.27, 0.31])
    for (bx = [66, 108]) {
        difference() {
            extrude_x(bx, bx + 2.0) inner_cavity_2d();
            translate([bx - 0.5, 0, BAT_Z]) rotate([0, 90, 0]) cylinder(d = BAT_D + 0.35, h = 3.0);
            translate([bx - 0.5, -6.5, PCB_Z - 0.2]) cube([3.0, 13.0, 7.0]);
        }
    }
}

// ============================================================================
// PIECE 3 : Embout optique arriere (X = 139..150) + logement OV5640 + LED visee
// ============================================================================
module part_rear_cap() {
    color([0.32, 0.35, 0.40])
    difference() {
        union() {
            // Bague arriere externe
            extrude_x(X_REAR_JOINT, X_TOTAL) outer_profile_2d(0);
            // Manchon d'emboitement interne dans le corps principal (X = 135..139)
            extrude_x(X_REAR_JOINT - 4.0, X_REAR_JOINT) outer_profile_2d(WALL + CLEARANCE);
        }

        // Passage arriere pour la courbe de la nappe FPC 24p (X = 134.5..143.2)
        extrude_x(X_REAR_JOINT - 4.5, 143.2) outer_profile_2d(WALL + 1.15);

        // Logement carre precis pour le capteur OV5640 5 MP AF (8.5 x 8.5 mm -> 8.75 mm)
        translate([143.0, -4.375, -3.50])
            cube([5.8, CAM_BOX + 0.25, CAM_BOX + 0.25]);

        // Epaulement circulaire pour la vitre de protection arriere (X = 148.8..150.5)
        translate([X_TOTAL - GLASS_THK - 0.4, 0, 0.875])
            rotate([0, 90, 0]) cylinder(d = GLASS_D + 0.20, h = GLASS_THK + 1.0);

        // Puits collimate pour la micro-LED blanche de visee (sous l'objectif, Z = -4.6 mm)
        translate([142.5, 0, -4.65])
            rotate([0, 90, 0]) cylinder(d = 2.1, h = 8.0);
    }
}

// ============================================================================
// PIECE 4 : Touche bouton poussoir affleurante (SW1)
// ============================================================================
module part_button_cap() {
    color([0.12, 0.13, 0.15])
    translate([SW1_X, SW1_Y, PCB_Z + PCB_THK + 1.65]) {
        // Collerette anti-ejection interne
        cylinder(d = 4.5, h = 0.7);
        // Poussoir affleurant (+0.45 mm au-dessus du corps)
        cylinder(d = 3.4, h = BARREL_H / 2 - (PCB_Z + PCB_THK + 1.65) + 0.35);
    }
}

// ============================================================================
// SOUS-ENSEMBLES INTERNES (MATERIEL REEL A L'ECHELLE EXACTE)
// ============================================================================

// Recharge d'encre D1 mini (Ø 2.3 x 46 mm)
module hw_d1_refill() {
    // Tube inox
    color([0.78, 0.80, 0.84])
    translate([4.5, 0, 0]) rotate([0, 90, 0]) cylinder(d = D1_D, h = D1_LEN - 4.5);
    // Pointe bille laiton
    color([0.82, 0.68, 0.25])
    translate([0.5, 0, 0]) rotate([0, 90, 0]) cylinder(d1 = 0.7, d2 = D1_D, h = 4.2);
}

// PCB A3+ exact (polygone 84.0 x 9.0 / 10.5 mm + composants principaux)
module hw_pcb_a3() {
    translate([X_PCB_START, 0, PCB_Z]) {
        // Substrat FR-4 vert emeraude (contour exact stylo-cam-a3.kicad_pcb)
        color([0.08, 0.36, 0.17])
        linear_extrude(height = PCB_THK)
            polygon(points = [
                [0.0, -5.25], [7.8, -5.25], [9.0, -4.50], [84.0, -4.50],
                [84.0, 4.50], [9.0, 4.50], [7.8, 5.25], [0.0, 5.25]
            ]);

        // J1 : Port USB-C GCT USB4105 (0.2..7.7 mm, H = 3.26 mm)
        color([0.75, 0.78, 0.82])
        translate([0.2, -4.5, PCB_THK]) cube([7.45, 9.0, 3.20]);

        // U1, U2, U7, Q2, Q1, U3 (etage chargeur/PCM/power-path)
        color([0.15, 0.16, 0.18]) {
            translate([10.3, -1.5, PCB_THK]) cube([1.7, 3.0, 1.0]);   // U1 USBLC6
            translate([14.0, -3.5, PCB_THK]) cube([3.0, 1.7, 1.1]);   // U2 TP4054
            translate([14.0,  1.2, PCB_THK]) cube([3.0, 1.7, 1.1]);   // U7 DW01A
            translate([17.9, -2.2, PCB_THK]) cube([3.1, 4.5, 1.0]);   // Q2 FS8205A
            translate([21.9, -3.5, PCB_THK]) cube([3.0, 1.5, 1.0]);   // Q1 AO3401A
            translate([21.9,  1.2, PCB_THK]) cube([3.0, 1.7, 1.1]);   // U3 TLV75533
        }

        // U4 : ESP32-S3-PICO-1-N8R8 (7.0 x 7.0 x 0.94 mm, centre X=38.6 mm)
        color([0.12, 0.13, 0.15])
        translate([35.1, -3.5, PCB_THK]) cube([7.0, 7.0, 0.95]);

        // SW1 : Bouton tactile B3U-1000P (centre X=50.2, Y=-2.6)
        color([0.85, 0.85, 0.88])
        translate([48.7, -3.85, PCB_THK]) cube([3.0, 2.5, 1.6]);

        // J3 : Coax U.FL or (centre X=50.2, Y=+1.9)
        color([0.85, 0.70, 0.22])
        translate([48.7, 0.4, PCB_THK]) cube([3.0, 3.0, 1.25]);

        // U8 : IMU 6 axes LSM6DS3TR-C (3.0 x 2.5 mm, centre X=54.9, Y=-2.6)
        color([0.18, 0.19, 0.22])
        translate([53.4, -3.85, PCB_THK]) cube([3.0, 2.5, 0.9]);

        // U5 & U6 : LDO camera 2.8V & 1.5V (X=59.0)
        color([0.15, 0.16, 0.18]) {
            translate([57.5, -3.5, PCB_THK]) cube([3.0, 1.7, 1.1]);
            translate([57.5,  1.2, PCB_THK]) cube([3.0, 1.7, 1.1]);
        }

        // D1 : LED statut verte (X=64.8, Y=-3.6)
        color([0.15, 0.85, 0.35])
        translate([64.0, -4.05, PCB_THK]) cube([1.6, 0.8, 0.8]);

        // J4 : Connecteur FPC 24 broches (X=63.7..83.1, Y=-1.1..+3.5)
        color([0.92, 0.92, 0.90])
        translate([63.7, -0.9, PCB_THK]) cube([19.4, 4.6, 1.9]);
    }
}

// Cellule cylindrique 08570 (Ø 8.0 x 57.0 mm)
module hw_battery_08570() {
    translate([BAT_X_START, 0, BAT_Z]) {
        color([0.72, 0.76, 0.82])
        rotate([0, 90, 0]) cylinder(d = BAT_D, h = BAT_LEN);
        // Plot positif laiton
        color([0.85, 0.70, 0.20])
        translate([-1.2, 0, 0]) rotate([0, 90, 0]) cylinder(d = 3.2, h = 1.2);
    }
}

// Module camera OV5640 5 MP AF (8.5 x 8.5 mm) + nappe FPC 24p pliee + LED visee
module hw_camera_ov5640() {
    // Boitier capteur OV5640 AF (centre Y=0, Z=+0.875)
    translate([143.2, -CAM_BOX / 2, -3.375]) {
        color([0.10, 0.11, 0.13])
        cube([4.4, CAM_BOX, CAM_BOX]);
    }
    // Barillet optique + lentille verre
    translate([147.6, 0, 0.875]) {
        color([0.08, 0.09, 0.11]) rotate([0, 90, 0]) cylinder(d = 6.2, h = 1.2);
        color([0.18, 0.35, 0.55]) translate([1.0, 0, 0]) rotate([0, 90, 0]) cylinder(d = 3.8, h = 0.35);
    }
    // Nappe FPC Kapton 24p reliant J4 au capteur arriere (courbe souple)
    color([0.82, 0.45, 0.10]) {
        translate([132.0, -3.2, PCB_Z + PCB_THK + 0.5]) cube([9.5, 6.4, 0.20]);
        translate([141.3, -3.2, -1.2]) cube([0.20, 6.4, PCB_Z + PCB_THK + 1.9]);
        translate([141.3, -3.2, -1.2]) cube([2.1, 6.4, 0.20]);
    }
    // Micro-LED blanche de visee dans son puits collimate (Z = -4.65)
    color([0.98, 0.96, 0.82])
    translate([143.5, 0, -4.65]) rotate([0, 90, 0]) cylinder(d = 1.8, h = 1.2);
}

// Antenne souple Wi-Fi/BLE 2.4 GHz (collee sous la paroi superieure, zone clip)
module hw_antenna_ufl() {
    color([0.14, 0.14, 0.16])
    translate([106.0, -2.5, BARREL_H / 2 - WALL - 0.55])
        cube([26.0, 5.0, 0.35]);
}

// Vitre de protection arriere
module hw_rear_glass() {
    color([0.75, 0.88, 0.96, 0.45])
    translate([X_TOTAL - GLASS_THK - 0.2, 0, 0.875])
        rotate([0, 90, 0]) cylinder(d = GLASS_D, h = GLASS_THK);
}

// Aimants neodyme (4x Ø 2x2 mm)
module hw_magnets() {
    color([0.80, 0.82, 0.86])
    for (sy = [-1, 1]) {
        translate([X_JOINT - MAG_H, sy * 4.3, -2.5]) rotate([0, 90, 0]) cylinder(d = MAG_D, h = MAG_H);
        translate([X_JOINT,         sy * 4.3, -2.5]) rotate([0, 90, 0]) cylinder(d = MAG_D, h = MAG_H);
    }
}

// ============================================================================
// ASSEMBLAGE SELON VIEW_MODE
// ============================================================================
module full_assembly(exp = 0) {
    translate([-exp * 1.4, 0, 0]) part_front_cone();
    translate([-exp * 0.8, 0, 0]) hw_d1_refill();
    translate([0, 0, 0])          part_main_barrel();
    translate([0, 0,  exp * 0.6]) part_button_cap();
    translate([0, 0,  exp * 0.3]) hw_pcb_a3();
    translate([0, 0, -exp * 0.5]) hw_battery_08570();
    translate([0, 0,  exp * 0.9]) hw_antenna_ufl();
    translate([exp * 0.9, 0, 0])  hw_camera_ov5640();
    translate([exp * 1.5, 0, 0])  part_rear_cap();
    translate([exp * 2.1, 0, 0])  hw_rear_glass();
    if (exp == 0) hw_magnets();
}

if (MODE == 0) {
    full_assembly(0);
} else if (MODE == 2) {
    full_assembly(14);
} else if (MODE == 1) {
    // Coupe longitudinale (retire la moitie Y < 0 de la coque externe uniquement, garde l'electronique entiere)
    difference() {
        union() {
            part_front_cone();
            part_main_barrel();
            part_rear_cap();
            part_button_cap();
        }
        translate([-5, -20, -20]) cube([170, 20, 40]);
    }
    hw_d1_refill();
    hw_pcb_a3();
    hw_battery_08570();
    hw_camera_ov5640();
    hw_antenna_ufl();
    hw_rear_glass();
    hw_magnets();
} else if (MODE == 3) {
    rotate([0, 90, 0]) part_front_cone();
} else if (MODE == 4) {
    rotate([0, -90, 0]) translate([-X_JOINT, 0, 0]) part_main_barrel();
} else if (MODE == 5) {
    rotate([0, -90, 0]) translate([-X_REAR_JOINT, 0, 0]) part_rear_cap();
} else if (MODE == 6) {
    translate([-SW1_X, -SW1_Y, -(PCB_Z + PCB_THK + 1.65)]) part_button_cap();
}
