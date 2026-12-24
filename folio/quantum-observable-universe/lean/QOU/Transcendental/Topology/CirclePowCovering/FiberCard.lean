import QOU.Transcendental.Topology.CirclePowCovering

/-!
# `CirclePowCovering`, step 3 of 3: `powMap_fiber_card`

Split from `QOU.Transcendental.Topology.CirclePowCovering` so that each module carries
one archimedean step (strangler ratchet `transcendental-per-theorem`). The overview is
in the root file.

Archimedean step: T3 powMap_fiber_card
-/

namespace QOU.Transcendental.Topology.CirclePowCovering

/-- Each fibre of `powMap d` has exactly `d` points. -/
theorem powMap_fiber_card (d : ℕ) (hd : 0 < d) (x : S1) :
    Nat.card ↥(powMap d ⁻¹' {x}) = d := by
  rw [← Nat.card_congr (powMap_isEvenlyCovered d hd x).fiberHomeomorph.toEquiv,
    Nat.card_eq_fintype_card, Fintype.card_fin]

end QOU.Transcendental.Topology.CirclePowCovering
