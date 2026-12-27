/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog
import MathlibExt.ColemanPolylog.Algebra
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvTendsto

/-!
# A series with sum zero near the centre

Archimedean step: T3 `Conv.eq_zero`

If `m` is the first index with a nonzero coefficient, the term of index `m` dominates at `x = p^N`
for large `N`.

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
/-- If the series sums to `0` on some disc about `0`, all its coefficients vanish. -/
theorem Conv.eq_zero {r δ : ℝ} (hr : 0 < r) (hδ : 0 < δ) {b : ℕ → K} (hb : Conv r b)
    (h : ∀ x, ‖x‖ < δ → HasSum (fun j => b j * x ^ j) 0) (m : ℕ) : b m = 0 := by
  haveI := charZero_of_padic p K
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ‖((p : K)) ^ N‖ < min r δ := by
    have h1 : ‖(p : K)‖ < 1 := by
      have e : (p : K) = algebraMap ℚ_[p] K p := by simp
      rw [e, norm_algebraMap']; exact Padic.norm_p_lt_one
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (lt_min hr hδ) h1
    exact ⟨N, by rwa [norm_pow]⟩
  set ϖ : K := (p : K) ^ N
  have h0 : ϖ ≠ 0 := pow_ne_zero _ (by exact_mod_cast hp.out.ne_zero)
  have h1 : Tendsto (fun j => b j * ϖ ^ j) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    simpa using hb.tendsto (norm_nonneg ϖ) (hN.trans_le (min_le_left _ _))
  have h2 := eq_zero_of_hasSum_zero (p := p) h1 (fun x hx => ?_) m
  · exact (mul_eq_zero.1 h2).resolve_right (pow_ne_zero _ h0)
  · have h3 : ‖ϖ * coeff p K x‖ < δ := by
      rw [norm_mul]
      have : ‖coeff p K x‖ ≤ 1 := (norm_coeff x).trans_le x.norm_le_one
      calc _ ≤ ‖ϖ‖ * 1 := by gcongr
        _ < δ := by rw [mul_one]; exact hN.trans_le (min_le_right _ _)
    convert h _ h3 using 1
    funext j; ring

end MathlibExt.ColemanPolylog
