
# Digital Twin of Synchronous Buck Converter

This project builds a **digital twin of a 10 V → 4 V synchronous buck converter**, modeling, simulating, and validating its dynamics using **MATLAB/Simulink** and deploying the design onto an **Intel MAX10 FPGA**. The system integrates digital control with hardware-level implementation for high-frequency, low-ripple regulation.

---

## 🔑 Features

* **Digital Twin Modeling**

  * Built a **MATLAB/Simulink model** of the buck converter to capture system dynamics and validate performance.
* **Digital PID Controller**

  * Implemented a **PID controller** with **dynamic Q-format fixed-point arithmetic** for hardware-accurate HIL simulations.
* **RTL Design & Verilog Implementation**

  * Followed a **top-down methodology**, developed RTL block diagrams, and performed module-level Verilog HDL implementation.
* **FPGA Deployment**

  * Deployed design on an **Intel MAX10 FPGA**, regulating a **4 V output** at **500 kHz switching frequency** with **<0.3% ripple**.

---

## 🛠️ Technology & Tools

* **Modeling & Simulation**: MATLAB/Simulink
* **HDL Design**: Verilog HDL
* **Hardware Platform**: Intel MAX10 FPGA
* **Control Algorithm**: Digital PID with Q-format arithmetic

---

## 📊 Results

* Achieved accurate **digital twin model validation** against real converter dynamics.
* Verified stable **4 V regulated output** with **<0.3% voltage ripple**.
* Successfully demonstrated **500 kHz switching operation** on FPGA hardware.

---
## 📂 Repository Structure

```
├── /models          # MATLAB/Simulink models
├── /rtl             # Verilog HDL source files
├── /docs            # Design methodology, block diagrams, reports
├── /fpga            # Deployment files for Intel MAX10
└── README.md        # Project description
```

---

## 🚀 Applications

* Power electronics digital twins
* FPGA-based digital controllers for DC-DC converters
* High-frequency, low-ripple regulated power supplies

---



Do you want me to also add a **high-level block diagram sketch** (digital twin model → PID → FPGA → buck converter) that you can drop directly into the README for visualization?
