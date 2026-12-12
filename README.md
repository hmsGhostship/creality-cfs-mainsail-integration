# Creality K1C (2025) CFS-C Mainsail/Fluidd Integration

Standalone multi-material integration for **Creality K1 Series** printers with the **CFS-C** material box *(verified on **2025 K1C / C13 board**; `S12` CFS-C models like `K1C_CFS-C`, `K1 SE_CFS-C`, and `K1 Max_CFS-C` share the `X2000E` firmware base but are currently untested)*—bringing native slot management, `Map & Print` slicer gating, a web-based Material Database Editor with Spoolman sync, and an Expo mobile companion app.


> ⚠️ **Hardware Compatibility Note:** Verified on **Creality K1C (2025 Series / `C13` board)** (`1.1.0.27`). Other `S12` CFS-C models (`K1C_CFS-C`, `K1 SE_CFS-C`, `K1 Max_CFS-C`) share the `X2000E` firmware base, but are currently untested.

---

## 📋 Quick Start & Installation

1. **Clone the repository onto your printer** (requires root access):
   ```bash
   git clone https://github.com /usr/data/creality-cfs-mainsail-integration
   cd /usr/data/creality-cfs-mainsail-integration
   ```
2. **Launch the interactive installer:**
   ```bash
   sh menu.sh
   ```
3. **Hard-reload your browser (`Ctrl + F5`)** after installing or updating the Mainsail/Fluidd panel or Material Database Editor.

---

## ✨ Key Features

* **Native Mainsail & Fluidd CFS-C Panel:** Live slot status (`1A`–`1D`), spool color/material editing, feed/switch/retract controls, RFID remaining filament estimation, and automatic 21-language UI translation.
* **`Map & Print` & Slicer Upload Gate:** Intercepts slicer uploads (`:4409` Mainsail / `:4408` Fluidd) to match G-Code filaments by color and material to loaded CFS-C slots before printing starts.
* **Material Database Editor (`:8088`):** Manage custom type-aware (`04301+` / `05301+` / `07301+`) profiles, import OrcaSlicer JSONs, and sync with **Spoolman** (`Select & Push`, `AutoPush`, `AutoSync`).
* **CFS-C Mobile App (`app/`):** Control CFS-C slots, sample spool colors via phone camera, and open the Material DB directly from iOS or Android.

---

## 📚 Documentation & Manuals

* **[🏠 Proxmox LXC Setup Guide (Spoolman & Mobile App)](docs/PROXMOX_SETUP.md)**
  * 24/7 Docker installation for Spoolman (`:7912`) and `systemd` service for the CFS-C Expo Go app (`:8081`) without cloud tunnels.
* **[🗄️ Material Database Editor & Spoolman Sync Guide](docs/MATERIAL_EDITOR.md)**
  * Custom type-aware (`04301+` / `05301+` / `07301+`) profiles, OrcaSlicer JSON import, live Spoolman online check, `Select & Push` / `AutoPush` / `AutoSync` modes, and 21-language auto-translation.
* **[📱 CFS-C Mobile App Guide (Expo Go / iOS / Android)](docs/MOBILE_APP.md)**
  * Installation on PC/Mac/Proxmox, `npm run tunnel` for WSL2 & iOS, camera color picker, and the `Open Material DB` shortcut.

---

*Disclaimer: This software is provided "as is" without warranty of any kind. Use it at your own risk.*

### 🆕 Recent Enhancements
- **Cascading Vendor → Name Dropdown:** Selecting a **Vendor** in the Mainsail/Fluidd slot editor filters the **Name** list to matching profiles (and resets cleanly when switching back to all vendors).
- **Spoolman Remaining Weight Fallback (`SM · xx%`):** Spools without physical RFID tags display live percentage and remaining grams from Spoolman directly on the CFS-C slot cards.
- **Spoolman Auto-Location & Pre-Print Weight Check:** Automatically tracks spool locations (`CFS-C 1A`–`1D` ↔ `Regal`), blocks auto-start when remaining spool weight is below the G-Code requirement (`+ 5 g` buffer), and fixes single-extruder non-`T0` (`; filament: N`) mapping in **Map & Print**.
- **Print-Safe `nexusp` Reload:** Reloads `CS56nexusp_service` automatically after profile edits when idle, or queues the restart safely until a running print completes.
- **CFS-C `T1A`–`T1D` Slot Mapping & Auto Mismatch Popup:** Rewrites slicer tool commands using native `BOX_MODIFY_TN T1A..T1D` syntax for 2025 CFS-C boards, triggers the **Map & Print** dialog automatically when a filament mismatch occurs, and tracks active slot usage (`A`–`D`) plus `Creality DB ID` comments across all matching Spoolman filaments and spools.
- **OrcaSlicer Windows Exporter (`Get_Orca_Filaments.bat`) & Subtype Sync:** Export individual OrcaSlicer `.json` profiles directly into your OrcaSlicer `user/<id>/filament` folder (via **Settings → Default Path** or native Windows folder picker + `K1C_CFS_Filaments` subfolder), with an optional `1:1` Creality stock profile export prompt, full **21-language** localization, and subtype-preserving Spoolman sync (`PLA+`, `ABS+`, `-CF`).
