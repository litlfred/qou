/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchHasDerivAt
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsPolylogSeriesHasDerivAt

/-!
# The derivative of the shape at infinity

Archimedean step: T3 `hasDerivAt_inftyShape`

The chain rule for `S_{n+1}(1/z)` and the derivative of `log^{n+1} z / (n + 1)!`.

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
/-- The shape at infinity satisfies `z F_{n+1}' = F_n`. -/
theorem hasDerivAt_inftyShape {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) (hl : IsLogBranch log)
    (n : ℕ) {z : K} (hz : 1 < ‖z‖) :
    HasDerivAt (inftyShape S log (n + 1)) (inftyShape S log n z / z) z := by
  haveI := charZero_of_padic p K
  have h0 : z ≠ 0 := norm_pos_iff.1 (by linarith)
  have hi : ‖z⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hz
  have h1 := (HasDerivAt.comp (h₂ := S (n + 1)) (h := fun z : K => z⁻¹) z
    (hS₀.hasDerivAt p n (inv_ne_zero h0) hi) (hasDerivAt_inv h0)).const_mul (-(-1 : K) ^ (n + 1))
  have h2 := ((hl.hasDerivAt p h0).pow (n + 1)).div_const ((n + 1).factorial : K)
  refine HasDerivAt.congr_deriv (h1.sub h2) ?_
  have hf : ((n + 1).factorial : K) = (n + 1 : ℕ) * (n.factorial : K) := by
    rw [Nat.factorial_succ]; push_cast; ring
  have hf0 : (n.factorial : K) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
  have hm0 : ((n + 1 : ℕ) : K) ≠ 0 := by exact_mod_cast n.succ_ne_zero
  simp only [inftyShape, Nat.add_sub_cancel]
  rw [hf, pow_succ]
  field_simp

end MathlibExt.ColemanPolylog
