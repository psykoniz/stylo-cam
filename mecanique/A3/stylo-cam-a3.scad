// ============================================================================
// Stylo Camera A3+ v2 (Option C: 08570 330mAh + OV5640 5MP AF + PCB 92.5x9-10.5mm)
// Correctifs mecaniques appliques :
//   1. Canal lateral +Y libre devant J4 pour le pli origami 45 deg de la nappe FPC
//   2. Port USB-C depassant de +2.0 mm devant le joint (acces 100 % degage)
//   3. Manchon d'emboitement rigide 9 mm + verrouillage baionnette + aimants
//   4. Bouton SW1 centre sur l'axe Y=0 + cheminée de guidage anti-basculement
//   5. Bouton RESET SW2 accessible derriere l'USB-C (encoche d'acces)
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

// Repartition axiale (axe X = 0 pointe -> 156 mm vitre arriere)
X_TIP_END     = 18.0;    // Fin du cone avant
X_PCB_START   = 48.0;    // Debut PCB A3+ (tete USB-C depasse de +2.0 mm devant X_JOINT !)
X_JOINT       = 50.0;    // Plan de separation corps avant / corps principal
SPIGOT_LEN    = 9.0;     // Manchon d'emboitement rigide 9 mm (reprend les efforts d'ecriture)
PCB_LEN       = 92.5;    // Longueur exacte PCB A3+ v2 (stylo-cam-a3.kicad_pcb)
PCB_THK       = 0.80;    // Epaisseur FR-4 4 couches
PCB_W_MAIN    = 9.00;    // Largeur nominale PCB
PCB_W_USB     = 10.50;   // Largeur locale PCB au droit de l'USB-C
PCB_Z         = 1.95;    // Cote Z face inferieure PCB

BAT_D         = 8.00;    // Cellule cylindrique 08570 (300-350 mAh)
BAT_LEN       = 57.00;
BAT_X_START   = 60.5;    // Derriere le manchon + USB-C
BAT_Z         = -2.35;   // Z = -6.35 .. +1.65 mm (jeu 0.30 mm sous PCB)

D1_D          = 2.30;    // Recharge encre D1 mini
D1_LEN        = 45.0;    // Dans le cone avant (X = 0..45)

X_REAR_JOINT  = 145.0;   // Debut embout optique arriere (laisse 4.5 mm derriere PCB pour nappe)
X_TOTAL       = 156.0;   // Longueur totale (10 mm plus court qu'un Apple Pencil 166 mm)

CAM_BOX       = 8.50;    // Module OV5640 5 MP AF (8.5 x 8.5 mm)
GLASS_D       = 9.20;
GLASS_THK     = 0.80;
MAG_D         = 2.00;
MAG_H         = 2.00;

// Positions exactes issues du PCB A3+ v2 (KiCad X - 100, Y - 80)
SW1_X         = X_PCB_START + 53.5;  // 101.5 mm -> CENTRE SUR Y = 0 !
SW1_Y         = 0.00;
SW2_X         = X_PCB_START + 11.5;  // 59.5 mm -> RESET juste derriere l'USB-C
SW2_Y         = -2.60;
LED_STAT_X    = X_PCB_START + 53.5;  // Juste a cote de SW1
LED_STAT_Y    = -3.50;

// ============================================================================
// Profils 2D de section (plan YZ : x2d -> +Y, y2d -> +Z)
// ============================================================================
module outer_profile_2d(shrink = 0) {
    w = BARREL_W - 2 * shrink;
    h = BARREL_H - 2 * shrink;
    difference() {
        scale([w / 2, h / 2]) circle(r = 1);
        // Meplat ergonomique anti-roulement sur le dessous
        translate([0, -h / 2 - 4.6 + 0.45]) square([w + 4, 10], center = true);
    }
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
            // 2 ergots de verrouillage baionnette sur les flancs du manchon
            for (sy = [-1, 1]) {
                translate([X_JOINT + 5.5, sy * (INNER_W / 2 - 0.05), -2.8])
                    rotate([90, 0, 0]) cylinder(d = 1.4, h = 1.1, center = true);
            }
        }

        // Alesage coaxial pour la recharge D1 mini (X = -1..45.5)
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(d = D1_D + 0.25, h = 46.8);

        // Chambre avant logeant la tete USB-C qui depasse de +2 mm (X = 46.5..60)
        extrude_x(46.5, X_JOINT + SPIGOT_LEN + 1.0) outer_profile_2d(WALL + 1.25);

        // Degagement superieur dans le manchon pour laisser passer le PCB + USB-C + SW2 sans frottement
        translate([47.5, -5.6, PCB_Z - 0.4])
            cube([SPIGOT_LEN + 4.0, 11.2, 6.5]);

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

        // Rainures internes de verrouillage baionnette (entree axiale + encoche)
        for (sy = [-1, 1]) {
            translate([X_JOINT - 0.2, sy * (INNER_W / 2 - 0.3), -2.8])
                cube([6.5, 1.4, 1.7], center = false);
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
        extrude_x(X_REAR_JOINT - 4.5, 149.2) outer_profile_2d(WALL + 1.15);

        // Logement carre precis OV5640 AF (8.5 x 8.5 -> 8.75 mm)
        translate([149.0, -4.375, -3.50])
            cube([5.8, CAM_BOX + 0.25, CAM_BOX + 0.25]);

        // Epaulement vitre de protection arriere
        translate([X_TOTAL - GLASS_THK - 0.4, 0, 0.875])
            rotate([0, 90, 0]) cylinder(d = GLASS_D + 0.20, h = GLASS_THK + 1.0);

        // Puits collimate pour la micro-LED blanche de visee (sous l'objectif)
        translate([148.5, 0, -4.75])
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

// PCB A3+ v2 exact (92.5 x 9.0 / 10.5 mm, SW1 centre, SW2 RESET, J4 decale -Y)
module hw_pcb_a3() {
    translate([X_PCB_START, 0, PCB_Z]) {
        color([0.08, 0.36, 0.17])
        linear_extrude(height = PCB_THK)
            polygon(points = [
                [0.0, -5.25], [7.8, -5.25], [9.0, -4.50], [PCB_LEN, -4.50],
                [PCB_LEN, 4.50], [9.0, 4.50], [7.8, 5.25], [0.0, 5.25]
            ]);

        // J1 : Port USB-C depassant de +2.0 mm devant X_JOINT
        color([0.75, 0.78, 0.82])
        translate([0.2, -4.5, PCB_THK]) cube([7.45, 9.0, 3.20]);

        // SW2 : Bouton RESET accessible derriere USB-C (X=11.5, Y=-2.6)
        color([0.85, 0.40, 0.35])
        translate([10.0, -3.85, PCB_THK]) cube([3.0, 2.5, 1.55]);

        // U1, U2, U7, Q2, Q1, U3
        color([0.15, 0.16, 0.18]) {
            translate([10.6,  0.5, PCB_THK]) cube([1.7, 3.0, 1.0]);   // U1 USBLC6
            translate([17.0, -3.5, PCB_THK]) cube([3.0, 1.7, 1.1]);   // U2 TP4054
            translate([17.0,  1.2, PCB_THK]) cube([3.0, 1.7, 1.1]);   // U7 DW01A
            translate([20.8, -2.2, PCB_THK]) cube([3.1, 4.5, 1.0]);   // Q2 FS8205A
            translate([24.9, -3.5, PCB_THK]) cube([3.0, 1.5, 1.0]);   // Q1 AO3401A
            translate([24.9,  1.2, PCB_THK]) cube([3.0, 1.7, 1.1]);   // U3 TLV75533
        }

        // U4 : ESP32-S3-PICO-1-N8R8 (X=41.9)
        color([0.12, 0.13, 0.15])
        translate([38.4, -3.5, PCB_THK]) cube([7.0, 7.0, 0.95]);

        // SW1 : Bouton scan CENTRE sur Y = 0 (X=53.5)
        color([0.88, 0.88, 0.90])
        translate([52.0, -1.25, PCB_THK]) cube([3.0, 2.5, 1.6]);

        // D1 : LED statut verte juste a cote de SW1 (X=53.5, Y=-3.5)
        color([0.15, 0.85, 0.35])
        translate([52.7, -3.9, PCB_THK]) cube([1.6, 0.8, 0.8]);

        // U8 IMU (X=58.8, Y=-2.6) + J3 Coax U.FL (X=58.8, Y=+1.9)
        color([0.18, 0.19, 0.22])
        translate([57.3, -3.85, PCB_THK]) cube([3.0, 2.5, 0.9]);
        color([0.85, 0.70, 0.22])
        translate([57.3, 0.4, PCB_THK]) cube([3.0, 3.0, 1.25]);

        // U5 & U6 LDO camera (X=63.4) + Q3 LED visee (X=67.3)
        color([0.15, 0.16, 0.18]) {
            translate([61.9, -3.5, PCB_THK]) cube([3.0, 1.7, 1.1]);
            translate([61.9,  1.2, PCB_THK]) cube([3.0, 1.7, 1.1]);
            translate([65.8, -3.5, PCB_THK]) cube([3.0, 1.5, 1.0]);
        }

        // J4 : Connecteur FPC 24p decale vers -Y (Y = -2.7..+1.9 -> canal +Y 100 % libre !)
        color([0.92, 0.92, 0.90])
        translate([72.3, -2.7, PCB_THK]) cube([19.4, 4.6, 1.9]);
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
    // Boitier capteur OV5640 AF (X = 149.2..153.6)
    translate([149.2, -CAM_BOX / 2, -3.375]) {
        color([0.10, 0.11, 0.13]) cube([4.4, CAM_BOX, CAM_BOX]);
    }
    translate([153.6, 0, 0.875]) {
        color([0.08, 0.09, 0.11]) rotate([0, 90, 0]) cylinder(d = 6.2, h = 1.2);
        color([0.18, 0.35, 0.55]) translate([1.0, 0, 0]) rotate([0, 90, 0]) cylinder(d = 3.8, h = 0.35);
    }
    // Nappe FPC Kapton sortant du cote +Y de J4 -> pli origami 45 deg dans le canal +Y -> capteur arriere
    color([0.82, 0.45, 0.10]) {
        // Sortie laterale +Y depuis la fente de J4
        translate([124.0, 1.9, PCB_Z + PCB_THK + 0.5]) cube([12.0, 2.4, 0.20]);
        // Segment plie longeant le canal +Y vers l'arriere
        translate([133.0, 4.1, PCB_Z + PCB_THK - 1.5]) cube([13.5, 0.22, 6.2]);
        // Virage arriere vers le dos du capteur OV5640
        translate([146.3, -3.2, -1.2]) cube([0.22, 7.5, 4.8]);
        translate([146.3, -3.2, -1.2]) cube([3.1, 6.4, 0.22]);
    }
    // Micro-LED blanche de visee dans son puits collimate
    color([0.98, 0.96, 0.82])
    translate([149.5, 0, -4.75]) rotate([0, 90, 0]) cylinder(d = 1.8, h = 1.2);
}

module hw_antenna_ufl() {
    color([0.14, 0.14, 0.16])
    translate([112.0, -2.5, BARREL_H / 2 - WALL - 0.55])
        cube([26.0, 5.0, 0.35]);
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
