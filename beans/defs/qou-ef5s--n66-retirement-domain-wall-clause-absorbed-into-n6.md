---
# qou-ef5s
$schema: bean/1.0.0
title: 'N66 retirement: domain-wall clause absorbed into N64, which does not state it'
status: todo
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-25T16:08:12Z
parent: qou-nt00
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

N66 (retired in 39f2e684bbb / #18934) is closed by NTableCrossRowEquivalences (#18922), which only matches formulas to N18, N32, N64; the extra-direction/domain-wall clause is said to be absorbed into N64, but N64 does not state it.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).
