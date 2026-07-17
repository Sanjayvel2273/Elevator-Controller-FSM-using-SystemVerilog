
# Elevator Controller FSM using SystemVerilog




## Overview 

This project implements a Finite State Machine (FSM) based Elevator Controller in SystemVerilog. The controller processes floor requests and determines the elevator's movement between floors while managing its operational states.

The design demonstrates fundamental digital design concepts such as:

- Finite State Machine (FSM) implementation
- Sequential and combinational logic design
- State transition control
- Floor request handling
- SystemVerilog RTL design and verification

## Features

- Supports 4-floor elevator operation.
- Accepts floor requests using a 4-bit input bus.
- Implements FSM-based control logic.
- Handles elevator movement in both upward and downward directions.
- Includes an IDLE state when no movement is required.
- Self-contained SystemVerilog RTL and testbench implementation.

### FSM States

- IDLE      => Elevator waits for floor requests
- MOVE_UP   => Elevator moves towards higher floors
- MOVE_DOWN => Elevator moves towards lower floors
- EMERGENCY => Whatever the floor, the elevator goes to the idle

### State transistion logic

    00 => 01 => 10 => 11 => 00

### Input 

- clk => System clock (1-bit Width) 
- rst => Active-high reset signal (1-bit Width)
- floor_req => Floor request input (4-bit Width)

### Output

- current_floor => Indicates the elevator's current floor (2-bit Width)
- state => Current FSM state

### Flow
 
    Design -> SystemVerilog -> Simulation -> Synthesis -> RTL 

## Tools

### Compile the RTL and testbench using any SystemVerilog simulator and tools such as:

- Icarus Verilog
- Verilator
- GTKWave
- Quartus Prime
- ModelSim




## Simulation OUTPUT

<img width="1051" height="707" alt="fsm_sim_out" src="https://github.com/user-attachments/assets/0fe97fe1-0e5c-4588-ab9a-2bf1202ed2eb" />


## RTL OUTPUT

<img width="1119" height="576" alt="Netlist_output" src="https://github.com/user-attachments/assets/4099d0bf-fe15-41b7-af52-eaa4c4aac1e8" />




## Learning Outcomes

### This project demonstrates:

- FSM design methodology.
- RTL coding practices in SystemVerilog.
- Testbench development.
- Functional verification using simulation.
- State-based hardware modeling techniques.

### Future Improvements

- Add door open/close control logic.
- Implement request queuing and prioritization.
- Support multiple simultaneous floor requests.
- Introduce timer-based door control mechanisms.
- Add coverage-driven verification using SystemVerilog constructs.