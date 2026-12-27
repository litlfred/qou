import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.ClosedCurveMap

/-!
# Gauss's linking integral under a diffeomorphism: `gaussInt_sub_const`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 gaussInt_sub_const
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- Gauss's linking integral does not change under a translation. -/
lemma gaussInt_sub_const (a b : ℝ) (γ η : ℝ → E3) (c : E3) :
    gaussInt a b (fun s => γ s - c) (fun s => η s - c) = gaussInt a b γ η := by
  simp only [gaussInt, deriv_sub_const, gauss, sub_sub_sub_cancel_right]

end MathlibExt.KhesinClosed
