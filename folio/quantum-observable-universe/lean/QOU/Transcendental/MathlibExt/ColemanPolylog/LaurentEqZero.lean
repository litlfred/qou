/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import QOU.Transcendental.MathlibExt.ColemanPolylog.NonarchimedeanRing

/-!
# Laurent series are determined by a circle

Archimedean step: T3 `laurent_eq_zero`

Average over the `N`-th roots of unity: this keeps the coefficients in one class modulo `N`, and the
others are small for large `N`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- A Laurent series that converges to `0` at all points `ζ x₀`, with `ζ` a root of unity, has all
coefficients zero. -/
theorem laurent_eq_zero [CharZero K] (hζ : ∀ N : ℕ, 0 < N → ∃ ζ : K, IsPrimitiveRoot ζ N)
    {c : ℤ → K} {x₀ : K} (h0 : x₀ ≠ 0)
    (h : ∀ ζ : K, ∀ N : ℕ, 0 < N → ζ ^ N = 1 → HasSum (fun m : ℤ => c m * (ζ * x₀) ^ m) 0)
    (j : ℤ) : c j = 0 := by
  have key : ∀ ε : ℝ, 0 < ε → ‖c j * x₀ ^ j‖ ≤ ε := by
    intro ε hε
    have h1 := (h 1 1 one_pos (one_pow 1)).summable.tendsto_cofinite_zero
    simp only [one_mul] at h1
    have h2 : {m : ℤ | ¬ ‖c m * x₀ ^ m‖ < ε}.Finite := by
      have := (tendsto_zero_iff_norm_tendsto_zero.1 h1).eventually (gt_mem_nhds hε)
      exact Filter.eventually_cofinite.1 this
    obtain ⟨B, hB⟩ := (h2.image fun m => (m - j).natAbs).bddAbove
    obtain ⟨ζ, hζ⟩ := hζ (B + 1) B.succ_pos
    have hζ0 : ζ ≠ 0 := hζ.ne_zero B.succ_ne_zero
    have h3 : HasSum (fun m : ℤ => ∑ k ∈ range (B + 1),
        ζ ^ (-((k : ℤ) * j)) * (c m * (ζ ^ k * x₀) ^ m)) 0 := by
      have := hasSum_sum (s := range (B + 1)) fun k _ =>
        (h (ζ ^ k) (B + 1) B.succ_pos
          (by rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow])).mul_left
          (ζ ^ (-((k : ℤ) * j)))
      simpa using this
    have h4 (m : ℤ) : ∑ k ∈ range (B + 1), ζ ^ (-((k : ℤ) * j)) * (c m * (ζ ^ k * x₀) ^ m) =
        ((B + 1 : ℕ) : K) * if ((B + 1 : ℕ) : ℤ) ∣ m - j then c m * x₀ ^ m else 0 := by
      have e (k : ℕ) : ζ ^ (-((k : ℤ) * j)) * (c m * (ζ ^ k * x₀) ^ m) =
          c m * x₀ ^ m * (ζ ^ (m - j)) ^ k := by
        rw [mul_zpow, ← zpow_natCast ζ k, ← zpow_mul, ← zpow_natCast (ζ ^ (m - j)) k, ← zpow_mul]
        have : (m - j) * (k : ℤ) = -((k : ℤ) * j) + k * m := by ring
        rw [this, zpow_add₀ hζ0]; ring
      rw [sum_congr rfl fun k _ => e k, ← mul_sum]
      by_cases hd : ((B + 1 : ℕ) : ℤ) ∣ m - j
      · rw [if_pos hd, (hζ.zpow_eq_one_iff_dvd _).2 hd]; simp; ring
      · rw [if_neg hd, mul_zero]
        have h5 : ζ ^ (m - j) ≠ 1 := fun h => hd ((hζ.zpow_eq_one_iff_dvd _).1 h)
        have h6 := geom_sum_mul (ζ ^ (m - j)) (B + 1)
        have h7 : (ζ ^ (m - j)) ^ (B + 1) = 1 := by
          rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hζ.pow_eq_one, one_zpow]
        rw [h7, sub_self] at h6
        rw [(mul_eq_zero.1 h6).resolve_right (sub_ne_zero.2 h5), mul_zero]
    have hB0 : ((B + 1 : ℕ) : K) ≠ 0 := by exact_mod_cast B.succ_ne_zero
    set d : ℤ → K := fun m => if ((B + 1 : ℕ) : ℤ) ∣ m - j then c m * x₀ ^ m else 0 with hd
    have h5 : HasSum d 0 := by
      have := h3.mul_left ((B + 1 : ℕ) : K)⁻¹
      rw [mul_zero] at this
      convert this using 1
      funext m
      rw [h4, inv_mul_cancel_left₀ hB0]
    have h6 := hasSum_ite_sub_hasSum h5 j
    have h7 : d j = c j * x₀ ^ j := by simp [hd]
    rw [zero_sub, h7] at h6
    rw [← norm_neg, ← h6.tsum_eq]
    refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg hε.le fun m => ?_
    by_cases hm : m = j
    · simp [hm, hε.le]
    · rw [if_neg hm]
      by_cases hd' : ((B + 1 : ℕ) : ℤ) ∣ m - j
      · simp only [hd, if_pos hd']
        by_contra h8
        have h9 : (m - j).natAbs ≤ B := hB ⟨m, fun h => h8 h.le, rfl⟩
        have h10 := Int.natAbs_dvd_natAbs.2 hd'
        rw [Int.natAbs_natCast] at h10
        have := Nat.le_of_dvd (Int.natAbs_pos.2 (sub_ne_zero.2 hm)) h10
        omega
      · simp only [hd, if_neg hd', norm_zero]; exact hε.le
  have h1 : ‖c j * x₀ ^ j‖ = 0 :=
    le_antisymm (le_of_forall_pos_le_add fun ε hε => by simpa using key ε hε) (norm_nonneg _)
  exact (mul_eq_zero.1 (norm_eq_zero.1 h1)).resolve_right (zpow_ne_zero _ h0)

end MathlibExt.ColemanPolylog
