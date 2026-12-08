#!/usr/bin/env bash
# Starts the server when the Thallium configpack is installed (works from any folder). The normal
# server_start.sh can't start it: Thallium needs Java 21+ and its own launcher jar, which this script
# extracts from the Thallium Relauncher in mods/ on every start.
# Uses the 'java' on your PATH, or the one in JAVA, e.g. JAVA=/usr/lib/jvm/java-21-openjdk-amd64/bin/java
# Adjust -Xms/-Xmx to whatever RAM you actually want to give it. Default 6 GB
set -e

# the server runs in the parent folder (where mods/, config/ and the forge jar are)
cd "$(dirname "$0")/.."

JAVA="${JAVA:-java}"
FORGE_VERSION="1.12.2-14.23.5.2860"

java_major=$("$JAVA" -XshowSettings:properties -version 2>&1 | sed -n 's/^ *java.specification.version = //p' | sed 's/^1\.//')
if [ -z "$java_major" ] || [ "$java_major" -lt 21 ]; then
  echo "Thallium needs Java 21 or newer, '$JAVA' is Java ${java_major:-unknown}. Set JAVA to a Java 21+ java binary."
  exit 1
fi

if [ ! -f "forge-${FORGE_VERSION}.jar" ] || [ ! -f minecraft_server.1.12.2.jar ]; then
  echo "Forge server not installed yet, run parasited_server/server_install.py once first."
  exit 1
fi

relauncher=$(ls mods/*thalliumrelauncher*.jar 2>/dev/null | head -n 1)
if [ -z "$relauncher" ]; then
  echo "No Thallium Relauncher in mods/, use parasited_server/server_start.sh instead."
  exit 1
fi

# Voxtavium replaces OptiFine and is client-only, it crashes servers
for f in mods/voxtavium*.jar; do
  [ -e "$f" ] && mv "$f" "$f.disabled" && echo "Disabled client-only $f"
done

python3 - "$relauncher" <<'EOF'
import sys, zipfile
with zipfile.ZipFile(sys.argv[1]) as z, open("thallium-server.jar", "wb") as out:
    out.write(z.read("me/eigenraven/lwjgl3ify/relauncher/forgePatches.zip"))
EOF

exec "$JAVA" \
  -Dforge.logging.console.level=info \
  -Xms6G -Xmx6G \
  -Dfile.encoding=UTF-8 \
  -Djava.system.class.loader=com.gtnewhorizons.retrofuturabootstrap.RfbSystemClassLoader \
  --add-opens java.base/java.io=ALL-UNNAMED \
  --add-opens java.base/java.lang.invoke=ALL-UNNAMED \
  --add-opens java.base/java.lang.ref=ALL-UNNAMED \
  --add-opens java.base/java.lang.reflect=ALL-UNNAMED \
  --add-opens java.base/java.lang=ALL-UNNAMED \
  --add-opens java.base/java.net.spi=ALL-UNNAMED \
  --add-opens java.base/java.net=ALL-UNNAMED \
  --add-opens java.base/java.nio.channels=ALL-UNNAMED \
  --add-opens java.base/java.nio.charset=ALL-UNNAMED \
  --add-opens java.base/java.nio.file=ALL-UNNAMED \
  --add-opens java.base/java.nio=ALL-UNNAMED \
  --add-opens java.base/java.text=ALL-UNNAMED \
  --add-opens java.base/java.time.chrono=ALL-UNNAMED \
  --add-opens java.base/java.time.format=ALL-UNNAMED \
  --add-opens java.base/java.time.temporal=ALL-UNNAMED \
  --add-opens java.base/java.time.zone=ALL-UNNAMED \
  --add-opens java.base/java.time=ALL-UNNAMED \
  --add-opens java.base/java.util.concurrent.atomic=ALL-UNNAMED \
  --add-opens java.base/java.util.concurrent.locks=ALL-UNNAMED \
  --add-opens java.base/java.util.jar=ALL-UNNAMED \
  --add-opens java.base/java.util.zip=ALL-UNNAMED \
  --add-opens java.base/java.util=ALL-UNNAMED \
  --add-opens java.base/jdk.internal.loader=ALL-UNNAMED \
  --add-opens java.base/jdk.internal.misc=ALL-UNNAMED \
  --add-opens java.base/jdk.internal.ref=ALL-UNNAMED \
  --add-opens java.base/jdk.internal.reflect=ALL-UNNAMED \
  --add-opens java.base/sun.nio.ch=ALL-UNNAMED \
  --add-opens java.desktop/com.sun.imageio.plugins.png=ALL-UNNAMED \
  --add-opens java.desktop/sun.awt.image=ALL-UNNAMED \
  --add-opens java.desktop/sun.awt=ALL-UNNAMED \
  --add-opens java.sql.rowset/javax.sql.rowset.serial=ALL-UNNAMED \
  --add-opens jdk.dynalink/jdk.dynalink.beans=ALL-UNNAMED \
  --add-opens jdk.naming.dns/com.sun.jndi.dns=ALL-UNNAMED,java.naming \
  -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 \
  -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch \
  -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M \
  -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 \
  -XX:InitiatingHeapOccupancyPercent=15 -XX:G1MixedGCLiveThresholdPercent=90 \
  -XX:G1RSetUpdatingPauseTimePercent=5 -XX:SurvivorRatio=32 \
  -XX:+PerfDisableSharedMem -XX:MaxTenuringThreshold=1 \
  -jar thallium-server.jar nogui
