# FPGA-Based FIR Bandpass Filter

A 51-tap, single-rate FIR bandpass filter designed in MATLAB and implemented using the Xilinx FIR Compiler IP in Vivado. The project includes a VHDL wrapper, a simulation testbench, and generated input samples for 10 MHz, 35 MHz, and 60 MHz sine waves.

## Project contents

- `MATLAB/Designed_Filter.fda` – MATLAB Filter Designer project.
- `MATLAB/coeff_generator.m` – exports a coefficient vector named `co` to a Xilinx COE file.
- `MATLAB/fir_coeffs.coe` – 51 filter coefficients used by the FIR Compiler IP.
- `MATLAB/input_generator.m` – generates signed 16-bit test samples for 10 MHz, 35 MHz, and 60 MHz sine waves.
- `MATLAB/input.txt` – generated input samples used by the simulation testbench.
- `Vivado/FIR.xpr` – Vivado project file.
- `Vivado/FIR.srcs/sources_1/new/top.vhd` – VHDL wrapper for the FIR Compiler IP.
- `Vivado/FIR.srcs/sources_1/ip/fir_compiler_0/fir_compiler_0.xci` – FIR Compiler IP configuration.
- `Vivado/FIR.srcs/sim_1/new/tb_top.vhd` – VHDL behavioral simulation testbench.
- `Vivado/tb_top_behav.wcfg` – waveform configuration for simulation.
- `images/simulation_waveform.png` – Vivado simulation waveform.

## Main configuration

- FIR filter: 51 taps, single-rate bandpass
- Input data width: 16 bits (signed)
- Coefficient width: 16 bits (signed, 15 fractional bits)
- Output data width: 32 bits
- Sampling and clock frequency: 200 MHz
- Clock period: 5 ns
- Test signals: 10 MHz, 35 MHz, and 60 MHz sine waves
- Vivado target part: `xc7s100fgga676-2`

## Running the project

1. Open `MATLAB/Designed_Filter.fda` in MATLAB Filter Designer to inspect the filter design.
2. To regenerate the coefficient file, export the filter coefficients to a MATLAB workspace variable named `co`, then run `MATLAB/coeff_generator.m` from the `MATLAB` folder. This generates `fir_coeffs.coe` in the current working directory.
3. To regenerate the test input, run `MATLAB/input_generator.m` from the `MATLAB` folder. This generates `input.txt`.
4. Open `Vivado/FIR.xpr` in Xilinx Vivado 2019.1 and launch behavioral simulation for `tb_top` using XSim.
5. The testbench reads `MATLAB/input.txt` and holds each input sample until the FIR Compiler asserts `din_ready`.
6. Inspect `din_valid`, `din_ready`, `din_data`, `dout_valid`, and `dout_data` in the waveform viewer.

## Simulation waveform

The waveform below shows the behavioral simulation results in Vivado. It illustrates the input data transfer through the `din_valid` and `din_ready` handshake signals, along with the corresponding filtered output samples indicated by `dout_valid` and `dout_data`. The waveform provides a visual representation of the FIR filter's operation during simulation.

![Vivado simulation waveform](images/simulation_waveform.png)

## Notes

- The repository includes the FIR Compiler IP configuration (`.xci`), while Vivado generates the IP output products when the project is opened.
- No board-specific pin constraints, bitstream, or physical FPGA test results are included. This repository contains the design and simulation files.
- The testbench is intended for waveform-based functional inspection and does not perform an automated comparison against a golden reference output.

## Course project

**Course:** FPGA (Fall 2025)  
**University:** Alzahra University  
**Instructor:** Dr. Zhila Amini-Sheshdeh
