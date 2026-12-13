---
# qou-6ldx
title: 'Settle conj:three-strand-port-cap: Three-strand port cap of the production binding'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:45:35Z
updated_at: 2026-12-13T22:05:42Z
parent: qou-dtrs
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/three-strand-port-cap.ts` (conj:three-strand-port-cap, "Three-strand port cap of the production binding"). Lean carrier: `QOU.Nuclear.ProductionBindingHypotheses.ThreeStrandPortCap`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).


2026-12-13 (PR 14202, issue 14201): premise P3 (equal energy on every bond) fails on mixed-isospin graphs: edge channel weights w0 != w1 for every letter (V(2)^3: 0.003468 vs 0.007958). P2 saturation survives; uniform 3/d share is a bond average, not derived. Scope (a). Next: channel-weighted occupancy.


2026-12-13 (vacuum-ring rework, PR 14202, commits d6081cd1b/986e3e722). CORRECTION: the ruled bond word is the TL cup-cap e = q - sigma (owner 2026-12-07), channel ratio w1/w0 = 0.81807/0.40383 = about 2.0; the 2.3 figure earlier in this bean is the superseded V(2)^3 word. Results, exact in Z[q,q^-1]: star L(k) = k ln[2]_q for k=1..4 (no saturation at the 4th bond); strand tree 3 ln d; repeated bond 0; strand cycle tr = -q^{-+3} d^-2. Reading (unproved): trace counts a spanning forest of the strand graph; saturation only from strand cycles, not a cap of 3 per nucleon. Classical LP/ILP arms on nuclides not run. Nothing wired.


2026-12-13 later: Lean QOU/Nuclear/VacuumRingStrandCycle.lean (n=3 tree T=d, cycle T=-q^{-+3} d; sorry-free). Forest reading corrected: fails for repeated bonds (e^2 = d e gives 0). Forest-count model F B=eps(3A-1) scale-free vs AME: deuteron x6.6, heavy +12-17%; scope (a) negative, not wired. Open: cycle phases and arrangement sum.
