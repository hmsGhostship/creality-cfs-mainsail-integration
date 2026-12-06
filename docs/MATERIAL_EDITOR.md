# CFS-C Material Database Editor & Spoolman Sync (Port 8088)

The standalone **Material Database Editor** runs on port **`8088`** (`http://<printer-ip>:8088`) and edits `/usr/data/creality/gui/config/material_database.json` directly—synchronizing all custom profiles (`90001+`) live with both the **Creality Touchscreen** and the **Mainsail/Fluidd CFS-C Panel**.

<img width="1190" height="782" alt="grafik" src="https://github.com/user-attachments/assets/9a7d6143-74bf-47ca-8288-879f6861b8a0" />

## Core Features
* **Custom Filament Profiles (`90001+`):** Create, clone, edit, and delete custom brands, materials, nozzle/bed temperatures, volumetric speeds, and drying presets while keeping factory profiles safe.
* **OrcaSlicer JSON Import:** Drag-and-drop or select multiple OrcaSlicer `.json` filament presets (with automatic CF/GF abrasive safety filter).
* **Windows Batch Sender & Backups:** Export a pre-configured `Send_Filament_to_K1C.bat` or download full `.json` database backups.

## Spoolman Integration & Live Online Check
* **Live Online Status Indicator:** Continuously checks whether your configured Spoolman server (`Settings -> Spoolman External Database`) is reachable and displays a live green/red status dot on the top bar button. Sync actions are safely blocked if Spoolman is offline.
* **Zero-Config CFS Slot Auto-Mapping (`Slots ↔ Spools`):** All four CFS slots (`1A`–`1D`) default to **`Auto (RFID/Color)`** out of the box—no initial setup or saving is required. Once your Spoolman server is configured in Settings, inserting an RFID-tagged spool automatically matches it by material and color and deducts filament usage during prints (with offline buffering if Spoolman is temporarily unreachable). The **`Slots ↔ Spools`** modal only needs to be opened if you want to manually pin a non-RFID spool to a specific slot.
* **Three Sync Modes (`Settings -> Sync Behavior`):**
  * **`Select & Push` (Default):** Manual mode. Clicking **`Spoolman: Select & Push`** opens a selection list to pick which profiles to push to Spoolman.
  * **`AutoPush`:** Automatically pushes newly added, cloned, edited, or imported filaments (`90001+`) to Spoolman. Deletions leave Spoolman untouched unless explicitly checked in the removal confirmation dialog.
  * **`AutoSync`:** Full automatic synchronization. Switching to `AutoSync` or saving/deleting profiles syncs all custom `90001+` profiles and removes deleted `Creality DB ID` entries from Spoolman (pre-checked in the confirmation modal).

## Automatic Multi-Language Support (21 Languages)
* Automatically detects the active **Mainsail** or **Fluidd** UI language (with browser locale fallback) and translates all controls, tables, and dialogs across all 21 Mainsail/Fluidd languages—or lets you choose a fixed language in **Settings -> Language / Sprache**.

### 🗄️ Spoolman Slot Mapping, Auto-Location & Pre-Print Weight Guard
- **Slot Mapping with `[Location]` Tag (`CFS Slots ↔ Spoolman Spools`):** Each spool in the dropdown displays `#ID Vendor Name (Remainingg) [Location]`, making it easy to distinguish identical spools stored in different places.
- **Automatic Spoolman Location Sync:** Whenever a spool is assigned to an active CFS-C slot (`1A`–`1D`), its `location` in Spoolman is automatically updated to `CFS-C 1A`–`1D` and reverted back to `Regal` (configurable via `default_spool_location`) once removed.
- **Pre-Print Remaining Weight Guard:** Before starting a print, the slicer gate compares the G-Code's required filament weight (`; filament_used_g` / `; filament_used_mm` plus a `5 g` safety buffer) against the matched Spoolman spool's `remaining_weight`. If a slot lacks enough filament, auto-start is blocked and the **Map & Print** modal opens automatically.
- **Print-Safe CFS Service Reload (`CS56nexusp_service`):** New profiles require reloading `nexusp`. With **Auto-reload CFS service after changes** enabled in Settings, `CS56nexusp_service` restarts immediately when idle—or safely queues the reload until an active print finishes. When disabled, a yellow banner lets you trigger **Reload CFS Service** manually (blocked while printing).
- **CFS-C Active Slot Tracking & Comment Sync:** Detects the active loaded slot (`A`–`D`) directly from the CFS-C `box_info` state so Spoolman deducts filament usage reliably during prints, and propagates `Creality DB ID:` comments across all matching color variants and linked spools.
