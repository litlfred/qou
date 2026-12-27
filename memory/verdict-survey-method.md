---
$schema: folio-memory/v1
id: verdict-survey-method
label: stable
summary: "verdict survey method"
createdAt: 2026-09-06
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
A verdict-word grep of `docs/audits` + `.beans` returns 366 files ("closed"
matches "closed form"). Go **from the C surface outward** instead: for each
file with a confirmed C binding, find the docs/beans naming its stem, count
strong verdicts, check for C-scoping words — 43 strong pairs, read at the
citing line. Result: outside the `c_k` ladder arc the corpus's refutations bind
both conventions or rest on D; inside it they are C-conditional and the
individual docs do not say so (AGENTS.md's `c_k` banner and `qou-cds1` carry the
scoping). List and classes in
`docs/audits/2026-09-06-convention-c-excision-and-c-conditional-gates.md` §4.

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
