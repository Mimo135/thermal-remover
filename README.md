# Pixel 6a Sustained Performance Mod
A KernelSU/Magisk module designed to unlock the true potential of the Google Tensor (G1) chip by raising the thermal throttling thresholds. This mod prevents the aggressive downclocking (throttling) that occurs during heavy workloads, gaming, or benchmarking.

# 🚀 Why use this?
The stock Pixel 6a thermal configuration is extremely conservative, often throttling CPU/GPU speeds when temperatures are still well within safe operating limits. This module raises those thresholds to 55°C+, allowing for significantly longer periods of sustained peak performance.

# ⚠️ Important Warnings
Heat: Your phone will get physically warmer to the touch. This is expected—you are forcing the hardware to work harder for longer.

Safety: Use this at your own risk. While the mod remains within the safe operating limits of the silicon, consistent high heat can impact battery longevity over time.

Recommendation: For the best experience, use an external phone cooler (semiconductor/Peltier) when playing demanding games or running long benchmarks.

# 📋 Compatibility
device: Google Pixel 6a (bluejay)

Root Required: KernelSU (recommended) or Magisk.

# 📥 Installation
Download the latest thermal_unlock.zip from the Releases page.

Open the KernelSU or Magisk app.

Go to the Modules tab.

Tap Install and select the .zip file.

Reboot your device.

# ✅ Verification
To ensure the module is active and the system is reading your custom thresholds, run the following command in your terminal (ADB or Terminal Emulator):

>Bash
su -c "cat /vendor/etc/thermal_info_config.json | grep '55.0'"
If you see multiple lines returned containing 55.0, the module is successfully mounted and active.

# 🛠️ Credits
Built by: @[Mimo135]

Based on: Custom thermal_info_config.json tuning for Tensor G1.
