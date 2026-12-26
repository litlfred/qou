import QOU.Transcendental.MathlibExt.ConeGrowth.NormIteratedFDerivRayLe

/-!
# The growth of the cone operator, step 3 of 8: `norm_iteratedFDerivWithin_bilinear_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeGrowth`.

Archimedean step: T3 `Poincare.norm_iteratedFDerivWithin_bilinear_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- A bound for the iterated derivatives of a product under a bilinear map of norm at most `1`. -/
theorem norm_iteratedFDerivWithin_bilinear_le {X Y Z : Type*} [NormedAddCommGroup X]
    [NormedSpace ℝ X] [NormedAddCommGroup Y] [NormedSpace ℝ Y] [NormedAddCommGroup Z]
    [NormedSpace ℝ Z] {b : X × Y → Z} (hb : IsBoundedBilinearMap ℝ b)
    (hb1 : ∀ x y, ‖b (x, y)‖ ≤ ‖x‖ * ‖y‖) {S : Set E} (hS : IsOpen S) {f : E → X} {g : E → Y}
    (hf : ContDiffOn ℝ ∞ f S) (hg : ContDiffOn ℝ ∞ g S) {x : E} (hx : x ∈ S) {j : ℕ} {A B : ℝ}
    (hA : 0 ≤ A) (h1 : ∀ i ≤ j, ‖iteratedFDerivWithin ℝ i f S x‖ ≤ A)
    (h2 : ∀ i ≤ j, ‖iteratedFDerivWithin ℝ i g S x‖ ≤ B) :
    ‖iteratedFDerivWithin ℝ j (fun y => b (f y, g y)) S x‖ ≤ 2 ^ j * (A * B) := by
  have hL : ‖hb.toContinuousLinearMap‖ ≤ 1 :=
    ContinuousLinearMap.opNorm_le_bound₂ _ zero_le_one fun x y => by
      rw [one_mul]
      exact hb1 x y
  refine (hb.toContinuousLinearMap.norm_iteratedFDerivWithin_le_of_bilinear_of_le_one (N := ∞)
    hf hg hS.uniqueDiffOn hx (by exact_mod_cast le_top) hL).trans ?_
  calc _ ≤ ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * (A * B) := by
        refine Finset.sum_le_sum fun i hi => ?_
        rw [mul_assoc]
        exact mul_le_mul_of_nonneg_left (mul_le_mul
          (h1 i (Nat.lt_succ_iff.1 (Finset.mem_range.1 hi))) (h2 _ (Nat.sub_le j i))
          (norm_nonneg _) hA) (Nat.cast_nonneg _)
    _ = _ := by
        rw [← Finset.sum_mul, ← Nat.cast_sum, Nat.sum_range_choose]
        push_cast
        rfl

end MathlibExt.Poincare
