/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOfSubLt

/-!
# The Frobenius combination near zero

Archimedean step: T3 `exists_mahler_series`

It is the integral of `x^{-n}` over the units of `ℤ_p` against the measure attached to `z`, and the
`a_j` are the Mahler coefficients of `x^{-n}`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology PadicInt fwdDiff MathlibExt.PadicPolylog

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- For `‖z‖ < 1` the function `S_n(z) - p^{-n} S_n(z^p)` is `u ∑ a_j (u - 1)^j` with `u = 1 / (1 -
z)` and `a_j → 0`. -/
theorem exists_mahler_series {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) (n : ℕ) :
     ∃ a : ℕ → K, Tendsto a atTop (𝓝 0) ∧
    ∀ z : K, ‖z‖ < 1 → HasSum (fun j => a j * ((1 - z)⁻¹ - 1) ^ j * (1 - z)⁻¹)
      (S n z - ((p : K) ^ n)⁻¹ * S n (z ^ p)) := by
  refine ⟨fun k => coeff p K (Δ_[1]^[k] (invPow p n) 0), tendsto_coeff _, fun z hz => ?_⟩
  have h1 : ‖(1 - z)‖ = 1 := by
    rw [norm_eq_of_sub_lt (y := (1 : K)) (by simpa using hz), norm_one]
  have h0 : (1 - z) ≠ 0 := norm_ne_zero_iff.1 (by rw [h1]; exact one_ne_zero)
  have hz' : ‖z ^ p‖ < 1 := by
    rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg z) hz hp.out.ne_zero
  have key (y : K) (hy : ‖y‖ < 1) : HasSum
      (fun k : ℕ => algebraMap ℚ_[p] K (((k + 1 : ℕ) : ℚ_[p]) ^ n)⁻¹ * y ^ (k + 1))
      (S n y) := by
    have h := (hasSum_nat_add_iff' 1).2 (hS₀ n y hy)
    simp only [range_one, sum_singleton, if_pos, zero_mul, sub_zero] at h
    convert h using 1
    funext j
    rw [if_neg j.succ_ne_zero, map_inv₀, map_pow, map_natCast]
  have h2 := hasMoment_series_sub_series (p := p) (n := n) (u := (1 - z)⁻¹) hz
    (by rw [norm_inv, h1, inv_one]) (inv_mul_cancel₀ h0) (key z hz) (key _ hz')
  unfold HasMoment at h2
  rw [map_inv₀, map_pow, map_natCast] at h2
  convert h2 using 1
  funext k
  have e : (1 - z)⁻¹ - 1 = z * (1 - z)⁻¹ := by field_simp; ring
  rw [e, mul_pow]; ring

end MathlibExt.ColemanPolylog
