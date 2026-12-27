import QOU.Transcendental.MathlibExt.KhesinClosed.Det3Map
import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation

/-!
# Gauss's linking integral under a linear map: `closedCurve_linear`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The image of a closed curve under a linear map is a closed curve. -/
lemma closedCurve_linear {a : ℝ} {γ : ℝ → E3} (h : ClosedCurve a γ) (f : E3 →ₗ[ℝ] E3) :
    ClosedCurve a (fun s => f (γ s)) := by
  let l : E3 →L[ℝ] E3 := LinearMap.toContinuousLinearMap f
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨h.nonneg, l.continuous.comp_continuousOn h.cont, congrArg f h.closed,
    C, hC, ‖l‖ * B, fun t ht => ?_⟩
  obtain ⟨h1, h2⟩ := hB t ht
  have h3 : HasDerivAt (fun s => f (γ s)) (l (deriv γ t)) t :=
    l.hasFDerivAt.comp_hasDerivAt t h1.hasDerivAt
  exact ⟨h3.differentiableAt, h3.deriv ▸ l.le_opNorm_of_le h2⟩

end MathlibExt.KhesinClosed
