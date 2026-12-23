import QOU.Transcendental.HyperbolicVolume.FourVertex
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.VOL41EqVolFigure8
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The regular ideal tetrahedron: `vol_regular_idealTet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.RegularTetrahedron`.

Archimedean step: T3 `vol_regular_idealTet`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- **The regular ideal tetrahedron** (vertices `∞, 0, 1, e^{iπ/3}`) has volume
`D(e^{iπ/3}) = Cl₂(π/3)`. -/
theorem vol_regular_idealTet :
    H3.vol (idealTet ![none, some 0, some 1, some (exp (((π / 3 : ℝ) : ℂ) * I))])
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (π / 3)) := by
  rw [vol_idealTet_infty (by norm_num), sub_zero, sub_zero, div_one,
    QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp,
    abs_of_nonneg (Cl_2_nonneg (by positivity) (by linarith [Real.pi_pos]))]

end QOU.HyperbolicVolume
