* ==============================================================================
* Q3 (Mode 0) & Q4(a) (SIMD): Worst-Case Propagation Delay in 8-Bit Mode
*   - Cycles 1-5: A = 0xFF, B = 0x00, C0_in toggles 0 -> 1 -> 0 (C0 -> S7_comb)
*   - Cycles 6-9: A = 0xFF, B[7:1] = 0, C0_in = 0, B0_in toggles 0 -> 1 -> 0
* ==============================================================================
.include "TSMC_180nm.txt"
.include "cla_adder_8bit_simd_postlayout.spice"

.param VDD  = 1.8
.param TCLK = 3n
.param TSET = 60p

* Power Supplies (case-insensitive tie to .global Vdd Gnd)
Vvdd vdd 0 DC {VDD}

* Clock (Rising edges at 0.5n, 3.5n, 6.5n, 9.5n, 12.5n, 15.5n, 18.5n, 21.5n, 24.5n)
Vclk clk 0 PULSE(0 {VDD} 0.5n 20p 20p {TCLK/2 - 20p} {TCLK})

* Static SIMD_MODE = 0 (8-Bit Reconfigurable Mode)
Vsimd SIMD_MODE 0 DC 0

* A[7:0] = 0xFF (All Propagate P0..P7 = 1)
Va0 A0_in 0 DC {VDD}
Va1 A1_in 0 DC {VDD}
Va2 A2_in 0 DC {VDD}
Va3 A3_in 0 DC {VDD}
Va4 A4_in 0 DC {VDD}
Va5 A5_in 0 DC {VDD}
Va6 A6_in 0 DC {VDD}
Va7 A7_in 0 DC {VDD}

* B[7:1] = 0; B0_in toggles 0 -> 1 at 14n (launched at 15.5n) and 1 -> 0 at 20n (launched at 21.5n)
Vb0 B0_in 0 PWL(0 0 14n 0 14.02n {VDD} 20n {VDD} 20.02n 0)
Vb1 B1_in 0 DC 0
Vb2 B2_in 0 DC 0
Vb3 B3_in 0 DC 0
Vb4 B4_in 0 DC 0
Vb5 B5_in 0 DC 0
Vb6 B6_in 0 DC 0
Vb7 B7_in 0 DC 0

* C0_in toggles 0 -> 1 at 2n (launched at 3.5n) and 1 -> 0 at 8n (launched at 9.5n)
Vc0 C0_in 0 PWL(0 0 2n 0 2.02n {VDD} 8n {VDD} 8.02n 0)

.tran 5p 26n

* --- 1. Q4(a) Required Vector: C0 -> S7_comb (0 -> 1 and 1 -> 0) ---
.meas tran tpd_c0_s7_hl    TRIG v(C0)      VAL='VDD/2' RISE=1 TD=3.4n  TARG v(S7_comb) VAL='VDD/2' FALL=1 TD=3.4n
.meas tran tpd_c0_s7_lh    TRIG v(C0)      VAL='VDD/2' FALL=1 TD=9.4n  TARG v(S7_comb) VAL='VDD/2' RISE=1 TD=9.4n
.meas tran tpd_c0_s7_worst PARAM='max(tpd_c0_s7_hl, tpd_c0_s7_lh)'

* --- 2. Inter-Nibble Transmission Gate Delay Alone (C4_comb -> Cin_1) ---
.meas tran tpd_tg_lh       TRIG v(C4_comb) VAL='VDD/2' RISE=1 TD=3.4n  TARG v(Cin_1)   VAL='VDD/2' RISE=1 TD=3.4n
.meas tran tpd_tg_hl       TRIG v(C4_comb) VAL='VDD/2' FALL=1 TD=9.4n  TARG v(Cin_1)   VAL='VDD/2' FALL=1 TD=9.4n

* --- 3. Full Worst-Case Vector via P/G0: B0 -> S7_comb ---
.meas tran tpd_b0_s7_hl    TRIG v(B0)      VAL='VDD/2' RISE=1 TD=15.4n TARG v(S7_comb) VAL='VDD/2' FALL=1 TD=15.4n
.meas tran tpd_b0_s7_lh    TRIG v(B0)      VAL='VDD/2' FALL=1 TD=21.4n TARG v(S7_comb) VAL='VDD/2' RISE=1 TD=21.4n
.meas tran tpd_b0_s7_worst PARAM='max(tpd_b0_s7_hl, tpd_b0_s7_lh)'

* --- 4. Pipeline Clock-to-Combinational Path & Max Operating Frequency (fmax) ---
.meas tran tpath_c0_hl     TRIG v(clk) VAL='VDD/2' RISE=1 TD=3.4n  TARG v(S7_comb) VAL='VDD/2' FALL=1 TD=3.4n
.meas tran tpath_c0_lh     TRIG v(clk) VAL='VDD/2' RISE=1 TD=9.4n  TARG v(S7_comb) VAL='VDD/2' RISE=1 TD=9.4n
.meas tran tpath_b0_hl     TRIG v(clk) VAL='VDD/2' RISE=1 TD=15.4n TARG v(S7_comb) VAL='VDD/2' FALL=1 TD=15.4n
.meas tran tpath_b0_lh     TRIG v(clk) VAL='VDD/2' RISE=1 TD=21.4n TARG v(S7_comb) VAL='VDD/2' RISE=1 TD=21.4n
.meas tran tpath_max_m0    PARAM='max(max(tpath_c0_hl, tpath_c0_lh), max(tpath_b0_hl, tpath_b0_lh))'
.meas tran tmin_mode0      PARAM='tpath_max_m0 + TSET'
.meas tran fmax_mode0_mhz  PARAM='1e-6 / tmin_mode0'

* --- 5. Output Register Switching Check Driving 20l/10l Load Inverter ---
.meas tran tpcq_s7_load_hl TRIG v(clk) VAL='VDD/2' RISE=1 TD=6.4n  TARG v(S7)      VAL='VDD/2' FALL=1 TD=6.4n
.meas tran tpcq_s7_load_lh TRIG v(clk) VAL='VDD/2' RISE=1 TD=12.4n TARG v(S7)      VAL='VDD/2' RISE=1 TD=12.4n

.control
run
print tpd_c0_s7_hl tpd_c0_s7_lh tpd_c0_s7_worst
print tpd_tg_lh tpd_tg_hl
print tpd_b0_s7_hl tpd_b0_s7_lh tpd_b0_s7_worst
print tpath_max_m0 tmin_mode0 fmax_mode0_mhz
print tpcq_s7_load_hl tpcq_s7_load_lh
plot v(clk) v(C0)+2.2 v(C4_comb)+4.4 v(Cin_1)+6.6 v(S7_comb)+8.8 v(S7)+11.0
.endc
.end