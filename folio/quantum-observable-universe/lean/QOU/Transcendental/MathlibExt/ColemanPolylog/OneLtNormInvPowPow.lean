/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import MathlibExt.ColemanPolylog.Algebra
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormNatCastPLtOne

/-!
# The Frobenius eigenvalues are large

Archimedean step: T3 `one_lt_norm_inv_pow_pow`

`‖p‖ < 1`. In particular `p^{-(n+1)}` is not a root of unity, which determines the constants of
integration.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- For `N ≥ 1` one has `‖(p^{-(n+1)})^N‖ > 1`. -/
theorem one_lt_norm_inv_pow_pow (n : ℕ) (N : ℕ) (hN : 1 ≤ N) :
    1 < ‖(((p : K) ^ (n + 1))⁻¹) ^ N‖ := by
  have hp0 : 0 < ‖(p : K)‖ := norm_pos_iff.2 natCast_p_ne_zero
  rw [norm_pow, norm_inv, norm_pow, ← inv_pow, ← pow_mul]
  exact one_lt_pow₀ ((one_lt_inv₀ hp0).2 norm_natCast_p_lt_one) (by positivity)

end MathlibExt.ColemanPolylog
