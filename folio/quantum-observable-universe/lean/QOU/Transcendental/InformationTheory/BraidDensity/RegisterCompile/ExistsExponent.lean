import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.ExistsCircuitWord

/-!
# exists exponent

The number of doublings that the accuracy `ε` needs.

One step of `RegisterCompile.lean`.

Archimedean step: T3 `exists_exponent`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Main

variable {r : ℕ}

/-- The number of doublings that the accuracy `ε` needs. -/
theorem exists_exponent {N ε : ℝ} (hN : 1 ≤ N) (hε : 0 < ε) (hε1 : ε ≤ 1) :
    ∃ k : ℕ, 2 * N * (1 / 2) ^ k ≤ ε ∧ (k : ℝ) + 1 ≤ 3 * (1 + Real.log (N / ε)) := by
  have hx : 1 ≤ N / ε := (one_le_div hε).2 (hε1.trans hN)
  have hx0 : 0 < N / ε := by linarith
  have hl : 0 ≤ Real.log (N / ε) := Real.log_nonneg hx
  have h2 : 1 / 2 ≤ Real.log 2 := by
    have := Real.one_sub_inv_le_log_of_pos (x := 2) (by norm_num)
    linarith
  refine ⟨⌈Real.logb 2 (N / ε)⌉₊ + 1, ?_, ?_⟩
  · have h3 : N / ε ≤ 2 ^ ⌈Real.logb 2 (N / ε)⌉₊ := by
      calc N / ε = (2 : ℝ) ^ Real.logb 2 (N / ε) := (Real.rpow_logb (by norm_num) (by norm_num) hx0).symm
        _ ≤ (2 : ℝ) ^ ((⌈Real.logb 2 (N / ε)⌉₊ : ℕ) : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le (by norm_num) (Nat.le_ceil _)
        _ = _ := Real.rpow_natCast _ _
    rw [div_le_iff₀ hε] at h3
    rw [pow_succ, one_div, inv_pow]
    have h4 : (0 : ℝ) < 2 ^ ⌈Real.logb 2 (N / ε)⌉₊ := by positivity
    calc 2 * N * ((2 ^ ⌈Real.logb 2 (N / ε)⌉₊)⁻¹ * 2⁻¹) = N / 2 ^ ⌈Real.logb 2 (N / ε)⌉₊ := by
          field_simp
      _ ≤ ε := by rw [div_le_iff₀ h4]; linarith
  · have h5 : Real.logb 2 (N / ε) ≤ 2 * Real.log (N / ε) := by
      rw [Real.logb, div_le_iff₀ (by linarith)]
      nlinarith
    have h6 := Nat.ceil_lt_add_one (Real.logb_nonneg (b := 2) (by norm_num) hx)
    push_cast
    linarith

end Main

end QOU.PathTower
