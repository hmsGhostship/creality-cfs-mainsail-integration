# CFS-C Material Database Editor & Spoolman Sync (Port 8088)

The standalone **Material Database Editor** runs on port **`8088`** (`http://<printer-ip>:8088`) and edits `/usr/data/creality/gui/config/material_database.json` directly—synchronizing all custom profiles (type-aware Creality IDs (`04301+` PLA, `05301+` PETG, `07301+` ABS, `19501+` ASA, `10501+` TPU)) live with both the **Creality Touchscreen** and the **Mainsail/Fluidd CFS-C Panel**.

<img width="1190" height="782" alt="grafik" src="https://github.com/user-attachments/assets/9a7d6143-74bf-47ca-8288-879f6861b8a0" />

## Core Features
* **Custom Filament Profiles (type-aware Creality IDs (`04301+` PLA, `05301+` PETG, `07301+` ABS, `19501+` ASA, `10501+` TPU)):** Create, clone, edit, and delete custom brands, materials, nozzle/bed temperatures, volumetric speeds, and drying presets while keeping factory profiles safe.
* **OrcaSlicer JSON Import:** Drag-and-drop or select multiple OrcaSlicer `.json` filament presets (with automatic CF/GF abrasive safety filter).
* **OrcaSlicer Windows Exporter (`Get_Orca_Filaments.bat`):** Download a pre-configured Windows exporter via **Import / Export ▾ → Download Windows Exporter (.bat)**. Configure **Settings → OrcaSlicer Custom Path** (or click **Default Path** for `%APPDATA%\OrcaSlicer\user`) to write `.json` presets directly into your active OrcaSlicer `filament` folder—or leave blank to pick a folder via the native Windows Explorer dialog (auto-creates `K1C_CFS_Filaments`). Supports an interactive `[y/N]` prompt to optionally export all permitted Creality stock profiles as a `1:1` printer set, localized across all **21 languages** (including Mainsail/Fluidd `Auto` language).
* **Database Backups:** Download full `.json` database backups or restore the factory `.bak` snapshot anytime from **Settings**.

## Spoolman Integration & Live Online Check
* **Live Online Status Indicator:** Continuously checks whether your configured Spoolman server (`Settings -> Spoolman External Database`) is reachable and displays a live green/red status dot on the top bar button. Sync actions are safely blocked if Spoolman is offline.
* **Zero-Config CFS Slot Auto-Mapping (`Slots ↔ Spools`):** All four CFS slots (`1A`–`1D`) default to **`Auto (RFID/Color)`** out of the box—no initial setup or saving is required. Once your Spoolman server is configured in Settings, inserting an RFID-tagged spool automatically matches it by material and color and deducts filament usage during prints (with offline buffering if Spoolman is temporarily unreachable). The **`Slots ↔ Spools`** modal only needs to be opened if you want to manually pin a non-RFID spool to a specific slot.
* **Three Sync Modes (`Settings -> Sync Behavior`):**
  * **`Select & Push` (Default):** Manual mode. Clicking **`Spoolman: Select & Push`** opens a selection list to pick which profiles to push to Spoolman.
  * **`AutoPush`:** Automatically pushes newly added, cloned, edited, or imported filaments (type-aware Creality IDs (`04301+` PLA, `05301+` PETG, `07301+` ABS, `19501+` ASA, `10501+` TPU)) to Spoolman. Deletions leave Spoolman untouched unless explicitly checked in the removal confirmation dialog.
  * **`AutoSync`:** Full automatic synchronization. Switching to `AutoSync` or saving/deleting profiles syncs all custom type-aware Creality IDs (`04301+` PLA, `05301+` PETG, `07301+` ABS, `19501+` ASA, `10501+` TPU) profiles and removes deleted `Creality DB ID` entries from Spoolman (pre-checked in the confirmation modal).

## Automatic Multi-Language Support (21 Languages)
* Automatically detects the active **Mainsail** or **Fluidd** UI language (with browser locale fallback) and translates all controls, tables, and dialogs across all 21 Mainsail/Fluidd languages—or lets you choose a fixed language in **Settings -> Language / Sprache**.

### 🗄️ Spoolman Slot Mapping, Auto-Location & Pre-Print Weight Guard
- **Slot Mapping with `[Location]` Tag (`CFS Slots ↔ Spoolman Spools`):** Each spool in the dropdown displays `#ID Vendor Name (Remainingg) [Location]`, making it easy to distinguish identical spools stored in different places.
- **Automatic Spoolman Location Sync:** Whenever a spool is assigned to an active CFS-C slot (`1A`–`1D`), its `location` in Spoolman is automatically updated to `CFS-C 1A`–`1D` and reverted back to `Regal` (configurable via `default_spool_location`) once removed.
- **Pre-Print Remaining Weight Guard:** Before starting a print, the slicer gate compares the G-Code's required filament weight (`; filament_used_g` / `; filament_used_mm` plus a `5 g` safety buffer) against the matched Spoolman spool's `remaining_weight`. If a slot lacks enough filament, auto-start is blocked and the **Map & Print** modal opens automatically.
- **Print-Safe CFS Service Reload (`CS56nexusp_service`):** New profiles require reloading `nexusp`. With **Auto-reload CFS service after changes** enabled in Settings, `CS56nexusp_service` restarts immediately when idle—or safely queues the reload until an active print finishes. When disabled, a yellow banner lets you trigger **Reload CFS Service** manually (blocked while printing).
- **CFS-C Active Slot Tracking & Comment Sync:** Detects the active loaded slot (`A`–`D`) directly from the CFS-C `box_info` state so Spoolman deducts filament usage reliably during prints, and propagates `Creality DB ID:` comments across all matching color variants and linked spools.

- **Subtype-Aware Spoolman Sync:** Preserves exact material subtypes (`PLA+`, `ABS+`, `PLA-CF`, `PETG-CF`, etc.) derived from the profile name when pushing profiles to Spoolman, while keeping Creality's hardware base type (`PLA`, `ABS`, `PETG`) intact for CFS-C slot validation.

## ⚙️ Editor Settings Overview (`⚙ Settings`)

* **CFS-C Material Permissions (`Allow CF/GF`, `Allow Glow`, `Allow Soft TPU 85A/TPE`):** Disabled by default to protect the CFS-C PTFE tubes and feeder gears from abrasive or overly soft filaments. Enable only if you understand the wear/jam risks.
* **Allow Editing Stock Profiles:** Keeps Creality factory presets (`01001`–`29001`) read-only by default (use **Clone** instead). Enable only if you intentionally want to modify factory entries.
* **Auto-Reload CFS Service (`CS56nexusp_service`):** Automatically reloads `nexusp` after saving changes when idle, or safely queues the reload until an active print completes.
* **Spoolman External Database (`Host/IP`, `Port`, `Sync Behavior`):** Connect your Spoolman server (`:7912`) and choose between `Select & Push` (manual), `AutoPush` (push on add/edit), or `AutoSync` (full two-way sync including deletions).
* **OrcaSlicer Custom Path (optional — `Default Path` button):** Recommended when using **`Get_Orca_Filaments.bat`**. Click **Default Path** (`%APPDATA%\OrcaSlicer\user`) or enter a custom target folder so exported `.json` profiles are written directly into your active OrcaSlicer `user/<id>/filament` directory. If left empty (or if the path does not exist on the PC), `Get_Orca_Filaments.bat` opens a native Windows folder picker and creates a `K1C_CFS_Filaments` subfolder automatically.
* **Language / Sprache:** Defaults to **`Auto (Mainsail / Fluidd / Browser)`** across all 21 supported languages (also applied automatically when downloading `Get_Orca_Filaments.bat`).

## 🔄 Recommended Workflow (Single Source of Truth)
1. **Create or edit filament profiles in the Material Editor (`:8088`) first** (automatic Creality material IDs `04301+` / `05301+` / `07301+`).
2. **Push to Spoolman (`Select & Push` or `AutoPush`):** Creates/updates the filament in Spoolman with exact vendor, name, subtype (`PLA+`, `ABS+`, `-CF`), temperatures, and `Creality DB ID:` comment—then in Spoolman simply create the individual physical spools (color, weight, location).
3. **Export to OrcaSlicer (`Get_Orca_Filaments.bat`):** Syncs the `.json` presets into OrcaSlicer so slicer `filament_id` and temperatures always match the CFS-C database.
