# =========================================================================
# Standalone Speed-Optimized Positive-Edge TSPC DFF (tspc_dff.tcl)
# - Zero DRC Violations (5x5 m2c vias, 5l Metal2 tracks, clean poly spacing)
# - Speed-Optimized Sizing:
#     Stage 1: Wp = 10l, Wn = 10l
#     Stage 2: Wp = 10l, Wn = 10l
#     Stage 3: Wp = 16l, Wn = 7l
#     Stage 4: Wp = 16l, Wn = 7l (Output Q Inverter)
# - Includes all standalone port & internal node labels:
#     vdd, gnd, CLK, D, X, Y, QB, Q
# =========================================================================

drc on
grid 1lambda

load tspc_dff
box -50 -50 300 150
erase
erase labels

set x0 0
set y0 0
set w  204

# 1. N-Well (y = 54..94 -> 6l enclosure around y=60..76 PMOS)
box $x0 [expr {$y0 + 54}] [expr {$x0 + $w}] [expr {$y0 + 94}]
paint nwell

# 2. VDD & GND Rails with Continuous Substrate/Well Taps
box [expr {$x0 + 8}] [expr {$y0 + 82}] [expr {$x0 + $w}] [expr {$y0 + 88}]
paint metal1
box [expr {$x0 + 10}] [expr {$y0 + 83}] [expr {$x0 + $w - 6}] [expr {$y0 + 87}]
paint nsc

box $x0 [expr {$y0 + 0}] [expr {$x0 + $w - 8}] [expr {$y0 + 6}]
paint metal1
box [expr {$x0 + 6}] [expr {$y0 + 1}] [expr {$x0 + $w - 10}] [expr {$y0 + 5}]
paint psc

# -------------------------------------------------------------------------
# Stage 1: Input Dynamic Inverter (D -> X), Wp = 10l, Boosted Wn = 10l
# -------------------------------------------------------------------------
box [expr {$x0 + 8}] [expr {$y0 + 60}] [expr {$x0 + 50}] [expr {$y0 + 70}]
paint pdiff
box [expr {$x0 + 8}] [expr {$y0 + 10}] [expr {$x0 + 31}] [expr {$y0 + 20}]
paint ndiff

box [expr {$x0 + 18}] [expr {$y0 + 7}] [expr {$x0 + 20}] [expr {$y0 + 73}]
paint poly
box [expr {$x0 + 37}] [expr {$y0 + 38}] [expr {$x0 + 39}] [expr {$y0 + 73}]
paint poly

box [expr {$x0 + 8}] [expr {$y0 + 60}] [expr {$x0 + 12}] [expr {$y0 + 70}]
paint pdc
box [expr {$x0 + 8}] [expr {$y0 + 70}] [expr {$x0 + 12}] [expr {$y0 + 82}]
paint metal1

box [expr {$x0 + 8}] [expr {$y0 + 10}] [expr {$x0 + 12}] [expr {$y0 + 20}]
paint ndc
box [expr {$x0 + 8}] [expr {$y0 + 6}] [expr {$x0 + 12}] [expr {$y0 + 10}]
paint metal1

box [expr {$x0 + 27}] [expr {$y0 + 10}] [expr {$x0 + 31}] [expr {$y0 + 20}]
paint ndc
box [expr {$x0 + 27}] [expr {$y0 + 10}] [expr {$x0 + 31}] [expr {$y0 + 34}]
paint metal1

box [expr {$x0 + 46}] [expr {$y0 + 60}] [expr {$x0 + 50}] [expr {$y0 + 70}]
paint pdc
box [expr {$x0 + 46}] [expr {$y0 + 29}] [expr {$x0 + 50}] [expr {$y0 + 70}]
paint metal1

# -------------------------------------------------------------------------
# Stage 2: Dynamic Precharge Stage (X -> Y), Wp = 10l, Boosted Wn = 10l
# -------------------------------------------------------------------------
box [expr {$x0 + 60}] [expr {$y0 + 60}] [expr {$x0 + 83}] [expr {$y0 + 70}]
paint pdiff
box [expr {$x0 + 60}] [expr {$y0 + 10}] [expr {$x0 + 102}] [expr {$y0 + 20}]
paint ndiff

box [expr {$x0 + 70}] [expr {$y0 + 7}] [expr {$x0 + 72}] [expr {$y0 + 73}]
paint poly
box [expr {$x0 + 89}] [expr {$y0 + 7}] [expr {$x0 + 91}] [expr {$y0 + 34}]
paint poly

box [expr {$x0 + 60}] [expr {$y0 + 60}] [expr {$x0 + 64}] [expr {$y0 + 70}]
paint pdc
box [expr {$x0 + 60}] [expr {$y0 + 70}] [expr {$x0 + 64}] [expr {$y0 + 82}]
paint metal1

box [expr {$x0 + 60}] [expr {$y0 + 10}] [expr {$x0 + 64}] [expr {$y0 + 20}]
paint ndc
box [expr {$x0 + 60}] [expr {$y0 + 6}] [expr {$x0 + 64}] [expr {$y0 + 10}]
paint metal1

box [expr {$x0 + 79}] [expr {$y0 + 60}] [expr {$x0 + 83}] [expr {$y0 + 70}]
paint pdc
box [expr {$x0 + 79}] [expr {$y0 + 47}] [expr {$x0 + 83}] [expr {$y0 + 70}]
paint metal1

box [expr {$x0 + 98}] [expr {$y0 + 10}] [expr {$x0 + 102}] [expr {$y0 + 20}]
paint ndc
box [expr {$x0 + 98}] [expr {$y0 + 10}] [expr {$x0 + 102}] [expr {$y0 + 52}]
paint metal1

# -------------------------------------------------------------------------
# Stage 3: Output Latch Stage (Y -> QB), Boosted Wp = 16l, Wn = 7l
# -------------------------------------------------------------------------
box [expr {$x0 + 112}] [expr {$y0 + 60}] [expr {$x0 + 135}] [expr {$y0 + 76}]
paint pdiff
box [expr {$x0 + 112}] [expr {$y0 + 10}] [expr {$x0 + 154}] [expr {$y0 + 17}]
paint ndiff

box [expr {$x0 + 122}] [expr {$y0 + 7}] [expr {$x0 + 124}] [expr {$y0 + 79}]
paint poly
box [expr {$x0 + 141}] [expr {$y0 + 7}] [expr {$x0 + 143}] [expr {$y0 + 43}]
paint poly

box [expr {$x0 + 112}] [expr {$y0 + 60}] [expr {$x0 + 116}] [expr {$y0 + 76}]
paint pdc
box [expr {$x0 + 112}] [expr {$y0 + 76}] [expr {$x0 + 116}] [expr {$y0 + 82}]
paint metal1

box [expr {$x0 + 112}] [expr {$y0 + 10}] [expr {$x0 + 116}] [expr {$y0 + 17}]
paint ndc
box [expr {$x0 + 112}] [expr {$y0 + 6}] [expr {$x0 + 116}] [expr {$y0 + 10}]
paint metal1

box [expr {$x0 + 131}] [expr {$y0 + 60}] [expr {$x0 + 135}] [expr {$y0 + 76}]
paint pdc
box [expr {$x0 + 131}] [expr {$y0 + 20}] [expr {$x0 + 135}] [expr {$y0 + 76}]
paint metal1

box [expr {$x0 + 150}] [expr {$y0 + 10}] [expr {$x0 + 154}] [expr {$y0 + 17}]
paint ndc
box [expr {$x0 + 150}] [expr {$y0 + 10}] [expr {$x0 + 154}] [expr {$y0 + 25}]
paint metal1

# -------------------------------------------------------------------------
# Stage 4: Output Inverter (QB -> Q), Wp = 16l, Wn = 7l
# -------------------------------------------------------------------------
box [expr {$x0 + 172}] [expr {$y0 + 60}] [expr {$x0 + 190}] [expr {$y0 + 76}]
paint pdiff
box [expr {$x0 + 172}] [expr {$y0 + 10}] [expr {$x0 + 190}] [expr {$y0 + 17}]
paint ndiff

box [expr {$x0 + 180}] [expr {$y0 + 7}] [expr {$x0 + 182}] [expr {$y0 + 79}]
paint poly
box [expr {$x0 + 164}] [expr {$y0 + 20}] [expr {$x0 + 182}] [expr {$y0 + 24}]
paint poly
box [expr {$x0 + 164}] [expr {$y0 + 20}] [expr {$x0 + 168}] [expr {$y0 + 24}]
paint pc

box [expr {$x0 + 172}] [expr {$y0 + 60}] [expr {$x0 + 176}] [expr {$y0 + 76}]
paint pdc
box [expr {$x0 + 186}] [expr {$y0 + 60}] [expr {$x0 + 190}] [expr {$y0 + 76}]
paint pdc
box [expr {$x0 + 172}] [expr {$y0 + 10}] [expr {$x0 + 176}] [expr {$y0 + 17}]
paint ndc
box [expr {$x0 + 186}] [expr {$y0 + 10}] [expr {$x0 + 190}] [expr {$y0 + 17}]
paint ndc

box [expr {$x0 + 172}] [expr {$y0 + 76}] [expr {$x0 + 176}] [expr {$y0 + 82}]
paint metal1
box [expr {$x0 + 172}] [expr {$y0 + 6}] [expr {$x0 + 176}] [expr {$y0 + 10}]
paint metal1
box [expr {$x0 + 186}] [expr {$y0 + 10}] [expr {$x0 + 190}] [expr {$y0 + 76}]
paint metal1

# -------------------------------------------------------------------------
# Horizontal Metal2 Routing Channels (5l tall, 5x5 DRC-clean m2c vias)
# -------------------------------------------------------------------------
# Track 1 (y = 47..52): Input D (Left) and Internal Node Y (Middle)
box [expr {$x0 + 6}] [expr {$y0 + 47}] [expr {$x0 + 22}] [expr {$y0 + 52}]
paint metal2
box [expr {$x0 + 17}] [expr {$y0 + 47}] [expr {$x0 + 21}] [expr {$y0 + 51}]
paint pc
box [expr {$x0 + 17}] [expr {$y0 + 47}] [expr {$x0 + 22}] [expr {$y0 + 52}]
paint m2c

box [expr {$x0 + 79}] [expr {$y0 + 47}] [expr {$x0 + 126}] [expr {$y0 + 52}]
paint metal2
box [expr {$x0 + 79}] [expr {$y0 + 47}] [expr {$x0 + 84}] [expr {$y0 + 52}]
paint m2c
box [expr {$x0 + 98}] [expr {$y0 + 47}] [expr {$x0 + 103}] [expr {$y0 + 52}]
paint m2c
box [expr {$x0 + 121}] [expr {$y0 + 47}] [expr {$x0 + 125}] [expr {$y0 + 51}]
paint pc
box [expr {$x0 + 121}] [expr {$y0 + 47}] [expr {$x0 + 126}] [expr {$y0 + 52}]
paint m2c

# Track 2 (y = 38..43): Clock Bus (CLK)
box [expr {$x0 + 6}] [expr {$y0 + 38}] [expr {$x0 + 145}] [expr {$y0 + 43}]
paint metal2
box [expr {$x0 + 36}] [expr {$y0 + 38}] [expr {$x0 + 40}] [expr {$y0 + 42}]
paint pc
box [expr {$x0 + 36}] [expr {$y0 + 38}] [expr {$x0 + 41}] [expr {$y0 + 43}]
paint m2c
box [expr {$x0 + 69}] [expr {$y0 + 38}] [expr {$x0 + 73}] [expr {$y0 + 42}]
paint pc
box [expr {$x0 + 69}] [expr {$y0 + 38}] [expr {$x0 + 74}] [expr {$y0 + 43}]
paint m2c
box [expr {$x0 + 140}] [expr {$y0 + 38}] [expr {$x0 + 144}] [expr {$y0 + 42}]
paint pc
box [expr {$x0 + 140}] [expr {$y0 + 38}] [expr {$x0 + 145}] [expr {$y0 + 43}]
paint m2c

# Track 3 (y = 29..34): Internal Node X (connects Stage 1 drains to Stage 2 NMOS gate)
box [expr {$x0 + 27}] [expr {$y0 + 29}] [expr {$x0 + 93}] [expr {$y0 + 34}]
paint metal2
box [expr {$x0 + 27}] [expr {$y0 + 29}] [expr {$x0 + 32}] [expr {$y0 + 34}]
paint m2c
box [expr {$x0 + 46}] [expr {$y0 + 29}] [expr {$x0 + 51}] [expr {$y0 + 34}]
paint m2c
box [expr {$x0 + 88}] [expr {$y0 + 29}] [expr {$x0 + 92}] [expr {$y0 + 33}]
paint pc
box [expr {$x0 + 88}] [expr {$y0 + 29}] [expr {$x0 + 93}] [expr {$y0 + 34}]
paint m2c

# Track 4 (y = 20..25): Internal Node QB (connects Stage 3 drains to Stage 4 gate)
box [expr {$x0 + 131}] [expr {$y0 + 20}] [expr {$x0 + 169}] [expr {$y0 + 25}]
paint metal2
box [expr {$x0 + 131}] [expr {$y0 + 20}] [expr {$x0 + 136}] [expr {$y0 + 25}]
paint m2c
box [expr {$x0 + 150}] [expr {$y0 + 20}] [expr {$x0 + 155}] [expr {$y0 + 25}]
paint m2c
box [expr {$x0 + 164}] [expr {$y0 + 20}] [expr {$x0 + 169}] [expr {$y0 + 25}]
paint m2c

# -------------------------------------------------------------------------
# Port & Internal Node Labels
# -------------------------------------------------------------------------
box 10 82 16 88
label vdd center metal1

box 10 0 16 6
label gnd center metal1

box 6 47 12 52
label D center metal2

box 6 38 12 43
label CLK center metal2

box 46 38 50 43
label X center metal1

box 98 38 102 43
label Y center metal1

box 131 38 135 43
label QB center metal1

box 186 38 190 43
label Q center metal1

view
drc check
drc catchup
drc count

save tspc_dff
extract all
ext2spice lvs
ext2spice cthresh 0.01
ext2spice rthresh 1
ext2spice -o tspc_dff_postlayout.spice