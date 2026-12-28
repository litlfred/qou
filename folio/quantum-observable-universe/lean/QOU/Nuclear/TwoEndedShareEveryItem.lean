import QOU.Nuclear.TwoEndedProjectorShare

/-! # A bond share that counts both ends: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.TwoEndedProjectorShare

open QOU.Nuclear.ProjectorBondShare

/-- **The share that counts both ends, every item.** Let `u = s + s` over an ordered commutative
ring. (1) At every degree `d` the bond budget is twice the end budget, and `12 s = 3` gives
`12 u = 6`. (2) If `(q² + 1)² s = q²`, then `(q² + 1)² u = 2 q²` and `2 u ≤ 1`, with equality
exactly when `q² = 1`. -/
theorem two_ended_share_every_item {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {s u : R} (hu : u = s + s) :
    ((∀ d : R, d * u = 2 * (d * s)) ∧ (12 * s = 3 → 12 * u = 6)) ∧
    ∀ q : R, (q ^ 2 + 1) ^ 2 * s = q ^ 2 →
      (q ^ 2 + 1) ^ 2 * u = 2 * q ^ 2 ∧ 2 * u ≤ 1 ∧ (2 * u = 1 ↔ q ^ 2 = 1) := by
  haveI : BondEnergyCountsBothEnds s s u := ⟨hu⟩
  exact ⟨⟨fun d => two_ended_budget, two_ended_budget_six⟩, fun q hs =>
    ⟨two_ended_projector_share hs, two_ended_share_le_half hs, two_ended_share_eq_half_iff hs⟩⟩

end QOU.Nuclear.TwoEndedProjectorShare
