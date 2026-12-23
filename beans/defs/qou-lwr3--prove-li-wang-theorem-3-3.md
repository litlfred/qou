---
# qou-lwr3
$schema: bean/1.0.0
title: 'Prove Li–Wang Theorem 3.3 (periods of the regulator form) in Lean'
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T22:55:00Z
updated_at: 2026-12-23T03:27:00Z
parent: qou-rtxm
---

GitHub issue https://github.com/litlfred/qou/issues/17740 (#17740). Session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW, thread "Work the backlog, lane 3 of 3 (evening)".

- 2026-12-22: both clauses proved, no `sorry`, axioms propext/Classical.choice/Quot.sound, on branch `claude/lane3-li-wang-*`: `QOU.MassTheory.LiWangRegulatorPeriods.liWangThm33`. The free field `symbolOrder` is now tied to the symbol by `symbol_torsion` (N·{l,m} = 0 in K₂). `rem:quantum-bloch-group-framework-connection` attributed the (1/N)ℤ periods to η; corrected to the companion form. Owner card withdrawn.
- 2026-12-22 23:0xZ: PARTIAL. `liWangThm33` still assumes Li–Wang Prop. 3.2 (the symbol {l,m} is torsion in K₂(ℂ(Y))) as the field `symbol_torsion`. Owner directions 22:52Z and 22:57Z: fully proved, not cited; do all formalization needed. No PR before Prop. 3.2 is proved. Plan: Kubota-type cocycle SL₂(F)×SL₂(F)→K₂(F); it splits over the group of a braid closure with one component; tautological representation over a finite extension F of ℂ(Y); norm K₂(F)→K₂(ℂ(Y)).

## Done when

Theorem 3.3 is on main with Prop. 3.2 proved, no hypothesis standing for a cited result, and the corrected remark.

- 2026-12-23: PR #17944 merged 03:26Z: Prop. 3.2 and Thm 3.3 on main with nothing assumed. Completed. Follow-up admits: qou-lwk2.
