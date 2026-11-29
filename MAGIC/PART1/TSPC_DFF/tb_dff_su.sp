* ============================================================================
* Part-I Q4: Post-Layout TSPC DFF Setup Time (t_setup) Characterization
* Technology: 180nm CMOS (VDD = 1.8V, lambda = 0.09um)
* ============================================================================

.include "TSMC_180nm.txt"
.include "tspc_dff_postlayout.spice"

.param VDD_VAL   = 1.8
.param LAMBDA    = 0.09u
.param TD_CHANGE = 1.80n

Vdd vdd 0 DC {VDD_VAL}

* Standard 20lambda / 10lambda Load Inverter on Q
Mp_load Q_load Q vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
Mn_load Q_load Q 0   0   CMOSN W={10*LAMBDA} L={2*LAMBDA}

* Rising CLK edge at t = 2.00ns (crosses 0.9V at 2.025ns)
Vclk CLK 0 PWL(0n 0  2.0n 0  2.05n {VDD_VAL}  4.0n {VDD_VAL})

* Data D rises 0 -> 1 at parameterized time TD_CHANGE
Vd D 0 PWL(0n 0  {TD_CHANGE} 0  {TD_CHANGE+50p} {VDD_VAL}  4.0n {VDD_VAL})

* Initialize Q = 0 prior to the clock edge
.ic v(QB)=1.8 v(Q)=0

.tran 1p 3.5n

.control
echo "================================================================"
echo "  SWEEPING DATA ARRIVAL TIME FOR SETUP TIME (t_setup)           "
echo "================================================================"

foreach td_val 1.80n 1.85n 1.90n 1.92n 1.94n 1.95n 1.96n 1.97n 1.98n 1.99n 2.00n 2.01n 2.02n 2.03n
  alterparam TD_CHANGE = $td_val
  reset
  run

  echo "--- TD_CHANGE = $td_val ---"
  meas tran t_setup_margin TRIG v(D)   VAL=0.9 RISE=1 TARG v(CLK) VAL=0.9 RISE=1 FROM=1.5n TO=2.5n
  meas tran tcq_val        TRIG v(CLK) VAL=0.9 RISE=1 TARG v(Q)   VAL=0.9 RISE=1 FROM=1.8n TO=3.2n
end

* Run one clean pass right at the valid setup boundary (1.96n) to plot and print final values
alterparam TD_CHANGE = 1.96n
reset
run
set curplottitle="YourName-RollNo-Q4-Part1-Setup-Time"
set color0=white
set color1=black
set xbrushwidth=2
plot v(CLK)+4.0 v(D)+2.0 v(Q) xlabel "Time (s)" ylabel "Voltage (V) [Stacked]"

echo " "
echo "================================================================"
echo " --->> FINAL SETUP TIME AT BOUNDARY (TD_CHANGE = 1.96ns) <<---  "
meas tran FINAL_SETUP_TIME_SEC TRIG v(D)   VAL=0.9 RISE=1 TARG v(CLK) VAL=0.9 RISE=1 FROM=1.5n TO=2.5n
meas tran FINAL_TCQ_AT_SU_SEC  TRIG v(CLK) VAL=0.9 RISE=1 TARG v(Q)   VAL=0.9 RISE=1 FROM=1.8n TO=3.2n
let FINAL_SETUP_TIME_PS = FINAL_SETUP_TIME_SEC * 1e12
let FINAL_TCQ_AT_SU_PS  = FINAL_TCQ_AT_SU_SEC * 1e12
print FINAL_SETUP_TIME_PS FINAL_TCQ_AT_SU_PS
echo "================================================================"
echo " "
.endc

.end