# Project log

## 2026-07-03 — Bootstrap + get HamsterOS running on macOS (M4)

Project initialized under the AICODE framework. See `AICODE/99-project-config.md` for stack and conventions.

**Context:** The repo held a CVS/RCS history (`hamsteros/*.asm,v`, `CVSROOT/`) of HamsterOS, a 2003
16-bit real-mode x86 hobby OS. Goal: run it on an Apple Silicon (M4) Mac, inside macOS, without a
physical floppy and without rebooting the machine.

**Key finding:** The M4 is ARM64; HamsterOS is 16-bit x86 real mode and needs a PC BIOS, so it can
only run under emulation. QEMU runs the OS as an ordinary macOS process — the "floppy" is just the
`hamsteros.img` file. Docker-style containers don't apply (they share the host kernel; this OS *is*
a kernel that must boot).

**Decisions:**
- Emulator: QEMU (over UTM/Bochs) — scriptable + headless-verifiable, one `brew install`.
- Preserve the original OS code unchanged; add only a macOS build/run harness around it.

**What was done:**
- Installed RCS and checked out latest source revisions into `src/` (`boot.asm`, `kernel.asm`,
  `hamos.asm`). Left the original `,v` files untouched as upstream history.
- Installed host toolchain: `nasm`, `mtools`, `qemu` (via Homebrew).
- Wrote `Makefile` (assemble → build 1.44MB FAT12 image → run / run-serial / screenshot / clean)
  and `scripts/screenshot.sh` (headless QEMU boot + PNG capture).
- Built `build/hamsteros.img` and booted it in QEMU.

**Verified:** `make screenshot` boots HamsterOS 0.03 — blue screen, the yellow hamster, the welcome
banner, "Serial Net"/mouse init lines, and the `[Eek?]` shell prompt. Screenshot at
`build/hamsteros.png`. Both `boot.asm` (512B, `55AA` signature) and `kernel.asm` assemble cleanly
(only harmless `label-orphan` NASM warnings from the original code style).

**Not yet done:** interactive keyboard driving under automation; optional UTM import notes.

## 2026-07-03 — Publish to GitHub (step 2.4)

Created a public repo and pushed `main`.

- Repo: https://github.com/chrisdjbaker/hamsteros (account `chrisdjbaker`, visibility PUBLIC)
- `gh repo create hamsteros --public --source=. --remote=origin --push`
- **Verified:** remote `refs/heads/main` == local `5381eff`; `git log @{u}..` and `..@{u}` both empty
  (no divergence); `gh repo view` reports PUBLIC. Step 2.4 marked done.
