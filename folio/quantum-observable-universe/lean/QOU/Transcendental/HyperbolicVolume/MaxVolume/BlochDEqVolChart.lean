import QOU.Transcendental.HyperbolicVolume.MaxVolume.AnglePairMem

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `blochD_eq_volChart`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `blochD_eq_volChart`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- In the upper half plane `D(z)` is the Lobachevsky volume chart at the dihedral angles. -/
theorem blochD_eq_volChart {z : ℂ} (hz : 0 < z.im) : blochD z = volChart (anglePair z) := by
  rw [blochD_eq_lob hz, BlochWigner_lob, volChart]
  have hs := tetAngles_sum_eq_pi z hz
  simp only [anglePair]
  rw [show tetAngle₃ z = π - tetAngle₁ z - tetAngle₂ z by linarith]

end QOU.HyperbolicVolume
