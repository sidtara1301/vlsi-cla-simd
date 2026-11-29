* ============================================================================
* Complete Pipelined 4-Bit CLA Adder Testbench (tb_cla_adder_4bit.sp)
* Verifies:
*   1) Input TSPC DFFs (A0..A3, B0..B3, C0)
*   2) 4-Bit P/G, True Parallel CLA Generator, and Sum Blocks
*   3) Output TSPC DFFs (S0..S3, C4) & Handout Load Inverters (S0_inv..C4_inv)
*   4) Maximum Clock Frequency (F_max) & Average Dynamic Power (P_avg)
* ============================================================================

.include "TSMC_180nm.txt"
.include "cla_adder_4bit_postlayout.spice"

.param VDD_VAL = 1.8
.param LAMBDA  = 0.09u

* --- Power Supply ---
Vdd vdd 0 DC {VDD_VAL}

* --- Clock Source: Period = 3ns (Rising Edges at 1ns, 4ns, 7ns, 10ns, 13ns, 16ns) ---
Vclk clk 0 PULSE(0 {VDD_VAL} 1n 50p 50p 1.45n 3n)

* --- Pipelined Input Stimulus (1ns setup time before each rising clock edge) ---
* Edge 1 (t = 1ns):  A=0000, B=0000, C0=0 -> Initializes all DFFs to 0V
* Edge 2 (t = 4ns):  A=1111, B=0000, C0=0 -> Comb: S=1111, C4=0 | Out DFFs: S=0000, C4=0
* Edge 3 (t = 7ns):  A=1111, B=0000, C0=1 -> Comb: S=0000, C4=1 | Out DFFs: S=1111, C4=0
* Edge 4 (t = 10ns): A=1111, B=0000, C0=0 -> Comb: S=1111, C4=0 | Out DFFs: S=0000, C4=1
* Edge 5 (t = 13ns): A=1111, B=0001, C0=0 -> Comb: S=0000, C4=1 | Out DFFs: S=1111, C4=0
* Edge 6 (t = 16ns): Captures Vector 4 into Output DFFs         | Out DFFs: S=0000, C4=1

V_A0 A0_in 0 PWL(0n 0  3n 0  3.05n {VDD_VAL}  18n {VDD_VAL})
V_A1 A1_in 0 PWL(0n 0  3n 0  3.05n {VDD_VAL}  18n {VDD_VAL})
V_A2 A2_in 0 PWL(0n 0  3n 0  3.05n {VDD_VAL}  18n {VDD_VAL})
V_A3 A3_in 0 PWL(0n 0  3n 0  3.05n {VDD_VAL}  18n {VDD_VAL})

V_B0 B0_in 0 PWL(0n 0  12n 0  12.05n {VDD_VAL}  18n {VDD_VAL})
V_B1 B1_in 0 DC 0
V_B2 B2_in 0 DC 0
V_B3 B3_in 0 DC 0

V_C0 C0_in 0 PWL(0n 0  6n 0  6.05n {VDD_VAL}  9n {VDD_VAL}  9.05n 0  18n 0)

.tran 2p 18n

* ============================================================================
* 1. INPUT DFF CLOCK-TO-Q DELAYS (t_pcq,in)
* ============================================================================
.meas tran tpcq_A0_LH TRIG v(clk) VAL=0.9 RISE=1 TARG v(A0) VAL=0.9 RISE=1 FROM=3.8n  TO=5.5n
.meas tran tpcq_C0_LH TRIG v(clk) VAL=0.9 RISE=1 TARG v(C0) VAL=0.9 RISE=1 FROM=6.8n  TO=8.5n
.meas tran tpcq_C0_HL TRIG v(clk) VAL=0.9 RISE=1 TARG v(C0) VAL=0.9 FALL=1 FROM=9.8n  TO=11.5n
.meas tran tpcq_B0_LH TRIG v(clk) VAL=0.9 RISE=1 TARG v(B0) VAL=0.9 RISE=1 FROM=12.8n TO=14.5n

.meas tran tpcq_in_max PARAM='max(max(tpcq_a0_lh, tpcq_b0_lh), max(tpcq_c0_lh, tpcq_c0_hl))'

* ============================================================================
* 2. COMBINATIONAL CLA ADDER CRITICAL PATH DELAYS (t_pd,comb)
* ============================================================================
* Path A: A3 -> P3 -> S3_comb (at Edge 2, t = 4ns)
.meas tran tpd_A3_to_S3comb_LH TRIG v(A3) VAL=0.9 RISE=1 TARG v(S3_comb) VAL=0.9 RISE=1 FROM=3.8n TO=5.5n

* Path B: Carry-In C0 -> C4_comb & S3_comb (at Edge 3, t = 7ns & Edge 4, t = 10ns)
.meas tran tpd_C0_to_C4comb_LH TRIG v(C0) VAL=0.9 RISE=1 TARG v(C4_comb) VAL=0.9 RISE=1 FROM=6.8n TO=8.5n
.meas tran tpd_C0_to_S3comb_HL TRIG v(C0) VAL=0.9 RISE=1 TARG v(S3_comb) VAL=0.9 FALL=1 FROM=6.8n TO=8.5n
.meas tran tpd_C0_to_C4comb_HL TRIG v(C0) VAL=0.9 FALL=1 TARG v(C4_comb) VAL=0.9 FALL=1 FROM=9.8n TO=11.5n
.meas tran tpd_C0_to_S3comb_LH TRIG v(C0) VAL=0.9 FALL=1 TARG v(S3_comb) VAL=0.9 RISE=1 FROM=9.8n TO=11.5n

* Path C: Full Adder Critical Path B0 -> G0 -> C3/C4 -> S3_comb/C4_comb (at Edge 5, t = 13ns)
.meas tran tpd_B0_to_C4comb_LH TRIG v(B0) VAL=0.9 RISE=1 TARG v(C4_comb) VAL=0.9 RISE=1 FROM=12.8n TO=14.5n
.meas tran tpd_B0_to_S3comb_HL TRIG v(B0) VAL=0.9 RISE=1 TARG v(S3_comb) VAL=0.9 FALL=1 FROM=12.8n TO=14.5n

.meas tran tpd_comb_max PARAM='max(max(tpd_b0_to_c4comb_lh, tpd_b0_to_s3comb_hl), max(tpd_c0_to_c4comb_lh, tpd_c0_to_s3comb_hl))'

* ============================================================================
* 3. OUTPUT DFF CLOCK-TO-Q DELAYS (t_pcq,out)
* ============================================================================
.meas tran tpcq_out_S3_LH TRIG v(clk) VAL=0.9 RISE=1 TARG v(S3) VAL=0.9 RISE=1 FROM=6.8n  TO=8.5n
.meas tran tpcq_out_C4_LH TRIG v(clk) VAL=0.9 RISE=1 TARG v(C4) VAL=0.9 RISE=1 FROM=9.8n  TO=11.5n
.meas tran tpcq_out_S3_HL TRIG v(clk) VAL=0.9 RISE=1 TARG v(S3) VAL=0.9 FALL=1 FROM=9.8n  TO=11.5n
.meas tran tpcq_out_C4_HL TRIG v(clk) VAL=0.9 RISE=1 TARG v(C4) VAL=0.9 FALL=1 FROM=12.8n TO=14.5n

.meas tran tpcq_out_max PARAM='max(max(tpcq_out_s3_lh, tpcq_out_s3_hl), max(tpcq_out_c4_lh, tpcq_out_c4_hl))'

* ============================================================================
* 4. END-TO-END CLOCK-TO-COMBINATIONAL-OUTPUT PATH & MAX CLOCK FREQUENCY (F_max)
*    T_min = max(t_pcq,in + t_pd,comb) + t_setup
* ============================================================================
.meas tran tpath_clk_to_C4_C0 TRIG v(clk) VAL=0.9 RISE=1 TARG v(C4_comb) VAL=0.9 RISE=1 FROM=6.8n  TO=8.5n
.meas tran tpath_clk_to_S3_C0 TRIG v(clk) VAL=0.9 RISE=1 TARG v(S3_comb) VAL=0.9 FALL=1 FROM=6.8n  TO=8.5n
.meas tran tpath_clk_to_C4_B0 TRIG v(clk) VAL=0.9 RISE=1 TARG v(C4_comb) VAL=0.9 RISE=1 FROM=12.8n TO=14.5n
.meas tran tpath_clk_to_S3_B0 TRIG v(clk) VAL=0.9 RISE=1 TARG v(S3_comb) VAL=0.9 FALL=1 FROM=12.8n TO=14.5n

* Worst-Case Total Path Delay (t_pcq,in + t_pd,comb) directly from CLK edge to Output DFF input
.meas tran tpath_max PARAM='max(max(tpath_clk_to_c4_b0, tpath_clk_to_s3_b0), max(tpath_clk_to_c4_c0, tpath_clk_to_s3_c0))'

* TSPC DFF Stage-1 Setup Time (t_setup ~ 60ps in 180nm CMOS)
.meas tran t_min_period PARAM='tpath_max + 25e-12'
.meas tran f_max_hz     PARAM='1.0 / t_min_period'
.meas tran f_max_ghz    PARAM='(1.0 / t_min_period) / 1e9'

* ============================================================================
* 5. AVERAGE DYNAMIC POWER CONSUMPTION (From t = 1ns to t = 16ns)
* ============================================================================
.meas tran idd_avg   AVG i(Vdd) FROM=1n TO=16n
.meas tran p_avg_mw  PARAM='-1.8 * idd_avg * 1e3'
* 2. Critical-Path PDP = P_avg * tpath_max (in femtojoules)
.meas tran pdp_path_fj   PARAM='(p_avg_mw * 1e-3) * tpath_max * 1e15'
.control
run
set curplottitle="YourName-RollNo-Complete-Pipelined-4Bit-CLA-Adder"
set color0=white
set color1=black
set xbrushwidth=2

* Plot 1: Clock, Registered Inputs (A0, B0, C0), and Combinational Critical Outputs (S3_comb, C4_comb)
plot v(clk)+10.0 v(A0)+8.0 v(B0)+6.0 v(C0)+4.0 v(S3_comb)+2.0 v(C4_comb) xlabel "Time (s)" ylabel "Internal Pipeline Signals (V)"

* Plot 2: Clock and Final Registered Outputs (S0..S3, C4)
plot v(clk)+10.0 v(S0)+8.0 v(S1)+6.0 v(S2)+4.0 v(S3)+2.0 v(C4) xlabel "Time (s)" ylabel "Registered Outputs S0..S3, C4 (V)"

* Plot 3: Clock and Handout Inverter Load Outputs (S0_inv..S3_inv, C4_inv)
plot v(clk)+10.0 v(S0_inv)+8.0 v(S1_inv)+6.0 v(S2_inv)+4.0 v(S3_inv)+2.0 v(C4_inv) xlabel "Time (s)" ylabel "Load Inverter Outputs S0_inv..C4_inv (V)"

set hcopydevtype=postscript
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3

hardcopy waveforms_internal.ps v(clk)+10.0 v(A0)+8.0 v(B0)+6.0 v(C0)+4.0 v(S3_comb)+2.0 v(C4_comb) xlabel "Time (s)" ylabel "Internal Pipeline Signals (V)"
hardcopy waveforms_outputs.ps v(clk)+10.0 v(S0)+8.0 v(S1)+6.0 v(S2)+4.0 v(S3)+2.0 v(C4) xlabel "Time (s)" ylabel "Registered Outputs S0..S3, C4 (V)"
hardcopy waveforms_loads.ps v(clk)+10.0 v(S0_inv)+8.0 v(S1_inv)+6.0 v(S2_inv)+4.0 v(S3_inv)+2.0 v(C4_inv) xlabel "Time (s)" ylabel "Load Inverter Outputs (V)"
.endc

.end