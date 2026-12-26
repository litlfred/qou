/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The radius `p^{1/(p-1)}`

Archimedean step: T3 `radius_spec`

Laws of exponents.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable (p : ℕ) [hp : Fact p.Prime]

include hp in
/-- The radius `R = p^{1/(p-1)}` satisfies `R > 1` and `R^{p-1} = p`, and is the inverse of the
radius in the theorem. -/
theorem radius_spec : ∃ R : ℝ, 1 < R ∧ R ^ (p - 1) = p ∧
    R = ((p : ℝ) ^ (-(1 / ((p : ℝ) - 1))))⁻¹ := by
  have h1 : (1 : ℝ) < p := by exact_mod_cast hp.out.one_lt
  have h0 : (0 : ℝ) < (p : ℝ) - 1 := by linarith
  refine ⟨(p : ℝ) ^ (1 / ((p : ℝ) - 1)), Real.one_lt_rpow h1 (by positivity), ?_, ?_⟩
  · rw [← Real.rpow_natCast, ← Real.rpow_mul (by linarith), Nat.cast_sub hp.out.one_le,
      Nat.cast_one, one_div_mul_cancel h0.ne', Real.rpow_one]
  · rw [Real.rpow_neg (by linarith), inv_inv]

end MathlibExt.ColemanPolylog
