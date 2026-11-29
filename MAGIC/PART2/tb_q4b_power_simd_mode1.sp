* ==============================================================================
* Q4(b) & 4(c): 10-Cycle Average Power & EDP at fmax — SIMD 8-BIT (SIMD_MODE=0)
* ==============================================================================
.include "TSMC_180nm.txt"
.include "cla_adder_8bit_simd_postlayout.spice"

.param VDD      = 1.8
.param TCLK = 1.88n     $ <--- Same TCLK (1/fmax) as baseline
.param TPD_MEAS = 0.82936n    $ <--- Replace with your measured tpd_c0_s7_hl from Q3A/Q4(a)

Vvdd vdd 0 DC {VDD}

Vclk  clk       0 PULSE(0 {VDD} {0.5*TCLK} 20p 20p {0.5*TCLK - 20p} {TCLK})
Vsimd SIMD_MODE 0 DC {VDD}

Va0 A0_in 0 DC {VDD}
Va1 A1_in 0 DC {VDD}
Va2 A2_in 0 DC {VDD}
Va3 A3_in 0 DC {VDD}
Va4 A4_in 0 DC {VDD}
Va5 A5_in 0 DC {VDD}
Va6 A6_in 0 DC {VDD}
Va7 A7_in 0 DC {VDD}

Vc0 C0_in 0 PULSE(0 {VDD} 0         20p 20p {TCLK - 20p}   {2*TCLK})
Vb0 B0_in 0 PULSE(0 {VDD} 0         20p 20p {2*TCLK - 20p} {4*TCLK})
Vb1 B1_in 0 DC 0
Vb2 B2_in 0 DC 0
Vb3 B3_in 0 DC 0
Vb4 B4_in 0 PULSE(0 {VDD} {TCLK}    20p 20p {2*TCLK - 20p} {4*TCLK})
Vb5 B5_in 0 DC 0
Vb6 B6_in 0 DC 0
Vb7 B7_in 0 DC 0

.tran 5p {13*TCLK}

.meas tran i_avg_m1      AVG i(Vvdd) FROM='2*TCLK' TO='12*TCLK'
.meas tran p_simd_m1_w   PARAM='-i_avg_m1 * VDD'
.meas tran p_simd_m1_mw  PARAM='p_simd_m1_w * 1e3'
.meas tran edp_m1_js     PARAM='p_simd_m1_w * TPD_MEAS * TPD_MEAS'
.meas tran edp_m1_e24    PARAM='edp_m1_js * 1e24'

.control
run
print p_simd_m1_mw edp_m1_js edp_m1_e24
.endc
.end