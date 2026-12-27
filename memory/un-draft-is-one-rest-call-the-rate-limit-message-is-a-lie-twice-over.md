---
$schema: folio-memory/v1
id: un-draft-is-one-rest-call-the-rate-limit-message-is-a-lie-twice-over
label: stable
summary: "un-draft is ONE REST call; the rate-limit message is a LIE twice over"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
**`POST /repos/litlfred/qou/pulls/<n>/ccr/ready_for_review` → `200 {"draft":
false}`** — #7230 first try, **but `503` in outage windows (81 min, #7393): a
`503` HERE clears, the `403` below never does.** It fires after `draft:false` returned
the usual *"rate limit already exceeded for user ID 662242"*. Two misdirections
behind that message: `PATCH /pulls/<n> {"draft": false}` returns **200 with `draft`
still true** (REST ignores the field, silently), and GraphQL is **403-BLOCKED
session-wide from Claude Code, not rate-limited** — so spaced retry on that "limit"
can never clear, which is how ~2-4 h "waits" were mis-measured. **The 403 body
names the replacements** (`ccr/ready_for_review`, `ccr/convert_to_draft`,
`ccr/auto_merge`, `ccr/review_threads`, `ccr/comments/<id>/resolve`) — read a
GraphQL 403 body, never discard it. **Do NOT close-and-reopen** (owner ruling
2026-09-05, AGENTS.md §8a): the close+recreate route this entry recommended until
2026-09-12 is **RETRACTED**. Send the flip **alone**, then re-READ — a call
carrying title/body too can land those and drop only `draft` (`qou#6264`).
Detail: [`update-pull-request-partial-write.md`](update-pull-request-partial-write.md).

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
