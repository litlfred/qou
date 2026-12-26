import QOU.Core.HyperbolicVolume.HoroForm
import QOU.Transcendental.HyperbolicVolume.Straightening

/-!
# Horofunctions of `H³`

A future null vector `u` gives the function `horo u y = log (2 ⟨u, y⟩)` on `H³`, the signed distance of
`y` to a horoball centred at the ideal point of `u`. This module has the unit vector of a point given
by a ray.

Archimedean step: T3 hypVec_rayPt
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- The signed distance to the horoball of a null vector, negative inside. -/
def horo (u : ℝ × ℂ × ℝ) (y : H3) : ℝ := Real.log (2 * Bf u (hypVec y))

/-- The unit vector of a point on a ray. -/
theorem hypVec_rayPt (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) :
    hypVec (rayPt Y hY hQ) = (Real.sqrt (Q Y))⁻¹ • Y := by
  have hc := (pos_of_Q_pos hY hQ).2
  rw [hypVec, liftH_rayPt, smul_smul]
  congr 1
  show (Real.sqrt (Q Y) / Y.2.2)⁻¹ * _ = _
  field_simp

end QOU.HyperbolicVolume
