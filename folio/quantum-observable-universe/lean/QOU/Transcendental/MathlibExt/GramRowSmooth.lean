import Mathlib.Analysis.RCLike.Basic
import QOU.Transcendental.MathlibExt.GramRowSmooth.ContDiffAtGramRow

/-!
# The Gram–Schmidt recursion depends smoothly on the products of the frame

The recursion uses sums, products, the involution and inverses of the diagonal terms only.  So it is
smooth over each complete commutative normed algebra with a continuous involution, where the
diagonal terms are units.

* `GramCoordinates.contDiffAt_gramRow`: the smoothness where the diagonal terms are units.
* `GramCoordinates.contDiffAt_gramRow_extend`: the smoothness at an orthonormal frame.

Archimedean step: T1 `GramCoordinates.contDiffAt_gramRow_extend`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped ContDiff

variable {A : Type*} [NormedCommRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

/-- The Gram–Schmidt data are smooth at an orthonormal frame. -/
theorem contDiffAt_gramRow_extend [CompleteSpace A] {N i : ℕ} (hi : i < N) (j : ℕ) :
    ContDiffAt ℝ ∞ (fun z : Fin N → Fin N → A => gramRow (extend z) i j)
      fun k l => if k = l then 1 else 0 := by
  refine contDiffAt_gramRow (fun k l => ?_) i j fun k hk => ?_
  · by_cases h : k < N ∧ l < N
    · simp only [extend, dif_pos h]
      exact (contDiff_apply_apply (𝕜 := ℝ) (E := A) _ _).contDiffAt
    · simp only [extend, dif_neg h]
      exact contDiffAt_const
  · rw [gramRow_extend_one (hk.trans hi) (hk.trans hi), if_pos rfl]
    exact isUnit_one

end MathlibExt.GramCoordinates
