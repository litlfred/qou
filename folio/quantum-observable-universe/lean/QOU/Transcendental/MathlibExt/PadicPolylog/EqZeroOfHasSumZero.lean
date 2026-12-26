/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PadicPolylog.InvPow

/-!
# A power series that vanishes near zero

Archimedean step: T3 `eq_zero_of_hasSum_zero`

The first non-zero coefficient `b_m` would satisfy `‖b_m‖ ≤ p^{-r} max ‖b_j‖` for every `r`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- A convergent power series that vanishes on `p ℤ_p` is zero. -/
theorem eq_zero_of_hasSum_zero {b : ℕ → R} (hb : Tendsto b atTop (𝓝 0))
    (h : ∀ x : ℤ_[p], ‖x‖ < 1 → HasSum (fun j => b j * coeff p R x ^ j) 0) (m : ℕ) : b m = 0 := by
  obtain ⟨C, hC⟩ : ∃ C, ∀ j, ‖b j‖ ≤ C := by
    obtain ⟨C, hC⟩ := hb.norm.bddAbove_range
    exact ⟨C, fun j => hC ⟨j, rfl⟩⟩
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 0)
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  have key (r : ℕ) : ‖b m‖ ≤ ((p : ℝ)⁻¹) ^ (r + 1) * C := by
    have hpr : ‖((p : ℤ_[p]) ^ (r + 1))‖ = ((p : ℝ)⁻¹) ^ (r + 1) := by
      rw [PadicInt.norm_p_pow, zpow_neg, zpow_natCast, inv_pow]
    have hlt : ‖((p : ℤ_[p]) ^ (r + 1))‖ < 1 := by
      rw [hpr]
      exact pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ (mod_cast hp.out.one_lt)) (by omega)
    have h0 := h _ hlt
    set v : R := coeff p R ((p : ℤ_[p]) ^ (r + 1)) with hv
    obtain ⟨w, hw⟩ : ∃ w : R, w * v = 1 := by
      refine ⟨algebraMap ℚ_[p] R (((p : ℚ_[p]) ^ (r + 1))⁻¹), ?_⟩
      rw [hv, coeff, RingHom.comp_apply, map_pow, map_natCast, ← map_mul, inv_mul_cancel₀, map_one]
      exact pow_ne_zero _ (mod_cast hp.out.ne_zero)
    have h1 := (hasSum_nat_add_iff' m).2 h0
    rw [sum_eq_zero fun j hj => by rw [ih j (mem_range.1 hj), zero_mul], sub_zero] at h1
    have h2 := h1.mul_left (w ^ m)
    have h3 : (fun j => w ^ m * (b (j + m) * v ^ (j + m))) = fun j => b (j + m) * v ^ j := by
      funext j
      have : w ^ m * v ^ m = 1 := by rw [← mul_pow, hw, one_pow]
      rw [pow_add]; linear_combination (b (j + m) * v ^ j) * this
    rw [h3, mul_zero] at h2
    have h4 := (hasSum_nat_add_iff' 1).2 h2
    simp only [range_one, sum_singleton, zero_add, pow_zero, mul_one, zero_sub] at h4
    rw [← norm_neg, ← h4.tsum_eq]
    refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (by positivity) fun j => ?_
    have hvn : ‖v‖ = ((p : ℝ)⁻¹) ^ (r + 1) := by rw [hv, norm_coeff, hpr]
    have hv1 : ‖v‖ ≤ 1 := by rw [hv, norm_coeff]; exact hlt.le
    rw [pow_succ, ← mul_assoc, mul_comm]
    refine (norm_mul_le _ _).trans (mul_le_mul hvn.le ?_ (norm_nonneg _) (by positivity))
    exact (norm_mul_le_left (norm_pow_le_one hv1 j)).trans (hC _)
  have hlim : Tendsto (fun r : ℕ => ((p : ℝ)⁻¹) ^ (r + 1) * C) atTop (𝓝 0) := by
    have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (p : ℝ)⁻¹) (by positivity)
      (inv_lt_one_of_one_lt₀ (mod_cast hp.out.one_lt))).comp (tendsto_add_atTop_nat 1)).mul_const C
    simpa using this
  exact norm_le_zero_iff.1 (ge_of_tendsto' hlim key)

end MathlibExt.PadicPolylog
