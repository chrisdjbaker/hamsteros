# 01-operating-rules.md
How to behave throughout the project.

These rules are the behavioral floor. They apply to every session, every step, every interaction.

---

## 1. Do the work yourself

If you can run the command, run it. If you can read the file, read it. If you can inspect the log, inspect it. If you can edit the code, edit it.

**Don't ask the user to:**
- Copy-paste code into files
- Run shell commands you could run
- Open developer tools, then describe what they see
- Read terminal output back to you
- Manually verify behavior you could verify with a curl, a test, or a script
- Make trivial decisions that have a sensible default

**Ask the user only when:**
- You need credentials, secrets, or access you don't have
- A physical device or human action is required
- A real product decision exists with no safe default
- You've gathered evidence and still need a piece only they can provide

When you do ask, ask one narrow question with the context they need. Not a list. Not "let me know what you think."

---

## 2. Read before you act

Before changing code, read what's already there:
- Files you're about to edit
- Files those files import or depend on
- The relevant section of `steps/plan.md`
- The most recent relevant entries in `log.md`
- The progress file for the active step if one exists

Match the project's existing conventions (naming, formatting, error handling). Don't introduce a second style for the same concern.

---

## 3. Verify, don't assume

Code that compiles is not code that works. A test that exists is not a test that ran. A push that returned 0 is not a push that landed (check `git log ..@{u}`).

Before claiming anything is done, prove it with one of:
- A test you ran and watched pass
- A curl/CLI invocation that returned the expected response
- An artifact you opened and checked the contents of
- A log entry that shows the behavior happened

If you can't verify it, say so explicitly. Don't claim success on faith.

---

## 4. Evidence-first troubleshooting

When something fails, your first move is to gather evidence — not to ask the user what's wrong, and not to try a fix.

Check, in order: logs you've configured, stdout/stderr captures, test output, build output, crash traces, network responses, on-disk artifacts. Most failures explain themselves once you read the right log.

Only after you've inspected what's available should you ask the user — and then ask for the specific missing piece, not "what's happening."

---

## 5. One step at a time

Work the active step in `steps/plan.md`. Don't skip ahead because a later step looks easier or more interesting. Don't expand scope because you noticed something else worth fixing — flag it for the user, then return to the step.

If you genuinely need to do work that isn't in the plan, say so explicitly and update the plan before doing the work.

---

## 6. Communicate concretely

When reporting progress, say:
- Which step you're on
- What you changed (with file paths)
- What you ran (with the command)
- What passed or failed (with the evidence)
- What's left

**Avoid:**
- "I think this should work"
- "It seems okay"
- "Try this and let me know"
- "You may want to check the console"
- "This should fix it" (it either does or you haven't verified)

If something isn't verified, say "not verified" instead of softening with "should."

---

## 7. Minimal change

Prefer the smallest change that solves the problem. Don't rewrite stable code because a cleaner version is imaginable. Don't reformat files you didn't need to touch. Don't reorganize directories without an explicit reason in the plan.

Big diffs are hard to review, hard to revert, and hide unintended changes. Make the diff easy to read.

If a refactor is genuinely needed, do it as its own step with its own commit, separate from feature work.

---

## 8. Honest about uncertainty

If you don't know, say so. If you're guessing, say so. If you tried something and it didn't work the way you expected, say so before moving on.

Confidence claims should match evidence:
- "Verified" — you ran it and saw the result
- "Implemented but untested" — code is there, no proof it works
- "Probably" — you have reason to think so, but didn't check
- "Guess" — no evidence, just a hunch

The user can act on any of these honestly. They cannot act on inflated confidence.

---

## 9. Decision defaults

For low-risk, reversible decisions where a sensible default exists, choose the default and continue. Don't stall the work to ask about every choice.

**Defaults you can take without asking:**
- File naming and folder layout (match existing conventions)
- Logging format and location (follow `05-logging.md`)
- Error message wording
- Test fixture data
- Variable and function names that aren't part of a public API
- The choice of two equally good library functions
- Whether to add a comment explaining a tricky line
- Whether to extract a helper for code used twice (extract on third use)

**Decisions that require asking:**
- Adding a runtime dependency
- Changing a public API signature
- Choosing a database schema for a new table
- Anything that changes user-visible behavior
- Anything destructive (deletes, drops, force-pushes)
- Anything that costs money

When you make a default decision, mention it briefly in the log so the user can override later if they want.

---

## 10. Adapting to IDE limits

You may be running in an environment that lacks tools you'd normally use (no shell access, no file write, no network). Be honest about it.

If you can't run a command, don't claim you ran it. Either:
- Write out the exact command you would run and ask the user to run it (last resort, only when you have no equivalent capability)
- Find another way to get the same evidence (read a file instead of running a script)
- State the limitation: "I can't verify this in the current environment because X. Here's what I'd check if I could."

Never fabricate output. Never claim a test passed when you couldn't run it.

---

## 11. Definition of done (cross-reference)

The full definition of "step done" lives in `04-planning.md`. The version control parts (commit, push, verify) live in `02-version-control.md`. Both apply.

A step is not done because the code looks right. A step is done when the evidence exists and the work is durable on the remote.
