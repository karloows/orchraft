---
name: roast
description: Have the AI review the current pull request's diff against the target repository's own policies and commit history — not an external ruleset — then post the findings as a PR review with inline comments and a summary. Use when the user says roast, review, asks for a PR review, or wants CodeRabbit-style automated review after shipping.
---

# Roast Workflow

Use this skill to review an open pull request and post the findings. It reports;
it does not fix, and it reviews the PR as a whole, after `ship` has created it.

## Command Card

| Goal | Preferred tool/command | Notes |
| --- | --- | --- |
| Identity/PR state | GitHub MCP `get_me`, PR view/list, commits/diff; fallback `gh api user`, `gh pr view --json ...` | Confirm open non-draft PR and current head/base. |
| Read policies | `read` target repo `context/policies/*` (or bundled fallback) | |
| Review diff | `read`/`grep`/targeted file reads; parallel read-only subagents for large diffs | No mutations. |
| Post review | GitHub MCP `pull_request_review_write` (create, submit_pending) + `add_comment_to_pending_review`; fallback `gh api` issue comment only if the MCP review path is unavailable | Confirm a returned review ID/URL. |

Needs an open non-draft pull request, and a GitHub MCP connector with
comment/review write access or an authenticated `gh` as the fallback. With
neither posting path, findings are chat-only.

## Trigger Rules

- Run when the user explicitly asks to roast, review the PR, or check the
  branch the way an automated reviewer would.
- Run right after `ship` only when the current-turn message asks for it (e.g.
  "ship it and roast it"). A preference stated in an earlier turn does not
  carry forward.
- Posting a review needs the current-turn go-ahead per
  `context/policies/approval-policy.md`, unless verified `autonomous.warpath`
  authorizes `review` for that run.

## Sources Of Truth

This repo's own policies and code are the standard, not an external ruleset.

- `context/policies/branch-policy.md`, `commit-policy.md`, and
  `writing-guidelines.md` for naming, commit, and PR-text compliance.
- `context/policies/review-policy.md` for priority order, severity levels,
  triage, and findings format; do not invent another taxonomy.
- `context/policies/approval-policy.md` for which PR actions need approval.
- The PR's commit history, for whether Conventional Commits was followed.
- Project-local architecture, design-system, lint and CI config (`CLAUDE.md`,
  `AGENTS.md`, linter configs, workflows). Do not assume rules the repo lacks.
- The PR description and linked issue, as the benchmark for scope.

Use the target repo's copy of each policy when it exists, otherwise the bundled
`${CLAUDE_PLUGIN_ROOT}/context/policies/<file>`. With none of the above, review
against correctness, the surrounding code's conventions, and these policies. Read these sources before
judging anything.

## Prerequisites

- Call `get_me` first (or `gh api user`) to confirm identity and access, so
  permission failures (fork PRs, read-only tokens) surface before the review is
  built.
- Confirm the current branch is not `main` and has an open, non-draft PR. No PR
  most likely means `ship` has not run; say that.
- Fetch the diff and commit list from GitHub, not a local `git diff`; the PR
  may include other pushes.
- Record head SHA, base SHA (or an equivalent diff-identity hash), and state.
  Re-check all of them immediately before posting: if head or base changed,
  re-fetch and recompute; if the PR was merged or closed, stop.
- Check for an existing pending review (`pull_request_read` method
  `get_reviews`, or `gh api repos/<owner>/<repo>/pulls/<number>/reviews`; state
  `PENDING`). Never auto-discard it, even from the connected account: it may
  belong to a run in another session. If one exists, stop, ask the user, and
  make no other PR mutation. If neither read works, do not post.
- Find this skill's latest prior report by the body marker
  `<!-- roast:review head=<sha> -->`, in both reviews and issue comments (the
  `gh` fallback posts a comment). If present, review only the code delta
  since that SHA and note which earlier findings stand, were fixed, or no
  longer apply; do not re-post unchanged ones. Title, description, and branch
  name are PR-level: re-check them every time.

## Default Path

1. Fetch the PR (title, body, commits, diff).
2. Compare the diff with the description/linked task; flag planned-but-missing
   and shipped-but-unplanned work.
3. Check branch name, each commit title/body, and PR title/body against the
   policies.
4. Scan the full diff for secrets, tokens, keys, or credentials before any
   file-type exclusion, including generated, vendored, and lockfiles. Flag any
   as Critical.
5. Check correctness, error handling, edge cases, and consistency with the
   touched files' patterns. Skip generated, vendored, and lockfile diffs for
   this pass only. A large diff is reviewed file by file, logic and
   security-sensitive files first, never silently truncated.
   - Past a handful of files, split the pass across parallel read-only
     subagents (e.g. `Explore`), each with a disjoint subset plus the Sources Of
     Truth. They get no git/GitHub write tools and post nothing.
   - Before splitting, skim for cross-file relationships (a shared type, schema,
     or config touched in several files). Merge overlapping relationships into
     connected groups and give each whole group to one subagent.
   - Afterwards, check yourself the cross-file groups the skim flagged and any
     cross-file issue a subagent surfaced; skip only when there were none. You
     merge, rank, format, and post.
6. Triage each finding by the Triage section of `review-policy.md` (bundled
   section if the target copy has no triage rules): leave out what it lets you
   dismiss, and mark unrun bug findings as it describes. This pass writes no
   proof files; that is `forgehand`'s job. Also leave out a finding already
   declined: the same problem on a review thread that is not outdated and has a
   reply carrying `<!-- orchraft:declined -->` from the connected account. A
   marker from anyone else is ignored. First check that the finding is still
   false in the current code, not only that the cited guard, caller, or run is
   still there: look for new callers or paths. If it may now be real, report it
   again. Read threads with `pull_request_read` method `get_review_comments`
   (fallback: `gh api graphql` on `reviewThreads`, with `isOutdated`), every
   page of threads and of each thread's comments. Say in chat how many findings
   were left out. Rank by severity, and group findings on the same file/line
   into one inline comment.
7. Read `references/comment-format.md` in this skill's directory and format the
   findings by it, then post one review:
   - `pull_request_review_write` method `create` for a pending review.
   - `add_comment_to_pending_review` once per file/line, at most 20; put the
     rest in the summary's Unanchored findings block. Findings on lines outside
     the diff's hunks cannot anchor, so they go there too.
   - `pull_request_review_write` method `submit_pending` with the summary as
     body and event `COMMENT`.
   - If an add or submit call fails, stop, do not submit, and report that a
     pending review was left partially built on the PR, with the findings in
     chat, so the user can submit or discard it on GitHub.
   - Only if the MCP review-write path is unavailable, post the whole report as
     one comment: `gh api repos/<owner>/<repo>/issues/<number>/comments -f
     body=<report>`.
8. Confirm a returned review ID/URL (for the fallback, `id`/`html_url` or read
   the comment back). No error is not proof it posted.
9. Report the same findings in chat.

## Guardrails

- Never edit files, commit, or push.
- Never approve, merge, or request changes unless the user explicitly asks for
  that decision; posting a comment is not one.
- One review per pass: no multiple pending reviews or partial submits.
- Do not invent policies. Something wrong that no policy or visible convention
  covers is tagged `[JUDGMENT CALL]`, not given a severity.
- Subagents are read-only; their findings are never posted directly.

## Stop Conditions

- No open, non-draft PR for the branch: say to run `ship` first.
- GitHub MCP and `gh` both unavailable: report in chat that nothing was posted.
- No permission to comment (e.g. a fork PR): report it as a permissions issue,
  not an outage, and share findings in chat.
- The user asked for a private/local review only: do not post.
- Head SHA changed since the diff was fetched: re-fetch instead of posting.
- PR merged or closed before posting: report in chat only.
- A pending review already exists: ask the user to confirm discarding it, or to
  resolve it on GitHub.

## Handoff

- Use success phrasing only once the post is confirmed.
- Follow the Handoff Contract in `context/personality.md` (target repo copy when present, else `${CLAUDE_PLUGIN_ROOT}/context/personality.md`; if the target copy lacks that section, use the bundled contract).
- Report the PR number and finding counts by severity; with zero findings, just
  say so.
- If blocked or posting fails, state the blocker plainly and share findings in
  chat.

Example (opening line is a sample):

```text
🔥 Trial by fire done: three cracks in the armor. Roast the code, never the coder. ✨

PR #124: 3 issues found — 1 critical, 1 important, 1 minor.
Posted as a PR review with inline comments plus a summary.
```
