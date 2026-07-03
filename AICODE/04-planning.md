# 04-planning.md
How to write plans, run steps, and recognize when a step is done.

A plan is the contract you and the user both refer to. The step markers (`steps/<id>.done`, `<id>.progress`, `<id>.progress.md`) are how you and future sessions stay in sync about where the work is.

---

## 1. Where the plan lives

`steps/plan.md` — the authoritative project plan. It outlives every session. It overrides anything else when there's a real conflict.

If the project doesn't have one yet and the work isn't trivial, ask whether you should bootstrap (see `99-bootstrap.md`) or sketch a plan first.

---

## 2. Plan structure

A plan has phases; each phase has steps. Each step has:

- **ID** — short, unique, sortable. `1.1`, `1.2`, `2.1`. Or `auth-1`, `auth-2`. Pick one scheme and stay with it.
- **Title** — what the step delivers, in 5–10 words
- **Goal** — one sentence: what works after this step that didn't before
- **Files** — best-guess list of files you'll touch (it's OK if this drifts)
- **Verification** — how you'll know it works (a test, a curl, an artifact check)
- **Notes** — anything load-bearing the next session needs to know

Plans don't need to be exhaustive. They need to be honest about scope and tight enough that "done" is unambiguous.

---

## 3. Step sizing

A step should be:
- **Small enough** that you can verify it in one sitting (rough rule: 30–90 min of focused work)
- **Big enough** that completing it produces a meaningful improvement

Signs a step is too big: you can't describe its verification in one sentence. The diff would touch eight subsystems. You can't keep all the context in your head.

Signs a step is too small: you'd commit it as part of another step naturally. Verification is "code compiles."

Split or merge as you discover the right size. Update the plan when you do.

---

## 4. Step markers

In the `steps/` directory, alongside `plan.md`:

- `steps/<id>.done` — empty file. Created when the step's Definition of Done is met.
- `steps/<id>.progress` — empty file. Present means "in progress, not done."
- `steps/<id>.progress.md` — a few paragraphs of human-readable state. What's done, what's left, files touched, commands run, blockers.

Markers are local files. They're visible to git. **Commit them.** A `.done` that exists only on disk and not in any commit is a `.done` that disappears with the worktree.

---

## 5. Definition of done

A step is done only when **all** of the following are true:

- [ ] Implementation complete
- [ ] Step's verification path exercised, with the result you expected
- [ ] Regression checks for affected subsystems passed
- [ ] Restart / recovery validated where the step changes runtime behavior
- [ ] **Schema artifact regenerated** if the step changed the database schema (see section 5a)
- [ ] `log.md` updated with what changed and what was verified
- [ ] `steps/<id>.done` created
- [ ] `steps/<id>.progress` (and `.progress.md`) removed
- [ ] All changes committed
- [ ] Branch pushed to remote
- [ ] Push verified (see `02-version-control.md`)

If any item is false, the step is not done. No exceptions.

---

## 5a. Schema artifact rule (when DB changes)

If your step **adds, modifies, or removes a SQL migration** (or otherwise changes what the database schema looks like), the project's durable schema artifact must be regenerated and committed in the same change.

The reason: someone pulling fresh code from the remote should be able to source the schema artifact and have a database that matches the current code, without having to replay every historical migration. Migrations are the source of truth for *changes*; the schema artifact is the source of truth for *current state*.

What this looks like per project:

- **Convention:** the artifact lives at a project-known path (e.g., `server/db/schema.sql`, `db/schema.sql`, `prisma/schema.prisma`). Document the path in `99-project-config.md`.
- **Command:** the project provides a single command that regenerates the artifact (e.g., `npm run db:dump-schema`). Document the command in `99-project-config.md`.
- **Content:** the artifact captures CREATE TABLE / VIEW / TRIGGER / ROUTINE for every table, plus any seed data needed for the migration runner to recognize historical migrations as already-applied (typically the `migrations` table's rows). It does NOT include user/incident/business data.
- **Lifecycle:** if a migration is added, modified, removed, or renamed, the artifact gets regenerated. The Definition of Done above lists this as a checkbox.

If the project has no schema artifact convention yet, set one up the first time a migration ships. Future sessions will see it in the project config and follow the rule.

---

## 6. Working a step

```
read plan → identify active step → announce intent → implement →
log → verify (tests/artifacts/smoke) → commit → push → verify push →
mark done
```

Don't batch steps. One commit per step is the minimum, more is fine. The commit message should reference the step ID:

```
feat(step-2.3): add bulk contact import

- xlsx parsing in PhoneDirectoryModal
- backend bulk-create endpoint
- tests for happy path + duplicate detection
```

---

## 7. Mid-step interruption

If you're stopping before the step is done:

1. Write `steps/<id>.progress.md` with: what's done, what's left, files touched, commands run, tests still needed, blockers
2. `git add -A && git commit -m "wip(<id>): brief description" && git push origin <branch>` (per `02-version-control.md` section 3)
3. Make sure `steps/<id>.progress` exists (no `.done`)

A future session reading the progress file should know exactly what to pick up.

---

## 8. Adding work mid-project

If the user wants something new, or you discover work that's needed but not in the plan:

1. Stop the current step at a clean point (or finish it)
2. Update `steps/plan.md` to add the new steps (in the right place — usually right after the active step or at the end of the current phase)
3. Show the user the new plan section before committing to it
4. Get approval if the new work is substantial; otherwise commit the plan update and continue

Don't silently expand a step's scope. Other sessions need a stable definition of done.

---

## 9. When the plan is wrong

Plans get things wrong. When you discover the plan no longer matches reality:

- Note it in `log.md`
- Update the plan
- Commit the plan update with a message explaining why
- Don't pretend the old plan is still operative

A plan that lies is worse than no plan.

---

## 10. Session start (cross-reference)

The session-start procedure (read plan, scan markers, announce active step, etc.) lives in `00-loader.md`. The recovery procedure (rebuilding context after a restart) lives in `03-session-recovery.md`. This file defines the plan and step shapes those procedures operate on.
