# Traffic Light Controller using Verilog

## Overview

This project implements a **Traffic Light Controller** using Verilog HDL.

The controller is designed using a **Finite State Machine (FSM)**. It controls traffic lights at a two-road intersection and ensures that the two roads do not receive a green signal simultaneously.

## Features

* Verilog HDL implementation
* Finite State Machine design
* Two-road traffic intersection
* Red, Yellow and Green lights
* Synchronous state transitions
* Asynchronous active-high reset
* Verilog testbench
* Simulation output
* VCD waveform generation
* Icarus Verilog compatible
* GTKWave compatible
* Makefile included

## Project Structure

```text
traffic-light-controller/
├── rtl/
│   └── traffic_light_controller.v
├── tb/
│   └── tb_traffic_light_controller.v
├── simulation/
│   └── simulation_output.txt
├── README.md
└── Makefile
```

## Objective

The objective of this project is to design a digital traffic light controller using a finite-state machine.

The controller manages two roads:

* Road A
* Road B

The controller ensures that one road receives a green signal while the other road remains red.

## Light Encoding

The three-bit output is encoded as:

| Binary | Light  |
| ------ | ------ |
| `001`  | Green  |
| `010`  | Yellow |
| `100`  | Red    |

## FSM States

The controller has four states:

| State        | Road A | Road B |
| ------------ | ------ | ------ |
| `S_A_GREEN`  | Green  | Red    |
| `S_A_YELLOW` | Yellow | Red    |
| `S_B_GREEN`  | Red    | Green  |
| `S_B_YELLOW` | Red    | Yellow |

## State Transition

The state sequence is:

```text
          ┌──────────────┐
          │              │
          ▼              │
    A_GREEN              │
       │                 │
       ▼                 │
   A_YELLOW              │
       │                 │
       ▼                 │
    B_GREEN              │
       │                 │
       ▼                 │
   B_YELLOW ─────────────┘
```

The complete sequence is:

```text
A_GREEN
   ↓
A_YELLOW
   ↓
B_GREEN
   ↓
B_YELLOW
   ↓
A_GREEN
```

The sequence repeats continuously.

## Working Principle

The controller uses a finite-state machine.

### State 1 — Road A Green

```text
Road A = GREEN
Road B = RED
```

Traffic can move on Road A.

### State 2 — Road A Yellow

```text
Road A = YELLOW
Road B = RED
```

Road A prepares to stop.

### State 3 — Road B Green

```text
Road A = RED
Road B = GREEN
```

Traffic can move on Road B.

### State 4 — Road B Yellow

```text
Road A = RED
Road B = YELLOW
```

Road B prepares to stop.

The controller then returns to the Road A green state.

## Inputs

| Signal  | Width | Description       |
| ------- | ----: | ----------------- |
| `clk`   |     1 | Clock             |
| `reset` |     1 | Active-high reset |

## Outputs

### Road A

```text
road_a[2:0]
```

### Road B

```text
road_b[2:0]
```

Both outputs use:

```text
001 = Green
010 = Yellow
100 = Red
```

## Reset Operation

When:

```text
reset = 1
```

the FSM is initialized to:

```text
S_A_GREEN
```

Therefore:

```text
Road A = GREEN
Road B = RED
```

## Simulation

The testbench is located at:

```text
tb/tb_traffic_light_controller.v
```

The testbench:

1. Generates the clock.
2. Applies reset.
3. Releases reset.
4. Monitors both traffic lights.
5. Generates a VCD waveform.
6. Runs through multiple FSM states.
7. Terminates the simulation.

## Expected Simulation Sequence

```text
Road A       Road B
---------------------
GREEN        RED
YELLOW       RED
RED          GREEN
RED          YELLOW
GREEN        RED
YELLOW       RED
RED          GREEN
RED          YELLOW
GREEN        RED
```

## Simulation Output

Expected output:

```text
==================================================
       TRAFFIC LIGHT CONTROLLER TEST
==================================================
Time    Reset   Road A  Road B
--------------------------------------------------
0       1       001     100
12000   0       001     100
15000   0       010     100
25000   0       100     001
35000   0       100     010
45000   0       001     100
55000   0       010     100
65000   0       100     001
75000   0       100     010
85000   0       001     100
--------------------------------------------------
Simulation completed successfully.
```

## Waveform

The testbench generates:

```text
traffic_light_controller.vcd
```

Open it using GTKWave:

```bash
gtkwave traffic_light_controller.vcd
```

Recommended signals to observe:

```text
clk
reset
road_a
road_b
```

The waveform should show the repeating sequence:

```text
A Green → A Yellow → B Green → B Yellow → A Green
```

## Simulation Commands

### Compile

```bash
iverilog -o traffic_light_sim rtl/traffic_light_controller.v tb/tb_traffic_light_controller.v
```

### Run

```bash
vvp traffic_light_sim
```

### View waveform

```bash
gtkwave traffic_light_controller.vcd
```

Or simply:

```bash
make
make wave
```

## Applications

Traffic light controllers are used in:

* Road intersections
* Traffic management systems
* Embedded systems
* FPGA-based control systems
* Digital control systems
* Intelligent transportation systems

## Advantages

* Simple FSM-based implementation
* Easy to understand and modify
* Prevents both roads from being green simultaneously
* Suitable for FPGA implementation
* Can easily be extended with timers and sensors

## Future Improvements

The project can be extended with:

* Pedestrian crossing control
* Vehicle sensors
* Emergency vehicle priority
* Countdown timers
* Night-mode flashing lights
* Four-way intersection
* Seven-segment display
* Traffic-density-based timing
* FPGA board implementation

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Git/GitHub

## Result

The Traffic Light Controller was successfully designed using a finite-state machine.

The simulation verifies the correct sequence:

```text
Road A Green
Road A Yellow
Road B Green
Road B Yellow
```

The controller repeats this sequence continuously without allowing both roads to be green simultaneously.

**Result: PASS**

## Author

```text
Name: Your Name
Department: Your Department
College: Your College
```

## License

This project is intended for educational and academic purposes.
