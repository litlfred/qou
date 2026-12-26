import QOU.Transcendental.MathlibExt.PrimitiveGrowth
import QOU.Transcendental.MathlibExt.PositiveDefiniteCone

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 1 of 11: `norm_iteratedFDeriv_linear_comp_le`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `SmoothForms.norm_iteratedFDeriv_linear_comp_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped ContDiff Topology

/-- Composition with linear maps on both sides. -/
theorem norm_iteratedFDeriv_linear_comp_le {E V Z : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup Z] [NormedSpace ℝ Z]
    (T : V →L[ℝ] Z) (g : E →L[ℝ] E) {B r : ℝ} (hB : 0 ≤ B) (hT : ∀ v, ‖T v‖ ≤ B * ‖v‖)
    (hg : ‖g‖ ≤ r) {U : Set E} (hU : IsOpen U) {f : E → V} (hf : ContDiffOn ℝ ∞ f U) {x : E}
    (hx : g x ∈ U) (j : ℕ) :
    ‖iteratedFDeriv ℝ j (fun y => T (f (g y))) x‖ ≤ B * r ^ j * ‖iteratedFDeriv ℝ j f (g x)‖ := by
  have hU' : IsOpen (g ⁻¹' U) := hU.preimage g.continuous
  have h₁ : ContDiffAt ℝ j (f ∘ g) x :=
    ((hf.contDiffAt (hU.mem_nhds hx)).comp x g.contDiff.contDiffAt).of_le
      (by exact_mod_cast le_top)
  have h₂ := g.iteratedFDerivWithin_comp_right hf hU.uniqueDiffOn hU'.uniqueDiffOn hx (i := j)
    (by exact_mod_cast le_top)
  rw [iteratedFDerivWithin_of_isOpen j hU' hx, iteratedFDerivWithin_of_isOpen j hU hx] at h₂
  have h := T.iteratedFDeriv_comp_left h₁ le_rfl
  change ‖iteratedFDeriv ℝ j (T ∘ (f ∘ g)) x‖ ≤ _
  rw [h, mul_assoc]
  refine (ContinuousLinearMap.norm_compContinuousMultilinearMap_le _ _).trans (mul_le_mul
    (T.opNorm_le_bound hB hT) ?_ (norm_nonneg _) hB)
  rw [h₂]
  refine (ContinuousMultilinearMap.norm_compContinuousLinearMap_le _ _).trans ?_
  rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, mul_comm]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hg j) (norm_nonneg _)

end MathlibExt.SmoothForms
