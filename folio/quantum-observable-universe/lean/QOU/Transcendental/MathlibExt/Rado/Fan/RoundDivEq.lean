/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.NormAngleMul

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `round_div_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `round_div_eq`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem round_div_eq (hm : 0 < m) {t : ℝ} (n : ℤ) (h1 : -((m : ℝ) / 2) ≤ t - n * m)
    (h2 : t - n * m < (m : ℝ) / 2) : round (t / m) = n := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  rw [round_eq, Int.floor_eq_iff]
  have e : t / m + 1 / 2 = n + ((t - n * m) / m + 1 / 2) := by field_simp; ring
  rw [e]
  have a1 : -(1 / 2 : ℝ) ≤ (t - n * m) / m := by
    rw [le_div_iff₀ hm']; linarith
  have a2 : (t - n * m) / m < 1 / 2 := by
    rw [div_lt_iff₀ hm']; linarith
  constructor <;> linarith

end Fan

end MathlibExt.Rado
