import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.PhiRegEq

/-!
# Poles and growth of the `q`-Borel transform of the square: `phiReg_self`

A step of `Poles`.

Archimedean step: T2 phiReg_self
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

theorem phiReg_self (hq : 1 < ‖q‖) (m : ℕ) : phiReg q m (q ^ m) = 2 * q ^ (m ^ 2 + m) := by
  have h0 : q ≠ 0 := norm_pos_iff.1 (by linarith)
  have := pow_ne_zero (m ^ 2) h0
  rw [phiReg, sub_self, zero_mul, add_zero, ← pow_mul, show m *
      (2 * m) = m ^ 2 + m ^ 2 by ring, pow_add, pow_add]
  field_simp
  ring

end MathlibExt.TwoLevel
