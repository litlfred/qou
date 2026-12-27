/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchOne

/-!
# The logarithm of a power

Archimedean step: T3 `IsLogBranch.pow`

Induction on `n`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- One has `log (x^n) = n log x` for `x ≠ 0`. -/
theorem IsLogBranch.pow (hl : IsLogBranch log) {x : K} (hx : x ≠ 0) (n : ℕ) :
    log (x ^ n) = n * log x := by
  induction n with
  | zero => simp [hl.one]
  | succ n ih => rw [pow_succ, hl.mul _ _ (pow_ne_zero n hx) hx, ih]; push_cast; ring

end MathlibExt.ColemanPolylog
