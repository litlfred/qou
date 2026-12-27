/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ColemanPolylog.Algebra
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchPow

/-!
# The logarithm of a root of unity

Archimedean step: T3 `IsLogBranch.of_pow_eq_one`

`n log x = log 1 = 0`, and the characteristic is zero.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

variable (p) in
include hp in
/-- A branch of the logarithm vanishes at the roots of unity. -/
theorem IsLogBranch.of_pow_eq_one (hl : IsLogBranch log) {x : K} {n : ℕ} (hn : n ≠ 0)
    (h : x ^ n = 1) : log x = 0 := by
  haveI := charZero_of_padic p K
  have hx : x ≠ 0 := by rintro rfl; simp [hn] at h
  have h1 := hl.pow hx n
  rw [h, hl.one] at h1
  exact (mul_eq_zero.1 h1.symm).resolve_left (by exact_mod_cast hn)

end MathlibExt.ColemanPolylog
