// ============================================================================
// Stylo Camera A3+ v3 — Design "Stylo Classique Rond" (Option C: 08570 + OV5640 AF)
//   - Section 100 % circulaire (vrai stylo bille classique, zero bord plat)
//   - Pointe conique en 2 etages + bague centrale chromee masquant le raccord USB-C
//   - Port USB-C 100 % INVISIBLE stylo ferme, degage de +2.0 mm une fois ouvert
//   - Clip de poche courbe classique + bouton SW1 discret centre + antenne ceramique
// Unites : millimetres (mm)
// ============================================================================

$fn = 72;

// 0 = assemble, 1 = coupe longitudinale, 2 = vue eclatee,
// 3 = cone avant (STL), 4 = corps principal (STL), 5 = embout camera (STL), 6 = bouton (STL)
MODE = 0;

// --- Parametres dimensionnels nommes (mm) ---
WALL          = 1.05;    // Epaisseur paroi resine SLA
CLEARANCE     = 0.20;    // Jeu mecanique SLA
D_MAIN        = 16.20;   // Diametre cylindrique corps central (logement 08570 + PCB + USB-C invisible)
D_REAR        = 14.80;   // Diametre affine a l'arriere (embout camera OV5640 AF)
D_GRIP_FRONT  = 15.40;   // Debut du grip rond apres le cone avant
D_NOSE_RING   = 8.40;    // Raccord pointe metallique / cone avant
D_TIP         = 2.90;    // Pointe bille D1

INNER_D_MAIN  = D_MAIN - 2 * WALL; // 14.10 mm (R_in = 7.05 mm)
INNER_D_REAR  = D_REAR - 2 * WALL; // 12.70 mm (R_in = 6.35 mm)

// Repartition axiale (axe X = 0 pointe -> 155.5 mm vitre arriere)
X_NOSE_END    = 9.5;     // Fin de la pointe metallique avant
X_CONE_END    = 25.0;    // Fin du cone ergonomique
X_PCB_START   = 48.0;    // Debut PCB A3+ v3 (tete USB-C depasse de +2.0 mm devant X_JOINT)
X_JOINT       = 50.0;    // Plan de separation corps avant / corps principal (cache par bague chromee)
SPIGOT_LEN    = 9.0;     // Manchon d'emboitement rigide 9 mm + baionnette + aimants
PCB_LEN       = 93.2;    // Longueur exacte PCB A3+ v3 4 couches route 100% (stylo-cam-a3.kicad_pcb)
PCB_THK       = 1.00;    // Epaisseur FR-4 4 couches 1.0 mm (debloque JLCPCB Economic PCBA !)
PCB_W_MAIN    = 9.00;    // Largeur nominale PCB
PCB_Z         = 1.20;    // Cote Z face inferieure PCB (USB-C top = 5.40 mm -> r = 7.03 < 7.05 mm !)

BAT_W         = 10.20;   // Batterie LiPo plate 401030 (4 x 10 x 32 mm, 130 mAh x1 ou x2 en parallele = 260 mAh)
BAT_H         = 4.20;
BAT_LEN       = 65.00;   // Logement prevu pour 1x (32 mm) ou 2x 401030 bout-a-bout (64 mm) !
BAT_X_START   = 60.5;    // Derriere le manchon + USB-C
BAT_Z_TOP     = 1.00;    // 0.20 mm sous le PCB (Z = -3.20 .. +1.00 mm -> coins r = 5.95 < 7.05 mm !)

D1_D          = 2.30;    // Recharge encre D1 mini
D1_LEN        = 45.0;    // Dans le cone avant (X = 0..45)

X_TAPER_START = 118.0;   // Debut de l'affinement progressif du corps derriere la batterie
X_REAR_JOINT  = 144.5;   // Debut embout optique arriere
X_TOTAL       = 155.5;   // Longueur totale

CAM_BOX       = 8.50;    // Module OV5640 5 MP AF (8.5 x 8.5 mm, centre sur l'axe !)
GLASS_D       = 9.20;
GLASS_THK     = 0.80;
MAG_D         = 2.00;
MAG_H         = 2.00;

// Positions exactes issues du PCB A3+ v3 (KiCad X - 100, Y - 80)
SW1_X         = X_PCB_START + 34.50; // 82.5 mm -> centre sur Y = 0, a 16.6 mm d'ANT1
SW1_Y         = 0.00;
SW2_X         = X_PCB_START + 12.10; // 60.1 mm -> RESET juste derriere l'USB-C
SW2_Y         = -2.65;
LED_STAT_X    = X_PCB_START + 34.50; // Juste a cote de SW1
LED_STAT_Y    = -3.50;

// Utilitaire cylindre le long de l'axe +X
module cyl_x(x0, x1, d0, d1) {
    translate([x0, 0, 0])
        rotate([0, 90, 0])
            cylinder(d1 = d0, d2 = d1, h = x1 - x0);
}

// ============================================================================
// PIECE 1 : Cone avant classique en 2 etages + bague + manchon 9 mm (X = 0..59)
// ============================================================================
module part_front_cone() {
    difference() {
        union() {
            // 1a. Pointe bille metallique classique (X = 0..9.5)
            color([0.76, 0.78, 0.82])
            cyl_x(0, X_NOSE_END, D_TIP, D_NOSE_RING);

            // 1b. Cone ergonomique + zone de prise ronde (X = 9.5..48.4)
            color([0.14, 0.17, 0.24]) {
                cyl_x(X_NOSE_END, X_CONE_END, D_NOSE_RING, D_GRIP_FRONT);
                cyl_x(X_CONE_END, X_JOINT - 1.6, D_GRIP_FRONT, D_MAIN);
            }

            // 1c. Bague centrale chromee decorative (X = 48.4..50.0) masquant le joint USB-C
            color([0.78, 0.80, 0.84])
            cyl_x(X_JOINT - 1.6, X_JOINT, D_MAIN + 0.10, D_MAIN + 0.10);

            // 1d. Manchon male rigide 9 mm (X = 50..59) interne
            color([0.14, 0.17, 0.24]) {
                cyl_x(X_JOINT, X_JOINT + SPIGOT_LEN, INNER_D_MAIN - 2 * CLEARANCE, INNER_D_MAIN - 2 * CLEARANCE);
                // 2 ergots de verrouillage baionnette internes (caches dans la paroi)
                for (sy = [-1, 1]) {
                    translate([X_JOINT + 5.5, sy * (INNER_D_MAIN / 2 - 0.15), -2.0])
                        rotate([90, 0, 0]) cylinder(d = 1.2, h = 0.75, center = true);
                }
            }
        }

        // Alesage coaxial pour la recharge D1 mini (X = -1..45.5)
        cyl_x(-1, 45.8, D1_D + 0.25, D1_D + 0.25);

        // Chambre interne etanche (X = 46.5..50.2) logeant la tete USB-C (+2 mm) -> 100 % INVISIBLE ferme !
        cyl_x(46.5, X_JOINT + 0.2, INNER_D_MAIN, INNER_D_MAIN);

        // Evidement interne du manchon (X = 50..60)
        cyl_x(X_JOINT, X_JOINT + SPIGOT_LEN + 1.0, INNER_D_MAIN - 2.2, INNER_D_MAIN - 2.2);

        // Degagement superieur UNIQUEMENT dans le manchon interne (X >= 50.05) pour PCB + USB-C + SW2
        translate([X_JOINT + 0.05, -5.4, PCB_Z - 0.4])
            cube([SPIGOT_LEN + 1.5, 10.8, 5.4]);

        // 2 logements aimants neodyme Ø 2x2 mm sur la face d'appui
        for (sy = [-1, 1]) {
            translate([X_JOINT - MAG_H - 0.1, sy * 4.7, -2.5])
                rotate([0, 90, 0]) cylinder(d = MAG_D + 0.15, h = MAG_H + 0.3);
        }
    }
}

// ============================================================================
// PIECE 2 : Corps principal rond classique (X = 50..144.5) + fente clip metal + SW1
//   - Aucun trou RESET SW2 visible a l'exterieur (accessible cone avant ouvert)
//   - Encoche arriere pour clip ressort en acier amovible (verrouille par l'embout arriere)
// ============================================================================
module hw_metal_clip() {
    // Clip de poche ressort en acier inox/chrome amovible (recupere ou decoupe, zero casse SLA)
    color([0.78, 0.80, 0.84]) {
        // Patte d'ancrage interne glissee dans la fente sous la bague arriere
        translate([142.8, 0, D_REAR / 2 - 0.35]) cube([3.4, 2.8, 0.75], center = true);
        // Coude de sortie arriere
        hull() {
            translate([141.8, 0, D_REAR / 2 - 0.1]) cube([1.8, 2.8, 0.8], center = true);
            translate([139.5, 0, D_REAR / 2 + 1.4]) cube([3.6, 2.8, 0.75], center = true);
        }
        // Lame courbe elastique effilee vers l'avant (X = 110..140)
        hull() {
            translate([139.5, 0, D_REAR / 2 + 1.45]) cube([2.5, 2.8, 0.70], center = true);
            translate([124.0, 0, D_MAIN / 2 + 1.35]) cube([2.5, 2.4, 0.65], center = true);
        }
        hull() {
            translate([124.0, 0, D_MAIN / 2 + 1.35]) cube([2.5, 2.4, 0.65], center = true);
            translate([111.0, 0, D_MAIN / 2 + 0.95]) rotate([0, 90, 0]) cylinder(d = 1.5, h = 1.2, center = true);
        }
        // Boule d'appui douce a l'extremite du clip
        translate([110.5, 0, D_MAIN / 2 + 0.45])
            sphere(d = 1.9);
    }
}

module part_main_barrel() {
    difference() {
        // Tube cylindrique rond (X = 50..118) puis affinement doux vers l'arriere (118..144.5)
        color([0.16, 0.20, 0.28]) {
            cyl_x(X_JOINT, X_TAPER_START, D_MAIN, D_MAIN);
            cyl_x(X_TAPER_START, X_REAR_JOINT, D_MAIN, D_REAR);
        }

        // Cavite interne cylindrique + effilee
        cyl_x(X_JOINT - 0.5, X_TAPER_START, INNER_D_MAIN, INNER_D_MAIN);
        cyl_x(X_TAPER_START - 0.05, X_REAR_JOINT + 0.5, INNER_D_MAIN, INNER_D_REAR);

        // Encoche d'ancrage pour clip ressort metallique amovible (verrouille par l'embout arriere)
        translate([X_REAR_JOINT - 3.6, -1.6, D_REAR / 2 - 1.1])
            cube([4.0, 3.2, 1.6]);

        // Rainures internes de verrouillage baionnette (profondeur 0.45 mm dans paroi 1.05 mm -> 100 % invisible)
        for (sy = [-1, 1]) {
            translate([X_JOINT - 0.2, sy * (INNER_D_MAIN / 2 + 0.05) - 0.35, -2.0 - 0.80])
                cube([6.5, 0.70, 1.6], center = false);
        }

        // Logements femelles aimants
        for (sy = [-1, 1]) {
            translate([X_JOINT - 0.1, sy * 4.7, -2.5])
                rotate([0, 90, 0]) cylinder(d = MAG_D + 0.15, h = MAG_H + 0.25);
        }

        // Ouverture bouton poussoir SW1 discret centre sur Y = 0 (SW2 RESET reste 100 % cache dedans !)
        translate([SW1_X, SW1_Y, D_MAIN / 2 - 2.6])
            cylinder(d = 3.6, h = 5.0);

        // Micro-trou conduit lumineux LED statut D1
        translate([LED_STAT_X, LED_STAT_Y, D_MAIN / 2 - 2.2])
            cylinder(d = 1.0, h = 4.5);
    }

    // Cheminee interne de guidage anti-basculement pour SW1
    color([0.20, 0.24, 0.32])
    difference() {
        translate([SW1_X, SW1_Y, D_MAIN / 2 - WALL - 1.5])
            cylinder(d = 5.4, h = 1.7);
        translate([SW1_X, SW1_Y, D_MAIN / 2 - WALL - 1.9])
            cylinder(d = 3.6, h = 3.2);
    }

    // Rails internes de guidage PCB A3+ v3 (arretes avant J4 cote +Y pour le pli FPC !)
    color([0.22, 0.25, 0.32]) {
        translate([60.0, -(PCB_W_MAIN / 2 + 1.15), PCB_Z - 0.80])
            cube([79.0, 0.85, 0.75]);
        translate([60.0, -(PCB_W_MAIN / 2 + 1.15), PCB_Z + PCB_THK + 0.15])
            cube([79.0, 0.85, 0.65]);
        translate([60.0, (PCB_W_MAIN / 2 + 0.30), PCB_Z - 0.80])
            cube([57.0, 0.85, 0.75]);
        translate([60.0, (PCB_W_MAIN / 2 + 0.30), PCB_Z + PCB_THK + 0.15])
            cube([57.0, 0.85, 0.65]);
    }

    // 2 berceaux de maintien batterie LiPo plate 401030 (1x 32 mm ou 2x bout-a-bout 64 mm)
    color([0.22, 0.25, 0.32])
    for (bx = [68, 110]) {
        difference() {
            cyl_x(bx, bx + 2.0, INNER_D_MAIN, INNER_D_MAIN);
            translate([bx - 0.5, -BAT_W / 2 - 0.15, BAT_Z_TOP - BAT_H - 0.15])
                cube([3.0, BAT_W + 0.30, BAT_H + 0.40]);
            translate([bx - 0.5, -6.8, PCB_Z - 0.2]) cube([3.0, 13.6, 8.0]);
        }
    }
}

// ============================================================================
// PIECE 3 : Embout optique arriere biseaute classique (X = 144.5..155.5)
// ============================================================================
module part_rear_cap() {
    difference() {
        union() {
            // Bague arriere subtilement biseautee (facon capuchon/bouton arriere de stylo classique)
            color([0.76, 0.78, 0.82])
            cyl_x(X_REAR_JOINT, X_REAR_JOINT + 1.2, D_REAR + 0.08, D_REAR + 0.08);
            color([0.14, 0.17, 0.24]) {
                cyl_x(X_REAR_JOINT + 1.2, X_TOTAL - 1.8, D_REAR, D_REAR - 0.6);
                cyl_x(X_TOTAL - 1.8, X_TOTAL, D_REAR - 0.6, D_REAR - 2.2);
                // Manchon d'emboitement arriere
                cyl_x(X_REAR_JOINT - 4.0, X_REAR_JOINT, INNER_D_REAR - 2 * CLEARANCE, INNER_D_REAR - 2 * CLEARANCE);
            }
        }

        // Passage arriere pour la nappe FPC 24p
        cyl_x(X_REAR_JOINT - 4.5, X_REAR_JOINT + 4.2, INNER_D_REAR - 2.0, INNER_D_REAR - 2.0);

        // Logement carre precis OV5640 AF centre (8.5 x 8.5 -> 8.75 mm, Z = -4.0..+4.75)
        translate([X_REAR_JOINT + 4.0, -4.375, -3.95])
            cube([5.8, CAM_BOX + 0.25, CAM_BOX + 0.25]);

        // Epaulement vitre de protection arriere coaxiale
        translate([X_TOTAL - GLASS_THK - 0.4, 0, 0.40])
            rotate([0, 90, 0]) cylinder(d = GLASS_D + 0.20, h = GLASS_THK + 1.0);

        // Puits collimate pour la micro-LED blanche de visee (sous l'objectif)
        translate([X_REAR_JOINT + 3.5, 0, -5.05])
            rotate([0, 90, 0]) cylinder(d = 2.0, h = 8.0);
    }
}

// ============================================================================
// PIECE 4 : Touche bouton poussoir discret centre (SW1)
// ============================================================================
module part_button_cap() {
    color([0.76, 0.78, 0.82])
    translate([SW1_X, SW1_Y, PCB_Z + PCB_THK + 1.65]) {
        cylinder(d = 4.4, h = 0.7);
        cylinder(d = 3.25, h = D_MAIN / 2 - (PCB_Z + PCB_THK + 1.65) + 0.35);
    }
}

// ============================================================================
// SOUS-ENSEMBLES INTERNES (MATERIEL REEL A L'ECHELLE EXACTE)
// ============================================================================
module hw_d1_refill() {
    color([0.78, 0.80, 0.84])
    translate([4.5, 0, 0]) rotate([0, 90, 0]) cylinder(d = D1_D, h = D1_LEN - 4.5);
    color([0.85, 0.70, 0.25])
    translate([0.2, 0, 0]) rotate([0, 90, 0]) cylinder(d1 = 0.7, d2 = D1_D, h = 4.5);
}

// PCB A3+ v3 exact (92.0 x 9.0 / 10.5 mm)
module hw_pcb_a3() {
    translate([X_PCB_START, 0, PCB_Z]) {
        color([0.08, 0.36, 0.17])
        linear_extrude(height = PCB_THK)
            polygon(points = [
                [0.0, -5.25], [8.5, -5.25], [9.8, -4.50], [PCB_LEN, -4.50],
                [PCB_LEN, 4.50], [9.8, 4.50], [8.5, 5.25], [0.0, 5.25]
            ]);

        // J1 : Port USB-C HRO TYPE-C-31-M-12 (100 % cache dans le cone avant ferme)
        color([0.75, 0.78, 0.82])
        translate([0.5, -4.5, PCB_THK]) cube([7.4, 9.0, 3.20]);

        // SW2 : Bouton RESET accessible derriere USB-C
        color([0.85, 0.40, 0.35])
        translate([10.6, -3.9, PCB_THK]) cube([3.0, 2.5, 1.55]);

        // U1, U2, U7 (XB5352A), Q1, U3
        color([0.15, 0.16, 0.18]) {
            translate([10.25,  1.70, PCB_THK]) cube([3.0, 1.7, 1.0]);
            translate([15.30, -3.50, PCB_THK]) cube([3.0, 1.7, 1.1]);
            translate([16.25,  1.70, PCB_THK]) cube([3.0, 1.7, 1.1]);
            translate([22.80, -3.50, PCB_THK]) cube([3.0, 1.5, 1.0]);
            translate([26.45,  1.70, PCB_THK]) cube([3.0, 1.7, 1.1]);
        }

        // SW1 centre Y=0 + D1 LED statut
        color([0.88, 0.88, 0.90])
        translate([33.0, -1.25, PCB_THK]) cube([3.0, 2.5, 1.6]);
        color([0.15, 0.85, 0.35])
        translate([33.7, -3.9, PCB_THK]) cube([1.6, 0.8, 0.8]);

        // U4 ESP32-S3-PICO-1 + ANT1 ceramique 2450AT18A100 + U8 QMI8658C (couloir fanout +1.2 mm)
        color([0.12, 0.13, 0.15])
        translate([39.95, -3.5, PCB_THK]) cube([7.0, 7.0, 0.95]);
        color([0.92, 0.90, 0.84])
        translate([50.7, 2.4, PCB_THK]) cube([3.2, 1.6, 1.3]);
        color([0.18, 0.19, 0.22])
        translate([50.4, -3.70, PCB_THK]) cube([3.0, 2.5, 0.9]);

        // U5 (3.0V), U6 (1.5V), Q3
        color([0.15, 0.16, 0.18]) {
            translate([55.5,  1.70, PCB_THK]) cube([3.0, 1.7, 1.1]);
            translate([56.8, -3.50, PCB_THK]) cube([3.0, 1.7, 1.1]);
            translate([62.85,-3.50, PCB_THK]) cube([3.0, 1.5, 1.0]);
        }

        // J4 FPC 24p decale -Y
        color([0.92, 0.92, 0.90])
        translate([73.15, -2.7, PCB_THK]) cube([19.4, 4.6, 1.9]);
    }
}

module hw_battery_08570() {
    // 2x LiPo plates 401030 (4 x 10 x 32 mm) bout-a-bout = 260 mAh (ou 1 seule = 130 mAh)
    color([0.76, 0.78, 0.82]) {
        translate([BAT_X_START,        -5.0, BAT_Z_TOP - 4.0]) cube([32.0, 10.0, 4.0]);
        translate([BAT_X_START + 33.0, -5.0, BAT_Z_TOP - 4.0]) cube([32.0, 10.0, 4.0]);
    }
    color([0.85, 0.68, 0.15]) {
        translate([BAT_X_START - 1.0,  -4.8, BAT_Z_TOP - 3.8]) cube([1.0, 9.6, 3.6]);
        translate([BAT_X_START + 32.0, -4.8, BAT_Z_TOP - 3.8]) cube([1.0, 9.6, 3.6]);
    }
}

module hw_camera_ov5640() {
    translate([X_REAR_JOINT + 4.2, -CAM_BOX / 2, -3.85]) {
        color([0.10, 0.11, 0.13]) cube([4.4, CAM_BOX, CAM_BOX]);
    }
    translate([X_REAR_JOINT + 8.6, 0, 0.40]) {
        color([0.08, 0.09, 0.11]) rotate([0, 90, 0]) cylinder(d = 6.2, h = 1.2);
        color([0.18, 0.35, 0.55]) translate([1.0, 0, 0]) rotate([0, 90, 0]) cylinder(d = 3.8, h = 0.35);
    }
    color([0.82, 0.45, 0.10]) {
        translate([123.6, 1.9, PCB_Z + PCB_THK + 0.5]) cube([12.0, 1.9, 0.20]);
        translate([132.5, 3.6, -1.2]) cube([13.5, 0.22, 5.0]);
        translate([145.8, -3.0, -1.4]) cube([0.22, 6.8, 4.4]);
        translate([145.8, -3.0, -1.4]) cube([3.1, 6.0, 0.22]);
    }
    color([0.98, 0.96, 0.82])
    translate([X_REAR_JOINT + 4.5, 0, -5.05]) rotate([0, 90, 0]) cylinder(d = 1.7, h = 1.2);
}

module hw_rear_glass() {
    color([0.75, 0.88, 0.96, 0.45])
    translate([X_TOTAL - GLASS_THK - 0.2, 0, 0.40])
        rotate([0, 90, 0]) cylinder(d = GLASS_D, h = GLASS_THK);
}

module hw_magnets() {
    color([0.80, 0.82, 0.86])
    for (sy = [-1, 1]) {
        translate([X_JOINT - MAG_H, sy * 4.7, -2.5]) rotate([0, 90, 0]) cylinder(d = MAG_D, h = MAG_H);
        translate([X_JOINT,         sy * 4.7, -2.5]) rotate([0, 90, 0]) cylinder(d = MAG_D, h = MAG_H);
    }
}

// ============================================================================
// ASSEMBLAGE SELON MODE
// ============================================================================
module full_assembly(exp = 0) {
    translate([-exp * 1.4, 0, 0]) part_front_cone();
    translate([-exp * 0.8, 0, 0]) hw_d1_refill();
    translate([0, 0, 0])          part_main_barrel();
    translate([0, 0,  exp * 0.7]) hw_metal_clip();
    translate([0, 0,  exp * 0.6]) part_button_cap();
    translate([0, 0,  exp * 0.3]) hw_pcb_a3();
    translate([0, 0, -exp * 0.5]) hw_battery_08570();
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
    difference() {
        union() {
            part_front_cone();
            part_main_barrel();
            part_rear_cap();
            part_button_cap();
        }
        translate([-5, -20, -20]) cube([175, 20, 40]);
    }
    hw_metal_clip();
    hw_d1_refill();
    hw_pcb_a3();
    hw_battery_08570();
    hw_camera_ov5640();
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
