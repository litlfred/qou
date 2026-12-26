import QOU.Transcendental.HyperbolicVolume.MaxVolume.ArgOmega

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `one_div_one_sub_ω`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `one_div_one_sub_ω`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem one_div_one_sub_ω : 1 / (1 - ωReg) = ωReg := by
  have h3 : (Real.sqrt 3 : ℂ) ^ 2 = 3 := by
    rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have hne : (1 : ℂ) - ωReg ≠ 0 := by
    intro h; have := congrArg Complex.im h
    rw [Complex.sub_im, Complex.one_im, Complex.zero_im] at this; linarith [ω_im]
  rw [div_eq_iff hne, ω_eq]
  push_cast
  linear_combination (1 / 4 : ℂ) * I ^ 2 * h3 + (3 / 4 : ℂ) * Complex.I_sq

end QOU.HyperbolicVolume
