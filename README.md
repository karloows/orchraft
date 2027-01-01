<p align="center">
  <img src="assets/orc.png" alt="The orchraft orc" width="210">
</p>

<h1 align="center">Orchraft</h1>

<p align="center">
  <strong>Never write a branch name, commit message, or PR description by hand again.</strong><br>
  <em>Nothing touches git until you say go, chief.</em>
</p>

<p align="center">
  <a href="https://github.com/karloows/orchraft/actions/workflows/validate-plugin.yaml"><img alt="Plugin validation" src="https://img.shields.io/github/actions/workflow/status/karloows/orchraft/validate-plugin.yaml?style=flat-square&label=checks&color=6B7A4B"></a>
  <img alt="18 skills" src="https://img.shields.io/badge/skills-18-6B7A4B?style=flat-square">
  <img alt="Runs on Claude Code, Codex, Grok Build, Cursor, Devin and OpenCode" src="https://img.shields.io/badge/runs%20on-Claude%20Code%20%C2%B7%20Codex%20%C2%B7%20Grok%20%C2%B7%20Cursor%20%C2%B7%20Devin%20%C2%B7%20OpenCode-1B1712?style=flat-square">
  <a href="LICENSE"><img alt="License Apache 2.0" src="https://img.shields.io/badge/license-Apache--2.0-1B1712?style=flat-square"></a>
</p>

The orc talks back. Here's an illustrative exchange, start to finish:

```text
chief ▸ the login crashes on a null token — fix it

orc   ▸ We read before we swing: the guard was missing in
        src/auth/session.ts. Patched it.
        Validation: `npm test -- auth` → passed.

        Nothing committed. Say the word when you want it shipped.

chief ▸ ship it

orc   ▸ 🚢 Grah! War party launched. PR #123 holds the beach for review, chief. ✨

        Branch: `fix/login-null-token`
        Commit: `fix(auth): guard null login token`
        PR: https://github.com/example/repo/pull/123
        Validation: `npm test -- auth`
```

You already write the fix. Then comes the part nobody enjoys: naming the
branch, writing the commit, drafting the PR description, remembering what's
still open. That's the chore orchraft hauls — grounded in your repo's real
diff and history, not invented, and nothing touches git or GitHub until you
say go. Built first for the solo dev with no one else to hand the busywork
to.

The name joins *orchestration* and *craft*. The orc does the crafting.

<p align="center">
  <img src="assets/orc-intro.svg" alt="An orc sizes up a branch named test-final-2 and offers to name it, commit it, and open the PR — nothing touches main until you say go" width="820">
</p>

## Clan Laws

- **The chief decides.** No commit, push, merge, or PR comment happens without
  your go-ahead in the current turn, by default
  (`context/policies/approval-policy.md`). Opt into `Autonomous Mode` there if
  you want routine mutations pre-authorized — merge, force-push, delete, and
  issue close/reopen stay gated either way.
- **Your stronghold, your rules.** We read your project's policies, templates,
  and CI config first. Our bundled policies are only defaults.
- **No bluffing.** Branch names, commits, reviews, and explanations come from
  the real diff, history, and docs.
- **Any stack.** No assumptions about language, CI provider, or hosting.

## The War Band So Far

Each skill is one tool in the clan's kit. These are forged today; more are on
the anvil as we cover the rest of the lifecycle.

| Skill | Clan role | What it does |
| --- | --- | --- |
| `shaman` | 🪶 Shaman | Runs a read-only preflight for skills, policies, GitHub access, tools, config, and hooks. |
| `forgehand` | 🔨 Forgehand | Implements requested code changes and runs focused validation without shipping work. |
| `warplan` | 🗺️ Tactician | Drafts an implementation plan grounded in this repo's own conventions and precedent before any code is written. |
| `quest` | 📌 Quest-Giver | Triages, creates, or updates a GitHub issue before implementation starts. |
| `ship` | 🚢 Raid Captain | Creates a policy-compliant branch, commit, push, and pull request from the actual diff. |
| `roast` | 🔥 Trialmaster | Reviews the pull request against your repo's policies and posts findings as inline comments with fixes and copy-paste AI prompts. |
| `warpath` | ⚔️ Warpath | Repeats fix → ship → roast until the latest review reports zero findings, for at most 5 rounds; never merges. |
| `land` | 🏰 Haulmaster | Checks mergeability and CI, merges with the method your repository allows or your config names, syncs the base branch, and cleans up the branch. |
| `yap` | 🗣️ Scout | Explains a PR, file, error, policy, or dependency, citing real sources instead of guessing. Read-only. |
| `lore` | 📜 Loremaster | Adds or fixes code comments and docstrings across a diff, file, or PR to match your repo's lore policy. |
| `chronicle` | 📚 Chronicler | Drafts or updates standalone Markdown docs — feature write-ups, design docs, README/ROADMAP sections — grounded in the real diff, code, or history. |
| `runes` | 📖 Rune-Reader | Summarizes the live state of a branch, PR, checks, and standing review findings. Read-only. |
| `reckoning` | 🗂️ Reckoner | Lists every review finding consciously declined rather than fixed, across the whole repo's pull requests. Read-only. |
| `plunder` | 💰 Quartermaster | Reports real repo-wide shipping signal — PRs opened, findings roast caught and their fixed/declined fate, time-to-land. Read-only. |
| `muster` | 🧭 Warden | Reports actionable open-PR state — failing/pending checks, merge conflicts, unresolved review threads — across every repo you own. Read-only. |
| `herald` | 📯 Herald | Drafts release notes from the pull requests actually merged, plus any commit pushed straight to the base branch, then writes them into the GitHub release once you approve. |
| `warchief` | ⚔️ War Council | Chooses the next lifecycle role without treating orchestration as approval for mutations. |
| `watchtower` | 👁️ Watchtower | Surfaces a short read-only nudge about actionable PR state. |

## Developer Roles

Ask for work using these Orc role names. The skills are portable; named
subagents are optional host adapters. Roles never grant permissions or bypass
approval gates.

| Role | Use it for | Agent or skill |
| --- | --- | --- |
| Forgehand | Implementing code changes | Portable `forgehand` skill; named subagent where supported |
| Tactician | Planning implementation | Claude Code subagent `orchraft:tactician`; read-only `warplan` |
| Quest-Giver | Turning reports into issues | `quest` |
| Loremaster | Comments and docstrings | Claude Code subagent `orchraft:loremaster`; workspace edits only |
| Trialmaster | Reviewing code or pull requests | Claude Code subagent `orchraft:trialmaster`; read-only `roast` review |
| Scout | Explaining code, diffs, errors, or policies | Claude Code subagent `orchraft:scout`; read-only `yap` |
| Chronicler | README, ROADMAP, and design documents | Claude Code subagent `orchraft:chronicler`; workspace edits only |
| Rune-Reader | Branch, PR, checks, and review status | Claude Code subagent `orchraft:rune-reader`; read-only `runes` |
| Shaman | Setup and integration preflight | `shaman`; read-only |
| Haulmaster | Landing an approved pull request | `land` |
| Herald | Preparing release notes | `herald` |
| Warchief | Choosing the next lifecycle step | `warchief` |
| Warpath | Repeating fix → ship → roast until clean | `warpath` |

For example: “Use the Forgehand to fix this bug” or “Have the Trialmaster
review this pull request.” In Claude Code, invoke them as
`orchraft:forgehand`, `orchraft:trialmaster`, `orchraft:tactician`, and the
other listed agents. Direct skill names remain supported. Agents that can edit
workspace files still stop before commit, push, PR, issue, release, and merge
mutations.

Today's march is `warplan` → `quest` → `lore` → `chronicle` → `ship` →
`roast` → fix → `ship` → `roast` (repeat until clean) → `land` → `herald`, with `yap` available at any
point.

## What A March Looks Like

Asking for a fix gets you the fix and nothing more, as in the example at the
top of this page. Asking to ship is what sends it: `ship it` in the current
turn authorizes that whole run — branch, commit, push, and pull request.

The gate sits between the work and git, not inside `ship`: a request to fix,
address, or resolve something is approval to edit, never to commit. It does
not carry forward either — the next push to that branch needs the word again.
`roast` posts no review, `land` merges nothing, and `quest` closes no issue
until you say so.

## Status

Stable enough to build on. The public surface is the skill names, the policy
filenames and what they promise, and the `.orchraft.jsonc` keys — a breaking
change to any of those comes with a major version bump, so an upgrade never
moves the ground under an installed copy.

## Requirements

- Local `git` and file access — enough for `lore` and `chronicle` on a diff
  or file, and for `warchief`, which routes to the right skill without
  reading GitHub state itself.
- A host sandbox that permits Git metadata writes and network access for
  mutation workflows, or a host that supports per-command escalation. Some
  hosts keep `.git` read-only even when workspace files are writable; `ship`
  and `land` report that boundary rather than bypassing it.
- A GitHub MCP connector configured for the session, authenticated with
  write access (not just read) for `ship`, `roast`, `land`, and `quest` —
  they create/update pull requests, post reviews, merge, and manage issues.
  `gh` installed and authenticated works as a fallback when the MCP
  connector is unavailable mid-session.
- `gh` with write access for `herald` to publish release notes, since the
  GitHub MCP connector can't write releases. Drafting them needs only read
  access.
- Read-only GitHub access is enough for `runes`, `reckoning`,
  `plunder`, `watchtower`, `yap`, and `warplan` when they're only
  reading PR/issue state, not changing it.
- `gh` installed and authenticated for `muster`, specifically — it enumerates
  every repo you own via `gh api user/repos`, which no MCP tool in this
  session exposes directly. Read-only access is enough; it never writes.
- `jq` for the two ambient hooks (`watchtower-nudge.sh` and
  `main-commit-nudge.sh`) to parse their JSON input — both degrade to
  silence, not an error, when it's missing.

## Layout

- `skills/`: canonical agent skills, read directly by Claude Code, Codex,
  Grok Build, Devin, and (as a packaged plugin) Cursor once orchraft is
  installed, and registered by the OpenCode plugin or `.agents/skills/`
  install — no per-ecosystem symlink layer.
- `agents/`: optional host adapters for safe local implementation, planning,
  review, explanation, documentation, and status work. Portable behavior stays
  in `skills/`.
- `.claude-plugin/`: Claude Code plugin manifest and marketplace.
- `.cursor-plugin/`: Cursor plugin manifest and self-hosted marketplace,
  installed via Cursor's Customize → From GitHub Repository GUI or
  `cursor-agent`'s `/plugin` slash command.
- `.codex-plugin/` and `.agents/plugins/marketplace.json`: Codex CLI plugin
  manifest and marketplace, reading the same `skills/`.
- `.grok-plugin/`: Grok Build plugin marketplace, reading the same
  `skills/`.
- `hooks/`: a `SessionStart` hook that runs `watchtower`'s status checks
  automatically (a plain script, not a model call) so the nudge shows up
  without asking for it, and a `PreToolUse` hook that nudges — never
  blocks — when a `git commit`/`push` is about to run directly against the
  repository's default branch. The only ambient behaviors here — every
  other skill is invoked on purpose.
- `context/policies/`: reusable approval, branch, commit, config, lore,
  docs, review, sandbox, and PR writing policies.
- `context/formats/`: reusable tracking-card, pull request, and issue formats.
- `.orchraft.example.jsonc`: a starting point holding every setting at its
  default, with the accepted values in comments. Copy it to
  `.orchraft.jsonc` (or `.orchraft.json`) and edit what you want to change;
  `context/policies/config-policy.md` documents each setting and how it
  ranks against your repository's own settings. Optional — the skills work
  with no config file at all.
- `context/personality.md`: the orc's character and voice, and where it
  applies.
- `evals/`: `claude plugin eval` cases that check skill behavior (e.g. `ship`
  refusing to commit without a request) rather than file syntax.
- `scripts/check-rosters.sh`: a CI check that fails when a doc's skill list
  or skill count drifts from `skills/`.
- `scripts/opencode-plugin/orchraft-hooks.js`: OpenCode server plugin
  entrypoint (exported as package `.`) that registers bundled skills and
  ports the watchtower/main-branch nudges.
- `scripts/install-opencode.sh`: file-copy installer for OpenCode agents,
  context, and copy-install hook layout.
- `assets/`: art used by this README. `orc.png` is the mascot in the header,
  `orc-intro.svg` is the animated banner, and `orc-armor.png` is the original
  illustration that banner embeds — kept as the source of the artwork, not
  referenced directly by any page.

Edit the canonical skill files in `skills/` directly.

To enable external tracking-card context in a target project, copy
`context/formats/tracking-card.md` into that project's `context/formats/`
directory. Sessions can then read and draft cards in that format. If the
project also configures an MCP connector or local tracker command, sessions
can synchronize progress when the user enables it.

## Install As A Claude Code Plugin

```shell
/plugin marketplace add karloows/orchraft
/plugin install orchraft@orchraft
```

If the install reports that the plugin isn't active yet, run
`/reload-plugins` (or `/reload-plugins --force` if it warns about the prompt
cache).

The skills load as `/orchraft:shaman`, `/orchraft:forgehand`, `/orchraft:warplan`,
`/orchraft:quest`, `/orchraft:ship`,
`/orchraft:land`, `/orchraft:roast`, `/orchraft:yap`, `/orchraft:lore`,
`/orchraft:chronicle`, `/orchraft:runes`, `/orchraft:reckoning`,
`/orchraft:plunder`, `/orchraft:muster`, `/orchraft:herald`,
`/orchraft:warpath`, `/orchraft:warchief`, and `/orchraft:watchtower`. They read
`context/policies/` from your repo when present and fall back to the
policies bundled with the plugin.

The plugin also installs these compatible-host subagents: `orchraft:forgehand`,
`orchraft:trialmaster`, `orchraft:tactician`, `orchraft:scout`,
`orchraft:loremaster`, `orchraft:chronicler`, `orchraft:rune-reader`, and
`orchraft:warpath`.
Codex and Zed use the same roles through portable skills and their native
delegation features. Use requests such as “Use the Tactician to plan this
change” or “Have the Trialmaster review this diff.” Remote-mutating roles such
as Quest-Giver, Raid Captain, Haulmaster, and Herald remain skills so their
approval gates stay explicit.

To try a local checkout without installing, run
`claude --plugin-dir /path/to/orchraft`.

## Install As A Codex Plugin

```shell
codex plugin marketplace add karloows/orchraft
codex plugin add orchraft@orchraft
```

The skills load from the packaged `skills/` directory and read
`context/policies/` from your repo the same way. Codex can delegate these
workflows through its native subagent support; the Claude-specific `agents/`
files are not required.

## Install As A Grok Build Plugin

```shell
grok plugin marketplace add karloows/orchraft
grok plugin install orchraft --trust
```

The skills load the same way as in Claude Code and Codex, from the same
`skills/` files, and read `context/policies/` from your repo the
same way.

## Install As A Cursor Plugin

Cursor installs plugins through its Customize panel, or through the
`cursor-agent` CLI's interactive `/plugin` slash command — neither is a
single scriptable shell command like `codex plugin add`:

1. In the editor: open **Customize**, choose **From GitHub Repository**,
   enter `karloows/orchraft` to import it as a marketplace source, then find
   `orchraft` in the imported marketplace and install it.
2. In `cursor-agent`: run `/plugin` and follow its prompts to add
   `karloows/orchraft` as a marketplace and install `orchraft` from it.

The skills load the same way as in Claude Code, Codex, and Grok Build, from
the same `skills/` files, and read `context/policies/` from your repo the
same way. This install path hasn't been verified against a real Cursor app
yet — say so if you confirm or refute it.

## Install As A Devin Plugin (Formerly Windsurf)

Windsurf is now Devin Desktop. Devin reads orchraft's existing
`.claude-plugin/plugin.json`, so no Devin-specific manifest is needed:

```shell
devin plugins install karloows/orchraft
```

That adds orchraft to your personal scope, which Devin Desktop and the
Devin CLI both use; installed plugins show on Desktop's Customize →
Plugins page. The skills load as `/orchraft:ship`, `/orchraft:roast`, and
the rest, from the same `skills/` files. This install path hasn't been
verified against a real Devin install yet — say so if you confirm or refute
it.

Two things to know before installing. Devin injects a plugin's root
`AGENTS.md` into every session as an always-on rule, and no manifest
setting turns that off — so orchraft's `AGENTS.md`, which is written for
people working on orchraft itself, will sit in the context of every
project where the plugin is active. And Devin's docs don't say whether it
runs hooks from a Claude-format plugin, so don't count on the ambient
`watchtower` nudge there.

## Zed

orchraft doesn't ship a Zed extension, so nothing installs it into your
projects. To use it with the built-in Zed Agent, copy the skills you want
into your project's `.agents/skills/` and `context/` into your project
root — see
[Copy Into A Project](#copy-into-a-project). Zed then offers them as
invokable skills. External agents you run inside Zed, such as Claude Code
or Codex, ignore Zed's loader; install orchraft into that agent instead,
using its install section above.

`ship`, `roast`, `land`, and `quest` still need the GitHub access listed
under [Requirements](#requirements) to open pull requests, post reviews,
merge, and manage issues.

## Install As An OpenCode Plugin

orchraft ships as an OpenCode server plugin. Add it to `opencode.jsonc` in
the project or globally:

```jsonc
{
  "plugins": ["github:karloows/orchraft"]
}
```

For a local checkout, point at the directory instead:

```jsonc
{
  "plugins": ["/path/to/orchraft"]
}
```

The plugin entrypoint is `scripts/opencode-plugin/orchraft-hooks.js`
(exported as package `.`). On setup it registers the bundled `skills/*/SKILL.md`
files through `ctx.skill.transform` when that API is available, and installs
the `watchtower` and main-branch commit/push nudges by shelling out to the
same `hooks/*.sh` scripts the Claude Code hooks use.

### Agents and context

OpenCode server plugins can register skills and hooks, but the current V2
AgentEditor has no `add` operation, so orchraft agents and `context/`
policies are still installed as files. Run the installer from an orchraft
checkout:

```sh
git clone https://github.com/karloows/orchraft
cd orchraft
scripts/install-opencode.sh /path/to/your/project
```

It installs OpenCode-native files under `.opencode/`: `skills/` to `.opencode/skills/`,
`context/` to `.opencode/context/`, converted `agents/*.md` to
`.opencode/agents/`, hook scripts to `.opencode/hooks/`, and the hook plugin
copy to `.opencode/plugins/orchraft-hooks.js`. For cross-agent compatibility,
it also copies skills to `.agents/skills/` and context to `context/`.
Orchraft-shipped skill files are overwritten on every run (stale ones from
older revisions are left); existing context and agent files are kept.

If you load orchraft through `plugins` config, the `.opencode/plugins/orchraft-hooks.js`
copy is redundant and can duplicate nudges, so prefer one path.

Every agent without the `Agent` tool in its Claude definition gets
`task: deny`; read-only agents also get `edit: deny` and ask before shell
commands outside a short `git`/`gh`/`ls` allowlist. That is a guardrail, not
a sandbox: allowed commands can still redirect output or write through
options such as `git log --output=`, so agent instructions remain the rule.
OpenCode appends agent rules after project rules, so these shell rules win
over a project `shell` deny for the same command; re-add hard denies in the
generated agent files if you rely on them.

`warpath` delegates to `forgehand`, and to `trialmaster` for read-only
analysis before `roast`. OpenCode's default `experimental.subagent_depth` of
1 blocks subagents from starting subagents, so set it to `2` in your own
OpenCode config; the installer never edits that file.

### Hook behavior

`ctx.session.hook("context", ...)` runs the watchtower check once per session
(gated per session, not on `session.created`, so it also covers sessions
resumed with `opencode --continue`). `ctx.tool.hook("execute.after", ...)`
appends the main-branch commit nudge to built-in `shell` tool results.

Unlike the Claude Code `PreToolUse` hook this ports, the OpenCode nudge fires
after the `git commit`/`push` runs: `execute.before` has no result to append
to, and the model only sees tool results. It is an after-the-fact note, not a
pre-execution block.

The hooks need `bash`, `git`, and `jq`; `gh` is optional and degrades
watchtower to local-only/silence. The plugin resolves hook scripts from the
package `hooks/` directory when loaded as a package, or `.opencode/hooks/`
when installed by the copy installer.

### Verification notes (opencode 2.2.5)

Checked live against opencode 2.2.5: the default export `{id, setup}` shape
loads (the object-return `async (...) => ({hooks})` style documented at
opencode.ai/docs/plugins was rejected there with "Plugin must export a
default definition with an id and an effect or setup function");
`ctx.location.directory`, `ctx.session.hook`, `ctx.tool.hook`, and
`ctx.event.subscribe` all accepted calls without error. The built-in shell
tool is registered as `"shell"`, not `"bash"` (confirmed against
`packages/core/src/tool/plugin/shell.ts` at the v2.2.5 tag). Its successful
result is `{output, content, metadata}` where `output` is a structured object
and `content` is an array of `{type, text}` parts, except a backgrounded
command whose result is `{output: <string>, shellID, ...}` with no `content`.
The nudge is appended as a `content` part when possible, otherwise
concatenated onto `content` or `output`. The command's call-level `workdir`,
when set, is resolved and used as the nudge's working directory.

## First 60 Seconds

No command needed to see it work. As a Claude Code plugin install,
`watchtower`'s `SessionStart` hook fires on your very next session start,
resume, clear, or compact in a repo with something actionable — an open PR
with failing or pending checks, merge conflicts, or unresolved review
threads, a clean PR ready for `land`, or a local branch with uncommitted
changes and no PR yet. It says nothing when there's nothing worth
interrupting for.

## Copy Into A Project

For other agents, or to customize the files, copy the parts you need into a
target project:

- `skills/` for the canonical `shaman`, `forgehand`, `warplan`, `quest`, `ship`, `land`,
  `roast`, `yap`, `lore`, `chronicle`, `runes`, `reckoning`,
  `plunder`, `muster`, `herald`, `warpath`, `warchief`, and `watchtower`
  workflows.
- `context/policies/` for approval, branch, commit, lore, docs, review, and
  PR writing rules.
- `context/personality.md` for the orc voice the skills use in success lines.
- `hooks/hooks.json`, `hooks/watchtower-nudge.sh`, and
  `hooks/main-commit-nudge.sh` for the ambient `watchtower` nudge and the
  direct-to-default-branch commit/push nudge. This directory is only
  auto-discovered when loaded as a Claude Code plugin; outside that, copy
  all three files to `hooks/` at your project root and copy the `hooks`
  object from `hooks/hooks.json` into your own `.claude/settings.json`.
  Each command falls back from `${CLAUDE_PLUGIN_ROOT}` to
  `${CLAUDE_PROJECT_DIR}`, so it resolves either way without editing the
  path.

Copy `context/` together with the skills. The skills fall back to
`${CLAUDE_PLUGIN_ROOT}/context/` only when running as the plugin; outside it,
that path doesn't resolve.

Project-local instructions, PR templates, hooks, and CI checks should override
these defaults.

## Releases

Versioning and `CHANGELOG.md` are managed by
[release-please](https://github.com/googleapis/release-please). Merge the open
release PR to publish a new version; release-please writes the changelog
itself, so never edit `CHANGELOG.md` by hand.

## Star History

<a href="https://star-history.com/#karloows/orchraft&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=karloows/orchraft&type=Date&theme=dark" />
    <img alt="Star history of karloows/orchraft" src="https://api.star-history.com/svg?repos=karloows/orchraft&type=Date" />
  </picture>
</a>

## License

Apache-2.0
