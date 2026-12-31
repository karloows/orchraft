# Review Threads

How `ship` resolves or declines a pull request review thread. The approval
rules in `ship`'s Default Path apply to every action here.

## Resolving a fixed finding

Use `pull_request_review_write` (method `resolve_thread`). If that MCP path is
unavailable, fall back to:

```bash
gh api graphql -f query='mutation($id:ID!){resolveReviewThread(input:{threadId:$id}){thread{id isResolved}}}' -f id="$thread_id"
```

`$thread_id` is the review thread's GraphQL node ID. Confirm the response
reports `isResolved: true` before treating it as resolved.

Match each resolution to the finding it fixes; never resolve threads wholesale.
A finding posted as an "outside diff range" or general PR comment (common from
CodeRabbit, since threads exist only on diff-hunk lines) has no thread to
resolve. Say so plainly instead of treating it as resolved.

## Declining a finding

For a false positive, deliberate tradeoff, or out-of-scope finding, draft a
short, technical reply with the concrete reason it won't be fixed. End the
visible text with a blank line and the hidden marker
`<!-- orchraft:declined -->`, which `reckoning` searches for; it is not part of
the stated reason.

Once authorized per `ship`'s Default Path, post it with `add_reply_to_pull_request_comment`. If that
MCP path is unavailable, fall back to:

```bash
gh api --method POST "repos/$owner/$repo/pulls/$number/comments" -f "body=$reply" -F "in_reply_to=$parent_review_comment_id"
```

Keep the shell variables quoted: an unquoted multiline reply can be parsed as
redirection or split into several arguments. Never use `gh pr comment`, which
creates a top-level comment `reckoning` will not find. This `gh api` form
matches GitHub's documented behavior but has not been exercised live here, so
confirm the response carries a valid `id`/`html_url` the first time it fires.

Leave the thread unresolved unless the user separately asks to resolve it.
