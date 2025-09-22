

---

### 1. List All Available Emulators (AVDs)

```bash
emulator -list-avds
```

This shows the names of all installed emulators (e.g. `Pixel_5_API_34`).

---

### 2. List Running Devices & Find Offline Ones

```bash
adb devices
```

Example output:

```
List of devices attached
emulator-5554   device
emulator-5556   offline
```

Here, `emulator-5556` is **offline**.

---

### 3. Kill an Offline Emulator

```bash
adb -s emulator-5556 emu kill
```

---

### 4. Start an Emulator by Name

```bash
emulator -avd <avd_name>
```

Example:

```bash
emulator -avd Pixel_5_API_34
```

---

### 5. Script: Auto-restart Offline Emulators

#### Linux/macOS (bash):

```bash
for dev in $(adb devices | grep offline | awk '{print $1}'); do
  adb -s $dev emu kill
done

for avd in $(emulator -list-avds); do
  emulator -avd $avd -netdelay none -netspeed full &
done
```

#### Windows (PowerShell):

```powershell
# Kill offline emulators
adb devices | ForEach-Object {
  if ($_ -match "offline") {
    $id = ($_ -split "\s+")[0]
    adb -s $id emu kill
  }
}

# Start all AVDs
emulator -list-avds | ForEach-Object {
  Start-Process emulator -ArgumentList "-avd $_ -netdelay none -netspeed full"
}
```

---

⚡ After running, check again:

```bash
adb devices
```

You should see them as **device**, not offline.

---

