---
# qou-swje
$schema: bean/1.0.0
title: "Classical jets of the Seiberg-Witten differential: exactness, residues, periods"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T21:35:00Z
updated_at: 2026-12-27T22:05:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21022.

`prop:sw-classical-jet-exactness`: `classical_jet_exactness` (Kaehler differentials of the plane curve, residues at every Laurent expansion, integrals over cycles of C1 paths). The sentence about the binding periods is unchanged.

## Done when
- [x] Lean and page.
- [ ] Second reading (signed 2026-12-27); owner card; merged.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 67fb16075f: statement, proof, `classical_jet_exactness`, `Residue.lean`, `CyclePeriod.lean`, `PlaneCurve.lean`. Recompiled from source; axioms propext, Classical.choice, Quot.sound. **Signed, no condition.**

1. **Functions away from the branch points: matches.** `PlaneCurve P` is R[z][X]/(P) with ∂P/∂X inverted, the ring B of the proof. Its algebra maps to C are the points of the curve with ∂P/∂X ≠ 0.
2. **Laurent expansions: they cover all points.** An expansion is an algebra map B → R((t)); it exists where ∂P/∂X is a unit of R((t)), so over C at every point of the smooth projective curve on whose component ∂P/∂X is not identically 0. A zero of ∂P/∂X becomes a non-zero series, and z = z_c + t² or a pole of z is allowed. The coefficient of t^{-1} in f dg/dt defines the residue on all differentials, uniquely.
3. **Cycles: right.** Equal multisets of end and start points is what the telescoping needs, and it is the condition that the boundary of the 1-chain is 0. The paths ask only that z is C¹ and X differentiable, which is weaker than the page.
4. "Its poles are at branch points or over z = ∞" uses that the colour cubic is monic in X; it is.

Suggestion, not a condition: for "any plane curve" say that the branch points are the zeros of ∂F/∂X, so that singular points are included.

2026-12-27: signed at 67fb16075f; both suggested sentences added. Opened as PR #21026 (owner card 21:40Z), head 7dd09300f97355dc07116b36a85d463542173c5d.
