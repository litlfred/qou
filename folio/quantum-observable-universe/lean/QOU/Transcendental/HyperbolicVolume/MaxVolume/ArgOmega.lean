import QOU.Transcendental.HyperbolicVolume.MaxVolume.OmegaIm

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `arg_ω`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `arg_ω`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem arg_ω : ωReg.arg = π / 3 := by
  rw [ωReg, Complex.arg_exp_mul_I, toIocMod_eq_self]
  constructor <;> linarith [Real.pi_pos]

end QOU.HyperbolicVolume
