---
name: land
description: Have the AI finish a topic branch end to end by merging its PR, removing the branch, and syncing the local base branch. Use when the user says land or asks to run the repo landing workflow.
---

# Land Workflow

Use this skill when the user asks the AI to land work: merge the PR, sync the
base branch, and remove the landed branch. It does not review, fix, or ship.

## Command Card

| Goal | Preferred tool/command | Notes |
| --- | --- | --- |
| Inspect branch/PR | `git status --short --branch`; `git rev-parse --abbrev-ref HEAD`; GitHub MCP PR view; fallback `gh pr view --json ...` | |
| Check checks/permissions | GitHub MCP status/check/mergeability tools; fallback `gh pr checks`, `gh pr view` | Read fresh in the current turn. |
| Stash local changes | `git stash push -u -m "orchraft-land <branch> <timestamp>"` | Record the SHA from `git stash list --format='%H %gs'`. |
| Merge | GitHub MCP merge action if exposed (e.g. `_merge_pull_request`) with `expectedHeadSha`; fallback `gh pr merge --match-head-commit <sha>` with exactly one of `--merge`, `--squash`, `--rebase`, plus `--delete-branch=false` | `gh` only after the MCP path is unavailable, blocked, or fails. |
| Sync base | `git checkout <base>`; `git pull --ff-only` | Skip in a linked worktree. |
| Delete local branch | `git branch -d <topic>` (merge commit); `-D` only after verifying a squash/rebase | |
| Restore stash | `git stash apply --index <sha>`, then drop that entry | Never bare `git stash pop`. |

## Trigger Rules

- A direct current-turn command (`land`, `land this`, `merge this PR`, `land
  the current branch`) is the go-ahead that
  `context/policies/approval-policy.md` (target copy, else
  `${CLAUDE_PLUGIN_ROOT}/context/policies/approval-policy.md`) requires for
  merging; do not ask again.
- In a broader sentence, proceed only when the user clearly wants the landing
  done now. If the message could be discussion (about the skill, the policy, or
  a future landing), ask one concise question before merging.
- Never infer approval from an earlier turn.

## Preconditions

- Read the target repo's `.orchraft.jsonc`, else `.orchraft.json` (both allow
  `//` comments), when one exists, per `context/policies/config-policy.md`
  (target copy, else
  `${CLAUDE_PLUGIN_ROOT}/context/policies/config-policy.md`). Read it from the
  repository being worked in, never the plugin directory.
- The current branch is named, is not the base branch, has an upstream, and
  local `HEAD` is pushed.
- It has an open, non-draft PR whose head equals local `HEAD`, with no merge
  conflicts, that the connected account can merge.
- "Base branch" below means the PR's own `base.ref`, not a literal `main`. If
  config `baseBranch` names a different branch, stop and report the mismatch.
- Required jobs, checks, and mergeability are finished and passing, read fresh
  in this turn.
- Check the repository's automatic branch-deletion setting. If merging may
  delete the head branch, get explicit current-turn approval first or stop.
- If there are tracked, staged, or untracked changes, stash them all with
  `git stash push -u -m "orchraft-land <branch> <timestamp>"` and record the
  commit SHA of the `git stash list --format='%H %gs'` line with that message,
  never from `stash@{0}`.

## Default Path

1. Resolve the merge method from the first source that answers:
   1. What the user asked for this turn.
   2. Config `merge.method`, when not `"repo"`.
   3. The repository's allowed methods (`allow_merge_commit`,
      `allow_squash_merge`, `allow_rebase_merge`; permitted, not preferred, and
      `null` without push access), when exactly one is allowed.
   4. The base branch's recent history: a merge commit has two parents, a
      squash has one and usually a trailing `(#123)`. Report it as inferred.
   5. Ask the user, when history is empty or mixed.

   A method the repository forbids is a stop, not a fallback to another.
2. Merge, bound to the head SHA checked in Preconditions. For any local validation, prefer the config `validate` command, per
   `context/policies/verification-policy.md`.
3. Switch to the base branch, sync it, and confirm no tracked or staged changes
   remain.
4. Verify the branch landed, then delete it. Skip deletion when
   `merge.deleteLocalBranch` is `false`, and say so.
   - **Merge commit:** confirm `git branch --merged <base>` lists the topic
     branch, then `git branch -d`. Not listed is a stop: `-d` alone also
     accepts a commit that reached only the upstream.
   - **Squash or rebase:** the tip is not an ancestor of base, so `-d` refuses
     even on success. Delete with `-D` only after the PR reports `merged: true`
     with a merge commit SHA and its head SHA equals the local branch tip.

   Never use `-D` just because `-d` refused; an unexplained refusal is a stop.
5. Restore this run's stash by its recorded SHA:
   `git stash apply --index <sha>`. Only after it succeeds, drop the entry
   `git stash list --format='%gd %H'` shows for that SHA. Check
   the SHA in `Dropped stash@{n} (<sha>)`: if another worktree stashed in
   between and a different entry was dropped, run
   `git stash store -m "restored by land" <dropped-sha>` and report that this
   run's entry is still in the stash list. If landing stops after stashing,
   restore the stash once the worktree is usable.

**Linked worktree** (the two lines of
`git rev-parse --path-format=absolute --git-dir --git-common-dir` differ): skip
steps 3 and 4, since git refuses both, but still restore the stash in place
(`refs/stash` is shared, so `stash@{0}` may belong to another worktree). Never
remove the worktree; tell the user to run `git worktree remove <path>`, then
delete the branch from another checkout. If restored changes remain, say
removal will refuse until they are committed or moved, and never suggest
`--force`.

## Stop Conditions

- Current branch is the base branch, `HEAD` is detached, or there is no PR.
- Local changes cannot be stashed cleanly: do not merge or delete.
- This run's stash cannot be restored: report its SHA for manual recovery.
- Local `HEAD` differs from the PR head.
- Required jobs, checks, or mergeability are pending, missing, failing, or
  errored. Proceed only when the user explicitly says to force landing this
  turn and the account can override repository protections.
- The requested or configured merge method is not allowed by the repository.
- `git branch -d` refuses after a merge-commit landing: the branch did not land
  as expected.
- A git or GitHub command blocked by the sandbox: follow
  `context/policies/sandbox-policy.md` (target copy, else
  `${CLAUDE_PLUGIN_ROOT}/context/policies/sandbox-policy.md`), rerun with
  escalation, and stop if declined.

## Handoff

- Follow the Handoff Contract in `context/personality.md` (target repo copy when present, else `${CLAUDE_PLUGIN_ROOT}/context/personality.md`; if the target copy lacks that section, use the bundled contract).
- Report the final branch state, and the merge method with its source (user,
  config, only allowed method, or inferred from history).
- Say whether the local branch was deleted, or why it was kept
  (`merge.deleteLocalBranch`, unverified landing, linked worktree). In a linked
  worktree, say the base branch was not synced.
- If landing stops or fails, skip the landing phrase and state the blocker
  plainly.

Example (opening line is a sample):

```text
🏰 Rrraaagh! Victory march into main. The branch banner rests with honor. ✨

Merged PR #123 with squash, the only method this repository allows.
Local `main` is synced, and `fix/login-crash` was deleted.
Restored the local stash.
```
