# =========================================================================
# Revised 4-Bit Sum Block Layout (sum_block_4bit.tcl)
# Fixes the 1-lambda white DRC band above m2c vias by using full 5x5 m2c
# and 5-lambda-tall Metal2 tracks with 4-lambda inter-track spacing!
# =========================================================================

drc on
grid 1lambda

load sum_block_4bit
box -50 -50 400 500
erase
erase labels

foreach bit {0 1 2 3} {
    set y0 [expr {$bit * 96}]

    # --- 1. N-WELL & ISOLATED HORIZONTAL POWER RAILS (Width = 164 lambda) ---
    box 0 [expr {$y0 + 54}] 164 [expr {$y0 + 94}]
    paint nwell

    # Top VDD Rail (Metal1, x = 8..164, y0+82..88)
    box 8 [expr {$y0 + 82}] 164 [expr {$y0 + 88}]
    paint metal1
    box 10 [expr {$y0 + 83}] 158 [expr {$y0 + 87}]
    paint nsc

    # Bottom GND Rail (Metal1, x = 0..156, y0+0..6)
    box 0 [expr {$y0 + 0}] 156 [expr {$y0 + 6}]
    paint metal1
    box 6 [expr {$y0 + 1}] 154 [expr {$y0 + 5}]
    paint psc

    # --- 2. STAGE 1: INPUT P_i INVERTER (P_bar = ~P_i, Wp=10l, Wn=5l) ---
    box 8 [expr {$y0 + 60}] 31 [expr {$y0 + 70}]
    paint pdiff
    box 8 [expr {$y0 + 10}] 31 [expr {$y0 + 15}]
    paint ndiff

    box 18 [expr {$y0 + 7}] 20 [expr {$y0 + 73}]
    paint poly

    box 8 [expr {$y0 + 60}] 12 [expr {$y0 + 70}]
    paint pdc
    box 27 [expr {$y0 + 60}] 31 [expr {$y0 + 70}]
    paint pdc
    box 8 [expr {$y0 + 10}] 12 [expr {$y0 + 15}]
    paint ndc
    box 27 [expr {$y0 + 10}] 31 [expr {$y0 + 15}]
    paint ndc

    box 8 [expr {$y0 + 70}] 12 [expr {$y0 + 82}]
    paint metal1
    box 8 [expr {$y0 + 6}] 12 [expr {$y0 + 10}]
    paint metal1
    box 27 [expr {$y0 + 10}] 31 [expr {$y0 + 70}]
    paint metal1

    # --- 3. STAGE 2: TRUE XNOR TRANSMISSION GATE (Passes C_i when P_i = 1) ---
    box 42 [expr {$y0 + 60}] 65 [expr {$y0 + 70}]
    paint pdiff
    box 42 [expr {$y0 + 10}] 65 [expr {$y0 + 15}]
    paint ndiff

    # Top PMOS Gate (P_bar) at x=52..54, extending down to Track 3 (y0+29..34)
    box 52 [expr {$y0 + 29}] 54 [expr {$y0 + 73}]
    paint poly

    # Bottom NMOS Gate (P_i) at x=52..54, routed right in poly to x=71..73 and up to Track 1 (y0+47..52)
    box 52 [expr {$y0 + 7}] 54 [expr {$y0 + 18}]
    paint poly
    box 52 [expr {$y0 + 7}] 73 [expr {$y0 + 9}]
    paint poly
    box 71 [expr {$y0 + 7}] 73 [expr {$y0 + 52}]
    paint poly

    box 42 [expr {$y0 + 60}] 46 [expr {$y0 + 70}]
    paint pdc
    box 61 [expr {$y0 + 60}] 65 [expr {$y0 + 70}]
    paint pdc
    box 42 [expr {$y0 + 10}] 46 [expr {$y0 + 15}]
    paint ndc
    box 61 [expr {$y0 + 10}] 65 [expr {$y0 + 15}]
    paint ndc

    box 42 [expr {$y0 + 10}] 46 [expr {$y0 + 70}]
    paint metal1
    box 61 [expr {$y0 + 10}] 65 [expr {$y0 + 70}]
    paint metal1

    # --- 4. STAGE 3: TRUE XNOR PASS PAIR (When P_i=0: Mp passes P_bar=1 if C_i=0; Mn passes P_i=0 if C_i=1) ---
    box 92 [expr {$y0 + 60}] 115 [expr {$y0 + 70}]
    paint pdiff
    box 92 [expr {$y0 + 10}] 115 [expr {$y0 + 15}]
    paint ndiff

    box 102 [expr {$y0 + 7}] 104 [expr {$y0 + 73}]
    paint poly

    box 92 [expr {$y0 + 60}] 96 [expr {$y0 + 70}]
    paint pdc
    box 111 [expr {$y0 + 60}] 115 [expr {$y0 + 70}]
    paint pdc
    box 92 [expr {$y0 + 10}] 96 [expr {$y0 + 15}]
    paint ndc
    box 111 [expr {$y0 + 10}] 115 [expr {$y0 + 15}]
    paint ndc

    box 111 [expr {$y0 + 10}] 115 [expr {$y0 + 70}]
    paint metal1

    # Left PMOS Source = P_bar: jog left at y0+60..64 to x=82..86 and drop to Track 3 (y0+29..34)
    box 82 [expr {$y0 + 60}] 96 [expr {$y0 + 64}]
    paint metal1
    box 82 [expr {$y0 + 29}] 86 [expr {$y0 + 64}]
    paint metal1

    # Left NMOS Source = P_i: route Metal1 up to Track 1 (y0+47..52) at x=92..96
    box 92 [expr {$y0 + 10}] 96 [expr {$y0 + 52}]
    paint metal1

    # --- 5. STAGE 4: SUM 2x OUTPUT INVERTER (S_i = ~S_bar = P_i ^ C_i, Wp=16l, Wn=8l) ---
    box 132 [expr {$y0 + 60}] 150 [expr {$y0 + 76}]
    paint pdiff
    box 132 [expr {$y0 + 10}] 150 [expr {$y0 + 17}]
    paint ndiff

    box 140 [expr {$y0 + 7}] 142 [expr {$y0 + 79}]
    paint poly

    # Poly Contact for S_bar at x=124..128, y0+20..24 (3l above NMOS diff y0+17 -> ZERO DRC!)
    box 124 [expr {$y0 + 20}] 142 [expr {$y0 + 24}]
    paint poly
    box 124 [expr {$y0 + 20}] 128 [expr {$y0 + 24}]
    paint pc

    box 132 [expr {$y0 + 60}] 136 [expr {$y0 + 76}]
    paint pdc
    box 146 [expr {$y0 + 60}] 150 [expr {$y0 + 76}]
    paint pdc
    box 132 [expr {$y0 + 10}] 136 [expr {$y0 + 17}]
    paint ndc
    box 146 [expr {$y0 + 10}] 150 [expr {$y0 + 17}]
    paint ndc

    box 132 [expr {$y0 + 76}] 136 [expr {$y0 + 82}]
    paint metal1
    box 132 [expr {$y0 + 6}] 136 [expr {$y0 + 10}]
    paint metal1
    box 146 [expr {$y0 + 10}] 150 [expr {$y0 + 76}]
    paint metal1

    # --- 6. FOUR 5-LAMBDA-TALL HORIZONTAL METAL2 TRACKS WITH 5x5 m2c VIAS (4l SPACING!) ---

    # TRACK 1 (y0+47..52): BUS P_i (5l tall, Metal2 from x=6..97)
    box 6 [expr {$y0 + 47}] 97 [expr {$y0 + 52}]
    paint metal2

    box 17 [expr {$y0 + 47}] 21 [expr {$y0 + 51}]
    paint pc
    box 17 [expr {$y0 + 47}] 22 [expr {$y0 + 52}]
    paint m2c

    box 70 [expr {$y0 + 47}] 74 [expr {$y0 + 51}]
    paint pc
    box 70 [expr {$y0 + 47}] 75 [expr {$y0 + 52}]
    paint m2c

    box 92 [expr {$y0 + 47}] 97 [expr {$y0 + 52}]
    paint m2c

    # TRACK 2 (y0+38..43): BUS C_i (5l tall, 4l below Track 1!)
    box 6 [expr {$y0 + 38}] 106 [expr {$y0 + 43}]
    paint metal2

    box 41 [expr {$y0 + 38}] 46 [expr {$y0 + 43}]
    paint m2c

    box 101 [expr {$y0 + 38}] 105 [expr {$y0 + 42}]
    paint pc
    box 101 [expr {$y0 + 38}] 106 [expr {$y0 + 43}]
    paint m2c

    # TRACK 3 (y0+29..34): BUS P_bar (5l tall, 4l below Track 2!)
    box 27 [expr {$y0 + 29}] 87 [expr {$y0 + 34}]
    paint metal2

    box 27 [expr {$y0 + 29}] 32 [expr {$y0 + 34}]
    paint m2c

    box 51 [expr {$y0 + 29}] 55 [expr {$y0 + 33}]
    paint pc
    box 51 [expr {$y0 + 29}] 56 [expr {$y0 + 34}]
    paint m2c

    box 82 [expr {$y0 + 29}] 87 [expr {$y0 + 34}]
    paint m2c

    # TRACK 4 (y0+20..25): BRIDGE S_bar (5l tall, 4l below Track 3!)
    box 61 [expr {$y0 + 20}] 129 [expr {$y0 + 25}]
    paint metal2

    box 61 [expr {$y0 + 20}] 66 [expr {$y0 + 25}]
    paint m2c

    box 111 [expr {$y0 + 20}] 116 [expr {$y0 + 25}]
    paint m2c

    box 124 [expr {$y0 + 20}] 129 [expr {$y0 + 25}]
    paint m2c

    # --- 7. BIT LABELS ---
    box 6 [expr {$y0 + 47}] 10 [expr {$y0 + 52}]
    label P${bit} center metal2
    box 6 [expr {$y0 + 38}] 10 [expr {$y0 + 43}]
    label C${bit} center metal2
    box 146 [expr {$y0 + 38}] 150 [expr {$y0 + 43}]
    label S${bit} center metal1
}

# Connect Left GND Bus (x=0..4) and Right VDD Bus (x=160..164)
box 0 0 4 376
paint metal1
box 160 0 164 376
paint metal1

box 160 83 164 87
label vdd center metal1
box 0 1 4 5
label gnd center metal1

view
drc check
drc catchup
drc count

save sum_block_4bit
extract all
ext2spice lvs
ext2spice cthresh 0.01
ext2spice rthresh 1
ext2spice -o sum_block_4bit_postlayout.spice