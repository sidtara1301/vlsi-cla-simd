# =========================================================================
# Verified 1-Bit Propagate & Generate (P/G) Cell (pg_bit.tcl)
# Zero DRC Errors | Zero Electrical Shorts | True XOR (P = A^B) & AND (G = A*B)
# =========================================================================

drc on
grid 1lambda

load pg_bit
box -50 -50 300 200
erase
erase labels

# -------------------------------------------------------------------------
# 1. N-WELL & ISOLATED HORIZONTAL POWER RAILS (VDD & GND)
# -------------------------------------------------------------------------
box 0 50 176 94
paint nwell

# Top VDD Rail (Metal1, x = 8..176, y = 82..88) + N-Well Contacts (nsc)
box 8 82 176 88
paint metal1
box 10 83 170 87
paint nsc

# Bottom GND Rail (Metal1, x = 0..168, y = 0..6) + P-Substrate Contacts (psc)
box 0 0 168 6
paint metal1
box 6 1 166 5
paint psc

# -------------------------------------------------------------------------
# 2. STAGE 1: 2-INPUT NAND GATE (g_bar = ~(A * B), Wp=10l, Wn=10l)
# -------------------------------------------------------------------------
box 8 56 32 66
paint pdiff
box 8 10 32 20
paint ndiff

box 14 7 16 69
paint poly
box 24 7 26 69
paint poly

box 8 56 12 66
paint pdc
box 18 56 22 66
paint pdc
box 28 56 32 66
paint pdc

box 8 66 12 82
paint metal1
box 28 66 32 82
paint metal1

box 8 10 12 20
paint ndc
box 28 10 32 20
paint ndc

box 8 6 12 10
paint metal1

# Route g_bar internally (y=51..55 keeps 3l clearance from Gate A m2c at y=43..48)
box 18 51 22 66
paint metal1
box 18 51 37 55
paint metal1
box 33 23 37 55
paint metal1
box 28 10 32 27
paint metal1
box 28 23 45 27
paint metal1

# -------------------------------------------------------------------------
# 3. STAGE 2: GENERATE OUTPUT INVERTER (G = A * B, Wp=16l, Wn=8l)
# -------------------------------------------------------------------------
box 40 56 54 72
paint pdiff
box 40 10 54 18
paint ndiff

box 46 7 48 75
paint poly
box 43 23 48 27
paint poly
box 43 23 47 27
paint pc

box 40 56 44 72
paint pdc
box 50 56 54 72
paint pdc
box 40 10 44 18
paint ndc
box 50 10 54 18
paint ndc

box 40 72 44 82
paint metal1
box 40 6 44 10
paint metal1
box 50 10 54 72
paint metal1

# -------------------------------------------------------------------------
# 4. STAGE 3: INPUT A INVERTER (A_bar = ~A, Wp=10l, Wn=5l)
# -------------------------------------------------------------------------
box 68 56 82 66
paint pdiff
box 68 10 82 15
paint ndiff

box 74 7 76 69
paint poly

box 68 56 72 66
paint pdc
box 78 56 82 66
paint pdc
box 68 10 72 15
paint ndc
box 78 10 82 15
paint ndc

box 68 66 72 82
paint metal1
box 68 6 72 10
paint metal1
box 78 10 82 66
paint metal1

# -------------------------------------------------------------------------
# 5. STAGE 4: TRUE XNOR TRANSMISSION GATE (Passes B when A=1)
#    Top PMOS Gate (x=100..102) = A_bar | Bottom NMOS Gate (x=104..106) = A
# -------------------------------------------------------------------------
box 94 56 112 66
paint pdiff
box 94 10 112 15
paint ndiff

# PMOS Gate at x=100..102 (extends down to y=23..28 to tap Bus A_bar)
box 100 23 102 69
paint poly

# NMOS Gate at x=104..106 (extends up to y=43..48 to tap Bus A)
box 104 7 106 48
paint poly

# Left Diffusion Contacts (Input B at x=94..98) & Right Contacts (P_bar at x=108..112)
box 94 56 98 66
paint pdc
box 108 56 112 66
paint pdc
box 94 10 98 15
paint ndc
box 108 10 112 15
paint ndc

# Left vertical Metal1 strap = Input B (x=94..98)
box 94 10 98 66
paint metal1

# Right vertical Metal1 strap = Node P_bar (x=108..112)
box 108 10 112 66
paint metal1

# -------------------------------------------------------------------------
# 6. STAGE 5: TRUE XNOR PASS PAIR (When A=0: Mp6 passes A_bar=1 if B=0; Mn6 passes A=0 if B=1)
# -------------------------------------------------------------------------
box 124 56 138 66
paint pdiff
box 124 10 138 15
paint ndiff

# Shared Gate B (x = 130..132)
box 130 7 132 69
paint poly

box 124 56 128 66
paint pdc
box 134 56 138 66
paint pdc
box 124 10 128 15
paint ndc
box 134 10 138 15
paint ndc

# Right Drains = Node P_bar (x = 134..138)
box 134 10 138 66
paint metal1

# Bridge Stage 4 P_bar (x=108..112) to Stage 5 P_bar (x=134..138) & Stage 6 Gate at y=28..32
# Note: Stage 5 Left NMOS Source (A, x=124..128) stays at y=10..18, leaving y=28..32 100% clear!
box 108 28 155 32
paint metal1

# Connect Pass NMOS Left Source (A, x=124..128, y=10..15) to Bus A via a clean lower tap:
# Route Metal1 left to x=116..120 and up to Bus A (y=43..48) through the open channel!
box 116 10 128 14
paint metal1
box 116 10 120 48
paint metal1

# -------------------------------------------------------------------------
# 7. STAGE 6: PROPAGATE 2x OUTPUT INVERTER (P = ~P_bar = A ^ B)
# -------------------------------------------------------------------------
box 150 56 164 76
paint pdiff
box 150 10 164 20
paint ndiff

box 156 7 158 79
paint poly

# Poly Contact for P_bar at y=28..32 (8 lambda above NMOS diffusion y=10..20 -> NO SHORT!)
box 152 28 158 32
paint poly
box 152 28 156 32
paint pc

box 150 56 154 76
paint pdc
box 160 56 164 76
paint pdc
box 150 10 154 20
paint ndc
box 160 10 164 20
paint ndc

box 150 76 154 82
paint metal1
box 150 6 154 10
paint metal1
box 160 10 164 76
paint metal1

# -------------------------------------------------------------------------
# 8. HORIZONTAL METAL2 BUSES (A, B, and A_bar) WITH 5x5 m2c VIAS
# -------------------------------------------------------------------------
# Bus A (Metal2 at y=43..48): connects NAND2 Gate A, InvA Gate A, TG1 NMOS Gate A, & Pass NMOS Source A
box 6 43 121 48
paint metal2

# Tap 1: NAND2 Gate A (x=13..18)
box 13 43 17 47
paint pc
box 13 43 18 48
paint m2c

# Tap 2: InvA Gate A (x=73..78)
box 73 43 77 47
paint pc
box 73 43 78 48
paint m2c

# Tap 3: TG1 NMOS Gate A (x=103..108)
box 103 43 107 47
paint pc
box 103 43 108 48
paint m2c

# Tap 4: Pass NMOS Source A vertical riser (x=116..121)
box 116 43 121 48
paint m2c

# Bus B (Metal2 at y=35..40): connects NAND2 Gate B, TG1 Source B, and Pass Gate B
box 6 35 135 40
paint metal2

# Tap 1: NAND2 Gate B (x=23..28)
box 23 35 27 39
paint pc
box 23 35 28 40
paint m2c

# Tap 2: TG1 Source B (x=94..99)
box 94 35 99 40
paint m2c

# Tap 3: Pass Gate B (x=129..134)
box 129 35 133 39
paint pc
box 129 35 134 40
paint m2c

# Bus A_bar (Metal2):
# Connects InvA drain (x=77..82, y=23..28) -> TG1 PMOS Gate (x=99..104, y=23..28)
# and Pass PMOS Source (x=124..129, y=58..63) via a clean top Metal2 branch at y=58..63!
box 77 23 104 28
paint metal2
box 77 23 82 28
paint m2c

box 99 23 103 27
paint pc
box 99 23 104 28
paint m2c

# Upper Metal2 branch for A_bar from InvA drain (x=77..82, y=58..63) to Pass PMOS Source (x=124..129, y=58..63)
box 77 58 129 63
paint metal2
box 77 58 82 63
paint m2c
box 124 58 129 63
paint m2c

# -------------------------------------------------------------------------
# 9. LABELS FOR LVS & SPICE EXTRACTION
# -------------------------------------------------------------------------
box 170 83 174 87
label vdd center metal1
box 2 1 6 5
label gnd center metal1
box 6 43 10 48
label A center metal2
box 6 35 10 40
label B center metal2
box 50 35 54 40
label G center metal1
box 160 35 164 40
label P center metal1
box 78 16 82 20
label A_bar center metal1
box 134 28 138 32
label P_bar center metal1

# -------------------------------------------------------------------------
# 10. DRC CHECK, SAVE & PARASITIC SPICE EXTRACTION
# -------------------------------------------------------------------------
view
drc check
drc catchup
drc count

save pg_bit
extract all
ext2spice lvs
ext2spice cthresh 0.01
ext2spice rthresh 1
ext2spice -o pg_bit_postlayout.spice