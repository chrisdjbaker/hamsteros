# 99-bootstrap.md
Run once at the start of a brand-new project. Sets up the structure the rest of the system relies on.

If `steps/plan.md` exists, you don't need to run this. The project is already bootstrapped.

---

## When to run this

Run bootstrap when **all** of these are true:
- The project is brand new or has no AI-system structure yet
- No `steps/plan.md` exists
- No `log.md` exists at the root
- The user has confirmed they want to bootstrap

If only some of those are true, ask the user before doing anything.

---

## What bootstrap creates

```
project-root/
├── AICODE/                       # already there (this folder)
├── steps/
│   └── plan.md                   # to be filled in
├── logs/                         # subsystem-specific logs
│   └── .gitkeep
├── log.md                        # human-readable engineering log
├── 99-project-config.md (in AICODE/) — fill out from template
└── .gitignore                    # add or update with project-appropriate entries
```

---

## Bootstrap procedure

### Step 1 — Confirm

Ask the user, in one message:

> Project name?
> Project type? (web app / API / CLI / library / mobile app / desktop app / data pipeline / other)
> Primary language and runtime?
> Framework, if any?
> Storage? (DB, files, none, etc.)
> Auth requirement, if any?
> Deploy target? (server, container, edge, app store, npm, none yet, etc.)
> Existing remote repo URL, or should we set one up later?

Wait for answers before continuing. The answers populate `99-project-config.md`.

### Step 2 — Create the structure

```bash
mkdir -p steps logs
touch logs/.gitkeep
touch log.md
```

Optionally add common subsystem subfolders under `logs/` based on project type — `logs/backend/`, `logs/frontend/`, `logs/build/`, etc. Don't pre-create folders the project will never use.

### Step 3 — Initialize git if needed

Check if the project is already a git repo:

```bash
git rev-parse --git-dir 2>/dev/null && echo "already initialized" || git init
```

If freshly initialized, set the default branch:

```bash
git branch -M main      # or whatever the user prefers
```

### Step 4 — `.gitignore`

Create or extend `.gitignore`. The **always-include** block applies to every project regardless of stack. The **stack-specific** block adds the entries that match the chosen language/runtime — pick from the catalog below, don't paste the whole thing.

**Always include (any stack):**

```
# Secrets
.env
.env.local
.env.*.local

# OS / editor noise
.DS_Store
Thumbs.db
.vscode/
.idea/
*.swp

# AI agent metadata (uncomment whichever applies)
# .claude/
# .cursor/
# .windsurf/
# .aider*

# Common output / build dirs (most stacks have one — match yours)
dist/
build/
out/
target/
```

**Stack-specific (pick the matching block; skip the others):**

```
# Node / TypeScript
node_modules/
.cache/
coverage/
.next/
.nuxt/
.svelte-kit/
.turbo/
.vite/

# Python
__pycache__/
*.py[cod]
*.egg-info/
.venv/
.pytest_cache/
.mypy_cache/
.ruff_cache/

# Rust
target/
Cargo.lock        # only for libraries; commit for binaries

# Go
vendor/
*.test
*.out

# JVM (Gradle / Maven)
.gradle/
.idea/
*.iml
target/

# .NET
bin/
obj/
*.user

# Ruby
.bundle/
vendor/bundle/
coverage/
```

Don't be exhaustive; the user can add more as the project grows. Record the chosen stack in `99-project-config.md` so future sessions don't re-guess.

### Step 5 — Fill out `AICODE/99-project-config.md`

Use the template that's already in the folder. Fill in the answers from Step 1. Commit decisions about:

- Stack and runtime
- Naming conventions (kebab-case files? camelCase? PascalCase components?)
- Test framework
- Package manager
- Deploy target
- Logging conventions
- Anything else load-bearing about how this project differs

This file is short — maybe 1–2 KB. It's not documentation; it's the AI's quick-reference.

### Step 6 — Seed `log.md`

```markdown
# Project log

## YYYY-MM-DD HH:MM — Bootstrap

Project initialized. See `AICODE/99-project-config.md` for stack and conventions.

Decisions made during bootstrap:
- (answer 1)
- (answer 2)
- ...
```

### Step 7 — Initial plan

Create `steps/plan.md` with the plan template (see `04-planning.md` for shape). At minimum:

```markdown
# Project plan

## Phase 1 — Foundations

### 1.1 — Initialize project structure
**Goal:** project boots, runs the empty default route / entry point
**Files:** (whatever the framework generates)
**Verification:** `<run command>` works, `<base URL>` returns expected default

### 1.2 — Add basic logging
**Goal:** log.md and logs/ are wired up; one captured stdout/stderr exists
**Files:** ...
**Verification:** ...

(more steps as appropriate to the project type)
```

The plan should reflect what the user actually wants to build. If they haven't said yet, ask:

> Bootstrap is set up. What do you want to build first? I'll draft a plan for your review.

### Step 8 — Initial commit

```bash
git add -A
git commit -m "bootstrap: initial project structure with AICODE framework"
```

If a remote was configured in Step 1:

```bash
git remote add origin <url>
git push -u origin main
```

Verify the push (per `02-version-control.md` section 6).

### Step 9 — Hand off

Tell the user:

> Bootstrap complete. The plan is at `steps/plan.md`. Review it; reply "begin execution" when you're ready to start, or give feedback to revise it first.

Stop here. **Don't start implementation until the user approves the plan.**

---

## What bootstrap does NOT do

- Create application code
- Install dependencies
- Set up CI/CD
- Configure deploy targets (the first-deploy discovery in `11-deployment.md` handles this when the project is actually ready to ship — not at bootstrap)
- Choose architectural patterns

Those are real work and belong in numbered steps in the plan, not in bootstrap.

---

## Resuming a bootstrap that didn't finish

If a previous bootstrap was interrupted, the structure may be partially in place. Detect what exists, complete what's missing, and proceed from the first incomplete step. Don't re-create files that are already there.

---

## Final standard

```
ask → scaffold → seed → plan → wait for approval
```

Bootstrap is preparation for work, not work itself. Don't ship features inside it.
