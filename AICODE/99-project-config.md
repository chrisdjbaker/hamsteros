# 99-project-config.md
Project-specific configuration for HamsterOS. Data, not behavior — lowest authority in the load order.

---

## Project identity

- **Name:** HamsterOS
- **Description:** A tiny 16-bit real-mode x86 hobby operating system (2003) that boots off a FAT12 floppy, drawn with a hamster mascot and a small shell. This repo adds a macOS build+run toolchain so it runs under emulation on Apple Silicon/Intel Macs.
- **Repo:** local only (no remote configured yet)
- **Primary branch:** main
- **License:** unknown / original authors (Michael Sheldon, Mikael Nordfelth — "Geek Productions Ltd."). Treat as preserved legacy; do not relicense without the user.

---

## Stack

- **Language(s):** x86 assembly (NASM syntax), 16-bit real mode
- **Runtime(s):** emulated PC via QEMU (`qemu-system-i386`); the OS itself talks only to the PC BIOS + its own `int 0x21` handler
- **Package manager:** Homebrew (for host tools only)
- **Build tool:** `make` (see `Makefile`) driving `nasm` + `mtools` + `dd`
- **Assembler:** NASM (`nasm -f bin`)
- **Emulator:** QEMU 11.x (`qemu-system-i386`)
- **FS tooling:** mtools (`mformat`, `mcopy`) to build the FAT12 image
- **Test runner:** none (manual/visual verification via `scripts/screenshot.sh`)
- **Linter / formatter:** none

---

## Host toolchain (macOS)

Install once:

```
brew install nasm mtools qemu
```

- `nasm`  — assembles `src/*.asm` to flat binaries
- `mtools` — `mformat`/`mcopy` build the FAT12 floppy image without mounting it
- `qemu`  — `qemu-system-i386` emulates the PC that boots the image

---

## Repo layout

```
hamsteros/
├── AICODE/            # the framework
├── src/               # working source (checked out from the CVS/RCS history)
│   ├── boot.asm       # FAT12 boot sector: loads KERNEL.BIN, jumps to it
│   ├── kernel.asm     # the kernel (~5200 lines): VGA mode 12h, int 0x21 syscall, shell
│   └── hamos.asm      # OUTDATED single-file precursor (kept for reference only)
├── hamsteros/         # original CVS/RCS ,v files (upstream history — do not edit)
├── CVSROOT/           # legacy CVS admin dir (historical — do not edit)
├── scripts/
│   └── screenshot.sh  # headless QEMU boot + PNG capture (verification)
├── Makefile           # all / run / run-serial / screenshot / clean
├── build/             # gitignored: boot.bin, kernel.bin, hamsteros.img, *.png
├── steps/             # AICODE plan + markers
├── logs/              # AICODE captured output
└── log.md             # engineering log
```

---

## Build / run / verify

- **Build image:** `make` → `build/hamsteros.img` (1.44MB FAT12 floppy: boot sector + `KERNEL.BIN`)
- **Run (window):** `make run`  → opens a QEMU window booting HamsterOS
- **Run (serial in terminal):** `make run-serial`
- **Headless verify:** `make screenshot` → `build/hamsteros.png` (used to prove it boots)
- **Clean:** `make clean`

Build pipeline: `nasm` assembles `boot.asm`→`boot.bin` (512B) and `kernel.asm`→`kernel.bin`;
`mformat` lays down FAT12; `mcopy` adds `KERNEL.BIN`; `dd` overwrites sector 0 with `boot.bin`
(whose BPB matches standard 1.44MB geometry, so it stays consistent with the mformat filesystem).

---

## Conventions

- **Source of truth for OS code:** `src/*.asm`. The `hamsteros/*.asm,v` RCS files are the original
  upstream history; `src/` was checked out from their latest revisions (1.4-era, 2003).
- **Assembly style:** NASM, lowercase mnemonics, `_snake_case:` labels, DOS-style `int 0x21`
  syscalls with a sub-service selector in `al`. Some routine bodies use labels without colons
  (NASM warns `label-orphan`; harmless — leave as-is to preserve original code).
- **Don't "modernize" the OS** (e.g. protected mode, 32/64-bit) unless the user asks — the goal is
  to *run the original*, not rewrite it.

---

## Constraints specific to this project

- The M4 (and all modern Macs) cannot run this natively: it's 16-bit x86 real mode needing a PC BIOS.
  It runs **only under emulation** (QEMU). "Floppy" = the `hamsteros.img` file; no physical media,
  no rebooting the Mac.
- The BPB in `boot.asm` is hard-coded to 1.44MB floppy geometry (2880 sectors, 2 FATs, 9 sec/FAT,
  224 root entries, 18 sec/track, 2 heads). If the image geometry ever changes, `boot.asm`'s BPB
  must change to match or the loader won't find `KERNEL.BIN`.
- After `dd` overwrites sector 0, `mdir`/`mtools` may report "non DOS media" — cosmetic; QEMU still
  boots it. Verify with `make screenshot`, not mtools.

---

## Decisions log

- 2026-07-03: Chose QEMU over UTM/Bochs for running on the M4 — scriptable, headless-verifiable,
  single `brew install`. UTM (GUI) and Bochs (debugger) remain viable alternatives on the same image.
- 2026-07-03: Kept the original OS code byte-for-byte from the RCS history; added only a macOS
  build/run harness around it. No changes to `boot.asm`/`kernel.asm`.

---

## Out of scope

- Rewriting HamsterOS for protected/long mode or modern hardware
- A real bootable USB/CD (emulation only, per the user's request to run it inside macOS)
- Networking beyond the OS's existing COM1 "serialnet" toy (QEMU serial can be wired later if wanted)
