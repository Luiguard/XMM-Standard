# SPECIFICATION: XMM Architecture (eXpress Memory Module)

> **Document ID:** XMM-WP-2026-001  
> **Version:** 0.1.0-DRAFT  
> **Date:** April 2026  
> **Author:** Benjamin Leimer (Vienna, Austria)  
> **License:** [CC-BY-4.0](https://creativecommons.org/licenses/by/4.0/)  
> **Repository:** [github.com/Luiguard/XMM-Standard](https://github.com/Luiguard/XMM-Standard)

## 1. Architectural Overview & Paradigm

The **XMM (eXpress Memory Module)** architecture proposes a radical shift from traditional, parallel DIMM topography to a serialized, compute-attached memory model optimized for consumer desktop and high-end workstation platforms. 

By utilizing standards akin to **PCI Express (PCIe) 6.0/7.0** and **CXL (Compute Express Link)**, the XMM architecture relocates the memory controller from the host CPU to the memory module itself. This solves routing constraints on motherboards, enables near-HBM bandwidths using standard planar DRAM, and introduces a true, modular Unified Memory architecture to the PC space.

## 2. Physical Design (Form Factor)

XMMs do not adhere to traditional DIMM or SO-DIMM dimensions. Because of their internal complexity, they are designed as Add-In Cards (AICs).

*   **Format:** LP-CEM (Low-Profile Card Edge Module).
*   **Dimensions:** 
    *   Length: Maximum 170 mm (ensuring Mini-ITX chassis compatibility).
    *   Height: ~60 to 70 mm.
*   **PCB Layer Count:** 8- to 12-layer HDI (High Definition Interconnect) PCB to accommodate the wide internal memory bus.
*   **Mechanical Retention:** Given the presence of heavy metallic cooling shrouds, modules require physical locking at the motherboard slot and optional screw retention on the motherboard backplate or chassis.

## 3. Connector & Electrical Interface

*   **The XMM Slot:** Based mechanically on a reinforced PCIe x16 slot, but physically keyed to prevent the insertion of standard graphics cards.
*   **Power Delivery:** The slot is engineered to provide up to 75 Watts cleanly to the board (similar to PCIe High-Power specs). Complex Power Management ICs (PMICs) reside on the XMM to handle granular voltage regulation.
*   **Host Link:** 16 serial high-speed lanes.
*   **Protocol:** A latency-optimized derivation of `CXL.mem` and `CXL.cache`.
*   **Target Bandwidth:** Deploying a PCIe 6.0 equivalent link yields ~128 GB/s bidirectional (~256 GB/s total) per slot. Future PCIe 7.0 iterations would double this to 512 GB/s total.

## 4. Internal Architecture

An XMM module is a self-contained decentralized memory node.

*   **On-Board Memory Controller (OBMC):** The host CPU issues serialized Read/Write commands over the CXL-like link. The silicon DIE on the XMM (the OBMC) receives these commands, translates them, and fetches the data from the memory banks.
*   **Local Bus Geometry:** The OBMC connects to planar DRAM dies (e.g., DDR6 or GDDR-derivatives) via an ultra-wide on-board bus (e.g., 256-bit or 512-bit). Because trace lengths are minuscule and confined to the XMM PCB, signal integrity is flawless at extreme clocks.
*   **Autonomous Management:** The OBMC fully manages DRAM Timings, Refresh Cycles, Queue Scheduling, and Prefetching.
*   **Reliability:** The module performs On-Board Link and In-Band ECC, executing background data scrubbing without consuming host CPU cycles.

## 5. Thermal & Cooling Protocols

The high density of chips and the wide bus generate a TDP of roughly 20W to 60W per module.

*   **Mainstream Tier:** Aluminum finned heat-spreaders enveloping both sides of the PCB, relying on directed case airflow.
*   **High-End Tier:** Vapor chamber implementation or low-profile heatpipes integrated with aerodynamic heatsink fins.
*   **Enthusiast Tier:** Support for tiny radial blowers (active cooling) or pre-tapped manifolds for custom liquid cooling loops.

## 6. Motherboard Topology Impact

Adopting XMM drastically simplifies motherboard engineering and CPU socket design:

*   **Trace Reduction:** Removing the necessity for over 150 perfectly impedance-matched DDR traces between the CPU and DIMM slots drastically lowers the motherboard's required layer count, significantly reducing manufacturing costs.
*   **Socket Pin Reallocation (CPU Unbound):** A traditional dual-channel DDR5 interface requires roughly 300 to 400 dedicated physical pins on the CPU socket (e.g., LGA1700 or AM5). Because XMM uses a highly multiplexed, serial CXL/PCIe link, the memory interface requires a fraction of those pins. This reclaims massive real estate on the CPU package, allowing engineers to either:
    *   Shrink the CPU socket by ~20%, lowering motherboard costs.
    *   Reallocate those 300+ pins for massive power delivery (VCORE) stability.
    *   Repurpose the reclaimed die space and pins for additional PCIe payload lanes or embedded 3D V-Cache.
*   **Aerodynamic Placement:** XMM slots can be placed at 90-degree angles adjacent to the front intake fans, creating a directed wind tunnel covering the XMMs and the CPU cooler simultaneously.

## 7. Unified Memory Coherency (Host / GPU Interaction)

Because the XMM resides on a CXL-fabric equivalent, a discrete GPU (dGPU) attached to the same root complex can utilize `CXL.cache` protocols to directly address the XMM memory pool. This blurs the line between System RAM and VRAM, achieving a Zero-Copy Unified Memory environment similar to Apple Silicon, but retaining the socketed, upgradeable nature of the traditional PC.

## 8. Comparative Analysis

| Feature | DDR5-DIMM | HBM3 | CXL Server Expander | **XMM Specification** |
| :--- | :--- | :--- | :--- | :--- |
| **Architecture** | Parallel interface directly traced from CPU | 3D-Stacked Silicon with TSVs | Serial card, utilizing standard DDR4/5 | **Serial AIC with ultra-wide internal local bus** |
| **Upgradability** | High (socketed) | None (Co-Packaged) | High (Expansion Pools) | **High (Familiar PCIe-style socket)** |
| **Bandwidth** | Medium (~65-85 GB/s system total) | Extreme (> 800 GB/s) | Medium (Focus on Tb capacity) | **High (~200–500 GB/s system-wide)** |
| **Costs** | Low to Moderate | Very High (Yields & Interposers) | High (Enterprise Tax) | **Moderate (Uses standard planar silicon & PCBs)** |
| **Cooling** | Passive (Often thermally throttled) | Difficult (Interposer hotspots) | Server-grade active airflow | **Flexible (Dedicated shrouds, vapor chambers, liquid)** |

## 9. Technical Challenges & Trade-offs

To ensure viability in the mainstream market, the XMM architecture must address several inherent architectural challenges:

*   **Latency vs. Protocol Overhead:** PCIe/CXL protocol serialization introduces nanoseconds of latency compared to direct, parallel DDR links. The OBMC must implement aggressive prefetching, and host CPUs may require expanded LLC (Last Level Caches, e.g., 3D V-Cache) to mitigate this overhead, especially for gaming workloads.
*   **Bootstrapping (The Hen-and-Egg Problem):** The host CPU requires initialization memory before the PCIe/CXL fabric is trained. CPUs supporting XMM must feature an embedded SRAM pool (or minimal on-package memory) dedicated exclusively to BIOS/UEFI bootstrapping and link training.
*   **Lane Starvation:** Current consumer CPUs offer ~24 to 28 PCIe lanes total. Fully saturating two XMM modules at x16 width requires 32 lanes, monopolizing the CPU's I/O. Solutions include deploying XMM slots wired for x8 lanes utilizing ultra-fast PCIe 6.0/7.0 physical layers to maintain high bandwidth without starvation.
*   **Controller Economics:** Unlike standard DIMMs, every XMM requires the purchase of a new dedicated OBMC die on the PCB, increasing module BOM costs. This is offset by significantly cheaper/simpler motherboard manufacturing costs.
*   **Mechanical Stress and Signal Integrity:** Given the high TDP, advanced metal heatsinks on a vertical AIC create a lever arm on the PCIe-style slot. Because PCIe 6.0/7.0 (PAM4) signaling requires pristine and undisturbed contact, the specification mandates structural retention brackets or chassis memory cages to prevent micro-sagging over time.

## Summary

The XMM Architecture resolves the *Memory Wall* by adopting serial switching for the host interface while abstracting the wide, high-speed RAM buses to a modular add-in card. It delivers near-VRAM performance, superior thermal characteristics, and paves the way for a truly unified PC architecture.

---

## Cite This Work

If you reference this specification in academic papers, patents, presentations, or derivative specifications, please use the following citation:

### BibTeX

```bibtex
@techreport{leimer2026xmm,
  title        = {XMM Architecture Specification (eXpress Memory Module)},
  author       = {Leimer, Benjamin},
  year         = {2026},
  month        = {April},
  institution  = {XMM Architecture Project},
  type         = {Specification},
  number       = {XMM-WP-2026-001},
  version      = {0.1.0-DRAFT},
  url          = {https://github.com/Luiguard/XMM-Standard/blob/main/SPECIFICATION.md},
  license      = {CC-BY-4.0}
}
```

### APA 7th Edition

> Leimer, B. (2026). *XMM Architecture Specification (eXpress Memory Module)* (Specification XMM-WP-2026-001, Version 0.1.0-DRAFT). XMM Architecture Project. https://github.com/Luiguard/XMM-Standard/blob/main/SPECIFICATION.md

### IEEE

> B. Leimer, "XMM Architecture Specification (eXpress Memory Module)," XMM Architecture Project, Specification XMM-WP-2026-001 v0.1.0-DRAFT, Apr. 2026. [Online]. Available: https://github.com/Luiguard/XMM-Standard/blob/main/SPECIFICATION.md

---

**© 2026 Benjamin Leimer, Vienna, Austria. Licensed under [CC-BY-4.0](https://creativecommons.org/licenses/by/4.0/).** Derivative works must provide attribution to the original author and link to this repository.
