import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.PhiEqAdd

/-!
# Poles and growth of the `q`-Borel transform of the square: `phiReg_eq`

A step of `Poles`.

Archimedean step: T2 phiReg_eq
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

/-- `(q^m - ξ) φ(ξ)`, extended to the pole. -/
noncomputable def phiReg (q : ℂ) (m : ℕ) (ξ : ℂ) : ℂ :=
  (q ^ m ^ 2)⁻¹ * ξ ^ (2 * m) * (q ^ m + ξ) + (q ^ m - ξ) * phiRest q m ξ

theorem phiReg_eq (hq : 1 < ‖q‖) (m : ℕ) {ξ : ℂ} (h : ξ ≠ q ^ m) :
    phiReg q m ξ = (q ^ m - ξ) * phi q ξ := by
  rw [phi_eq_add hq m, phiReg, phiTerm, mul_add]
  have := sub_ne_zero.2 h.symm
  field_simp

end MathlibExt.TwoLevel
