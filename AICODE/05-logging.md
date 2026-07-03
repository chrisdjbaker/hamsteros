# 05-logging.md
Persistent logs and observability — so you can answer "what happened?" without asking the user.

Live console output is not evidence. By the time you need it, it's gone. Capture everything to disk; inspect from disk.

---

## 1. The core rule

**Before asking the user anything about a failure, inspect the logs you've already captured.**

If the answer isn't in the logs, the gap is your logging — fix that, then reproduce, then inspect again. Most "I don't know what happened" moments are actually "I didn't capture what happened."

---

## 2. The two log surfaces

Every project with runtime behavior should have:

- **`log.md`** — human-readable, chronological engineering log. What you did, what you decided, what you observed. One file at the project root. Append-only narrative.
- **`logs/`** — machine-readable per-subsystem logs. Stdout/stderr/exit code captures from real processes.

`log.md` is for the next human (or AI) to understand the project's history.
`logs/` is for debugging specific failures.

---

## 3. log.md format

Each entry:

```
## YYYY-MM-DD HH:MM — <one-line title>

What changed:
- bullet
- bullet

What was verified:
- command/test that ran, result

Notes / decisions / open issues:
- ...
```

Write entries when:
- A step is completed
- An architectural decision is made
- A non-obvious bug is fixed
- A limitation or deferred item is recorded
- The plan changes

Don't write entries for trivial edits. log.md is signal, not a commit log.

---

## 4. logs/ structure

```
logs/
  <subsystem>/
    <process>-latest.log
    <process>-latest.stderr.log
    <process>-YYYYMMDD-HHMMSS.log     # optional historical
```

Common subsystems (only create folders for what the project actually has):

- `logs/backend/`, `logs/frontend/`, `logs/api/`
- `logs/database/`, `logs/storage/`
- `logs/worker/`, `logs/jobs/`
- `logs/build/`, `logs/tests/`
- `logs/scripts/` — for one-off CLI runs
- `logs/crashes/` — keep these forever

The `-latest` symlink/file always points to the most recent run. Older runs can be timestamped or rotated as needed.

---

## 5. Capture everything that runs

Every long-running process and every meaningful CLI invocation should write to `logs/`. Capture:

- Stdout
- Stderr (separately — they have different purposes)
- Exit code
- Start/end timestamps
- The command that was run

Common patterns:

```bash
# Capture both streams to one file with a timestamp prefix
some-command 2>&1 | ts '[%Y-%m-%d %H:%M:%S]' | tee logs/sub/cmd-latest.log

# Background process with separate streams
nohup some-server >logs/sub/server-latest.log 2>logs/sub/server-latest.stderr.log &
```

If a tool only prints to a console, wrap it. If a framework has its own logger, configure it to write to `logs/`.

---

## 6. What to log at runtime

**On startup:**
- Mode (dev / prod / test)
- Bound ports
- Config loaded (with secrets redacted)
- Connected dependencies (DB, cache, storage, etc.)
- Version / commit hash

**On normal operation:**
- Requests/responses with status codes
- Job starts/ends with duration
- Significant state transitions
- Warnings and retries (with reason)

**On failure:**
- Stack trace
- Error message
- Inputs that triggered the failure (redacted)
- The operation that failed

**On shutdown:**
- Reason (signal, error, normal)
- Any cleanup that ran or was skipped

---

## 7. Secrets

Logs must never contain:
- Passwords, tokens, API keys
- Session cookies, JWTs in full
- Private keys
- PII (emails, names, addresses) unless the system specifically needs it
- Anything an attacker could use if they read the log

If logging a struct that might contain a secret, redact at the log boundary. Don't trust upstream code to have stripped them.

---

## 8. Health and readiness

For services, expose at minimum:

- A liveness check: "is the process alive" (no dependency calls)
- A readiness check: "can the service do real work" (pings critical dependencies)

These should be:
- Cheap (call them on every load balancer probe)
- Safe (no side effects)
- Specific (the readiness check tells you which dependency failed, not just `false`)

Examples: `GET /health`, `GET /ready`, `npm run healthcheck`, `curl unix:///var/run/foo.sock/health`.

---

## 9. Smoke tests

Every project with runtime behavior should have one or more smoke-test paths — fast, end-to-end checks that answer "is the most basic workflow working?"

Examples:
- A script that starts the app, hits the health endpoint, makes one request, asserts the response, shuts down
- A test that imports the main module and exercises the happy path
- A curl-based integration check committed to the repo

The smoke test is the first thing you run after a restart, after a deploy, and after any change that touches startup or core flows.

---

## 10. Inspectable signals

Design the system so failures explain themselves. For each new subsystem, ask:

1. How will I know it started correctly?
2. How will I know its dependencies are reachable?
3. How will I know the main workflow works?
4. How will I know when it fails?
5. How will I know **where** it failed (which subsystem)?
6. How will I know a fix actually fixed it?

If any answer is "I'd ask the user" or "check the console," improve the observability before continuing.

---

## 11. The troubleshooting loop

```
reproduce → inspect logs → identify subsystem → identify evidence →
implement fix → rerun → confirm logs show success → record in log.md
```

Don't skip "reproduce" and don't skip "confirm." Trying a fix without a reliable repro is guessing. Declaring success without re-checking the logs is faith.

---

## 12. Lightweight by default

Don't over-engineer. Most projects need:

- Stdout/stderr capture for the main process (or main entry — applies to libraries with example apps, CLIs, services)
- A `log.md` that gets updated when something interesting happens
- One health endpoint **if the project is a long-running service** (skip for libraries, CLIs, one-shot scripts, desktop apps without a service component)
- One smoke test (cross-ref §9 — for a service this hits the health endpoint; for a CLI it runs `--help` or the happy-path command; for a library it imports and calls a public function)

You can add structured logging, distributed tracing, dashboards, and metrics later when there's a real reason. Until then, simple beats clever.
