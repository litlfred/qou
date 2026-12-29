/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.WtCoe
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `wt_self`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `wt_self`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem wt_self (hm : 3 ≤ m) (k : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    wt k ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) = 1 - s := by
  have hm0 : 0 < m := by omega
  have hm2 : (3 : ℝ) ≤ m := by exact_mod_cast hm
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm0
  rw [wt_coe hm0]
  have ht : ((k : ℕ) : ℝ) + s - (k : ℕ) = s := by ring
  rw [ht, round_eq_of_mul_eq hm' (div_mul_cancel₀ _ hm'.ne') 0 (by push_cast; linarith)
    (by push_cast; linarith)]
  simp only [Int.cast_zero, zero_mul, sub_zero, abs_of_nonneg h0]
  exact max_eq_right (by linarith)

end Fan

end MathlibExt.Rado
