# Half Adder RTL-to-GDSII Implementation

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![OpenLane](https://img.shields.io/badge/EDA-OpenLane-green)
![PDK](https://img.shields.io/badge/PDK-SKY130A-orange)
![Status](https://img.shields.io/badge/Flow-Completed-brightgreen)

## Project Overview

This project demonstrates the complete RTL-to-GDSII implementation of a 1-bit Half Adder using open-source EDA tools and the SkyWater 130nm Process Design Kit (PDK).

The primary objective of this project is to gain practical knowledge of the ASIC Physical Design flow, starting from RTL design and functional verification through logic synthesis, floorplanning, placement, routing, physical verification and GDSII generation.

## Design Specification

A Half Adder is a combinational digital circuit that adds two single-bit binary inputs and produces two outputs: Sum and Carry.

- Sum = A XOR B
- Carry = A AND B

### Truth Table

| A | B | Sum | Carry |
|---|---|-----|-------|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

### Logic Diagram

![Half Adder Logic](screenshots/half_adder_logic.webp)

## Tools and Technologies

| Tool | Purpose |
|------|---------|
| Verilog HDL | RTL design |
| Icarus Verilog | Functional simulation |
| GTKWave | Waveform analysis |
| Yosys | Logic synthesis |
| OpenLane | Automated RTL-to-GDSII flow |
| OpenROAD | Physical design and timing analysis |
| Magic | Layout generation and physical verification |
| Netgen | LVS verification |
| KLayout | GDSII visualization |
| Sky130A | 130nm Process Design Kit |
| sky130_fd_sc_hd | Standard-cell library |
| Ubuntu / WSL2 | Development environment |

## RTL-to-GDSII Design Flow

```text
RTL Design
    |
Functional Simulation
    |
Logic Synthesis
    |
Floorplanning
    |
Power Planning
    |
Placement
    |
Routing
    |
Parasitic Extraction
    |
Static Timing Analysis
    |
Physical Verification
    |
GDSII Generation
```

Clock Tree Synthesis (CTS) is disabled because the Half Adder is a purely combinational circuit.

## 1. RTL Design

The Half Adder was implemented using Verilog HDL with continuous assignment statements.

```verilog
module HA (
    input A,
    input B,
    output Sum,
    output Carry
);

assign Sum = A ^ B;
assign Carry = A & B;

endmodule
```

Source file: [HA.v](rtl/HA.v)

## 2. Functional Simulation

The RTL design was simulated using Icarus Verilog, and the output waveforms were analyzed using GTKWave.

All four possible input combinations were applied to verify the functionality of the Half Adder.

![Functional Simulation](screenshots/functional_simulation.webp)

Testbench: [HA_tb.v](simulation/HA_tb.v)

## 3. Logic Synthesis

Yosys converts the RTL design into a technology-mapped gate-level netlist using the Sky130 standard-cell library.

The functional logic consists of XOR and AND standard cells. Additional buffer cells were observed during physical implementation.

[Synthesis Reports](reports/synthesis/)

## 4. Floorplanning and Power Planning

The floorplanning stage defines the physical boundaries of the design, core area, input/output pin locations and placement regions.

| Parameter | Value |
|-----------|-------|
| Die dimensions | 100 x 100 um |
| Core dimensions | 80 x 80 um |
| Die area | 10,000 um² |
| Core area | 6,400 um² |

A power distribution network (PDN) was generated to distribute power and ground throughout the design.

[Floorplanning Reports](reports/floorplan/)

## 5. Placement

Global placement determines approximate standard-cell locations, while detailed placement legalizes the cell positions.

The physical implementation includes functional standard cells, buffers and physical-only cells such as tap, filler and decoupling capacitor cells.

[Placement Reports](reports/placement/)

## 6. Routing

Global routing determines approximate interconnection paths, while detailed routing creates physical metal wires and vias between cell pins.

[Routing Reports](reports/routing/)

## 7. Static Timing Analysis and Physical Verification

The OpenLane flow performed timing analysis and physical verification, including:

- Static Timing Analysis (STA)
- Design Rule Check (DRC)
- Layout Versus Schematic (LVS)
- GDSII XOR comparison
- Antenna rule checking
- Parasitic extraction

[Signoff Reports](reports/signoff/)

## 8. Final GDSII Layout

The final GDSII layout was generated using OpenLane and inspected using KLayout.

### Complete Layout

![Final GDSII Layout](screenshots/final_layout.png)

### Detailed Standard-Cell Layout

![Detailed Layout](screenshots/detailed_layout.png)

GDSII file: [HA.gds](layout/HA.gds)

## Implementation Results

| Parameter | Result |
|-----------|--------|
| Technology node | 130 nm |
| Design type | Combinational |
| Functional simulation | Verified |
| Logic synthesis | Completed |
| Floorplanning | Completed |
| Power planning | Completed |
| Placement | Completed |
| CTS | Not required |
| Routing | Completed |
| DRC violations | 0 reported |
| LVS stage | Completed |
| GDSII XOR differences | 0 reported |
| GDSII generation | Successful |
| OpenLane flow | Successfully completed with warnings |

### OpenLane Flow Completion

![OpenLane Success](screenshots/flow_success.png)

### Technical Limitations

- The design is clockless; appropriate combinational timing constraints must be reviewed before claiming timing closure.
- The power distribution network was automatically scaled down due to the small core area.
- The OpenLane run reported a lint warning.
- Certain physical-only cells were blackboxed during STA.
- Undefined voltage source locations may affect IR-drop analysis accuracy.
- The repository configuration path was adapted to match the repository structure and has not been independently rerun.

## Interesting Observation: Buffer Insertion

During physical implementation, additional buffer cells were observed despite the simplicity of the Half Adder circuit.

This observation motivated further learning about:

- Fanout optimization
- Signal transition time
- Capacitive loading
- Input/output buffering
- Timing and design repair
- Automated physical design optimization

The exact reason and stage responsible for each inserted buffer require further investigation of the OpenLane configuration and logs.

## Repository Structure

```text
half-adder-rtl-to-gdsii/
|
|-- rtl/
|   `-- HA.v
|
|-- simulation/
|   `-- HA_tb.v
|
|-- openlane/
|   `-- config.json
|
|-- layout/
|   `-- HA.gds
|
|-- reports/
|   |-- synthesis/
|   |-- floorplan/
|   |-- placement/
|   |-- routing/
|   |-- signoff/
|   |-- manufacturability.rpt
|   `-- metrics.csv
|
|-- screenshots/
|
`-- README.md
```

## Key Learnings

- Understanding the complete ASIC RTL-to-GDSII flow.
- RTL design and functional verification using Verilog HDL.
- Technology mapping using standard-cell libraries.
- Floorplanning and power distribution network generation.
- Global and detailed placement.
- Global and detailed routing.
- Static timing analysis and physical verification.
- Understanding functional and physical-only standard cells.
- GDSII layout inspection using KLayout.
- Hands-on experience with open-source VLSI EDA tools.

## Future Scope

- Implement more complex combinational and sequential circuits.
- Explore Clock Tree Synthesis.
- Study timing constraints and timing optimization.
- Analyze power, performance and area (PPA).
- Investigate automated buffer insertion.
- Implement larger digital designs using OpenLane.

## Conclusion

Although a Half Adder is a simple digital circuit, implementing its complete RTL-to-GDSII flow provides a deeper understanding of how a logical design is transformed into a physical IC layout.

This project serves as a foundation for further exploration of ASIC Physical Design, Static Timing Analysis and VLSI implementation.

The entire implementation was carried out using open-source EDA tools.

## Author

**Malathi K M**

B.E. Electronics and Communication Engineering

VLSI | Physical Design | RTL Design

