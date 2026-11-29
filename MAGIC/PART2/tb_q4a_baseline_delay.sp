* ==============================================================================
* Q4(a): Baseline Direct 8-Bit CLA Worst-Case Carry Delay (No SIMD Gating Mux)
*   - Vector: A = 0xFF, B = 0x00, C0_in toggles 0 -> 1 (and 1 -> 0)
* ==============================================================================
.include "TSMC_180nm.txt"
.include "cla_adder_8bit_baseline_postlayout.spice"

.param VDD  = 1.8
.param TCLK = 3n
.param TSET = 60p

Vvdd vdd 0 DC {VDD}

Vclk clk 0 PULSE(0 {VDD} 0.5n 20p 20p {TCLK/2 - 20p} {TCLK})

* A = 0xFF, B = 0x00
Va0 A0_in 0 DC {VDD}
Va1 A1_in 0 DC {VDD}
Va2 A2_in 0 DC {VDD}
Va3 A3_in 0 DC {VDD}
Va4 A4_in 0 DC {VDD}
Va5 A5_in 0 DC {VDD}
Va6 A6_in 0 DC {VDD}
Va7 A7_in 0 DC {VDD}

Vb0 B0_in 0 DC 0
Vb1 B1_in 0 DC 0
Vb2 B2_in 0 DC 0
Vb3 B3_in 0 DC 0
Vb4 B4_in 0 DC 0
Vb5 B5_in 0 DC 0
Vb6 B6_in 0 DC 0
Vb7 B7_in 0 DC 0

* C0_in toggles 0 -> 1 at 2n (launched at 3.5n) and 1 -> 0 at 8n (launched at 9.5n)
Vc0 C0_in 0 PWL(0 0 2n 0 2.02n {VDD} 8n {VDD} 8.02n 0)

.tran 5p 14n

* --- 1. Q4(a) Baseline Delay: C0 -> S7_comb (0 -> 1 toggle and 1 -> 0 toggle) ---
.meas tran tpd_base_c0_s7_hl TRIG v(C0)      VAL='VDD/2' RISE=1 TD=3.4n TARG v(S7_comb) VAL='VDD/2' FALL=1 TD=3.4n
.meas tran tpd_base_c0_s7_lh TRIG v(C0)      VAL='VDD/2' FALL=1 TD=9.4n TARG v(S7_comb) VAL='VDD/2' RISE=1 TD=9.4n
.meas tran tpd_base_worst    PARAM='max(tpd_base_c0_s7_hl, tpd_base_c0_s7_lh)'

* --- 2. Direct Metal Bridge Delay Alone (C4_comb -> Cin_1) ---
.meas tran tpd_wire_lh       TRIG v(C4_comb) VAL='VDD/2' RISE=1 TD=3.4n TARG v(Cin_1)   VAL='VDD/2' RISE=1 TD=3.4n

* --- 3. Baseline Pipeline Delay & fmax ---
.meas tran tpath_base_hl     TRIG v(clk) VAL='VDD/2' RISE=1 TD=3.4n TARG v(S7_comb) VAL='VDD/2' FALL=1 TD=3.4n
.meas tran tpath_base_lh     TRIG v(clk) VAL='VDD/2' RISE=1 TD=9.4n TARG v(S7_comb) VAL='VDD/2' RISE=1 TD=9.4n
.meas tran tmin_base         PARAM='max(tpath_base_hl, tpath_base_lh) + TSET'
.meas tran fmax_base_mhz     PARAM='1e-6 / tmin_base'

.control
run
print tpd_base_c0_s7_hl tpd_base_c0_s7_lh tpd_base_worst tpd_wire_lh
print tmin_base fmax_base_mhz
.endc
.end