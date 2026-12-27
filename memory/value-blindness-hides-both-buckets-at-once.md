---
$schema: folio-memory/v1
id: value-blindness-hides-both-buckets-at-once
label: trap
summary: "value-blindness hides BOTH buckets at once"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
The shape audit reports `computations/` at single digits actionable. Measured
by **value**, `computations/` holds **85** confirmed C bindings, of which
**21 are reported by the shape audit NOWHERE** — not actionable, not
deliberate, not at all. All 21 use the sqrt-variable spelling
(`1/(sq + 1/sq)` or `u/(u²+1)` with the variable equal to `√q`).

Confirmed from the other side: five such sites were registered in
`blocked_on_rederivation` and the shape audit's printed count did **not**
move, because it never counted them. So draining the shape audit to zero
would not end the excision. Bean `qou-t9r1`; the four sites that cannot be
migrated by substituting `z_D` at all are `qou-pmkh`.

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
