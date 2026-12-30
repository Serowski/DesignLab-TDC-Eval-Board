# TDC-GPX2 FPGA Controller (`ProASIC3 A3P250`)

This repository contains custom FPGA firmware for the **ScioSense TDC-GPX2 Evaluation Board**, targeting its on-board **Microchip ProASIC3 `A3P250-VQG100`**. It turns the board into a standalone, 4-channel picosecond time-to-digital measurement unit that configures the TDC over SPI, captures timestamp frames over a `125 MHz` SDR/DDR LVDS interface, and streams results directly to a PC over UART (`921,600 bps`).

### Motivation
Out of the box, the TDC-GPX2 evaluation board relies on closed-source FPGA firmware, the proprietary PicoProg V3.0 USB adapter, and manufacturer-only Windows software. This project replaces that black-box chain with open Verilog RTL and a simple UART protocol, making the hardware fully programmable, inspectable, and controllable from a standard USB-TTL adapter and custom host software.

### Context
The FPGA design was developed for the **DesignLab** laboratory in connection with the **ALICE FIT** (*Fast Interaction Trigger*) laboratory at **AGH University of Krakow**. It works together with a dedicated C++20 console application developed in the companion repository: [**SysConsole-TDC-Eval-Board**](https://github.com/Serowski/SysConsole-TDC-Eval-Board).

---

## Technologies Used

- **Hardware:** ScioSense TDC-GPX2 Evaluation Board, Microchip ProASIC3 `A3P250-VQG100`, `3.3 V` USB-TTL UART adapter, FlashPro4 JTAG programmer.
- **HDL & Architecture:** Verilog-2001, Microsemi SmartDesign, DirectCore IP cores (`CoreABC`, `CoreAPB3`, `CoreSPI`, `CoreUARTapb`).
- **FPGA Toolchain:** Microsemi Libero SoC v11.9 SP6, Synplify Pro, Designer / SmartTime, ModelSim ME, FlashPro.
- **Interfaces:** `125 MHz` SDR/DDR LVDS (`250 Mbps/ch`), SPI Mode 1 (`5 MHz`), UART (`921,600 bps`, `8N1`).

---

## Block Diagram & Modules

![System Architecture](docs/images/TDC-GPX2_block.png)

- **`PLL_clock`** — Multiplies the on-board `5 MHz` oscillator to generate the `50 MHz` system clock and the `125 MHz` `LCLKIN` readout clock sent to `TDC-GPX2`.
- **`CLKINT`** — Routes the `125 MHz` `LCLKOUT` clock returning from `TDC-GPX2` onto a ProASIC3 Chip Global network feeding all four receivers and FIFO write ports.
- **`RX CH1..CH4`** — Four parallel SDR/DDR LVDS receivers using hardware I/O `DDR_REG` cells, disabled-channel gating to reject crosstalk on floating Hi-Z lines. Each channel appends its ID (`1..4`) before writing to FIFO.
- **`FIFO CH1..CH4`** — Four `256 × 36-bit` asynchronous BRAM FIFOs using direct Gray-code clock-domain crossing between `125 MHz` (`WCLK`) and `50 MHz` (`RCLK`), with built-in overflow and underflow protection.
- **`fifo_apb_bridge`** — Connects the four FIFOs and TDC status pins to the `50 MHz` APB bus. Performs Round-Robin channel arbitration, masks unused upper bits for frames shorter than 32 bits, generates the `0xA1..0xA4` UART channel header, and decodes host configuration to switch SDR/DDR, frame width, and per-channel enable gating.
- **`CoreABC`** — Compact soft controller that parses UART commands, sequences SPI transactions, answers `PING` and readback requests, and streams samples from `fifo_apb_bridge` to UART.
- **`CoreSPI`** — Motorola Mode 1 (`5 MHz`) SPI master that writes and reads back all 17 configuration registers of `TDC-GPX2`.
- **`CoreUARTapb`** — UART transceiver providing the direct host PC link without consuming BRAM.

---

## How the System Works

The controller separates host communication and high-speed timestamp capture into two independent clock domains:

1. **Configuration & Control (`50 MHz`):**\
   When the PC sends a configuration or control command over UART, `CoreABC` decodes the opcode and executes the corresponding SPI transaction through `CoreSPI` (reset, write 17 registers, readback, or measurement init). During register writes, `CoreABC` also passes the relevant mode bytes to `fifo_apb_bridge` so the FPGA automatically adapts to SDR/DDR mode, frame bit width, and enabled channels (`CH1..CH4`).
2. **Timestamp Acquisition & Streaming (`125 MHz -> 50 MHz`):**\
   During acquisition, the FPGA feeds `125 MHz` `LCLKIN` to `TDC-GPX2`. Whenever stop pulses arrive on `STOP1..STOP4`, the TDC serializes measurements over the active LVDS channels together with `LCLKOUT`. Each `RX` block deserializes the incoming bits, attaches the channel ID, and stores the word in its `256`-sample FIFO. On the `50 MHz` side, `fifo_apb_bridge` polls all four FIFOs in Round-Robin order while `CoreABC` streams each word to the PC as a 5-byte UART packet.


In DDR mode (`250 Mbps/ch`), `TDC-GPX2` launches data edge-aligned with `LCLKOUT`. The natural propagation delay of the `LCLKOUT -> CLKINT` path self-centers sampling inside each `4.0 ns` bit eye at the I/O `DDR_REG` cells, while both `DDR_REG` outputs update synchronously on the rising edge so all logic runs single-edge at `125 MHz`.

---

## UART Host Interface

Communication with the PC runs at **`921,600 bps`, `8N1`** (`3.3 V` TTL) using a compact binary protocol shared with [**SysConsole-TDC-Eval-Board**](https://github.com/Serowski/SysConsole-TDC-Eval-Board):

| Direction | Command / Packet | Opcode | Size | Description |
| :---: | :--- | :---: | :---: | :--- |
| PC -> FPGA | `OPC_POWER` | `0x30` | `1 B` | Power-on reset of `TDC-GPX2` via SPI  |
| PC -> FPGA | `OPC_WR_CFG` | `0x80` | `18 B` | Writes 17 TDC config registers (`B0..B16`) and updates FPGA receiver mode & gating |
| PC -> FPGA | `OPC_RD_CFG` | `0x40` | `1 B` | Requests full 17-register readback from `TDC-GPX2` |
| FPGA -> PC | `RSP_RD_CFG` | `0x41` | `18 B` | Register readback payload (`0x41` + `B0..B16`) |
| PC -> FPGA | `OPC_INIT` | `0x18` | `1 B` | Clears FPGA FIFOs, initializes `TDC-GPX2`, and starts streaming |
| PC -> FPGA | `OPC_STOP_STREAM` | `0x01` | `1 B` | Stops sample streaming and returns controller to idle |
| PC -> FPGA | `OPC_CLR_FIFO` | `0x02` | `1 B` | Clears all four FPGA FIFOs and resets Round-Robin arbitration |
| PC -> FPGA | `OPC_PING` | `0x03` | `1 B` | Requests FIFO and TDC hardware status (idle mode) |
| FPGA -> PC | `RSP_PING` | `0x04` | `3 B` | Status reply: `0x04`, FIFO data/full flags, TDC `PARITY` & `INTERRUPT` flags |
| FPGA -> PC | `RSP_DATA` | `0xA1..0xA4` | `5 B` | Measurement packet: channel header (`1..4`) + 32-bit little-endian sample |

---

## Data Throughput

![Burst Rate into FPGA FIFO](docs/images/burst_throughput.png)



---

## Connecting TDC-GPX2 to a PC

### 1. Hardware Wiring

Wire the signals to a **USB-UART** (3.3V) converter.  
 
![TDC-GPX2 Eval Board Connections](docs/images/TDC-GPX2_wiring.png)`

### 2. Programming & Running

1. Open [`GPX2_EVA_ProASIC3/GPX2_EVA_ProASIC3.prjx`](GPX2_EVA_ProASIC3/GPX2_EVA_ProASIC3.prjx) in **Microsemi Libero SoC v11.9 SP6** to inspect the design, view **SmartTime**, or run the 4-channel simulation.
2. Flash the FPGA bitstream [`GPX2_EVA_ProASIC3/designer/impl2/top_m1_v7.pdb`](GPX2_EVA_ProASIC3/designer/impl2/top_m1_v7.pdb) using **FlashPro4** (`Action: PROGRAM`).
3. Plug the `3.3 V` USB-TTL adapter into the PC, launch [**SysConsole-TDC-Eval-Board**](https://github.com/Serowski/SysConsole-TDC-Eval-Board), and follow console instructions.
