// ============================================================================
// Stylo Camera A3+ v3 (Option C: 08570 330mAh + OV5640 5MP AF + PCB 92.0x9-10.5mm)
// Upgrades A3+ v3 integres :
//   1. PCM 1-puce XB5352A (SOT-23-5, supprime Q2 FS8205A TSSOP-8)
//   2. Antenne ceramique 2.4 GHz Johanson 2450AT18A100 soudee (0 cable U.FL)
//      placee a 16.6 mm de SW1 et 8.5 mm du clip dans une zone 100 % resine SLA
//   3. Rail camera 3.0 V (RT9013-30GB) + ferrite AVDD (FB1 + C20)
//   4. IMU QMI8658C, USB-C HRO TYPE-C-31-M-12 ($0 Extended), ADC 470k, R5=5.1k
//   5. Canal +Y libre devant J4, USB-C +2 mm, baionnette 9 mm, SW1 centre Y=0
// Unites : millimetres (mm)
// ============================================================================

$fn = 72;

// 0 = assemble, 1 = coupe longitudinale, 2 = vue eclatee,
// 3 = cone avant (STL), 4 = corps principal (STL), 5 = embout camera (STL), 6 = bouton (STL)
MODE = 0;

// --- Parametres dimensionnels nommes (mm) ---
WALL          = 1.15;    // Epaisseur paroi resine SLA
CLEARANCE     = 0.20;    // Jeu mecanique SLA
BARREL_W      = 13.80;   // Largeur exterieure (axe Y, profil ovale ergonomique)
BARREL_H      = 15.40;   // Hauteur exterieure (axe Z)
INNER_W       = BARREL_W - 2 * WALL; // 11.50 mm
INNER_H       = BARREL_H - 2 * WALL; // 13.10 mm

// Repartition axiale (axe X = 0 pointe -> 155.5 mm vitre arriere)
X_TIP_END     = 18.0;    // Fin du cone avant
X_PCB_START   = 48.0;    // Debut PCB A3+ (tete USB-C depasse de +2.0 mm devant X_JOINT !)
X_JOINT       = 50.0;    // Plan de separation corps avant / corps principal
SPIGOT_LEN    = 9.0;     // Manchon d'emboitement rigide 9 mm (reprend les efforts d'ecriture)
PCB_LEN       = 92.0;    // Longueur exacte PCB A3+ v3 (stylo-cam-a3.kicad_pcb)
PCB_THK       = 0.80;    // Epaisseur FR-4 4 couches
PCB_W_MAIN    = 9.00;    // Largeur nominale PCB
PCB_W_USB     = 10.50;   // Largeur locale PCB au droit de l'USB-C HRO
PCB_Z         = 1.95;    // Cote Z face inferieure PCB

BAT_D         = 8.00;    // Cellule cylindrique 08570 (300-350 mAh)
BAT_LEN       = 57.00;
BAT_X_START   = 60.5;    // Derriere le manchon + USB-C
BAT_Z         = -2.35;   // Z = -6.35 .. +1.65 mm (jeu 0.30 mm sous PCB)

D1_D          = 2.30;    // Recharge encre D1 mini
D1_LEN        = 45.0;    // Dans le cone avant (X = 0..45)

X_REAR_JOINT  = 144.5;   // Debut embout optique arriere (laisse 4.5 mm derriere PCB pour nappe)
X_TOTAL       = 155.5;   // Longueur totale (10.5 mm plus court qu'un Apple Pencil 166 mm)

CAM_BOX       = 8.50;    // Module OV5640 5 MP AF (8.5 x 8.5 mm)
GLASS_D       = 9.20;
GLASS_THK     = 0.80;
MAG_D         = 2.00;
MAG_H         = 2.00;

// Positions exactes issues du PCB A3+ v3 (KiCad X - 100, Y - 80)
SW1_X         = X_PCB_START + 34.50; // 82.5 mm -> CENTRE SUR Y = 0, a 16.6 mm d'ANT1 !
SW1_Y         = 0.00;
SW2_X         = X_PCB_START + 12.10; // 60.1 mm -> RESET juste derriere l'USB-C
SW2_Y         = -2.65;
LED_STAT_X    = X_PCB_START + 34.50; // Juste a cote de SW1
LED_STAT_Y    = -3.50;

// ============================================================================
// Profils 2D de section (plan YZ : x2d -> +Y, y2d -> +Z)
// Profil ergonomique arrondi ("squircle" type Lamy/Apple Pencil, 13.8 x 15.4 mm, R=3.5)
// -> degage +0.47 mm autour des coins superieurs du port USB-C (100 % invisible ferme !)
// ============================================================================
CORNER_R = 3.50;

module outer_profile_2d(shrink = 0) {
    w = BARREL_W - 2 * shrink;
    h = BARREL_H - 2 * shrink;
    r = max(0.5, CORNER_R - shrink);
    offset(r = r)
        square([w - 2 * r, h - 2 * r], center = true);
}

module inner_cavity_2d() {
    outer_profile_2d(shrink = WALL);
}

module extrude_x(x0, x1) {
    translate([x0, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = x1 - x0)
                children();
}

// ============================================================================
// PIECE 1 : Cone avant + manchon rigide 9 mm + ergots baionnette (X = 0..59)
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
            // Corps de prise avant (X = 18..50)
            extrude_x(X_TIP_END, X_JOINT) outer_profile_2d(0);
            // Manchon male rigide de 9 mm (X = 50..59) reprenant la flexion en ecriture
            extrude_x(X_JOINT, X_JOINT + SPIGOT_LEN) outer_profile_2d(WALL + CLEARANCE);
            // 2 ergots de verrouillage baionnette internes (sur paroi laterale plane Y = +/-5.65)
            for (sy = [-1, 1]) {
                translate([X_JOINT + 5.5, sy * (INNER_W / 2 - 0.10), -2.5])
                    rotate([90, 0, 0]) cylinder(d = 1.3, h = 0.8, center = true);
            }
        }

        // Alesage coaxial pour la recharge D1 mini (X = -1..45.5)
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(d = D1_D + 0.25, h = 46.8);

        // Chambre interne fermee dans le cone avant (X = 46.5..50.2) logeant la tete USB-C (+2 mm)
        // Paroi exterieure 100 % fermee et continue -> port USB-C totalement INVISIBLE stylo ferme !
        extrude_x(46.5, X_JOINT + 0.2) inner_cavity_2d();
        // Evidement interne du manchon (X = 50.0..60.0)
        extrude_x(X_JOINT, X_JOINT + SPIGOT_LEN + 1.0) outer_profile_2d(WALL + 1.25);

        // Degagement superieur UNIQUEMENT dans le manchon (X >= X_JOINT, cache dans le corps principal)
        translate([X_JOINT + 0.05, -5.4, PCB_Z - 0.4])
            cube([SPIGOT_LEN + 1.5, 10.8, 5.5]);

        // 2 logements aimants neodyme Ø 2x2 mm sur la face d'appui
        for (sy = [-1, 1]) {
            translate([X_JOINT - MAG_H - 0.1, sy * 4.3, -2.8])
                rotate([0, 90, 0]) cylinder(d = MAG_D + 0.15, h = MAG_H + 0.3);
        }
    }
}

// ============================================================================
// PIECE 2 : Corps principal resine SLA (X = 50..145) + guidage SW1 + baionnette
// ============================================================================
module part_main_barrel() {
    color([0.20, 0.22, 0.26])
    difference() {
        union() {
            // Tube principal
            extrude_x(X_JOINT, X_REAR_JOINT) outer_profile_2d(0);

            // Clip de poche sur le dessus (decale a l'arriere de SW1 : X = 110..143, 8 mm de degagement doigt)
            translate([119, 0, BARREL_H / 2 - 0.5]) {
                translate([21, 0, 1.0])  cube([6, 3.0, 2.2], center = true);
                translate([7, 0, 1.9])   cube([32, 3.0, 0.9], center = true);
                translate([-8.5, 0, 1.4]) cube([2.2, 3.0, 1.3], center = true);
            }
        }

        // Cavite interne principale
        extrude_x(X_JOINT - 0.5, X_REAR_JOINT + 0.5) inner_cavity_2d();

        // Rainures internes de verrouillage baionnette (profondeur 0.45 mm dans paroi 1.15 mm -> 100 % invisible)
        for (sy = [-1, 1]) {
            translate([X_JOINT - 0.2, sy * (INNER_W / 2 + 0.05) - 0.40, -2.5 - 0.85])
                cube([6.5, 0.80, 1.7], center = false);
        }

        // Logements femelles aimants
        for (sy = [-1, 1]) {
            translate([X_JOINT - 0.1, sy * 4.3, -2.8])
                rotate([0, 90, 0]) cylinder(d = MAG_D + 0.15, h = MAG_H + 0.25);
        }

        // Ouverture bouton poussoir SW1 CENTREE sur Y = 0
        translate([SW1_X, SW1_Y, BARREL_H / 2 - 2.6])
            cylinder(d = 3.8, h = 5.0);

        // Micro-trou d'acces epingle pour bouton RESET SW2 (accessible a l'avant)
        translate([SW2_X, SW2_Y, BARREL_H / 2 - 2.0])
            cylinder(d = 1.6, h = 4.0);

        // Micro-trou conduit lumineux LED statut D1 (a cote de SW1)
        translate([LED_STAT_X, LED_STAT_Y, BARREL_H / 2 - 2.0])
            cylinder(d = 1.1, h = 4.0);
    }

    // Cheminee interne de guidage anti-basculement pour le bouton SW1 (H = 1.8 mm)
    color([0.24, 0.26, 0.30])
    difference() {
        translate([SW1_X, SW1_Y, BARREL_H / 2 - WALL - 1.4])
            cylinder(d = 5.6, h = 1.6);
        translate([SW1_X, SW1_Y, BARREL_H / 2 - WALL - 1.8])
            cylinder(d = 3.8, h = 3.0);
    }

    // Rails internes de guidage PCB A3+ (degages cote +Y au droit de J4 pour la nappe FPC !)
    color([0.25, 0.27, 0.31]) {
        // Rail cote -Y sur toute la longueur (X = 60..140)
        translate([60.0, -(PCB_W_MAIN / 2 + 1.15), PCB_Z - 0.85])
            cube([80.0, 0.85, 0.80]);
        translate([60.0, -(PCB_W_MAIN / 2 + 1.15), PCB_Z + PCB_THK + 0.15])
            cube([80.0, 0.85, 0.70]);
        // Rail cote +Y arrete avant J4 (X = 60..118) pour laisser le canal libre du pli FPC !
        translate([60.0, (PCB_W_MAIN / 2 + 0.30), PCB_Z - 0.85])
            cube([58.0, 0.85, 0.80]);
        translate([60.0, (PCB_W_MAIN / 2 + 0.30), PCB_Z + PCB_THK + 0.15])
            cube([58.0, 0.85, 0.70]);
    }

    // 2 berceaux de maintien accu cylindrique 08570
    color([0.25, 0.27, 0.31])
    for (bx = [68, 110]) {
        difference() {
            extrude_x(bx, bx + 2.0) inner_cavity_2d();
            translate([bx - 0.5, 0, BAT_Z]) rotate([0, 90, 0]) cylinder(d = BAT_D + 0.35, h = 3.0);
            translate([bx - 0.5, -6.5, PCB_Z - 0.2]) cube([3.0, 13.0, 7.5]);
        }
    }
}

// ============================================================================
// PIECE 3 : Embout optique arriere (X = 145..156) + OV5640 AF + LED de visee
// ============================================================================
module part_rear_cap() {
    color([0.32, 0.35, 0.40])
    difference() {
        union() {
            extrude_x(X_REAR_JOINT, X_TOTAL) outer_profile_2d(0);
            extrude_x(X_REAR_JOINT - 4.0, X_REAR_JOINT) outer_profile_2d(WALL + CLEARANCE);
        }

        // Passage arriere pour la nappe FPC 24p
        extrude_x(X_REAR_JOINT - 4.5, X_REAR_JOINT + 4.2) outer_profile_2d(WALL + 1.15);

        // Logement carre precis OV5640 AF (8.5 x 8.5 -> 8.75 mm)
        translate([X_REAR_JOINT + 4.0, -4.375, -3.50])
            cube([5.8, CAM_BOX + 0.25, CAM_BOX + 0.25]);

        // Epaulement vitre de protection arriere
        translate([X_TOTAL - GLASS_THK - 0.4, 0, 0.875])
            rotate([0, 90, 0]) cylinder(d = GLASS_D + 0.20, h = GLASS_THK + 1.0);

        // Puits collimate pour la micro-LED blanche de visee (sous l'objectif)
        translate([X_REAR_JOINT + 3.5, 0, -4.75])
            rotate([0, 90, 0]) cylinder(d = 2.1, h = 8.0);
    }
}

// ============================================================================
// PIECE 4 : Touche bouton poussoir CENTREE + collerette guidee (SW1)
// ============================================================================
module part_button_cap() {
    color([0.12, 0.13, 0.15])
    translate([SW1_X, SW1_Y, PCB_Z + PCB_THK + 1.65]) {
        // Collerette anti-ejection interne
        cylinder(d = 4.6, h = 0.7);
        // Tige guidee affleurante (+0.40 mm)
        cylinder(d = 3.45, h = BARREL_H / 2 - (PCB_Z + PCB_THK + 1.65) + 0.40);
    }
}

// ============================================================================
// SOUS-ENSEMBLES INTERNES (MATERIEL REEL A L'ECHELLE EXACTE)
// ============================================================================
module hw_d1_refill() {
    color([0.78, 0.80, 0.84])
    translate([4.5, 0, 0]) rotate([0, 90, 0]) cylinder(d = D1_D, h = D1_LEN - 4.5);
    color([0.82, 0.68, 0.25])
    translate([0.5, 0, 0]) rotate([0, 90, 0]) cylinder(d1 = 0.7, d2 = D1_D, h = 4.2);
}

// PCB A3+ v3 exact (92.0 x 9.0 / 10.5 mm, XB5352A, ANT1 ceramique, QMI8658C, SW1 centre)
module hw_pcb_a3() {
    translate([X_PCB_START, 0, PCB_Z]) {
        color([0.08, 0.36, 0.17])
        linear_extrude(height = PCB_THK)
            polygon(points = [
                [0.0, -5.25], [8.5, -5.25], [9.8, -4.50], [PCB_LEN, -4.50],
                [PCB_LEN, 4.50], [9.8, 4.50], [8.5, 5.25], [0.0, 5.25]
            ]);

        // J1 : Port USB-C HRO TYPE-C-31-M-12 depassant de +2.0 mm devant X_JOINT
        color([0.75, 0.78, 0.82])
        translate([0.5, -4.5, PCB_THK]) cube([7.4, 9.0, 3.20]);

        // SW2 : Bouton RESET accessible derriere USB-C (X=12.1, Y=-2.65)
        color([0.85, 0.40, 0.35])
        translate([10.6, -3.9, PCB_THK]) cube([3.0, 2.5, 1.55]);

        // U1 USBLC6, U2 TP4054, U7 XB5352A (1-puce PCM !), Q1 AO3401A, U3 TLV75533
        color([0.15, 0.16, 0.18]) {
            translate([10.25,  1.70, PCB_THK]) cube([3.0, 1.7, 1.0]); // U1 USBLC6
            translate([15.30, -3.50, PCB_THK]) cube([3.0, 1.7, 1.1]); // U2 TP4054
            translate([16.25,  1.70, PCB_THK]) cube([3.0, 1.7, 1.1]); // U7 XB5352A
            translate([22.80, -3.50, PCB_THK]) cube([3.0, 1.5, 1.0]); // Q1 AO3401A
            translate([26.45,  1.70, PCB_THK]) cube([3.0, 1.7, 1.1]); // U3 TLV75533
        }

        // SW1 : Bouton scan CENTRE sur Y = 0 (X=34.5 -> 16.6 mm devant ANT1 !)
        color([0.88, 0.88, 0.90])
        translate([33.0, -1.25, PCB_THK]) cube([3.0, 2.5, 1.6]);

        // D1 : LED statut verte juste a cote de SW1 (X=34.5, Y=-3.5)
        color([0.15, 0.85, 0.35])
        translate([33.7, -3.9, PCB_THK]) cube([1.6, 0.8, 0.8]);

        // U4 : ESP32-S3-PICO-1-N8R8 (X=43.45)
        color([0.12, 0.13, 0.15])
        translate([39.95, -3.5, PCB_THK]) cube([7.0, 7.0, 0.95]);

        // ANT1 : Antenne ceramique 2.4 GHz Johanson 2450AT18A100 (bord +Y libre !)
        color([0.92, 0.90, 0.84])
        translate([49.5, 2.4, PCB_THK]) cube([3.2, 1.6, 1.3]);

        // U8 : IMU 6-axes QMI8658C (X=50.7, Y=-2.7)
        color([0.18, 0.19, 0.22])
        translate([49.2, -3.95, PCB_THK]) cube([3.0, 2.5, 0.9]);

        // U5 (3.0V) & U6 (1.5V) LDO camera + Q3 LED visee
        color([0.15, 0.16, 0.18]) {
            translate([54.3,  1.70, PCB_THK]) cube([3.0, 1.7, 1.1]); // U5 RT9013-30GB
            translate([55.6, -3.50, PCB_THK]) cube([3.0, 1.7, 1.1]); // U6 RT9013-15GB
            translate([61.65,-3.50, PCB_THK]) cube([3.0, 1.5, 1.0]); // Q3 AO3400A
        }

        // J4 : Connecteur FPC 24p decale vers -Y (canal +Y 100 % libre !)
        color([0.92, 0.92, 0.90])
        translate([71.95, -2.7, PCB_THK]) cube([19.4, 4.6, 1.9]);
    }
}

module hw_battery_08570() {
    translate([BAT_X_START, 0, BAT_Z]) {
        color([0.72, 0.76, 0.82])
        rotate([0, 90, 0]) cylinder(d = BAT_D, h = BAT_LEN);
        color([0.85, 0.70, 0.20])
        translate([-1.2, 0, 0]) rotate([0, 90, 0]) cylinder(d = 3.2, h = 1.2);
    }
}

module hw_camera_ov5640() {
    // Boitier capteur OV5640 AF
    translate([X_REAR_JOINT + 4.2, -CAM_BOX / 2, -3.375]) {
        color([0.10, 0.11, 0.13]) cube([4.4, CAM_BOX, CAM_BOX]);
    }
    translate([X_REAR_JOINT + 8.6, 0, 0.875]) {
        color([0.08, 0.09, 0.11]) rotate([0, 90, 0]) cylinder(d = 6.2, h = 1.2);
        color([0.18, 0.35, 0.55]) translate([1.0, 0, 0]) rotate([0, 90, 0]) cylinder(d = 3.8, h = 0.35);
    }
    // Nappe FPC Kapton sortant du cote +Y de J4 -> pli origami 45 deg dans le canal +Y -> capteur arriere
    color([0.82, 0.45, 0.10]) {
        translate([123.6, 1.9, PCB_Z + PCB_THK + 0.5]) cube([12.0, 2.2, 0.20]);
        translate([132.5, 3.9, -1.0]) cube([13.5, 0.22, 5.4]);
        translate([145.8, -3.2, -1.2]) cube([0.22, 7.3, 4.8]);
        translate([145.8, -3.2, -1.2]) cube([3.1, 6.4, 0.22]);
    }
    // Micro-LED blanche de visee dans son puits collimate
    color([0.98, 0.96, 0.82])
    translate([X_REAR_JOINT + 4.5, 0, -4.75]) rotate([0, 90, 0]) cylinder(d = 1.8, h = 1.2);
}

module hw_rear_glass() {
    color([0.75, 0.88, 0.96, 0.45])
    translate([X_TOTAL - GLASS_THK - 0.2, 0, 0.875])
        rotate([0, 90, 0]) cylinder(d = GLASS_D, h = GLASS_THK);
}

module hw_magnets() {
    color([0.80, 0.82, 0.86])
    for (sy = [-1, 1]) {
        translate([X_JOINT - MAG_H, sy * 4.3, -2.8]) rotate([0, 90, 0]) cylinder(d = MAG_D, h = MAG_H);
        translate([X_JOINT,         sy * 4.3, -2.8]) rotate([0, 90, 0]) cylinder(d = MAG_D, h = MAG_H);
    }
}

// ============================================================================
// ASSEMBLAGE SELON MODE
// ============================================================================
module full_assembly(exp = 0) {
    translate([-exp * 1.4, 0, 0]) part_front_cone();
    translate([-exp * 0.8, 0, 0]) hw_d1_refill();
    translate([0, 0, 0])          part_main_barrel();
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
