# Sleek Charm — Build Guide and Firmware Plan

## Design
Phantom Violet AMOLED-style UI: true black background, violet-black glass surfaces, violet accent, pink micro only for cheek/recording/unread/slider tip/tamagotchi heart. Darker, clean, eye-pleasing.

Cali avatar: marshmallow model, low taper fade, gold Jesus piece, Cadillac-emblem shoes, sleek edge-glow Nothing earbuds. Sprite states: idle, blink, sleep, listening, thinking, talking, happy, low-battery droop, camera pose, fingerprint wink, tamagotchi reactions.

Screens: avatar home, clock/AOD, conversation history, notifications, camera, tamagotchi, status/power, settings/privacy.

## Firmware phases
0. Audit exact board SKU/schematic, pin map, power, flashing from Pixel.
1. Charm core: LVGL Phantom Violet shell, avatar, clock/AOD, tamagotchi, IMU gestures, haptics, battery saver.
2. Phone link: Gadgetbridge notifications first, custom Sleek companion for history/time/voice/photos/settings.
3. Voice + camera: push-to-talk, local commands, camera capture to SD, ask-about-photo queue.
4. Fingerprint + lock: R503 enroll/unlock, PIN fallback, encrypted keys, privacy toggles.
5. Cellular + GPS puck: SIM7600 or donor-watch 4G, tether ladder, offline queue, GPS cache, power mutex.
6. Polish: OTA rollback, ESP Web Tools page, avatar packs, case/carrier PCB.

## Voice, history, notifications, offline
- Voice handoff: hold button or wake word, record 16kHz, send via BLE/Wi-Fi/cellular to Muse Gadget SDK or phone companion, captions + speaker TTS where enabled.
- History: custom UI syncing last messages from phone/VM, cached on SD/flash, offline readable.
- Notifications: Android companion NotificationListenerService or Gadgetbridge Bangle protocol. Charm official deliberately lacks phone notifications; Sleek can add them.
- Offline cache: queued voice notes, photos, GPS points, dismissals, tamagotchi events. Sync BLE > Wi-Fi > cellular.
- Tether ladder: BLE companion > phone hotspot > home Wi-Fi > cellular > offline queue.

## Flashing
- Easiest: Muse Gadget Web Flasher in desktop Chrome/Edge, select Waveshare ESP32-S3-Touch-AMOLED-1.75C, paste SDK token, Connect & install.
- Source: ESP-IDF v6.0.3, clone https://github.com/facebookincubator/muse-gadget-sdk, build s3 profile, flash.
- Android: AndroidEspTools USB-OTG. Termux: Termux-ESP-Flasher or TCPUART bridge; stock Termux serial is limited.
- Keep workspace copies of firmware/source. Never phone-only.

## Risks
- Pin contention camera+modem+fingerprint on finished AMOLED board.
- Brownout from cellular 2A peaks + camera + Wi-Fi.
- Heat in sealed case, antenna detuning in metal case.
- Carrier IMEI/APN/band acceptance, SIM cost.
- Fingerprint convenience-grade, token/key extraction if not encrypted.
- LiPo safety, swelling, charge current.
- SDK as-is, token revocable, no feature parity promise.

## First steps
1. Pick route: Android watch donor max ($281.53) vs Waveshare clean max-ish ($88.58-$174.48).
2. If donor: verify US LTE bands, exact SKU, battery, Android version, shipping to your city.
3. If Waveshare: order exact 1.75C with battery, USB-C data cable, strap.
4. Get SDK token, flash web flasher, pair in Muse app, test voice/avatar.
5. Build Sleek UI/avatar/history/tamagotchi in source firmware.
6. Add camera/fingerprint/GPS/haptics puck and phone companion.
