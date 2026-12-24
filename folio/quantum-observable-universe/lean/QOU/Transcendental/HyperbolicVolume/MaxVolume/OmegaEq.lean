import QOU.Transcendental.HyperbolicVolume.MaxVolume.RegularMem

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `ω_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `ω_eq`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- The regular shape `ωReg = e^{iπ/3}`. -/
noncomputable def ωReg : ℂ := exp (((π / 3 : ℝ) : ℂ) * I)

theorem ω_eq : ωReg = (1 / 2 : ℂ) + (Real.sqrt 3 / 2 : ℝ) * I := by
  rw [ωReg, ← Complex.cos_add_sin_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    Real.cos_pi_div_three, Real.sin_pi_div_three]
  push_cast; ring

end QOU.HyperbolicVolume
