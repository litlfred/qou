/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.WtOther

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `succ_ne_self`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `succ_ne_self`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem succ_ne_self (hm : 2 ≤ m) (k : Fin m) : succ (by omega) k ≠ k := by
  intro h
  have h' := congrArg Fin.val h
  simp only [succ] at h'
  have hk := k.isLt
  by_cases hk1 : (k : ℕ) + 1 < m
  · rw [Nat.mod_eq_of_lt hk1] at h'; omega
  · have hkm : (k : ℕ) + 1 = m := by omega
    rw [hkm, Nat.mod_self] at h'; omega

end Fan

end MathlibExt.Rado
