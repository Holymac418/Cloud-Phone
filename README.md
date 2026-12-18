# Cloud Phone 📱☁️

A free Android 11 phone that runs in **GitHub Codespaces** and shows up in your browser (or the Cloud Phone app) through noVNC — like [PC-Free](https://github.com/Holymac418/PC-Free), but Android instead of Windows.

It uses [budtmo/docker-android](https://github.com/budtmo/docker-android) (`emulator_11.0`, x86_64 with ARM app translation) accelerated by KVM inside the codespace.

## Start it

1. Open this repo → green **Code** button → **Codespaces** tab → **Create codespace on main** (it asks for a **4-core** machine).
2. Wait for the codespace to open. The first start downloads the Android image (a few GB), so give it 5–10 minutes. Later starts take about 1–2 minutes.
3. Open the **PORTS** tab, find port **6080 – Android screen**, and click the 🌐 globe. Add `?autoconnect=true&resize=scale` to the end of the link if it doesn't connect by itself.
4. Copy that link into the **Cloud Phone** app (Settings → noVNC URL) to use it full screen on your phone.

Check if Android finished booting (in the codespace terminal):
```bash
docker exec android cat device_status
```

Restart Android by hand:
```bash
bash .devcontainer/start-android.sh
```

## Stop it (saves your free hours!)
github.com/codespaces → `...` next to the codespace → **Stop codespace**. Your Android apps and data stay saved until you delete the codespace. Codespaces also stop on their own after 30 minutes idle by default.

## Limits (GitHub Free plan)
- **120 core-hours per month** of compute, so about **30 hours/month on this 4-core machine** (or 60 hours on 2-core).
- **15 GB-month of storage.** The Android image is large, so delete the codespace when you're done with it for a while.
- When you hit the limit, codespaces are blocked until next month (no charge unless you add a payment method).
- No Google Play Store in this image; install apps by APK (`adb install` from the terminal).
- No audio, no camera, no GPU; games run slow. Apps that need Play Services or block emulators may not work.
- The port is **private**: only you, signed in to GitHub, can open it. Don't make it public — anyone with the link could control your phone.

## License
MIT. Android emulator image by budtmo/docker-android.
