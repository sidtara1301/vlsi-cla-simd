* ============================================================================
* Part-I Q3, Q4, Q5: Post-Layout TSPC DFF Functionality & Clock-to-Q Testbench
* Technology: 180nm CMOS (VDD = 1.8V, lambda = 0.09um)
* ============================================================================

.include "TSMC_180nm.txt"
.include "tspc_dff_postlayout.spice"

.param VDD_VAL = 1.8
.param LAMBDA  = 0.09u

* --- Power Supplies ---
Vdd vdd 0 DC {VDD_VAL}
*Vgnd gnd 0 DC 0

* --- Required Output Load Inverter (Wp/Wn = 20*lambda / 10*lambda, L = 2*lambda) ---
Mp_load Q_load Q vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_load Q_load Q gnd gnd CMOSN W={10*LAMBDA} L={2*LAMBDA}

* --- Clock Signal: 250 MHz (Period T_clk = 4ns, 50ps rise/fall) ---
* Rising edges occur at t = 1ns, 5ns, 9ns, 13ns
Vclk CLK 0 PULSE(0 {VDD_VAL} 1n 50p 50p 1.95n 4n)

* --- Input Data (D) Stimulus ---
* 1. t = 0..3ns:    D = 1 (Captured at t = 1ns rising CLK edge -> Q rises 0->1)
* 2. t = 3..7ns:    D = 0 (Captured at t = 5ns rising CLK edge -> Q falls 1->0)
* 3. t = 7..11ns:   D = 1 (Captured at t = 9ns rising CLK edge -> Q rises 0->1)
* 4. t = 9.6..10.2n: Glitch on D while CLK=1 (proves edge-triggered isolation)
Vd D 0 PWL(0n 0  0.2n 0  0.25n {VDD_VAL}  3.0n {VDD_VAL}  3.05n 0  7.0n 0  7.05n {VDD_VAL}  9.6n {VDD_VAL}  9.65n 0  10.2n 0  10.25n {VDD_VAL}  12.0n {VDD_VAL}  12.05n 0  16n 0)

* --- Transient Simulation ---
.tran 1p 16n

* --- Automated Delay Measurements (.meas) at 50% VDD (0.9V) ---
* 1. Clock-to-Q Low-to-High Delay (Isolate to the 9ns clock edge window)
.meas tran tcq_LH TRIG v(CLK) VAL=0.9 RISE=1 TARG v(Q) VAL=0.9 RISE=1 FROM=8n TO=10n

* 2. Clock-to-Q High-to-Low Delay (Isolate to the 5ns clock edge window)
.meas tran tcq_HL TRIG v(CLK) VAL=0.9 RISE=1 TARG v(Q) VAL=0.9 FALL=1 FROM=4n TO=6n

* 3. Worst-case Clock-to-Q Delay
.meas tran tcq_max PARAM='max(tcq_LH, tcq_HL)'

* 4. Direct Stage-1 Internal Setup Delay (Isolate to the 7ns data transition)
.meas tran t_stage1_D0to1 TRIG v(D) VAL=0.9 RISE=1 TARG v(X) VAL=0.9 FALL=1 FROM=6n TO=8n
.meas tran t_stage1_D1to0 TRIG v(D) VAL=0.9 FALL=1 TARG v(X) VAL=0.9 RISE=1 FROM=2.5n TO=4.5n

.control
run
set curplottitle="YourName-RollNo-Q3-Q4-Part1-DFF-Functionality"
set color0=white
set color1=black
set xbrushwidth=2

* Plot stacked waveforms for report annotation (D, CLK, Q, and internal nodes)
plot v(CLK)+4.0 v(D)+2.0 v(Q) xlabel "Time (s)" ylabel "Voltage (V) [Stacked]"
plot v(X)+4.0 v(Y)+2.0 v(QB) xlabel "Time (s)" ylabel "Internal Nodes X, Y, QB (V)"
.endc

.end