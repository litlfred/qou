import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.Zeta5PowFive
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import QOU.BringsSurface.zeta5_residue_monodromy

/-!
# `Zeta5ResidueMonodromyReal`, step 2 of 9: `zeta5_reductions`

Split from `QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeta5_reductions
-/

set_option autoImplicit false
namespace QOU.HyperellipticQuintic

lemma zeta5_reductions : zeta5 ^ 9 = zeta5 ^ 4 ∧ zeta5 ^ 16 = zeta5 :=
  zeta5_reductions_alg zeta5_pow_five
end QOU.HyperellipticQuintic
