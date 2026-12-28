# What Hollow asks of Yuna and uwui

Hollow runs only on Yuna and draws with uwui. This file lists what it needs from each, and where each need stands. Each
project writes the needs in its own documents, through its own session
([ADR-0015](adr/0015-what-hollow-asks-of-yuna-and-uwui.md)); each keeps the numbers of the rows. *Planned* means given a
stage in its plan or roadmap; *listed*, written in its list of needs without a stage of its own; *to send*, not in its
documents yet. Each stage of Hollow opens on the needs that it names
([ADR-0017](adr/0017-each-stage-opens-on-named-deliverables.md)).

Read again on 2026-12-28 against Yuna's `docs/client-needs.md`, roadmap, plan and ADRs, SlimeEngine's
`docs/uwui-needs.md` and uwui's `docs/ROADMAP.md`.

## Yuna

Decided in Yuna's ADR-0107, at its Stage 2c: an interface of commands and events for the shell, with workspaces, focus,
outputs and the primary output, the fullscreen state (a game, a film, plain fullscreen), urgent windows, the bell, the
wallpaper shown and a request to show one, brightness, window previews. Its ADR-0129 has the colours file that Yuna
includes, its ADR-0108 the lock, which runs Hollow's lock command.

The interface comes in a crate of its own, `yuna-ipc`, under semantic versions (Yuna's ADR-0082). Hollow will read a
bounded log of events, and is told how many it missed (Yuna's ADR-0153). Every change to it is announced before 1.0
(Yuna's ADR-0079).

| # | Need | Why | Status |
|---|---|---|---|
| 1 | Which program captures or casts the screen, as an event | The shared-screen indicator ([ADR-0001](adr/0001-what-hollow-is.md)) | Planned: Stage 2c (ADR-0107) |
| 2 | A greeter mode under greetd: no command socket, MCP, global shortcuts, portals nor XWayland; virtual terminals kept | The login screen ([ADR-0006](adr/0006-the-login-screen-on-yunas-greeter-mode.md)) | Planned: Stage 2c (ADR-0107) |
| 3 | A new locker may replace a dead one; every output blanked at once when locking | The lock screen ([ADR-0005](adr/0005-the-lock-screen.md)) | Planned: Stage 2b (ADR-0108) |
| 4 | Key bindings that send a named event to Hollow | Shortcuts ([ADR-0009](adr/0009-shortcuts-commands-and-agents.md)) | Planned: with the interface, its form to design |
| 5 | A way for the on-screen keyboard to send keys (Yuna keeps `virtual-keyboard` off the owner's seat), and when to show it | The on-screen keyboard | Planned: designed at Stage 4, with the Steam Deck's touch; an EI path is a candidate |
| 6 | The keyboard layout and its changes, as an event | The bar, the lock screen | Planned: with the interface |
| 7 | A logout command | The session menu | Planned: with the interface |
| 8 | The start and end of a theme switch, for Yuna's cross-fade; each carries the switch's generation, the token that names it, and the screen stays frozen until Hollow's end or Yuna's own bound, whichever comes first | Themes ([ADR-0024](adr/0024-a-theme-switch-completed-after-any-interruption.md)) | Planned: Stage 6, with the cross-fade. **To send**: the generation and the bound, approved by the owner on 2026-11-18 |
| 9 | A layer for desktop widgets above the wallpaper | Widgets | Planned: `wlr-layer-shell`'s background and bottom layers, above Yuna's wallpaper, Stage 2 (ADR-0107) |
| 10 | Stable output names | Settings per output | Planned: output ids already follow the monitor (ADR-0111); their names given to the shell at Stage 2 |
| 11 | OLED care of the bar, the most static element on screen | The owner's OLED monitor | Declined on 2026-12-25: Yuna never alters the picture to protect a panel (ADR-0214). Hollow may hide or dim its own bar |
| 12 | Blur behind Hollow's surfaces; which of them are never captured | The look; privacy | Planned: blur at Stage 6; never-captured surfaces at Stage 2 |
| 13 | The layer shell and the session lock in headless Yuna, before Hollow's surfaces | Tests of Stages 2 and 3; until then, headless sway | Planned at Stage 2a, though not as a row of Hollow's: the layer shell at M2.21, its popups at M2.13, the session lock between them |
| 14 | The lock's state on Hollow's interface, given in full at connection: locked or not, and whether its locker lives | A restarted `hollow` takes the lock over ([ADR-0016](adr/0016-recovering-a-locked-session.md)) | Planned: Stage 2b (ADR-0108) |
| 15 | The relief of a dead locker, its replacement by a new one, reserved to Hollow's role | The lock (ADR-0016) | Planned: Stage 2b, reserved to the locker that the configuration names, Hollow by default (ADR-0108) |
| 16 | logind's `Unlock`, its sender checked, unlocks the session when no locker lives | The last way back into a locked session (ADR-0016) | Planned: Stage 2b (ADR-0108) |
| 17 | At the lock command and before sleep, Yuna holds logind's sleep delay inhibitor and blanks every output itself, before any client; the locker then takes over | One path for a lock and a relief (ADR-0016) | Planned: Stage 2b (ADR-0108) |
| 18 | The dead-locker screen says how to unlock from a virtual terminal | Recovery (ADR-0016) | Planned: Stage 2b (ADR-0108) |
| 19 | Yuna pings the shell as it pings the locker (Yuna's ADR-0108): when the owner's input reaches Hollow's surfaces, at most once a delay; and ends the connection of a `hollow` that does not answer | A `hollow` frozen while unlocked is restarted by its hang-up watch ([ADR-0021](adr/0021-what-survives-a-failure-of-hollow.md)) | **To send**, approved by the owner on 2026-11-18 |
| 20 | The power state of each output, on or off, on Hollow's interface, given whole at connection and as events | Nothing is shown on an output that is off, so its subscriptions end ([ADR-0022](adr/0022-what-rest-allows.md)) | **To send**, approved by the owner on 2026-11-18 |
| 21 | A subscriber chooses the kinds of events it receives, on the bounded event stream | Hollow wakes only for what it shows, not for every window's change of title (ADR-0022) | **To send**, approved by the owner on 2026-11-18. Yuna's IPC socket already lets a subscription name its kinds (Yuna's ADR-0182); Hollow's interface does not say so |
| 22 | Yuna's package installs `yuna-portals.conf`: `yuna-portal` for Yuna's own portals; `hollow`, then `gtk`, for Settings and Notification | Hollow serves both backends; a session works with or without Hollow ([ADR-0025](adr/0025-the-notification-portal-served-by-hollow.md)) | **To send**, approved by the owner on 2026-11-18 |

In the *Status* column, the stages and the ADRs are Yuna's.

What Yuna asks of Hollow: its locker binds `xdg_wm_base` and answers Yuna's ping from the thread that draws the lock
screen, never from one kept apart, so that a frozen locker counts as dead (Yuna's ADR-0108). Accepted
([ADR-0019](adr/0019-the-lock-screen-answers-yunas-ping.md)).

## uwui

Listed in SlimeEngine's `docs/uwui-needs.md`, *What the owner's shell and compositor ask*. **All of them come after
uwui's 1.0**, but what the table says otherwise: the owner's order of 2026-12-24 and 2026-12-27 (SlimeEngine's ADR-0354 and
ADR-0399). Row 1, a host loop that would run the services, was withdrawn
([ADR-0018](adr/0018-system-services-on-a-thread-of-their-own.md)).

| # | Need | Why | Hollow's stage | Status |
|---|---|---|---|---|
| 2 | An input-method client for an on-screen keyboard; a lock surface with its own keyboard and no input method | The on-screen keyboard; the lock screen | 3, 5 | Planned: after the 1.0 |
| 3 | Popups anchored to layer surfaces | The bar's popups | 2 | Planned: after the 1.0 |
| 4 | Surfaces created on demand, releasing their GPU memory while hidden | Memory ([ADR-0014](adr/0014-budgets-measured-as-uwuis.md)) | 2 | Listed |
| 5 | One surface per output, outputs coming and going | Several outputs | 2 | Listed |
| 6 | The crash boundary uwui promises Yuna, for Hollow's surfaces | One process ([ADR-0021](adr/0021-what-survives-a-failure-of-hollow.md)) | 2 | Listed. Decided for every host, for uwui's first stage: the host catches a widget's panic, and the interface is then only dropped whole (SlimeEngine's ADR-0405) |
| 7 | A measure of uwui's CPU renderer against a GPU device for a still bar on the laptop | The lowest tier | 2 | Listed, wished before Hollow's first code; the CPU renderer itself comes after the 1.0 |
| 8 | A layer-shell surface as a target | The bar and panels | 2 | Planned: after the 1.0 |
| 9 | A session-lock surface as a target, one per output; it binds `xdg_wm_base` and answers Yuna's ping when it reads the connection's events | The lock screen; a frozen one found by Yuna ([ADR-0019](adr/0019-the-lock-screen-answers-yunas-ping.md)) | 3 | Planned: after the 1.0, the ping included |
| 10 | A blank layer surface per output that only clears and presents, the baseline of the own cost | Memory ([ADR-0014](adr/0014-budgets-measured-as-uwuis.md)) | 2 | Listed |
| 11 | A secret text field: its value kept out of undo, the accessibility tree and agents' reading (shown as a protected field), the clipboard and input methods; its memory cleared after use and kept out of core dumps | The lock screen's and the polkit prompt's passwords ([`AGENTS.md`](../AGENTS.md#never)); any application of uwui's needs it too | 3 | Partly built: masked, out of undo, the clipboard and agents' reading; input methods told on Wayland that it is a secret. Left: its memory cleared after use, by a type decided and not built (SlimeEngine's ADR-0403), and kept out of core dumps |

What Stage 1 also takes from uwui, already in uwui's plan, is in the [PLAN](PLAN.md#what-opens-stage-1).
