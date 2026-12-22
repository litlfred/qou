import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Sign of a neutralised two-region kernel, over an ordered ring

Two ordered-ring facts behind the finite-volume neutrality offset of
`QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` (bean `qou-17mq`): a
non-constant kernel `K₁ < K₂` shifted by a constant `μ` that makes the weighted sum
`w₁(K₁ − μ) + w₂(K₂ − μ)` vanish, with positive weights, takes both signs; and an
unshifted positive kernel has positive weighted sum. Stated over any strictly ordered
commutative ring, with no division: the offset `μ` enters only through the vanishing
of the weighted sum. The Transcendental module re-exports both.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.WeightedKernelSign

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For a non-constant kernel `K₁ < K₂` on a two-region finite-volume partition with
weights `0 < w₁`, `0 < w₂`, any constant shift `μ` that makes the weighted integral
vanish (`w₁ * (K₁ - μ) + w₂ * (K₂ - μ) = 0`) forces `K₁ - μ < 0` and `0 < K₂ - μ`. -/
theorem neutralised_kernel_takes_both_signs {w₁ w₂ K₁ K₂ μ : R}
    (hw₁ : 0 < w₁) (hw₂ : 0 < w₂) (hK : K₁ < K₂)
    (hzero : w₁ * (K₁ - μ) + w₂ * (K₂ - μ) = 0) :
    K₁ - μ < 0 ∧ 0 < K₂ - μ := by
  have h1 : (w₁ + w₂) * (K₁ - μ) = -w₂ * (K₂ - K₁) := by
    linear_combination hzero
  have h2 : (w₁ + w₂) * (K₂ - μ) = w₁ * (K₂ - K₁) := by
    linear_combination hzero
  have hw_sum : 0 < w₁ + w₂ := by linarith [hw₁, hw₂]
  have hK_diff : 0 < K₂ - K₁ := by linarith [hK]
  refine ⟨?_, ?_⟩
  · have h_rhs_neg : (w₁ + w₂) * (K₁ - μ) < 0 := by nlinarith [h1, hw₂, hK_diff]
    nlinarith [hw_sum, h_rhs_neg]
  · have h_rhs_pos : 0 < (w₁ + w₂) * (K₂ - μ) := by nlinarith [h2, hw₁, hK_diff]
    nlinarith [hw_sum, h_rhs_pos]

/-- An unsubtracted strictly positive kernel (`0 < K₁`, `0 < K₂`) on positive weights
`0 < w₁`, `0 < w₂` has strictly positive weighted integral and therefore cannot satisfy
the zero-mean neutrality constraint without subtracting a positive background offset. -/
theorem unsubtracted_positive_kernel_nonzero_mean {w₁ w₂ K₁ K₂ : R}
    (hw₁ : 0 < w₁) (hw₂ : 0 < w₂) (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) :
    0 < w₁ * K₁ + w₂ * K₂ ∧ w₁ * K₁ + w₂ * K₂ ≠ 0 := by
  have h_pos : 0 < w₁ * K₁ + w₂ * K₂ := by
    nlinarith [hw₁, hw₂, hK₁, hK₂]
  exact ⟨h_pos, ne_of_gt h_pos⟩

end QOU.Core.WeightedKernelSign
