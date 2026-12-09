# Multizone Intelligent Greenhouse Controller

A multi-zone greenhouse automation controller implemented using **Verilog HDL**. The design uses Finite State Machines (FSMs) to monitor environmental parameters and control actuators independently across two greenhouse zones.

## Project Overview

The controller monitors three environmental parameters in each zone:

- Temperature
- Soil moisture
- Light intensity

Based on predefined threshold values, the system controls:
- **Heater:** Activated when temperature falls below the threshold.
- **Water pump:** Activated when soil moisture falls below the threshold.
- **Grow light:** Activated when light intensity falls below the threshold.

The design consists of two independent `green_zone` modules instantiated within a top-level module, `top_greenhouse`.

## System Architecture

The project uses a modular architecture:

- **Top-Level Module (`top_greenhouse`):** Integrates two independent greenhouse zones and distributes common threshold values.
- **Zone Controller (`green_zone`):** Implements the FSM-based monitoring and actuator control logic for each zone.

### Default Thresholds

| Parameter | Threshold |
|---|---:|
| Temperature | 25 |
| Soil Moisture | 40 |
| Light Intensity | 50 |

Sensor inputs are represented as 8-bit digital values.

## FSM Architecture

Each greenhouse zone operates through four states:

| State | Function |
|---|---|
| IDLE | Initial state after reset. |
| MONITORING | Continuously evaluates sensor values against their thresholds. |
| ACTUATING | Activates the required heater, pump and/or grow light. |
| SAFETY_GAP | Introduces a stabilization delay before returning to monitoring. |

### State Transitions

1. After reset, the controller enters `IDLE`.
2. It transitions to `MONITORING`.
3. If any sensor value falls below its threshold, it enters `ACTUATING`.
4. The corresponding actuator outputs are activated.
5. Once all sensor values reach or exceed their thresholds, the controller enters `SAFETY_GAP`.
6. After the safety counter reaches its configured value, the controller returns to `MONITORING`.

The safety counter is used to introduce a delay between actuation and the next monitoring cycle.

## Repository Structure

```text
Multizone-Greenhouse-Controller/
│
├── rtl/
│   ├── green_zone.v
│   └── top_greenhouse.v
│
├── sim/
│   └── top_green_tb.v
│
├── docs/
│   ├── project_report.pdf
│   ├── project_presentation_compressed.pdf
│   ├── block_diagram.png
│   ├── schematic.webp
│   └── simulation_waveform.png
│
└── README.md
```

## Simulation and Verification

A Verilog testbench (`top_green_tb.v`) is provided to test the controller under different environmental conditions.

The testbench applies changing sensor values to both zones and observes the corresponding actuator responses.

The simulation scenarios include:

- Moisture threshold violations.
- Temperature threshold violations.
- Light intensity threshold violations.
- Independent environmental changes in Zone A and Zone B.
- Restoration of sensor values to their threshold levels.

Simulation waveforms and project documentation are available in the `docs/` directory.

## Running the Simulation

The design can be simulated using a Verilog simulator such as Icarus Verilog.

Compile the RTL and testbench:

```bash
iverilog -g2001 -o greenhouse_sim \
rtl/green_zone.v \
rtl/top_greenhouse.v \
sim/top_green_tb.v
```

Run the simulation:

```bash
vvp greenhouse_sim
```

To view waveforms, a VCD dump can be added to the testbench and opened using GTKWave.

## Tools and Technologies

- **Hardware Description Language:** Verilog HDL
- **Design Approach:** Finite State Machine (FSM)
- **Simulation:** Icarus Verilog / compatible Verilog simulator
- **Version Control:** Git and GitHub

## Future Enhancements

- Support for additional greenhouse zones.
- Integration of more environmental sensors.
- Configurable threshold values.
- Real-time sensor interfacing and actuator integration.
- FPGA implementation and hardware validation.

## Project Documentation

## Design and Simulation Evidence

### System Block Diagram

![Greenhouse Controller Block Diagram](docs/block_diagram.png)

### Simulation Waveform

![Greenhouse Controller Simulation](docs/simulation_waveform.png)

### Project Documentation

- [Project Report](docs/project_report.pdf)
- [Project Presentation](docs/project_presentation.pdf)

Refer to the `docs/` directory for the project report, presentation, design diagrams and simulation evidence.
