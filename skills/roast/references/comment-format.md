# Comment Format

Templates for `roast`'s inline comments and review-body summary.

Inline comment (one per line-specific finding, via
`add_comment_to_pending_review`): carry the fields from
`context/policies/review-policy.md`'s Findings Format section (severity,
finding, why it matters / what to do) and render them in the same visual
language as the review body, top to bottom:

1. **Severity alert**: a GitHub alert whose color matches the severity, with
   the same emoji as the scoreboard. Use `[!CAUTION]` 🚨 for Critical,
   `[!WARNING]` ⚠️ for Important, `[!NOTE]` 💡 for Minor, and `[!TIP]` 🤔
   for a judgment call. Its first line is the bold severity plus a
   two-to-four-word topic.
2. **What's wrong**: one or two sentences, with code identifiers, paths, and
   headings in backticks.
3. **🛠️ Fix**: the concrete remediation, starting with a verb.
4. **Suggestion block** (optional): when the fix is a small change to the
   anchored lines, add a ` ```suggestion ` block so the author can apply it
   in one click. Anchor the comment's `startLine`..`line` (side `RIGHT`) to
   exactly the lines the block replaces; omit it when the fix spans other
   lines or files.
5. **🤖 Prompt for AI agents**: a collapsed `<details>` holding a
   ` ```text ` block the author can paste into any coding agent. Make it
   self-contained, since the agent won't see the PR: file path, line range,
   and the quoted anchored text or nearest heading (lines shift as other
   fixes land), what's wrong, the fix, and how to confirm it worked. Keep
   it to plain instructions with no emoji or alert markup.

````markdown
> [!NOTE]
> **💡 Minor** · Table of contents out of sync

`Contents` stops at `Handoff`, but the file has a `## Response Examples`
section (line 114). `land`'s Contents already lists it.

**🛠️ Fix:** Add the missing entry so the table of contents matches the file.

```suggestion
- [Handoff](#handoff)
- [Response Examples](#response-examples)
```

<details>
<summary>🤖 Prompt for AI agents</summary>

```text
In skills/yap/SKILL.md, the Contents list (lines 12-21) ends at
"- [Handoff](#handoff)" but the file also has a "## Response Examples"
section. Add "- [Response Examples](#response-examples)" after the Handoff
entry. Confirm every "## " heading in the file has a matching Contents entry.
```

</details>
````

When several findings share one line (see `roast`'s Default Path step 6), post one
comment with an alert per finding, most severe first, and at most one
suggestion block. Put each finding's prompt directly under its own alert
and Fix line; place the single suggestion block after the last finding.

Review-body summary (the `submit_pending` body, covers everything that isn't
line-specific plus a rollup). Layout, top to bottom:

1. **Header** — `## 🔥 Roasted — PR #<number>: <full review / delta since
   <sha>>, <n> file(s)`. Build every field from this actual pass: the real
   PR number, whether it covers the whole PR or only the delta since the
   prior review's commit, and how many files this pass reviewed. Never copy
   the placeholder text below verbatim or leave a stale count from a
   different pass.
2. **Verdict callout** (always visible) — a GitHub alert, which renders as a
   colored box: `[!TIP]` (green) for zero issues, `[!WARNING]` (amber) for
   important/minor issues only, `[!CAUTION]` (red) when anything is critical.
3. **Scoreboard table** (always visible) — counts per severity plus judgment
   calls.
4. **One collapsed `<details>` per section** — bold name, topical emoji, and
   status in the `<summary>`. Put the section's checks in a ` ```diff ` block:
   `+` lines render green (passing check), `-` lines render red (issue),
   lines starting with a space stay neutral (judgment calls — not enforced).
   Hard-wrap at ~76 characters and repeat the same prefix on continuation
   lines; GitHub won't soft-wrap code blocks and an unprefixed continuation
   loses its color.
5. **`---` then a collapsed "Review info" footer** — commit range, full vs.
   delta review, files reviewed, standards used.
6. **Hidden marker** `<!-- roast:review head=<sha> -->` as the last line, so a
   later pass can find this skill's prior review and its commit reliably.

Keep GitHub alerts and the table at the top level — alerts don't render
inside `<details>`. Every `<details>` must open and close in a matched pair;
count them before posting, since one stray tag breaks the nesting of
everything after it.

````markdown
## 🔥 Roasted — PR #<number>: <full review / delta since `<sha>`>, <n> file(s)

> [!TIP]
> **Clean pass.** Nothing blocking. <[M] judgment call(s) worth a glance.>

| 🚨 Critical | ⚠️ Important | 💡 Minor | 🤔 Judgment calls |
| :---: | :---: | :---: | :---: |
| **[n]** | **[n]** | **[n]** | **[n]** |

<details>
<summary><b>🔭 Scope</b> — [✅ Pass / ❌ Issues / 🤔 Judgment call]</summary>
<br>

```diff
+ ✅ planned vs. shipped, no gaps
```

</details>

<details>
<summary><b>📐 Policy compliance</b> — [status]</summary>
<br>

```diff
+ ✅ branch name matches branch-policy.md
+ ✅ commit title/body follow commit-policy.md
- ❌ [IMPORTANT] PR body missing Validation section — add what ran
```

</details>

<details>
<summary><b>🔍 Code review</b> — [status]</summary>
<br>

```diff
+ ✅ no secrets in diff
  🤔 [JUDGMENT CALL] <note> — see inline comment
```

</details>

<details>
<summary><b>📎 Unanchored findings</b> — [count]</summary>
<br>

```diff
- ❌ [SEVERITY] <finding> — <required remediation>
```

<details>
<summary>🤖 Prompts for AI agents</summary>

```text
1. <self-contained prompt for the first unanchored finding>
2. <self-contained prompt for the next one>
```

</details>

</details>

---

<details>
<summary>ℹ️ Review info</summary>
<br>

- **Commits:** `<base-sha>`..`<head-sha>` (<full review / delta since `<sha>`>)
- **Files reviewed (<n>):** `<path>`, `<path>`
- **Standards:** `context/policies/review-policy.md`, `context/policies/`

</details>

<!-- roast:review head=<head-sha> -->
````

Omit the `Unanchored findings` block entirely when there are none — don't
post an empty collapsed section.

Write the finding text in the tone required by
`context/policies/writing-guidelines.md`: concise, technical, no marketing
language. The emoji, alerts, and color conventions above are this section's
own formatting, not a `writing-guidelines.md` requirement, and don't extend to
PR titles or descriptions.
