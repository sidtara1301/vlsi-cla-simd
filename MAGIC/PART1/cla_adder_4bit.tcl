# =========================================================================
# High-Frequency Pipelined 4-Bit CLA Adder Layout (cla_adder_4bit.tcl)
# Checked & Verified for 0 DRC Errors in SCN6M_DEEP.09.tech27
#
# New Speed Optimizations:
#   1) Track 4 (QB) in TSPC DFF raised to y0+25..30 -> Stage 3 & 4 Wn = 12l (+71%)
#   2) TSPC Stage 1 & 2 precharge PMOS trimmed (8l & 6l) to cut self-loading cap
#   3) P/G Stage 1 NAND2 series NMOS widened to Wn = 11l (y0+9..20)
#   4) CLA branch PMOS widened to Wp = 17l (y0+119..136) and NMOS to Wn = 11l
#   5) CLA Hi-Skew Output Driver boosted to Wp = 24l, Wn = 11l
# =========================================================================

drc on
grid 1lambda

load cla_adder_4bit
box -550 -200 1350 750
select area
delete
erase
erase labels
select clear

# -------------------------------------------------------------------------
# Helper Procedure 1: Low-Capacitance, High-Drive TSPC DFF (+ 20l/10l Load)
# -------------------------------------------------------------------------
proc draw_tspc_dff {x0 y0 d_label q_label has_load_inv inv_label} {
    set w [expr {$has_load_inv ? 240 : 204}]

    box $x0 [expr {$y0 + 50}] [expr {$x0 + $w}] [expr {$y0 + 94}]
    paint nwell

    box [expr {$x0 + 8}] [expr {$y0 + 82}] [expr {$x0 + $w}] [expr {$y0 + 88}]
    paint metal1
    box [expr {$x0 + 10}] [expr {$y0 + 83}] [expr {$x0 + $w - 6}] [expr {$y0 + 87}]
    paint nsc

    box $x0 [expr {$y0 + 0}] [expr {$x0 + $w - 8}] [expr {$y0 + 6}]
    paint metal1
    box [expr {$x0 + 6}] [expr {$y0 + 1}] [expr {$x0 + $w - 10}] [expr {$y0 + 5}]
    paint psc

    # Stage 1: Reduced-Cap PMOS (Wp = 8l at y0+60..68), Fast NMOS (Wn = 12l at y0+9..21)
    box [expr {$x0 + 8}] [expr {$y0 + 60}] [expr {$x0 + 50}] [expr {$y0 + 68}]
    paint pdiff
    box [expr {$x0 + 8}] [expr {$y0 + 9}] [expr {$x0 + 31}] [expr {$y0 + 21}]
    paint ndiff

    box [expr {$x0 + 18}] [expr {$y0 + 7}] [expr {$x0 + 20}] [expr {$y0 + 71}]
    paint poly
    box [expr {$x0 + 37}] [expr {$y0 + 38}] [expr {$x0 + 39}] [expr {$y0 + 71}]
    paint poly

    box [expr {$x0 + 8}] [expr {$y0 + 60}] [expr {$x0 + 12}] [expr {$y0 + 68}]
    paint pdc
    box [expr {$x0 + 8}] [expr {$y0 + 68}] [expr {$x0 + 12}] [expr {$y0 + 82}]
    paint metal1

    box [expr {$x0 + 8}] [expr {$y0 + 9}] [expr {$x0 + 12}] [expr {$y0 + 21}]
    paint ndc
    box [expr {$x0 + 8}] [expr {$y0 + 6}] [expr {$x0 + 12}] [expr {$y0 + 9}]
    paint metal1

    box [expr {$x0 + 27}] [expr {$y0 + 9}] [expr {$x0 + 31}] [expr {$y0 + 21}]
    paint ndc
    box [expr {$x0 + 27}] [expr {$y0 + 9}] [expr {$x0 + 31}] [expr {$y0 + 34}]
    paint metal1

    box [expr {$x0 + 46}] [expr {$y0 + 60}] [expr {$x0 + 50}] [expr {$y0 + 68}]
    paint pdc
    box [expr {$x0 + 46}] [expr {$y0 + 29}] [expr {$x0 + 50}] [expr {$y0 + 68}]
    paint metal1

    # Stage 2: Low-Cap Precharge PMOS (Wp = 6l at y0+60..66), Fast Series NMOS (Wn = 12l at y0+9..21)
    box [expr {$x0 + 60}] [expr {$y0 + 60}] [expr {$x0 + 83}] [expr {$y0 + 66}]
    paint pdiff
    box [expr {$x0 + 60}] [expr {$y0 + 9}] [expr {$x0 + 102}] [expr {$y0 + 21}]
    paint ndiff

    box [expr {$x0 + 70}] [expr {$y0 + 7}] [expr {$x0 + 72}] [expr {$y0 + 69}]
    paint poly
    box [expr {$x0 + 89}] [expr {$y0 + 7}] [expr {$x0 + 91}] [expr {$y0 + 34}]
    paint poly

    box [expr {$x0 + 60}] [expr {$y0 + 60}] [expr {$x0 + 64}] [expr {$y0 + 66}]
    paint pdc
    box [expr {$x0 + 60}] [expr {$y0 + 66}] [expr {$x0 + 64}] [expr {$y0 + 82}]
    paint metal1

    box [expr {$x0 + 60}] [expr {$y0 + 9}] [expr {$x0 + 64}] [expr {$y0 + 21}]
    paint ndc
    box [expr {$x0 + 60}] [expr {$y0 + 6}] [expr {$x0 + 64}] [expr {$y0 + 9}]
    paint metal1

    box [expr {$x0 + 79}] [expr {$y0 + 60}] [expr {$x0 + 83}] [expr {$y0 + 66}]
    paint pdc
    box [expr {$x0 + 79}] [expr {$y0 + 47}] [expr {$x0 + 83}] [expr {$y0 + 66}]
    paint metal1

    box [expr {$x0 + 98}] [expr {$y0 + 9}] [expr {$x0 + 102}] [expr {$y0 + 21}]
    paint ndc
    box [expr {$x0 + 98}] [expr {$y0 + 9}] [expr {$x0 + 102}] [expr {$y0 + 52}]
    paint metal1

    # Stage 3: Boosted Wp = 20l (y0+56..76) & Boosted Series Wn = 12l (y0+9..21, +71% drive!)
    box [expr {$x0 + 112}] [expr {$y0 + 56}] [expr {$x0 + 135}] [expr {$y0 + 76}]
    paint pdiff
    box [expr {$x0 + 112}] [expr {$y0 + 9}] [expr {$x0 + 154}] [expr {$y0 + 21}]
    paint ndiff

    box [expr {$x0 + 122}] [expr {$y0 + 7}] [expr {$x0 + 124}] [expr {$y0 + 79}]
    paint poly
    box [expr {$x0 + 141}] [expr {$y0 + 7}] [expr {$x0 + 143}] [expr {$y0 + 43}]
    paint poly

    box [expr {$x0 + 112}] [expr {$y0 + 56}] [expr {$x0 + 116}] [expr {$y0 + 76}]
    paint pdc
    box [expr {$x0 + 112}] [expr {$y0 + 76}] [expr {$x0 + 116}] [expr {$y0 + 82}]
    paint metal1

    box [expr {$x0 + 112}] [expr {$y0 + 9}] [expr {$x0 + 116}] [expr {$y0 + 21}]
    paint ndc
    box [expr {$x0 + 112}] [expr {$y0 + 6}] [expr {$x0 + 116}] [expr {$y0 + 9}]
    paint metal1

    box [expr {$x0 + 131}] [expr {$y0 + 56}] [expr {$x0 + 135}] [expr {$y0 + 76}]
    paint pdc
    box [expr {$x0 + 131}] [expr {$y0 + 25}] [expr {$x0 + 135}] [expr {$y0 + 76}]
    paint metal1

    box [expr {$x0 + 150}] [expr {$y0 + 9}] [expr {$x0 + 154}] [expr {$y0 + 21}]
    paint ndc
    box [expr {$x0 + 150}] [expr {$y0 + 9}] [expr {$x0 + 154}] [expr {$y0 + 30}]
    paint metal1

    # Stage 4: Boosted Output Q Inverter (Wp = 21l at y0+56..77, Wn = 12l at y0+9..21)
    box [expr {$x0 + 172}] [expr {$y0 + 56}] [expr {$x0 + 190}] [expr {$y0 + 77}]
    paint pdiff
    box [expr {$x0 + 172}] [expr {$y0 + 9}] [expr {$x0 + 190}] [expr {$y0 + 21}]
    paint ndiff

    box [expr {$x0 + 180}] [expr {$y0 + 7}] [expr {$x0 + 182}] [expr {$y0 + 80}]
    paint poly
    box [expr {$x0 + 164}] [expr {$y0 + 25}] [expr {$x0 + 182}] [expr {$y0 + 29}]
    paint poly
    box [expr {$x0 + 164}] [expr {$y0 + 25}] [expr {$x0 + 168}] [expr {$y0 + 29}]
    paint pc

    box [expr {$x0 + 172}] [expr {$y0 + 56}] [expr {$x0 + 176}] [expr {$y0 + 77}]
    paint pdc
    box [expr {$x0 + 186}] [expr {$y0 + 56}] [expr {$x0 + 190}] [expr {$y0 + 77}]
    paint pdc
    box [expr {$x0 + 172}] [expr {$y0 + 9}] [expr {$x0 + 176}] [expr {$y0 + 21}]
    paint ndc
    box [expr {$x0 + 186}] [expr {$y0 + 9}] [expr {$x0 + 190}] [expr {$y0 + 21}]
    paint ndc

    box [expr {$x0 + 172}] [expr {$y0 + 77}] [expr {$x0 + 176}] [expr {$y0 + 82}]
    paint metal1
    box [expr {$x0 + 172}] [expr {$y0 + 6}] [expr {$x0 + 176}] [expr {$y0 + 9}]
    paint metal1
    box [expr {$x0 + 186}] [expr {$y0 + 9}] [expr {$x0 + 190}] [expr {$y0 + 77}]
    paint metal1

    # Stage 5: Handout Output Load Inverter (EXACT Wp=20l, Wn=10l)
    if {$has_load_inv} {
        box [expr {$x0 + 208}] [expr {$y0 + 56}] [expr {$x0 + 226}] [expr {$y0 + 76}]
        paint pdiff
        box [expr {$x0 + 208}] [expr {$y0 + 10}] [expr {$x0 + 226}] [expr {$y0 + 20}]
        paint ndiff

        box [expr {$x0 + 216}] [expr {$y0 + 7}] [expr {$x0 + 218}] [expr {$y0 + 79}]
        paint poly

        box [expr {$x0 + 196}] [expr {$y0 + 24}] [expr {$x0 + 218}] [expr {$y0 + 28}]
        paint poly
        box [expr {$x0 + 196}] [expr {$y0 + 24}] [expr {$x0 + 200}] [expr {$y0 + 28}]
        paint pc

        box [expr {$x0 + 186}] [expr {$y0 + 24}] [expr {$x0 + 200}] [expr {$y0 + 28}]
        paint metal1

        box [expr {$x0 + 208}] [expr {$y0 + 56}] [expr {$x0 + 212}] [expr {$y0 + 76}]
        paint pdc
        box [expr {$x0 + 222}] [expr {$y0 + 56}] [expr {$x0 + 226}] [expr {$y0 + 76}]
        paint pdc
        box [expr {$x0 + 208}] [expr {$y0 + 10}] [expr {$x0 + 212}] [expr {$y0 + 20}]
        paint ndc
        box [expr {$x0 + 222}] [expr {$y0 + 10}] [expr {$x0 + 226}] [expr {$y0 + 20}]
        paint ndc

        box [expr {$x0 + 208}] [expr {$y0 + 76}] [expr {$x0 + 212}] [expr {$y0 + 82}]
        paint metal1
        box [expr {$x0 + 208}] [expr {$y0 + 6}] [expr {$x0 + 212}] [expr {$y0 + 10}]
        paint metal1

        box [expr {$x0 + 222}] [expr {$y0 + 10}] [expr {$x0 + 226}] [expr {$y0 + 76}]
        paint metal1

        box [expr {$x0 + 222}] [expr {$y0 + 16}] [expr {$x0 + 226}] [expr {$y0 + 21}]
        label $inv_label center metal1
    }

    # Horizontal Metal2 Tracks (5l tall, 5x5 m2c vias)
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

    box [expr {$x0 - 16}] [expr {$y0 + 38}] [expr {$x0 + 145}] [expr {$y0 + 43}]
    paint metal2
    box [expr {$x0 - 16}] [expr {$y0 + 38}] [expr {$x0 - 11}] [expr {$y0 + 43}]
    paint m2c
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

    # Raised Track 4 (y0+25..30) for Node QB -> allows Wn=12l in Stages 3 & 4!
    box [expr {$x0 + 131}] [expr {$y0 + 25}] [expr {$x0 + 169}] [expr {$y0 + 30}]
    paint metal2
    box [expr {$x0 + 131}] [expr {$y0 + 25}] [expr {$x0 + 136}] [expr {$y0 + 30}]
    paint m2c
    box [expr {$x0 + 150}] [expr {$y0 + 25}] [expr {$x0 + 155}] [expr {$y0 + 30}]
    paint m2c
    box [expr {$x0 + 164}] [expr {$y0 + 25}] [expr {$x0 + 169}] [expr {$y0 + 30}]
    paint m2c

    if {$d_label ne ""} {
        box [expr {$x0 + 6}] [expr {$y0 + 47}] [expr {$x0 + 10}] [expr {$y0 + 52}]
        label $d_label center metal2
    }
    if {$q_label ne ""} {
        box [expr {$x0 + 186}] [expr {$y0 + 62}] [expr {$x0 + 190}] [expr {$y0 + 67}]
        label $q_label center metal1
    }
}

# -------------------------------------------------------------------------
# Helper Procedure 2: Boosted CLA Branch (Wp = 17l, Wn = 11l)
# -------------------------------------------------------------------------
proc draw_cla_branch {x0 y0 track_list is_first_grp is_last_grp} {
    set n [llength $track_list]
    set width [expr {4 + $n * 19}]
    set x_end [expr {$x0 + $width}]

    # Boosted PMOS: y0+119..136 (Wp = 17l) | Boosted NMOS: y0+9..20 (Wn = 11l)
    box $x0 [expr {$y0 + 119}] $x_end [expr {$y0 + 136}]
    paint pdiff
    box $x0 [expr {$y0 + 9}] $x_end [expr {$y0 + 20}]
    paint ndiff

    box $x0 [expr {$y0 + 9}] [expr {$x0 + 4}] [expr {$y0 + 20}]
    paint ndc
    box $x0 [expr {$y0 + 6}] [expr {$x0 + 4}] [expr {$y0 + 20}]
    paint metal1

    set xn_drn [expr {$x_end - 4}]
    box $xn_drn [expr {$y0 + 9}] $x_end [expr {$y0 + 20}]
    paint ndc
    box $xn_drn [expr {$y0 + 9}] $x_end [expr {$y0 + 28}]
    paint metal1
    box $xn_drn [expr {$y0 + 23}] [expr {$x_end + 1}] [expr {$y0 + 28}]
    paint m2c

    for {set k 0} {$k <= $n} {incr k} {
        set xc [expr {$x0 + $k * 19}]
        box $xc [expr {$y0 + 119}] [expr {$xc + 4}] [expr {$y0 + 136}]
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
            box $xc [expr {$y0 + 113}] [expr {$xc + 4}] [expr {$y0 + 119}]
            paint metal1
        }
    }

    if {!$is_first_grp} {
        box [expr {$x0 - 8}] [expr {$y0 + 140}] [expr {$x0 + ($n / 2) * 38 + 4}] [expr {$y0 + 143}]
        paint metal1
    }

    box [expr {$x0 + 19}] [expr {$y0 + 113}] [expr {$x_end + 10}] [expr {$y0 + 116}]
    paint metal1

    if {$is_last_grp} {
        box [expr {$x_end + 6}] [expr {$y0 + 23}] [expr {$x_end + 10}] [expr {$y0 + 116}]
        paint metal1
        box [expr {$x_end + 6}] [expr {$y0 + 23}] [expr {$x_end + 11}] [expr {$y0 + 28}]
        paint m2c
    } else {
        box [expr {$x_end + 6}] [expr {$y0 + 113}] [expr {$x_end + 10}] [expr {$y0 + 143}]
        paint metal1
    }

    for {set k 0} {$k < $n} {incr k} {
        set xg [expr {$x0 + 10 + $k * 19}]
        set ty [lindex $track_list $k]

        box $xg [expr {$y0 + 7}] [expr {$xg + 2}] [expr {$y0 + 138}]
        paint poly

        box [expr {$xg - 1}] [expr {$y0 + $ty}] [expr {$xg + 3}] [expr {$y0 + $ty + 4}]
        paint pc
        box [expr {$xg - 1}] [expr {$y0 + $ty}] [expr {$xg + 4}] [expr {$y0 + $ty + 5}]
        paint m2c
    }

    return [expr {$x_end + 14}]
}

# =========================================================================
# MAIN LOOP OVER ALL 4 BIT-SLICES (bit = 0, 1, 2, 3 at y0 = 0, 160, 320, 480)
# =========================================================================
set xdffa -460
set xdffb -230
set xc0   260
set xs0   820
set xdffo 1006

foreach bit {0 1 2 3} {
    set y0 [expr {$bit * 160}]

    # PART 0: INPUT TSPC DFFs
    draw_tspc_dff $xdffa $y0 "A${bit}_in" "" 0 ""
    draw_tspc_dff $xdffb $y0 "B${bit}_in" "" 0 ""

    box -274 [expr {$y0 + 47}] -269 [expr {$y0 + 52}]
    paint m2c
    box -274 [expr {$y0 + 47}] -269 [expr {$y0 + 105}]
    paint metal2
    box -274 [expr {$y0 + 100}] -12 [expr {$y0 + 105}]
    paint metal2
    box -17 [expr {$y0 + 47}] -12 [expr {$y0 + 105}]
    paint metal2
    box -17 [expr {$y0 + 47}] 6 [expr {$y0 + 52}]
    paint metal2

    box -44 [expr {$y0 + 38}] -39 [expr {$y0 + 43}]
    paint m2c
    box -44 [expr {$y0 + 38}] 6 [expr {$y0 + 43}]
    paint metal2

    # =====================================================================
    # PART A: ULTRA-OPTIMIZED 4-BIT P/G SLICE (x = 0 .. 244)
    # =====================================================================
    box 0 [expr {$y0 + 50}] 244 [expr {$y0 + 94}]
    paint nwell

    box 8 [expr {$y0 + 82}] 244 [expr {$y0 + 88}]
    paint metal1
    box 10 [expr {$y0 + 83}] 238 [expr {$y0 + 87}]
    paint nsc

    box 0 [expr {$y0 + 0}] 236 [expr {$y0 + 6}]
    paint metal1
    box 6 [expr {$y0 + 1}] 234 [expr {$y0 + 5}]
    paint psc

    # Stage 1: NAND2 (Wp = 16l at y0+60..76, Boosted Wn = 11l at y0+9..20)
    box 8 [expr {$y0 + 60}] 50 [expr {$y0 + 76}]
    paint pdiff
    box 8 [expr {$y0 + 9}] 50 [expr {$y0 + 20}]
    paint ndiff

    box 18 [expr {$y0 + 7}] 20 [expr {$y0 + 79}]
    paint poly
    box 37 [expr {$y0 + 7}] 39 [expr {$y0 + 79}]
    paint poly

    box 8 [expr {$y0 + 60}] 12 [expr {$y0 + 76}]
    paint pdc
    box 27 [expr {$y0 + 60}] 31 [expr {$y0 + 76}]
    paint pdc
    box 46 [expr {$y0 + 60}] 50 [expr {$y0 + 76}]
    paint pdc

    box 8 [expr {$y0 + 9}] 12 [expr {$y0 + 20}]
    paint ndc
    box 46 [expr {$y0 + 9}] 50 [expr {$y0 + 20}]
    paint ndc

    box 8 [expr {$y0 + 76}] 12 [expr {$y0 + 82}]
    paint metal1
    box 46 [expr {$y0 + 76}] 50 [expr {$y0 + 82}]
    paint metal1
    box 8 [expr {$y0 + 6}] 12 [expr {$y0 + 9}]
    paint metal1

    box 27 [expr {$y0 + 54}] 31 [expr {$y0 + 76}]
    paint metal1
    box 27 [expr {$y0 + 54}] 55 [expr {$y0 + 57}]
    paint metal1
    box 52 [expr {$y0 + 24}] 55 [expr {$y0 + 57}]
    paint metal1
    box 46 [expr {$y0 + 9}] 50 [expr {$y0 + 28}]
    paint metal1
    box 46 [expr {$y0 + 24}] 67 [expr {$y0 + 28}]
    paint metal1

    # Stage 2: Boosted G_bit Output Inverter (Wp = 21l at y0+56..77, Wn = 11l at y0+9..20)
    box 58 [expr {$y0 + 56}] 78 [expr {$y0 + 77}]
    paint pdiff
    box 58 [expr {$y0 + 9}] 78 [expr {$y0 + 20}]
    paint ndiff

    box 67 [expr {$y0 + 7}] 69 [expr {$y0 + 80}]
    paint poly
    box 63 [expr {$y0 + 24}] 69 [expr {$y0 + 28}]
    paint poly
    box 63 [expr {$y0 + 24}] 67 [expr {$y0 + 28}]
    paint pc

    box 58 [expr {$y0 + 56}] 62 [expr {$y0 + 77}]
    paint pdc
    box 74 [expr {$y0 + 56}] 78 [expr {$y0 + 77}]
    paint pdc
    box 58 [expr {$y0 + 9}] 62 [expr {$y0 + 20}]
    paint ndc
    box 74 [expr {$y0 + 9}] 78 [expr {$y0 + 20}]
    paint ndc

    box 58 [expr {$y0 + 77}] 62 [expr {$y0 + 82}]
    paint metal1
    box 58 [expr {$y0 + 6}] 62 [expr {$y0 + 9}]
    paint metal1
    box 74 [expr {$y0 + 9}] 78 [expr {$y0 + 77}]
    paint metal1

    # Stage 3: Boosted Input A Inverter (Wp = 20l at y0+56..76, Wn = 11l at y0+9..20)
    box 88 [expr {$y0 + 56}] 111 [expr {$y0 + 76}]
    paint pdiff
    box 88 [expr {$y0 + 9}] 111 [expr {$y0 + 20}]
    paint ndiff

    box 98 [expr {$y0 + 7}] 100 [expr {$y0 + 79}]
    paint poly

    box 88 [expr {$y0 + 56}] 92 [expr {$y0 + 76}]
    paint pdc
    box 107 [expr {$y0 + 56}] 111 [expr {$y0 + 76}]
    paint pdc
    box 88 [expr {$y0 + 9}] 92 [expr {$y0 + 20}]
    paint ndc
    box 107 [expr {$y0 + 9}] 111 [expr {$y0 + 20}]
    paint ndc

    box 88 [expr {$y0 + 76}] 92 [expr {$y0 + 82}]
    paint metal1
    box 88 [expr {$y0 + 6}] 92 [expr {$y0 + 9}]
    paint metal1
    box 107 [expr {$y0 + 9}] 111 [expr {$y0 + 76}]
    paint metal1

    # Stage 4: XNOR Transmission Gate (Wp = 20l at y0+56..76, Wn = 6l)
    box 122 [expr {$y0 + 56}] 145 [expr {$y0 + 76}]
    paint pdiff
    box 122 [expr {$y0 + 10}] 145 [expr {$y0 + 16}]
    paint ndiff

    box 132 [expr {$y0 + 29}] 134 [expr {$y0 + 79}]
    paint poly
    box 132 [expr {$y0 + 7}] 134 [expr {$y0 + 19}]
    paint poly
    box 132 [expr {$y0 + 7}] 153 [expr {$y0 + 9}]
    paint poly
    box 151 [expr {$y0 + 7}] 153 [expr {$y0 + 52}]
    paint poly

    box 122 [expr {$y0 + 56}] 126 [expr {$y0 + 76}]
    paint pdc
    box 141 [expr {$y0 + 56}] 145 [expr {$y0 + 76}]
    paint pdc
    box 122 [expr {$y0 + 10}] 126 [expr {$y0 + 16}]
    paint ndc
    box 141 [expr {$y0 + 10}] 145 [expr {$y0 + 16}]
    paint ndc

    box 122 [expr {$y0 + 10}] 126 [expr {$y0 + 76}]
    paint metal1
    box 141 [expr {$y0 + 10}] 145 [expr {$y0 + 76}]
    paint metal1

    # Stage 5: XNOR Pass Pair (Wp = 16l, Wn = 8l at y0+9..17)
    box 172 [expr {$y0 + 60}] 195 [expr {$y0 + 76}]
    paint pdiff
    box 172 [expr {$y0 + 9}] 195 [expr {$y0 + 17}]
    paint ndiff

    box 182 [expr {$y0 + 7}] 184 [expr {$y0 + 79}]
    paint poly

    box 172 [expr {$y0 + 60}] 176 [expr {$y0 + 76}]
    paint pdc
    box 191 [expr {$y0 + 60}] 195 [expr {$y0 + 76}]
    paint pdc
    box 172 [expr {$y0 + 9}] 176 [expr {$y0 + 17}]
    paint ndc
    box 191 [expr {$y0 + 9}] 195 [expr {$y0 + 17}]
    paint ndc

    box 191 [expr {$y0 + 9}] 195 [expr {$y0 + 76}]
    paint metal1
    box 162 [expr {$y0 + 54}] 176 [expr {$y0 + 58}]
    paint metal1
    box 172 [expr {$y0 + 54}] 176 [expr {$y0 + 76}]
    paint metal1
    box 162 [expr {$y0 + 29}] 166 [expr {$y0 + 58}]
    paint metal1
    box 172 [expr {$y0 + 9}] 176 [expr {$y0 + 52}]
    paint metal1

    # Stage 6: Boosted Propagate Output Inverter (Wp = 21l at y0+56..77, Wn = 11l at y0+9..20)
    box 212 [expr {$y0 + 56}] 230 [expr {$y0 + 77}]
    paint pdiff
    box 212 [expr {$y0 + 9}] 230 [expr {$y0 + 20}]
    paint ndiff

    box 220 [expr {$y0 + 7}] 222 [expr {$y0 + 80}]
    paint poly
    box 204 [expr {$y0 + 20}] 208 [expr {$y0 + 28}]
    paint poly
    box 204 [expr {$y0 + 24}] 222 [expr {$y0 + 28}]
    paint poly
    box 204 [expr {$y0 + 20}] 208 [expr {$y0 + 24}]
    paint pc

    box 212 [expr {$y0 + 56}] 216 [expr {$y0 + 77}]
    paint pdc
    box 226 [expr {$y0 + 56}] 230 [expr {$y0 + 77}]
    paint pdc
    box 212 [expr {$y0 + 9}] 216 [expr {$y0 + 20}]
    paint ndc
    box 226 [expr {$y0 + 9}] 230 [expr {$y0 + 20}]
    paint ndc

    box 212 [expr {$y0 + 77}] 216 [expr {$y0 + 82}]
    paint metal1
    box 212 [expr {$y0 + 6}] 216 [expr {$y0 + 9}]
    paint metal1
    box 226 [expr {$y0 + 9}] 230 [expr {$y0 + 77}]
    paint metal1

    box 6 [expr {$y0 + 47}] 177 [expr {$y0 + 52}]
    paint metal2
    box 17 [expr {$y0 + 47}] 21 [expr {$y0 + 51}]
    paint pc
    box 17 [expr {$y0 + 47}] 22 [expr {$y0 + 52}]
    paint m2c
    box 97 [expr {$y0 + 47}] 101 [expr {$y0 + 51}]
    paint pc
    box 97 [expr {$y0 + 47}] 102 [expr {$y0 + 52}]
    paint m2c
    box 150 [expr {$y0 + 47}] 154 [expr {$y0 + 51}]
    paint pc
    box 150 [expr {$y0 + 47}] 155 [expr {$y0 + 52}]
    paint m2c
    box 172 [expr {$y0 + 47}] 177 [expr {$y0 + 52}]
    paint m2c

    box 6 [expr {$y0 + 38}] 186 [expr {$y0 + 43}]
    paint metal2
    box 36 [expr {$y0 + 38}] 40 [expr {$y0 + 42}]
    paint pc
    box 36 [expr {$y0 + 38}] 41 [expr {$y0 + 43}]
    paint m2c
    box 121 [expr {$y0 + 38}] 126 [expr {$y0 + 43}]
    paint m2c
    box 181 [expr {$y0 + 38}] 185 [expr {$y0 + 42}]
    paint pc
    box 181 [expr {$y0 + 38}] 186 [expr {$y0 + 43}]
    paint m2c

    box 107 [expr {$y0 + 29}] 167 [expr {$y0 + 34}]
    paint metal2
    box 107 [expr {$y0 + 29}] 112 [expr {$y0 + 34}]
    paint m2c
    box 131 [expr {$y0 + 29}] 135 [expr {$y0 + 33}]
    paint pc
    box 131 [expr {$y0 + 29}] 136 [expr {$y0 + 34}]
    paint m2c
    box 162 [expr {$y0 + 29}] 167 [expr {$y0 + 34}]
    paint m2c

    box 141 [expr {$y0 + 20}] 209 [expr {$y0 + 25}]
    paint metal2
    box 141 [expr {$y0 + 20}] 146 [expr {$y0 + 25}]
    paint m2c
    box 191 [expr {$y0 + 20}] 196 [expr {$y0 + 25}]
    paint m2c
    box 204 [expr {$y0 + 20}] 209 [expr {$y0 + 25}]
    paint m2c

    box 6 [expr {$y0 + 47}] 10 [expr {$y0 + 52}]
    label A${bit} center metal2
    box 62 [expr {$y0 + 38}] 66 [expr {$y0 + 43}]
    label B${bit} center metal2

    set x_p_spine [expr {$xc0 + 18 + $bit * 20}]
    set x_g_spine [expr {$xc0 + 28 + $bit * 20}]

    box 74 [expr {$y0 + 27}] 79 [expr {$y0 + 32}]
    paint m2c
    box 74 [expr {$y0 - 23}] 79 [expr {$y0 + 32}]
    paint metal2
    box 74 [expr {$y0 - 23}] [expr {$x_g_spine + 5}] [expr {$y0 - 18}]
    paint metal2
    box $x_g_spine [expr {$y0 - 23}] [expr {$x_g_spine + 5}] [expr {$y0 - 18}]
    paint m2c

    box 226 [expr {$y0 + 27}] 231 [expr {$y0 + 32}]
    paint m2c
    box 226 [expr {$y0 - 14}] 231 [expr {$y0 + 32}]
    paint metal2
    box 226 [expr {$y0 - 14}] [expr {$x_p_spine + 5}] [expr {$y0 - 9}]
    paint metal2
    box $x_p_spine [expr {$y0 - 14}] [expr {$x_p_spine + 5}] [expr {$y0 - 9}]
    paint m2c

    # =====================================================================
    # PART B: BOOSTED CLA GENERATOR SLICE (Wp=17l, Wn=11l + 24l/11l Inv)
    # =====================================================================
    box [expr {$xc0 + 100}] [expr {$y0 + 110}] [expr {$xc0 + 520}] [expr {$y0 + 158}]
    paint nwell

    box [expr {$xc0 + 108}] [expr {$y0 + 148}] [expr {$xc0 + 520}] [expr {$y0 + 154}]
    paint metal1
    box [expr {$xc0 + 110}] [expr {$y0 + 149}] [expr {$xc0 + 514}] [expr {$y0 + 153}]
    paint nsc

    box [expr {$xc0 + 100}] [expr {$y0 + 0}] [expr {$xc0 + 512}] [expr {$y0 + 6}]
    paint metal1
    box [expr {$xc0 + 106}] [expr {$y0 + 1}] [expr {$xc0 + 510}] [expr {$y0 + 5}]
    paint psc

    set x_cur [expr {$xc0 + 110}]

    if {$bit == 0} {
        box [expr {$xc0 + 8}]  [expr {$y0 + 32}] 805 [expr {$y0 + 37}]
        paint metal2
        box [expr {$xc0 + 18}] [expr {$y0 + 41}] 793 [expr {$y0 + 46}]
        paint metal2
        box [expr {$xc0 + 28}] [expr {$y0 + 50}] [expr {$xc0 + 186}] [expr {$y0 + 55}]
        paint metal2

        box [expr {$xc0 + 8}]  [expr {$y0 + 32}] [expr {$xc0 + 13}] [expr {$y0 + 37}]
        paint m2c
        box [expr {$xc0 + 18}] [expr {$y0 + 41}] [expr {$xc0 + 23}] [expr {$y0 + 46}]
        paint m2c
        box [expr {$xc0 + 28}] [expr {$y0 + 50}] [expr {$xc0 + 33}] [expr {$y0 + 55}]
        paint m2c

        set x_cur [draw_cla_branch $x_cur $y0 {50} 1 0]
        set x_cur [draw_cla_branch $x_cur $y0 {41 32} 0 1]

    } elseif {$bit == 1} {
        box [expr {$xc0 + 8}]  [expr {$y0 + 32}] [expr {$xc0 + 280}] [expr {$y0 + 37}]
        paint metal2
        box [expr {$xc0 + 18}] [expr {$y0 + 41}] [expr {$xc0 + 280}] [expr {$y0 + 46}]
        paint metal2
        box [expr {$xc0 + 28}] [expr {$y0 + 50}] [expr {$xc0 + 280}] [expr {$y0 + 55}]
        paint metal2
        box [expr {$xc0 + 38}] [expr {$y0 + 59}] 793 [expr {$y0 + 64}]
        paint metal2
        box [expr {$xc0 + 48}] [expr {$y0 + 68}] [expr {$xc0 + 280}] [expr {$y0 + 73}]
        paint metal2

        box [expr {$xc0 + 8}]  [expr {$y0 + 32}] [expr {$xc0 + 13}] [expr {$y0 + 37}]
        paint m2c
        box [expr {$xc0 + 18}] [expr {$y0 + 41}] [expr {$xc0 + 23}] [expr {$y0 + 46}]
        paint m2c
        box [expr {$xc0 + 28}] [expr {$y0 + 50}] [expr {$xc0 + 33}] [expr {$y0 + 55}]
        paint m2c
        box [expr {$xc0 + 38}] [expr {$y0 + 59}] [expr {$xc0 + 43}] [expr {$y0 + 64}]
        paint m2c
        box [expr {$xc0 + 48}] [expr {$y0 + 68}] [expr {$xc0 + 53}] [expr {$y0 + 73}]
        paint m2c

        set x_cur [draw_cla_branch $x_cur $y0 {68} 1 0]
        set x_cur [draw_cla_branch $x_cur $y0 {59 50} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {59 41 32} 0 1]

    } elseif {$bit == 2} {
        box [expr {$xc0 + 8}]  [expr {$y0 + 32}] [expr {$xc0 + 372}] [expr {$y0 + 37}]
        paint metal2
        box [expr {$xc0 + 18}] [expr {$y0 + 41}] [expr {$xc0 + 372}] [expr {$y0 + 46}]
        paint metal2
        box [expr {$xc0 + 28}] [expr {$y0 + 50}] [expr {$xc0 + 372}] [expr {$y0 + 55}]
        paint metal2
        box [expr {$xc0 + 38}] [expr {$y0 + 59}] [expr {$xc0 + 372}] [expr {$y0 + 64}]
        paint metal2
        box [expr {$xc0 + 48}] [expr {$y0 + 68}] [expr {$xc0 + 372}] [expr {$y0 + 73}]
        paint metal2
        box [expr {$xc0 + 58}] [expr {$y0 + 77}] 793 [expr {$y0 + 82}]
        paint metal2
        box [expr {$xc0 + 68}] [expr {$y0 + 86}] [expr {$xc0 + 372}] [expr {$y0 + 91}]
        paint metal2

        box [expr {$xc0 + 8}]  [expr {$y0 + 32}] [expr {$xc0 + 13}] [expr {$y0 + 37}]
        paint m2c
        box [expr {$xc0 + 18}] [expr {$y0 + 41}] [expr {$xc0 + 23}] [expr {$y0 + 46}]
        paint m2c
        box [expr {$xc0 + 28}] [expr {$y0 + 50}] [expr {$xc0 + 33}] [expr {$y0 + 55}]
        paint m2c
        box [expr {$xc0 + 38}] [expr {$y0 + 59}] [expr {$xc0 + 43}] [expr {$y0 + 64}]
        paint m2c
        box [expr {$xc0 + 48}] [expr {$y0 + 68}] [expr {$xc0 + 53}] [expr {$y0 + 73}]
        paint m2c
        box [expr {$xc0 + 58}] [expr {$y0 + 77}] [expr {$xc0 + 63}] [expr {$y0 + 82}]
        paint m2c
        box [expr {$xc0 + 68}] [expr {$y0 + 86}] [expr {$xc0 + 73}] [expr {$y0 + 91}]
        paint m2c

        set x_cur [draw_cla_branch $x_cur $y0 {86} 1 0]
        set x_cur [draw_cla_branch $x_cur $y0 {77 68} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {77 59 50} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {77 59 41 32} 0 1]

    } elseif {$bit == 3} {
        box [expr {$xc0 + 8}]  [expr {$y0 + 32}] [expr {$xc0 + 464}] [expr {$y0 + 37}]
        paint metal2
        box [expr {$xc0 + 18}] [expr {$y0 + 41}] [expr {$xc0 + 464}] [expr {$y0 + 46}]
        paint metal2
        box [expr {$xc0 + 28}] [expr {$y0 + 50}] [expr {$xc0 + 464}] [expr {$y0 + 55}]
        paint metal2
        box [expr {$xc0 + 38}] [expr {$y0 + 59}] [expr {$xc0 + 464}] [expr {$y0 + 64}]
        paint metal2
        box [expr {$xc0 + 48}] [expr {$y0 + 68}] [expr {$xc0 + 464}] [expr {$y0 + 73}]
        paint metal2
        box [expr {$xc0 + 58}] [expr {$y0 + 77}] [expr {$xc0 + 464}] [expr {$y0 + 82}]
        paint metal2
        box [expr {$xc0 + 68}] [expr {$y0 + 86}] [expr {$xc0 + 464}] [expr {$y0 + 91}]
        paint metal2
        box [expr {$xc0 + 78}] [expr {$y0 + 95}] 793 [expr {$y0 + 100}]
        paint metal2
        box [expr {$xc0 + 88}] [expr {$y0 + 104}] [expr {$xc0 + 464}] [expr {$y0 + 109}]
        paint metal2

        box [expr {$xc0 + 8}]  [expr {$y0 + 32}] [expr {$xc0 + 13}] [expr {$y0 + 37}]
        paint m2c
        box [expr {$xc0 + 18}] [expr {$y0 + 41}] [expr {$xc0 + 23}] [expr {$y0 + 46}]
        paint m2c
        box [expr {$xc0 + 28}] [expr {$y0 + 50}] [expr {$xc0 + 33}] [expr {$y0 + 55}]
        paint m2c
        box [expr {$xc0 + 38}] [expr {$y0 + 59}] [expr {$xc0 + 43}] [expr {$y0 + 64}]
        paint m2c
        box [expr {$xc0 + 48}] [expr {$y0 + 68}] [expr {$xc0 + 53}] [expr {$y0 + 73}]
        paint m2c
        box [expr {$xc0 + 58}] [expr {$y0 + 77}] [expr {$xc0 + 63}] [expr {$y0 + 82}]
        paint m2c
        box [expr {$xc0 + 68}] [expr {$y0 + 86}] [expr {$xc0 + 73}] [expr {$y0 + 91}]
        paint m2c
        box [expr {$xc0 + 78}] [expr {$y0 + 95}] [expr {$xc0 + 83}] [expr {$y0 + 100}]
        paint m2c
        box [expr {$xc0 + 88}] [expr {$y0 + 104}] [expr {$xc0 + 93}] [expr {$y0 + 109}]
        paint m2c

        set x_cur [draw_cla_branch $x_cur $y0 {104} 1 0]
        set x_cur [draw_cla_branch $x_cur $y0 {95 86} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {95 77 68} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {95 77 59 50} 0 0]
        set x_cur [draw_cla_branch $x_cur $y0 {95 77 59 41 32} 0 1]
    }

    # HI-DRIVE CLA OUTPUT INVERTER (Wp = 24l at y0+118..142, Wn = 11l at y0+9..20)
    set x_inv [expr {$bit < 3 ? ($x_cur + 12) : ($xc0 + 486)}]
    box [expr {$xc0 + 120}] [expr {$y0 + 23}] [expr {$x_inv - 5}] [expr {$y0 + 28}]
    paint metal2

    box $x_inv [expr {$y0 + 118}] [expr {$x_inv + 20}] [expr {$y0 + 142}]
    paint pdiff
    box $x_inv [expr {$y0 + 9}] [expr {$x_inv + 20}] [expr {$y0 + 20}]
    paint ndiff

    box [expr {$x_inv + 9}] [expr {$y0 + 7}] [expr {$x_inv + 11}] [expr {$y0 + 145}]
    paint poly
    box [expr {$x_inv - 10}] [expr {$y0 + 23}] [expr {$x_inv + 11}] [expr {$y0 + 27}]
    paint poly
    box [expr {$x_inv - 10}] [expr {$y0 + 23}] [expr {$x_inv - 6}] [expr {$y0 + 27}]
    paint pc
    box [expr {$x_inv - 10}] [expr {$y0 + 23}] [expr {$x_inv - 5}] [expr {$y0 + 28}]
    paint m2c

    box $x_inv [expr {$y0 + 118}] [expr {$x_inv + 4}] [expr {$y0 + 142}]
    paint pdc
    box $x_inv [expr {$y0 + 9}] [expr {$x_inv + 4}] [expr {$y0 + 20}]
    paint ndc
    box $x_inv [expr {$y0 + 142}] [expr {$x_inv + 4}] [expr {$y0 + 148}]
    paint metal1
    box $x_inv [expr {$y0 + 6}] [expr {$x_inv + 4}] [expr {$y0 + 9}]
    paint metal1

    box [expr {$x_inv + 16}] [expr {$y0 + 118}] [expr {$x_inv + 20}] [expr {$y0 + 142}]
    paint pdc
    box [expr {$x_inv + 16}] [expr {$y0 + 9}] [expr {$x_inv + 20}] [expr {$y0 + 20}]
    paint ndc
    box [expr {$x_inv + 16}] [expr {$y0 + 9}] [expr {$x_inv + 20}] [expr {$y0 + 142}]
    paint metal1

    set c_next [expr {$bit + 1}]
    if {$bit < 3} {
        box [expr {$x_inv + 16}] [expr {$y0 + 65}] [expr {$x_inv + 20}] [expr {$y0 + 70}]
        label C${c_next} center metal1

        set next_y0 [expr {($bit + 1) * 160}]
        box [expr {$x_inv + 16}] [expr {$y0 + 113}] [expr {$x_inv + 21}] [expr {$y0 + 118}]
        paint m2c
        box [expr {$x_inv + 16}] [expr {$y0 + 113}] 805 [expr {$y0 + 118}]
        paint metal2
        box 800 [expr {$y0 + 113}] 805 [expr {$next_y0 + 43}]
        paint metal2
        box 800 [expr {$next_y0 + 38}] [expr {$xs0 + 106}] [expr {$next_y0 + 43}]
        paint metal2
    } else {
        box [expr {$x_inv + 16}] [expr {$y0 + 65}] [expr {$x_inv + 20}] [expr {$y0 + 70}]
        label C4_comb center metal1
    }

    if {$bit == 0} {
        box 788 41 793 52
        paint metal2
        box 788 47 [expr {$xs0 + 97}] 52
        paint metal2

        box 800 32 805 43
        paint metal2
        box 800 38 [expr {$xs0 + 106}] 43
        paint metal2
    } else {
        set py_top [expr {$y0 + 41 + $bit * 18 + 5}]
        box 788 [expr {$y0 + 47}] 793 $py_top
        paint metal2
        box 788 [expr {$y0 + 47}] [expr {$xs0 + 97}] [expr {$y0 + 52}]
        paint metal2
    }

    # =====================================================================
    # PART C: ULTRA-OPTIMIZED 4-BIT SUM BLOCK SLICE
    # =====================================================================
    box $xs0 [expr {$y0 + 50}] [expr {$xs0 + 164}] [expr {$y0 + 94}]
    paint nwell

    box [expr {$xs0 + 8}] [expr {$y0 + 82}] [expr {$xs0 + 164}] [expr {$y0 + 88}]
    paint metal1
    box [expr {$xs0 + 10}] [expr {$y0 + 83}] [expr {$xs0 + 158}] [expr {$y0 + 87}]
    paint nsc

    box $xs0 [expr {$y0 + 0}] [expr {$xs0 + 156}] [expr {$y0 + 6}]
    paint metal1
    box [expr {$xs0 + 6}] [expr {$y0 + 1}] [expr {$xs0 + 154}] [expr {$y0 + 5}]
    paint psc

    # Sum Stage 1: Boosted InvP (Wp = 20l at y0+56..76, Wn = 11l at y0+9..20)
    box [expr {$xs0 + 8}] [expr {$y0 + 56}] [expr {$xs0 + 31}] [expr {$y0 + 76}]
    paint pdiff
    box [expr {$xs0 + 8}] [expr {$y0 + 9}] [expr {$xs0 + 31}] [expr {$y0 + 20}]
    paint ndiff

    box [expr {$xs0 + 18}] [expr {$y0 + 7}] [expr {$xs0 + 20}] [expr {$y0 + 79}]
    paint poly

    box [expr {$xs0 + 8}] [expr {$y0 + 56}] [expr {$xs0 + 12}] [expr {$y0 + 76}]
    paint pdc
    box [expr {$xs0 + 27}] [expr {$y0 + 56}] [expr {$xs0 + 31}] [expr {$y0 + 76}]
    paint pdc
    box [expr {$xs0 + 8}] [expr {$y0 + 9}] [expr {$xs0 + 12}] [expr {$y0 + 20}]
    paint ndc
    box [expr {$xs0 + 27}] [expr {$y0 + 9}] [expr {$xs0 + 31}] [expr {$y0 + 20}]
    paint ndc

    box [expr {$xs0 + 8}] [expr {$y0 + 76}] [expr {$xs0 + 12}] [expr {$y0 + 82}]
    paint metal1
    box [expr {$xs0 + 8}] [expr {$y0 + 6}] [expr {$xs0 + 12}] [expr {$y0 + 9}]
    paint metal1
    box [expr {$xs0 + 27}] [expr {$y0 + 9}] [expr {$xs0 + 31}] [expr {$y0 + 76}]
    paint metal1

    # Sum Stage 2: Boosted XNOR TG (Wp = 20l at y0+56..76, Wn = 6l)
    box [expr {$xs0 + 42}] [expr {$y0 + 56}] [expr {$xs0 + 65}] [expr {$y0 + 76}]
    paint pdiff
    box [expr {$xs0 + 42}] [expr {$y0 + 10}] [expr {$xs0 + 65}] [expr {$y0 + 16}]
    paint ndiff

    box [expr {$xs0 + 52}] [expr {$y0 + 29}] [expr {$xs0 + 54}] [expr {$y0 + 79}]
    paint poly
    box [expr {$xs0 + 52}] [expr {$y0 + 7}] [expr {$xs0 + 54}] [expr {$y0 + 19}]
    paint poly
    box [expr {$xs0 + 52}] [expr {$y0 + 7}] [expr {$xs0 + 73}] [expr {$y0 + 9}]
    paint poly
    box [expr {$xs0 + 71}] [expr {$y0 + 7}] [expr {$xs0 + 73}] [expr {$y0 + 52}]
    paint poly

    box [expr {$xs0 + 42}] [expr {$y0 + 56}] [expr {$xs0 + 46}] [expr {$y0 + 76}]
    paint pdc
    box [expr {$xs0 + 61}] [expr {$y0 + 56}] [expr {$xs0 + 65}] [expr {$y0 + 76}]
    paint pdc
    box [expr {$xs0 + 42}] [expr {$y0 + 10}] [expr {$xs0 + 46}] [expr {$y0 + 16}]
    paint ndc
    box [expr {$xs0 + 61}] [expr {$y0 + 10}] [expr {$xs0 + 65}] [expr {$y0 + 16}]
    paint ndc

    box [expr {$xs0 + 42}] [expr {$y0 + 10}] [expr {$xs0 + 46}] [expr {$y0 + 76}]
    paint metal1
    box [expr {$xs0 + 61}] [expr {$y0 + 10}] [expr {$xs0 + 65}] [expr {$y0 + 76}]
    paint metal1

    # Sum Stage 3: XNOR Pass Pair (Wp = 16l, Wn = 8l at y0+9..17)
    box [expr {$xs0 + 92}] [expr {$y0 + 60}] [expr {$xs0 + 115}] [expr {$y0 + 76}]
    paint pdiff
    box [expr {$xs0 + 92}] [expr {$y0 + 9}] [expr {$xs0 + 115}] [expr {$y0 + 17}]
    paint ndiff

    box [expr {$xs0 + 102}] [expr {$y0 + 7}] [expr {$xs0 + 104}] [expr {$y0 + 79}]
    paint poly

    box [expr {$xs0 + 92}] [expr {$y0 + 60}] [expr {$xs0 + 96}] [expr {$y0 + 76}]
    paint pdc
    box [expr {$xs0 + 111}] [expr {$y0 + 60}] [expr {$xs0 + 115}] [expr {$y0 + 76}]
    paint pdc
    box [expr {$xs0 + 92}] [expr {$y0 + 9}] [expr {$xs0 + 96}] [expr {$y0 + 17}]
    paint ndc
    box [expr {$xs0 + 111}] [expr {$y0 + 9}] [expr {$xs0 + 115}] [expr {$y0 + 17}]
    paint ndc

    box [expr {$xs0 + 111}] [expr {$y0 + 9}] [expr {$xs0 + 115}] [expr {$y0 + 76}]
    paint metal1
    box [expr {$xs0 + 82}] [expr {$y0 + 60}] [expr {$xs0 + 96}] [expr {$y0 + 64}]
    paint metal1
    box [expr {$xs0 + 82}] [expr {$y0 + 29}] [expr {$xs0 + 86}] [expr {$y0 + 64}]
    paint metal1
    box [expr {$xs0 + 92}] [expr {$y0 + 9}] [expr {$xs0 + 96}] [expr {$y0 + 52}]
    paint metal1

    # Sum Stage 4: Boosted Output Inverter (Wp = 21l at y0+56..77, Wn = 11l at y0+9..20)
    box [expr {$xs0 + 132}] [expr {$y0 + 56}] [expr {$xs0 + 150}] [expr {$y0 + 77}]
    paint pdiff
    box [expr {$xs0 + 132}] [expr {$y0 + 9}] [expr {$xs0 + 150}] [expr {$y0 + 20}]
    paint ndiff

    box [expr {$xs0 + 140}] [expr {$y0 + 7}] [expr {$xs0 + 142}] [expr {$y0 + 80}]
    paint poly
    box [expr {$xs0 + 124}] [expr {$y0 + 20}] [expr {$xs0 + 128}] [expr {$y0 + 28}]
    paint poly
    box [expr {$xs0 + 124}] [expr {$y0 + 24}] [expr {$xs0 + 142}] [expr {$y0 + 28}]
    paint poly
    box [expr {$xs0 + 124}] [expr {$y0 + 20}] [expr {$xs0 + 128}] [expr {$y0 + 24}]
    paint pc

    box [expr {$xs0 + 132}] [expr {$y0 + 56}] [expr {$xs0 + 136}] [expr {$y0 + 77}]
    paint pdc
    box [expr {$xs0 + 146}] [expr {$y0 + 56}] [expr {$xs0 + 150}] [expr {$y0 + 77}]
    paint pdc
    box [expr {$xs0 + 132}] [expr {$y0 + 9}] [expr {$xs0 + 136}] [expr {$y0 + 20}]
    paint ndc
    box [expr {$xs0 + 146}] [expr {$y0 + 9}] [expr {$xs0 + 150}] [expr {$y0 + 20}]
    paint ndc

    box [expr {$xs0 + 132}] [expr {$y0 + 77}] [expr {$xs0 + 136}] [expr {$y0 + 82}]
    paint metal1
    box [expr {$xs0 + 132}] [expr {$y0 + 6}] [expr {$xs0 + 136}] [expr {$y0 + 9}]
    paint metal1
    box [expr {$xs0 + 146}] [expr {$y0 + 9}] [expr {$xs0 + 150}] [expr {$y0 + 77}]
    paint metal1

    box [expr {$xs0 + 17}] [expr {$y0 + 47}] [expr {$xs0 + 21}] [expr {$y0 + 51}]
    paint pc
    box [expr {$xs0 + 17}] [expr {$y0 + 47}] [expr {$xs0 + 22}] [expr {$y0 + 52}]
    paint m2c
    box [expr {$xs0 + 70}] [expr {$y0 + 47}] [expr {$xs0 + 74}] [expr {$y0 + 51}]
    paint pc
    box [expr {$xs0 + 70}] [expr {$y0 + 47}] [expr {$xs0 + 75}] [expr {$y0 + 52}]
    paint m2c
    box [expr {$xs0 + 92}] [expr {$y0 + 47}] [expr {$xs0 + 97}] [expr {$y0 + 52}]
    paint m2c

    box [expr {$xs0 + 41}] [expr {$y0 + 38}] [expr {$xs0 + 46}] [expr {$y0 + 43}]
    paint m2c
    box [expr {$xs0 + 101}] [expr {$y0 + 38}] [expr {$xs0 + 105}] [expr {$y0 + 42}]
    paint pc
    box [expr {$xs0 + 101}] [expr {$y0 + 38}] [expr {$xs0 + 106}] [expr {$y0 + 43}]
    paint m2c

    box [expr {$xs0 + 27}] [expr {$y0 + 29}] [expr {$xs0 + 87}] [expr {$y0 + 34}]
    paint metal2
    box [expr {$xs0 + 27}] [expr {$y0 + 29}] [expr {$xs0 + 32}] [expr {$y0 + 34}]
    paint m2c
    box [expr {$xs0 + 51}] [expr {$y0 + 29}] [expr {$xs0 + 55}] [expr {$y0 + 33}]
    paint pc
    box [expr {$xs0 + 51}] [expr {$y0 + 29}] [expr {$xs0 + 56}] [expr {$y0 + 34}]
    paint m2c
    box [expr {$xs0 + 82}] [expr {$y0 + 29}] [expr {$xs0 + 87}] [expr {$y0 + 34}]
    paint m2c

    box [expr {$xs0 + 61}] [expr {$y0 + 20}] [expr {$xs0 + 129}] [expr {$y0 + 25}]
    paint metal2
    box [expr {$xs0 + 61}] [expr {$y0 + 20}] [expr {$xs0 + 66}] [expr {$y0 + 25}]
    paint m2c
    box [expr {$xs0 + 111}] [expr {$y0 + 20}] [expr {$xs0 + 116}] [expr {$y0 + 25}]
    paint m2c
    box [expr {$xs0 + 124}] [expr {$y0 + 20}] [expr {$xs0 + 129}] [expr {$y0 + 25}]
    paint m2c

    box [expr {$xs0 + 146}] [expr {$y0 + 38}] [expr {$xs0 + 150}] [expr {$y0 + 43}]
    label S${bit}_comb center metal1

    # PART D: OUTPUT TSPC DFF + 20l/10l OUTPUT LOAD INVERTER FOR S_bit
    draw_tspc_dff $xdffo $y0 "" "S${bit}" 1 "S${bit}_inv"

    box [expr {$xs0 + 146}] [expr {$y0 + 47}] [expr {$xs0 + 151}] [expr {$y0 + 52}]
    paint m2c
    box [expr {$xs0 + 146}] [expr {$y0 + 47}] [expr {$xdffo + 22}] [expr {$y0 + 52}]
    paint metal2
}

# Extra Input TSPC DFF for C0 (y_base = -96)
draw_tspc_dff $xdffb -96 "C0_in" "" 0 ""
box -44 -67 -39 -62
paint m2c
box -44 -67 [expr {$xc0 + 13}] -62
paint metal2
box [expr {$xc0 + 8}] -67 [expr {$xc0 + 13}] -62
paint m2c

# Extra Output TSPC DFF + 20l/10l Load Inverter for C4 (y_base = 576)
draw_tspc_dff $xdffo 576 "" "C4" 1 "C4_inv"
box 762 590 767 595
paint m2c
box 762 590 805 595
paint metal2
box 800 590 805 628
paint metal2
box 800 623 [expr {$xdffo + 22}] 628
paint metal2

# =========================================================================
# CLA LEFT VERTICAL METAL1 SPINE WITH STAGGERED NON-OVERLAPPING LABELS
# =========================================================================
box [expr {$xc0 + 8}]  -67 [expr {$xc0 + 12}] 517
paint metal1
box [expr {$xc0 + 8}]  20  [expr {$xc0 + 12}] 24
label C0 center metal1

box [expr {$xc0 + 18}] -14 [expr {$xc0 + 22}] 526
paint metal1
box [expr {$xc0 + 18}] 80  [expr {$xc0 + 22}] 84
label P0 center metal1

box [expr {$xc0 + 28}] -23 [expr {$xc0 + 32}] 535
paint metal1
box [expr {$xc0 + 28}] 50  [expr {$xc0 + 32}] 54
label G0 center metal1

box [expr {$xc0 + 38}] 146 [expr {$xc0 + 42}] 544
paint metal1
box [expr {$xc0 + 38}] 240 [expr {$xc0 + 42}] 244
label P1 center metal1

box [expr {$xc0 + 48}] 137 [expr {$xc0 + 52}] 553
paint metal1
box [expr {$xc0 + 48}] 210 [expr {$xc0 + 52}] 214
label G1 center metal1

box [expr {$xc0 + 58}] 306 [expr {$xc0 + 62}] 562
paint metal1
box [expr {$xc0 + 58}] 400 [expr {$xc0 + 62}] 404
label P2 center metal1

box [expr {$xc0 + 68}] 297 [expr {$xc0 + 72}] 571
paint metal1
box [expr {$xc0 + 68}] 370 [expr {$xc0 + 72}] 374
label G2 center metal1

box [expr {$xc0 + 78}] 466 [expr {$xc0 + 82}] 580
paint metal1
box [expr {$xc0 + 78}] 560 [expr {$xc0 + 82}] 564
label P3 center metal1

box [expr {$xc0 + 88}] 457 [expr {$xc0 + 92}] 589
paint metal1
box [expr {$xc0 + 88}] 530 [expr {$xc0 + 92}] 534
label G3 center metal1

# =========================================================================
# CENTER-TAPPED CLOSED CLOCK RING & LOW-IR-DROP POWER GRID
# =========================================================================
box -476 -118 -472 678
paint metal1
box -246 -118 -242 678
paint metal1
box 990  -118 994  678
paint metal1

box -476 -118 995 -110
paint metal2
box -476 -118 -471 -113
paint m2c
box -246 -118 -241 -113
paint m2c
box 990  -118 995  -113
paint m2c

box -476 670 995 678
paint metal2
box -476 673 -471 678
paint m2c
box -246 673 -241 678
paint m2c
box 990  -118 995  -113
paint m2c
box 990  673 995  678
paint m2c

box 256 -118 264 -110
label clk center metal2

box -460 -136 -456 568
paint metal1
box -230 -136 -226 568
paint metal1
box 0    -136 4    568
paint metal1
box 360  -136 364  634
paint metal1
box 820  -136 824  568
paint metal1
box 1006 -136 1010 664
paint metal1
box -460 -136 1010 -124
paint metal1

box 0 -136 12 -124
label gnd center metal1

box -260 0   -256 696
paint metal1
box -30  -96 -26  696
paint metal1
box 240  0   244  696
paint metal1
box 776  0   780  696
paint metal1
box 980  0   984  696
paint metal1
box 1242 0   1246 696
paint metal1
box -260 684 1246 696
paint metal1

box 240 684 252 696
label vdd center metal1

select top cell
box -550 -200 1350 750
select area labels
catch {
    setlabel font FreeSans
    setlabel size 28lambda
}
select clear

view
drc check
drc catchup
drc count

save cla_adder_4bit
extract all
ext2spice lvs
ext2spice cthresh 0.01
ext2spice rthresh 1
ext2spice -o cla_adder_4bit_postlayout.spice