# Contributing

How to set up, how a change is made, and what is asked of it. What Hollow is, and what it may never do, is in
[`AGENTS.md`](AGENTS.md). A security flaw is reported privately, as [`SECURITY.md`](SECURITY.md) says, never in an issue.

**Hollow has no code yet**, so there is nothing to build or run: a change touches its documents and their checks. The
milestone that opens its first stage writes here how to build it and test it without a real session
([PLAN](docs/PLAN.md#stage-1s-first-milestone)). How outside contributions are accepted is not decided either: open an
issue before any work.

## Setting up

With [Nix](https://nixos.org/download/) and flakes, one command enters the shell that agents and CI use, and runs every
check:

```sh
nix develop -c scripts/check.sh
```

## Making a change

1. Read [`docs/PLAN.md`](docs/PLAN.md), then the [ADRs that rule the topic](docs/adr/README.md#topics-without-a-page).
2. Make the change, with its tests and its documents: one that leaves a document wrong is not finished.
3. Run `scripts/check.sh`. Never commit what fails it, and never weaken a check to make it pass. One that fails on `main`
   is fixed before any new work.
4. Commit one logical change at a time, in English, its subject in the imperative.

Code that any program hosting uwui would need goes to [uwui](https://github.com/Slime-Corp/uwui), under its own licence,
not here: written here under the GPL, it cannot move there once others have contributed to it
([ADR-0012](docs/adr/0012-gpl-3-0-or-later.md)).

## Code

- It reads plainly to someone who has never seen it: names that say what things are, one job for each function, the
  obvious solution over the clever one.
- Comments say why, not what. No commented-out code, no dead code, no unused parameter.
- Search for a helper before writing one: one way to do a thing. Nothing of the standard library is written again without
  a measurement.
- Every `unsafe` block has a `// SAFETY:` comment.
- A bug is fixed at its cause, with the test that failed first; then look for the same bug elsewhere.
- The edge cases are thought through and tested: empty, huge, malformed, concurrent, interrupted.

## Documents

- They are in English, for a newcomer: plain words, short sentences, the essential first, as short as complete. A coined
  word is explained where it is used.
- They say what is true now, limits and debt included, without referring to a conversation that the reader cannot see.
- Each fact has one home, and the others link to it: contracts and limits in the code's documentation; what a change must
  respect, and why, on a [page of rules](docs/rules/README.md); the flows across parts in
  [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md); budgets and figures in the [ROADMAP](docs/ROADMAP.md#quality-bar);
  status and debt in the PLAN; what changed for users in [`CHANGELOG.md`](CHANGELOG.md).
