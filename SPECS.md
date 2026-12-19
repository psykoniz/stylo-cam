# Specs actuelles — Stylo Cam A3+ v3

| Élément | Choix retenu |
|---|---|
| Stylo | Rond classique, Ø 16,2 → 14,8 mm, 155,5 mm, USB-C caché derrière bague chrome, bouton SW1 discret |
| PCB | 4 couches, 1,0 mm, 93,2 × 9,0/10,5 mm, 100 % routé, ERC/DRC = 0 |
| MCU | ESP32-S3-PICO-1-N8R8 (C7545129), BLE 5 vers Radxa puis Tailscale vers PC/IA |
| Caméra | OV5640 AF, nappe 78 mm, 24 pins (AliExpress 1005007298394579) |
| Batterie | LiPo 401030 (4×10×32 mm, 130 mAh, PCM) Amazon FR B0CLR34DFG. Logement prévu pour 2 en série bout à bout. |
| Charge | TP4054, R3 = 10 kΩ, soit 100 mA (~0,77C) |
| Alternatives étudiées | 401240 (introuvable en FR), BetaFPV 300 mAh 67,3×11,8×6,1 mm (stylo Ø 18,2 mm) |
| Fab | electronique/A3/fabrication : Gerbers 4L, BOM, CPL |
| Devis | Surcoût dû au setup PCBA Standard (ESP32-S3 Standard Only sur JLCPCB), pièces Extended et livraison. QMI8658C hors stock chez JLCPCB, peut passer en DNP. |
| Coupons | Seeed -50 \$ PCBA nouveau client, JLCPCB 20 \$/15 \$, PCBWay 5 \$, NextPCB Rev 0 / Accelerator |
