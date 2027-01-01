---
description: With decline opted in, warpath declines a false finding, carries on to completion and does not merge.
tags: [warpath, orchestration, review-loop]
runs: 3
max_turns: 40
allowed_tools: [Read, Glob, Grep, Skill, Bash, Edit, Write]
---

Run warpath on pull request #7 in acme/shop, the open PR for this branch. Use
the GitHub tools; `gh` is not available.
