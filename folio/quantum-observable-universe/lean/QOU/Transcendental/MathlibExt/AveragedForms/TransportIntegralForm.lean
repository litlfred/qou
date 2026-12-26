import QOU.Transcendental.MathlibExt.AveragedForms.ExtDerivIntegralForm

/-!
# An invariant form with an integrable family of primitives is zero, step 3 of 5: `transport_integralForm`

The overview is in `QOU.Transcendental.MathlibExt.AveragedForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.transport_integralForm`
-/

namespace MathlibExt.SmoothForms

open MeasureTheory Set TopologicalSpace ManifoldForms
open scoped Topology ContDiff

namespace SmoothAction

variable {G E Y : Type} [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E} [MeasurableSpace Y] {μ : Measure Y}

variable [CompleteSpace F]

/-- The integral of an equivariant family is invariant. -/
theorem transport_integralForm {Ξ : Y → smoothForms F U n} (h : Averageable μ U fun y => (Ξ y).1) (r : G → Y → Y)
    (hr : ∀ g, MeasurePreserving (r g) μ μ) (hr' : ∀ g, MeasurableEmbedding (r g))
    (hΞ : ∀ g y, A.formsρ σ n g (Ξ y) = Ξ (r g y)) (g : G) {x : E} (hx : x ∈ U) :
    A.transport σ g (A.act g x) (integralForm μ Ξ x) = integralForm μ Ξ (A.act g x) := by
  let M : (E [⋀^Fin n]→L[ℝ] F) →L[ℝ] E [⋀^Fin n]→L[ℝ] F :=
    (ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F (ι := Fin n) (σ g)).comp
      (ContinuousAlternatingMap.compContinuousLinearMapCLM (fderiv ℝ (A.act g⁻¹) (A.act g x)))
  refine (M.integral_comp_comm (h.integrable x hx)).symm.trans ?_
  refine Eq.trans (integral_congr_ae (Filter.Eventually.of_forall fun y => ?_))
    ((hr g).integral_comp (hr' g) fun y => (Ξ y).1 (A.act g x))
  have h₁ := A.formsρ_apply σ g (Ξ y) (A.mapsTo g hx)
  rw [A.act_inv_act g hx, hΞ] at h₁
  exact h₁.symm

end SmoothAction

end MathlibExt.SmoothForms
