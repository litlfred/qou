import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.BranchDataOfCubic

/-!
# `FiveTwoSaddleSumRule`, step 3 of 6: `sum_reflection_of_branch`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoSaddleSumRule.lean`.

Archimedean step: T1 sum_reflection_of_branch
-/

namespace FiveTwo
open Complex

/-! ### The reflection reduction

The analytic content of the partial derivation. `Li` is abstract: the only
thing assumed about it is the reflection identity, so this theorem is exactly
as strong as that identity and no stronger. -/

/-- **Summing the dilogarithm reflection identity over the three roots.**

Given the reflection identity `Li z + Li (1−z) = π²/6 − log z · log(1−z)` and
the branch data of the cubic — `2·log yⱼ − 3·log(1−yⱼ) = 2πi·εⱼ`, which is
what `y² = (1−y)³` gives after taking logarithms — the `Li` values at `1−yⱼ`
are eliminated in favour of log-squares:

    Σ Li(yⱼ) + Σ Li(1−yⱼ)
      = π²/2 − (2/3)·Σ(log yⱼ)² + (2πi/3)·Σ εⱼ·log yⱼ

This is **one equation in the two unknowns** `Σ Li(yⱼ)` and `Σ Li(1−yⱼ)`. It
does not close the sum rule; see `FiveTwoDilogLadder`. -/
theorem sum_reflection_of_branch
    (Li : ℂ → ℂ) (y ε : Fin 3 → ℂ)
    (hrefl : ∀ z : ℂ, Li z + Li (1 - z)
      = (Real.pi : ℂ) ^ 2 / 6 - Complex.log z * Complex.log (1 - z))
    (hbranch : ∀ j, 2 * Complex.log (y j) - 3 * Complex.log (1 - y j)
      = 2 * (Real.pi : ℂ) * I * ε j) :
    (∑ j, Li (y j)) + (∑ j, Li (1 - y j))
      = (Real.pi : ℂ) ^ 2 / 2 - (2 / 3) * ∑ j, Complex.log (y j) ^ 2
        + (2 * (Real.pi : ℂ) * I / 3) * ∑ j, ε j * Complex.log (y j) := by
  have per : ∀ j, Li (y j) + Li (1 - y j)
      = (Real.pi : ℂ) ^ 2 / 6 - (2 / 3) * Complex.log (y j) ^ 2
        + (2 * (Real.pi : ℂ) * I / 3) * (ε j * Complex.log (y j)) := by
    intro j
    have hk : Complex.log (1 - y j)
        = (2 * Complex.log (y j) - 2 * (Real.pi : ℂ) * I * ε j) / 3 := by
      linear_combination (-1 / 3 : ℂ) * hbranch j
    rw [hrefl (y j), hk]; ring
  simp only [Fin.sum_univ_three]
  linear_combination per 0 + per 1 + per 2

end FiveTwo
