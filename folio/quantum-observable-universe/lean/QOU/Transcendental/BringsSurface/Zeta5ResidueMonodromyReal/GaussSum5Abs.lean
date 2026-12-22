import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.Zeta5PowFive
import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.GaussSum5Eval
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import QOU.BringsSurface.zeta5_residue_monodromy

/-!
# `Zeta5ResidueMonodromyReal`, step 7 of 9: `gauss_sum_5_abs`

Split from `QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 gauss_sum_5_abs
-/

set_option autoImplicit false
namespace QOU.HyperellipticQuintic

lemma gauss_sum_5_abs : norm gauss_sum_5 = Real.sqrt 5 := by
  rw [gauss_sum_5_eval]
  exact Complex.norm_of_nonneg (Real.sqrt_nonneg 5)
end QOU.HyperellipticQuintic
