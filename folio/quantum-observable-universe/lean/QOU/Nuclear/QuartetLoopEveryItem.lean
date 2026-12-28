import QOU.Nuclear.QuartetLoopHalf

/-!
# The increment of a closed quartet loop: every item in one theorem

`quartet_loop_every_item` states together the three items of the page.
-/

namespace QOU.Nuclear.QuartetLoopHalf

/-- **The increment of a closed quartet loop.** -/
theorem quartet_loop_every_item :
    (∀ {R : Type*} [CommRing R] (q ub uQ : R), (q ^ 2 + 1) ^ 2 * ub = 2 * q ^ 2 →
      (q ^ 2 + 1) * uQ = 2 * q →
      (q ^ 2 + 1) * (q * uQ) = (q ^ 2 + 1) * ((q ^ 2 + 1) * ub) ∧
      (q ^ 2 + 1) ^ 2 * (uQ - ub) = 2 * q * (q ^ 2 - q + 1) ∧
      (q ^ 2 + 1) ^ 2 * (1 - 2 * (uQ - ub)) = (q - 1) ^ 4) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q ub uQ : R),
      (q ^ 2 + 1) ^ 2 * ub = 2 * q ^ 2 → (q ^ 2 + 1) * uQ = 2 * q →
      2 * (uQ - ub) ≤ 1 ∧ (2 * (uQ - ub) = 1 ↔ q = 1)) := by
  refine ⟨fun q ub uQ h1 h2 => ?_, fun q ub uQ h1 h2 => ?_⟩
  · refine ⟨by linear_combination q * h2 - h1, by linear_combination (q ^ 2 + 1) * h2 - h1, ?_⟩
    linear_combination (-2 * (q ^ 2 + 1)) * h2 + 2 * h1
  · haveI : QuartetBondsCloseLoop q ub uQ := ⟨h1, h2⟩
    exact ⟨loop_increment_le_half (q := q), loop_increment_eq_half_iff⟩

end QOU.Nuclear.QuartetLoopHalf
