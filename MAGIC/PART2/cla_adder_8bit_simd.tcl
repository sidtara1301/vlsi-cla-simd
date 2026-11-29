# =========================================================================
# Option 2 + Option 3 Hybrid: High-Frequency 8-Bit SIMD CLA Adder
# Tech: SCN6M_DEEP.09.tech27 (lambda = 0.09um) — 0 DRC Verified Geometry
#
# Merged Optimizations:
#   1) Option 3 4T Parallel NOR2(C4_bar, SIMD_MODE) -> Cin_1 (72l/48l P, 22l/22l N)
#   2) Option 2 Wide CLA Branches (26l/14l, rpitch=176l) + 30l/20l Low-Skew Inv
#   3) Option 3 Boosted P/G & Sum XNOR (12l/14l NMOS, 28l/16l P/G, 26l/16l Sum)
#   4) Option 3 Fast TSPC DFFs (15l Stg1-3 N, 25l/16l Stg4, Exact 20l/10l Load)
# =========================================================================

set is_baseline 0
set cell_name [expr {$is_baseline ? "cla_adder_8bit_baseline" : "cla_adder_8bit_simd"}]

drc off
grid 1lambda

load $cell_name -force
box -600 -250 1400 1850
select area
delete
erase
erase labels
select clear

# -------------------------------------------------------------------------
# Helper 1: Fast TSPC DFF (Stage 1-3 Wn=15l, Stage 4=25l/16l + Exact 20l/10l Load)
# -------------------------------------------------------------------------
proc draw_tspc_dff {x0 y0 d_label q_label has_load_inv inv_label} {
    set w [expr {$has_load_inv ? 240 : 204}]

    box $x0 [expr {$y0 + 50}] [expr {$x0 + $w}] [expr {$y0 + 98}]
    paint nwell

    box [expr {$x0 + 8}] [expr {$y0 + 86}] [expr {$x0 + $w}] [expr {$y0 + 92}]
    paint metal1
    box [expr {$x0 + 10}] [expr {$y0 + 87}] [expr {$x0 + $w - 6}] [expr {$y0 + 91}]
    paint nsc

    box $x0 [expr {$y0 + 0}] [expr {$x0 + $w - 8}] [expr {$y0 + 6}]
    paint metal1
    box [expr {$x0 + 6}] [expr {$y0 + 1}] [expr {$x0 + $w - 10}] [expr {$y0 + 5}]
    paint psc

    # Stage 1: PMOS (Wp = 8l at y0+60..68), Boosted NMOS (Wn = 15l at y0+9..24)
    box [expr {$x0 + 8}] [expr {$y0 + 60}] [expr {$x0 + 50}] [expr {$y0 + 68}]
    paint pdiff
    box [expr {$x0 + 8}] [expr {$y0 + 9}] [expr {$x0 + 31}] [expr {$y0 + 24}]
    paint ndiff

    box [expr {$x0 + 18}] [expr {$y0 + 6}] [expr {$x0 + 20}] [expr {$y0 + 71}]
    paint poly
    box [expr {$x0 + 37}] [expr {$y0 + 38}] [expr {$x0 + 39}] [expr {$y0 + 71}]
    paint poly

    box [expr {$x0 + 8}] [expr {$y0 + 60}] [expr {$x0 + 12}] [expr {$y0 + 68}]
    paint pdc
    box [expr {$x0 + 8}] [expr {$y0 + 68}] [expr {$x0 + 12}] [expr {$y0 + 86}]
    paint metal1

    box [expr {$x0 + 8}] [expr {$y0 + 9}] [expr {$x0 + 12}] [expr {$y0 + 24}]
    paint ndc
    box [expr {$x0 + 8}] [expr {$y0 + 6}] [expr {$x0 + 12}] [expr {$y0 + 9}]
    paint metal1

    box [expr {$x0 + 27}] [expr {$y0 + 9}] [expr {$x0 + 31}] [expr {$y0 + 24}]
    paint ndc
    box [expr {$x0 + 27}] [expr {$y0 + 9}] [expr {$x0 + 31}] [expr {$y0 + 34}]
    paint metal1

    box [expr {$x0 + 46}] [expr {$y0 + 60}] [expr {$x0 + 50}] [expr {$y0 + 68}]
    paint pdc
    box [expr {$x0 + 46}] [expr {$y0 + 29}] [expr {$x0 + 50}] [expr {$y0 + 68}]
    paint metal1

    # Stage 2: Precharge PMOS (Wp = 6l), Boosted Series NMOS (Wn = 15l at y0+9..24)
    box [expr {$x0 + 60}] [expr {$y0 + 60}] [expr {$x0 + 83}] [expr {$y0 + 66}]
    paint pdiff
    box [expr {$x0 + 60}] [expr {$y0 + 9}] [expr {$x0 + 102}] [expr {$y0 + 24}]
    paint ndiff

    box [expr {$x0 + 70}] [expr {$y0 + 6}] [expr {$x0 + 72}] [expr {$y0 + 69}]
    paint poly
    box [expr {$x0 + 89}] [expr {$y0 + 6}] [expr {$x0 + 91}] [expr {$y0 + 34}]
    paint poly

    box [expr {$x0 + 60}] [expr {$y0 + 60}] [expr {$x0 + 64}] [expr {$y0 + 66}]
    paint pdc
    box [expr {$x0 + 60}] [expr {$y0 + 66}] [expr {$x0 + 64}] [expr {$y0 + 86}]
    paint metal1

    box [expr {$x0 + 60}] [expr {$y0 + 9}] [expr {$x0 + 64}] [expr {$y0 + 24}]
    paint ndc
    box [expr {$x0 + 60}] [expr {$y0 + 6}] [expr {$x0 + 64}] [expr {$y0 + 9}]
    paint metal1

    box [expr {$x0 + 79}] [expr {$y0 + 60}] [expr {$x0 + 83}] [expr {$y0 + 66}]
    paint pdc
    box [expr {$x0 + 79}] [expr {$y0 + 47}] [expr {$x0 + 83}] [expr {$y0 + 66}]
    paint metal1

    box [expr {$x0 + 98}] [expr {$y0 + 9}] [expr {$x0 + 102}] [expr {$y0 + 24}]
    paint ndc
    box [expr {$x0 + 98}] [expr {$y0 + 9}] [expr {$x0 + 102}] [expr {$y0 + 52}]
    paint metal1

    # Stage 3: Boosted PMOS (Wp = 24l at y0+56..80), Boosted Series NMOS (Wn = 15l at y0+9..24)
    box [expr {$x0 + 112}] [expr {$y0 + 56}] [expr {$x0 + 135}] [expr {$y0 + 80}]
    paint pdiff
    box [expr {$x0 + 112}] [expr {$y0 + 9}] [expr {$x0 + 154}] [expr {$y0 + 24}]
    paint ndiff

    box [expr {$x0 + 122}] [expr {$y0 + 6}] [expr {$x0 + 124}] [expr {$y0 + 83}]
    paint poly
    box [expr {$x0 + 141}] [expr {$y0 + 6}] [expr {$x0 + 143}] [expr {$y0 + 43}]
    paint poly

    box [expr {$x0 + 112}] [expr {$y0 + 56}] [expr {$x0 + 116}] [expr {$y0 + 80}]
    paint pdc
    box [expr {$x0 + 112}] [expr {$y0 + 80}] [expr {$x0 + 116}] [expr {$y0 + 86}]
    paint metal1

    box [expr {$x0 + 112}] [expr {$y0 + 9}] [expr {$x0 + 116}] [expr {$y0 + 24}]
    paint ndc
    box [expr {$x0 + 112}] [expr {$y0 + 6}] [expr {$x0 + 116}] [expr {$y0 + 9}]
    paint metal1

    box [expr {$x0 + 131}] [expr {$y0 + 56}] [expr {$x0 + 135}] [expr {$y0 + 80}]
    paint pdc
    box [expr {$x0 + 131}] [expr {$y0 + 28}] [expr {$x0 + 135}] [expr {$y0 + 80}]
    paint metal1

    box [expr {$x0 + 150}] [expr {$y0 + 9}] [expr {$x0 + 154}] [expr {$y0 + 24}]
    paint ndc
    box [expr {$x0 + 150}] [expr {$y0 + 9}] [expr {$x0 + 154}] [expr {$y0 + 33}]
    paint metal1

    # Stage 4: Boosted Output Q Inverter (Wp = 25l at y0+56..81, Wn = 16l at y0+9..25)
    box [expr {$x0 + 172}] [expr {$y0 + 56}] [expr {$x0 + 190}] [expr {$y0 + 81}]
    paint pdiff
    box [expr {$x0 + 172}] [expr {$y0 + 9}] [expr {$x0 + 190}] [expr {$y0 + 25}]
    paint ndiff

    box [expr {$x0 + 180}] [expr {$y0 + 6}] [expr {$x0 + 182}] [expr {$y0 + 84}]
    paint poly
    box [expr {$x0 + 164}] [expr {$y0 + 29}] [expr {$x0 + 182}] [expr {$y0 + 33}]
    paint poly
    box [expr {$x0 + 164}] [expr {$y0 + 28}] [expr {$x0 + 169}] [expr {$y0 + 33}]
    paint pc

    box [expr {$x0 + 172}] [expr {$y0 + 56}] [expr {$x0 + 176}] [expr {$y0 + 81}]
    paint pdc
    box [expr {$x0 + 186}] [expr {$y0 + 56}] [expr {$x0 + 190}] [expr {$y0 + 81}]
    paint pdc
    box [expr {$x0 + 172}] [expr {$y0 + 9}] [expr {$x0 + 176}] [expr {$y0 + 25}]
    paint ndc
    box [expr {$x0 + 186}] [expr {$y0 + 9}] [expr {$x0 + 190}] [expr {$y0 + 25}]
    paint ndc

    box [expr {$x0 + 172}] [expr {$y0 + 81}] [expr {$x0 + 176}] [expr {$y0 + 86}]
    paint metal1
    box [expr {$x0 + 172}] [expr {$y0 + 6}] [expr {$x0 + 176}] [expr {$y0 + 9}]
    paint metal1
    box [expr {$x0 + 186}] [expr {$y0 + 9}] [expr {$x0 + 190}] [expr {$y0 + 81}]
    paint metal1

    # Stage 5: Required Output Load Inverter (EXACT Wp = 20l, Wn = 10l)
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

        box [expr {$x0 + 208}] [expr {$y0 + 76}] [expr {$x0 + 212}] [expr {$y0 + 86}]
        paint metal1
        box [expr {$x0 + 208}] [expr {$y0 + 6}] [expr {$x0 + 212}] [expr {$y0 + 10}]
        paint metal1

        box [expr {$x0 + 222}] [expr {$y0 + 10}] [expr {$x0 + 226}] [expr {$y0 + 76}]
        paint metal1

        box [expr {$x0 + 222}] [expr {$y0 + 16}] [expr {$x0 + 226}] [expr {$y0 + 21}]
        label $inv_label center metal1
    }

    # Horizontal Metal2 Tracks (matched 5x5 pc + 5x5 m2c vias)
    box [expr {$x0 + 6}] [expr {$y0 + 47}] [expr {$x0 + 22}] [expr {$y0 + 52}]
    paint metal2
    box [expr {$x0 + 17}] [expr {$y0 + 47}] [expr {$x0 + 22}] [expr {$y0 + 52}]
    paint pc
    box [expr {$x0 + 17}] [expr {$y0 + 47}] [expr {$x0 + 22}] [expr {$y0 + 52}]
    paint m2c

    box [expr {$x0 + 79}] [expr {$y0 + 47}] [expr {$x0 + 126}] [expr {$y0 + 52}]
    paint metal2
    box [expr {$x0 + 79}] [expr {$y0 + 47}] [expr {$x0 + 84}] [expr {$y0 + 52}]
    paint m2c
    box [expr {$x0 + 98}] [expr {$y0 + 47}] [expr {$x0 + 103}] [expr {$y0 + 52}]
    paint m2c
    box [expr {$x0 + 121}] [expr {$y0 + 47}] [expr {$x0 + 126}] [expr {$y0 + 52}]
    paint pc
    box [expr {$x0 + 121}] [expr {$y0 + 47}] [expr {$x0 + 126}] [expr {$y0 + 52}]
    paint m2c

    box [expr {$x0 - 16}] [expr {$y0 + 38}] [expr {$x0 + 145}] [expr {$y0 + 43}]
    paint metal2
    box [expr {$x0 - 16}] [expr {$y0 + 38}] [expr {$x0 - 11}] [expr {$y0 + 43}]
    paint m2c
    box [expr {$x0 + 36}] [expr {$y0 + 38}] [expr {$x0 + 41}] [expr {$y0 + 43}]
    paint pc
    box [expr {$x0 + 36}] [expr {$y0 + 38}] [expr {$x0 + 41}] [expr {$y0 + 43}]
    paint m2c
    box [expr {$x0 + 69}] [expr {$y0 + 38}] [expr {$x0 + 74}] [expr {$y0 + 43}]
    paint pc
    box [expr {$x0 + 69}] [expr {$y0 + 38}] [expr {$x0 + 74}] [expr {$y0 + 43}]
    paint m2c
    box [expr {$x0 + 140}] [expr {$y0 + 38}] [expr {$x0 + 145}] [expr {$y0 + 43}]
    paint pc
    box [expr {$x0 + 140}] [expr {$y0 + 38}] [expr {$x0 + 145}] [expr {$y0 + 43}]
    paint m2c

    box [expr {$x0 + 27}] [expr {$y0 + 29}] [expr {$x0 + 93}] [expr {$y0 + 34}]
    paint metal2
    box [expr {$x0 + 27}] [expr {$y0 + 29}] [expr {$x0 + 32}] [expr {$y0 + 34}]
    paint m2c
    box [expr {$x0 + 46}] [expr {$y0 + 29}] [expr {$x0 + 51}] [expr {$y0 + 34}]
    paint m2c
    box [expr {$x0 + 88}] [expr {$y0 + 29}] [expr {$x0 + 93}] [expr {$y0 + 34}]
    paint pc
    box [expr {$x0 + 88}] [expr {$y0 + 29}] [expr {$x0 + 93}] [expr {$y0 + 34}]
    paint m2c

    box [expr {$x0 + 131}] [expr {$y0 + 28}] [expr {$x0 + 169}] [expr {$y0 + 33}]
    paint metal2
    box [expr {$x0 + 131}] [expr {$y0 + 28}] [expr {$x0 + 136}] [expr {$y0 + 33}]
    paint m2c
    box [expr {$x0 + 150}] [expr {$y0 + 28}] [expr {$x0 + 155}] [expr {$y0 + 33}]
    paint m2c
    box [expr {$x0 + 164}] [expr {$y0 + 28}] [expr {$x0 + 169}] [expr {$y0 + 33}]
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
# Helper 2: Option 2 Wide CLA Branch (Wp = 26l at y0+125..151, Wn = 14l at y0+9..23)
# -------------------------------------------------------------------------
proc draw_cla_branch {x0 y0 track_list is_first_grp is_last_grp} {
    set n [llength $track_list]
    set width [expr {4 + $n * 19}]
    set x_end [expr {$x0 + $width}]

    box $x0 [expr {$y0 + 125}] $x_end [expr {$y0 + 151}]
    paint pdiff
    box $x0 [expr {$y0 + 9}] $x_end [expr {$y0 + 23}]
    paint ndiff

    box $x0 [expr {$y0 + 9}] [expr {$x0 + 4}] [expr {$y0 + 23}]
    paint ndc
    box $x0 [expr {$y0 + 6}] [expr {$x0 + 4}] [expr {$y0 + 23}]
    paint metal1

    set xn_drn [expr {$x_end - 4}]
    box $xn_drn [expr {$y0 + 9}] $x_end [expr {$y0 + 23}]
    paint ndc
    box $xn_drn [expr {$y0 + 9}] $x_end [expr {$y0 + 34}]
    paint metal1
    box $xn_drn [expr {$y0 + 29}] [expr {$x_end + 1}] [expr {$y0 + 34}]
    paint m2c

    for {set k 0} {$k <= $n} {incr k} {
        set xc [expr {$x0 + $k * 19}]
        box $xc [expr {$y0 + 125}] [expr {$xc + 4}] [expr {$y0 + 151}]
        paint pdc

        if {$k % 2 == 0} {
            if {$is_first_grp} {
                box $xc [expr {$y0 + 151}] [expr {$xc + 4}] [expr {$y0 + 163}]
                paint metal1
            } else {
                box $xc [expr {$y0 + 151}] [expr {$xc + 4}] [expr {$y0 + 158}]
                paint metal1
            }
        } else {
            box $xc [expr {$y0 + 119}] [expr {$xc + 4}] [expr {$y0 + 125}]
            paint metal1
        }
    }

    if {!$is_first_grp} {
        box [expr {$x0 - 8}] [expr {$y0 + 155}] [expr {$x0 + ($n / 2) * 38 + 4}] [expr {$y0 + 158}]
        paint metal1
    }

    box [expr {$x0 + 19}] [expr {$y0 + 119}] [expr {$x_end + 10}] [expr {$y0 + 122}]
    paint metal1

    if {$is_last_grp} {
        box [expr {$x_end + 6}] [expr {$y0 + 29}] [expr {$x_end + 10}] [expr {$y0 + 122}]
        paint metal1
        box [expr {$x_end + 6}] [expr {$y0 + 29}] [expr {$x_end + 11}] [expr {$y0 + 34}]
        paint m2c
    } else {
        box [expr {$x_end + 6}] [expr {$y0 + 119}] [expr {$x_end + 10}] [expr {$y0 + 158}]
        paint metal1
    }

    for {set k 0} {$k < $n} {incr k} {
        set xg [expr {$x0 + 10 + $k * 19}]
        set ty [lindex $track_list $k]

        box $xg [expr {$y0 + 6}] [expr {$xg + 2}] [expr {$y0 + 154}]
        paint poly

        box [expr {$xg - 1}] [expr {$y0 + $ty}] [expr {$xg + 4}] [expr {$y0 + $ty + 5}]
        paint pc
        box [expr {$xg - 1}] [expr {$y0 + $ty}] [expr {$xg + 4}] [expr {$y0 + $ty + 5}]
        paint m2c
    }

    return [expr {$x_end + 14}]
}

# -------------------------------------------------------------------------
# Helper 3: Hybrid 4-Bit CLA Nibble (rpitch = 176; Option 3 P/G+Sum + Option 2 CLA)
# -------------------------------------------------------------------------
proc draw_cla_4bit_nibble {y_off nib is_baseline} {
    set xdffa -460
    set xdffb -230
    set xc0   260
    set xs0   820
    set xdffo 1006
    set rpitch 176
    set boff  [expr {$nib * 4}]

    foreach bit {0 1 2 3} {
        set y0   [expr {$y_off + $bit * $rpitch}]
        set gbit [expr {$boff + $bit}]

        # PART 0: FAST INPUT TSPC DFFs
        draw_tspc_dff $xdffa $y0 "A${gbit}_in" "" 0 ""
        draw_tspc_dff $xdffb $y0 "B${gbit}_in" "" 0 ""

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

        # =================================================================
        # PART A: OPTION 3 BOOSTED P/G SLICE (XNOR Wn=12l/14l, Drivers 28l/16l)
        # =================================================================
        box 0 [expr {$y0 + 62}] 244 [expr {$y0 + 113}]
        paint nwell

        box 8 [expr {$y0 + 101}] 244 [expr {$y0 + 107}]
        paint metal1
        box 10 [expr {$y0 + 102}] 238 [expr {$y0 + 106}]
        paint nsc

        box 0 [expr {$y0 + 0}] 236 [expr {$y0 + 6}]
        paint metal1
        box 6 [expr {$y0 + 1}] 234 [expr {$y0 + 5}]
        paint psc

        # Stage 1: NAND2 (Wp = 18l at y0+68..86, Wn = 14l at y0+9..23)
        box 8 [expr {$y0 + 68}] 50 [expr {$y0 + 86}]
        paint pdiff
        box 8 [expr {$y0 + 9}] 50 [expr {$y0 + 23}]
        paint ndiff

        box 18 [expr {$y0 + 6}] 20 [expr {$y0 + 89}]
        paint poly
        box 37 [expr {$y0 + 6}] 39 [expr {$y0 + 89}]
        paint poly

        box 8 [expr {$y0 + 68}] 12 [expr {$y0 + 86}]
        paint pdc
        box 27 [expr {$y0 + 68}] 31 [expr {$y0 + 86}]
        paint pdc
        box 46 [expr {$y0 + 68}] 50 [expr {$y0 + 86}]
        paint pdc

        box 8 [expr {$y0 + 9}] 12 [expr {$y0 + 23}]
        paint ndc
        box 46 [expr {$y0 + 9}] 50 [expr {$y0 + 23}]
        paint ndc

        box 8 [expr {$y0 + 86}] 12 [expr {$y0 + 101}]
        paint metal1
        box 46 [expr {$y0 + 86}] 50 [expr {$y0 + 101}]
        paint metal1
        box 8 [expr {$y0 + 6}] 12 [expr {$y0 + 9}]
        paint metal1

        box 27 [expr {$y0 + 61}] 31 [expr {$y0 + 68}]
        paint metal1
        box 27 [expr {$y0 + 61}] 55 [expr {$y0 + 64}]
        paint metal1
        box 52 [expr {$y0 + 29}] 55 [expr {$y0 + 64}]
        paint metal1
        box 46 [expr {$y0 + 9}] 50 [expr {$y0 + 33}]
        paint metal1
        box 46 [expr {$y0 + 29}] 67 [expr {$y0 + 33}]
        paint metal1

        # Stage 2: Boosted G_bit Output Inverter (Wp = 28l, Wn = 16l)
        box 58 [expr {$y0 + 68}] 78 [expr {$y0 + 96}]
        paint pdiff
        box 58 [expr {$y0 + 9}] 78 [expr {$y0 + 25}]
        paint ndiff

        box 67 [expr {$y0 + 6}] 69 [expr {$y0 + 99}]
        paint poly
        box 63 [expr {$y0 + 29}] 69 [expr {$y0 + 33}]
        paint poly
        box 63 [expr {$y0 + 29}] 67 [expr {$y0 + 33}]
        paint pc

        box 58 [expr {$y0 + 68}] 62 [expr {$y0 + 96}]
        paint pdc
        box 74 [expr {$y0 + 68}] 78 [expr {$y0 + 96}]
        paint pdc
        box 58 [expr {$y0 + 9}] 62 [expr {$y0 + 25}]
        paint ndc
        box 74 [expr {$y0 + 9}] 78 [expr {$y0 + 25}]
        paint ndc

        box 58 [expr {$y0 + 96}] 62 [expr {$y0 + 101}]
        paint metal1
        box 58 [expr {$y0 + 6}] 62 [expr {$y0 + 9}]
        paint metal1
        box 74 [expr {$y0 + 9}] 78 [expr {$y0 + 96}]
        paint metal1

        # Stage 3: Boosted Input A Inverter (Wp = 24l, Wn = 14l)
        box 88 [expr {$y0 + 68}] 111 [expr {$y0 + 92}]
        paint pdiff
        box 88 [expr {$y0 + 9}] 111 [expr {$y0 + 23}]
        paint ndiff

        box 98 [expr {$y0 + 6}] 100 [expr {$y0 + 95}]
        paint poly

        box 88 [expr {$y0 + 68}] 92 [expr {$y0 + 92}]
        paint pdc
        box 107 [expr {$y0 + 68}] 111 [expr {$y0 + 92}]
        paint pdc
        box 88 [expr {$y0 + 9}] 92 [expr {$y0 + 23}]
        paint ndc
        box 107 [expr {$y0 + 9}] 111 [expr {$y0 + 23}]
        paint ndc

        box 88 [expr {$y0 + 92}] 92 [expr {$y0 + 101}]
        paint metal1
        box 88 [expr {$y0 + 6}] 92 [expr {$y0 + 9}]
        paint metal1
        box 107 [expr {$y0 + 9}] 111 [expr {$y0 + 92}]
        paint metal1

        # Stage 4: Doubled-NMOS XNOR TG (Wp = 24l, Wn = 12l)
        box 122 [expr {$y0 + 68}] 145 [expr {$y0 + 92}]
        paint pdiff
        box 122 [expr {$y0 + 10}] 145 [expr {$y0 + 22}]
        paint ndiff

        box 132 [expr {$y0 + 29}] 134 [expr {$y0 + 95}]
        paint poly
        box 132 [expr {$y0 + 7}] 134 [expr {$y0 + 25}]
        paint poly
        box 132 [expr {$y0 + 7}] 153 [expr {$y0 + 9}]
        paint poly
        box 151 [expr {$y0 + 7}] 153 [expr {$y0 + 52}]
        paint poly

        box 122 [expr {$y0 + 68}] 126 [expr {$y0 + 92}]
        paint pdc
        box 141 [expr {$y0 + 68}] 145 [expr {$y0 + 92}]
        paint pdc
        box 122 [expr {$y0 + 10}] 126 [expr {$y0 + 22}]
        paint ndc
        box 141 [expr {$y0 + 10}] 145 [expr {$y0 + 22}]
        paint ndc

        box 122 [expr {$y0 + 10}] 126 [expr {$y0 + 92}]
        paint metal1
        box 141 [expr {$y0 + 10}] 145 [expr {$y0 + 92}]
        paint metal1

        # Stage 5: Boosted XNOR Pass Pair (Wp = 22l, Wn = 14l)
        box 172 [expr {$y0 + 68}] 195 [expr {$y0 + 90}]
        paint pdiff
        box 172 [expr {$y0 + 9}] 195 [expr {$y0 + 23}]
        paint ndiff

        box 182 [expr {$y0 + 6}] 184 [expr {$y0 + 93}]
        paint poly

        box 172 [expr {$y0 + 68}] 176 [expr {$y0 + 90}]
        paint pdc
        box 191 [expr {$y0 + 68}] 195 [expr {$y0 + 90}]
        paint pdc
        box 172 [expr {$y0 + 9}] 176 [expr {$y0 + 23}]
        paint ndc
        box 191 [expr {$y0 + 9}] 195 [expr {$y0 + 23}]
        paint ndc

        box 191 [expr {$y0 + 9}] 195 [expr {$y0 + 90}]
        paint metal1
        box 162 [expr {$y0 + 68}] 176 [expr {$y0 + 72}]
        paint metal1
        box 162 [expr {$y0 + 29}] 166 [expr {$y0 + 72}]
        paint metal1
        box 172 [expr {$y0 + 9}] 176 [expr {$y0 + 52}]
        paint metal1

        # Stage 6: Boosted Propagate Output Inverter (Wp = 28l, Wn = 16l)
        box 212 [expr {$y0 + 68}] 230 [expr {$y0 + 96}]
        paint pdiff
        box 212 [expr {$y0 + 9}] 230 [expr {$y0 + 25}]
        paint ndiff

        box 220 [expr {$y0 + 6}] 222 [expr {$y0 + 99}]
        paint poly
        box 204 [expr {$y0 + 56}] 222 [expr {$y0 + 60}]
        paint poly
        box 204 [expr {$y0 + 56}] 209 [expr {$y0 + 61}]
        paint pc

        box 212 [expr {$y0 + 68}] 216 [expr {$y0 + 96}]
        paint pdc
        box 226 [expr {$y0 + 68}] 230 [expr {$y0 + 96}]
        paint pdc
        box 212 [expr {$y0 + 9}] 216 [expr {$y0 + 25}]
        paint ndc
        box 226 [expr {$y0 + 9}] 230 [expr {$y0 + 25}]
        paint ndc

        box 212 [expr {$y0 + 96}] 216 [expr {$y0 + 101}]
        paint metal1
        box 212 [expr {$y0 + 6}] 216 [expr {$y0 + 9}]
        paint metal1
        box 226 [expr {$y0 + 9}] 230 [expr {$y0 + 96}]
        paint metal1

        # P/G Horizontal Metal2 Tracks
        box 6 [expr {$y0 + 47}] 177 [expr {$y0 + 52}]
        paint metal2
        box 17 [expr {$y0 + 47}] 22 [expr {$y0 + 52}]
        paint pc
        box 17 [expr {$y0 + 47}] 22 [expr {$y0 + 52}]
        paint m2c
        box 97 [expr {$y0 + 47}] 102 [expr {$y0 + 52}]
        paint pc
        box 97 [expr {$y0 + 47}] 102 [expr {$y0 + 52}]
        paint m2c
        box 150 [expr {$y0 + 47}] 155 [expr {$y0 + 52}]
        paint pc
        box 150 [expr {$y0 + 47}] 155 [expr {$y0 + 52}]
        paint m2c
        box 172 [expr {$y0 + 47}] 177 [expr {$y0 + 52}]
        paint m2c

        box 6 [expr {$y0 + 38}] 186 [expr {$y0 + 43}]
        paint metal2
        box 36 [expr {$y0 + 38}] 41 [expr {$y0 + 43}]
        paint pc
        box 36 [expr {$y0 + 38}] 41 [expr {$y0 + 43}]
        paint m2c
        box 121 [expr {$y0 + 38}] 126 [expr {$y0 + 43}]
        paint m2c
        box 181 [expr {$y0 + 38}] 186 [expr {$y0 + 43}]
        paint pc
        box 181 [expr {$y0 + 38}] 186 [expr {$y0 + 43}]
        paint m2c

        box 107 [expr {$y0 + 29}] 167 [expr {$y0 + 34}]
        paint metal2
        box 107 [expr {$y0 + 29}] 112 [expr {$y0 + 34}]
        paint m2c
        box 131 [expr {$y0 + 29}] 136 [expr {$y0 + 34}]
        paint pc
        box 131 [expr {$y0 + 29}] 136 [expr {$y0 + 34}]
        paint m2c
        box 162 [expr {$y0 + 29}] 167 [expr {$y0 + 34}]
        paint m2c

        box 141 [expr {$y0 + 56}] 209 [expr {$y0 + 61}]
        paint metal2
        box 141 [expr {$y0 + 56}] 146 [expr {$y0 + 61}]
        paint m2c
        box 191 [expr {$y0 + 56}] 196 [expr {$y0 + 61}]
        paint m2c
        box 204 [expr {$y0 + 56}] 209 [expr {$y0 + 61}]
        paint m2c

        box 6 [expr {$y0 + 47}] 10 [expr {$y0 + 52}]
        label "A${gbit}" center metal2
        box 62 [expr {$y0 + 38}] 66 [expr {$y0 + 43}]
        label "B${gbit}" center metal2

        set x_p_spine [expr {$xc0 + 18 + $bit * 20}]
        set x_g_spine [expr {$xc0 + 28 + $bit * 20}]

        box 74 [expr {$y0 + 29}] 79 [expr {$y0 + 34}]
        paint m2c
        box 74 [expr {$y0 - 23}] 79 [expr {$y0 + 34}]
        paint metal2
        box 74 [expr {$y0 - 23}] [expr {$x_g_spine + 5}] [expr {$y0 - 18}]
        paint metal2
        box $x_g_spine [expr {$y0 - 23}] [expr {$x_g_spine + 5}] [expr {$y0 - 18}]
        paint m2c

        box 226 [expr {$y0 + 29}] 231 [expr {$y0 + 34}]
        paint m2c
        box 226 [expr {$y0 - 14}] 231 [expr {$y0 + 34}]
        paint metal2
        box 226 [expr {$y0 - 14}] [expr {$x_p_spine + 5}] [expr {$y0 - 9}]
        paint metal2
        box $x_p_spine [expr {$y0 - 14}] [expr {$x_p_spine + 5}] [expr {$y0 - 9}]
        paint m2c

        # =================================================================
        # PART B: OPTION 2 WIDE CLA SLICE (Wp=26l, Wn=14l + Low-Skew Inv)
        # =================================================================
        box [expr {$xc0 + 100}] [expr {$y0 + 116}] [expr {$xc0 + 520}] [expr {$y0 + 173}]
        paint nwell

        box [expr {$xc0 + 108}] [expr {$y0 + 163}] [expr {$xc0 + 520}] [expr {$y0 + 169}]
        paint metal1
        box [expr {$xc0 + 110}] [expr {$y0 + 164}] [expr {$xc0 + 514}] [expr {$y0 + 168}]
        paint nsc

        box [expr {$xc0 + 100}] [expr {$y0 + 0}] [expr {$xc0 + 512}] [expr {$y0 + 6}]
        paint metal1
        box [expr {$xc0 + 106}] [expr {$y0 + 1}] [expr {$xc0 + 510}] [expr {$y0 + 5}]
        paint psc

        set x_cur [expr {$xc0 + 110}]

        if {$bit == 0} {
            box [expr {$xc0 + 8}]  [expr {$y0 + 38}] [expr {$xs0 + 106}] [expr {$y0 + 43}]
            paint metal2
            box [expr {$xc0 + 18}] [expr {$y0 + 47}] [expr {$xs0 + 97}]  [expr {$y0 + 52}]
            paint metal2
            box [expr {$xc0 + 28}] [expr {$y0 + 56}] [expr {$xc0 + 186}] [expr {$y0 + 61}]
            paint metal2

            box [expr {$xc0 + 8}]  [expr {$y0 + 38}] [expr {$xc0 + 13}] [expr {$y0 + 43}]
            paint m2c
            box [expr {$xc0 + 18}] [expr {$y0 + 47}] [expr {$xc0 + 23}] [expr {$y0 + 52}]
            paint m2c
            box [expr {$xc0 + 28}] [expr {$y0 + 56}] [expr {$xc0 + 33}] [expr {$y0 + 61}]
            paint m2c

            set x_cur [draw_cla_branch $x_cur $y0 {56} 1 0]
            set x_cur [draw_cla_branch $x_cur $y0 {47 38} 0 1]

        } elseif {$bit == 1} {
            box [expr {$xc0 + 8}]  [expr {$y0 + 38}] [expr {$xc0 + 280}] [expr {$y0 + 43}]
            paint metal2
            box [expr {$xc0 + 18}] [expr {$y0 + 47}] [expr {$xc0 + 280}] [expr {$y0 + 52}]
            paint metal2
            box [expr {$xc0 + 28}] [expr {$y0 + 56}] [expr {$xc0 + 280}] [expr {$y0 + 61}]
            paint metal2
            box [expr {$xc0 + 38}] [expr {$y0 + 65}] 793 [expr {$y0 + 70}]
            paint metal2
            box [expr {$xc0 + 48}] [expr {$y0 + 74}] [expr {$xc0 + 280}] [expr {$y0 + 79}]
            paint metal2

            box [expr {$xc0 + 8}]  [expr {$y0 + 38}] [expr {$xc0 + 13}] [expr {$y0 + 43}]
            paint m2c
            box [expr {$xc0 + 18}] [expr {$y0 + 47}] [expr {$xc0 + 23}] [expr {$y0 + 52}]
            paint m2c
            box [expr {$xc0 + 28}] [expr {$y0 + 56}] [expr {$xc0 + 33}] [expr {$y0 + 61}]
            paint m2c
            box [expr {$xc0 + 38}] [expr {$y0 + 65}] [expr {$xc0 + 43}] [expr {$y0 + 70}]
            paint m2c
            box [expr {$xc0 + 48}] [expr {$y0 + 74}] [expr {$xc0 + 53}] [expr {$y0 + 79}]
            paint m2c

            set x_cur [draw_cla_branch $x_cur $y0 {74} 1 0]
            set x_cur [draw_cla_branch $x_cur $y0 {65 56} 0 0]
            set x_cur [draw_cla_branch $x_cur $y0 {65 47 38} 0 1]

        } elseif {$bit == 2} {
            box [expr {$xc0 + 8}]  [expr {$y0 + 38}] [expr {$xc0 + 372}] [expr {$y0 + 43}]
            paint metal2
            box [expr {$xc0 + 18}] [expr {$y0 + 47}] [expr {$xc0 + 372}] [expr {$y0 + 52}]
            paint metal2
            box [expr {$xc0 + 28}] [expr {$y0 + 56}] [expr {$xc0 + 372}] [expr {$y0 + 61}]
            paint metal2
            box [expr {$xc0 + 38}] [expr {$y0 + 65}] [expr {$xc0 + 372}] [expr {$y0 + 70}]
            paint metal2
            box [expr {$xc0 + 48}] [expr {$y0 + 74}] [expr {$xc0 + 372}] [expr {$y0 + 79}]
            paint metal2
            box [expr {$xc0 + 58}] [expr {$y0 + 83}] 793 [expr {$y0 + 88}]
            paint metal2
            box [expr {$xc0 + 68}] [expr {$y0 + 92}] [expr {$xc0 + 372}] [expr {$y0 + 97}]
            paint metal2

            box [expr {$xc0 + 8}]  [expr {$y0 + 38}] [expr {$xc0 + 13}] [expr {$y0 + 43}]
            paint m2c
            box [expr {$xc0 + 18}] [expr {$y0 + 47}] [expr {$xc0 + 23}] [expr {$y0 + 52}]
            paint m2c
            box [expr {$xc0 + 28}] [expr {$y0 + 56}] [expr {$xc0 + 33}] [expr {$y0 + 61}]
            paint m2c
            box [expr {$xc0 + 38}] [expr {$y0 + 65}] [expr {$xc0 + 43}] [expr {$y0 + 70}]
            paint m2c
            box [expr {$xc0 + 48}] [expr {$y0 + 74}] [expr {$xc0 + 53}] [expr {$y0 + 79}]
            paint m2c
            box [expr {$xc0 + 58}] [expr {$y0 + 83}] [expr {$xc0 + 63}] [expr {$y0 + 88}]
            paint m2c
            box [expr {$xc0 + 68}] [expr {$y0 + 92}] [expr {$xc0 + 73}] [expr {$y0 + 97}]
            paint m2c

            set x_cur [draw_cla_branch $x_cur $y0 {92} 1 0]
            set x_cur [draw_cla_branch $x_cur $y0 {83 74} 0 0]
            set x_cur [draw_cla_branch $x_cur $y0 {83 65 56} 0 0]
            set x_cur [draw_cla_branch $x_cur $y0 {83 65 47 38} 0 1]

        } elseif {$bit == 3} {
            box [expr {$xc0 + 8}]  [expr {$y0 + 38}]  [expr {$xc0 + 464}] [expr {$y0 + 43}]
            paint metal2
            box [expr {$xc0 + 18}] [expr {$y0 + 47}]  [expr {$xc0 + 464}] [expr {$y0 + 52}]
            paint metal2
            box [expr {$xc0 + 28}] [expr {$y0 + 56}]  [expr {$xc0 + 464}] [expr {$y0 + 61}]
            paint metal2
            box [expr {$xc0 + 38}] [expr {$y0 + 65}]  [expr {$xc0 + 464}] [expr {$y0 + 70}]
            paint metal2
            box [expr {$xc0 + 48}] [expr {$y0 + 74}]  [expr {$xc0 + 464}] [expr {$y0 + 79}]
            paint metal2
            box [expr {$xc0 + 58}] [expr {$y0 + 83}]  [expr {$xc0 + 464}] [expr {$y0 + 88}]
            paint metal2
            box [expr {$xc0 + 68}] [expr {$y0 + 92}]  [expr {$xc0 + 464}] [expr {$y0 + 97}]
            paint metal2
            box [expr {$xc0 + 78}] [expr {$y0 + 101}] 793 [expr {$y0 + 106}]
            paint metal2
            box [expr {$xc0 + 88}] [expr {$y0 + 110}] [expr {$xc0 + 464}] [expr {$y0 + 115}]
            paint metal2

            box [expr {$xc0 + 8}]  [expr {$y0 + 38}]  [expr {$xc0 + 13}] [expr {$y0 + 43}]
            paint m2c
            box [expr {$xc0 + 18}] [expr {$y0 + 47}]  [expr {$xc0 + 23}] [expr {$y0 + 52}]
            paint m2c
            box [expr {$xc0 + 28}] [expr {$y0 + 56}]  [expr {$xc0 + 33}] [expr {$y0 + 61}]
            paint m2c
            box [expr {$xc0 + 38}] [expr {$y0 + 65}]  [expr {$xc0 + 43}] [expr {$y0 + 70}]
            paint m2c
            box [expr {$xc0 + 48}] [expr {$y0 + 74}]  [expr {$xc0 + 53}] [expr {$y0 + 79}]
            paint m2c
            box [expr {$xc0 + 58}] [expr {$y0 + 83}]  [expr {$xc0 + 63}] [expr {$y0 + 88}]
            paint m2c
            box [expr {$xc0 + 68}] [expr {$y0 + 92}]  [expr {$xc0 + 73}] [expr {$y0 + 97}]
            paint m2c
            box [expr {$xc0 + 78}] [expr {$y0 + 101}] [expr {$xc0 + 83}] [expr {$y0 + 106}]
            paint m2c
            box [expr {$xc0 + 88}] [expr {$y0 + 110}] [expr {$xc0 + 93}] [expr {$y0 + 115}]
            paint m2c

            set x_cur [draw_cla_branch $x_cur $y0 {110} 1 0]
            set x_cur [draw_cla_branch $x_cur $y0 {101 92} 0 0]
            set x_cur [draw_cla_branch $x_cur $y0 {101 83 74} 0 0]
            set x_cur [draw_cla_branch $x_cur $y0 {101 83 65 56} 0 0]
            set x_cur [draw_cla_branch $x_cur $y0 {101 83 65 47 38} 0 1]
        }

        # LOW-SKEWED HIGH-DRIVE CLA OUTPUT INVERTER:
        #   - CLA0 Row 3 SIMD    : lean 18l/10l (drives C4 DFF only; NOR2 drives Cin_1)
        #   - CLA0 Row 3 Baseline: high-drive 36l/22l (drives both C4 DFF & Cin_1)
        #   - All other stages   : Option 2 low-skewed 30l/20l
        set x_inv [expr {$bit < 3 ? ($x_cur + 12) : ($xc0 + 487)}]
        set is_cout0 [expr {$nib == 0 && $bit == 3}]
        if {$is_cout0 && !$is_baseline} {
            set p_bot 125
            set p_top 143
            set n_top 19
        } elseif {$is_cout0 && $is_baseline} {
            set p_bot 121
            set p_top 157
            set n_top 31
            box [expr {$x_inv - 8}] [expr {$y0 + 115}] [expr {$xc0 + 520}] [expr {$y0 + 173}]
            paint nwell
        } else {
            set p_bot 125
            set p_top 155
            set n_top 29
        }

        box [expr {$xc0 + 120}] [expr {$y0 + 29}] [expr {$x_inv - 5}] [expr {$y0 + 34}]
        paint metal2

        box $x_inv [expr {$y0 + $p_bot}] [expr {$x_inv + 20}] [expr {$y0 + $p_top}]
        paint pdiff
        box $x_inv [expr {$y0 + 9}] [expr {$x_inv + 20}] [expr {$y0 + $n_top}]
        paint ndiff

        box [expr {$x_inv + 9}] [expr {$y0 + 6}] [expr {$x_inv + 11}] [expr {$y0 + $p_top + 3}]
        paint poly
        box [expr {$x_inv - 7}] [expr {$y0 + 29}] [expr {$x_inv - 5}] [expr {$y0 + 38}]
        paint poly
        box [expr {$x_inv - 7}] [expr {$y0 + 35}] [expr {$x_inv + 11}] [expr {$y0 + 38}]
        paint poly
        box [expr {$x_inv - 10}] [expr {$y0 + 29}] [expr {$x_inv - 5}] [expr {$y0 + 34}]
        paint pc
        box [expr {$x_inv - 10}] [expr {$y0 + 29}] [expr {$x_inv - 5}] [expr {$y0 + 34}]
        paint m2c

        box $x_inv [expr {$y0 + $p_bot}] [expr {$x_inv + 4}] [expr {$y0 + $p_top}]
        paint pdc
        box $x_inv [expr {$y0 + 9}] [expr {$x_inv + 4}] [expr {$y0 + $n_top}]
        paint ndc
        box $x_inv [expr {$y0 + $p_top}] [expr {$x_inv + 4}] [expr {$y0 + 163}]
        paint metal1
        box $x_inv [expr {$y0 + 6}] [expr {$x_inv + 4}] [expr {$y0 + 9}]
        paint metal1

        box [expr {$x_inv + 16}] [expr {$y0 + $p_bot}] [expr {$x_inv + 20}] [expr {$y0 + $p_top}]
        paint pdc
        box [expr {$x_inv + 16}] [expr {$y0 + 9}] [expr {$x_inv + 20}] [expr {$y0 + $n_top}]
        paint ndc
        box [expr {$x_inv + 16}] [expr {$y0 + 9}] [expr {$x_inv + 20}] [expr {$y0 + $p_top}]
        paint metal1

        set c_next [expr {$gbit + 1}]
        if {$bit < 3} {
            box [expr {$x_inv + 16}] [expr {$y0 + 65}] [expr {$x_inv + 20}] [expr {$y0 + 70}]
            label "C${c_next}" center metal1

            set next_y0 [expr {$y_off + ($bit + 1) * $rpitch}]
            box [expr {$x_inv + 16}] [expr {$y0 + 116}] [expr {$x_inv + 21}] [expr {$y0 + 121}]
            paint m2c
            box [expr {$x_inv + 16}] [expr {$y0 + 116}] 805 [expr {$y0 + 121}]
            paint metal2
            box 800 [expr {$y0 + 116}] 805 [expr {$next_y0 + 43}]
            paint metal2
            box 800 [expr {$next_y0 + 38}] [expr {$xs0 + 106}] [expr {$next_y0 + 43}]
            paint metal2
        } else {
            set c_comb_lbl [expr {$nib == 0 ? "C4_comb" : "C8_comb"}]
            box [expr {$x_inv + 16}] [expr {$y0 + 65}] [expr {$x_inv + 20}] [expr {$y0 + 70}]
            label $c_comb_lbl center metal1
            if {$is_cout0} {
                box 737 [expr {$y0 + 70}] 741 [expr {$y0 + 74}]
                label "C4_bar" center metal1
            }
        }

        if {$bit > 0} {
            set py_top [expr {$y0 + 47 + $bit * 18 + 5}]
            box 788 [expr {$y0 + 47}] 793 $py_top
            paint metal2
            box 788 [expr {$y0 + 47}] [expr {$xs0 + 97}] [expr {$y0 + 52}]
            paint metal2
        }

        # =================================================================
        # PART C: OPTION 3 BOOSTED SUM SLICE (XNOR Wn=12l/14l, Inv 26l/16l)
        # =================================================================
        box $xs0 [expr {$y0 + 62}] [expr {$xs0 + 164}] [expr {$y0 + 113}]
        paint nwell

        box [expr {$xs0 + 8}] [expr {$y0 + 101}] [expr {$xs0 + 164}] [expr {$y0 + 107}]
        paint metal1
        box [expr {$xs0 + 10}] [expr {$y0 + 102}] [expr {$xs0 + 158}] [expr {$y0 + 106}]
        paint nsc

        box $xs0 [expr {$y0 + 0}] [expr {$xs0 + 156}] [expr {$y0 + 6}]
        paint metal1
        box [expr {$xs0 + 6}] [expr {$y0 + 1}] [expr {$xs0 + 154}] [expr {$y0 + 5}]
        paint psc

        # Sum Stage 1: InvP (Wp = 24l, Wn = 14l)
        box [expr {$xs0 + 8}] [expr {$y0 + 68}] [expr {$xs0 + 31}] [expr {$y0 + 92}]
        paint pdiff
        box [expr {$xs0 + 8}] [expr {$y0 + 9}] [expr {$xs0 + 31}] [expr {$y0 + 23}]
        paint ndiff

        box [expr {$xs0 + 18}] [expr {$y0 + 6}] [expr {$xs0 + 20}] [expr {$y0 + 95}]
        paint poly

        box [expr {$xs0 + 8}] [expr {$y0 + 68}] [expr {$xs0 + 12}] [expr {$y0 + 92}]
        paint pdc
        box [expr {$xs0 + 27}] [expr {$y0 + 68}] [expr {$xs0 + 31}] [expr {$y0 + 92}]
        paint pdc
        box [expr {$xs0 + 8}] [expr {$y0 + 9}] [expr {$xs0 + 12}] [expr {$y0 + 23}]
        paint ndc
        box [expr {$xs0 + 27}] [expr {$y0 + 9}] [expr {$xs0 + 31}] [expr {$y0 + 23}]
        paint ndc

        box [expr {$xs0 + 8}] [expr {$y0 + 92}] [expr {$xs0 + 12}] [expr {$y0 + 101}]
        paint metal1
        box [expr {$xs0 + 8}] [expr {$y0 + 6}] [expr {$xs0 + 12}] [expr {$y0 + 9}]
        paint metal1
        box [expr {$xs0 + 27}] [expr {$y0 + 9}] [expr {$xs0 + 31}] [expr {$y0 + 92}]
        paint metal1

        # Sum Stage 2: Doubled-NMOS XNOR TG (Wp = 24l, Wn = 12l)
        box [expr {$xs0 + 42}] [expr {$y0 + 68}] [expr {$xs0 + 65}] [expr {$y0 + 92}]
        paint pdiff
        box [expr {$xs0 + 42}] [expr {$y0 + 10}] [expr {$xs0 + 65}] [expr {$y0 + 22}]
        paint ndiff

        box [expr {$xs0 + 52}] [expr {$y0 + 29}] [expr {$xs0 + 54}] [expr {$y0 + 95}]
        paint poly
        box [expr {$xs0 + 52}] [expr {$y0 + 7}] [expr {$xs0 + 54}] [expr {$y0 + 25}]
        paint poly
        box [expr {$xs0 + 52}] [expr {$y0 + 7}] [expr {$xs0 + 73}] [expr {$y0 + 9}]
        paint poly
        box [expr {$xs0 + 71}] [expr {$y0 + 7}] [expr {$xs0 + 73}] [expr {$y0 + 52}]
        paint poly

        box [expr {$xs0 + 42}] [expr {$y0 + 68}] [expr {$xs0 + 46}] [expr {$y0 + 92}]
        paint pdc
        box [expr {$xs0 + 61}] [expr {$y0 + 68}] [expr {$xs0 + 65}] [expr {$y0 + 92}]
        paint pdc
        box [expr {$xs0 + 42}] [expr {$y0 + 10}] [expr {$xs0 + 46}] [expr {$y0 + 22}]
        paint ndc
        box [expr {$xs0 + 61}] [expr {$y0 + 10}] [expr {$xs0 + 65}] [expr {$y0 + 22}]
        paint ndc

        box [expr {$xs0 + 42}] [expr {$y0 + 10}] [expr {$xs0 + 46}] [expr {$y0 + 92}]
        paint metal1
        box [expr {$xs0 + 61}] [expr {$y0 + 10}] [expr {$xs0 + 65}] [expr {$y0 + 92}]
        paint metal1

        # Sum Stage 3: Boosted XNOR Pass Pair (Wp = 22l, Wn = 14l)
        box [expr {$xs0 + 92}] [expr {$y0 + 68}] [expr {$xs0 + 115}] [expr {$y0 + 90}]
        paint pdiff
        box [expr {$xs0 + 92}] [expr {$y0 + 9}] [expr {$xs0 + 115}] [expr {$y0 + 23}]
        paint ndiff

        box [expr {$xs0 + 102}] [expr {$y0 + 6}] [expr {$xs0 + 104}] [expr {$y0 + 93}]
        paint poly

        box [expr {$xs0 + 92}] [expr {$y0 + 68}] [expr {$xs0 + 96}] [expr {$y0 + 90}]
        paint pdc
        box [expr {$xs0 + 111}] [expr {$y0 + 68}] [expr {$xs0 + 115}] [expr {$y0 + 90}]
        paint pdc
        box [expr {$xs0 + 92}] [expr {$y0 + 9}] [expr {$xs0 + 96}] [expr {$y0 + 23}]
        paint ndc
        box [expr {$xs0 + 111}] [expr {$y0 + 9}] [expr {$xs0 + 115}] [expr {$y0 + 23}]
        paint ndc

        box [expr {$xs0 + 111}] [expr {$y0 + 9}] [expr {$xs0 + 115}] [expr {$y0 + 90}]
        paint metal1
        box [expr {$xs0 + 82}] [expr {$y0 + 68}] [expr {$xs0 + 96}] [expr {$y0 + 72}]
        paint metal1
        box [expr {$xs0 + 82}] [expr {$y0 + 29}] [expr {$xs0 + 86}] [expr {$y0 + 72}]
        paint metal1
        box [expr {$xs0 + 92}] [expr {$y0 + 9}] [expr {$xs0 + 96}] [expr {$y0 + 52}]
        paint metal1

        # Sum Stage 4: Boosted Output Inverter (Wp = 26l, Wn = 16l)
        box [expr {$xs0 + 132}] [expr {$y0 + 68}] [expr {$xs0 + 150}] [expr {$y0 + 94}]
        paint pdiff
        box [expr {$xs0 + 132}] [expr {$y0 + 9}] [expr {$xs0 + 150}] [expr {$y0 + 25}]
        paint ndiff

        box [expr {$xs0 + 140}] [expr {$y0 + 6}] [expr {$xs0 + 142}] [expr {$y0 + 97}]
        paint poly
        box [expr {$xs0 + 124}] [expr {$y0 + 56}] [expr {$xs0 + 142}] [expr {$y0 + 60}]
        paint poly
        box [expr {$xs0 + 124}] [expr {$y0 + 56}] [expr {$xs0 + 129}] [expr {$y0 + 61}]
        paint pc

        box [expr {$xs0 + 132}] [expr {$y0 + 68}] [expr {$xs0 + 136}] [expr {$y0 + 94}]
        paint pdc
        box [expr {$xs0 + 146}] [expr {$y0 + 68}] [expr {$xs0 + 150}] [expr {$y0 + 94}]
        paint pdc
        box [expr {$xs0 + 132}] [expr {$y0 + 9}] [expr {$xs0 + 136}] [expr {$y0 + 25}]
        paint ndc
        box [expr {$xs0 + 146}] [expr {$y0 + 9}] [expr {$xs0 + 150}] [expr {$y0 + 25}]
        paint ndc

        box [expr {$xs0 + 132}] [expr {$y0 + 94}] [expr {$xs0 + 136}] [expr {$y0 + 101}]
        paint metal1
        box [expr {$xs0 + 132}] [expr {$y0 + 6}] [expr {$xs0 + 136}] [expr {$y0 + 9}]
        paint metal1
        box [expr {$xs0 + 146}] [expr {$y0 + 9}] [expr {$xs0 + 150}] [expr {$y0 + 94}]
        paint metal1

        box [expr {$xs0 + 17}] [expr {$y0 + 47}] [expr {$xs0 + 22}] [expr {$y0 + 52}]
        paint pc
        box [expr {$xs0 + 17}] [expr {$y0 + 47}] [expr {$xs0 + 22}] [expr {$y0 + 52}]
        paint m2c
        box [expr {$xs0 + 70}] [expr {$y0 + 47}] [expr {$xs0 + 75}] [expr {$y0 + 52}]
        paint pc
        box [expr {$xs0 + 70}] [expr {$y0 + 47}] [expr {$xs0 + 75}] [expr {$y0 + 52}]
        paint m2c
        box [expr {$xs0 + 92}] [expr {$y0 + 47}] [expr {$xs0 + 97}] [expr {$y0 + 52}]
        paint m2c

        box [expr {$xs0 + 41}] [expr {$y0 + 38}] [expr {$xs0 + 46}] [expr {$y0 + 43}]
        paint m2c
        box [expr {$xs0 + 101}] [expr {$y0 + 38}] [expr {$xs0 + 106}] [expr {$y0 + 43}]
        paint pc
        box [expr {$xs0 + 101}] [expr {$y0 + 38}] [expr {$xs0 + 106}] [expr {$y0 + 43}]
        paint m2c

        box [expr {$xs0 + 27}] [expr {$y0 + 29}] [expr {$xs0 + 87}] [expr {$y0 + 34}]
        paint metal2
        box [expr {$xs0 + 27}] [expr {$y0 + 29}] [expr {$xs0 + 32}] [expr {$y0 + 34}]
        paint m2c
        box [expr {$xs0 + 51}] [expr {$y0 + 29}] [expr {$xs0 + 56}] [expr {$y0 + 34}]
        paint pc
        box [expr {$xs0 + 51}] [expr {$y0 + 29}] [expr {$xs0 + 56}] [expr {$y0 + 34}]
        paint m2c
        box [expr {$xs0 + 82}] [expr {$y0 + 29}] [expr {$xs0 + 87}] [expr {$y0 + 34}]
        paint m2c

        box [expr {$xs0 + 61}] [expr {$y0 + 56}] [expr {$xs0 + 129}] [expr {$y0 + 61}]
        paint metal2
        box [expr {$xs0 + 61}] [expr {$y0 + 56}] [expr {$xs0 + 66}] [expr {$y0 + 61}]
        paint m2c
        box [expr {$xs0 + 111}] [expr {$y0 + 56}] [expr {$xs0 + 116}] [expr {$y0 + 61}]
        paint m2c
        box [expr {$xs0 + 124}] [expr {$y0 + 56}] [expr {$xs0 + 129}] [expr {$y0 + 61}]
        paint m2c

        box [expr {$xs0 + 146}] [expr {$y0 + 38}] [expr {$xs0 + 150}] [expr {$y0 + 43}]
        label "S${gbit}_comb" center metal1

        # PART D: FAST OUTPUT TSPC DFF + EXACT 20l/10l OUTPUT LOAD INVERTER
        draw_tspc_dff $xdffo $y0 "" "S${gbit}" 1 "S${gbit}_inv"

        box [expr {$xs0 + 146}] [expr {$y0 + 47}] [expr {$xs0 + 151}] [expr {$y0 + 52}]
        paint m2c
        box [expr {$xs0 + 146}] [expr {$y0 + 47}] [expr {$xdffo + 22}] [expr {$y0 + 52}]
        paint metal2
    }

    # Extra Input TSPC DFF for C0 (CLA0 only at y = -104)
    if {$nib == 0} {
        draw_tspc_dff $xdffb -104 "C0_in" "" 0 ""
        box -44 -75 -39 -70
        paint m2c
        box -44 -75 [expr {$xc0 + 13}] -70
        paint metal2
        box [expr {$xc0 + 8}] -75 [expr {$xc0 + 13}] -70
        paint m2c
    }

    # Extra Output TSPC DFF + 20l/10l Load Inverter for C4 (nib=0) / C8 (nib=1)
    set cout_y   [expr {$y_off + 632}]
    set cout_lbl [expr {$nib == 0 ? "C4" : "C8"}]
    set cout_inv [expr {$nib == 0 ? "C4_inv" : "C8_inv"}]
    draw_tspc_dff $xdffo $cout_y "" $cout_lbl 1 $cout_inv

    set c_tap_y [expr {$nib == 0 ? ($y_off + 640) : ($y_off + 644)}]
    box 763 $c_tap_y 768 [expr {$c_tap_y + 5}]
    paint m2c
    box 763 $c_tap_y 805 [expr {$c_tap_y + 5}]
    paint metal2
    box 800 $c_tap_y 805 [expr {$cout_y + 52}]
    paint metal2
    box 800 [expr {$cout_y + 47}] [expr {$xdffo + 22}] [expr {$cout_y + 52}]
    paint metal2

    # CLA LEFT VERTICAL METAL1 SPINE (Row 3 at y_off + 528)
    if {$nib == 0} {
        box [expr {$xc0 + 8}] -75 [expr {$xc0 + 12}] [expr {$y_off + 571}]
        paint metal1
        box [expr {$xc0 + 8}] 20 [expr {$xc0 + 12}] 24
        label C0 center metal1
    } else {
        # CLA1 carry-in spine extends down to y = 793 (Hybrid NOR2 / Baseline Cin_1 track)
        box [expr {$xc0 + 8}] 793 [expr {$xc0 + 12}] [expr {$y_off + 571}]
        paint metal1
        box [expr {$xc0 + 8}] [expr {$y_off + 20}] [expr {$xc0 + 12}] [expr {$y_off + 24}]
        label Cin_1 center metal1
    }

    box [expr {$xc0 + 18}] [expr {$y_off - 14}] [expr {$xc0 + 22}] [expr {$y_off + 580}]
    paint metal1
    box [expr {$xc0 + 18}] [expr {$y_off + 80}] [expr {$xc0 + 22}] [expr {$y_off + 84}]
    label "P${boff}" center metal1

    box [expr {$xc0 + 28}] [expr {$y_off - 23}] [expr {$xc0 + 32}] [expr {$y_off + 589}]
    paint metal1
    box [expr {$xc0 + 28}] [expr {$y_off + 50}] [expr {$xc0 + 32}] [expr {$y_off + 54}]
    label "G${boff}" center metal1

    set b1 [expr {$boff + 1}]
    box [expr {$xc0 + 38}] [expr {$y_off + 162}] [expr {$xc0 + 42}] [expr {$y_off + 598}]
    paint metal1
    box [expr {$xc0 + 38}] [expr {$y_off + 250}] [expr {$xc0 + 42}] [expr {$y_off + 254}]
    label "P${b1}" center metal1

    box [expr {$xc0 + 48}] [expr {$y_off + 153}] [expr {$xc0 + 52}] [expr {$y_off + 607}]
    paint metal1
    box [expr {$xc0 + 48}] [expr {$y_off + 220}] [expr {$xc0 + 52}] [expr {$y_off + 224}]
    label "G${b1}" center metal1

    set b2 [expr {$boff + 2}]
    box [expr {$xc0 + 58}] [expr {$y_off + 338}] [expr {$xc0 + 62}] [expr {$y_off + 616}]
    paint metal1
    box [expr {$xc0 + 58}] [expr {$y_off + 420}] [expr {$xc0 + 62}] [expr {$y_off + 424}]
    label "P${b2}" center metal1

    box [expr {$xc0 + 68}] [expr {$y_off + 329}] [expr {$xc0 + 72}] [expr {$y_off + 625}]
    paint metal1
    box [expr {$xc0 + 68}] [expr {$y_off + 390}] [expr {$xc0 + 72}] [expr {$y_off + 394}]
    label "G${b2}" center metal1

    set b3 [expr {$boff + 3}]
    box [expr {$xc0 + 78}] [expr {$y_off + 514}] [expr {$xc0 + 82}] [expr {$y_off + 634}]
    paint metal1
    box [expr {$xc0 + 78}] [expr {$y_off + 600}] [expr {$xc0 + 82}] [expr {$y_off + 604}]
    label "P${b3}" center metal1

    box [expr {$xc0 + 88}] [expr {$y_off + 505}] [expr {$xc0 + 92}] [expr {$y_off + 643}]
    paint metal1
    box [expr {$xc0 + 88}] [expr {$y_off + 570}] [expr {$xc0 + 92}] [expr {$y_off + 574}]
    label "G${b3}" center metal1
}

# -------------------------------------------------------------------------
# Helper 4: Option 3 — 4-Transistor Parallel NOR2(C4_bar, SIMD_MODE) Gate
#   Location: x = 360..780, y = 768..879
#   - Mp_simd  : 3 parallel fingers x 24l = 72l (VDD -> mid, static gate)
#   - Mp_c4bar : 2 parallel fingers x 24l = 48l (mid -> Cin_1, center drain)
#   - Mn_simd  : 2 parallel fingers x 11l = 22l (Cin_1 -> GND, center drain)
#   - Mn_c4bar : 2 parallel fingers x 11l = 22l (Cin_1 -> GND, center drain)
# -------------------------------------------------------------------------
proc draw_simd_nor2_gate {xm ym} {
    box $xm [expr {$ym + 56}] [expr {$xm + 420}] [expr {$ym + 111}]
    paint nwell

    box [expr {$xm + 8}] [expr {$ym + 99}] [expr {$xm + 420}] [expr {$ym + 105}]
    paint metal1
    box [expr {$xm + 10}] [expr {$ym + 100}] [expr {$xm + 414}] [expr {$ym + 104}]
    paint nsc

    box $xm [expr {$ym + 0}] [expr {$xm + 412}] [expr {$ym + 6}]
    paint metal1
    box [expr {$xm + 6}] [expr {$ym + 1}] [expr {$xm + 410}] [expr {$ym + 5}]
    paint psc

    # A. Mp_simd (3x24l = 72l) & B. Mn_simd (2x11l = 22l)
    box [expr {$xm + 10}] [expr {$ym + 62}] [expr {$xm + 71}] [expr {$ym + 86}]
    paint pdiff
    box [expr {$xm + 29}] [expr {$ym + 9}] [expr {$xm + 71}] [expr {$ym + 20}]
    paint ndiff

    box [expr {$xm + 20}] [expr {$ym + 45}] [expr {$xm + 22}] [expr {$ym + 89}]
    paint poly
    box [expr {$xm + 39}] [expr {$ym + 6}] [expr {$xm + 41}] [expr {$ym + 89}]
    paint poly
    box [expr {$xm + 58}] [expr {$ym + 6}] [expr {$xm + 60}] [expr {$ym + 89}]
    paint poly

    foreach dx {10 48} {
        box [expr {$xm + $dx}] [expr {$ym + 62}] [expr {$xm + $dx + 4}] [expr {$ym + 86}]
        paint pdc
        box [expr {$xm + $dx}] [expr {$ym + 86}] [expr {$xm + $dx + 4}] [expr {$ym + 99}]
        paint metal1
    }
    box [expr {$xm + 29}] [expr {$ym + 62}] [expr {$xm + 33}] [expr {$ym + 86}]
    paint pdc
    box [expr {$xm + 29}] [expr {$ym + 54}] [expr {$xm + 33}] [expr {$ym + 62}]
    paint metal1

    box [expr {$xm + 67}] [expr {$ym + 62}] [expr {$xm + 71}] [expr {$ym + 86}]
    paint pdc
    box [expr {$xm + 67}] [expr {$ym + 54}] [expr {$xm + 71}] [expr {$ym + 94}]
    paint metal1

    foreach dx {29 67} {
        box [expr {$xm + $dx}] [expr {$ym + 9}] [expr {$xm + $dx + 4}] [expr {$ym + 20}]
        paint ndc
        box [expr {$xm + $dx}] [expr {$ym + 6}] [expr {$xm + $dx + 4}] [expr {$ym + 9}]
        paint metal1
    }
    box [expr {$xm + 48}] [expr {$ym + 9}] [expr {$xm + 52}] [expr {$ym + 20}]
    paint ndc
    box [expr {$xm + 48}] [expr {$ym + 9}] [expr {$xm + 52}] [expr {$ym + 30}]
    paint metal1

    # C. Mp_c4bar (2x24l = 48l) & Mn_c4bar (2x11l = 22l)
    box [expr {$xm + 80}] [expr {$ym + 62}] [expr {$xm + 122}] [expr {$ym + 86}]
    paint pdiff
    box [expr {$xm + 80}] [expr {$ym + 9}] [expr {$xm + 122}] [expr {$ym + 20}]
    paint ndiff

    foreach fgx {90 109} {
        box [expr {$xm + $fgx}] [expr {$ym + 6}] [expr {$xm + $fgx + 2}] [expr {$ym + 89}]
        paint poly
    }

    foreach dx {80 118} {
        box [expr {$xm + $dx}] [expr {$ym + 62}] [expr {$xm + $dx + 4}] [expr {$ym + 86}]
        paint pdc
        box [expr {$xm + $dx}] [expr {$ym + 86}] [expr {$xm + $dx + 4}] [expr {$ym + 94}]
        paint metal1
        box [expr {$xm + $dx}] [expr {$ym + 9}] [expr {$xm + $dx + 4}] [expr {$ym + 20}]
        paint ndc
        box [expr {$xm + $dx}] [expr {$ym + 6}] [expr {$xm + $dx + 4}] [expr {$ym + 9}]
        paint metal1
    }

    # Shared Center Drain = Cin_1
    box [expr {$xm + 99}] [expr {$ym + 62}] [expr {$xm + 103}] [expr {$ym + 86}]
    paint pdc
    box [expr {$xm + 99}] [expr {$ym + 9}] [expr {$xm + 103}] [expr {$ym + 20}]
    paint ndc
    box [expr {$xm + 99}] [expr {$ym + 9}] [expr {$xm + 103}] [expr {$ym + 86}]
    paint metal1

    # Internal 'mid' Metal1 Straps
    box [expr {$xm + 29}] [expr {$ym + 54}] [expr {$xm + 71}] [expr {$ym + 58}]
    paint metal1
    box [expr {$xm + 67}] [expr {$ym + 90}] [expr {$xm + 122}] [expr {$ym + 94}]
    paint metal1

    # D. Metal2 Routing
    # Track C: SIMD_MODE (ym+45..50 = 813..818)
    box -454 [expr {$ym + 45}] [expr {$xm + 62}] [expr {$ym + 50}]
    paint metal2
    box -454 [expr {$ym + 45}] -450 [expr {$ym + 50}]
    label SIMD_MODE center metal2
    foreach gx_off {19 38 57} {
        box [expr {$xm + $gx_off}] [expr {$ym + 45}] [expr {$xm + $gx_off + 5}] [expr {$ym + 50}]
        paint pc
        box [expr {$xm + $gx_off}] [expr {$ym + 45}] [expr {$xm + $gx_off + 5}] [expr {$ym + 50}]
        paint m2c
    }

    # Track B: C4_bar (ym+35..40 = 803..808) <- tapped from CLA0 Row 3 C4_bar @ (737, 643)
    box [expr {$xm + 89}] [expr {$ym + 35}] 742 [expr {$ym + 40}]
    paint metal2
    foreach gx_off {89 108} {
        box [expr {$xm + $gx_off}] [expr {$ym + 35}] [expr {$xm + $gx_off + 5}] [expr {$ym + 40}]
        paint pc
        box [expr {$xm + $gx_off}] [expr {$ym + 35}] [expr {$xm + $gx_off + 5}] [expr {$ym + 40}]
        paint m2c
    }
    # C4_bar vertical bridge -> Metal1 tunnel under Middle Clock Bar (736..744) -> Track B
    box 737 643 742 648
    paint m2c
    box 737 643 742 718
    paint metal2
    box 737 713 742 718
    paint m2c
    box 737 713 742 762
    paint metal1
    box 737 757 742 762
    paint m2c
    box 737 757 742 [expr {$ym + 40}]
    paint metal2

    # Track A: Cin_1 (ym+25..30 = 793..798) -> CLA1 Carry Spine (268)
    box 268 [expr {$ym + 25}] [expr {$xm + 104}] [expr {$ym + 30}]
    paint metal2
    box [expr {$xm + 48}] [expr {$ym + 25}] [expr {$xm + 53}] [expr {$ym + 30}]
    paint m2c
    box [expr {$xm + 99}] [expr {$ym + 25}] [expr {$xm + 104}] [expr {$ym + 30}]
    paint m2c
    box 268 [expr {$ym + 25}] 273 [expr {$ym + 30}]
    paint m2c
}

# =========================================================================
# TOP-LEVEL 8-BIT ASSEMBLY
# =========================================================================
set y_top 920

# 1. Lower Nibble (CLA0: A[3:0], B[3:0], C0_in -> S[3:0], C4)
draw_cla_4bit_nibble 0 0 $is_baseline

# 2. Upper Nibble (CLA1: A[7:4], B[7:4], Cin_1 -> S[7:4], C8)
draw_cla_4bit_nibble $y_top 1 $is_baseline

# 3. Inter-Nibble Carry Link (4T NOR2 vs. Baseline Direct Metal Bridge)
if {!$is_baseline} {
    draw_simd_nor2_gate 360 768
} else {
    box 763 640 768 718
    paint metal2
    box 763 713 768 718
    paint m2c
    box 763 713 768 762
    paint metal1
    box 763 757 768 762
    paint m2c
    box 763 757 768 798
    paint metal2
    box 268 793 768 798
    paint metal2
    box 268 793 273 798
    paint m2c
}

# =========================================================================
# 3-RUNG CLOSED CLOCK LADDER & CONTINUOUS 6-COLUMN POWER GRID
# =========================================================================
box -476 -126 -472 [expr {$y_top + 744}]
paint metal1
box -246 -126 -242 [expr {$y_top + 744}]
paint metal1
box 990  -126 994  [expr {$y_top + 744}]
paint metal1

# Rung 1: Bottom Clock Bar (metal2, y = -126..-118)
box -476 -126 995 -118
paint metal2
box -476 -126 -471 -121
paint m2c
box -246 -126 -241 -121
paint m2c
box 990  -126 995  -121
paint m2c
box 256 -126 264 -118
label clk center metal2

# Rung 2: Middle Clock Bar (metal2, y = 736..744)
box -476 736 995 744
paint metal2
box -476 736 -471 741
paint m2c
box -246 736 -241 741
paint m2c
box 990  736 995  741
paint m2c

# Rung 3: Top Clock Bar (metal2, y = y_top+736 .. y_top+744)
box -476 [expr {$y_top + 736}] 995 [expr {$y_top + 744}]
paint metal2
box -476 [expr {$y_top + 739}] -471 [expr {$y_top + 744}]
paint m2c
box -246 [expr {$y_top + 739}] -241 [expr {$y_top + 744}]
paint m2c
box 990  [expr {$y_top + 739}] 995  [expr {$y_top + 744}]
paint m2c

# 6 Continuous Vertical GND Columns (metal1) + Bottom Global GND Bus
box -460 -144 -456 [expr {$y_top + 534}]
paint metal1
box -230 -144 -226 [expr {$y_top + 534}]
paint metal1
box 0    -144 4    [expr {$y_top + 534}]
paint metal1
box 360  -144 364  [expr {$y_top + 534}]
paint metal1
box 820  -144 824  [expr {$y_top + 534}]
paint metal1
box 1006 -144 1010 [expr {$y_top + 638}]
paint metal1
box -460 -144 1010 -132
paint metal1
box 0 -144 12 -132
label gnd center metal1

# 6 Continuous Vertical VDD Columns (metal1) + Top Global VDD Bus
box -260 0    -256 [expr {$y_top + 764}]
paint metal1
box -30  -104 -26  [expr {$y_top + 764}]
paint metal1
box 240  0    244  [expr {$y_top + 764}]
paint metal1
box 776  0    780  [expr {$y_top + 764}]
paint metal1
box 980  0    984  [expr {$y_top + 764}]
paint metal1
box 1242 0    1246 [expr {$y_top + 764}]
paint metal1
box -260 [expr {$y_top + 752}] 1246 [expr {$y_top + 764}]
paint metal1
box 240 [expr {$y_top + 752}] 252 [expr {$y_top + 764}]
label vdd center metal1

# Format Labels
select top cell
box -600 -250 1400 1850
select area labels
catch {
    setlabel font FreeSans
    setlabel size 18lambda
}
select clear

# =========================================================================
# SAVE, VERIFY 0 DRC, EXPORT GDSII & EXTRACT POST-LAYOUT SPICE
# =========================================================================
save $cell_name

drc on
select top cell
drc check
drc catchup
puts "========================================================"
puts "Cell: $cell_name"
drc count
puts "========================================================"

cif ostyle lambda=0.09(p)
gds rescale false
gds write $cell_name

extract all
ext2spice lvs
ext2spice cthresh 0.01
ext2spice rthresh 1
ext2spice -o "${cell_name}_postlayout.spice"
puts "Option 2+3 Hybrid Complete for $cell_name!"