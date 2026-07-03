# HamsterOS on macOS — Project plan

**Goal:** Run the original 2003 HamsterOS (16-bit x86 real-mode floppy OS) on an Apple Silicon (M4)
Mac, inside macOS, via emulation — no physical floppy, no rebooting the machine. Preserve the OS
code as-is; add only a host build/run harness.

Source of truth for the OS: `src/*.asm` (checked out from the CVS/RCS history in `hamsteros/*.asm,v`).

---

## Phase 1 — Get it building and booting on macOS

### 1.1 — Recover source + set up toolchain  ✅ done
**Goal:** original OS source is in `src/`; host has NASM + mtools + QEMU.
**Files:** `src/boot.asm`, `src/kernel.asm`, `src/hamos.asm`
**Verification:** `nasm -f bin` assembles boot.asm (512B, ends `55AA`) and kernel.asm without error.
**Notes:** Installed RCS to check out the `,v` files. `hamos.asm` is an outdated precursor, kept for
reference only.

### 1.2 — Build a bootable FAT12 floppy image  ✅ done
**Goal:** `make` produces `build/hamsteros.img`, a 1.44MB FAT12 floppy holding the boot sector +
`KERNEL.BIN`.
**Files:** `Makefile`
**Verification:** image is 1.44MB, sector 0 ends in `55AA`, OEM/BPB matches the boot sector.
**Notes:** `mformat` FAT12 → `mcopy KERNEL.BIN` → `dd` boot sector over sector 0. boot.asm's BPB
matches 1.44MB geometry so the filesystem stays consistent.

### 1.3 — Boot in QEMU and verify visually  ✅ done
**Goal:** HamsterOS actually boots and reaches its shell prompt under QEMU on the M4.
**Files:** `scripts/screenshot.sh`, `Makefile` (`run`, `run-serial`, `screenshot`)
**Verification:** `make screenshot` → `build/hamsteros.png` shows HamsterOS 0.03, the hamster, the
banner, and the `[Eek?]` prompt. Confirmed.

### 1.4 — Document + commit the harness  ✅ done
**Goal:** config, log, plan, README written; everything committed to git `main`.
**Files:** `AICODE/99-project-config.md`, `log.md`, `steps/plan.md`, `README.md`, `.gitignore`
**Verification:** `git status` clean after commit; `git log` shows the bootstrap commit.

---

## Phase 2 — Optional polish (only if the user wants it)

### 2.1 — Prove keyboard interaction under automation
**Goal:** drive the shell (type `help`, `ver`, `list`) headlessly and screenshot the output, so we
can regression-test commands, not just the boot screen.
**Verification:** a script sends keystrokes via the QEMU monitor `sendkey` and captures the result.

### 2.2 — UTM import notes (nice GUI VM)
**Goal:** one-page steps to load `hamsteros.img` into UTM for a click-to-launch VM on the M4.
**Verification:** documented + user confirms it opens.

### 2.3 — Wire QEMU serial to the "serialnet" toy
**Goal:** connect the OS's COM1 `serialnet`/`snet send` to a host pipe so its serial output is
visible/loopbackable.
**Verification:** `snet send <msg>` shows up on the host serial console.

### 2.4 — Configure a git remote and push  ✅ done
**Goal:** back the repo up to a remote (GitHub/GitLab) so history isn't local-only.
**Verification:** `git push -u origin main` succeeds and is confirmed on the remote.
**Notes:** Public repo created at https://github.com/chrisdjbaker/hamsteros (account chrisdjbaker).
`main` tracks `origin/main`; verified remote HEAD == local (no divergence) and visibility = PUBLIC.

---

## Definition of done (per AICODE/04-planning.md)
A step is done only when implemented, verified, logged in `log.md`, its `steps/<id>.done` marker
committed, and (once a remote exists) pushed. Phase 1 has no remote yet, so "push verified" is
deferred to 2.4.
