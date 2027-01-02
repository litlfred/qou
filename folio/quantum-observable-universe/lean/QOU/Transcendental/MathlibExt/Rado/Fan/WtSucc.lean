/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.WtSelf
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `wt_succ`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `wt_succ`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem wt_succ (hm : 2 ≤ m) (k : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    wt (succ (by omega) k) ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) = s := by
  have hm0 : 0 < m := by omega
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm0
  rw [wt_coe hm0]
  have hk := k.isLt
  by_cases hk1 : (k : ℕ) + 1 < m
  · have hv : ((succ hm0 k : ℕ) : ℝ) = (k : ℕ) + 1 := by
      simp only [succ, Nat.mod_eq_of_lt hk1]; push_cast; ring
    rw [hv]
    have ht : ((k : ℕ) : ℝ) + s - ((k : ℕ) + 1) = s - 1 := by ring
    rw [ht, round_eq_of_mul_eq hm' (div_mul_cancel₀ _ hm'.ne') 0 (by push_cast; linarith)
      (by push_cast; linarith)]
    simp only [Int.cast_zero, zero_mul, sub_zero, abs_of_nonpos (by linarith : s - 1 ≤ 0)]
    rw [max_eq_right (by linarith)]; ring
  · have hkm : (k : ℕ) + 1 = m := by omega
    have hv : ((succ hm0 k : ℕ) : ℝ) = 0 := by
      simp only [succ, hkm, Nat.mod_self]; simp
    have hkr : ((k : ℕ) : ℝ) = m - 1 := by
      have : ((k : ℕ) : ℝ) + 1 = m := by exact_mod_cast hkm
      linarith
    rw [hv, hkr]
    have ht : (m : ℝ) - 1 + s - 0 = s - 1 + 1 * m := by ring
    rw [ht, round_eq_of_mul_eq hm' (div_mul_cancel₀ _ hm'.ne') 1 (by push_cast; linarith)
      (by push_cast; linarith)]
    have : s - 1 + 1 * (m : ℝ) - ((1 : ℤ) : ℝ) * m = s - 1 := by push_cast; ring
    rw [this, abs_of_nonpos (by linarith : s - 1 ≤ 0), max_eq_right (by linarith)]; ring

end Fan

end MathlibExt.Rado
