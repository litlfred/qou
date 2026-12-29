/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# A power series as a Laurent series

Archimedean step: T3 `hasSum_int_of_nat`

Split the sum over the integers.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K]

/-- A power series is a Laurent series with zero coefficients in negative degrees. -/
theorem hasSum_int_of_nat {a : ℕ → K} {x v : K} (h : HasSum (fun k => a k * x ^ k) v) :
    HasSum (fun m : ℤ => (match m with | Int.ofNat k => a k | Int.negSucc _ => 0) * x ^ m) v := by
  rw [← add_zero v]
  refine HasSum.of_nat_of_neg_add_one ?_ ?_
  · convert h using 1
    funext k; simp
  · have e (k : ℕ) : -((k : ℤ) + 1) = Int.negSucc k := by omega
    simp only [e, zero_mul]
    exact hasSum_zero

end MathlibExt.ColemanPolylog
