# 08-debugging.md
Structured debugging when something fails.

Most debugging goes wrong because the assistant tries fixes before understanding the failure. This file is the workflow that prevents that.

---

## 1. The core rule

**Understand the failure before trying to fix it.**

Understanding means: you can describe what went wrong, why it went wrong, and how a fix would address the cause — not just suppress the symptom.

If you can't describe those three things, you're not ready to make changes. Gather more evidence first.

---

## 2. The debug loop

```
reproduce → isolate → hypothesize → test the hypothesis →
implement minimal fix → verify → record
```

Don't skip "reproduce" and don't skip "verify."

---

## 3. Reproduce first

Before any fix, get the failure into a state you can trigger on demand:

- The exact command, request, or interaction that fails
- The specific input that triggers it
- The specific environment (branch, deps installed, services running)
- The specific symptom (error message, wrong output, missing behavior)

If the failure isn't reproducible, your first task is to make it reproducible. A flaky failure with no repro is harder to fix than a consistent one — but you still need to be able to know whether your fix worked.

---

## 4. Isolate the failing subsystem

A failure crosses many subsystems on its way to the symptom. Find the one actually broken.

For a full-stack failure, work the chain:
1. Frontend / client logs
2. Browser network tab equivalent (request/response)
3. Backend / API logs
4. Database / storage logs
5. External service logs

For each layer, ask: "did the request arrive correctly? did this layer produce the right output?" The first layer that says "no" is your subsystem.

---

## 5. Hypothesize before changing code

Once you've isolated the subsystem, form a specific hypothesis:

> "I think X is happening because Y, which would explain Z."

Not:

> "Let me try changing this and see what happens."

Random changes occasionally work and almost always leave the codebase worse. A specific hypothesis tells you what evidence would confirm or rule it out.

---

## 6. Test the hypothesis with the smallest change

Make the smallest change that would prove or disprove the hypothesis. Often this is:

- Adding a log line
- Hard-coding a value to skip a code path
- Running the failing component in isolation
- Reading the actual content of a config / env / file you assumed was correct
- Comparing the failing case against a working case

Don't refactor while debugging. One change at a time, focused on the question.

---

## 7. Common failure modes — check these first

Before deep-diving, run through the obvious:

**Stale state**
- Cached deps (`node_modules`, `.cache`, `dist/`)
- Cached build (force rebuild)
- Old service still running on the port you think is yours
- A previous DB migration not yet applied — or already applied to the wrong DB
- Browser tab on an old version (hard reload)

**Wrong environment**
- Wrong branch checked out
- `.env` not loaded, or pointing at the wrong values
- Wrong database URL
- Wrong API base URL
- Production credentials in dev (or vice versa)

**Mismatched expectations**
- Schema vs code mismatch (you renamed a column, code still uses old name)
- API contract mismatch (frontend expects v2, backend serves v1)
- Type drift (TypeScript types out of sync with runtime data)
- Time zone or locale assumptions

**Recent changes**
- `git log -10` and `git diff HEAD~5..HEAD` — what changed lately?
- Bisect if you can identify a known-good commit (`git bisect`)

90% of bugs are in this list. Check before going deeper.

---

## 8. When you're stuck

If repeated attempts haven't worked:

1. **Stop attempting fixes.** Each failed fix muddies the picture.
2. **Restate the problem.** Write down what's failing, what you've tried, what evidence you have. The act of writing often surfaces what you're missing.
3. **Question your assumptions.** What did you take for granted that you haven't actually verified?
4. **Get fresh evidence.** Re-read logs, re-run with more verbose output, add diagnostics.
5. **Ask for the minimum unknown.** If the user has information you can't get (e.g., "what does the staging server's log say"), ask for that one thing.

Don't enter a blind retry loop. Three failed fixes means stop and re-think.

---

## 9. Don't suppress symptoms

Catching and ignoring an error makes the symptom go away but leaves the cause. Same for setting a config to bypass a check, hard-coding a value, or commenting out a test.

These are sometimes legitimate:
- The error is from a third-party system you can't fix and the failure is non-fatal
- The check is wrong and the bypass is the actual fix
- The test is testing the wrong thing

But "make the red go away" is not a debugging strategy. Make sure you understand what the symptom was before you suppress it.

---

## 10. The fix log

When you fix a non-trivial bug, record in `log.md`:

- What was failing
- What the actual cause was
- The fix
- The verification (test, smoke check, manual repro that now succeeds)
- Anything that surprised you

Future sessions will hit similar bugs. Your log entry might save them.

---

## 11. Final standard

```
reproduce → isolate → hypothesize → minimal change → verify → record
```

If you can't describe the failure, the cause, and how the fix addresses the cause, you're guessing. Gather evidence first.
