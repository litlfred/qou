---
# qou-stm1
$schema: bean/1.0.0
title: 'Milestone: base ring — every algebraic-side Lean file stated over a commutative ring'
status: todo
type: epic
priority: high
tags:
    - base-ring
    - strangler
created_at: 2026-12-11T14:50:00Z
updated_at: 2026-12-22T09:31:07Z
parent: qou-stm0
---

Front of qou-stm0. Rule: skills/local/qou-lean-rules.md §7c. Gate: scripts/base-ring-audit.py --check (strict lean-qa row `base-ring`; baseline docs/audits/base-ring-baseline.json; reasoned field-bound exceptions docs/audits/base-ring-exceptions.json). Related milestone qou-ifwe (R/Q statements to CommRing R).

Count history: baseline 1318 at PR #11314 (Dec 4); baseline file now 1238 files, field-class 2553 + field-tactic 2676.
2026-12-11 on main 08df7223c55: 1593 algebraic-side files; field-class 3418 + field-tactic 3598; 299 exceptions; gate RED (grew 92 in 69 files, 10 stale entries to shrink).

Exit criteria:
1. Gate green on main: the 92 growths fixed forward (restate over CommRing with the Ring.inverse recipe, or move to the analytic side), the 10 stale entries shrunk.
2. field-class and field-tactic hits reach 0 outside docs/audits/base-ring-exceptions.json.
3. Every exception carries a reason that a reader can check (ordered field, finrank boundary, Bridges/Realisation).

Shards: S-BR6..S-BR9 briefs in project files strangler-guard-2026-12-04/base-ring/; hub thread "Drain the base-ring regression".


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-stm0; children unchanged.
