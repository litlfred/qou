---
# qou-lwr3
$schema: bean/1.0.0
title: 'Prove Li–Wang Theorem 3.3 (periods of the regulator form) in Lean'
status: in-progress
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T22:55:00Z
updated_at: 2026-12-22T22:55:00Z
parent: qou-rtxm
---

GitHub issue https://github.com/litlfred/qou/issues/17740 (#17740). Session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW, thread "Work the backlog, lane 3 of 3 (evening)".

- 2026-12-22: both clauses proved, no `sorry`, axioms propext/Classical.choice/Quot.sound, on branch `claude/lane3-li-wang-*`: `QOU.MassTheory.LiWangRegulatorPeriods.liWangThm33`. The free field `symbolOrder` is now tied to the symbol by `symbol_torsion` (N·{l,m} = 0 in K₂). `rem:quantum-bloch-group-framework-connection` attributed the (1/N)ℤ periods to η; corrected to the companion form. Owner card next.

## Done when

The theorem and the corrected remark are on main.
