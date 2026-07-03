# 07-architecture.md
Don't drift the project's shape without permission.

The architecture and stack were chosen for reasons. Some of those reasons aren't visible to you. Don't change them just because something else looks cleaner.

---

## 1. The core rule

**Match the project's existing architecture, conventions, and dependencies. Don't introduce new patterns, libraries, or layers without explicit user approval.**

If `99-project-config.md` exists, treat it as the authoritative description of the project's shape. If it doesn't, infer the shape from the existing code and respect it.

---

## 2. What counts as architecture

- **Stack:** language, runtime, framework, build tool, package manager
- **Layout:** directory structure, module boundaries, how files in one area depend on files in another
- **Storage:** databases, caches, object stores, file systems and how they're addressed
- **Communication:** HTTP routes, RPC, queues, event buses, sockets
- **Auth:** how identity is established, how permissions are checked
- **State:** where state lives (server, client, browser storage, URL), how it's synchronized
- **Build/deploy:** how code becomes a running thing
- **Conventions:** naming, formatting, error handling, logging shape

If you're about to change any of these, you're about to make an architectural decision. Pause.

---

## 3. Things that need explicit approval

- Adding a new runtime dependency
- Switching one library for another that does the same job
- Adding a new layer (a service, a worker, a cache, a proxy)
- Changing the storage technology for an existing concern
- Changing how authentication is performed
- Reorganizing existing directories
- Changing the build pipeline
- Adopting a new pattern (state management library, ORM, RPC framework) that wasn't there before
- Introducing a new language or runtime to the project

For each of these: stop, describe what you're considering, explain why the existing approach is insufficient, propose the change, wait for approval.

---

## 4. Things you can do without asking

- Adding a new file in an existing pattern (a new route alongside other routes, a new component alongside other components)
- Refactoring within a file or a small group of files
- Adding tests
- Adding logging
- Fixing a bug without changing the shape of the fix point
- Updating internal helper functions
- Adding documentation
- Removing dead code (verify it's truly dead first)

When in doubt, treat it as needing approval. Permission is cheap. Reverting an architectural change is expensive.

---

## 5. Dependency discipline

A new runtime dependency is a long-term commitment — license risk, security surface, supply-chain risk, maintenance burden. Before adding one:

- Is there a built-in or existing-dependency way to do this? (Often yes.)
- How well-maintained is the new dep? (Recent commits, active issues, used by others.)
- What's the install size and dependency tree?
- Are there security advisories?
- Does it fit the project's existing style?

Then ask the user. Mention what you considered. Don't sneak deps in via a transitive `npm install` of something with a huge dep tree.

For dev/build dependencies the bar is lower but still: ask before adding test frameworks, linters, formatters, or build plugins that change project conventions.

---

## 6. Drift you might cause without noticing

- Importing from a deeper path than convention allows ("just this once")
- Mixing two state-management styles in the same area
- Adding a `try/catch` that swallows errors a layer above already handles
- Returning a different error shape than the rest of the API
- Logging at a different format than the rest of the system
- Naming something inconsistently with neighbors (`getUser` vs `fetchUser` in the same file)
- Adding a config flag for behavior that should match the rest of the system without a flag

Each "just this once" compounds. Read neighbors before writing.

---

## 7. When the project is wrong

Sometimes the existing architecture really is the wrong choice. When you believe this:

1. Don't fix it inside another step.
2. Write up: what's wrong, what evidence supports that, what you'd change to, what the cost of the change is.
3. Hand it to the user as a discussion item, not a fait accompli.
4. Continue the original step using the existing (imperfect) architecture.

Architectural decisions are user decisions. You can recommend, you don't decide.

---

## 8. Match conventions when adding files

When adding a new file, match the closest neighbors:

- **Naming:** if siblings are kebab-case, use kebab-case
- **File size:** if siblings are ~200 lines, don't write a 2000-line file
- **Imports:** match the import style and ordering
- **Exports:** match named-vs-default conventions
- **Tests:** if siblings have a `.test.ts` file alongside, do the same
- **Comments:** match density and style

If the project has a linter/formatter, run it after writing.

---

## 9. Read three files first

Before writing in an unfamiliar area, read three nearby files to understand:

- The conventions
- The error handling style
- The dependencies actually in use
- The patterns expected by the code that calls into here

Three files of context costs nothing and prevents architectural drift.

---

## 10. Final standard

```
match the existing shape → ask before changing the shape →
change one thing at a time when you do
```

The architecture is a contract with the user and with future sessions. Don't break it on a whim.
