# HamsterOS build + run on macOS (Apple Silicon / Intel) via NASM + mtools + QEMU
#
# Targets:
#   make            -> assemble sources and build build/hamsteros.img (1.44MB FAT12 floppy)
#   make run        -> boot the image in QEMU (graphical window)
#   make run-serial -> boot with serial console mirrored to the terminal
#   make screenshot -> boot headless and dump a PNG of the screen (for verification)
#   make clean      -> remove build artifacts
#
# Requires: nasm, mtools, qemu  (brew install nasm mtools qemu)

BUILD   := build
SRC     := src
IMG     := $(BUILD)/hamsteros.img
BOOT    := $(BUILD)/boot.bin
KERNEL  := $(BUILD)/kernel.bin

# mtools: operate on a bare image with no drive letter config, don't nag about it
export MTOOLS_SKIP_CHECK := 1

.PHONY: all run run-fullscreen run-serial screenshot clean

# HamsterOS renders at 640x480 (VGA mode 12h). zoom-to-fit scales it up so it
# isn't a tiny box on a Retina display; drag the window bigger or go fullscreen.
QEMU_DISPLAY := -display cocoa,zoom-to-fit=on

all: $(IMG)

$(BUILD):
	mkdir -p $(BUILD)

# Boot sector: flat 512-byte binary containing the FAT12 BPB + loader
$(BOOT): $(SRC)/boot.asm | $(BUILD)
	nasm -f bin $< -o $@

# Kernel: flat 16-bit binary, loaded off the floppy by the boot sector as KERNEL.BIN
$(KERNEL): $(SRC)/kernel.asm | $(BUILD)
	nasm -f bin $< -o $@

# Assemble a 1.44MB FAT12 floppy image:
#   1. mformat lays down a valid FAT12 filesystem + BPB
#   2. mcopy drops the kernel in as KERNEL.BIN (the name boot.asm searches for)
#   3. dd overwrites sector 0 with our boot sector (its BPB matches 1.44MB geometry)
$(IMG): $(BOOT) $(KERNEL) | $(BUILD)
	dd if=/dev/zero of=$(IMG) bs=512 count=2880 2>/dev/null
	mformat -i $(IMG) -f 1440 ::
	mcopy -i $(IMG) $(KERNEL) ::/KERNEL.BIN
	dd if=$(BOOT) of=$(IMG) bs=512 count=1 conv=notrunc 2>/dev/null
	@echo "Built $(IMG)"

run: $(IMG)
	qemu-system-i386 -drive file=$(IMG),format=raw,if=floppy -boot a $(QEMU_DISPLAY)

run-fullscreen: $(IMG)
	qemu-system-i386 -drive file=$(IMG),format=raw,if=floppy -boot a $(QEMU_DISPLAY) -full-screen

run-serial: $(IMG)
	qemu-system-i386 -drive file=$(IMG),format=raw,if=floppy -boot a $(QEMU_DISPLAY) -serial stdio

# Headless boot that captures a PNG of the screen, for automated verification.
screenshot: $(IMG)
	bash scripts/screenshot.sh $(IMG) $(BUILD)/hamsteros.png

clean:
	rm -f $(BOOT) $(KERNEL) $(IMG) $(BUILD)/*.ppm $(BUILD)/*.png
