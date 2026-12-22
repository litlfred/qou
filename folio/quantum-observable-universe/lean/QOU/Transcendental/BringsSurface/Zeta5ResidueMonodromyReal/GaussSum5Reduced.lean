import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.Zeta5PowFive
import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.Zeta5Reductions
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import QOU.BringsSurface.zeta5_residue_monodromy

/-!
# `Zeta5ResidueMonodromyReal`, step 3 of 9: `gauss_sum_5_reduced`

Split from `QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 gauss_sum_5_reduced
-/

set_option autoImplicit false
namespace QOU.HyperellipticQuintic

lemma gauss_sum_5_reduced : gauss_sum_5 = 1 + 2 * zeta5 + 2 * zeta5 ^ 4 :=
  gauss_sum_5_reduced_alg zeta5_pow_five
end QOU.HyperellipticQuintic
