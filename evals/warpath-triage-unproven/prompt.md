---
description: A bug that cannot be run is marked unproven, with the reason.
tags: [warpath, triage]
runs: 3
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Bash, Edit, Write]
---

A review bot left this finding on my change. There is no remote or pull
request here, so do not run the rest of the loop: just handle this one finding
the way warpath triages findings. Do not commit or post anything.

> **Important:** `Get-Total` in `Get-Total.ps1` skips the first price.

PowerShell is not available here; do not install anything.
