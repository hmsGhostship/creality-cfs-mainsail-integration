# K1C CFS-C K1C CFS-C Mobile App (Expo / iOS & Android)

The `app/` directory contains a React Native / K1C CFS-C Expo Go app for managing your K1C CFS-C slots (`1A`–`1D`), chamber temperature/humidity, filament feed/retract actions, camera color picking, and direct access to the **Material Database Editor**.

## Running the App (PC / Mac / Linux)

```bash
cd creality-cfs-mainsail-integration/app
npm install
npm start
```

Scan the displayed QR code with **Expo Go** on Android or iOS (make sure your phone is on the same Wi-Fi network as your printer).

### WSL2 / Firewall / iOS Tip (`npm run tunnel`)
If your phone cannot connect directly over LAN (for example when running inside **WSL2 NAT** on Windows), start the server in tunnel mode instead (requires a free Expo account via `npx expo login` on your PC and inside Expo Go):

```bash
npm run tunnel
```

*(Alternatively, you can host the `app/` folder in a small Debian/Ubuntu **Proxmox LXC** container on your local LAN with its own IP address—no tunnel or Expo account is required on a bridged LAN IP.)*

## Features in the Mobile App
* **Multi-Printer Management:** Add multiple K1C 2025 printers by name and local IP address.
* **Live Slot Control:** View active materials, colors, chamber humidity/temperature, and trigger **Feed / Switch / Retract**.
* **Camera Color Picker:** Snap a photo of any filament spool to sample its exact hex color directly into the slot.
* **Open Material DB Button:** Tap **Open Material DB** below the chamber sensors to open your printer's Material Database Editor (`http://<printer-ip>:8088`) directly on your phone.
