# MATLAB Power Grid Simulation

## Project Overview

This project uses MATLAB to model and analyze a simplified
three-bus electrical power network.

The network consists of one generator, three buses, three
transmission lines, and two electrical loads.

A Newton-Raphson power flow solver is used to calculate
bus voltage magnitudes, voltage phase angles, and electrical
power flow conditions.

The project investigates how increasing electrical demand
and changing load power factor affect voltage regulation
and transmission line losses.

## Project Objectives

- Develop a three-bus electrical power network in MATLAB.
- Construct the bus admittance (Y-bus) matrix.
- Implement a Newton-Raphson power flow solver.
- Calculate bus voltage magnitudes and phase angles.
- Determine transmission line currents and active power losses.
- Investigate the effects of increasing electrical demand.
- Analyze the effects of changing load power factor.
- Visualize simulation results using MATLAB graphs.

## Network Configuration

The electrical network consists of:

- Bus 1: Generator (Slack Bus)
- Bus 2: Electrical Load
- Bus 3: Electrical Load
- Three interconnected transmission lines

### Network Schematic

![Three-Bus Power Network](figures/Power_Grid_Schematic_correct.png)

## System Parameters

| Parameter | Value |
|---|---|
| Base Power | 100 MVA |
| Base Voltage | 115 kV |
| Generator Voltage | 1.0 p.u. |
| System Frequency | 60 Hz |
| Number of Buses | 3 |
| Number of Transmission Lines | 3 |

### Initial Electrical Loads

| Bus | Active Power | Reactive Power |
|---|---|---|
| Bus 2 | 40 MW | 20 MVAr |
| Bus 3 | 30 MW | 15 MVAr |

## MATLAB Files

### main.m
Runs the normal operating simulation and displays
bus voltage and transmission loss results.

### system_data.m
Defines system parameters and constructs the Y-bus matrix.

### power_flow.m
Implements the Newton-Raphson power flow solver.

### line_losses.m
Calculates transmission line currents and active power losses.

### experiment2.m
Investigates increasing electrical demand.

### experiment3.m
Compares individual transmission line losses.

### experiment4.m
Investigates different load power factors.

## Simulation Experiments

### Experiment 1: Normal Electrical Demand

Calculates bus voltages and transmission losses
under the original electrical loading conditions.

### Experiment 2: Increasing Electrical Demand

Evaluates the network under five loading conditions
ranging from 70 MW to 140 MW.

### Experiment 3: Transmission Line Loss Analysis

Compares the active power losses in each transmission
line under different loading conditions.

### Experiment 4: Different Load Power Factors

Evaluates how changing lagging power factor from
1.00 to 0.80 affects reactive power demand,
bus voltages, and transmission losses.

## How to Run the Simulation

1. Download or clone this repository.
2. Open MATLAB.
3. Navigate to the project folder.
4. Run `main.m` for normal operating conditions.
5. Run `experiment2.m` for increasing electrical demand.
6. Run `experiment3.m` for transmission line loss analysis.
7. Run `experiment4.m` for power factor analysis.

The scripts display calculated results and generate
graphs for the corresponding experiments.

## Results

Simulation results are organized in the following folders:

- `figures/` contains network diagrams and graphs.
- `results/` contains exported CSV data.
- `report/` contains the final technical report.

## Engineering Concepts Demonstrated

- AC power systems
- Complex impedance and admittance
- Active and reactive power
- Per-unit calculations
- Newton-Raphson numerical methods
- Power flow analysis
- Voltage regulation
- Transmission line losses
- Power factor analysis

## Limitations

This project uses a simplified balanced three-bus
network under steady-state operating conditions.

The model does not include detailed generator dynamics,
transformers, transmission line charging, or equipment
operating limits.

The system parameters are hypothetical and are intended
for educational analysis.

## Software

- MATLAB

No additional MATLAB toolboxes are required for the
basic implementation shown in this project.

## Author

Lindsey G. Jordan

Electrical Engineering Student

## Project Documentation

The complete technical report is available in:

`report/Power_Grid_Technical_Report.pdf`
