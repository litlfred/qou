---
# qou-m3fu
$schema: bean/1.0.0
title: 'mu3 follow-ups: retire the 0.297 / 1.585 literals and the remaining |chi| probes'
status: todo
type: task
priority: normal
created_at: 2026-12-22T21:50:00Z
updated_at: 2026-12-22T21:50:00Z
parent: qou-rtxm
---

PR #17562 is merged: the signed cyclic tr_M under convention D gives c3 = 0.19153 MeV and r* = 2.458. Several places still need the same change:

- About nine other mu3/deltalambda probes still use sum y|chi| or the 0.297 literal.
- convention_systematic_audit_probe.py still labels |chi| as canonical and has a stale "0.0000 %" docstring.
- 29 Lean files mention 0.297 or 1.585.

The full list is in computations/deltalambda/mu3-signed-trace-rerun.result.md. Any change to a number in the paper or in Lean needs an owner card first.
