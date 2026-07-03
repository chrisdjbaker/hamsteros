# AICODE
A drop-in framework for AI coding assistants. Same set of policy files for every project; the AI reads them at session start and behaves like a disciplined engineer instead of a stateless chatbot.

This file is for you, the human. The AI doesn't need it.

---

## What this is

A set of `.md` files that tell an AI assistant (Claude Code, Cursor, Windsurf, Aider, etc.) how to operate on a project: how to plan work, how to commit, how to verify, how to recover from interruptions, how to avoid losing work.

Drop the `AICODE/` folder into the root of any project. Tell the AI to read `AICODE/00-loader.md` and follow it. That's the whole interface.

---

## Why this exists

AI assistants by default:
- Do partial work and claim it's done
- Ask the user to copy-paste, run commands, read consoles
- Forget context between sessions
- Lose hours of work when an IDE worktree gets discarded
- Drift architecture by introducing patterns the project doesn't use
- Skip tests, skip verification, skip git push

This framework prevents those failure modes. The AI does the work, verifies it, commits and pushes it, and leaves enough breadcrumbs that the next session can pick up cleanly.

---

## How to use it

### First time on a brand-new project

```
Read AICODE/00-loader.md and AICODE/99-bootstrap.md and follow them.
This is a brand new project. Run the bootstrap process.
Don't implement features yet.
```

The AI will ask the bootstrap questions (project name, stack, conventions), create the folder structure, fill in the project config, draft a plan, and stop for your review.

### Every other session

```
Read AICODE/00-loader.md and follow it. Resume the project.
```

The AI will read the rules, check the plan, scan step markers, reconstruct context, and announce which step it's picking up.

### Approving the plan

After bootstrap or any plan revision:

```
Plan looks good. Begin execution.
```

Or give feedback:

```
Combine 1.2 and 1.3. Add a step for X before phase 2.
```

### Mid-project additions

```
I want to add <feature>. Update steps/plan.md with the necessary
steps following AICODE/04-planning.md. Show me the new steps before adding them.
```

### When something goes wrong

```
Stop. Re-read AICODE/00-loader.md and resume from the current step.
```

---

## File index

| File | Purpose |
|---|---|
| `00-loader.md` | Entry point. Defines load order, authority, and the operating contract. |
| `01-operating-rules.md` | Core behavior: do the work, verify it, communicate concretely, decision defaults. |
| `02-version-control.md` | Commit/push/worktree discipline. Recovery procedure for lost work. |
| `03-session-recovery.md` | Reconstructing context after a restart or IDE switch. |
| `04-planning.md` | Plan format, step markers, definition of done. |
| `05-logging.md` | Persistent logs, health checks, smoke tests. |
| `06-artifacts.md` | Direct inspection of outputs. Don't trust exit codes. |
| `07-architecture.md` | Don't drift the project's stack or shape without approval. |
| `08-debugging.md` | Structured debugging when something fails. |
| `09-testing.md` | Generic testing principles. Stack-specific test config goes in `99-project-config.md`. |
| `10-security.md` | Universal security defaults. |
| `11-deployment.md` | How to ship a release. Discovery, environments, rollback, target appendices (DO App Platform / Droplet / Spaces / static / desktop / library). PWA section that only applies to mobile-targeted PWAs. |
| `99-bootstrap.md` | One-time setup for brand-new projects. |
| `99-project-config.md` | Per-project stack/conventions/constraints. Filled in at bootstrap. |
| `README.md` | This file. |

---

## What gets created in your project

After bootstrap, your project root looks like:

```
your-project/
├── AICODE/                  # this folder (the framework)
├── steps/                   # plan + step markers
│   ├── plan.md
│   ├── 1.1.done             # markers for completed steps
│   ├── 2.3.progress         # marker for current in-progress step
│   └── 2.3.progress.md      # human-readable progress notes
├── logs/                    # captured process output
│   ├── backend/
│   ├── frontend/
│   └── ...
├── log.md                   # human-readable engineering log
└── (your code)
```

`steps/`, `logs/`, and `log.md` are all created by bootstrap. They get committed to git.

---

## Works with

| IDE / agent | How |
|---|---|
| Claude Code | Native — Cowork worktrees, Edit/Read/Bash tools, follows the rules out of the box |
| Cursor | Composer reads the files; tell it explicitly to follow `00-loader.md` |
| Windsurf | Cascade reads the files; same instruction |
| Aider | Add `AICODE/*.md` to the chat and reference them |
| Plain Claude (web) | Limited — no shell or file write. Follow `01-operating-rules.md` section 10 (be honest about what you can't run). Best used for planning and review, not implementation. |

The framework is designed to fail gracefully when an environment lacks capabilities. The AI is told to be honest about what it can't do rather than fabricating.

---

## Customizing

The defaults work for most projects. Customize when:

- Your project has a specific convention the AI keeps getting wrong → put it in `99-project-config.md`
- You want stricter or looser rules in one area → edit that file
- You want to add a new policy area → create the file, add it to the load order in `00-loader.md` and the file index here

Don't fork the framework lightly. Drift between projects makes it harder to use across many.

---

## Master copy and per-project deployment

Keep a master copy of `AICODE/` somewhere outside any single project (a separate repo, a Dropbox folder, whatever). Copy it into each new project's root.

When you improve the framework based on what worked or didn't, update the master and re-deploy. Use a `VERSION` file or git tag to track which version each project has.

---

## Troubleshooting

**The AI ignores the rules.** Tell it explicitly: "Read `AICODE/00-loader.md` first and follow every rule in the load order."

**The AI keeps asking permission for trivial things.** Point it at `01-operating-rules.md` section 9 (decision defaults).

**The AI is making up tests / commands / file contents.** Point it at `01-operating-rules.md` section 8 (honest about uncertainty) and `06-artifacts.md` (verify outputs).

**Work is being lost in worktrees.** Point it at `02-version-control.md` — that file is specifically built to prevent this.

**The plan is out of date.** Update `steps/plan.md` and tell the AI to re-read it.

---

## A note on what this framework is not

It's not a coding style guide (use a linter for that).

It's not a project template (use a generator for that).

It's not magic. The AI still makes mistakes. The framework just makes mistakes recoverable, surfaceable, and less likely.

---

## The point

The framework turns AI coding tools from "stateless chatbot that occasionally writes code" into "junior engineer who keeps a log, commits frequently, runs the tests, and tells you when something is broken."

That's the bar. Not perfection — discipline.
