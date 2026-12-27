import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.ContinuousOnFderivPrime

/-!
# Gauss's linking integral under a diffeomorphism: `zoom_integrand`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 zoom_integrand
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {φ : E3 → E3} {W : Set E3} {p : E3}
variable (hW : Convex ℝ W) (hWo : IsOpen W) (hφ : ContDiffOn ℝ 1 φ W) (hp : p ∈ W)
include hW hWo hφ hp

lemma zoom_integrand : ContinuousOn
    (fun q : (ℝ × E3) × ℝ => fderiv ℝ φ (p + (q.2 * q.1.1) • (q.1.2 - p)) (q.1.2 - p))
    ((Icc 0 1 ×ˢ W) ×ˢ Icc 0 1) := by
  refine ContinuousOn.clm_apply ((continuousOn_fderiv' hWo hφ).comp (by fun_prop) ?_)
    (by fun_prop)
  exact fun q hq => ray_mem hW hp hq.1.2 (mul_mem_unit hq.2 hq.1.1)

end

end MathlibExt.KhesinClosed
