---
$schema: folio-memory/v1
id: github-strips-bare-angle-bracket-placeholders-from-comment-bodies-qou
label: trap
summary: "GitHub strips bare `<angle-bracket>` placeholders from comment bodies (`qou-gaoa`)"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Observed on #5419: a comment posted with `json.load(open("<main's version after
#5367>"))` inside a ```python fence was stored as `json.load(open(""))`. The
placeholder was gone from the stored body (read back through the API), so it was
removed before storage, and the code fence did not protect it. Backticked inline
spans did survive.

So in any text that becomes a GitHub comment, issue or PR body, write
placeholders as `#NNN`, `{one sentence}` or `COMMIT-SHA`, never `<...>`.
`local/coordinate`'s posted templates were converted to that form; the last bare
pair, in the §4 triage-report header, was converted with this note. Placeholders
in commands an agent runs itself (`gh pr view <N>`) are never posted and do not
need changing.

One observation and a plausible mechanism (HTML-tag sanitising on the raw body);
recorded as a trap, not as a measured rule about every endpoint.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/agent-ops-traps.md` (owner card "Traps and stable facts only")._
