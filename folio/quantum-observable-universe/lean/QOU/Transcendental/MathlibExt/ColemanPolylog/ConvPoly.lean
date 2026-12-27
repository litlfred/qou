/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvOfLeMul

/-!
# Convergence of the polylogarithm series

Archimedean step: T3 `conv_poly`

Induction on `n`, since `1 / k` has norm at most `k` in a `ℚ_p`-algebra.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology MathlibExt.PadicPolylog

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

variable (p) in
include hp in
/-- The coefficients `1 / k^n` converge below radius `1`. -/
theorem conv_poly (n : ℕ) : Conv 1 fun j : ℕ => if j = 0 then (0 : K) else ((j : K) ^ n)⁻¹ := by
  induction n with
  | zero =>
    refine fun s h0 hs => ⟨1, fun j => ?_⟩
    have := pow_le_one₀ (n := j) h0.le hs.le
    by_cases h : j = 0 <;> simp [h, this]
  | succ n ih =>
    refine ih.of_le_mul fun j => ?_
    by_cases h : j = 0
    · simp [h]
    · have e : ((j : ℕ) : K)⁻¹ = algebraMap ℚ_[p] K ((j : ℕ) : ℚ_[p])⁻¹ := by
        rw [map_inv₀, map_natCast]
      have h1 : ‖(j : K)⁻¹‖ ≤ j := by
        rw [e, norm_algebraMap']; exact norm_inv_natCast_le (p := p) h
      rw [if_neg h, if_neg h, pow_succ, mul_inv, norm_mul, mul_comm]
      gcongr
      linarith

end MathlibExt.ColemanPolylog
