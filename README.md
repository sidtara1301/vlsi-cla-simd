# 4-Bit CLA & 8-Bit Reconfigurable SIMD CLA Adder (180nm CMOS + Spartan-7 FPGA)

Full-custom CMOS design, physical layout, post-layout RC-extracted simulation, and FPGA hardware verification of a **4-bit pipelined Carry Lookahead Adder (Part 1)** and an **8-bit Reconfigurable SIMD Carry Lookahead Adder (Part 2)**.

---

## Tech Stack & Tools

* **Process Technology:** MOSIS `SCN6M_DEEP.09.tech27` ($\lambda = 0.09\,\mu\text{m}$, $L_{\min} = 2\lambda = 0.18\,\mu\text{m}$), TSMC 180nm BSIM3 models at $V_{DD} = 1.8\,\text{V}$, $T = 27^\circ\text{C}$
* **Custom Layout & Extraction:** MAGIC VLSI (0 DRC errors, GDSII export, parasitic RC extraction)
* **Circuit Simulation:** NGSPICE (post-layout transient timing, 10-cycle power, and EDP analysis)
* **FPGA Synthesis & Hardware Verification:** AMD Vivado, RealDigital AMD Spartan-7 Boolean Board, Digital Storage Oscilloscope (DSO)

---

## Project Overview

1. **Part 1 — Pipelined 4-Bit CLA Adder:**
   * Built with positive-edge-triggered **True Single-Phase Clock (TSPC) D Flip-Flops**, compact 6-transistor transmission-gate XNOR cells for Propagate/Sum, and static CMOS complex CLA gates driving exact $20\lambda/10\lambda$ output load inverters.
   * Optimized through internal Metal-2 track relocation, series stack widening, precharge capacitance trimming, and shared-diffusion layout techniques.

2. **Part 2 — 8-Bit Reconfigurable SIMD CLA Adder:**
   * Stacks two 4-bit CLA nibbles ($\text{CLA}_0$ and $\text{CLA}_1$) linked by an active **4-transistor parallel `NOR2(C4_bar, SIMD_MODE)`** carry-gating cell:
     * `SIMD_MODE = 0`: Full 8-bit addition ($C_{in,1} = C_{out,0}$).
     * `SIMD_MODE = 1`: Dual independent 4-bit SIMD additions ($C_{in,1}$ clamped to $0\,\text{V}$).
   * Benchmarked against a matching **Baseline Direct 8-Bit CLA** (identical nibbles, direct metal carry bridge) to quantify delay, power, and Energy-Delay Product (EDP) overhead.

3. **FPGA & DSO Hardware Verification:**
   * Synthesized in AMD Vivado and deployed to the **Spartan-7 Boolean Board** (`cla_4bit_top.bit` and `simd_8bit_top.bit`).
   * Verified reset behavior, worst-case carry propagation, sum rollover, and 8-bit vs. dual 4-bit carry blocking via on-board switches/LEDs and single-shot DSO captures.

---

## Post-Layout Performance Summary

### Part 1: 4-Bit Pipelined CLA ($155.0\,\mu\text{m} \times 74.9\,\mu\text{m}$, 0 DRC)

| Metric | Initial Baseline | Optimized (Raw Extract) | Final (Shared Diff.) | Total Gain |
| :--- | :---: | :---: | :---: | :---: |
| **Max Comb. Delay ($t_{pd,\text{comb}}$)** | $742.1\,\text{ps}$ | $715.2\,\text{ps}$ | **$546.5\,\text{ps}$** | $-26.4\%$ |
| **Critical Path ($t_{\text{path},\max}$)** | $979.7\,\text{ps}$ | $854.4\,\text{ps}$ | **$661.1\,\text{ps}$** | $-32.5\%$ |
| **Max Clock Frequency ($f_{\max}$)** | $0.962\,\text{GHz}$ | $1.137\,\text{GHz}$ | **$1.458\,\text{GHz}$** | **$+51.6\%$** |
| **Avg. Dynamic Power ($P_{\text{avg}}$)** | $0.574\,\text{mW}$ | $0.748\,\text{mW}$ | **$0.615\,\text{mW}$** | $+7.1\%$ |
| **Energy-Delay Product (EDP)** | $620.5\,\text{zJ}\cdot\text{s}$ | $578.7\,\text{zJ}\cdot\text{s}$ | **$289.3\,\text{zJ}\cdot\text{s}$** | **$-53.4\%$** |

### Part 2: 8-Bit Reconfigurable SIMD CLA ($155.0\,\mu\text{m} \times 164.5\,\mu\text{m}$, 0 DRC)

| Metric | Baseline Direct 8-Bit | SIMD Mode 0 (8-Bit) | SIMD Mode 1 (Dual 4-Bit) | Overhead / Gain |
| :--- | :---: | :---: | :---: | :---: |
| **Max Comb. Delay ($B_0/B_4 \to \text{Sum}$)** | — | $1627.90\,\text{ps}$ | **$829.36\,\text{ps}$** | $-49.05\%$ in Mode 1 |
| **Max Frequency ($f_{\max}$, $60\,\text{ps}$ setup)** | — | **$534.45\,\text{MHz}$** | **$932.35\,\text{MHz}$** | **$+74.45\%$ in Mode 1** |
| **Carry-Chain Delay ($C_{in,0} \to S_7$)** | $1098.99\,\text{ps}$ | $1196.82\,\text{ps}$ | Isolated ($115.97\,\text{mV}$ peak) | **$+8.90\%$** ($+97.83\,\text{ps}$) |
| **10-Cycle Avg. Power ($T_{\text{clk}} = 1.88\,\text{ns}$)** | $1.8591\,\text{mW}$ | $1.8736\,\text{mW}$ | **$1.8310\,\text{mW}$** | **$+0.78\%$** ($+14.49\,\mu\text{W}$) |
| **EDP ($P_{\text{avg}} \cdot t_{pd}^2$)** | $2.2454 \times 10^{-21}\,\text{J}\cdot\text{s}$ | $2.6837 \times 10^{-21}\,\text{J}\cdot\text{s}$ | **$1.2595 \times 10^{-21}\,\text{J}\cdot\text{s}$** | $+19.52\%$ (M0) / **$-43.91\%$ (M1)** |

---

## Key Architecture & Layout Optimizations

* **Active 4T Parallel `NOR2` Carry Gate:** Taps `C4_bar` in parallel with a lean $18\lambda/10\lambda$ `C4` output inverter, eliminating an unbuffered transmission-gate stage and cutting 8-bit carry-gating delay overhead below $9\%$.
* **Asymmetric Static-Input Sizing:** Oversizes the static `SIMD_MODE` PMOS ($M_{p,\text{simd}} = 72\lambda$, $3 \times 24\lambda$ fingers) to reduce pull-up resistance with zero dynamic gate-switching power, paired with $48\lambda$ $M_{p,\text{c4bar}}$ and shared-drain $22\lambda$ NMOS clamps.
* **Balanced CLA & Datapath Sizing:** Uses $26\lambda/14\lambda$ CLA branches ($176\lambda$ row pitch), $30\lambda/20\lambda$ low-skewed CLA inverters (balancing 8-bit HL/LH carry delays to within $1.7\,\text{ps}$), doubled-NMOS P/G & Sum XNOR cells ($12\lambda/14\lambda$), and $15\lambda$ TSPC DFF evaluation stacks.
* **Low-Skew Clock & Power Mesh:** 3-rung closed Metal-1/Metal-2 clock ladder across all 27 TSPC DFFs and a 6-column vertical $V_{DD}$/$GND$ power grid with continuous `nsc`/`psc` well and substrate ties.

---

## Repository Structure

```text
.
├── MAGIC/
│   ├── PART1/
│   │   ├── cla_adder_4bit.tcl                 # Part 1 parameterized layout & extraction script
│   │   └── cla_adder_4bit_postlayout.spice    # Extracted RC post-layout netlist
│   └── PART2/
│       ├── cla_adder_8bit_simd.tcl            # Part 2 Hybrid 8-bit SIMD layout script
│       ├── cla_adder_8bit_baseline.tcl        # Matching direct 8-bit baseline layout script
│       ├── tb_q3_simd_mode0.sp                # Mode 0 delay & f_max testbench
│       ├── tb_q3_simd_mode1.sp                # Mode 1 delay & isolation testbench
│       ├── tb_q4a_baseline_delay.sp           # Baseline delay comparison testbench
│       └── tb_q4b_power_*.sp                  # 10-cycle power & EDP testbenches
├── FPGA/
│   ├── rtl/                                   # Verilog RTL for 4-bit CLA & 8-bit SIMD CLA
│   ├── constraints/                           # Spartan-7 Boolean Board .xdc pin mappings
│   └── bitstreams/                            # cla_4bit_top.bit & simd_8bit_top.bit
├── VLSI_Report/
│   ├── main.tex                               # Complete LaTeX project report
│   └── IMAGES/                                # Layouts, stick diagrams, waveforms, FPGA/DSO photos
└── README.md
```

---

## Reproducing Layouts & Simulations

### 1. Generate Layouts, Verify 0 DRC & Extract SPICE (Part 2)
```bash
cd MAGIC/PART2
magic -dnull -noconsole -T SCN6M_DEEP.09.tech27 << 'EOF'
source cla_adder_8bit_simd.tcl
source cla_adder_8bit_baseline.tcl
quit -noprompt
EOF
```

### 2. Map Extracted Models & Run NGSPICE Characterization
```bash
sed -i -e 's/\bnfet\b/CMOSN/g' -e 's/\bpfet\b/CMOSP/g' \
       -e 's/Vdd!/vdd/g' -e 's/Gnd!/gnd/g' -e '/^\.end$/d' \
       cla_adder_8bit_simd_postlayout.spice cla_adder_8bit_baseline_postlayout.spice

ngspice -b tb_q3_simd_mode0.sp
ngspice -b tb_q3_simd_mode1.sp
ngspice -b tb_q4a_baseline_delay.sp
ngspice -b tb_q4b_power_baseline.sp
ngspice -b tb_q4b_power_simd_mode0.sp
ngspice -b tb_q4b_power_simd_mode1.sp
```

---

## FPGA Hardware Verification (Spartan-7 Boolean Board)

| Peripheral | Part 1 (4-Bit CLA) | Part 2 (8-Bit SIMD CLA) |
| :--- | :--- | :--- |
| **Switches** | `SW0–SW3` ($A[3:0]$), `SW8–SW11` ($B[3:0]$) | `SW0–SW7` ($A[7:0]$), `SW8–SW15` ($B[7:0]$) |
| **Buttons** | `BTN0` (Reset), `BTN1` ($C_{in}$) | `BTN0` (Reset), `BTN1` ($C_{in,0}$), `BTN2` (`SIMD_MODE`) |
| **LEDs** | `LD0–LD3` ($S[3:0]$), `LD4` ($C_{out}$) | `LD0–LD7` ($S[7:0]$), `LD8` ($C_{out,0}$), `LD9` ($C_{out,1}$) |
| **DSO Pins** | `S0` (`cin`), `S1` (`sum[3]`), `S2` (`cout`) | `S0` (`cin`), `S3` (`cout[1]`) |

---

## Author

* **[Sidhant Tara]** 
* VLSI Design course project