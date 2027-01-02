/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.SuccNeSelf

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `succ_succ_ne_self`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `succ_succ_ne_self`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem succ_succ_ne_self (hm : 3 ≤ m) (k : Fin m) :
    succ (by omega) (succ (by omega) k) ≠ k := by
  intro h
  have h' := congrArg Fin.val h
  simp only [succ] at h'
  have hk := k.isLt
  have hm0 : 0 < m := by omega
  rcases Nat.lt_or_ge ((k : ℕ) + 1) m with hk1 | hk1
  · rw [Nat.mod_eq_of_lt hk1] at h'
    rcases Nat.lt_or_ge ((k : ℕ) + 1 + 1) m with hk2 | hk2
    · rw [Nat.mod_eq_of_lt hk2] at h'; omega
    · have : (k : ℕ) + 1 + 1 = m := by omega
      rw [this, Nat.mod_self] at h'; omega
  · have hkm : (k : ℕ) + 1 = m := by omega
    rw [hkm, Nat.mod_self, zero_add, Nat.mod_eq_of_lt (by omega)] at h'; omega

end Fan

end MathlibExt.Rado
