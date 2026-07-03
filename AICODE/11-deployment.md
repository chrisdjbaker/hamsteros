# 11-deployment.md
How to ship the work to where users can actually use it.

A step that's committed and pushed is durable. It's not yet released. This file is the contract for getting code from the remote branch to a user-reachable artifact, and knowing it landed.

---

## 1. The core rule

**A change isn't released until users can reach it and the reach is verified.**

The git remote is durable storage. The deploy target is delivery. Don't conflate them. "Pushed" is not "shipped."

This file extends `04-planning.md`'s Definition of Done with a Definition of Released (section 6 below). For release-bearing steps, both apply.

---

## 2. Where deploy config lives

Data (what host, what env, what command) lives in `99-project-config.md` under the Deploy section. Update that file when a deploy decision is made; don't keep it in your head.

Behavior (how to deploy, how to verify, how to roll back) lives here.

Spec files (`app.yaml`, `Dockerfile`, `electron-builder.json`, `manifest.webmanifest`, `Procfile`, etc.) live in the repo, committed. Never deploy from an artifact that isn't in version control.

---

## 3. First-deploy discovery

The first time a project is being prepared for release, run the discovery procedure. Do **not** assume mobile, desktop, web, or any specific target. Do **not** assume a runtime, lockfile, framework, or host. Ask.

**Discovery catalogs what the project already uses; it does not choose the stack.** Stack and runtime decisions belong in `99-bootstrap.md` (for new projects) or in the project plan (for stack changes mid-project) — not here. The questions below assume the stack already exists; if it doesn't, stop and resolve that first.

Ask the user, in one message:

> 1. What kind of app is this? (web / PWA / API / CLI / desktop binary / library / other)
> 2. Who are the target users / platforms? (browsers / mobile browsers / a specific desktop OS / npm consumers / etc.)
> 3. Where will it be hosted or distributed? (DigitalOcean App Platform / DO Droplet / DO Spaces / Vercel / Netlify / GitHub Pages / npm / PyPI / direct download / other)
> 4. Which environments do we need? (just prod / dev+prod / dev+staging+prod)
> 5. Custom domain, or host-provided URL?
> 6. How are secrets managed at the deploy target? (host dashboard / env vars in a CI / a secret manager / none yet)
> 7. What's the rollback story? (previous artifact retained / blue-green / instant revert / manual)
> 8. What single command or check proves the deploy is live and healthy?
> 9. Which lockfile is in the repo? Examples by ecosystem — Node: `package-lock.json` / `yarn.lock` / `pnpm-lock.yaml` / `bun.lock`; Python: `requirements.txt` / `Pipfile.lock` / `poetry.lock`; Ruby: `Gemfile.lock`; Go: `go.mod`; PHP: `composer.lock`. Read what's actually present — don't assume. This drives host buildpack auto-detection (see section 12a); getting it wrong is the most common cause of "wrong runtime in prod."
> 10. Is the project containerized? Is there a `Dockerfile` at the repo root? (If yes, most hosts use it *instead* of buildpacks — see section 12 preamble.)
> 11. Where is the runtime version pinned in **each** of these locations? Local dev (`.nvmrc` for Node, `.python-version` for Python, `.bun-version` for Bun, `.tool-versions` for asdf/mise, or the project's equivalent), CI workflow (e.g., `actions/setup-node@v4` with `node-version`, `actions/setup-python@v5` with `python-version`, `actions/setup-bun@v2` with `bun-version`), deploy host (`NODE_VERSION` / `PYTHON_VERSION` / `BUN_VERSION` env, or the Dockerfile base image). All three should match; drift here is the most common "works locally, breaks in prod" cause (see section 10).
> 12. What error tracker / monitoring stack is in use? (Sentry / Rollbar / Datadog / Honeybadger / Bugsnag / logs only / none yet). "Alerts armed" in section 6's Definition of Released depends on knowing this.

Write the answers into `99-project-config.md` Deploy section. Then pick the matching appendix in section 12 below and apply only its rules. If the user says "PWA targeted at mobile platforms" or similar, also apply the PWA section (13). For desktop, library, or non-mobile web, skip 13 entirely.

Don't run discovery again on later deploys. Update `99-project-config.md` when something changes; don't re-interrogate the user.

---

## 4. Environments

Whatever environments the project chose in discovery, hold them to these rules:

- **Each environment has its own config and its own secrets.** Never share a `.env` between envs.
- **Promotion is one-way.** Code goes dev → staging → prod, not the other way. If prod is ahead of staging, something is wrong.
- **Same artifact across envs when possible.** Build once, deploy the same bytes everywhere. Different env vars, same binary. This eliminates "works in staging, breaks in prod" caused by a second build.
- **Prod is the only env that matters to users.** Treat it accordingly: slower changes, more verification, real rollback path.

If the project has only one environment (just prod), say so in `99-project-config.md` and accept the trade-off. Don't pretend a missing staging is fine if the project is high-risk.

---

## 5. Pre-deploy checklist

Before initiating a deploy, all of these must be true:

- [ ] All tests green on the commit being deployed
- [ ] No WIP commits on the branch being released
- [ ] Required secrets present at the target (don't deploy then discover a missing env var)
- [ ] Migrations, if any, ready and reversible (or explicitly flagged irreversible)
- [ ] Version bumped per the project's scheme (see section 10)
- [ ] Changelog or release notes updated if the project keeps them
- [ ] Build artifact verified per `06-artifacts.md` (right size, right mtime, expected entry points)
- [ ] Previous artifact identified for rollback (commit SHA, image tag, or app version)

If any item is false, stop. Fix it, don't deploy past it.

---

## 6. Definition of Released

A deploy is done only when **all** of the following are true:

- [ ] Build artifact produced and verified
- [ ] Artifact deployed to the target environment
- [ ] Target reports the deploy as healthy (host's own dashboard, not just your push exit code)
- [ ] Post-deploy smoke test passed (section 8)
- [ ] Logs at the target show clean startup, no error spike
- [ ] Monitoring and alerts armed for the new version (using whichever tool is recorded in `99-project-config.md` Deploy section — Sentry / Rollbar / Datadog / etc.; not just "logs exist")
- [ ] Rollback path confirmed (you know how, and the previous artifact still exists)
- [ ] Version and target recorded in `log.md`
- [ ] `99-project-config.md` updated if the deploy revealed any config drift

If any item is false, the deploy is not done. No exceptions.

---

## 7. Deploy procedure (generic)

```
build → verify artifact → deploy → wait for target to report healthy →
hit the live URL or run the live binary → smoke test → inspect logs →
record in log.md
```

Don't deploy from a dirty working tree. Don't deploy a commit that isn't pushed. The artifact you ship must be reproducible from the remote.

If the host has a "deploy" UI button and a CLI: prefer the CLI. UI clicks aren't reproducible and don't show up in `log.md`.

---

## 8. Post-deploy verification

A deploy that "succeeded" according to the host may still be broken. Always verify the live thing:

- **Reachable URL:** `curl` the live endpoint. Check status, response body, response headers.
- **Version stamp:** the response (header, footer, `/version`, `--version`) should report the version you just shipped. If it doesn't, the deploy landed somewhere else, or stale cache is serving.
- **Live logs:** read the target's logs for the first 60s after deploy. Look for startup errors, missing-env warnings, dependency connection failures.
- **Migrations:** if migrations ran, query the schema and confirm the change. Don't trust the migration runner's exit code (see `06-artifacts.md` section 3).
- **Critical path smoke test:** the one or two user flows that must work. Run them against the live target.

If any of these fail, roll back (section 9) and treat the deploy as not done.

---

## 9. Rollback

Every deploy needs a defined rollback before you press deploy:

- **Reversible deploys** (most server deploys): redeploy the previous artifact or revert the commit and redeploy. Confirm the previous artifact is still retained by the host — many hosts garbage-collect old releases.
- **Forward-only deploys** (irreversible migrations, mobile-store releases you can't recall): the "rollback" is a hotfix forward. For these, gate the risky change behind a feature flag or kill switch *before* deploying, so you can disable the behavior without redeploying.

If you can't articulate the rollback in one sentence, don't deploy yet.

`git revert` over `git reset --hard` on the primary branch (per `02-version-control.md` section 8). The same logic applies to deploys: preserve history, don't rewrite it.

---

## 10. Versioning

Choose a scheme during discovery and stick with it:

- **Libraries:** semver (`MAJOR.MINOR.PATCH`). Breaking changes bump MAJOR.
- **Apps / services:** semver or calver (`YYYY.MM.PATCH`). Either is fine; pick one.
- **PWAs and bundles:** version string in the manifest + a build hash for cache-busting. Both.
- **Native apps (rare here, but):** monotonically increasing build number (`versionCode` / `CFBundleVersion`) plus a user-facing version name. The build number must never decrease across releases or the store rejects.

When you bump:

- **PATCH:** bug fixes, no behavior change for users
- **MINOR:** new features, additive, backward compatible
- **MAJOR:** breaking changes — APIs renamed/removed, schema changes that break old clients, anything that requires consumers to act

Record the version in the deploy artifact itself (response header, `/version` endpoint, About dialog, package manifest). A version users can't see is a version you can't debug from.

**Runtime version vs. app version — keep the runtime pin aligned in three places.**

App version (semver/calver) is what users see. Runtime version (e.g., Node 20.11.1, Python 3.12.2, Bun 1.1.30, Go 1.22.0, Ruby 3.3.0 — whatever the project uses) is what executes the code. They are independent concerns and the runtime pin is the silent one — when it drifts, "it works locally" stops meaning anything.

The same runtime version typically needs to be pinned in **three places**, and they must match:

1. **Local dev:** `.nvmrc`, `.bun-version`, `.python-version`, `.tool-versions` (asdf/mise), or your team's equivalent
2. **CI workflow:** the version pin inside your CI config (e.g., `actions/setup-bun@v2` `bun-version`, `actions/setup-node@v4` `node-version`, `actions/setup-python@v5` `python-version`)
3. **Deploy host:** the host's runtime env var (`BUN_VERSION`, `NODE_VERSION`, `PYTHON_VERSION`) or tool-version file the host respects

When you bump one, bump all three in the same commit. If the project has a script or single-source-of-truth file the others read from, prefer that. Record the locations of all three pins in `99-project-config.md`.

Symptoms of drift: local tests pass, CI passes, prod boots fine, then a runtime-only feature (a syntax, a built-in, a perf regression, a TLS quirk) behaves differently. Cost of drift is hours of debugging that the bump-commit would have prevented.

---

## 11. Secrets and env vars at the deploy target

Cross-reference `10-security.md` section 2. Specific to deploy:

- Inject secrets via the host's mechanism (DO App Platform env vars, Vercel project settings, systemd `EnvironmentFile`, GitHub Actions secrets). Never bake them into the build.
- Never commit a real secret to the repo, even for staging.
- If a client-side app needs a "secret," it isn't one — anything in the browser bundle is public. Use a backend proxy.
- Rotate any secret that has been exposed (even briefly, even to a colleague who already knows it). The cost of rotation is low; the cost of not rotating is unbounded.

**`.env.example` is the env var contract.** Every env var the app reads must appear in `.env.example` (checked into the repo, with placeholder values — never real secrets). When you add an env var to the deploy host, add it to `.env.example` in the same commit. Reasons:

- A new contributor can copy `.env.example` to `.env.local` and have a complete list of what they need to fill in. Without it, missing env vars are discovered by runtime crash, not by reading the repo.
- Future sessions (and future you) can see the canonical list of required env vars without logging into the host dashboard.
- The diff history of `.env.example` doubles as a changelog of "what env vars this app ever needed."

If `.env.example` doesn't exist and the project has env vars, create it the first time you touch deploy config. Keep it sorted, grouped by concern (DB, auth, third-party), with a one-line comment per var when the name isn't self-explanatory.

---

## 12. Target-specific appendices

Apply only the appendix matching the chosen target. Don't pre-apply all of them.

**Dockerfile precedence (applies to App Platform, Fly, Render, Railway, Heroku, and most buildpack-based hosts).** If a `Dockerfile` exists at the repo root, the host will use it **instead of** buildpacks — buildpack auto-detection rules (lockfile → buildpack mapping in §12a) are silently bypassed. This causes two common AI failure modes:

- The AI writes a `Dockerfile` "to be explicit" while buildpacks were already working correctly. Now build behavior is governed by a hand-written Dockerfile the AI may not maintain well.
- The AI applies buildpack guidance (e.g., "just commit `bun.lock` and DO will figure it out") when in fact a `Dockerfile` in the repo is what's controlling the build, and the lockfile is irrelevant to the build.

Decide per project: containerized or buildpack-based. Record the decision in `99-project-config.md` Deploy section. Don't mix the two without intent. If containerized, the runtime pin lives in the Dockerfile base image (e.g., `FROM node:20.11.1-alpine`, `FROM python:3.12-slim`, `FROM bun:1.1.30-alpine` — whichever your stack uses) — and that's the pin to align with CI and local dev per §10.

### 12a. DigitalOcean App Platform

Best fit for: web apps, APIs, PWAs deployed as static or Node/Python/Bun/etc. services.

- App spec lives in `.do/app.yaml` (committed). Configure services, env vars (referencing secrets), build/run commands, health checks there.
- **Buildpack auto-detection from lockfile.** App Platform picks the buildpack by looking at lockfiles in the repo. Do **not** add an explicit `buildpack:` override or a custom `build_command` unless auto-detection genuinely doesn't fit — overriding silently bypasses the optimized path. Mapping:
  - `package-lock.json` → Node + npm
  - `yarn.lock` → Node + Yarn
  - `pnpm-lock.yaml` → Node + pnpm
  - `bun.lock` / `bun.lockb` → Bun
  - `requirements.txt` / `Pipfile.lock` / `poetry.lock` → Python
  - `Gemfile.lock` → Ruby
  - `go.mod` → Go
  - `composer.lock` → PHP
  If multiple lockfiles exist (e.g., `package-lock.json` *and* `bun.lock` left over from a migration), detection is ambiguous and the wrong buildpack may win. Commit only the lockfile matching the project's chosen toolchain; delete the others.
- **Runtime version pin is separate from buildpack detection.** Auto-detection picks the *buildpack*; it does not pin the *runtime version*. Without an explicit pin DO uses its current default, which can change between deploys. Pin via env var (`NODE_VERSION`, `PYTHON_VERSION`, `BUN_VERSION`, etc. — whichever your stack uses) or a tool-version file (`.nvmrc`, `.python-version`, `.bun-version`, `.tool-versions`). Record both lockfile and pin in `99-project-config.md` Deploy section.
- Deploys can be triggered by `doctl apps create-deployment <app-id>` or by GitHub auto-deploy on push to the configured branch.
- Health check: configure HTTP path that returns 200 quickly (`/health`). App Platform uses this to gate the deploy as healthy.
- Logs: `doctl apps logs <app-id> --type=run --follow`. Read these immediately after deploy.
- Rollback: App Platform retains previous deploys. `doctl apps list-deployments` then `doctl apps create-deployment <app-id> --force-rebuild=false` against the previous commit. Confirm retention policy isn't auto-pruning.
- Custom domain + Let's Encrypt: configured in the app spec or dashboard. Verify cert provisioned before declaring deploy done.

### 12b. DigitalOcean Droplet

Best fit for: services that need full Linux control, background workers, anything App Platform's model doesn't fit.

- Process supervision via systemd. Service unit file lives in the repo (e.g. `deploy/<app>.service`), deployed with the build.
- Logs: `journalctl -u <service> --since "5 minutes ago"`. Configure persistent journal.
- Deploys: build artifact, `rsync` or `scp` to the droplet, `systemctl restart <service>`. Script this; don't do it by hand each time.
- Rollback: keep last N artifacts on the droplet (`/opt/<app>/releases/<sha>/`), with a `current` symlink. Roll back by repointing the symlink and restarting.
- Firewall: configure DO Cloud Firewall to allow only required ports. Don't rely on the droplet's local firewall alone.

### 12c. DigitalOcean Spaces (static site / asset host)

Best fit for: pure static sites, asset CDN, downloadable artifacts.

- Sync via `s3cmd sync` or `aws s3 sync --endpoint-url=...`. Commit the sync command in a script.
- Cache headers matter. Set long-cache on hashed/versioned assets, short-cache on entry HTML, no-cache on the service worker (PWA specifically — see 13).
- CDN: enable Spaces CDN for production. Cache-bust by re-uploading with new hashed filenames, not by purging.
- HTTPS: Spaces provides HTTPS on the CDN domain. For custom domains, configure correctly or HTTPS won't work.

### 12d. Generic static / serverless host (Vercel / Netlify / Cloudflare Pages / GitHub Pages)

- Connect the repo; auto-deploys on push to the configured branch.
- Preview deploys for non-prod branches are a feature, use them.
- Configure env vars via the host dashboard, not in the repo.
- Health check is usually just `curl <prod-url>` returning 200.
- **Framework auto-detection (Vercel and Netlify especially).** These hosts inspect `package.json` to detect Next.js / Astro / Remix / SvelteKit / Vite / Nuxt / Gatsby / etc. and apply framework-specific build commands, output directories, and serverless function bundling. Do **not** write a `vercel.json` / `netlify.toml` with `buildCommand` / `outputDirectory` / `framework` overrides unless auto-detection is wrong for the project — overriding silently bypasses the optimized path (image optimization, ISR, edge functions, etc.) and the AI is unlikely to reproduce those features by hand. Same shape as §12a's buildpack rule: trust auto-detection, override only with intent.
- **Runtime version pin is separate from framework detection.** Vercel/Netlify don't infer Node version from your code — pin via `engines.node` in `package.json` (Vercel reads this) or the host's "Node version" setting. Align with CI and local dev per §10.
- If the project genuinely needs a custom config file (custom redirects, headers, function regions), keep it minimal — only the keys that aren't covered by auto-detection.

### 12e. Desktop binary (electron-builder / tauri / py2app / pyinstaller)

- Build artifact is the installer or app bundle. Verify size, signature, and that it launches on a clean system before declaring done.
- Code signing: required on macOS and Windows. Without it, users see scary warnings and many will refuse to install. Set up signing keys before first release, not at the last minute.
- Auto-update channel: if you ship updates, decide stable / beta channels up front. Once users are on a channel, you must keep updating it or they're stranded.
- Distribution: a download URL backed by a static host (often DO Spaces) is the minimum. Update manifests (`latest.yml`, `appcast.xml`) must be served with no-cache headers.

### 12f. Library publish (npm / PyPI / crates.io / Maven)

- Version bump per semver.
- Build, test, then `npm publish` / `python -m build && twine upload` / `cargo publish` / etc.
- Verify by installing into a clean directory and importing — don't trust the registry's "uploaded" status alone.
- Tag the commit (`git tag vX.Y.Z && git push --tags`).
- For a yanked / broken release, publish a patched version. Don't rely on the registry's unpublish — many forbid it.

### 12g. Other

If the chosen target isn't covered here, fall back to the generic procedure (section 7) and add a short appendix to `99-project-config.md` describing the target's specifics. Update this file with a new appendix the second time you ship to that target.

---

## 13. PWA specifics (only when discovery identified a mobile-targeted PWA)

Skip this section entirely if the project isn't a PWA, or is a PWA targeted at desktop browsers only. Apply when the project's intent is mobile-installable web app.

- **HTTPS is mandatory.** Service workers don't register without it, and `Add to Home Screen` won't surface. Most hosts (including DO App Platform and Spaces CDN) give you HTTPS by default — verify it works on the production domain.
- **Manifest:** `manifest.webmanifest` with `name`, `short_name`, `start_url`, `display: standalone`, `theme_color`, `background_color`, and a full icon set (192px and 512px minimum, plus `maskable` icons). Linked from `<head>` with `<link rel="manifest">`.
- **iOS Safari quirks:** iOS ignores the manifest for `Add to Home Screen` styling. You must also provide `<link rel="apple-touch-icon">` and `<meta name="apple-mobile-web-app-*">` tags. No install prompt on iOS — users must use the Share menu. Document this in onboarding so users can find it.
- **Service worker update strategy:** decide one and ship it.
  - *Default* (recommended): when a new SW is detected, show an unobtrusive "Update available — reload" prompt. Don't auto-reload mid-session; the user could be in the middle of something.
  - *Skip waiting* (only for low-stakes apps): activate immediately on new version. Causes mid-session reloads.
- **Cache-busting:** serve the service worker file itself with `Cache-Control: no-cache` (or very short). Otherwise a bad SW stays cached and you can't push fixes. Serve hashed asset files (`app.<hash>.js`) with long cache.
- **Offline behavior:** decide what works offline. At minimum the shell should load (no white screen on flaky mobile networks). Use Workbox or a hand-rolled SW with explicit precache + runtime-cache strategies.
- **Update notification UI:** users running the installed PWA may not reload for days. Build an in-app "new version available" indicator and a manual "reload to update" action.
- **Lighthouse PWA score as a release gate:** before each prod deploy, run Lighthouse on the staging URL. Fail the deploy if PWA score regresses below the project's baseline (set baseline at first release, e.g. 90+).
- **Viewport and touch:** `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">`. Test on a real iOS device for safe-area insets if the design has edge-to-edge content.
- **Storage limits:** mobile browsers evict storage aggressively under pressure. If the app depends on cached data, plan for the cache being gone next launch.

---

## 14. Failure modes this file prevents

- "Deploy succeeded" but the live URL returns 502 / wrong version / nothing changed
- Secrets missing in prod discovered by user-facing error, not by the deploy log
- Cannot roll back because the host garbage-collected the previous artifact
- Deployed to staging, claimed it was prod (or vice versa)
- PWA users stuck on a broken service worker version that can't be replaced
- Migration ran on prod DB but the matching code is on a different commit
- Code-signed desktop binary failed to sign and was distributed unsigned anyway
- Library published with a missing file, broken for every downstream user
- A "successful" deploy that actually deployed last week's artifact

---

## 15. Final standard

```
discover once → build → verify artifact → deploy → verify live →
smoke test → log → rollback ready
```

A push is durable. A deploy is reachable. Don't declare a release until users can reach the change and the reach is verified.
