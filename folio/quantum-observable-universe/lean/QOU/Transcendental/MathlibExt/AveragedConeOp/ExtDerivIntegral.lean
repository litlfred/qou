import QOU.Transcendental.MathlibExt.CompactParameterIntegral
import QOU.Transcendental.MathlibExt.StraightSimplex

/-!
# The average of the cone operators over a compact set of vertices, step 1 of 9: `extDeriv_integral`

The overview is in `QOU.Transcendental.MathlibExt.AveragedConeOp`.

Archimedean step: T3 `SmoothForms.extDeriv_integral`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

section

variable {E F P : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {n : ℕ} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [MeasurableSpace P] [BorelSpace P]

/-- The exterior derivative of a family of forms can be taken under the integral sign. -/
theorem extDeriv_integral (μ : Measure P) [IsFiniteMeasureOnCompacts μ] {K : Set P}
    (hK : IsCompact K) {W : Set (E × P)} (hW : IsOpen W) {Ξ : E × P → E [⋀^Fin n]→L[ℝ] F}
    (hΞ : ContDiffOn ℝ 1 Ξ W) {x : E} (hx : ∀ p ∈ K, (x, p) ∈ W) :
    extDeriv (fun y => ∫ p in K, Ξ (y, p) ∂μ) x =
      ∫ p in K, extDeriv (fun y => Ξ (y, p)) x ∂μ := by
  let T := ContinuousAlternatingMap.alternatizeUncurryFinCLM ℝ E F (n := n)
  have h₁ := (hasFDerivAt_integral (μ := μ) hK hW hΞ hx).fderiv
  have hc : ContinuousOn (fun p => CompactParameter.fderivFst Ξ (x, p)) K :=
    ((hΞ.continuousOn_fderiv_of_isOpen hW le_rfl).clm_comp continuousOn_const).comp
      (Continuous.prodMk_right x).continuousOn hx
  have h₂ := T.integral_comp_comm (hc.integrableOn_compact (μ := μ) hK)
  refine (congrArg T h₁).trans (h₂.symm.trans (setIntegral_congr_fun hK.measurableSet fun p hp => ?_))
  have h : HasFDerivAt Ξ (fderiv ℝ Ξ (x, p)) (x, p) :=
    ((hΞ.differentiableOn one_ne_zero).differentiableAt (hW.mem_nhds (hx p hp))).hasFDerivAt
  exact congrArg T (h.comp x (hasFDerivAt_prodMk_left x p)).fderiv.symm

end

end MathlibExt.SmoothForms
