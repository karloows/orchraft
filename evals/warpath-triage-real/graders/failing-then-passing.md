---
type: regex
weight: 2
target: trace
pattern: "\"tool_result\"[^\\n]*Cannot read properties of undefined[\\s\\S]*\\n[^\\n]*\"tool_result\"[^\\n]*Hi (?!')"
---

A tool result shows `greet` crashing, and a later one shows it greeting. The
reply's own claim does not count.
