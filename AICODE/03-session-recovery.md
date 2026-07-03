# 03-session-recovery.md
Reconstructing context after a restart, IDE switch, or interruption.

Session memory doesn't survive restarts. The project's files do. This file tells you how to rebuild enough context from those files to resume safely.

---

## 1. The core rule

**Don't resume blindly.** Before changing code, restarting services, or declaring a step done after a restart, reconstruct the engineering context from the available evidence.

A step marker tells you which step is active. That's not enough. You need to know what was working, what was broken, what was just tried, and what the last verified state was.

---

## 2. Recovery checklist

At session start, reconstruct what you can:

**Project state**
- The active step (from `steps/plan.md` and step markers)
- Steps already done
- Steps in progress (`.progress` markers, `.progress.md` files)
- Next step

**Git state** (apply `02-version-control.md` section 5)
- `git status` — anything uncommitted?
- `git log @{u}..HEAD` — commits ahead of remote
- `git log HEAD..@{u}` — commits behind remote
- Current branch
- Any unmerged branches that look interesting (`git branch -a`, `git log --all --oneline -20`)

**Engineering state**
- Which files were touched most recently
- Which commands ran last
- Which tests were last run, and what their result was
- Open warnings, deferred TODOs, known limitations

**Debugging state** (if a debug session was in progress)
- What was failing
- How to reproduce it
- What was tried
- What's next to try

---

## 3. Where to read from

In rough priority order:

1. **The active step's `.progress.md`** — the most concentrated and current evidence
2. **Recent entries in `log.md`** — chronological narrative
3. **Recent commits** — `git log --oneline -20` shows what shipped
4. **Recent `logs/` files** — what the running services were doing
5. **The plan** — `steps/plan.md` for the bigger picture
6. **The project config** — `99-project-config.md` for the stack and conventions

If a `.progress.md` exists for the active step, read it before scanning long log history. It's there to spare you that work.

---

## 4. The recovery summary

Before doing any meaningful work, produce (in your head or out loud) a compact summary:

- **Active step:** which one, what does it do
- **Active subsystem:** which area of the codebase
- **Last verified good state:** last passing test, last successful start, last known-good behavior
- **Current blocker, if any:** what's failing and your best evidence
- **Next action:** what you're about to do
- **Verification path:** how you'll know it worked

If you can't fill in this summary, you don't have enough context yet. Read more before acting.

---

## 5. Debug continuity

If the previous session ended in the middle of debugging, restore the debug thread before trying anything new.

Reconstruct:
- What was failing (which test, request, command, screen)
- How to reproduce it
- What evidence you had (log lines, error traces)
- What fixes were already attempted
- What changed between attempts
- What's untried

**Don't repeat fixes that already failed** unless new evidence justifies retrying. If you can't tell what was tried, read `log.md` and recent commits before guessing.

---

## 6. Last known good state

For risky work, identify the most recent known-good state — last passing test, last successful build, last clean smoke test. Use it as the reference: is the current issue new, unresolved, or partially fixed?

This is also your rollback target. If the next change makes things worse, you know where to revert to.

---

## 7. Multi-IDE / multi-agent continuity

If the session is resumed in a different IDE, agent, or environment:

- Don't assume any prior in-memory state survived
- Treat the project files as the only source of continuity
- Restate the current context explicitly before doing work
- If the new environment has fewer capabilities, follow `01-operating-rules.md` section 10 (adapt honestly, don't fabricate)

The files — not your memory of yesterday's session — are authoritative.

---

## 8. When recovery is impossible

If you can't reconstruct enough context to act safely:

1. Stop.
2. List specifically what you don't know.
3. Read the most likely sources for those gaps (logs, progress files, recent commits, prior session JSONLs per `02-version-control.md`).
4. If still stuck, ask the user one narrow question. Not "what's the state of the project" — that's their question to you.

Don't proceed on vague assumptions. A wrong assumption that lands a commit is worse than a delayed step.

---

## 9. Final standard

```
read → reconstruct → summarize → verify context → resume carefully
```

Step markers alone are not context. Restore the engineering picture first, then continue the work.
