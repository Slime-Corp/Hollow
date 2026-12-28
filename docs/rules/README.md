# The rules in force

One page for each topic: what a change must respect, why, and what was refused. A decision is written here and nowhere
else, but for [one taken before there is code](#changing-a-rule); Git keeps what a page said before.

**There is no page yet**: a page names the files that it concerns, and Hollow has no code. Until a topic has its page,
the [older records of decisions](../adr/README.md#topics-without-a-page), the ADRs, rule it: that table names them. The
milestone that first touches a topic writes its page from them, then takes its row out of the table; where the page
covers a part of the topic, the row stays, less that part. They are never all written at once.

`scripts/check.sh` refuses a page for now. The first one brings `scripts/rules.py` and its tests, from the template of the
owner's project method, and runs them there in the place of that refusal: the script checks the pages' form and the files
that they cite, and names the pages that concern a file.

## Changing a rule

- **The page changes in the commit that changes the rule**, the new one in the place of the old one. The commit's
  message says what changed, and why.
- **`(owner)` after a rule** means that the owner decided it, and alone changes it. Another may be changed with a
  reason, told in the report or the pull request.
- **A rule read in an ADR carries no `(owner)`.** The owner decided those on what Hollow does and how it looks, on its
  architecture, formats, platforms and dependencies, on security and on privacy: ask before changing one.
- **A decision whose topic has no page yet** starts the page. Until there is code, it is written in the PLAN, under
  [*Decided since the ADRs*](../PLAN.md#decided-since-the-adrs), and the milestone that builds it moves it to its page.
- **Two rules that contradict each other**: the later is right when that is plain; else ask the owner.
- **A rule that a type, a test, a lint or CI comes to hold** leaves the page, unless its reason must be kept.

## Writing a page

```markdown
# When the shell draws

Concerns: `src/frames.rs`, `src/services`

- **A bar on an output that is off draws nothing.** Why, in a sentence. Refused: what someone would try again, and why
  not. Checked by `tests/rest.rs`.

## Not built yet

- **What is decided and does not exist.** What brings it, and what holds until then.
```

- A rule is what a change must respect, and what a newcomer would undo: one to four sentences.
- Left out: how the code does it, a contract or a figure that the code's documentation states, history.
- A page answers one question, in under 1,000 words. Past that, it is cut in two.
