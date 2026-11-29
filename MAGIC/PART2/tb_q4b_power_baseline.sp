* ==============================================================================
* Q4(b) & 4(c): 10-Cycle Average Power & EDP at fmax — BASELINE DIRECT 8-BIT CLA
* ==============================================================================
.include "TSMC_180nm.txt"
.include "cla_adder_8bit_baseline_postlayout.spice"

.param VDD      = 1.8
.param TCLK = 1.88n     $ <--- Replace with your measured tmin_mode0 (1/fmax)
.param TPD_MEAS = 1.09899n     $ <--- Replace with your measured tpd_base_c0_s7_hl from Q4(a)

Vvdd vdd 0 DC {VDD}

* Clock rising edges at 0.5*TCLK, 1.5*TCLK, ..., 12.5*TCLK
Vclk clk 0 PULSE(0 {VDD} {0.5*TCLK} 20p 20p {0.5*TCLK - 20p} {TCLK})

* Identical 10-Cycle Switching Pattern Across All 3 Power Simulations:
*   - A[7:0] = 0xFF (full carry propagation path active)
*   - C0_in toggles every clock cycle (period = 2*TCLK)
*   - B0_in toggles every 2 cycles (period = 4*TCLK)
*   - B4_in toggles every 2 cycles (shifted by TCLK -> keeps CLA1 active in Mode 1 too)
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

* Average Supply Current & Power over exactly 10 clock cycles (2*TCLK to 12*TCLK)
.meas tran i_avg_base    AVG i(Vvdd) FROM='2*TCLK' TO='12*TCLK'
.meas tran p_base_w      PARAM='-i_avg_base * VDD'
.meas tran p_base_mw     PARAM='p_base_w * 1e3'
.meas tran edp_base_js   PARAM='p_base_w * TPD_MEAS * TPD_MEAS'
.meas tran edp_base_e24  PARAM='edp_base_js * 1e24'

.control
run
print p_base_mw edp_base_js edp_base_e24
.endc
.end