# Resurrected Remix installation guide

**Google Pixel 8 Pro (`husky`) · Android 17 · `rr-17.0`**  
**Author** — Jrcable2

Use a **clean install** when switching from another ROM or Android version, or when the release notes require it. For a compatible update from an earlier Resurrected Remix Android 17 build, follow [Update without wiping data](#update-without-wiping-data).

> [!WARNING]
> A clean install erases apps, accounts and files in internal storage. Unlocking the bootloader also wipes the phone. Back up your data to a computer or cloud storage before you begin, even for an update.

## Before you begin

- Confirm that your phone is the Pixel 8 Pro (`husky`). The Pixel 8 uses a different build.
- Use an unlocked bootloader and the Google firmware required by the RR release.
- Install [Android SDK Platform-Tools](https://developer.android.com/tools/releases/platform-tools) on your computer. Use a reliable USB cable.
- Download the Husky ROM ZIP. For a clean install, get the four images below from the same release. Keep the ZIP intact and open a terminal in the folder containing the files.
- These builds include Google apps. Skip separate GApps packages.

## Clean install

1. Power off the phone, then hold **Volume Down + Power** to enter Fastboot Mode.
2. Connect the phone and check the device from your computer.

   ```sh
   fastboot devices
   fastboot getvar product
   ```

   Continue only if one device is connected and the product is `husky`.

3. Flash the matching images. Stop if any command fails.

   ```sh
   fastboot flash boot boot.img
   fastboot flash dtbo dtbo.img
   fastboot flash vendor_boot vendor_boot.img
   fastboot flash vendor_kernel_boot vendor_kernel_boot.img
   fastboot reboot recovery
   ```

4. [Sideload the ROM](#sideload-the-rom) and wait for recovery to confirm that installation succeeded.
5. Return to the recovery menu. Select **Factory reset → Format data/factory reset** and confirm the wipe.
6. Select **Reboot system now**.

## Update without wiping data

1. Back up your data and confirm that the release supports an in-place update from your installed build.
2. Boot into recovery. With USB debugging enabled and your computer authorized, run `adb reboot recovery`. Otherwise, enter Fastboot Mode and select **Recovery Mode** with the volume and power buttons.
3. [Sideload the ROM](#sideload-the-rom).
4. Once recovery confirms success, select **Reboot system now**. Skip the factory reset to keep your data.

## Sideload the ROM

1. In recovery, select **Apply update → Apply from ADB**.
2. On your computer, replace `RR-husky.zip` with the downloaded ZIP filename and run the following command.

   ```sh
   adb sideload "RR-husky.zip"
   ```

3. Check the result on the phone. If recovery reports an error, stop and record the message before wiping or rebooting. On success, return to the remaining steps for your installation method.
