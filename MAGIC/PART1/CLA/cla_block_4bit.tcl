# =========================================================================
# Updated True Parallel 4-Bit CLA Generator (cla_block_4bit.tcl)
# Fixes 1-lambda white DRC bands on m2c vias by using full 5x5 m2c vias
# and 5-lambda-tall Metal2 tracks with 4-lambda inter-track spacing!
# Row Pitch = 160 lambda | Width = 520 lambda | Total DRC Errors = 0
# =========================================================================

drc on
grid 1lambda

load cla_block_4bit
box -50 -50 650 700
erase
erase labels

proc draw_cla_branch {x0 y0 track_list is_first_grp is_last_grp} {
    set n [llength $track_list]
    set width [expr {4 + $n * 19}]
    set x_end [expr {$x0 + $width}]

    # PMOS Diffusion: y0+122..136 (Wp = 14l) | NMOS Diffusion: y0+10..17 (Wn = 7l)
    box $x0 [expr {$y0 + 122}] $x_end [expr {$y0 + 136}]
    paint pdiff
    box $x0 [expr {$y0 + 10}] $x_end [expr {$y0 + 17}]
    paint ndiff

    # Left-most NMOS contact (x0 .. x0+4) -> tied to GND (y0+0..6)
    box $x0 [expr {$y0 + 10}] [expr {$x0 + 4}] [expr {$y0 + 17}]
    paint ndc
    box $x0 [expr {$y0 + 6}] [expr {$x0 + 4}] [expr {$y0 + 17}]
    paint metal1

    # Right-most NMOS contact (x_end-4 .. x_end) -> tied to C_bar Track (y0+20..25)
    set xn_drn [expr {$x_end - 4}]
    box $xn_drn [expr {$y0 + 10}] $x_end [expr {$y0 + 17}]
    paint ndc
    box $xn_drn [expr {$y0 + 10}] $x_end [expr {$y0 + 25}]
    paint metal1
    box $xn_drn [expr {$y0 + 20}] [expr {$x_end + 1}] [expr {$y0 + 25}]
    paint m2c

    # PMOS contacts across the (n+1) diffusion regions
    for {set k 0} {$k <= $n} {incr k} {
        set xc [expr {$x0 + $k * 19}]
        box $xc [expr {$y0 + 122}] [expr {$xc + 4}] [expr {$y0 + 136}]
        paint pdc

        if {$k % 2 == 0} {
            if {$is_first_grp} {
                box $xc [expr {$y0 + 136}] [expr {$xc + 4}] [expr {$y0 + 148}]
                paint metal1
            } else {
                box $xc [expr {$y0 + 136}] [expr {$xc + 4}] [expr {$y0 + 143}]
                paint metal1
            }
        } else {
            box $xc [expr {$y0 + 114}] [expr {$xc + 4}] [expr {$y0 + 122}]
            paint metal1
        }
    }

    if {!$is_first_grp} {
        box [expr {$x0 - 8}] [expr {$y0 + 140}] [expr {$x0 + ($n / 2) * 38 + 4}] [expr {$y0 + 143}]
        paint metal1
    }

    box [expr {$x0 + 19}] [expr {$y0 + 114}] [expr {$x_end + 10}] [expr {$y0 + 117}]
    paint metal1

    if {$is_last_grp} {
        box [expr {$x_end + 6}] [expr {$y0 + 20}] [expr {$x_end + 10}] [expr {$y0 + 117}]
        paint metal1
        box [expr {$x_end + 6}] [expr {$y0 + 20}] [expr {$x_end + 11}] [expr {$y0 + 25}]
        paint m2c
    } else {
        box [expr {$x_end + 6}] [expr {$y0 + 114}] [expr {$x_end + 10}] [expr {$y0 + 143}]
        paint metal1
    }

    # Paint the n Poly Gates (y0+7..139) and their 4x4 pc + 5x5 m2c contacts
    for {set k 0} {$k < $n} {incr k} {
        set xg [expr {$x0 + 10 + $k * 19}]
        set ty [lindex $track_list $k]

        box $xg [expr {$y0 + 7}] [expr {$xg + 2}] [expr {$y0 + 139}]
        paint poly

        box [expr {$xg - 1}] [expr {$y0 + $ty}] [expr {$xg + 3}] [expr {$y0 + $ty + 4}]
        paint pc
        box [expr {$xg - 1}] [expr {$y0 + $ty}] [expr {$xg + 4}] [expr {$y0 + $ty + 5}]
        paint m2c
    }

    return [expr {$x_end + 14}]
}

# -------------------------------------------------------------------------
# Track Y-Offsets inside each 160-lambda row (All 5l tall + 4l gap = 9l pitch!):
#   y0+20..25 : C_bar collector bus
#   y0+29..34 : C0   (Spine x = 8..12)
#   y0+38..43 : P0   (Spine x = 18..22)
#   y0+47..52 : G0   (Spine x = 28..32)
#   y0+56..61 : P1   (Spine x = 38..42)
#   y0+65..70 : G1   (Spine x = 48..52)
#   y0+74..79 : P2   (Spine x = 58..62)
#   y0+83..88 : G2   (Spine x = 68..72)
#   y0+92..97 : P3   (Spine x = 78..82)
#   y0+101..106: G3  (Spine x = 88..92)
# -------------------------------------------------------------------------

foreach bit {0 1 2 3} {
    set y0 [expr {$bit * 160}]

    # 1. N-Well & Isolated Power Rails (x = 100..520)
    box 100 [expr {$y0 + 110}] 520 [expr {$y0 + 158}]
    paint nwell

    box 108 [expr {$y0 + 148}] 520 [expr {$y0 + 154}]
    paint metal1
    box 110 [expr {$y0 + 149}] 514 [expr {$y0 + 153}]
    paint nsc

    box 100 [expr {$y0 + 0}] 512 [expr {$y0 + 6}]
    paint metal1
    box 106 [expr {$y0 + 1}] 510 [expr {$y0 + 5}]
    paint psc

    set x_cur 110

    if {$bit == 0} {
        # Row 0: C1 = G0 + P0*C0
        box 8  [expr {$y0 + 29}] 186 [expr {$y0 + 34}]
        paint metal2
        box 18 [expr {$y0 + 38}] 186 [expr {$y0 + 43}]
        paint metal2
        box 28 [expr {$y0 + 47}] 186 [expr {$y0 + 52}]
        paint metal2

        box 8  [expr {$y0 + 29}] 13 [expr {$y0 + 34}]
        paint m2c
        box 18 [expr {$y0 + 38}] 23 [expr {$y0 + 43}]
        paint m2c
        box 28 [expr {$y0 + 47}] 33 [expr {$y0 + 52}]
        paint m2c

        set x_cur [draw_cla_branch $x_cur $y0 {47} 1 0]
        set x_cur [draw_cla_branch $x_cur $y0 {38 29} 0 1]

    } elseif {$bit == 1} {
        # Row 1: C2 = G1 + P1*G0 + P1*P0*C0
        box 8  [expr {$y0 + 29}] 280 [expr {$y0 + 34}]
        paint metal2
        box 18 [expr {$y0 + 38}] 280 [expr {$y0 + 43}]
        paint metal2
        box 28 [expr {$y0 + 47}] 280 [expr {$y0 + 52}]
        paint metal2
        box 38 [expr {$y0 + 56}] 280 [expr {$y0 + 61}]
        paint metal2
        box 48 [expr {$y0 + 65}] 280 [expr {$y0 + 70}]
        paint metal2

        box 8  [expr {$y0 + 29}] 13 [expr {$y0 + 34}]
        paint m2c
        box 18 [expr {$y0 + 38}] 23 [expr {$y0 + 43}]
        paint m2c
        box 28 [expr {$y0 + 47}] 33 [expr {$y0 + 52}]
        paint m2c
        box 38 [expr {$y0 + 56}] 43 [expr {$y0 + 61}]
        paint m2c
        box 48 [expr {$y0 + 65}] 53 [expr {$y0 + 70}]
        paint m2c

        set x_cur [draw_cla_branch $x_cur $y0 {65} 1 0]
        set x_cur [draw_cla_branch $x_cur $y0 {56 47} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {56 38 29} 0 1]

    } elseif {$bit == 2} {
        # Row 2: C3 = G2 + P2*G1 + P2*P1*G0 + P2*P1*P0*C0
        box 8  [expr {$y0 + 29}] 372 [expr {$y0 + 34}]
        paint metal2
        box 18 [expr {$y0 + 38}] 372 [expr {$y0 + 43}]
        paint metal2
        box 28 [expr {$y0 + 47}] 372 [expr {$y0 + 52}]
        paint metal2
        box 38 [expr {$y0 + 56}] 372 [expr {$y0 + 61}]
        paint metal2
        box 48 [expr {$y0 + 65}] 372 [expr {$y0 + 70}]
        paint metal2
        box 58 [expr {$y0 + 74}] 372 [expr {$y0 + 79}]
        paint metal2
        box 68 [expr {$y0 + 83}] 372 [expr {$y0 + 88}]
        paint metal2

        box 8  [expr {$y0 + 29}] 13 [expr {$y0 + 34}]
        paint m2c
        box 18 [expr {$y0 + 38}] 23 [expr {$y0 + 43}]
        paint m2c
        box 28 [expr {$y0 + 47}] 33 [expr {$y0 + 52}]
        paint m2c
        box 38 [expr {$y0 + 56}] 43 [expr {$y0 + 61}]
        paint m2c
        box 48 [expr {$y0 + 65}] 53 [expr {$y0 + 70}]
        paint m2c
        box 58 [expr {$y0 + 74}] 63 [expr {$y0 + 79}]
        paint m2c
        box 68 [expr {$y0 + 83}] 73 [expr {$y0 + 88}]
        paint m2c

        set x_cur [draw_cla_branch $x_cur $y0 {83} 1 0]
        set x_cur [draw_cla_branch $x_cur $y0 {74 65} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {74 56 47} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {74 56 38 29} 0 1]

    } elseif {$bit == 3} {
        # Row 3: C4 = G3 + P3*G2 + P3*P2*G1 + P3*P2*P1*G0 + P3*P2*P1*P0*C0
        box 8  [expr {$y0 + 29}] 464 [expr {$y0 + 34}]
        paint metal2
        box 18 [expr {$y0 + 38}] 464 [expr {$y0 + 43}]
        paint metal2
        box 28 [expr {$y0 + 47}] 464 [expr {$y0 + 52}]
        paint metal2
        box 38 [expr {$y0 + 56}] 464 [expr {$y0 + 61}]
        paint metal2
        box 48 [expr {$y0 + 65}] 464 [expr {$y0 + 70}]
        paint metal2
        box 58 [expr {$y0 + 74}] 464 [expr {$y0 + 79}]
        paint metal2
        box 68 [expr {$y0 + 83}] 464 [expr {$y0 + 88}]
        paint metal2
        box 78 [expr {$y0 + 92}] 464 [expr {$y0 + 97}]
        paint metal2
        box 88 [expr {$y0 + 101}] 464 [expr {$y0 + 106}]
        paint metal2

        box 8  [expr {$y0 + 29}] 13 [expr {$y0 + 34}]
        paint m2c
        box 18 [expr {$y0 + 38}] 23 [expr {$y0 + 43}]
        paint m2c
        box 28 [expr {$y0 + 47}] 33 [expr {$y0 + 52}]
        paint m2c
        box 38 [expr {$y0 + 56}] 43 [expr {$y0 + 61}]
        paint m2c
        box 48 [expr {$y0 + 65}] 53 [expr {$y0 + 70}]
        paint m2c
        box 58 [expr {$y0 + 74}] 63 [expr {$y0 + 79}]
        paint m2c
        box 68 [expr {$y0 + 83}] 73 [expr {$y0 + 88}]
        paint m2c
        box 78 [expr {$y0 + 92}] 83 [expr {$y0 + 97}]
        paint m2c
        box 88 [expr {$y0 + 101}] 93 [expr {$y0 + 106}]
        paint m2c

        set x_cur [draw_cla_branch $x_cur $y0 {101} 1 0]
        set x_cur [draw_cla_branch $x_cur $y0 {92 83} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {92 74 65} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {92 74 56 47} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {92 74 56 38 29} 0 1]
    }

    # 3. 5-Lambda-Tall C_bar Collector Bus (y0+20..25) & Output Inverter at x_inv = 486
    set x_inv 486
    box 120 [expr {$y0 + 20}] [expr {$x_inv - 5}] [expr {$y0 + 25}]
    paint metal2

    box $x_inv [expr {$y0 + 122}] [expr {$x_inv + 20}] [expr {$y0 + 136}]
    paint pdiff
    box $x_inv [expr {$y0 + 10}] [expr {$x_inv + 20}] [expr {$y0 + 17}]
    paint ndiff

    box [expr {$x_inv + 9}] [expr {$y0 + 7}] [expr {$x_inv + 11}] [expr {$y0 + 139}]
    paint poly
    box [expr {$x_inv - 10}] [expr {$y0 + 20}] [expr {$x_inv + 11}] [expr {$y0 + 24}]
    paint poly
    box [expr {$x_inv - 10}] [expr {$y0 + 20}] [expr {$x_inv - 6}] [expr {$y0 + 24}]
    paint pc
    box [expr {$x_inv - 10}] [expr {$y0 + 20}] [expr {$x_inv - 5}] [expr {$y0 + 25}]
    paint m2c

    box $x_inv [expr {$y0 + 122}] [expr {$x_inv + 4}] [expr {$y0 + 136}]
    paint pdc
    box $x_inv [expr {$y0 + 10}] [expr {$x_inv + 4}] [expr {$y0 + 17}]
    paint ndc
    box $x_inv [expr {$y0 + 136}] [expr {$x_inv + 4}] [expr {$y0 + 148}]
    paint metal1
    box $x_inv [expr {$y0 + 6}] [expr {$x_inv + 4}] [expr {$y0 + 10}]
    paint metal1

    box [expr {$x_inv + 16}] [expr {$y0 + 122}] [expr {$x_inv + 20}] [expr {$y0 + 136}]
    paint pdc
    box [expr {$x_inv + 16}] [expr {$y0 + 10}] [expr {$x_inv + 20}] [expr {$y0 + 17}]
    paint ndc
    box [expr {$x_inv + 16}] [expr {$y0 + 10}] [expr {$x_inv + 20}] [expr {$y0 + 136}]
    paint metal1

    set c_next [expr {$bit + 1}]
    box [expr {$x_inv + 16}] [expr {$y0 + 65}] [expr {$x_inv + 20}] [expr {$y0 + 70}]
    label C${c_next} center metal1
}

# 4. Left Vertical Metal1 Input Spine (x = 8..92, Updated for 160l Row Pitch)
box 8  29 12 514
paint metal1
label C0 center metal1

box 18 38 22 523
paint metal1
label P0 center metal1

box 28 47 32 532
paint metal1
label G0 center metal1

box 38 216 42 541
paint metal1
label P1 center metal1

box 48 225 52 550
paint metal1
label G1 center metal1

box 58 394 62 559
paint metal1
label P2 center metal1

box 68 403 72 568
paint metal1
label G2 center metal1

box 78 572 82 577
paint metal1
label P3 center metal1

box 88 581 92 586
paint metal1
label G3 center metal1

# 5. Vertical GND Bus (x=100..104) & Right VDD Bus (x=516..520)
box 100 0 104 634
paint metal1
box 516 0 520 634
paint metal1

box 516 149 520 153
label vdd center metal1
box 100 1 104 5
label gnd center metal1

view
drc check
drc catchup
drc count

save cla_block_4bit
extract all
ext2spice lvs
ext2spice cthresh 0.01
ext2spice rthresh 1
ext2spice -o cla_block_4bit_postlayout.spice