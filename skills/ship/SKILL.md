---
name: ship
description: Have the AI branch, commit, push, and create or update a pull request in the current repository. Use when the user says ship, asks to prepare a branch or commit, or wants help following the repo branch and PR workflow without pushing to the base branch.
---

# Ship Workflow

Use this skill when the user asks the AI to ship work. It does not merge pull
requests or delete topic branches; that is `land`.

## Command Card

| Goal | Preferred tool/command | Notes |
| --- | --- | --- |
| Inspect state | `git status --short --branch` | First step; never guess. |
| Inspect full diff | `git diff`; `git diff --staged`; `git ls-files --others --exclude-standard` | Read the complete intended change set before naming anything. |
| Resolve base/default branch | config `baseBranch`; else `git symbolic-ref --short refs/remotes/origin/HEAD`; fallback `main`/`master` | Do not assume `main`. |
| Validate | config `validate` if set; else narrowest relevant project check | Report exact command/result; failure stops. |
| Branch create/switch | `git checkout -b <type>/<slug> <base>`, or keep the current topic branch | Use the resolved base as `<base>` when on the base or default branch. |
| Stage/commit | `git add <intended files>`; `git commit -m "<title>" [-m "<body>"]` | Intended files only; let hooks run. |
| Push | `git push -u origin <branch>` | |
| PR create/update | GitHub MCP PR tools; `gh pr view/create/edit` only after MCP is unavailable or blocked | |

Do not explore unrelated files or rerun unchanged validation.

## Trigger Rules

- Start only when the user's current message explicitly asks to ship, create a
  branch/commit/PR, or otherwise gives a clear go signal for the full
  workflow, or when verified Autonomous Mode covers the action.
- Do not infer approval from the fact that changes were just made, validation
  passed, an earlier turn discussed shipping, or the work appears ready.
  Without a current-turn request, make the edits, review, or validation asked
  for and wait before committing, pushing, or opening/updating a PR.

## Prerequisites

- Read `context/policies/approval-policy.md`, `branch-policy.md`,
  `commit-policy.md`, `verification-policy.md`, and `writing-guidelines.md`
  (same directory). Use the target repo's copy of each when it exists,
  otherwise the bundled `${CLAUDE_PLUGIN_ROOT}/context/policies/<file>`.
- Read the target repo's `.orchraft.jsonc`, else `.orchraft.json`, when one
  exists, per `context/policies/config-policy.md` (target copy, else
  `${CLAUDE_PLUGIN_ROOT}/context/policies/config-policy.md`). A missing file
  means the documented defaults.

## Default Path

1. Inspect branch state and the full change set: status, unstaged diff, staged
   diff, and relevant untracked files. Confirm there is something to ship:
   uncommitted changes, unpushed commits, or a pushed branch with no PR.
   Include only the untracked files that belong to this work. Generate the
   branch name, commit message, and PR text from that inspected change set, not
   from memory or the ticket title alone.
2. Validate the touched area per `verification-policy.md`. When the config sets
   `validate`, run that command rather than discovering one; the rest of the
   policy still applies to it.
3. Resolve the base branch: config `baseBranch`, otherwise the repository's
   default branch. When `baseBranch` differs from the default, neither is a
   topic branch: every base-branch rule here applies to both. On either, create
   a branch from the base branch. Already on a topic branch, keep using it for
   additional work; do not create a second one unless the user explicitly asks
   to branch off or retarget.
4. Name a new or renamed branch `<type>/<short-kebab-description>` per
   `branch-policy.md`, with the type of the dominant change. Before
   `git checkout -b` or a rename, count the words after `/` (excluding an
   Optional Ticket Key segment) against the policy's limit and check the
   allowed characters against the policy text, not memory.
5. Stage only the intended changes. When fixing a finding that a statement is
   wrong, first search the repository for other copies of that fact or rule and
   fix them in the same commit.
6. Commit with the title `<type>(<scope>): <summary>`. Add a body only when the
   title does not fully explain the change: free-form prose, no headings,
   describing only the staged diff, per `commit-policy.md`.
7. Let local git hooks run. If they auto-fix files, review that diff, stage
   only intended hook changes, and commit again. Confirm the commit succeeded
   and no intended hook changes remain unstaged.
8. Push the topic branch.
9. Create or update the branch's pull request, per `writing-guidelines.md`:
   - Title `<type>: <short technical summary>`, without `(scope)` unless the
     user asks for one.
   - Body describes the whole branch, not just the final commit. A repository
     PR template or body check comes first. Do not invent checklist items,
     screenshots, reviewers, or follow-up work.
   - On update, re-read the whole body against the branch as it now stands:
     commit counts, touched files, and the commit each validation claim ran
     against go stale. Correct or re-run whatever no longer holds.
10. If this diff fixes a review finding (from `roast`, CodeRabbit, a human, or
    another tool), or one is being declined, whether or not it has a thread,
    read `references/review-threads.md` in this skill's directory and follow
    it.
    - Resolving a thread needs the user's current-turn go-ahead, or verified
      Autonomous Mode for `ship` or `warpath` that explicitly includes
      `resolve`. Only resolve a thread whose finding this diff actually fixes.
    - A declined finding gets a reply, never a silent resolve, and posting that
      reply needs the current-turn go-ahead, or, only during a `warpath` run,
      verified `autonomous.warpath` that includes `decline`. Replying and resolving are
      separate actions, each with its own go-ahead.

## Guardrails

- Never commit or push directly to the base branch unless the user explicitly
  asks.
- Do not stop after push until the PR step is complete or clearly blocked.
- If branch creation fails on a refs collision (an existing `docs` ref blocking
  `docs/...`), diagnose local and remote refs before renaming. Do not switch to
  a less accurate type or an unrelated name to get past it.
- If a git or network command fails because of the sandbox (read-only `.git`,
  blocked network), follow `context/policies/sandbox-policy.md` (target copy,
  else `${CLAUDE_PLUGIN_ROOT}/context/policies/sandbox-policy.md`): rerun that
  command with escalation, and never substitute the GitHub API for the local
  branch or commit.

## Stop Conditions

Stop when:

- there is no current-turn request or verified authorization for the commit,
  push, or PR mutation;
- there is nothing to ship (see Default Path 1);
- the only available branch is the base branch and the user did not allow
  committing to it;
- intended and unrelated changes cannot be separated safely;
- validation fails, unless the user explicitly asks to ship despite it;
- a required git or network command stays blocked after escalation (report it
  and give the user the exact command to rerun);
- local git hooks fail, abort the commit, or leave unexpected changes;
- the branch name, commit, or PR text would violate the policy files.

## Handoff

- Follow the Handoff Contract in `context/personality.md` (target repo copy when present, else `${CLAUDE_PLUGIN_ROOT}/context/personality.md`; if the target copy lacks that section, use the bundled contract).
- Report the branch, commit title, PR URL (or why it was blocked), and the
  validation that ran or why none could.
- Report threads resolved and the finding each fixed, and decline replies
  posted and why.
- If shipping stops or fails, skip the shipping phrase and state the blocker
  plainly.

Example (opening line is a sample):

```text
🚢 Grah! War party launched. PR #123 holds the beach for review, chief. ✨

Branch: `fix/login-null-token`
Commit: `fix(auth): guard null login token`
PR: https://github.com/example/repo/pull/123
Validation: `<project validation command>`
```
