* ============================================================================
* Part-I Q3, Q4, Q5: Post-Layout 4-Bit P/G Block Functionality & Delay Testbench
* Technology: 180nm CMOS (VDD = 1.8V, lambda = 0.09um)
* Verifies: P_i = A_i ^ B_i (XOR) and G_i = A_i * B_i (AND) across bits 0..3
* ============================================================================

.include "TSMC_180nm.txt"
.include "pg_block_4bit_postlayout.spice"

.param VDD_VAL = 1.8
.param LAMBDA  = 0.09u

* --- Power Supply (Note: 'gnd' is built-in global node 0 in NGSPICE) ---
Vdd vdd 0 DC {VDD_VAL}

* --- Standard 2x Inverter Loads on P[3:0] and G[3:0] (Wp=20l, Wn=10l) ---
Mp_P0 P0_ld P0 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_P0 P0_ld P0 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_P1 P1_ld P1 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_P1 P1_ld P1 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_P2 P2_ld P2 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_P2 P2_ld P2 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_P3 P3_ld P3 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_P3 P3_ld P3 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}

Mp_G0 G0_ld G0 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_G0 G0_ld G0 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_G1 G1_ld G1 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_G1 G1_ld G1 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_G2 G2_ld G2 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_G2 G2_ld G2 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_G3 G3_ld G3 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_G3 G3_ld G3 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}

* --- Exhaustive 4-State Input Stimulus (50ps input slew) ---
* Window 1 (0..2ns):  A=0, B=0 -> P=0, G=0
* Window 2 (2..4ns):  A=1, B=0 -> P=1 (rises), G=0
* Window 3 (4..6ns):  A=1, B=1 -> P=0 (falls), G=1 (rises)
* Window 4 (6..8ns):  A=0, B=1 -> P=1 (rises), G=0 (falls)
* Window 5 (8..10ns): A=0, B=0 -> P=0 (falls), G=0

* Bit 0 & Bit 2 follow the primary stimulus
V_A0 A0 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  6n {VDD_VAL}  6.05n 0  10n 0)
V_B0 B0 0 PWL(0n 0  4n 0  4.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)

V_A2 A2 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  6n {VDD_VAL}  6.05n 0  10n 0)
V_B2 B2 0 PWL(0n 0  4n 0  4.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)

* Bit 1 & Bit 3 swap A/B arrival order to verify both input paths simultaneously
V_A1 A1 0 PWL(0n 0  4n 0  4.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)
V_B1 B1 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  6n {VDD_VAL}  6.05n 0  10n 0)

V_A3 A3 0 PWL(0n 0  4n 0  4.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)
V_B3 B3 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  6n {VDD_VAL}  6.05n 0  10n 0)

.tran 1p 10n

* --- Time-Bracketed Propagation Delay Measurements (.meas at 50% VDD = 0.9V) ---
* 1. Propagate (P0) Delays from Input A0 (Inverter + XNOR Mux + Output Buffer path)
.meas tran tpd_A_to_P_LH TRIG v(A0) VAL=0.9 RISE=1 TARG v(P0) VAL=0.9 RISE=1 FROM=1.5n TO=3.5n
.meas tran tpd_A_to_P_HL TRIG v(A0) VAL=0.9 FALL=1 TARG v(P0) VAL=0.9 RISE=1 FROM=5.5n TO=7.5n

* 2. Propagate (P0) Delays from Input B0 (Direct XNOR Mux + Output Buffer path)
.meas tran tpd_B_to_P_HL TRIG v(B0) VAL=0.9 RISE=1 TARG v(P0) VAL=0.9 FALL=1 FROM=3.5n TO=5.5n
.meas tran tpd_B_to_P_LH TRIG v(B0) VAL=0.9 FALL=1 TARG v(P0) VAL=0.9 FALL=1 FROM=7.5n TO=9.5n

* 3. Generate (G0) Delays (NAND2 + Output Buffer path)
.meas tran tpd_B_to_G_LH TRIG v(B0) VAL=0.9 RISE=1 TARG v(G0) VAL=0.9 RISE=1 FROM=3.5n TO=5.5n
.meas tran tpd_A_to_G_HL TRIG v(A0) VAL=0.9 FALL=1 TARG v(G0) VAL=0.9 FALL=1 FROM=5.5n TO=7.5n

* 4. Worst-Case Propagate & Generate Delays
.meas tran tpd_P_max PARAM='max(max(tpd_A_to_P_LH, tpd_A_to_P_HL), max(tpd_B_to_P_HL, tpd_B_to_P_LH))'
.meas tran tpd_G_max PARAM='max(tpd_B_to_G_LH, tpd_A_to_G_HL)'

.control
run
set curplottitle="YourName-RollNo-Q3-Part1-4Bit-PG-Block"
set color0=white
set color1=black
set xbrushwidth=2

* Plot 1: Bit 0 Complete Truth Table Verification (A0, B0 -> P0, G0)
plot v(A0)+6.0 v(B0)+4.0 v(P0)+2.0 v(G0) xlabel "Time (s)" ylabel "Bit 0: A0, B0, P0, G0 (V)"

* Plot 2: All 4 Propagate & Generate Outputs across the 4-bit array
plot v(P0)+6.0 v(P1)+4.0 v(G0)+2.0 v(G1) xlabel "Time (s)" ylabel "4-Bit Array Outputs P0, P1, G0, G1 (V)"
.endc

.end