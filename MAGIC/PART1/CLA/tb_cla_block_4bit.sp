* ============================================================================
* Post-Layout 4-Bit True Parallel CLA Generator Testbench (tb_cla_block_4bit.sp)
* Technology: 180nm CMOS (VDD = 1.8V, lambda = 0.09um)
* Verifies: Parallel Look-Ahead Equations for C1, C2, C3, C4 & Extracts Delays
* ============================================================================

.include "TSMC_180nm.txt"
.include "cla_block_4bit_postlayout.spice"

.param VDD_VAL = 1.8
.param LAMBDA  = 0.09u

* --- Power Supply (Note: 'gnd' in MAGIC maps to global node 0 in NGSPICE) ---
Vdd vdd 0 DC {VDD_VAL}

* --- Standard 2x CMOS Inverter Loads on C1, C2, C3, C4 (Wp=20l, Wn=10l) ---
Mp_C1 C1_ld C1 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_C1 C1_ld C1 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_C2 C2_ld C2 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_C2 C2_ld C2 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_C3 C3_ld C3 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_C3 C3_ld C3 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}
Mp_C4 C4_ld C4 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_C4 C4_ld C4 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}

* --- Input Stimulus (50ps input transition time) ---
* Window 1 (0..2ns):   P=1111, G=0000, C0=0 -> C1=0, C2=0, C3=0, C4=0
* Window 2 (2..4ns):   P=1111, G=0000, C0=1 -> C1=1, C2=1, C3=1, C4=1 (C0 Look-Ahead Rise)
* Window 3 (4..6ns):   P=1111, G=0000, C0=0 -> C1=0, C2=0, C3=0, C4=0 (C0 Look-Ahead Fall)
* Window 4 (6..8ns):   P=1111, G0=1,   C0=0 -> C1=1, C2=1, C3=1, C4=1 (G0 Look-Ahead Rise/Fall)
* Window 5 (8..10ns):  P=0000, G1..3=1,C0=0 -> C1=0, C2=1, C3=1, C4=1 (Direct G1..G3 Generate)

* Propagate Inputs P0..P3 (High during 0..8ns for carry propagation, Low during 8..10ns)
V_P0 P0 0 PWL(0n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)
V_P1 P1 0 PWL(0n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)
V_P2 P2 0 PWL(0n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)
V_P3 P3 0 PWL(0n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)

* Carry-In C0 (Rises at 2ns, Falls at 4ns)
V_C0 C0 0 PWL(0n 0  2n 0  2.05n {VDD_VAL}  4n {VDD_VAL}  4.05n 0  10n 0)

* Generate Input G0 (Rises at 6ns, Falls at 8ns)
V_G0 G0 0 PWL(0n 0  6n 0  6.05n {VDD_VAL}  8n {VDD_VAL}  8.05n 0  10n 0)

* Generate Inputs G1, G2, G3 (Pulse high at 8.5ns to test direct local generate branches)
V_G1 G1 0 PWL(0n 0  8.5n 0  8.55n {VDD_VAL}  10n {VDD_VAL})
V_G2 G2 0 PWL(0n 0  8.5n 0  8.55n {VDD_VAL}  10n {VDD_VAL})
V_G3 G3 0 PWL(0n 0  8.5n 0  8.55n {VDD_VAL}  10n {VDD_VAL})

.tran 1p 10n

* --- Propagation Delay Measurements (.meas at 50% VDD = 0.9V) ---
* 1. Parallel Carry-In (C0) to C1, C2, C3, C4 Rising Delays (at t = 2ns)
.meas tran tpd_C0_to_C1_LH TRIG v(C0) VAL=0.9 RISE=1 TARG v(C1) VAL=0.9 RISE=1 FROM=1.5n TO=3.5n
.meas tran tpd_C0_to_C2_LH TRIG v(C0) VAL=0.9 RISE=1 TARG v(C2) VAL=0.9 RISE=1 FROM=1.5n TO=3.5n
.meas tran tpd_C0_to_C3_LH TRIG v(C0) VAL=0.9 RISE=1 TARG v(C3) VAL=0.9 RISE=1 FROM=1.5n TO=3.5n
.meas tran tpd_C0_to_C4_LH TRIG v(C0) VAL=0.9 RISE=1 TARG v(C4) VAL=0.9 RISE=1 FROM=1.5n TO=3.5n

* 2. Parallel Carry-In (C0) to C1, C2, C3, C4 Falling Delays (at t = 4ns)
.meas tran tpd_C0_to_C1_HL TRIG v(C0) VAL=0.9 FALL=1 TARG v(C1) VAL=0.9 FALL=1 FROM=3.5n TO=5.5n
.meas tran tpd_C0_to_C2_HL TRIG v(C0) VAL=0.9 FALL=1 TARG v(C2) VAL=0.9 FALL=1 FROM=3.5n TO=5.5n
.meas tran tpd_C0_to_C3_HL TRIG v(C0) VAL=0.9 FALL=1 TARG v(C3) VAL=0.9 FALL=1 FROM=3.5n TO=5.5n
.meas tran tpd_C0_to_C4_HL TRIG v(C0) VAL=0.9 FALL=1 TARG v(C4) VAL=0.9 FALL=1 FROM=3.5n TO=5.5n

* 3. Generate (G0) Look-Ahead to C4 Rising & Falling Delays (at t = 6ns and t = 8ns)
.meas tran tpd_G0_to_C4_LH TRIG v(G0) VAL=0.9 RISE=1 TARG v(C4) VAL=0.9 RISE=1 FROM=5.5n TO=7.5n
.meas tran tpd_G0_to_C4_HL TRIG v(G0) VAL=0.9 FALL=1 TARG v(C4) VAL=0.9 FALL=1 FROM=7.5n TO=9.5n

* 4. Worst-Case CLA Delay Summary
.meas tran tpd_CLA_max PARAM='max(max(tpd_C0_to_C4_LH, tpd_C0_to_C4_HL), max(tpd_G0_to_C4_LH, tpd_G0_to_C4_HL))'

.control
run
set curplottitle="YourName-RollNo-4Bit-True-Parallel-CLA"
set color0=white
set color1=black
set xbrushwidth=2

* Plot stacked waveforms for C0, G0, G1, and all 4 Carry Outputs (C1, C2, C3, C4)
plot v(C0)+12.0 v(G0)+10.0 v(G1)+8.0 v(C1)+6.0 v(C2)+4.0 v(C3)+2.0 v(C4) xlabel "Time (s)" ylabel "C0, G0, G1, C1..C4 (V) [Stacked]"
.endc

.end