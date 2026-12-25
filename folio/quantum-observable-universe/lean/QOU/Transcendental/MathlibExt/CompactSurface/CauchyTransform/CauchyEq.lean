import QOU.Transcendental.MathlibExt.CompactSurface.CauchyTransform.DzbarCauchy

/-!
# The Cauchy transform on the plane: `cauchy_eq`

One step towards `dzbar_cauchy`; see `CauchyTransform.lean`.

Archimedean step: T3 cauchy_eq
-/

set_option autoImplicit false
open Complex MeasureTheory Set Filter Topology
open scoped Real

namespace Dolbeault

theorem cauchy_eq {g : ℂ → ℂ} (h1 : ∀ w, 1 < ‖w‖ → g w = 0) (z : ℂ) :
    cauchy g z = (π : ℂ)⁻¹ * ∫ w in Metric.closedBall 0 1, (z - w)⁻¹ * g w := by
  rw [cauchy, ← integral_sub_left_eq_self (fun w => w⁻¹ * g (z - w)) volume z]
  simp only [sub_sub_cancel]
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero fun w hw => by
    rw [h1 w (by simpa using hw), mul_zero]]

end Dolbeault
