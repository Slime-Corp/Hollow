# AGENTS.md

For the AI agents that work here. How a person sets up, writes a change and sends it: [`CONTRIBUTING.md`](CONTRIBUTING.md),
whose rules on code and documents bind agents too.

## Project

Hollow is its owner's desktop shell for Wayland, in Rust: the bar, the launcher, notifications, the tray, the control
centre and its popups, the on-screen displays, the lock screen, the login screen, the polkit agent and the theme of the
other applications. It runs only on Yuna, the owner's compositor, which stays complete without it, and draws with uwui,
the owner's interface toolkit. It is public, under GPL-3.0-or-later.

**It has its design and no code.** Each stage opens once the deliverables of Yuna and uwui that it names exist, and the
owner opens it: until then, no code of Hollow's is written.

AI agents write it; the owner sets its direction. You remember nothing from earlier sessions: what is not in the
repository is lost.

## Where things are

- [`docs/PLAN.md`](docs/PLAN.md): what to do now, what opens the next stage, the known debt.
- [`docs/adr/`](docs/adr/README.md): the decisions. Its table names, for each topic, the ADRs that rule: read them before
  you touch the topic. No ADR is added: a new decision goes on a [page of rules](docs/rules/README.md), or in the PLAN
  until there is code.
- [`docs/needs.md`](docs/needs.md): what Hollow asks of Yuna and uwui, and where each need stands.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): the parts and the flows.
- To plan, or before a decision: [`docs/ROADMAP.md`](docs/ROADMAP.md), the direction, the stages, the quality bar with
  its budgets and its scenarios.

Once there is code, it and its checks are the truth: where a document disagrees with them, follow the code and say so,
unless the document says that the rule is not built yet.

## Commands

```sh
nix develop -c scripts/check.sh    # every check, in seconds; what CI runs, and what "done" needs
```

## Never

- **Never run Hollow on the owner's real session, configuration or data**, unless the owner asks: tests use a private
  D-Bus bus, a throwaway home and a headless compositor.
- **Never log a password, show it to an agent or keep it after the attempt**: it never leaves its field and the PAM
  helper.
- **Never start a later stage, nor prepare an abstraction for it.**
- **Never take the owner's attention, quota or measuring machine from uwui**, which comes first.
- **Never do again in Hollow what Yuna does**: the wallpaper, idle, captures, night light, brightness.
- **Never write in Yuna's or uwui's repository from here.** A change to the contract with Yuna is decided with the owner
  and written in both: here in `docs/needs.md`, there by Yuna's own session. Code that any host of uwui needs is written
  in uwui, through its session.

## Rules everywhere

They bind the code to come; the ADRs that they link give each in full.

- One process holds the shell, its lock screen and its polkit agent; the login screen is a program of its own
  ([ADR-0003](docs/adr/0003-one-process-the-greeter-apart.md)).
- PAM runs in a helper program started for each attempt, never in the shell's process.
- A fault is fatal unless its part is listed as contained
  ([ADR-0021](docs/adr/0021-what-survives-a-failure-of-hollow.md)). The lock is never rebuilt in the process, only
  relieved by a restarted `hollow` ([ADR-0016](docs/adr/0016-recovering-a-locked-session.md)).
- Services are Hollow's own clients on zbus, without tokio, on a thread of their own that owns them; the interface
  reaches them by messages ([ADR-0018](docs/adr/0018-system-services-on-a-thread-of-their-own.md)).
- The interface's thread never waits on a disk, the network or D-Bus.
- Nothing polls or draws at rest. Hollow listens without waking, holds a subscription only while what it feeds is shown,
  and wakes only for the ROADMAP's [table of wake-ups](docs/ROADMAP.md#what-may-wake-hollow-at-rest), to which the owner
  alone adds a row ([ADR-0022](docs/adr/0022-what-rest-allows.md)).
- The lock screen answers Yuna's ping from the thread that draws it, never from a thread apart
  ([ADR-0019](docs/adr/0019-the-lock-screen-answers-yunas-ping.md)).
- A signal from logind or another system service is checked against its sender's unique name.
- Everything that other programs send (notification markup, images and sounds, tray menus and icons, the clipboard's
  data, the login screen's appearance file) is untrusted, bounded and fuzzed.
- The owner's data is never lost: formats versioned, writes atomic, a backup before a migration
  ([ADR-0023](docs/adr/0023-formats-across-versions.md)).
- An abstraction needs a concrete benefit: a second use, a boundary around a dependency still unstable, an invariant that
  it protects, or a test that needs it. Its reason is written where it is declared. No speculative extension point.

## Done

- `scripts/check.sh` passes. The program was run and behaved as expected; new behaviour is tested where a test is
  practical.
- The budgets that the change touches are measured and met. The contracts and the
  [scenarios](docs/ROADMAP.md#architecture-and-stability-scenarios) that it touches are checked. The figures, the
  evidence and what stays unverified are written in the ROADMAP's quality bar.
- `docs/PLAN.md` gives the new status, and every document that the change makes wrong is corrected in it and reread as a
  newcomer would: anyone must understand Hollow from the repository alone.
- Every decision that a newcomer would question is written on its topic's page of rules, or in the PLAN until there is
  code, with what was refused.
- What was not verified is said, and why.

## Stop and ask

Before a decision that no page, plan or ADR covers; a new dependency, with its reason, the alternative weighed and its
licence checked; a request against the roadmap, a rule marked `(owner)` or an ADR that still rules; a plan that turns out
wrong; deleting or rewriting much. When experience contradicts the roadmap, propose the change. What the owner decides
that changes the plan is written into the PLAN or the ROADMAP; an idea outside the current work, into the PLAN's *Ideas*.
Drift from `docs/ARCHITECTURE.md` or from a rule is reported, never worked around.

One milestone for each agent, as the PLAN assigns it. The PLAN, `docs/ARCHITECTURE.md` and the build manifests are
changed by one agent at a time.
