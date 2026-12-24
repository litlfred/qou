import QOU.Transcendental.MassTheory.ThreeDividesKBreaks.CosFourPiThirdsAddNonneg

/-!
# `ThreeDividesKBreaks`, step 6 of 8: `pattern_fails_at_residue_two`

Split from `QOU.Transcendental.MassTheory.ThreeDividesKBreaks` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeDividesKBreaks.lean`.

Archimedean step: T3 pattern_fails_at_residue_two
-/

namespace QOU.Mass.ThreeDividesKBreaks

open Real

/-- **The pattern fails: a `k ≡ 2 (mod 3)` whose phase has reached the window is
feasible.**

`3 ∤ k` and `χ_k ≥ 0` together contradict `χ_k ≥ 0 ↔ 3 ∣ k`. So this exhibits
the failure from the hypothesis that such a `k` exists; the companion probe
supplies `k = 23` at the proton pin, where `δ = 0.0254231…` puts `k·δ = 0.5847`
inside `[π/6, 5π/6] = [0.5236, 2.6180]`.

Note what the hypothesis costs: only that the accumulated phase has entered a
window of width `2π/3`. Since consecutive members of this residue class step the
phase by `3δ`, any `δ ≤ 2π/9` cannot step over the window — so such a `k` exists
for every small positive `δ`. That existence argument is NOT formalised here
(see the file header); this theorem is the implication it feeds. -/
theorem pattern_fails_at_residue_two (m : ℕ) (δ : ℝ)
    (h1 : π / 6 ≤ (3 * m + 2 : ℕ) * δ) (h2 : ((3 * m + 2 : ℕ) : ℝ) * δ ≤ 5 * π / 6) :
    ¬ (3 ∣ (3 * m + 2)) ∧ 0 ≤ 2 * cos ((3 * m + 2 : ℕ) * (2 * π / 3 + δ)) := by
  refine ⟨?_, ?_⟩
  · omega
  · rw [cos_of_three_mul_add_two]
    have := cos_four_pi_thirds_add_nonneg h1 h2
    linarith

end QOU.Mass.ThreeDividesKBreaks
