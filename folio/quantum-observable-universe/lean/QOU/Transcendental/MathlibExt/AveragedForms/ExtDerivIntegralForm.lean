import QOU.Transcendental.MathlibExt.AveragedForms.AverageableApplyFderivIntegral

/-!
# An invariant form with an integrable family of primitives is zero, step 2 of 5: `extDeriv_integralForm`

The overview is in `QOU.Transcendental.MathlibExt.AveragedForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.extDeriv_integralForm`
-/

namespace MathlibExt.SmoothForms

open MeasureTheory Set TopologicalSpace ManifoldForms
open scoped Topology ContDiff

namespace SmoothAction

variable {G E Y : Type} [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E} [MeasurableSpace Y] {μ : Measure Y}

/-- The integral of a family of forms. -/
noncomputable def integralForm (μ : Measure Y) (Ξ : Y → smoothForms F U n) (x : E) :
    E [⋀^Fin n]→L[ℝ] F := ∫ y, (Ξ y).1 x ∂μ

variable [CompleteSpace F]

/-- The exterior derivative of the integral is the integral of the exterior derivatives. -/
theorem extDeriv_integralForm [IsProbabilityMeasure μ] {Ξ : Y → smoothForms F U n}
    (h : Averageable μ U fun y => (Ξ y).1) {η : smoothForms F U (n + 1)} (hη : ∀ y, d (Ξ y) = η) {x : E}
    (hx : x ∈ U) : extDeriv (integralForm μ Ξ) x = η.1 x := by
  refine (h.apply_fderiv_integral U.isOpen (fun y x hx => differentiableAt (Ξ y) hx)
    (ContinuousAlternatingMap.alternatizeUncurryFinCLM ℝ E F (n := n)) hx).trans ?_
  refine (integral_congr_ae (Filter.Eventually.of_forall fun y => ?_)).trans
    ((integral_const (η.1 x)).trans ?_)
  · exact (d_apply (Ξ y) hx).symm.trans (congrArg (fun ζ => ζ.1 x) (hη y))
  · simp

end SmoothAction

end MathlibExt.SmoothForms
