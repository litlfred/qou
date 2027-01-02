/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.SuccSuccNeSelf
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `wt_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `wt_eq`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

/-- The tent weights at a point `k + s` sectors round, `0 ≤ s ≤ 1`. -/
theorem wt_eq (hm : 3 ≤ m) (k v : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    wt v ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) =
      (if v = k then 1 - s else 0) + (if v = succ (by omega) k then s else 0) := by
  by_cases hvk : v = k
  · subst hvk
    rw [if_pos rfl, if_neg (succ_ne_self (by omega) v).symm, wt_self hm v h0 h1, add_zero]
  · by_cases hvs : v = succ (by omega) k
    · subst hvs
      rw [if_neg hvk, if_pos rfl, wt_succ (by omega) k h0 h1, zero_add]
    · rw [if_neg hvk, if_neg hvs, wt_other (by omega) k v h0 h1 hvk hvs, add_zero]

end Fan

end MathlibExt.Rado
