# Plan

What is being worked on now, in one page: under 1,500 words. Direction is in [`ROADMAP.md`](ROADMAP.md), the decisions
in [`adr/`](adr/README.md). A *stage* is a step of the roadmap; a *milestone* is a small, verifiable step of a stage.

## Now

**No milestone is open.** Hollow waits for uwui, by the owner's choice
([ADR-0002](adr/0002-uwui-and-no-code-before-its-first-stage.md)), and the owner's present shell, Amane, serves
meanwhile. A stage whose list is met is never opened by that alone: the owner opens it, weighed against uwui's needs then
([ADR-0017](adr/0017-each-stage-opens-on-named-deliverables.md)). It then begins with a framing session of its own, which
writes its milestones here.

To send to Yuna's session, through the owner, who approved them on 2026-11-18: rows 19 to 22 of
[`needs.md`](needs.md#yuna) and the precision of its row 8. Yuna's list did not hold them on 2026-12-28.

## What opens Stage 1

The core without drawing. Read on 2026-12-28 in uwui's and SlimeEngine's repositories; uwui's code is moving from the
second to the first.

| Deliverable of uwui's | Where it stands |
|---|---|
| Its KDL reader | Built: `uwui-kdl` |
| Its core for agents and its declared actions | Built: `uwui-agent`, `uwui-mcp` |
| Its executor, and the channels through which other threads change the interface, which the services thread uses ([ADR-0018](adr/0018-system-services-on-a-thread-of-their-own.md)) | Not built: uwui's Stage 1, not begun |

And [`needs.md`](needs.md) read again against what Yuna and uwui have taken. What opens Stages 2 and 3 is in ADR-0017.
The surfaces that they need of uwui, on the layer shell and the session lock, come after its 1.0
([`needs.md`](needs.md#uwui)).

## What Stage 1's framing session settles

- **For the owner: uwui freezes its core before Hollow's surfaces exist.** ADR-0017 is to be proposed again in that case,
  since a misfit would then cost a change to a stable API. What lessens it: uwui's 1.0 freezes its core alone; its
  hosts, where a layer or a lock surface would live, keep versions of their own. To put to the owner before that freeze
  if Stage 1 has not opened by then.
- **A prototype, thrown away**, that confirms the services thread and chooses its runtime
  ([ADR-0018](adr/0018-system-services-on-a-thread-of-their-own.md) says what it measures), and checks that the hang-up
  watch, the thread that sees Yuna close the connection, sleeps at rest, and that a new start in place keeps the process
  ([ADR-0021](adr/0021-what-survives-a-failure-of-hollow.md)).
- **The services' limits**: the bounds of the messages between the two threads, where blocking work and child processes
  run, how the services stop. To verify first: what zbus runs through `spawn_blocking`; whether uwui's executor takes
  `Send` futures.
- **Whether uwui's KDL reader keeps an unknown node's text**
  ([ADR-0023](adr/0023-formats-across-versions.md)). It gives each node's place in the text it read, which should be
  enough; read in its code, not tried.
- **The Rust toolchain**: 1.100 is the first candidate ([ADR-0026](adr/0026-the-first-rust-toolchain.md)); 1.101 is out
  since 2026-12-24.
- **The facts under the decisions, checked again**: they are of November 2026, with their sources, in the
  [survey](https://github.com/Slime-Corp/Hollow/blob/7d0a08a561a81a7a7586612592b43af261105c34/docs/survey.md).

### Stage 1's first milestone

Its first page of rules, with `scripts/rules.py` run by `scripts/check.sh` ([rules](rules/README.md)); how to build and test, in
`CONTRIBUTING.md`; a script that runs the tests headless, with private session and system buses; the list of Hollow's
contracts.

## Decided since the ADRs

A decision taken before there is code is written here, with why and what was refused.

- **The assistant's surfaces on the desktop are Hollow's** (owner, 2026-12-26): its bar, its marks over a window and its
  questions. The models, the conversation and the memory are Pluto's, the owner's client for AI agents; what an agent may
  see and touch is held by Yuna. It is built once Yuna is the owner's desktop and Hollow draws its surfaces (Pluto's
  ADR-0120, which has the reasons).

## Debt

Each item with what pays it.

- **Stage 2's framing**: motion and input budgets checked on a GPU, apart from CI, which draws on the processor and
  cannot show them; the launcher's first answer and its full result budgeted apart; the rivals measured again on the GPU
  before Hollow's first figures ([what is known of them](ROADMAP.md#the-rivals-at-rest)).
- **Before the first history is stored** (the clipboard's, the notifications'): its encryption, its key and what happens
  while the keyring is locked, how long it is kept, how it is erased.
- **Stage 3's framing**:
  - how crashes are counted, and how Hollow tells a Yuna that stopped from one that ended its connection
    ([ADR-0016](adr/0016-recovering-a-locked-session.md), [ADR-0021](adr/0021-what-survives-a-failure-of-hollow.md));
  - who writes the login screen's folder, with which rights: a privilege flaw of another greeter came from there
    (CVE-2026-25704);
  - whether `hollow` refuses core dumps, which could hold a typed password or a decrypted history, and whether NixOS
    keeps them by default;
  - how network and pairing secrets are handled;
  - what polkit's rules let a process ask of logind's unlocking of its own session.
- **Before agents reach the owner's real Hollow**: an agent's identity cannot be proven on a socket of the same user, on
  which the consent of [ADR-0009](adr/0009-shortcuts-commands-and-agents.md) rests.
- The laptop and the Steam Deck are not measured.

## Ideas

- **Room for that assistant** in Hollow's plans: what each surface would do is in
  [#2](https://github.com/Slime-Corp/Hollow/issues/2). Nothing is asked yet.
- **The theme engine early**: it needs nothing from uwui and could replace Amane's theme scripts as its first real use.
  The owner preferred to wait ([ADR-0002](adr/0002-uwui-and-no-code-before-its-first-stage.md)).
