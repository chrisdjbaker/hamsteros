# 09-testing.md
Generic testing principles. Specific test stack lives in the project config.

This file is about *what* to test and *how* to think about it. The choice of framework (jest, vitest, pytest, go test, whatever) is project-specific and lives in `99-project-config.md`.

---

## 1. The core rule

**Every change that affects behavior needs a test that exercises that behavior, or a logged reason it doesn't.**

The reason can be valid: "this is a one-off script," "this is purely cosmetic," "this is config." But it has to be deliberate. The default is: write the test.

---

## 2. What to test

In rough priority:

1. **Public contracts** — anything called from outside the module/service. APIs, exported functions, CLI surfaces, route handlers.
2. **Pure logic** — calculations, transformations, parsing, validation. These tests are cheap and high-value.
3. **Integration boundaries** — DB queries, HTTP calls, file IO, external services. Test that your code talks to them correctly.
4. **Error paths** — what happens on bad input, network failure, permission denied. Bugs hide here.
5. **Regressions** — any bug you fix gets a test that would have caught it.

What's usually not worth testing:

- Trivial getters/setters
- Library calls you've already proved work
- Visual styling (use snapshot or visual regression for that, separately)
- Generated code

---

## 3. Test shape

A good test:

- Has one clear assertion (or a small group of assertions about one thing)
- Names what's being tested (`it('rejects requests without a Bearer token')` not `it('works')`)
- Sets up the minimum state needed
- Tears down after itself
- Doesn't depend on other tests' order or state
- Runs in <1 second when possible
- Fails with a message that points at the actual problem

A bad test passes when it shouldn't, fails when it should but for the wrong reason, or takes 30 seconds to tell you nothing.

---

## 4. Test pyramid

Lots of small unit tests. Some integration tests. Few end-to-end tests.

- **Unit** — pure functions, classes in isolation. Run in milliseconds. The most of these.
- **Integration** — your code with a real DB / HTTP server / filesystem. Slower but proves real interactions work.
- **End-to-end** — full system, often through a browser or HTTP client. Slowest, most fragile, but only these prove the seams hold.

Inverting the pyramid (lots of E2E, few unit) gets you a slow, flaky test suite that nobody runs.

---

## 5. Test isolation

Tests should not depend on each other. Each test:

- Creates the data it needs
- Cleans up what it created
- Doesn't mutate global state others rely on
- Doesn't depend on a specific run order

If you can't run a single test in isolation (`<test-runner> path/to/file.test.ts -t "specific name"`), your isolation is broken.

---

## 6. Fixtures and factories

Repeated setup belongs in helpers — factories (`makeUser({ role: 'admin' })`), fixtures (small sample files in `tests/fixtures/`), or builder patterns.

Each test should be readable: someone new should understand what the test is doing without scrolling through 50 lines of setup.

Avoid sharing mutable fixtures across tests. If two tests need the same fixture and one mutates it, the other will fail intermittently.

---

## 7. Mocking and stubbing

Mock when:
- The real thing is slow (external API, large file generation)
- The real thing is non-deterministic (current time, random IDs)
- The real thing has side effects you don't want in tests (real emails, real money)
- The real thing isn't available in CI

Don't mock when:
- The real thing is the thing being tested
- The mock would replicate so much of the real behavior that you're testing the mock
- A small amount of real integration would catch bugs the mock can't

Common pattern: mock at the network/process boundary, use real code inside.

---

## 8. Run tests every time

Tests that aren't run regularly rot. If a test suite takes long enough that you avoid running it, fix the speed before adding more tests.

After every meaningful change:
- Run the affected tests
- Run the full suite before declaring a step done
- Run regression tests for prior steps if they touch the same area

Don't accept "this test is flaky, just rerun it." A flaky test is broken — either fix it or delete it. Flakiness erodes trust in the whole suite.

---

## 9. Coverage as signal, not target

Coverage tools tell you what code wasn't exercised. That's useful — uncovered code is unverified code.

But coverage % as a target gamifies the wrong thing. 100% coverage with weak assertions is worse than 70% with sharp ones.

Use coverage to find blind spots. Don't write tests just to move the number.

---

## 10. Test what changed, regress what didn't

When you change code:

1. Write or update tests for the new behavior
2. Run those tests; confirm they pass
3. Run the broader suite; confirm nothing else broke

Step 3 is the regression check. Skip it and you'll find out about your regression in production.

---

## 11. Logged limitations

If you can't write a test for some change (no environment, no fixtures available, the thing genuinely can't be tested in isolation), log it:

> Step 3.2: implemented X. Manually smoke-tested by Y. No automated test added because Z. Should be covered by E2E once we add the E2E suite.

That's a deliberate, documented gap. Acceptable. Silent untested code is not.

---

## 12. Final standard

```
write the change → write the test → run both → run regressions →
log if you couldn't test
```

Tests aren't a chore. They're the proof your work works.
