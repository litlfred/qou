---
# qou-rmt1
$schema: bean/1.0.0
title: "Correct and prove Ramanujan's master theorem in Lean"
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - citation-lean
created_at: 2026-12-22T20:41:00Z
updated_at: 2026-12-22T20:56:46Z
parent: qou-pcit
---

`HasseFractionalDividedPower.RamanujanMasterTheorem` is a named cited statement with the growth condition `A < pi` and the Gamma form `F(x) = sum phi(k) (-x)^k / k!`. That mixes Hardy's two forms and is false: for `phi(z) = e^{iaz}` with `pi/2 < a < pi`, `F(x) = exp(-e^{ia} x)` grows exponentially, so its Mellin integral diverges. The Gamma form needs `A < pi/2` (Gamma decays like `e^{-pi|t|/2}`).

## Done when

The statement carries `A < pi/2` and is a proved theorem, with the failure for `pi/2 < A < pi` recorded (no sorry, no new axioms).

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7).

2026-12-22: proved, `RamanujanMaster.Admissible.hasMellin` and `ramanujanMasterTheorem_holds`, standard axioms; counterexample to the old condition in `RamanujanMaster/GrowthConditionSharp.lean`. Waits for the owner card named in qou-hlr1. Patch: milestone-drain-2026-12-22/round5/ramanujan-master.

Merged to main in PR 17695.

2026-12-22: merged to main in PR 17695.
