# 06-artifacts.md
Inspect outputs directly. Don't trust exit codes.

A command that exited 0 may still have produced wrong output. A test that passed may not have run the assertion you think it did. A build that finished may have produced a stale or empty artifact. Open the file and look.

---

## 1. The core rule

**If your work produced an artifact, inspect the artifact.**

Artifacts include:
- Built apps, bundles, binaries
- Generated files (PDFs, images, reports, exports, archives)
- Database rows you just inserted/updated
- Files written by a script
- API responses
- Log files from a process you started
- Test reports
- Compiled CSS/JS
- Generated migrations

If you can read it, read it. If you can render it, render it. If you can hash it and compare, hash it and compare.

---

## 2. Why exit codes lie

A passing exit code only means "the process didn't return non-zero." It doesn't mean:

- The output is correct
- The output exists at the path you expected
- The output isn't empty
- The output isn't from a previous run (cached / stale)
- The right side effects happened (DB rows written, files moved, emails sent)
- No silent fallback path was taken

Many tools return 0 for "ran without crashing," not "produced a correct result." Test runners that find no tests often exit 0. Bundlers that produce empty output often exit 0. Migrations that did nothing often exit 0.

---

## 3. Minimum verification per artifact type

**Files (any)**
- Exists? (`test -f`, or whatever your tool offers)
- Size is non-zero?
- Content matches expectations? (read first/last N bytes, or full file if small)

**Built bundles / binaries**
- File exists at expected path
- Size is reasonable (if 100 bytes vs the expected 2MB, something failed silently)
- Was rebuilt this run (compare mtime vs build start)

**PDFs / docs / images**
- Open and look. Page count, dimensions, presence of expected content
- Where possible, render a thumbnail or extract text

**API responses**
- Status code is what you expected (200 vs 201 vs 204 — match the spec)
- Response body shape matches (keys present, types right)
- Data is what was requested (not cached, not stub)

**Database changes**
- Query for the row(s) you just wrote
- Check both presence and values
- Check the count if you wrote N rows

**Migrations**
- Schema query confirms the new table/column/index exists
- Existing data still queryable
- Down migration would actually undo it (if you support down)

**Logs**
- Open and read after the action. Did the expected lines appear? In the expected order?

---

## 4. Build verification specifically

Builds fail silently more than any other operation. After a build:

1. Confirm the output directory was rebuilt (mtime newer than build start)
2. Confirm the expected entry files exist
3. Confirm sizes are sane (compare against last known-good if available)
4. Smoke test the artifact (load the bundle in the runtime, run the binary, etc.)

A "successful" build that produced last week's output is worse than a build that errored — at least the error tells you something is wrong.

---

## 5. Test verification specifically

A test command that exits 0 might mean:
- All tests passed ✓
- No tests were found
- Tests were filtered out
- A test passed because the assertion was wrong
- A test passed because a setup hook silently bailed

Always read the report:
- How many tests ran?
- Did the count match expectations?
- Did the specific test you wrote/changed run?
- For a failing test you "fixed," does its line specifically show as passing?

---

## 6. Side-effect verification

If your code is supposed to *cause* something (write a file, send a request, update a DB, emit an event), verify the effect happened.

- Wrote a file? `ls` it.
- Updated a DB row? `SELECT` it.
- Triggered a webhook? Check the receiver's log.
- Emitted a metric? Query the metric store.
- Invalidated a cache? Test that the next read miss is observed.

Don't trust your code to have done what its name claims.

---

## 7. When you can't inspect

Some artifacts genuinely can't be inspected from your environment (a deployed service in a network you can't reach, a binary for an OS you don't have, a UI screen you can't render).

Be explicit:

> "I built `dist/app.js` (1.2 MB, mtime updated). I can't run it in this environment because it requires a Windows runtime. Suggested verification on your side: run `dist/app.exe` and confirm it prints 'ready' on startup."

Don't claim verification you didn't do. Name the gap and propose how to close it.

---

## 8. Stale artifact suspicion

If you're verifying something and the result looks too good to be true (test passes when you expected a failure, build succeeds with code that shouldn't compile, query returns the row you didn't insert), suspect a stale artifact:

- Cached test results
- A previous build still on disk
- A different process serving the request
- An old DB connection pointing to last week's data

Force a fresh run before celebrating. `rm -rf dist/` and rebuild. Restart the service. Connect to the right DB.

---

## 9. The verification log entry

When you verify an artifact, log it concisely:

```
Verified: dist/main.js exists (1.4 MB, built at 14:32:01),
loads in node REPL without error, exposes expected `start()` export.
```

Concrete > vague. "Verified" alone is not a log entry.

---

## 10. Final standard

```
do the work → inspect the result → confirm it matches expectations →
log what you confirmed
```

If you didn't open the artifact, you didn't verify the work.
