# Sleek Charm — Max Capability Research

Cali direction Dec 26, 2026: do as much as the $299 Muse Charm can. Max capability, not budget toy.

## Official Muse Charm target
- $299, 2-inch OLED 466x466 touchscreen, 5MP front + 9MP rear cameras, microphones, speaker, fingerprint button, Verizon 5G RedCap with 12 months included, Wi-Fi 6, Bluetooth 6.0, GPS reported, 4GB RAM/64GB storage reported, up to 24h battery, 53.6 x 53.4 x 21.9 mm, 72g.
- Sources: https://www.meta.com/blog/meet-muse-charm-the-first-device-made-for-your-muse/ ; https://thedripwire.com/devices/muse-charm/ ; https://agenticdevices.org/devices/muse-charm/

## Muse Gadgets SDK
- Open-source SDK: https://github.com/facebookincubator/muse-gadget-sdk
- Web flasher: https://meta.github.io/muse-gadget-sdk/
- Token terms: https://gadgets.muse.ai/sdk-terms
- Exact $50 clone board: Waveshare ESP32-S3-Touch-AMOLED-1.75C. Final C matters.
- Board: ESP32-S3R8, 8MB PSRAM, 32MB flash, round 1.75-inch 466x466 AMOLED touch, dual mics, speaker, QMI8658 IMU, RTC, AXP2101 PMIC, 2.4GHz Wi-Fi/BLE, optional 3.7V battery.
- Pairing: Muse app Settings > Devices > Developer mode > Add Device > MuseGadget-XXXXXX > confirm on device > 2.4GHz Wi-Fi.
- Limits: token personal/non-commercial, own account, as-is, revocable, no manufacturer verification, MITM risk on untrusted networks, dev signing key, no Secure Boot.
- Stock voice: hold button voice note, captions by default. Realtime voice and wake word are experimental source-build options, not web flasher.
- History stock: latest reply only, RAM, clears reboot. Full history requires custom firmware UI.
- Camera: none on 1.75C. Other SDK boards support camera.capture. Phone bridge can add shutter/preview.
- Cellular/GPS/fingerprint/haptics: none stock on 1.75C. Add-on hardware + custom firmware/bridge required.
- IMU: onboard, motion gestures/rotation/lift-to-wake opt-in.
- Offline: capture-and-defer only. No on-device Muse model.
- Phone tether: BLE gadget profile exists; custom Android companion closes camera/GPS/notifications/cellular/earbud gaps.

## Architecture verdict
1. Closest capability/size: Android 4G watch-phone donor core + ESP32 co-processor for fingerprint/haptics.
2. Closest clean buildable Sleek Charm: Waveshare 1.75C face + camera/fingerprint/GPS/haptics puck + phone companion bridge.
3. Max Linux brain: Radxa Zero 3W / Pi Zero 2W, but pocket brick, poor sleep/battery.
4. ESP32-P4+C6: max camera/display, too big for keychain, desk dock/brain.
5. SIM8200 5G: reject. Cost, power, heat, six antennas, off-production listings.

## Honest gaps vs official Charm
- No integrated Verizon 5G RedCap year, no 5G parity in keychain size.
- No dual 5/9MP integrated camera pipeline on ESP32 build; donor watch gets dual cameras but old Android and carrier-band risk.
- Fingerprint is convenience lock, not secure enclave/attestation.
- No IP54 polish, 2000-nit OLED, or Meta integrated service guarantee.
- DIY wins: custom Cali avatar/UI, tamagotchi, history UI, wake word, motion reactions, repairability, offline cache design, phone bridge control.
