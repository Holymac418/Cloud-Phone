#!/usr/bin/env bash
# Starts (or resumes) the Android 11 emulator with web access on port 6080.
set -u
IMAGE="budtmo/docker-android:emulator_11.0"
NAME="android"

if [ ! -e /dev/kvm ]; then
  echo "!! /dev/kvm is missing in this codespace. The emulator needs KVM. Try rebuilding the codespace on a 4-core machine."
  exit 0
fi
sudo chmod 666 /dev/kvm 2>/dev/null || true

# Wait for Docker to be ready
for i in $(seq 1 30); do docker info >/dev/null 2>&1 && break; sleep 2; done

if docker ps -a --format '{{.Names}}' | grep -qx "$NAME"; then
  echo ">> Resuming existing Android phone (your apps and data are kept)..."
  docker start "$NAME" >/dev/null
else
  echo ">> First start: downloading Android image (a few GB, takes a few minutes)..."
  docker pull "$IMAGE"
  docker run -d --name "$NAME" --privileged \
    --device /dev/kvm \
    -p 6080:6080 -p 5555:5555 \
    -e EMULATOR_DEVICE="Samsung Galaxy S10" \
    -e WEB_VNC=true \
    -e EMULATOR_ADDITIONAL_ARGS="-memory 4096 -cores 3" \
    "$IMAGE" >/dev/null
fi

echo ">> Android is booting. Open the PORTS tab -> port 6080 (globe icon)."
echo ">> Direct link: https://${CODESPACE_NAME:-<codespace>}-6080.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-app.github.dev}/?autoconnect=true&resize=scale"
echo ">> Boot status: docker exec $NAME cat device_status"
