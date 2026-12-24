import QOU.Transcendental.MathlibExt.HermitianGrowth.NormIteratedFDerivLinearCompLe

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 2 of 11: `norm_iteratedFDeriv_pull_le`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `SmoothForms.norm_iteratedFDeriv_pull_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped ContDiff Topology

/-- The derivatives of the pullback of a form along a linear map of norm at most `r`. -/
theorem norm_iteratedFDeriv_pull_le {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Opens E} {n : ℕ} (g : E →L[ℝ] E)
    (hg : MapsTo g U U) {r : ℝ} (hr : ‖g‖ ≤ r) (η : smoothForms F U n) {x : E} (hx : x ∈ U)
    (j : ℕ) : ‖iteratedFDeriv ℝ j (pull g g.contDiff.contDiffOn hg η).1 x‖ ≤
      r ^ n * r ^ j * ‖iteratedFDeriv ℝ j η.1 (g x)‖ := by
  let T := ContinuousAlternatingMap.compContinuousLinearMapCLM (ι := Fin n) (G := F) g
  have he : (pull g g.contDiff.contDiffOn hg η).1 =ᶠ[𝓝 x] fun y => T (η.1 (g y)) := by
    filter_upwards [U.isOpen.mem_nhds hx] with y hy
    rw [pull_apply _ _ _ hy, g.fderiv]
    rfl
  rw [(he.iteratedFDeriv ℝ j).eq_of_nhds]
  refine norm_iteratedFDeriv_linear_comp_le (V := E [⋀^Fin n]→L[ℝ] F) (Z := E [⋀^Fin n]→L[ℝ] F) T g
    (pow_nonneg ((norm_nonneg _).trans hr) n) (fun v => ?_) hr U.isOpen η.2.1 (hg hx) j
  refine (v.norm_compContinuousLinearMap_le g).trans ?_
  rw [Fintype.card_fin, mul_comm]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hr n) (norm_nonneg _)

end MathlibExt.SmoothForms
