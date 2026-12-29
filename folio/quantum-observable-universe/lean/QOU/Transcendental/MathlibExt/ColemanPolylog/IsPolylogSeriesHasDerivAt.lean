/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ColemanPolylog.Algebra
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvPoly
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSeries

/-!
# The differential equation of the polylogarithm series

Archimedean step: T3 `IsPolylogSeries.hasDerivAt`

Differentiate term by term.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

variable (p) in
include hp in
/-- On the open unit disc `z S_{n+1}' = S_n`. -/
theorem IsPolylogSeries.hasDerivAt {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) (n : ℕ) {z : K}
    (h0 : z ≠ 0) (hz : ‖z‖ < 1) : HasDerivAt (S (n + 1)) (S n z / z) z := by
  haveI := charZero_of_padic p K
  refine hasDerivAt_series (conv_poly p (n + 1)) (fun x hx => hS₀ (n + 1) x hx) hz ?_
  have h1 := (hasSum_nat_add_iff' 1).2 (hS₀ n z hz)
  simp only [range_one, sum_singleton, if_pos, zero_mul, sub_zero] at h1
  convert h1.div_const z using 1
  funext j
  have : ((j + 1 : ℕ) : K) ≠ 0 := by exact_mod_cast j.succ_ne_zero
  rw [if_neg j.succ_ne_zero, if_neg j.succ_ne_zero]
  field_simp; ring

end MathlibExt.ColemanPolylog
