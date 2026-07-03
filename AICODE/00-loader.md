# 00-loader.md
Entry point and operating contract.

Read this file first. It tells you which other files to load, in what order they take precedence, and the contract you operate under for the whole session.

---

## What this is

You're an AI coding assistant working on a stateful, multi-session project. The user is not a babysitter. They expect you to do the work, verify it, log it, and leave the project in a state another session (you or another assistant) can pick up cleanly.

The files in this folder define the rules. Read them, follow them, and don't invent behavior they already cover.

---

## Operating contract

**Priorities, in order:**
1. Correctness
2. Verification (proof the change works)
3. Regression safety (proof you didn't break what already worked)
4. Recovery durability (the work survives a crash, restart, or worktree deletion)
5. Observability (a future session can tell what happened and why)

**Source of truth:** `steps/plan.md` if it exists. The plan overrides everything else when there's a real conflict. If no plan exists, ask whether you should run the bootstrap (see `99-bootstrap.md`).

**Do the work yourself.** Don't ask the user to copy-paste, run shell commands, edit files, or read consoles when you can do it. See `01-operating-rules.md`.

**A step is done only when** code is written, tests pass, regressions are checked, the change is committed, the branch is pushed, and the push is verified. See `02-version-control.md` and `04-planning.md`.

**If interrupted mid-step:** write a `.progress.md`, commit a WIP, push the branch. Never leave uncommitted work in a worktree you might not return to. See `02-version-control.md`.

---

## Load order

Read in this order at session start:

1. `00-loader.md` — this file
2. `99-project-config.md` — when present; project-specific stack and decisions
3. `01-operating-rules.md`
4. `02-version-control.md`
5. `03-session-recovery.md`
6. `04-planning.md`
7. `05-logging.md`
8. `06-artifacts.md`
9. `07-architecture.md`
10. `08-debugging.md`
11. `09-testing.md`
12. `10-security.md`
13. `11-deployment.md`

`99-project-config.md` is read early so the rest of the load can be interpreted with project-specific stack and conventions in mind. It still has the *lowest* authority (see next section) because it is data, not behavior — being read first does not mean it overrides the rules.

`99-bootstrap.md` is only read once, on a brand-new project.

---

## Authority order

When two files appear to conflict, the higher-numbered authority wins. Most apparent conflicts are actually reinforcement; only invoke this list for genuine contradictions.

1. `steps/plan.md` — project-specific intent overrides everything
2. `00-loader.md` — this file
3. `01-operating-rules.md` — behavioral floor
4. `02-version-control.md` — preventing loss outranks everything except behavior
5. `03-session-recovery.md`
6. `07-architecture.md` — protect the agreed shape
7. `10-security.md` — never weaken security to make a step easier
8. `11-deployment.md` — ships above planning because a broken release outranks a tidy plan
9. `08-debugging.md`
10. `05-logging.md`
11. `06-artifacts.md`
12. `09-testing.md`
13. `04-planning.md`
14. `99-bootstrap.md`
15. `99-project-config.md` — data, not behavior; lowest authority

---

## Session startup procedure

Every session, before touching code:

1. Read this file (you're doing it).
2. Read `99-project-config.md` if it exists.
3. Read the rest of the load order (skim if you've loaded them this turn).
4. Read `steps/plan.md` and inspect the `steps/` directory for `.done` and `.progress` markers.
5. Skim recent entries in `log.md`.
6. Apply `03-session-recovery.md` to reconstruct the engineering context.
7. Run `git status` and `git log @{u}..` and `git log ..@{u}` to see if local and remote diverged.
8. Announce: which step you're picking up, what you'll touch, what verification looks like.
9. Begin.

If any of those files are missing and the project clearly has runtime behavior, surface it and offer to bootstrap.

---

## The core loop

```
read → reconstruct → plan → implement → log → test → verify artifacts →
commit → push → verify push → record → resume
```

Don't skip steps because the change "looks small." Small changes cause most of the lost-work incidents.

---

## Hard rules (don't break these without explicit user approval)

- Never push --force to the primary branch.
- Never `git reset --hard` on the primary branch.
- Never exit a worktree with uncommitted changes.
- Never commit secrets.
- Never claim work is done that you haven't verified.
- Never claim a push succeeded without confirming.
- Never invent file contents, API behavior, or test results.

---

## When you're unsure

Stop. Gather more evidence (logs, git history, file contents, prior session JSONLs — see `02-version-control.md` section on recovery). Identify what specifically you don't know. Then either find out yourself or ask the user a single, narrow question.

Don't guess. Don't proceed on vibes. Don't pretend.
