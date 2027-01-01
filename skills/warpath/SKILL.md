---
name: warpath
description: Run the fix, ship, and roast cycle for an open pull request until the latest roast reports zero findings or 5 roast rounds have run. Use when the user asks to repeat review fixes until clean or run the review loop.
---

# Warpath Workflow

Use this skill when the user wants Orchraft to keep cycling through review
findings instead of stopping after one ship or roast pass.

## At A Glance

1. Read the live branch and pull-request state with `runes`.
2. If findings exist, [triage](#triage) them and hand the ones to fix to
   `Forgehand`.
3. When fixes are ready, hand off to `Raid Captain` / `ship` to commit, push,
   update the PR, and resolve review threads whose findings the diff actually
   fixes, per `ship` and `context/policies/approval-policy.md`.
4. Run `roast` against the current pull-request head, including the initial
   head when no prior roast exists.
5. If the latest roast is clean, continue to step 6. If findings remain, repeat
   from step 2, unless this was the [round limit](#round-limit): then stop.
6. Recommend `Haulmaster` / `land`; do not merge as part of this loop.

## Command Card

| Goal | Preferred tool/command | Notes |
| --- | --- | --- |
| Read live state | `runes` workflow/skill | Re-read after every handoff; no stored loop state. |
| Fix findings | `forgehand`/implementation workflow | Edits/tests only; no mutation. |
| Ship fixes | `ship` workflow | Only with current-turn approval or verified `autonomous.warpath`. |
| Review | `roast` workflow | Against current PR head; zero findings on latest head = complete. |
| Land handoff | Name `land` | Never merge in warpath. |

**Fast Path / Do Not**
- Do not merge, force-push, delete, or close/reopen issues.
- Do not treat stale/older-head clean state as completion.
- Do not start a sixth roast round; see [Round Limit](#round-limit).
- Do not keep looping on declined findings; without `autonomous.warpath`
  `decline`, stop for the user's decision.

## Triage

Before any fix, sort every finding (from `roast`, a bot, or a person) into fix,
dismiss, or ask, by the Triage section of `context/policies/review-policy.md`
(target repo copy when present, else
`${CLAUDE_PLUGIN_ROOT}/context/policies/review-policy.md`; if the target copy
has no triage rules, use the bundled section).

- **Fix:** for a bug, have `Forgehand` show the failing run before changing
  code and the passing run after. Report both. If it cannot be run, mark it
  `Unproven` as the policy says; fix it without them if the code shows it is
  real, otherwise ask.
- **Dismiss:** change no code for it. Show the evidence and ask before the
  decline is posted, unless verified `autonomous.warpath` names `decline`;
  then post it without asking, say that is why, and continue. The reply must
  cite the evidence: the command and its output, or the code that already
  handles the case. Post it with only `ship`'s decline-reply step, which
  needs no changes to ship. That step replies to an inline review thread; for a
  finding with none (outside the diff, or a top-level report), post nothing,
  say the decline was not posted, and stop.
- **Ask:** put the question to the user and wait.

## Round Limit

A run has at most 5 rounds, and one round is one `roast` pass in this run.
Approval pauses and the user's replies to them continue the same run. Invoking
warpath again on the same PR starts a new count at zero; store nothing.

If round 5 still has findings, stop: no further fix, decline, ship, or roast,
even with verified Autonomous Mode. Leave the PR open and do not recommend
`land`. Report that the 5-round limit was reached, list every open finding
(including unresolved threads from bots and people), and link the PR.

## Completion

The loop is complete only when the latest roast pass ran against the current
PR head and reported zero findings. A successful ship, passing checks, or zero
unresolved threads from an older head is not completion.

A thread is declined when it is not outdated and has a reply carrying
`<!-- orchraft:declined -->` from the connected account; a marker from anyone
else is ignored. Read every page of the PR's threads, and of each thread's
comments, before declaring completion, since `roast` leaves declined findings
out of its count:

- With verified `decline`, a declined thread does not block completion while
  the finding is still false in the current code, checking for new callers or
  paths and not only the evidence the reply cites. Otherwise triage it again.
- Without it, an unresolved declined thread blocks completion, even when roast
  reports zero findings.

Addressed review threads should be resolved during `ship`, not left open after
the fix lands. If a thread cannot be resolved because the tool/path is
unavailable or approval was not given, report it plainly; do not claim the
review cleanup is complete.

Without verified `decline`, if a finding is declined, keep it visible and stop
for the user's decision; declining is not zero findings. If checks fail, the PR
disappears, or the review cannot be posted, stop and report the blocking state.

## Approval

Read `context/policies/approval-policy.md` before starting. This workflow is
an orchestrator, not a permission grant. If the target repo's verified
Autonomous Mode names the action under `autonomous.warpath`, continue through
that action without asking again during this user-started run. Otherwise pause
before every commit, push, PR update, review, thread resolution, or other
mutation. Landing always remains a separate, explicit user request.

Do not create a stored loop state file. Re-read live git and GitHub state after
each handoff so a resumed run cannot mistake a stale roast for a clean one.

## Handoff

- Follow the Handoff Contract in `context/personality.md` (target repo copy when present, else `${CLAUDE_PLUGIN_ROOT}/context/personality.md`; if the target copy lacks that section, use the bundled contract).
- State the current round (of 5), every round's finding count, and PR head.
- List every declined finding with its reason, read from the PR's threads, not
  from memory.
- When clean, hand off to `Haulmaster` / `land` instead of invoking it.
