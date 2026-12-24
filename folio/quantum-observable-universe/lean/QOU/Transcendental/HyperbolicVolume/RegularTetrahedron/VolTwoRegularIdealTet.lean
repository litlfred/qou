import QOU.Transcendental.HyperbolicVolume.RegularTetrahedron.VolRegularIdealTet
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The regular ideal tetrahedron: `vol_two_regular_idealTet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.RegularTetrahedron`.

Archimedean step: T3 `vol_two_regular_idealTet`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- **Two regular ideal tetrahedra** have total volume `2 Cl₂(π/3) = VOL_4_1`, the number the
paper uses for the figure-eight knot complement. This is a statement about the two tetrahedra
only: that gluing them gives the complete hyperbolic structure on the complement is not
proved here. -/
theorem vol_two_regular_idealTet :
    H3.vol (idealTet ![none, some 0, some 1, some (exp (((π / 3 : ℝ) : ℂ) * I))])
      + H3.vol (idealTet ![none, some 0, some 1, some (exp (((π / 3 : ℝ) : ℂ) * I))])
      = ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 := by
  have h0 : 0 ≤ ClausenFunctionMathlibFiller.Cl_2 (π / 3) :=
    Cl_2_nonneg (by positivity) (by linarith [Real.pi_pos])
  rw [vol_regular_idealTet, ← ENNReal.ofReal_add h0 h0, QOU.Knot.FigureEightVolume.VOL_4_1]
  ring_nf

end QOU.HyperbolicVolume
