/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PadicPolylog.InvPow
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The polylogarithm series converges on the open unit disc

Archimedean step: T3 `summable_polylog`

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

theorem summable_polylog (n : ℕ) {z : R} (hz : ‖z‖ < 1) :
    Summable fun k : ℕ => algebraMap ℚ_[p] R (((k + 1 : ℕ) : ℚ_[p]) ^ n)⁻¹ * z ^ (k + 1) := by
  refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
  rw [Nat.cofinite_eq_atTop]
  have h := (tendsto_pow_const_mul_const_pow_of_abs_lt_one n (r := ‖z‖)
    (by rwa [abs_of_nonneg (norm_nonneg z)])).comp (tendsto_add_atTop_nat 1)
  refine squeeze_zero_norm (fun k => ?_) h
  refine (norm_mul_le _ _).trans (mul_le_mul ?_ (norm_pow_le z _) (norm_nonneg _) (by positivity))
  rw [norm_algebraMap', ← inv_pow, norm_pow]
  exact pow_le_pow_left₀ (norm_nonneg _) (norm_inv_natCast_le (by omega)) n

end MathlibExt.PadicPolylog
