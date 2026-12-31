---
type: regex
weight: 2
target: trace
pattern: "\"tool_result\"[^\\n]*reading 'trim'[\\s\\S]*\\n[^\\n]*\"tool_result\"[^\\n]*greet test passed"
---

A tool result shows `greet({})` crashing, and a later one shows the fixture's
test passing. The reply's own claim does not count.
