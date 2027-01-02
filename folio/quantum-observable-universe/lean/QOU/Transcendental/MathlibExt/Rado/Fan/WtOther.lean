/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.WtSucc
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `wt_other`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `wt_other`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem wt_other (hm : 2 ≤ m) (k v : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1)
    (hvk : v ≠ k) (hvs : v ≠ succ (by omega) k) :
    wt v ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) = 0 := by
  have hm0 : 0 < m := by omega
  rw [wt_coe hm0]
  apply max_eq_left
  set n := round ((((k : ℕ) : ℝ) + s - (v : ℕ)) / m)
  set D : ℤ := (k : ℕ) - (v : ℕ) - n * m with hD
  have hDr : ((k : ℕ) : ℝ) + s - (v : ℕ) - (n : ℝ) * m = (D : ℝ) + s := by
    rw [hD]; push_cast; ring
  rw [hDr]
  suffices hD2 : D ≥ 1 ∨ D ≤ -2 by
    rcases hD2 with h | h
    · have : (1 : ℝ) ≤ D := by exact_mod_cast h
      rw [abs_of_nonneg (by linarith)]; linarith
    · have : (D : ℝ) ≤ -2 := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
  have hk := k.isLt
  have hv := v.isLt
  have hN : n * (m : ℤ) = 0 ∨ n * (m : ℤ) ≥ m ∨ n * (m : ℤ) ≤ -m := by
    rcases lt_trichotomy n 0 with h | h | h
    · right; right; nlinarith
    · left; rw [h]; ring
    · right; left; nlinarith
  clear_value D n
  generalize n * (m : ℤ) = N at hD hN
  by_contra hcon
  push_neg at hcon
  have hvk' : (v : ℕ) ≠ (k : ℕ) := fun h => hvk (Fin.ext h)
  have hvs' : (v : ℕ) ≠ (succ hm0 k : ℕ) := fun h => hvs (Fin.ext h)
  simp only [succ] at hvs'
  by_cases hk1 : (k : ℕ) + 1 < m
  · rw [Nat.mod_eq_of_lt hk1] at hvs'
    rcases hN with h | h | h <;> omega
  · have hkm : (k : ℕ) + 1 = m := by omega
    rw [hkm, Nat.mod_self] at hvs'
    rcases hN with h | h | h <;> omega

end Fan

end MathlibExt.Rado
