# SNK Neo Geo AES/MVS for KriSTer (AMD Kria KV260)

KV260 port of **SNK Neo Geo AES/MVS** (`neogeo`) built on the [`KriSTer-devel`](https://github.com/KriSTer-devel) FPGA framework.

## Verification Status

- **Category:** Console
- **Status:** **BUILT — VIDEO TIMING LOCKED (AWAITING .neo CART TEST)**
- **Live HDMI Output:** 320x224 @ 59.60 Hz, AXI_ERR=0 (BIOS loaded, awaiting .neo cart ROM)
- **Test Media:** System BIOS (000-lo.lo + sfix.sfix + sp-s2.sp1); game cart pending *(no ROMs or BIOS files are included in this repository)*
- **PLL:** VCO `1450.000 MHz` (err `0.0096%`)

## Upstream Attribution

- **Upstream MiSTer Core:** [https://github.com/MiSTer-devel/NeoGeo_MiSTer](https://github.com/MiSTer-devel/NeoGeo_MiSTer)
- **Upstream Commit:** `ffaab14cd6cc`

## Repository Layout

- `rtl/` — KV260-ported HDL sources (`pll.sv`, `emu_patched.sv`, `kv260_core_emu_adapter.sv`, and Vivado-patched upstream RTL)
- `kv260/` — Portable Vivado 2024.1 build Tcl (`build_neogeo_kv260.tcl`), clock-domain constraints (`core_async_clks.xdc`), drop-in core manifest (`neogeo.kvcore`), and `manifest.json`

## Building & Deploying

1. Clone the shared KriSTer base repositories alongside this core:
   ```bash
   git clone https://github.com/KriSTer-devel/Template_KriSTer.git
   git clone https://github.com/KriSTer-devel/Main_KriSTer.git
   git clone https://github.com/KriSTer-devel/NeoGeo_KriSTer.git
   ```
2. Clone the upstream MiSTer core at commit `ffaab14cd6cc`:
   ```bash
   git clone https://github.com/MiSTer-devel/NeoGeo_MiSTer.git NeoGeo_KriSTer/upstream
   git -C NeoGeo_KriSTer/upstream checkout ffaab14cd6cc
   ```
3. Run Vivado 2024.1 in batch mode:
   ```bash
   export KRISTER_TEMPLATE_DIR="$(pwd)/Template_KriSTer"
   export UPSTREAM_CORE_DIR="$(pwd)/NeoGeo_KriSTer/upstream"
   vivado -mode batch -source NeoGeo_KriSTer/kv260/build_neogeo_kv260.tcl
   ```
4. Deploy the generated `.bit.bin` and `kv260/neogeo.kvcore` using `Main_KriSTer` (`kv260-hps-daemon` / `kv260-menu`), providing your own legally obtained ROMs on `/media/fat/games`.

## License & Media Policy

This repository contains **source code only**. No copyrighted ROMs, BIOSes, bitstreams, or screenshots are distributed here. Upstream RTL retains its original open-source license from `https://github.com/MiSTer-devel/NeoGeo_MiSTer`.
