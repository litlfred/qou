import QOU.Transcendental.MathlibExt.PullbackGrowth.ExistsNormIteratedFDerivClmCompLeSum

/-!
# The derivatives of a pullback are bounded by the derivatives of the form, step 2 of 3: `exists_contDiffAt_compContinuousLinearMap`

The overview is in `QOU.Transcendental.MathlibExt.PullbackGrowth`.

Archimedean step: T3 `SmoothForms.exists_contDiffAt_compContinuousLinearMap`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace ManifoldForms
open scoped Topology ContDiff

variable {E E' V W F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E']
  [NormedSpace ℝ E'] [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
  [NormedSpace ℝ W] [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- The pullback along a linear map, as a linear map that depends smoothly on this linear map. -/
theorem exists_contDiffAt_compContinuousLinearMap {o : E} {L : E → E →L[ℝ] E'}
    (hL : ContDiffAt ℝ ∞ L o) : ∃ P : E → (E' [⋀^Fin n]→L[ℝ] F) →L[ℝ] (E [⋀^Fin n]→L[ℝ] F),
      ContDiffAt ℝ ∞ P o ∧ ∀ y f, P y f = f.compContinuousLinearMap (L y) := by
  let Q (y : E) := ContinuousMultilinearMap.compContinuousLinearMapContinuousMultilinear ℝ
        (fun _ : Fin n => E) (fun _ => E') F fun _ => L y
  have hQ : ContDiffAt ℝ ∞ Q o :=
    (ContinuousMultilinearMap.contDiff _).contDiffAt.comp o (contDiffAt_pi.2 fun _ => hL)
  refine ⟨fun y => ((n.factorial : ℝ)⁻¹) • (alternatizationL ℝ E F n).comp ((Q y).comp
    (ContinuousAlternatingMap.toContinuousMultilinearMapLI :
      (E' [⋀^Fin n]→L[ℝ] F) →ₗᵢ[ℝ] _).toContinuousLinearMap), ?_, fun y f => ?_⟩
  · exact ((contDiffAt_const.clm_comp (hQ.clm_comp contDiffAt_const)).const_smul _)
  · exact (inv_smul_eq_iff₀ (Nat.cast_ne_zero.2 n.factorial_ne_zero)).2
      (alternatizationL_apply (f.compContinuousLinearMap (L y)))

end MathlibExt.SmoothForms
