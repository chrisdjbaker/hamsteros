# HamsterOS on macOS

Run the original 2003 **HamsterOS** — a tiny 16-bit x86 real-mode hobby OS that boots off a FAT12
floppy — on a modern Mac (Apple Silicon M4 or Intel), entirely **inside macOS via emulation**.

> Your Mac can't run this natively: it's 16-bit x86 real mode and needs a PC BIOS. QEMU emulates a
> whole PC as an ordinary macOS app. The "floppy" is just the file `build/hamsteros.img` — **no
> physical disk, and your Mac never reboots.**

![HamsterOS booted in QEMU](docs/hamsteros.png)

## Quick start

```sh
# 1. one-time: install the host toolchain
brew install nasm mtools qemu

# 2. build the floppy image and boot it
make            # -> build/hamsteros.img
make run        # opens a QEMU window running HamsterOS
```

You'll land at the `[Eek?]` shell. Try `ver`, `help`, `list`, `snet send hi`, `restart`.
To quit QEMU: close the window, or press **Ctrl-A** then **X** in the terminal (serial mode), or use
the QEMU menu.

## Make targets

| Command | What it does |
|---|---|
| `make` | Assemble `src/*.asm` and build `build/hamsteros.img` (1.44MB FAT12 floppy) |
| `make run` | Boot the image in a QEMU window |
| `make run-serial` | Boot with the serial console mirrored to your terminal |
| `make screenshot` | Boot headless and save `build/hamsteros.png` (used to verify it boots) |
| `make clean` | Remove build artifacts |

## What's here

- `src/` — the OS source, checked out from this repo's original CVS/RCS history:
  - `boot.asm` — the FAT12 boot sector (loads `KERNEL.BIN`)
  - `kernel.asm` — the kernel: VGA graphics, the hamster, an `int 0x21` syscall, and a small shell
  - `hamos.asm` — an outdated single-file precursor (reference only)
- `hamsteros/`, `CVSROOT/` — the original CVS repository (upstream history; left untouched)
- `Makefile`, `scripts/screenshot.sh` — the macOS build/run harness (the new part)
- `AICODE/`, `steps/`, `logs/`, `log.md` — engineering process files (see `AICODE/README.md`)

## Other ways to run it

Same `hamsteros.img` also boots in **UTM** (a native Apple-Silicon GUI VM app — nice for
click-to-launch) or **Bochs** (has a good low-level debugger). QEMU is the default here because it's
scriptable and easy to verify. See `steps/plan.md` Phase 2 for optional extras.

## Credits

HamsterOS © 2003 "Geek Productions Ltd." — Michael Sheldon (assembly) & Mikael Nordfelth (web).
The macOS harness in this repo just lets their OS run again.
