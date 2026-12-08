@echo off
rem Starts the server when the Thallium configpack is installed (works from any folder). The normal
rem start can't start it: Thallium needs Java 21+ and its own launcher jar, which this script
rem extracts from the Thallium Relauncher in mods\ on every start.
rem Uses the 'java' on your PATH, or the one in JAVA, e.g. set "JAVA=C:\Program Files\Java\jdk-21\bin\java.exe"
rem Adjust -Xms/-Xmx to whatever RAM you actually want to give it. Default 6 GB
setlocal

rem the server runs in the parent folder (where mods\, config\ and the forge jar are)
cd /d "%~dp0.."

if not defined JAVA set "JAVA=java"
set "FORGE_VERSION=1.12.2-14.23.5.2860"

set "JAVA_MAJOR="
"%JAVA%" -XshowSettings:properties -version 2> "%TEMP%\thallium_java_version.txt"
for /f "tokens=2 delims==" %%v in ('findstr /c:"java.specification.version" "%TEMP%\thallium_java_version.txt"') do set "JAVA_MAJOR=%%v"
del "%TEMP%\thallium_java_version.txt" 2> nul
if defined JAVA_MAJOR set "JAVA_MAJOR=%JAVA_MAJOR: =%"
if not defined JAVA_MAJOR goto :oldjava
if "%JAVA_MAJOR:~0,2%"=="1." goto :oldjava
if %JAVA_MAJOR% LSS 21 goto :oldjava

if not exist "forge-%FORGE_VERSION%.jar" goto :noforge
if not exist "minecraft_server.1.12.2.jar" goto :noforge

set "RELAUNCHER="
for %%f in (mods\*thalliumrelauncher*.jar) do set "RELAUNCHER=%%~ff"
if not defined RELAUNCHER (
  echo No Thallium Relauncher in mods\, start the server the normal way instead.
  goto :end
)

rem Voxtavium replaces OptiFine and is client-only, it crashes servers
for %%f in (mods\voxtavium*.jar) do (
  ren "%%f" "%%~nxf.disabled"
  echo Disabled client-only %%f
)

del thallium-server.jar 2> nul
powershell -NoProfile -Command "Add-Type -AssemblyName System.IO.Compression.FileSystem; $z = [IO.Compression.ZipFile]::OpenRead($env:RELAUNCHER); try { [IO.Compression.ZipFileExtensions]::ExtractToFile($z.GetEntry('me/eigenraven/lwjgl3ify/relauncher/forgePatches.zip'), (Join-Path (Get-Location) 'thallium-server.jar'), $true) } finally { $z.Dispose() }"
if not exist thallium-server.jar (
  echo Could not extract the Thallium launcher jar from %RELAUNCHER%
  goto :end
)

"%JAVA%" ^
  -Dforge.logging.console.level=info ^
  -Xms6G -Xmx6G ^
  -Dfile.encoding=UTF-8 ^
  -Djava.system.class.loader=com.gtnewhorizons.retrofuturabootstrap.RfbSystemClassLoader ^
  --add-opens java.base/java.io=ALL-UNNAMED ^
  --add-opens java.base/java.lang.invoke=ALL-UNNAMED ^
  --add-opens java.base/java.lang.ref=ALL-UNNAMED ^
  --add-opens java.base/java.lang.reflect=ALL-UNNAMED ^
  --add-opens java.base/java.lang=ALL-UNNAMED ^
  --add-opens java.base/java.net.spi=ALL-UNNAMED ^
  --add-opens java.base/java.net=ALL-UNNAMED ^
  --add-opens java.base/java.nio.channels=ALL-UNNAMED ^
  --add-opens java.base/java.nio.charset=ALL-UNNAMED ^
  --add-opens java.base/java.nio.file=ALL-UNNAMED ^
  --add-opens java.base/java.nio=ALL-UNNAMED ^
  --add-opens java.base/java.text=ALL-UNNAMED ^
  --add-opens java.base/java.time.chrono=ALL-UNNAMED ^
  --add-opens java.base/java.time.format=ALL-UNNAMED ^
  --add-opens java.base/java.time.temporal=ALL-UNNAMED ^
  --add-opens java.base/java.time.zone=ALL-UNNAMED ^
  --add-opens java.base/java.time=ALL-UNNAMED ^
  --add-opens java.base/java.util.concurrent.atomic=ALL-UNNAMED ^
  --add-opens java.base/java.util.concurrent.locks=ALL-UNNAMED ^
  --add-opens java.base/java.util.jar=ALL-UNNAMED ^
  --add-opens java.base/java.util.zip=ALL-UNNAMED ^
  --add-opens java.base/java.util=ALL-UNNAMED ^
  --add-opens java.base/jdk.internal.loader=ALL-UNNAMED ^
  --add-opens java.base/jdk.internal.misc=ALL-UNNAMED ^
  --add-opens java.base/jdk.internal.ref=ALL-UNNAMED ^
  --add-opens java.base/jdk.internal.reflect=ALL-UNNAMED ^
  --add-opens java.base/sun.nio.ch=ALL-UNNAMED ^
  --add-opens java.desktop/com.sun.imageio.plugins.png=ALL-UNNAMED ^
  --add-opens java.desktop/sun.awt.image=ALL-UNNAMED ^
  --add-opens java.desktop/sun.awt=ALL-UNNAMED ^
  --add-opens java.sql.rowset/javax.sql.rowset.serial=ALL-UNNAMED ^
  --add-opens jdk.dynalink/jdk.dynalink.beans=ALL-UNNAMED ^
  --add-opens jdk.naming.dns/com.sun.jndi.dns=ALL-UNNAMED,java.naming ^
  -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 ^
  -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch ^
  -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M ^
  -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 ^
  -XX:InitiatingHeapOccupancyPercent=15 -XX:G1MixedGCLiveThresholdPercent=90 ^
  -XX:G1RSetUpdatingPauseTimePercent=5 -XX:SurvivorRatio=32 ^
  -XX:+PerfDisableSharedMem -XX:MaxTenuringThreshold=1 ^
  -jar thallium-server.jar nogui
goto :end

:oldjava
echo Thallium needs Java 21 or newer, '%JAVA%' is Java %JAVA_MAJOR%. Set JAVA to a Java 21+ java.exe.
goto :end

:noforge
echo Forge server not installed yet, run parasited_server\server_install.py once first.

:end
pause
