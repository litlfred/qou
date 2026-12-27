---
$schema: folio-memory/v1
id: the-same-rest-graphql-split-blocks-reads-and-it-has-a-rest-way-round
label: trap
summary: "the SAME REST/GraphQL split blocks READS, and it has a REST way round"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Measured 2026-09-04 across `qou#6528`, `#6576`, `#6602`, `#6627`, `#6651`:
`pull_request_read` with `method: "get_review_comments"` returned
*"API rate limit already exceeded for user ID 662242"* on **every** attempt for
**~10 hours**, while REST methods on the same tool answered instantly
throughout. Same two-budget split as the write case above, one tool over.

**Which method is which** — this is the part that saves the time:

| method | API | during the outage |
|---|---|---|
| `get_review_comments` (review **threads**) | GraphQL | dead |
| `get` (merge state, head sha, counts) | REST | fine |
| `get_reviews` | REST | fine |
| `get_comments` (issue-level) | REST | fine |
| `get_files`, `get_commits`, `get_diff` | REST | fine |

**So a GraphQL outage does NOT stop you answering "are there open review
threads?"** A review thread cannot exist outside a review, so `get_reviews`
returning `[]` proves there are none; `get_comments` covers the issue-level
ones. Together they settle it without GraphQL.

**Cost of not knowing this:** I reported "review threads remain unread" across
four consecutive PRs, correctly but needlessly — the answer was one REST call
away each time. Worse, the principle was **already in this very file** (point 2
above, *"do not generalise 'rate limited' across the whole API"*) and I
re-derived it instead of reading it. In this environment `MEMORY.md` and its
siblings are **not injected** into the prompt (see AGENTS.md); nothing reads
them for you.

**Also note the duration.** ~10 hours is far longer than a normal GitHub
rate-limit window (1 h), so do not plan on it clearing within a session — take
the REST route rather than waiting.

### Amendment 2026-09-14 (`qou#7383`) — there IS a direct REST twin, and the CCR route was 503 while it worked

Two things the table above does not say, measured in one check-in.

**1. `get_review_comments` has a plain-REST twin and it is not `ccr/`.** The
row marks it "dead" with no replacement, so the entry recommends *inferring*
the answer from `get_reviews == []`. The underlying endpoint answers directly:

```sh
curl -H "Authorization: Bearer $GITHUB_TOKEN" -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/litlfred/qou/pulls/<n>/comments?per_page=100"

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/update-pull-request-partial-write.md` (owner card "Traps and stable facts only")._
