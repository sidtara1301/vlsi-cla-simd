* ============================================================================
* Post-Layout 4-Bit Sum Block Functionality & Delay Testbench (tb_sum_block_4bit.sp)
* Technology: 180nm CMOS (VDD = 1.8V, lambda = 0.09um)
* Verifies: S_i = P_i ^ C_i (XOR) across bits 0..3
* ============================================================================

.include "TSMC_180nm.txt"
.include "sum_block_4bit_postlayout.spice"

.param VDD_VAL = 1.8
.param LAMBDA  = 0.09u

Vdd vdd 0 DC {VDD_VAL}

* --- Standard 2x CMOS Inverter Loads on S0..S3 (Wp=20l, Wn=10l) ---
Mp_S0 S0_ld S0 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_S0 S0_ld S0 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_S1 S1_ld S1 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_S1 S1_ld S1 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_S2 S2_ld S2 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_S2 S2_ld S2 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_S3 S3_ld S3 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_S3 S3_ld S3 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}

* --- Exhaustive 4-State XOR Input Stimulus (50ps input transition time) ---
* Window 1 (0..2ns):  P=0, C=0 -> S=0
* Window 2 (2..4ns):  P=1, C=0 -> S=1 (P rising -> S rising)
* Window 3 (4..6ns):  P=1, C=1 -> S=0 (C rising -> S falling)
* Window 4 (6..8ns):  P=0, C=1 -> S=1 (P falling -> S rising)
* Window 5 (8..10ns): P=0, C=0 -> S=0 (C falling -> S falling)

V_P0 P0 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  6n {VDD_VAL}  6.05n 0  10n 0)
V_C0 C0 0 PWL(0n 0  4n 0  4.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)

V_P2 P2 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  6n {VDD_VAL}  6.05n 0  10n 0)
V_C2 C2 0 PWL(0n 0  4n 0  4.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)

* Bits 1 & 3 reverse P/C arrival order to test opposite transitions simultaneously
V_P1 P1 0 PWL(0n 0  4n 0  4.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)
V_C1 C1 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  6n {VDD_VAL}  6.05n 0  10n 0)

V_P3 P3 0 PWL(0n 0  4n 0  4.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)
V_C3 C3 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  6n {VDD_VAL}  6.05n 0  10n 0)

.tran 1p 10n

* --- Time-Bracketed Propagation Delay Measurements (.meas at 50% VDD = 0.9V) ---
.meas tran tpd_P_to_S_LH TRIG v(P0) VAL=0.9 RISE=1 TARG v(S0) VAL=0.9 RISE=1 FROM=1.5n TO=3.5n
.meas tran tpd_C_to_S_HL TRIG v(C0) VAL=0.9 RISE=1 TARG v(S0) VAL=0.9 FALL=1 FROM=3.5n TO=5.5n
.meas tran tpd_P_to_S_HL TRIG v(P0) VAL=0.9 FALL=1 TARG v(S0) VAL=0.9 RISE=1 FROM=5.5n TO=7.5n
.meas tran tpd_C_to_S_LH TRIG v(C0) VAL=0.9 FALL=1 TARG v(S0) VAL=0.9 FALL=1 FROM=7.5n TO=9.5n

.meas tran tpd_S_max PARAM='max(max(tpd_P_to_S_LH, tpd_P_to_S_HL), max(tpd_C_to_S_HL, tpd_C_to_S_LH))'

.control
run
set curplottitle="YourName-RollNo-4Bit-Sum-Block"
set color0=white
set color1=black
set xbrushwidth=2

* Plot 1: Bit 0 Complete XOR Truth Table Verification (P0, C0 -> S0)
plot v(P0)+4.0 v(C0)+2.0 v(S0) xlabel "Time (s)" ylabel "Bit 0: P0, C0, S0 (V) [Stacked]"

* Plot 2: All 4 Sum Outputs S0..S3
plot v(S0)+6.0 v(S1)+4.0 v(S2)+2.0 v(S3) xlabel "Time (s)" ylabel "4-Bit Sum Outputs S0..S3 (V) [Stacked]"
.endc

.end