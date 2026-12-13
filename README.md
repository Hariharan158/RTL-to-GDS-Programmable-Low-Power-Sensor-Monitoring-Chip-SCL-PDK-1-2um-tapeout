# RTL-to-GDS-Programmable-Low-Power-Sensor-Monitoring-Chip-SCL-PDK-1-2um-tapeout
# 🔷 Programmable Low-Power Sensor Monitoring Chip | Verilog HDL | ASIC Design

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-blue?style=for-the-badge&logo=verilog" />
  <img src="https://img.shields.io/badge/Technology-SCL%201.2%C2%B5m-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Physical%20Design-OpenLane%20%7C%20OpenROAD-purple?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Layout-KLayout-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Verification-DRC%20%7C%20LVS-success?style=for-the-badge" />
</p>

---

## 📌 Project Overview

This project presents the design and physical implementation of a **Programmable Low-Power Sensor Monitoring Chip** using Verilog HDL and the SCL 1.2 µm C1D standard-cell technology.

The chip monitors digital sensor data using independently programmable high and low thresholds. It generates separate alert signals whenever the sampled sensor value exceeds the upper threshold or falls below the lower threshold.

The architecture incorporates sensor sampling registers, programmable threshold registers, digital magnitude comparators, operand isolation logic, and alert control logic.

The project covers RTL design, functional simulation, logic synthesis, technology mapping, ASIC physical design, layout generation, and physical verification.

---

## 🎯 Project Objectives

- Design a programmable digital sensor-monitoring architecture using Verilog HDL.
- Implement independent high- and low-threshold detection.
- Incorporate operand isolation to reduce unnecessary switching activity.
- Perform RTL synthesis and ASIC physical implementation using SCL 1.2 µm C1D technology.
- Generate the final GDSII layout and perform DRC and LVS verification.

---

## ⚙️ Design Specifications

| Parameter | Description |
|-----------|-------------|
| **Design** | Programmable Low-Power Sensor Monitoring Chip |
| **Architecture** | Digital Sensor Monitoring |
| **Input Width** | 8-bit |
| **Thresholds** | Programmable High and Low |
| **Comparators** | Two Digital Magnitude Comparators |
| **Low-Power Technique** | Operand Isolation |
| **Register Control** | Enable-Based Updates |
| **Reset** | Asynchronous Active-Low |
| **HDL** | Verilog |
| **Technology** | SCL 1.2 µm C1D |
| **Final Chip** | OS0205 |
| **Padframe** | 28-Pad CoB |
| **Chip Dimensions** | 3 mm × 3 mm |

---

## 🧠 Functional Architecture

The chip consists of the following functional blocks:

1. **Sensor Sampling Register** – Stores the incoming digital sensor value.
2. **High-Threshold Register** – Stores the programmable upper threshold.
3. **Low-Threshold Register** – Stores the programmable lower threshold.
4. **High Comparator** – Detects whether the sensor value exceeds the upper threshold.
5. **Low Comparator** – Detects whether the sensor value falls below the lower threshold.
6. **Operand Isolation Logic** – Isolates comparator inputs during inactive monitoring and threshold programming.
7. **Alert Control Logic** – Generates separate high-alert and low-alert outputs.
8. **Control and Reset Logic** – Controls monitoring, threshold programming, and register initialization.

---



<h2 align="center">🖥️ Final Chip Layout</h2>

<p align="center">
  <img src="final_layout.jpeg" alt="Final Chip Layout" width="700">
</p>

<p align="center">
  <i>Final GDSII layout of the Programmable Low-Power Sensor Monitoring Chip.</i>
</p>

---


## 🔄 Working Principle

The chip accepts an 8-bit digital input through the `data_in` bus.

The high and low thresholds are independently programmed using `load_high` and `load_low` control signals.

During active monitoring, the stored sensor value is compared against both programmed thresholds.

The comparison conditions are:

**High Threshold Detection**

```verilog
sensor_reg > high_thresh
```

**Low Threshold Detection**

```verilog
sensor_reg < low_thresh
```

The alert outputs are generated as follows:

| Condition | high_alert | low_alert |
|-----------|------------|-----------|
| Sensor value above high threshold | 1 | 0 |
| Sensor value within threshold range | 0 | 0 |
| Sensor value below low threshold | 0 | 1 |

The design evaluates the previously sampled sensor value, resulting in a one-clock-cycle sample-to-alert latency during active monitoring.

---

## ⚡ Low-Power Optimization

The design incorporates the following techniques:

- **Operand Isolation:** Comparator inputs are forced to zero when monitoring is inactive or threshold programming is taking place.
- **Enable-Based Register Updates:** Registers retain their values when their update conditions are not satisfied.
- **Input-Change Detection:** The sensor sampling register is updated only when the incoming data differs from its stored value.

These techniques are intended to reduce unnecessary internal switching activity. Actual power savings require switching-activity-based power analysis.

---

## 🏗️ ASIC Design Flow

The design follows a complete RTL-to-GDSII implementation flow.

1. RTL Design using Verilog HDL
2. Functional Simulation
3. Logic Synthesis
4. Technology Mapping
5. Floorplanning
6. Power Planning
7. Standard-Cell Placement
8. Clock and Routing Implementation
9. Parasitic Extraction
10. Physical Verification (DRC and LVS)
11. Final GDSII Generation

---

## 🛠️ Tools and Technologies

| Tool / Technology | Application |
|-------------------|-------------|
| **Verilog HDL** | RTL Design |
| **Icarus Verilog** | Functional Simulation |
| **GTKWave** | Waveform Analysis |
| **Yosys** | Logic Synthesis |
| **OpenLane** | RTL-to-GDSII Flow |
| **OpenROAD** | Physical Design |
| **KLayout 0.30.5** | Layout Inspection and DRC |
| **SCL 1.2 µm C1D** | Standard-Cell Technology |
| **GDSII** | Final Layout Database |

---

## 🔬 Physical Verification Results

Design Rule Check (DRC) was performed using **KLayout 0.30.5** with the official SCL 1.2 µm C1D design-rule deck (`c1d_drc.drc`, version 1.1).

Verification was performed on:

- Core layout: `sensor_monitor_lp`
- Final tapeout chip: `OS0205`

The final chip includes a **3 mm × 3 mm, 28-pad CoB padframe** and the integrated OS0205 silicon ID block.

### DRC Results

| Parameter | Result |
|-----------|--------|
| DRC Tool | KLayout 0.30.5 |
| Rule Deck | Official SCL C1D v1.1 |
| Rule Categories | 72 |
| Core Layout DRC | 0 Violations |
| Final Chip DRC | 0 Violations |
| DRC Runtime | 13.52 seconds |
| Final DRC Status | PASS |

### LVS Results

| Parameter | Result |
|-----------|--------|
| Verification | Layout Versus Schematic |
| Core / Final Verification | Netlist comparison |
| Final LVS Result | Netlists Match |

Both the core layout and final tapeout chip completed the reported DRC checks with zero violations. Independent LVS verification confirmed that the extracted and reference netlists match.

---

## 📊 Final Tapeout Layout

**Final Chip:** OS0205

**Chip Dimensions:** 3 mm × 3 mm

**Padframe:** 28-Pad CoB

**Verification:** Zero DRC Violations and Matching LVS Netlists.

---

## 📁 Repository Structure

```text
programmable-low-power-sensor-monitoring-chip/
│
├── rtl/
│   ├── sensor_monitor_lp.v
│   └── sensor_monitor_lp_tb.v
│
├── synthesis/
│   └── synthesis_scripts/
│
├── physical_design/
│   ├── config/
│   ├── floorplan/
│   ├── placement/
│   ├── routing/
│   └── scripts/
│
├── verification/
│   ├── drc/
│   └── lvs/
│
├── final_deliverables/
│   ├── 01_gds/
│   ├── 02_reports/
│   └── 03_logs/
│
├── images/
│   ├── project_architecture.png
│   └── final_layout.png
│
├── README.md
└── LICENSE
```

*The directory names above are a recommended organization for the published repository.*

---

## 🎓 Learning Outcomes

- Gained practical experience in Verilog RTL design, digital comparator architecture, and programmable threshold detection.
- Understood the complete ASIC implementation flow, including synthesis, technology mapping, floorplanning, placement, routing, and GDSII generation.
- Gained hands-on experience in physical verification using DRC and LVS, achieving zero reported DRC violations and matching netlists.

---

## 🚀 Future Improvements

- Extend the design to support multiple sensor channels.
- Implement and evaluate clock-gating techniques.
- Perform quantitative power, performance, and area (PPA) analysis.
- Explore noise filtering and programmable hysteresis to prevent frequent alert transitions.
- Evaluate the architecture using advanced CMOS technologies.
- Integrate an ADC interface for direct connection to analog sensors.

---

## 🌍 Applications

- Industrial Temperature and Pressure Monitoring
- Battery Management Systems
- Smart Agriculture
- Automotive Electronics
- Data Center Environmental Monitoring
- Embedded Sensor Monitoring Systems

**Note:** The current chip accepts digital sensor data. An external ADC or equivalent digital sensor interface is required when connecting analog sensors.

---

<p align="center">
  <b>Designed and Implemented using Verilog HDL</b>
  <br>
  <i>Digital Design | Low-Power VLSI | ASIC Physical Design | RTL-to-GDSII</i>
</p>
