# Custom 48-Key Flush-Bezel Mechanical Keyboard (STM32F072CBT6, 267x76.6mm)

## Build & Flash (USB-DFU, No ST-Link Needed)
1. Copy `custom_48` into `qmk_firmware/keyboards/`.
2. Compile & flash via native STM32 USB-DFU:
   ```bash
   qmk compile -kb custom_48 -km default
   qmk flash -kb custom_48 -km default
   ```
3. Enter DFU bootloader:
   - **First flash**: Hold `SW_BOOT` (`SW49` on back), press & release `SW_RST` (`SW48`), release `SW_BOOT`.
   - **Subsequent flashes**: Hold `Fn` (or hold `SpaceL`) and press `\` (`QK_BOOT`).
