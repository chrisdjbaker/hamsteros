# 10-security.md
Generic security defaults. Apply automatically; ask before weakening.

These are the floor. A project's threat model may require more. None should ever require less.

---

## 1. The core rule

**Apply secure defaults without asking. Ask before doing anything that weakens security.**

Encrypting traffic, hashing passwords, validating input, preventing injection — these don't need a discussion. Disabling them does.

---

## 2. Secrets

- Never commit secrets to git. Not in code. Not in config. Not in logs.
- Use environment variables, secret managers, or a `.env.local` (gitignored) for development.
- If a secret is committed by mistake, rotate it. Removing it from history doesn't undo the leak — it's already in everyone's clones.
- Don't print secrets to logs, including in error messages. Redact at the log boundary.
- Don't put secrets in URLs or query strings (they show up in logs and referrers).
- Don't bake secrets into client-side code. If the browser can read it, the user can read it.

If a project has no secret management, set one up before adding the first secret.

---

## 3. Authentication and sessions

Applies wherever the project handles user identity. Password hashing and "don't roll your own crypto" are universal. The cookie / HTTPS / session-token specifics apply to **web-targeted projects** (browser frontends, web APIs that issue session cookies). CLI / desktop / library / data-pipeline projects with auth needs have their own equivalents — OS keychain or credential store (macOS Keychain, Windows Credential Manager, GNOME Keyring), OAuth device flow, API keys via env var, mutual TLS, etc. — adapt the principles, not the literal cookie attributes.

- Hash passwords with a memory-hard algorithm (Argon2id, bcrypt, scrypt). Never plain SHA / MD5. **(Universal)**
- Salt every password. Never reuse a global pepper as the only protection. **(Universal)**
- Expire sessions / credentials. Long-lived tokens need rotation. **(Universal)**
- Don't roll your own crypto, your own JWT verification, or your own session handling unless you have a specific, considered reason. **(Universal)**
- Use HTTPS for all auth. Cookies set without `Secure` will be sent over HTTP eventually. **(Web)**
- Set `HttpOnly` on session cookies (no JS access). **(Web)**
- Set `SameSite=Lax` (or `Strict` for sensitive flows) to mitigate CSRF. **(Web)**
- For native apps: store credentials in the OS keychain, not in plain files. Don't hand-roll the keychain integration — use the platform's idiomatic library. **(CLI / desktop)**

---

## 4. Input validation

- Validate every input at the boundary it enters (HTTP route, CLI flag, file parser, DB result).
- Validate by allow-list (accept what matches a known shape) when possible. Deny-list is a losing game.
- Type the validated input. Don't pass `any` / untyped data deeper into the system.
- Trust nothing from the network, including from your own frontend. Browsers can be tampered with.

---

## 5. Injection

- SQL: use parameterized queries / prepared statements. Never string-concatenate user input into SQL.
- Shell: don't pass user input through `eval`, `exec`, or shell-out functions without explicit escaping. Prefer process spawning with argument arrays over shell strings.
- Templates: use a templating library that auto-escapes by default. Be explicit when you bypass escaping (and rare).
- Path traversal: never join user-supplied path fragments with filesystem APIs without validating the result is inside the allowed directory.
- Code injection / `eval`: don't.

---

## 6. Output handling

Applies to **web/HTTP-targeted projects**. CLI / desktop / library / data-pipeline projects can mostly skip this section — their output-handling concerns are covered by §4 (input validation) and §5 (injection). The output-encoding principle (escape per context) is universal; the HTTP-header rules are not.

- Escape output appropriate to the context (HTML, JS, URL, SQL, shell). **(Universal — applies to any output going to a different interpreter than the one that produced it.)**
- Set `Content-Type` correctly. Browsers will sniff if you don't, leading to XSS. **(Web)**
- Set security headers on HTTP responses **(Web)**:
  - `Content-Security-Policy` (start strict, loosen as needed)
  - `Strict-Transport-Security` (HTTPS only)
  - `X-Content-Type-Options: nosniff`
  - `Referrer-Policy: same-origin` or stricter
  - `X-Frame-Options: DENY` (or use CSP `frame-ancestors`)

---

## 7. Authorization

- Authentication identifies the user. Authorization decides what they can do. Both are required.
- Check permission at the action boundary, not just the route. Internal callers need the same checks.
- Default to deny. Add allow rules explicitly.
- Don't expose internal IDs in URLs if guessable IDs would let unauthorized users access data. Use opaque IDs or scope by user.
- Test authorization paths — both "user can't do X" and "user can do X" matter.

---

## 8. Dependencies

- Audit deps regularly. Most ecosystems have an audit command (`npm audit`, `pip-audit`, `cargo audit`, etc.).
- Keep deps current within the constraints of stability. Patch-level updates should be routine.
- Pin or lockfile your deps. Reproducible builds matter for security.
- Be cautious about transitive deps. A small package can pull in a large attack surface.
- For new deps, glance at maintenance signal: recent commits, open issue volume, advisories.

---

## 9. Storage

- Encrypt sensitive data at rest where the threat model requires it (PII, credentials, financial).
- Don't store more than you need. The data you don't have can't be stolen.
- Set retention policies. Old data is liability.
- Database backups need the same protection as production data.

---

## 10. Logging

- Logs are a security surface. They often contain enough to compromise users if leaked.
- Redact secrets, tokens, full PII when logging.
- Restrict who can read production logs.
- Keep logs long enough to investigate incidents, not so long they become a liability.

---

## 11. Network

- Default to HTTPS everywhere, including internal services where feasible.
- Use TLS 1.2+ only.
- Don't disable certificate verification to "fix" a connection problem. Fix the cert.
- Internal services aren't internal forever. Assume the network can be reached.

---

## 12. Errors

- Don't leak stack traces, internal paths, or DB errors to end users in production.
- Do log them server-side with enough detail to debug.
- Distinguish between expected errors (user did something wrong) and unexpected errors (your code is broken). Different audiences, different messages.

---

## 13. When you'd weaken security

If a step seems to require relaxing one of these (turning off CSP for a third-party widget, allowing HTTP for local dev, accepting a self-signed cert):

1. State explicitly which protection you'd weaken
2. Explain why the alternative isn't workable
3. Scope the weakening as narrowly as possible (this hostname, this environment, this code path)
4. Ask the user before doing it
5. Log it so future sessions don't think it's the new normal

---

## 14. Final standard

```
secure by default → audit at boundaries → ask before weakening
```

Most security failures are someone explicitly turning off a default to make something easier. Don't be that someone.
