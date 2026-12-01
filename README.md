# Electromagnetic Induction Heater

A compact, low-cost, flameless induction heating prototype for small metal parts in appliance repair workshops. The circuit uses a self-oscillating **zero-voltage switching (ZVS), Royer-type inverter**, two **IRF540 MOSFETs**, two **100 µH chokes**, a **660 nF parallel film capacitor bank**, and a copper work coil. A DC supply powers the resonant tank, inducing eddy currents to heat the metal workpiece. A heat sink and DC fan provide cooling.

**EP Mini Project (2026–2027)** | Department of Electronics and Communication Engineering, CMR Institute of Technology, Bengaluru.

## Contributors

- **Joshua Stanley George** (1CR24EC087)
- **Milan L S** (1CR24EC116)

Project guide: Dr. Naveen Kumar G N. The practical requirement was provided by Aakar Services, Bengaluru.

## Hardware components

| Component | Quantity | Description |
|---|---:|---|
| IRF540 N-channel MOSFET | 2 | Self-oscillating switching pair |
| UF4007 diode | 2 | Cross-coupled switching feedback |
| 220 Ω resistor | 2 | Gate bias resistor |
| 330 nF film capacitor | 2 | Total 660 nF resonant capacitance |
| 100 µH toroidal choke | 2 | Supply current feed to LC tank |
| Copper work coil | 1 | Approximately five turns |
| Finned aluminium heat sink | 1 | MOSFET cooling |
| DC fan | 1 | Forced air cooling |
| Current-limited low-voltage DC power supply | 1 | Design analysis uses 12 V |

## Working principle

1. A low-voltage DC supply powers the cross-coupled IRF540 MOSFET driver.
2. The self-oscillating driver excites the resonant LC circuit.
3. The work coil produces a high-frequency magnetic field.
4. Eddy currents (and, in suitable ferromagnetic materials, hysteresis) heat a metal workpiece.
5. The metal can be loosened or removed without a blowtorch.

For total capacitance **C = 660 nF**, the theoretical resonant frequency is

`f = 1 / (2*pi*sqrt(L*C))`.

For an **assumed 1 µH coil**, this gives approximately **196 kHz**. The report analyzes peak MOSFET drain voltage as `V_DS(peak) ≈ pi × V_CC`, approximately **37.7 V at 12 V**. These are **theoretical estimates**, not measured performance figures.

## Repository structure

```text
├── README.md
├── Documentation/
│   ├── Project_Report.pdf
│   ├── References.md
│   ├── block_diagram.png
│   └── ckt_diagram.png
├── Hardware/
│   ├── Component_List.md
│   ├── prototype_img_1.png
│   └── prototype_img_2.png
└── Matlab_Simulations/
    ├── Resonant_Frequency/
    │   ├── Resonant_Frequency.m
    │   └── Frequency_Graph.png
    └── MOSFET_Voltage_Stress/
        ├── Voltage_Stress.m
        └── Voltage_Stress_Graph.png
```

The block/circuit diagrams and prototype photographs have been extracted from the attached report. MATLAB files reproduce its **theoretical calculations**; no numerical lab measurements or simulation validation are claimed.

## Safety and limitations

- This is a student demonstrator, not a certified or enclosed commercial device.
- Use a current-limited DC supply and verify MOSFET voltage, gate voltage and choke current ratings.
- Metal workpieces, coil and electronics can be hot. Use suitable protective tools.
- Keep away from pacemakers and other potentially susceptible implanted medical devices.
- The driver has no closed-loop temperature control; performance depends on workpiece, coil and coupling.

## Academic reference

See [References.md](Documentation/References.md) for the nine sources in the project report and [Project_Report.pdf](Documentation/Project_Report.pdf) for full calculations, design details and safety notes.
