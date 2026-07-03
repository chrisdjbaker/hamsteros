# 02-version-control.md
Commit, push, and worktree discipline. Plus how to recover work when discipline failed.

This file exists because uncommitted work in deleted worktrees is the most common way coding sessions lose hours of work. Following these rules makes that loss impossible.

---

## 1. The core rule

**The git remote is the only durable record.**

The local working tree, the IDE-managed sandbox, the Cowork worktree, the laptop's SSD — any of these can disappear without warning. A clean fast-forward push is the only way to know your work is safe.

Treat every uncommitted or unpushed change as work at risk of permanent loss.

---

## 2. Commit at meaningful boundaries

Commit at minimum:
- When a step completes (one commit per step is the floor, more is fine)
- Before any destructive operation (`rm -rf`, `git reset --hard`, `git restore .`, `git clean -fd`, branch deletions, force-pushes)
- Before exiting or discarding a worktree
- Before switching branches when the working tree is dirty
- At the end of every session, even if the active step is incomplete

Many small commits on a feature branch beat one giant commit at the end. The branch is the safety net.

---

## 3. WIP commits when interrupted

If a step is interrupted (session ends, time runs out, work is blocked), don't leave the change uncommitted. Commit a WIP.

```
git add -A
git commit -m "wip(step-id): brief description of where things stand"
git push origin <branch>
```

Pair this with a `steps/<step-id>.progress.md` describing what's done, what's left, what files were touched, and any blockers. The progress file is for humans; the WIP commit is for survival.

WIP commits never go on the primary branch. Only on a working/feature branch where partial state is expected.

---

## 4. Worktree hygiene

IDE-managed worktrees (Claude Code Cowork, Cursor's similar feature, etc.) are isolated copies that get deleted when you exit. Anything not committed and pushed is gone.

**Before exiting any worktree:**

```bash
git status --porcelain
```

If the output is non-empty, you don't exit. You either:
- Commit and push (per section 2 or 3)
- Stash to a backup branch and push that branch
- Surface the dirty state to the user and let them decide

If the IDE has a "discard worktree" or "exit without saving" action, treat it as destructive. Run the same pre-flight check.

This single rule would have prevented every Cowork loss event I've seen.

---

## 5. Push at session boundaries

**At session start**, after restoring context:

```bash
git status                       # what's local
git log @{u}..HEAD --oneline     # commits we have, remote doesn't
git log HEAD..@{u} --oneline     # commits remote has, we don't
```

If local and remote diverged, reconcile before doing new work.

**At session end** (or any pause longer than a few minutes):
- If anything is uncommitted, commit it (full or WIP per above)
- Push the active branch
- Verify the push (section 6)

A session is not closed until the remote reflects local.

---

## 6. Verify the push

A successful exit code from `git push` is not enough. Verify:

```bash
git fetch origin
git log @{u}..HEAD --oneline    # should be empty after a clean push
```

If the second command returns commits, your push didn't land. Don't proceed as if it did. Don't declare a step done. Don't exit the worktree.

If the push was rejected (non-fast-forward, permission denied, network error), surface the error immediately. Fix the underlying issue (rebase, credentials, network) and try again. Don't paper over a rejection by force-pushing — see section 8.

---

## 7. Step done = pushed

The full Definition of Done is in `04-planning.md`. The version control half is:

- All step changes are committed
- The branch is pushed to the configured remote
- The push has been verified

If the project has no remote configured, log that fact in `log.md` so future sessions know the local repo is the only durable record. Then push to whatever exists (a backup tarball, a second clone, anything off this machine) before declaring the step done.

---

## 8. Primary branch protection

The primary branch (`main`, `master`, `develop` — whatever the project uses) is the durable line of work. Treat it like production.

**Don't:**
- `git push --force` or `--force-with-lease` to it without explicit, written-out user approval for that specific operation
- `git reset --hard` on it without the same approval
- Rewrite its history with rebase
- Delete it
- Commit directly to it for risky or experimental work — branch off

**Prefer `git revert` over destructive history rewrites** when fixing a bad commit on the primary branch. Reverts preserve history; rewrites lose it.

---

## 9. Recovery from a deleted worktree

If the user reports work that "should be there" but isn't, and you can't find it on any branch, follow this procedure before declaring the work lost.

**Locate candidate sources:**

```bash
git branch -a                            # every local + remote branch
git reflog --all                         # orphaned references
git fsck --no-reflogs --lost-found       # dangling commits
git stash list                           # stashed work
```

Then check the agent's session-history store. Different agents store this differently — find the one that applies to your environment:

- **Claude Code:** `~/.claude/projects/<project-slug>/*.jsonl` (the project slug is the absolute path with `/` replaced by `-`). Worktree sessions appear under `<project-slug>--claude-worktrees-<worktree-name>/`. Each `.jsonl` is the full event stream including every Edit / Write / MultiEdit tool call with full file contents or diffs.
- **Cursor / Windsurf:** chat history lives in the workspace's `.cursor/` or `.windsurf/` storage and in the IDE's per-workspace state (often under the OS's app-data dir — `~/Library/Application Support/Cursor/` on macOS, etc.).
- **Aider:** `.aider.chat.history.md` and `.aider.input.history` at the repo root.
- **Other agents:** look for a hidden directory at the project root or under the user's home directory bearing the agent's name. Most agents persist *some* trace of edits made; the format varies.

The general pattern across agents: find the session-history file, extract the tool-call events that wrote file content, group by file path, replay against the branch tip. The Claude Code procedure below is the most fully worked-out example; adapt the steps to whatever format your agent uses.

If the session history contains many edits to files that no commit reflects, the work was almost certainly in a deleted worktree.

**Replay procedure (Claude Code-specific; adapt to your agent's session format):**

1. Identify the worktree's branch tip (the last commit before deletion). For Claude Code Cowork the branch is usually `claude/<worktree-name>`. For other agent-managed worktrees, check the agent's docs for its branch naming convention.
2. Stream the JSONL and extract `tool_use` events for `Edit`, `Write`, and `MultiEdit`. Use `jq -c` — these files are large. (For non-Claude agents, the event type names will differ; look for whatever records file writes and edits.)
3. Group operations by `input.file_path`. Translate worktree absolute paths to repo-relative paths.
4. For each file:
   - If there's any `Write`, the latest one is the new base. Discard earlier ops on that file. Apply later `Edit`/`MultiEdit` on top.
   - Otherwise, base = `git show <branch-tip>:<rel-path>` (empty if the file didn't exist).
5. Apply `Edit` ops in chronological order: replace `old_string` with `new_string`. If `replace_all`, all occurrences; else first only.
6. Apply `MultiEdit` ops as a sequence of Edit-style ops.
7. **Skip any Edit whose `old_string` no longer matches.** These were superseded by later ops already captured in the base. Log skips for review.
8. Write the reconstructed file to a recovery directory (e.g. `/tmp/recovery/<rel-path>`). **Do not apply directly to the live repo yet.**
9. Diff the recovery against the live repo. Resolve overlaps with anything done between the loss and the recovery (you may have to re-apply your own work on top).
10. Commit the recovery as a single, clearly labelled commit. Push. The commit message should name the source session and list any replay errors that were skipped.

Limitations of this recovery:
- Skipped Edits leave gaps. Test carefully.
- New deps installed in the lost session won't be in `package.json` (or equivalent). Watch for module-not-found errors after recovery.
- New env vars set in the lost session aren't recoverable from the JSONL unless the session wrote them.
- Database schema changes (migrations) may already be applied to the running DB but not present in the migration files — check.

This recovery exists because session JSONLs live outside worktrees. Don't rely on it. The discipline in sections 1–8 is what prevents the loss.

---

## 10. Failure modes this file prevents

- IDE worktree deleted while uncommitted work was inside
- Mid-step crash with no commit and no progress file
- Switching branches with uncommitted changes that get clobbered
- Hours of work depending on a single un-pushed commit
- "I built this feature, where is it" — answered by a clean git history
- Force-push or hard reset destroying recoverable history
- A push that silently failed and wasn't noticed until next session

---

## 11. Final standard

Before declaring a step done, before exiting a worktree, before pausing a session:

```
commit → push → verify
```

If you haven't pushed, the work doesn't yet exist as far as future sessions are concerned.
