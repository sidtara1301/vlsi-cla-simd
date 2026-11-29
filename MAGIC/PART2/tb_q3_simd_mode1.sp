* ==============================================================================
* Q3 (Mode 1): Worst-Case Propagation Delay in Dual 4-Bit SIMD Mode (SIMD_MODE=1)
*   - Lower lane (CLA0): A[3:0]=0xF, B[3:1]=0, B0_in toggles 0 -> 1 -> 0
*   - Upper lane (CLA1): A[7:4]=0xF, B[7:5]=0, B4_in toggles 0 -> 1 -> 0
*   - Verifies Cin_1 stays clamped at 0V even while C4_comb switches 0 -> VDD
* ==============================================================================
.include "TSMC_180nm.txt"
.include "cla_adder_8bit_simd_postlayout.spice"

.param VDD  = 1.8
.param TCLK = 3n
.param TSET = 60p

Vvdd vdd 0 DC {VDD}

Vclk clk 0 PULSE(0 {VDD} 0.5n 20p 20p {TCLK/2 - 20p} {TCLK})

* Static SIMD_MODE = 1 (Dual 4-Bit SIMD Mode)
Vsimd SIMD_MODE 0 DC {VDD}

* A[7:0] = 0xFF
Va0 A0_in 0 DC {VDD}
Va1 A1_in 0 DC {VDD}
Va2 A2_in 0 DC {VDD}
Va3 A3_in 0 DC {VDD}
Va4 A4_in 0 DC {VDD}
Va5 A5_in 0 DC {VDD}
Va6 A6_in 0 DC {VDD}
Va7 A7_in 0 DC {VDD}

* Toggle B0_in (CLA0 worst case) and B4_in (CLA1 worst case) simultaneously
Vb0 B0_in 0 PWL(0 0 2n 0 2.02n {VDD} 8n {VDD} 8.02n 0)
Vb1 B1_in 0 DC 0
Vb2 B2_in 0 DC 0
Vb3 B3_in 0 DC 0
Vb4 B4_in 0 PWL(0 0 2n 0 2.02n {VDD} 8n {VDD} 8.02n 0)
Vb5 B5_in 0 DC 0
Vb6 B6_in 0 DC 0
Vb7 B7_in 0 DC 0
Vc0 C0_in 0 DC 0

.tran 5p 14n

* --- 1. Lower 4-Bit Lane (CLA0) Worst-Case Delay (B0 -> S3_comb & C4_comb) ---
.meas tran tpd_cla0_hl      TRIG v(B0) VAL='VDD/2' RISE=1 TD=3.4n TARG v(S3_comb) VAL='VDD/2' FALL=1 TD=3.4n
.meas tran tpd_cla0_lh      TRIG v(B0) VAL='VDD/2' FALL=1 TD=9.4n TARG v(S3_comb) VAL='VDD/2' RISE=1 TD=9.4n
.meas tran tpd_cla0_worst   PARAM='max(tpd_cla0_hl, tpd_cla0_lh)'

* --- 2. Upper 4-Bit Lane (CLA1) Worst-Case Delay (B4 -> S7_comb & C8_comb) ---
.meas tran tpd_cla1_hl      TRIG v(B4) VAL='VDD/2' RISE=1 TD=3.4n TARG v(S7_comb) VAL='VDD/2' FALL=1 TD=3.4n
.meas tran tpd_cla1_lh      TRIG v(B4) VAL='VDD/2' FALL=1 TD=9.4n TARG v(S7_comb) VAL='VDD/2' RISE=1 TD=9.4n
.meas tran tpd_cla1_worst   PARAM='max(tpd_cla1_hl, tpd_cla1_lh)'

* --- 3. Overall Mode 1 Worst-Case Combinational Delay & Max Frequency ---
.meas tran tpd_mode1_worst  PARAM='max(tpd_cla0_worst, tpd_cla1_worst)'
.meas tran tpath_cla0_hl    TRIG v(clk) VAL='VDD/2' RISE=1 TD=3.4n TARG v(S3_comb) VAL='VDD/2' FALL=1 TD=3.4n
.meas tran tpath_cla0_lh    TRIG v(clk) VAL='VDD/2' RISE=1 TD=9.4n TARG v(S3_comb) VAL='VDD/2' RISE=1 TD=9.4n
.meas tran tpath_cla1_hl    TRIG v(clk) VAL='VDD/2' RISE=1 TD=3.4n TARG v(S7_comb) VAL='VDD/2' FALL=1 TD=3.4n
.meas tran tpath_cla1_lh    TRIG v(clk) VAL='VDD/2' RISE=1 TD=9.4n TARG v(S7_comb) VAL='VDD/2' RISE=1 TD=9.4n
.meas tran tpath_max_m1     PARAM='max(max(tpath_cla0_hl, tpath_cla0_lh), max(tpath_cla1_hl, tpath_cla1_lh))'
.meas tran tmin_mode1       PARAM='tpath_max_m1 + TSET'
.meas tran fmax_mode1_mhz   PARAM='1e-6 / tmin_mode1'

* --- 4. Verify Carry Isolation (Cin_1 must stay ~0V while C4_comb switches) ---
.meas tran cin1_max_noise   MAX v(Cin_1) FROM=3n TO=13n

.control
run
let tpd_cla0_worst  = max(tpd_cla0_hl, tpd_cla0_lh)
let tpd_cla1_worst  = max(tpd_cla1_hl, tpd_cla1_lh)
let tpd_mode1_worst = max(tpd_cla0_worst, tpd_cla1_worst)
let tpath_max_m1    = max(max(tpath_cla0_hl, tpath_cla0_lh), max(tpath_cla1_hl, tpath_cla1_lh))
let tmin_mode1      = tpath_max_m1 + 60p
let fmax_mode1_mhz  = 1e-6 / tmin_mode1
print tpd_cla0_worst tpd_cla1_worst tpd_mode1_worst tpath_max_m1 tmin_mode1 fmax_mode1_mhz cin1_max_noise
.endc
.end