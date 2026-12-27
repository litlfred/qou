/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# The logarithm series with index from zero

Archimedean step: T3 `hasSum_logCoeff`

Shift the index.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- The series `∑ (-1)^j x^{j+1} / (j + 1)` written as a power series in `x`. -/
theorem hasSum_logCoeff {x v : K}
    (h : HasSum (fun j : ℕ => (-1) ^ j * x ^ (j + 1) / ((j + 1 : ℕ) : K)) v) :
    HasSum (fun j => logCoeff K j * x ^ j) v := by
  rw [← hasSum_nat_add_iff' 1]
  simp only [logCoeff, range_one, sum_singleton, if_pos, zero_mul, sub_zero, Nat.add_eq_zero,
    one_ne_zero, and_false, if_false, Nat.add_sub_cancel]
  convert h using 1
  funext j
  rw [div_eq_mul_inv]; ring

end MathlibExt.ColemanPolylog
