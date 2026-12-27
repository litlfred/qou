import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation
import Mathlib.LinearAlgebra.Matrix.Transvection

/-!
# Gauss's linking integral under a linear map: `closedCurve_mulVec`

One step towards `Gauss's`; see `LinkingLinear.lean`.

Archimedean step: T2 closedCurve_mulVec
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real Matrix
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The image of a closed curve under a matrix is a closed curve. -/
lemma closedCurve_mulVec {a : ℝ} {γ : ℝ → E3} (h : ClosedCurve a γ)
    (A : Matrix (Fin 3) (Fin 3) ℝ) : ClosedCurve a (fun s => A *ᵥ γ s) := by
  let l : E3 →L[ℝ] E3 := LinearMap.toContinuousLinearMap (Matrix.mulVecLin A)
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨h.nonneg, l.continuous.comp_continuousOn h.cont, congrArg (A *ᵥ ·) h.closed,
    C, hC, ‖l‖ * B, fun t ht => ?_⟩
  obtain ⟨h1, h2⟩ := hB t ht
  have h3 : HasDerivAt (fun s => A *ᵥ γ s) (l (deriv γ t)) t :=
    l.hasFDerivAt.comp_hasDerivAt t h1.hasDerivAt
  exact ⟨h3.differentiableAt, h3.deriv ▸ l.le_opNorm_of_le h2⟩

end MathlibExt.KhesinClosed
