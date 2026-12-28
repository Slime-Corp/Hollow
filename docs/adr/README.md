# Records of past decisions

**History.** An *ADR*, an architecture decision record, tells why a decision was taken, what was refused, and what was
known then, from 2026-11-14 to 2026-11-18. None is added any more, which `scripts/check.sh` checks, and none is
corrected but for a link that breaks. A new decision is written [as the pages of rules say](../rules/README.md#changing-a-rule).

**An ADR still rules in one case: its topic is in the table below**, because its page is not written yet; today that is
nearly all of them, since Hollow has no code. There, what counts is its *Decision*, the rules that its *Consequences*
add, and what it says would have it proposed again, less what the table and its *Status* say a later one changed. Where
two ADRs disagree, the later one is right, even if no *Status* says so.

**An ADR's rule carries no `(owner)`.** Those on what Hollow does, its look, its architecture, formats, platforms,
dependencies, security or privacy are the owner's: ask before changing one.

The milestone that touches a topic writes its page and, in the same change, takes out of the row what the page covers: the
whole row, or a part of it. An ADR that no row names any more goes to [*What rules no more*](#what-rules-no-more), with
the page that replaces it.

## Topics without a page

An ADR that holds several topics is in several rows.

| Topic | ADRs that rule meanwhile |
|---|---|
| What Hollow is, what it holds and leaves out, its machines | [0001](0001-what-hollow-is.md) |
| uwui draws Hollow and comes first; what opens each stage | [0002](0002-uwui-and-no-code-before-its-first-stage.md), but for when the code starts: [0017](0017-each-stage-opens-on-named-deliverables.md), whose Stage 1 takes uwui's channels in place of a host loop for the services ([0018](0018-system-services-on-a-thread-of-their-own.md)) |
| Processes: one for the shell, the login screen apart, PAM in a helper | [0003](0003-one-process-the-greeter-apart.md), but for a component's failure, the restart and a crash while locked: the next row |
| Failures: what is contained, the restart, the reduced start, the programs launched | [0021](0021-what-survives-a-failure-of-hollow.md); while locked, [0016](0016-recovering-a-locked-session.md) |
| System services: Hollow's own clients, polkit's protocol, audio | [0004](0004-system-services-hollows-own-clients-on-zbus.md), but for where they run, [0018](0018-system-services-on-a-thread-of-their-own.md), and what they follow, [0022](0022-what-rest-allows.md); a service that hangs, polkit's registration and the names' activation files, [0021](0021-what-survives-a-failure-of-hollow.md) |
| Rest: what may listen, wake or draw, and its budget | [0022](0022-what-rest-allows.md) |
| The lock screen | [0005](0005-the-lock-screen.md), but for who holds sleep back and blanks the outputs: [0016](0016-recovering-a-locked-session.md), which also recovers a locked session; Yuna's ping, [0019](0019-the-lock-screen-answers-yunas-ping.md) |
| The login screen | [0006](0006-the-login-screen-on-yunas-greeter-mode.md); how it reads its appearance file, [0023](0023-formats-across-versions.md) |
| Themes | [0007](0007-themes-hollows-own-engine.md), but for how a switch is applied and announced: [0024](0024-a-theme-switch-completed-after-any-interruption.md) |
| The configuration, in KDL | [0008](0008-configuration-in-kdl.md), but for its errors: [0023](0023-formats-across-versions.md) |
| The state file and every format of Hollow's own, across versions | [0023](0023-formats-across-versions.md) |
| Shortcuts, `hollow msg`, agents and their consent | [0009](0009-shortcuts-commands-and-agents.md) |
| Notifications: over a fullscreen game or film; the portal | [0010](0010-over-a-fullscreen-game-or-film-a-setting.md), [0025](0025-the-notification-portal-served-by-hollow.md) |
| Replacing Amane, the owner's present shell | [0011](0011-replacing-amane-parity-then-the-switch.md) |
| The licence, the public repository, the logo | [0012](0012-gpl-3-0-or-later.md) |
| Accessibility | [0013](0013-accessibility-keyboard-and-reduced-motion-first.md) |
| Budgets and how they are measured | [0014](0014-budgets-measured-as-uwuis.md), but for rest: [0022](0022-what-rest-allows.md) |
| What Hollow asks of Yuna and uwui | [0015](0015-what-hollow-asks-of-yuna-and-uwui.md) |
| The first Rust toolchain | [0026](0026-the-first-rust-toolchain.md) |

## What rules no more

- [0020](0020-hollows-rules-aligned-with-the-method.md), the project's earlier method. Its rule on abstractions is in
  [`AGENTS.md`](../../AGENTS.md#rules-everywhere); its table of scenarios, and where their evidence goes, in the
  [ROADMAP](../ROADMAP.md#architecture-and-stability-scenarios); its way of superseding an ADR gave way to the
  [pages of rules](../rules/README.md#changing-a-rule).

## Reading an old one

- "uwui's first stage" means the stage where uwui's roadmap now puts the thing named.
- Yuna has since replaced several of its ADRs cited here, in whole or in part: most of what 0057, 0063, 0064, 0065 and
  0086 to 0088 decided is in its ADR-0106 to 0108, and 0003 in its ADR-0115. [`needs.md`](../needs.md) cites today's.
- The owner's repositories named under `HoneySlatt` are now under `Slime-Corp`.
- The documents removed on 2026-12-28 (the survey, the measurements, the audit) are linked as they were.
