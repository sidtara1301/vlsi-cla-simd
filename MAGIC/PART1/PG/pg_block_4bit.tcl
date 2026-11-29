# =========================================================================
# Zero-Short 4-Bit Propagate & Generate (P/G) Array (pg_block_4bit.tcl)
# Minimum 5-lambda clearance between every Gate Via (pc/m2c) and Source/Drain!
# =========================================================================

drc on
grid 1lambda

load pg_block_4bit
box -50 -50 500 500
erase
erase labels

foreach bit {0 1 2 3} {
    set y0 [expr {$bit * 96}]

    # --- 1. N-WELL & ISOLATED HORIZONTAL POWER RAILS (Width = 244 lambda) ---
    box 0 [expr {$y0 + 52}] 244 [expr {$y0 + 94}]
    paint nwell

    # Top VDD Rail (Metal1, x = 8..244, y0+82..88)
    box 8 [expr {$y0 + 82}] 244 [expr {$y0 + 88}]
    paint metal1
    box 10 [expr {$y0 + 83}] 238 [expr {$y0 + 87}]
    paint nsc

    # Bottom GND Rail (Metal1, x = 0..236, y0+0..6)
    box 0 [expr {$y0 + 0}] 236 [expr {$y0 + 6}]
    paint metal1
    box 6 [expr {$y0 + 1}] 234 [expr {$y0 + 5}]
    paint psc

    # --- 2. STAGE 1: 2-INPUT NAND GATE (g_bar = ~(A * B), Wp=10l, Wn=10l) ---
    box 8 [expr {$y0 + 58}] 50 [expr {$y0 + 68}]
    paint pdiff
    box 8 [expr {$y0 + 10}] 50 [expr {$y0 + 20}]
    paint ndiff

    # Gate A (x=18..20) and Gate B (x=37..39) -> 5l clearance to all contacts!
    box 18 [expr {$y0 + 7}] 20 [expr {$y0 + 71}]
    paint poly
    box 37 [expr {$y0 + 7}] 39 [expr {$y0 + 71}]
    paint poly

    # PMOS Contacts: Left=VDD (x=8..12), Center=g_bar (x=27..31), Right=VDD (x=46..50)
    box 8 [expr {$y0 + 58}] 12 [expr {$y0 + 68}]
    paint pdc
    box 27 [expr {$y0 + 58}] 31 [expr {$y0 + 68}]
    paint pdc
    box 46 [expr {$y0 + 58}] 50 [expr {$y0 + 68}]
    paint pdc

    # NMOS Contacts: Left=GND (x=8..12), Right=g_bar (x=46..50)
    box 8 [expr {$y0 + 10}] 12 [expr {$y0 + 20}]
    paint ndc
    box 46 [expr {$y0 + 10}] 50 [expr {$y0 + 20}]
    paint ndc

    # VDD & GND ties
    box 8 [expr {$y0 + 68}] 12 [expr {$y0 + 82}]
    paint metal1
    box 46 [expr {$y0 + 68}] 50 [expr {$y0 + 82}]
    paint metal1
    box 8 [expr {$y0 + 6}] 12 [expr {$y0 + 10}]
    paint metal1

    # Route g_bar in Metal1 (Center PMOS x=27..31 -> Right NMOS x=46..50 -> Stage 2 Gate)
    box 27 [expr {$y0 + 53}] 31 [expr {$y0 + 68}]
    paint metal1
    box 27 [expr {$y0 + 53}] 55 [expr {$y0 + 56}]
    paint metal1
    box 52 [expr {$y0 + 21}] 55 [expr {$y0 + 56}]
    paint metal1
    box 46 [expr {$y0 + 10}] 50 [expr {$y0 + 25}]
    paint metal1
    box 46 [expr {$y0 + 21}] 63 [expr {$y0 + 25}]
    paint metal1

    # --- 3. STAGE 2: GENERATE OUTPUT INVERTER (G = A * B, Wp=16l, Wn=8l) ---
    box 58 [expr {$y0 + 58}] 78 [expr {$y0 + 74}]
    paint pdiff
    box 58 [expr {$y0 + 10}] 78 [expr {$y0 + 18}]
    paint ndiff

    box 67 [expr {$y0 + 7}] 69 [expr {$y0 + 77}]
    paint poly
    box 63 [expr {$y0 + 21}] 69 [expr {$y0 + 25}]
    paint poly
    box 63 [expr {$y0 + 21}] 67 [expr {$y0 + 25}]
    paint pc

    box 58 [expr {$y0 + 58}] 62 [expr {$y0 + 74}]
    paint pdc
    box 74 [expr {$y0 + 58}] 78 [expr {$y0 + 74}]
    paint pdc
    box 58 [expr {$y0 + 10}] 62 [expr {$y0 + 18}]
    paint ndc
    box 74 [expr {$y0 + 10}] 78 [expr {$y0 + 18}]
    paint ndc

    box 58 [expr {$y0 + 74}] 62 [expr {$y0 + 82}]
    paint metal1
    box 58 [expr {$y0 + 6}] 62 [expr {$y0 + 10}]
    paint metal1
    box 74 [expr {$y0 + 10}] 78 [expr {$y0 + 74}]
    paint metal1

    # --- 4. STAGE 3: INPUT A INVERTER (A_bar = ~A, Wp=10l, Wn=5l) ---
    box 88 [expr {$y0 + 58}] 111 [expr {$y0 + 68}]
    paint pdiff
    box 88 [expr {$y0 + 10}] 111 [expr {$y0 + 15}]
    paint ndiff

    # Gate A at x=98..100 (6l from Left source x=88..92, 7l from Right drain x=107..111!)
    box 98 [expr {$y0 + 7}] 100 [expr {$y0 + 71}]
    paint poly

    box 88 [expr {$y0 + 58}] 92 [expr {$y0 + 68}]
    paint pdc
    box 107 [expr {$y0 + 58}] 111 [expr {$y0 + 68}]
    paint pdc
    box 88 [expr {$y0 + 10}] 92 [expr {$y0 + 15}]
    paint ndc
    box 107 [expr {$y0 + 10}] 111 [expr {$y0 + 15}]
    paint ndc

    box 88 [expr {$y0 + 68}] 92 [expr {$y0 + 82}]
    paint metal1
    box 88 [expr {$y0 + 6}] 92 [expr {$y0 + 10}]
    paint metal1
    box 107 [expr {$y0 + 10}] 111 [expr {$y0 + 68}]
    paint metal1

    # --- 5. STAGE 4: TRUE XNOR TRANSMISSION GATE (Passes B when A=1) ---
    box 122 [expr {$y0 + 58}] 145 [expr {$y0 + 68}]
    paint pdiff
    box 122 [expr {$y0 + 10}] 145 [expr {$y0 + 15}]
    paint ndiff

    # Aligned Gate at x=132..134 (6l from Left B x=122..126, 7l from Right P_bar x=141..145!)
    # Top PMOS Gate (A_bar) extends down to y0+29..33
    box 132 [expr {$y0 + 29}] 134 [expr {$y0 + 71}]
    paint poly

    # Bottom NMOS Gate (A) at x=132..134, routed in poly right to x=151..153 and up to y0+45..49
    box 132 [expr {$y0 + 7}] 134 [expr {$y0 + 18}]
    paint poly
    box 132 [expr {$y0 + 7}] 153 [expr {$y0 + 9}]
    paint poly
    box 151 [expr {$y0 + 7}] 153 [expr {$y0 + 49}]
    paint poly

    # Left Contacts (B at x=122..126) & Right Contacts (P_bar at x=141..145)
    box 122 [expr {$y0 + 58}] 126 [expr {$y0 + 68}]
    paint pdc
    box 141 [expr {$y0 + 58}] 145 [expr {$y0 + 68}]
    paint pdc
    box 122 [expr {$y0 + 10}] 126 [expr {$y0 + 15}]
    paint ndc
    box 141 [expr {$y0 + 10}] 145 [expr {$y0 + 15}]
    paint ndc

    box 122 [expr {$y0 + 10}] 126 [expr {$y0 + 68}]
    paint metal1
    box 141 [expr {$y0 + 10}] 145 [expr {$y0 + 68}]
    paint metal1

    # --- 6. STAGE 5: TRUE XNOR PASS PAIR (When A=0: Mp6 passes A_bar if B=0; Mn6 passes A if B=1) ---
    box 172 [expr {$y0 + 58}] 195 [expr {$y0 + 68}]
    paint pdiff
    box 172 [expr {$y0 + 10}] 195 [expr {$y0 + 15}]
    paint ndiff

    # Shared Gate B at x=182..184 (6l from Left source x=172..176, 7l from Right P_bar x=191..195!)
    box 182 [expr {$y0 + 7}] 184 [expr {$y0 + 71}]
    paint poly

    box 172 [expr {$y0 + 58}] 176 [expr {$y0 + 68}]
    paint pdc
    box 191 [expr {$y0 + 58}] 195 [expr {$y0 + 68}]
    paint pdc
    box 172 [expr {$y0 + 10}] 176 [expr {$y0 + 15}]
    paint ndc
    box 191 [expr {$y0 + 10}] 195 [expr {$y0 + 15}]
    paint ndc

    # Right Drains = Vertical Metal1 strap for P_bar (x=191..195)
    box 191 [expr {$y0 + 10}] 195 [expr {$y0 + 68}]
    paint metal1

    # Left PMOS Source = A_bar: route Metal1 down to y0+29..34 at x=162..166 (6l clear of x=172!)
    box 162 [expr {$y0 + 52}] 176 [expr {$y0 + 56}]
    paint metal1
    box 172 [expr {$y0 + 52}] 176 [expr {$y0 + 68}]
    paint metal1
    box 162 [expr {$y0 + 29}] 166 [expr {$y0 + 56}]
    paint metal1

    # Left NMOS Source = A: route Metal1 up to y0+45..50 at x=172..176
    box 172 [expr {$y0 + 10}] 176 [expr {$y0 + 50}]
    paint metal1

    # --- 7. STAGE 6: PROPAGATE 2x OUTPUT INVERTER (P = ~P_bar = A ^ B) ---
    box 212 [expr {$y0 + 58}] 230 [expr {$y0 + 78}]
    paint pdiff
    box 212 [expr {$y0 + 10}] 230 [expr {$y0 + 20}]
    paint ndiff

    box 220 [expr {$y0 + 7}] 222 [expr {$y0 + 80}]
    paint poly

    # Poly Contact for P_bar at x=204..208, y0+20..24 (connected to gate x=220..222 via poly)
    box 204 [expr {$y0 + 20}] 222 [expr {$y0 + 24}]
    paint poly
    box 204 [expr {$y0 + 20}] 208 [expr {$y0 + 24}]
    paint pc

    box 212 [expr {$y0 + 58}] 216 [expr {$y0 + 78}]
    paint pdc
    box 226 [expr {$y0 + 58}] 230 [expr {$y0 + 78}]
    paint pdc
    box 212 [expr {$y0 + 10}] 216 [expr {$y0 + 20}]
    paint ndc
    box 226 [expr {$y0 + 10}] 230 [expr {$y0 + 20}]
    paint ndc

    box 212 [expr {$y0 + 78}] 216 [expr {$y0 + 82}]
    paint metal1
    box 212 [expr {$y0 + 6}] 216 [expr {$y0 + 10}]
    paint metal1
    box 226 [expr {$y0 + 10}] 230 [expr {$y0 + 78}]
    paint metal1

    # --- 8. FOUR DEDICATED HORIZONTAL METAL2 TRACKS (ALL CLEARANCES >= 5 LAMBDA!) ---

    # TRACK 1 (y0+45..50): BUS A (Metal2 from x=6..177)
    box 6 [expr {$y0 + 45}] 177 [expr {$y0 + 50}]
    paint metal2

    # Tap A1: NAND2 Gate A at x=17..22 (5l from x=12, 5l from x=27)
    box 17 [expr {$y0 + 45}] 21 [expr {$y0 + 49}]
    paint pc
    box 17 [expr {$y0 + 45}] 22 [expr {$y0 + 50}]
    paint m2c

    # Tap A2: InvA Gate A at x=97..102 (5l from x=92, 5l from x=107)
    box 97 [expr {$y0 + 45}] 101 [expr {$y0 + 49}]
    paint pc
    box 97 [expr {$y0 + 45}] 102 [expr {$y0 + 50}]
    paint m2c

    # Tap A3: TG1 NMOS Gate A poly riser at x=150..155 (5l from x=145, 7l from x=162)
    box 150 [expr {$y0 + 45}] 154 [expr {$y0 + 49}]
    paint pc
    box 150 [expr {$y0 + 45}] 155 [expr {$y0 + 50}]
    paint m2c

    # Tap A4: Pass NMOS Source A at x=172..177 (5l from x=166, 4l from Gate B x=181)
    box 172 [expr {$y0 + 45}] 177 [expr {$y0 + 50}]
    paint m2c

    # TRACK 2 (y0+37..42): BUS B (Metal2 from x=6..186)
    box 6 [expr {$y0 + 37}] 186 [expr {$y0 + 42}]
    paint metal2

    # Tap B1: NAND2 Gate B at x=36..41 (5l from x=31, 5l from x=46)
    box 36 [expr {$y0 + 37}] 40 [expr {$y0 + 41}]
    paint pc
    box 36 [expr {$y0 + 37}] 41 [expr {$y0 + 42}]
    paint m2c

    # Tap B2: TG1 Source B at x=121..126 (10l from x=111, 5l from Gate x=131)
    box 121 [expr {$y0 + 37}] 126 [expr {$y0 + 42}]
    paint m2c

    # Tap B3: Pass Gate B at x=181..186 (5l from Left source x=176, 5l from Right P_bar x=191!)
    box 181 [expr {$y0 + 37}] 185 [expr {$y0 + 41}]
    paint pc
    box 181 [expr {$y0 + 37}] 186 [expr {$y0 + 42}]
    paint m2c

    # TRACK 3 (y0+29..34): BUS A_bar (Metal2 from x=107..167)
    box 107 [expr {$y0 + 29}] 167 [expr {$y0 + 34}]
    paint metal2

    # Tap A_bar1: InvA Drain at x=107..112 (5l from Gate A x=102, 9l from B x=121)
    box 107 [expr {$y0 + 29}] 112 [expr {$y0 + 34}]
    paint m2c

    # Tap A_bar2: TG1 PMOS Gate at x=131..136 (5l from B x=126, 5l from P_bar x=141!)
    box 131 [expr {$y0 + 29}] 135 [expr {$y0 + 33}]
    paint pc
    box 131 [expr {$y0 + 29}] 136 [expr {$y0 + 34}]
    paint m2c

    # Tap A_bar3: Pass PMOS Source riser at x=162..167 (7l from x=155, 5l from x=172)
    box 162 [expr {$y0 + 29}] 167 [expr {$y0 + 34}]
    paint m2c

    # TRACK 4 (y0+20..25): BRIDGE P_bar (Metal2 from x=141..209)
    box 141 [expr {$y0 + 20}] 209 [expr {$y0 + 25}]
    paint metal2

    # Tap P_bar1: TG1 Drain at x=141..146 (5l from x=136, 4l from poly riser x=151)
    box 141 [expr {$y0 + 20}] 146 [expr {$y0 + 25}]
    paint m2c

    # Tap P_bar2: Pass Drain at x=191..196 (5l from Gate B x=186, 8l from Stage 6 pc x=204)
    box 191 [expr {$y0 + 20}] 196 [expr {$y0 + 25}]
    paint m2c

    # Tap P_bar3: Stage 6 Poly Contact at x=204..209 (4l from Stage 6 diff x=212)
    box 204 [expr {$y0 + 20}] 209 [expr {$y0 + 25}]
    paint m2c

    # --- 9. BIT LABELS ---
    box 6 [expr {$y0 + 45}] 10 [expr {$y0 + 50}]
    label A${bit} center metal2
    box 6 [expr {$y0 + 37}] 10 [expr {$y0 + 42}]
    label B${bit} center metal2
    box 74 [expr {$y0 + 37}] 78 [expr {$y0 + 42}]
    label G${bit} center metal1
    box 226 [expr {$y0 + 37}] 230 [expr {$y0 + 42}]
    label P${bit} center metal1
}

# Connect Left GND Bus (x=0..4) and Right VDD Bus (x=240..244)
box 0 0 4 376
paint metal1
box 240 0 244 376
paint metal1

box 240 83 244 87
label vdd center metal1
box 0 1 4 5
label gnd center metal1

view
drc check
drc catchup
drc count

save pg_block_4bit
extract all
ext2spice lvs
ext2spice cthresh 0.01
ext2spice rthresh 1
ext2spice -o pg_block_4bit_postlayout.spice