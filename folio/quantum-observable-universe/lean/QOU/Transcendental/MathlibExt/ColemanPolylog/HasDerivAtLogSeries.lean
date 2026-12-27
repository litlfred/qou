/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ColemanPolylog.Algebra
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvLogCoeff
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSeries

/-!
# The derivative of the logarithm series

Archimedean step: T3 `hasDerivAt_logSeries`

Differentiate term by term.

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
/-- The sum of the logarithm series has derivative `1 / (1 + x)`. -/
theorem hasDerivAt_logSeries {f : K → K}
    (hf : ∀ x, ‖x‖ < 1 → HasSum (fun j => logCoeff K j * x ^ j) (f x)) {x : K} (hx : ‖x‖ < 1) :
    HasDerivAt f (1 + x)⁻¹ x := by
  haveI := charZero_of_padic p K
  refine hasDerivAt_series (conv_logCoeff p) hf hx ?_
  have h2 := hasSum_geometric_of_norm_lt_one (ξ := -x) (by simpa using hx)
  rw [sub_neg_eq_add] at h2
  convert h2 using 1
  funext j
  have : ((j + 1 : ℕ) : K) ≠ 0 := by exact_mod_cast j.succ_ne_zero
  rw [logCoeff, if_neg j.succ_ne_zero, Nat.add_sub_cancel, neg_pow x]
  field_simp

end MathlibExt.ColemanPolylog
