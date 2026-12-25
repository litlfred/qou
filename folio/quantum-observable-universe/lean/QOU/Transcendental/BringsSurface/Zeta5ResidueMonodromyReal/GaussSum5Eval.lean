import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.Zeta5PowFive
import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.CosTwoPiFifths
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import QOU.BringsSurface.zeta5_residue_monodromy

/-!
# `Zeta5ResidueMonodromyReal`, step 6 of 9: `gauss_sum_5_eval`

Split from `QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 gauss_sum_5_eval
-/

set_option autoImplicit false
namespace QOU.HyperellipticQuintic

lemma gauss_sum_5_eval : gauss_sum_5 = (Real.sqrt 5 : ℂ) := by
  rw [gauss_sum_5_reduced]
  have : 1 + 2 * zeta5 + 2 * zeta5 ^ 4 = 1 + 2 * (zeta5 + zeta5 ^ 4) := by ring
  rw [this, zeta5_add_inv, cos_two_pi_fifths]
  push_cast
  ring
end QOU.HyperellipticQuintic
