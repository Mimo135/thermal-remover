# Pixel 6a Sustained Performance Mod (v2.0)

A **KernelSU Next / Magisk** module designed to unlock sustained performance on the **Google Pixel 6a (Tensor G1 / GS101)** without keeping your phone hot during daily use.

Instead of blindly disabling thermals system-wide, **v2.0** pairs custom Android Thermal HAL configs with a lightweight **per-app kernel CPU & GPU daemon** and a native **KernelSU Next WebUI**—staying cool in everyday apps and boosting only the games or benchmarks you select.

---

## 🚀 Why use this?

Stock Pixel 6a thermal limits are overly aggressive, throttling Tensor G1 down to ~50k GIPS within minutes of sustained load. Even raising Android's `VIRTUAL-SKIN` thresholds alone still leaves the kernel TMU (`step_wise`) and charging configs clamping clocks early.

**v2.0 solves all three layers safely:**
* **Cool Daily Driver Mode:** Normal apps and screen-off idle run cooler than stock (`85°C` passive trip on `BIG`/`MID`/`G3D`, `90°C` on `LITTLE`).
* **Per-App Safe Performance Mode:** Automatically boosts only apps you toggle ON (`94°C` on `BIG`/`MID`/`G3D`, `97°C` on `LITTLE`, `2°C` hysteresis) while keeping hardware emergency cutoffs (`108–110°C` / `115°C`) completely untouched.
* **Mali GPU Anti-Stutter Floor:** Automatically hooks `scaling_min_freq` on the Mali GPU in boosted apps to smooth frame pacing and prevent idle clock drops.
* **Built-In Battery Safety Cutoff:** Continuously monitors real battery temperature and forces **Cool Mode (`GUARD`)** if the battery hits your selected limit (`42°C` / `43°C` / `45°C`), holding until it cools by `3°C`.
* **Charging & Bypass Parity:** Mirrors `thermal_info_config.json` to `thermal_info_config_charge.json` so plugged-in and battery-idle bypass sessions don't fall back to stock throttling.
* **KernelSU Next WebUI:** Manage per-app toggles, GPU boost, battery safety limit, and live `CPU BIG` / `GPU G3D` / `BATTERY` temperatures straight from your root manager—no reboots needed.

---

## 📊 Performance Comparison (CPU Throttling Test)

| Configuration | Sustained Performance | Behavior |
| :--- | :--- | :--- |
| **Stock Pixel 6a** | Drops to **~50,000 GIPS** | Heavy thermal throttling within 1–2 minutes |
| **v1.0 (HAL JSON only)** | **~210,000 GIPS** avg (217k max) | Removes HAL wall; kernel TMU still steps down clocks at 90°C |
| **v2.0 (HAL + Kernel TMU + GPU)** | **~220,000+ GIPS** avg (240k+ max) | Little (1.80 GHz) & Mid (2.25 GHz) hold flat; tighter Big core curve |

---

## ⚠️ Important Warnings

* **Heat:** Your phone will get noticeably warmer during boosted apps or benchmarks. This is expected when sustaining higher CPU/GPU clocks.
* **Safety:** Use at your own risk. Hardware emergency shutdown trips (`115°C`) are never modified, and the daemon includes an automatic battery cutoff—keep the cutoff at **42°C** or **43°C** when playing bare-handed.
* **External Cooling:** Only use the **45°C (Cooler)** preset with an active external semiconductor/Peltier phone cooler during long gaming sessions or benchmarks.

---

## 📋 Compatibility

* **Device:** Google Pixel 6a (`bluejay` — Tensor G1 / GS101)
* **Root Required:** **KernelSU Next** (recommended for native WebUI & OTA updates), KernelSU, or Magisk *(Magisk users can manage settings via KsuWebUI Standalone or by editing `/data/adb/thermal_remover/apps.list` and `config.conf`)*.

---

## 📥 Installation

1. Download the latest `thermal.remover.v2.zip` from the [Releases](https://github.com/Mimo135/thermal-remover/releases) page.
2. Open **KernelSU Next** (or Magisk) and go to the **Modules** tab.
3. Tap **Install**, select `thermal.remover.v2.zip`, and **Reboot**.
4. Wait ~20 seconds after unlocking, reopen **Modules**, and tap **Open** on the module card to launch the **Thermal Control WebUI** and select your apps.

---

## ✅ Verification

Run this in a root terminal (Termux / ADB) to verify the daemon, active mode, Mali GPU link, and both mounted vendor thermal configs:

```sh
su -c 'cat /data/adb/thermal_remover/status.txt && echo "---" && ls -l /vendor/etc/thermal_info_config*.json'
```

You should see:
* `MODE=COOL` on the home screen (switching automatically to `MODE=PERF` while a toggled app is open)
* A linked `GPU_NODE` (e.g. `/sys/devices/platform/1c500000.mali/scaling_min_freq`)
* Both `thermal_info_config.json` and `thermal_info_config_charge.json` mounted with matching sizes

---

## 🛠️ Credits

* **Built by:** [@Mimo135](https://github.com/Mimo135)
* **Based on:** Custom Tensor G1 (`thermal_info_config.json` + `thermal_info_config_charge.json`) tuning, dynamic TMU/Mali sysfs control, and KernelSU WebUI.
