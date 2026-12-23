import QOU.Transcendental.MathlibExt.PoincareLemma.IntervalIntegrableSlice

/-!
# The Poincaré lemma on an open star-shaped set, step 15 of 18: `extDeriv_cone_add`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.extDeriv_cone_add`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

variable [CompleteSpace F]

/-- The homotopy formula `d(P η) + P(d η) = η` in positive degree. -/
theorem extDeriv_cone_add (hU : IsOpen U) (hp : StarConvex ℝ p U)
    {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F} (hη : ContDiffOn ℝ 1 η U) {x : E} (hx : x ∈ U) :
    extDeriv (cone p η) x + cone p (extDeriv η) x = η x := by
  have hW : IsOpen (ray p ⁻¹' U) := hU.preimage (continuous_ray p)
  have hxW (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) := ray_mem hp hx ht
  have hc : ContinuousOn (coneIntegrand p η) (ray p ⁻¹' U) :=
    (contDiffOn_coneIntegrand hη).continuousOn
  have hc₁ : ContinuousOn (fderivFst (coneIntegrand p η)) (ray p ⁻¹' U) :=
    ((contDiffOn_coneIntegrand hη).continuousOn_fderiv_of_isOpen hW le_rfl).clm_comp
      continuousOn_const
  have hd : ContDiffOn ℝ 0 (extDeriv η) U :=
    contDiffOn_extDeriv hU hη (by simp)
  have hc₂ : ContinuousOn (coneIntegrand p (extDeriv η)) (ray p ⁻¹' U) :=
    (contDiffOn_coneIntegrand hd).continuousOn
  have hi₁ := intervalIntegrable_slice hc₁ hxW
  have hi₂ := intervalIntegrable_slice hc₂ hxW
  have hi₃ := intervalIntegrable_slice
    ((alternatizeUncurryFinCLM ℝ E F).continuous.comp_continuousOn hc₁) hxW
  have hD := hasFDerivAt_integral_unitInterval hW (contDiffOn_coneIntegrand hη) hxW
  have h₁ : extDeriv (cone p η) x = ∫ t in (0 : ℝ)..1,
      alternatizeUncurryFinCLM ℝ E F (fderivFst (coneIntegrand p η) (x, t)) := by
    refine (congrArg alternatizeUncurryFin hD.fderiv).trans ?_
    exact ((alternatizeUncurryFinCLM ℝ E F).intervalIntegral_comp_comm hi₁).symm
  rw [h₁]
  refine (intervalIntegral.integral_add hi₃ hi₂).symm.trans ?_
  have hG (t : ℝ) (ht : t ∈ uIcc (0 : ℝ) 1) := by
    rw [uIcc_of_le zero_le_one] at ht
    exact (hasDerivAt_pow_smul hU hη (hxW t ht)).congr_deriv
      (integrand_identity hU hη (hxW t ht)).symm
  refine (intervalIntegral.integral_eq_sub_of_hasDerivAt hG (hi₃.add hi₂)).trans ?_
  simp [ray]

end MathlibExt.Poincare
