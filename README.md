# XMM Architecture (eXpress Memory Module)

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](http://makeapullrequest.com)

**An open hardware specification for decentralized, high-bandwidth compute-attached memory.**


## Motivation

Modern mainstream and high-end desktop platforms are hitting the "Memory Wall." As CPU core counts increase, standard parallel dual-channel DDR interfaces struggle to provide enough memory bandwidth without extreme signal routing complexity on the motherboard. Meanwhile, High-Bandwidth Memory (HBM) remains cost-prohibitive and lacks the modularity crucial to consumer electronics and PC building. 

**XMM (eXpress Memory Module)** is a proposed architectural paradigm shift. By moving the complex Memory Controller (IMC) from the CPU die directly onto a discrete RAM board and utilizing a serial interface like PCIe/CXL.mem, XMM achieves massive bandwidth, high modularity, advanced cooling capabilities, and true "Unified Memory" for the desktop.

## Key Concepts

* **Card Edge Form Factor:** Memory is no longer a small stick; it's a dedicated board (LP-CEM) similar to a low-profile GPU.
* **Serial Host Link:** Modules connect via PCIe 6.0/7.0 physical layers using CXL.mem protocols, eliminating thousands of parallel traces on the motherboard.
* **On-Board Controller:** The module manages its own timing, refresh cycles, and ECC using a very wide internal bus (256-bit or 512-bit).
* **Demokratized Bandwidth:** Bridging the gap between DDR5 and HBM3, offering 200–500 GB/s per slot using standard planar DRAM dies.

## Project Structure

* [`SPECIFICATION.md`](SPECIFICATION.md) - The core technical whitepaper and architectural specification draft.
* [`XMM_NATIVE_CPU_ANALYSIS.md`](XMM_NATIVE_CPU_ANALYSIS.md) - Deep dive analysis into the economics and architectural benefits of a DDR-free CPU.
* [`FAQ.md`](FAQ.md) - Frequently Asked Questions and technical debates regarding the architecture.
* [`CONTRIBUTING.md`](CONTRIBUTING.md) - Guidelines for how to submit an RFC (Request for Comments) or contribute to this specification.
* [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) - Community rules.
* `.github/ISSUE_TEMPLATE/` - Templates for proposing changes.

## Getting Involved

The XMM Architecture is currently a draft specification. Hardware engineers, memory controller designers, and PC enthusiasts are welcome to participate.

1. **Read the Specification:** Start with [SPECIFICATION.md](SPECIFICATION.md) to understand the goals and constraints.
2. **Submit an RFC:** If you have an idea for connector pinouts, cooling requirements, or protocol optimizations, please open an Issue using the RFC Template.

## License & Attribution

This specification is licensed under the **Creative Commons Attribution 4.0 International (CC-BY-4.0)** license.

**Original Author & Concept:** Benjamin Leimer (Vienna, Austria)
