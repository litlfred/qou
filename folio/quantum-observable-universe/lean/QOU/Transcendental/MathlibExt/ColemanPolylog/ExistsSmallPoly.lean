/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Normed.Ring.Ultra
import Mathlib.Data.Nat.Choose.Dvd
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog

/-!
# The denominator `1 - z^p` in the coordinate `u`

Archimedean step: T3 `exists_small_poly`

The inner binomial coefficients are divisible by `p`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- With `u = 1 / (1 - z)` one has `u^p - (u - 1)^p = ε (1 - T(u))` with `ε^2 = 1`, `T(0) = 0`, and
`T` of Gauss norm below `1` in every radius below `p^{1/(p-1)}`. -/
theorem exists_small_poly {R : ℝ} (hR : 1 < R) (hRp : R ^ (p - 1) = p) :
    ∃ (ε : K) (t : ℕ → K) (T : K → K), ε ^ 2 = 1 ∧ T 0 = 0 ∧
      (∀ s, 0 < s → s < R → ∃ τ, 0 < τ ∧ τ < 1 ∧ ∀ j, ‖t j‖ * s ^ j ≤ τ) ∧
      (∀ u, HasSum (fun j => t j * u ^ j) (T u)) ∧
      ∀ u, u ^ p - (u - 1) ^ p = ε * (1 - T u) := by
  have hp0 : 0 < p := hp.out.pos
  have hnp : ‖(p : K)‖ = (p : ℝ)⁻¹ := by
    have e : (p : K) = algebraMap ℚ_[p] K p := by simp
    rw [e, norm_algebraMap', Padic.norm_p]
  set ε : K := -(-1) ^ p with hε
  have hε2 : ε ^ 2 = 1 := by rw [hε, neg_sq, ← pow_mul, mul_comm, pow_mul]; simp
  set t : ℕ → K := fun k => if 1 ≤ k ∧ k < p then ε * ((p.choose k : K) * (-1) ^ (p - k)) else 0
    with ht
  have hsum (u : K) : HasSum (fun j => t j * u ^ j) (∑ j ∈ range p, t j * u ^ j) :=
    hasSum_sum_of_ne_finset_zero fun j hj => by
      have : ¬(1 ≤ j ∧ j < p) := fun h => hj (mem_range.2 h.2)
      simp only [ht, if_neg this, zero_mul]
  refine ⟨ε, t, fun u => ∑ j ∈ range p, t j * u ^ j, hε2, ?_, fun s h0 hs => ?_, hsum, fun u => ?_⟩
  · refine sum_eq_zero fun j _ => ?_
    by_cases h : j = 0
    · simp [ht, h]
    · simp [h]
  · have hm1 : (max 1 s) ^ (p - 1) < p := by
      rw [← hRp]
      exact pow_lt_pow_left₀ (max_lt hR hs) (by positivity)
        (Nat.sub_ne_zero_of_lt hp.out.one_lt)
    have hpR : (0 : ℝ) < p := by exact_mod_cast hp0
    refine ⟨(p : ℝ)⁻¹ * (max 1 s) ^ (p - 1), by positivity, ?_, fun j => ?_⟩
    · rwa [inv_mul_lt_iff₀ hpR, mul_one]
    · by_cases h : 1 ≤ j ∧ j < p
      · simp only [ht, if_pos h]
        obtain ⟨c, hc⟩ := hp.out.dvd_choose_self (by omega : j ≠ 0) h.2
        have h1 : ‖ε‖ = 1 := by simp [hε]
        have h2 : ‖(p.choose j : K)‖ ≤ (p : ℝ)⁻¹ := by
          rw [hc, Nat.cast_mul, norm_mul, hnp]
          exact mul_le_of_le_one_right (by positivity) (IsUltrametricDist.norm_natCast_le_one K c)
        rw [norm_mul, h1, one_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, mul_one]
        gcongr
        calc s ^ j ≤ (max 1 s) ^ j := by gcongr; exact le_max_right _ _
          _ ≤ _ := pow_le_pow_right₀ (le_max_left _ _) (by omega)
      · simp only [ht, if_neg h, norm_zero, zero_mul]; positivity
  · have h1 : (u - 1) ^ p = ∑ k ∈ range (p + 1), u ^ k * (-1) ^ (p - k) * (p.choose k : K) := by
      rw [sub_eq_add_neg, add_pow]
    have h2 : ∑ k ∈ range p, u ^ k * (-1) ^ (p - k) * (p.choose k : K) =
        (-1) ^ p + ε * ∑ j ∈ range p, t j * u ^ j := by
      obtain ⟨m, hm⟩ : ∃ m, p = m + 1 := ⟨p - 1, by omega⟩
      have h3 : ∀ j ∈ range p, ε * (t j * u ^ j) =
          if j = 0 then 0 else u ^ j * (-1) ^ (p - j) * (p.choose j : K) := by
        intro j hj
        by_cases h : j = 0
        · simp [ht, h]
        · have h' : 1 ≤ j ∧ j < p := ⟨by omega, mem_range.1 hj⟩
          simp only [ht, if_pos h', if_neg h]
          linear_combination (u ^ j * (-1) ^ (p - j) * (p.choose j : K)) * hε2
      rw [mul_sum, sum_congr rfl h3]
      have h0 : 0 ∈ range p := mem_range.2 hp0
      rw [← add_sum_erase _ _ h0, ← add_sum_erase _ (fun j => if j = 0 then _ else _) h0]
      simp only [pow_zero, one_mul, Nat.sub_zero, Nat.choose_zero_right, Nat.cast_one, mul_one,
        if_pos, zero_add]
      congr 1
      exact sum_congr rfl fun j hj => (if_neg (ne_of_mem_erase hj)).symm
    rw [h1, sum_range_succ, h2]
    simp only [Nat.sub_self, pow_zero, mul_one, Nat.choose_self, Nat.cast_one]
    rw [hε]; ring

end MathlibExt.ColemanPolylog
