---
# qou-gwc1
$schema: bean/1.0.0
title: 'Prove the Garoufalidis–Wheeler connection formulas (Theorems 1.4 eq. (18) and 1.7(a)) in Lean'
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T21:50:00Z
updated_at: 2026-12-23T02:55:00Z
parent: qou-rtxm
---

GitHub issue https://github.com/litlfred/qou/issues/17709 (#17709). Session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW, thread "Work the backlog, lane 3 of 3 (evening)".

- 2026-12-22: both proved, no `sorry`, axioms propext/Classical.choice/Quot.sound, on branch `claude/lane3-gw-connection-1797975600` (stacked on PR #17615). `QOU.QCalculus.GaroufalidisWheelerConnection.connection_formula` gives `GWTheorem17a_holds`; `QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection.connection_formula` is (18) for every order `r` and every parameter vector at which U and V are given by their series and invertible. Owner card open.
- Not covered: modularity of the cocycle of V (Theorem 1.7(b), last clause of Theorem 1.4); it needs the Faddeev state integrals.

## Done when

Both theorems are on main.

- 2026-12-23: PR #17717 merged 2026-12-23T01:41Z; both connection formulas on main. Completed.
