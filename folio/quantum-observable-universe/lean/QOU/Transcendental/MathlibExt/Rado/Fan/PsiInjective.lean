/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.PsiMapsTo

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `ψ_injective`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `ψ_injective`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

theorem ψ_injective (hm : 3 ≤ m) : Function.Injective (ψ m) := by
  intro z w h
  have hr : ‖z‖ = ‖w‖ := by
    have := congrFun h none; rw [ψ_none, ψ_none] at this; linarith
  by_cases hz0 : ‖z‖ = 0
  · have hz' : z = 0 := norm_eq_zero.1 hz0
    have hw' : w = 0 := norm_eq_zero.1 (hr ▸ hz0)
    rw [hz', hw']
  have hzpos : 0 < ‖z‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hz0)
  obtain ⟨k, s, h0, h1, hz⟩ := sector_decomp (m := m) (by omega) (Complex.arg z)
  obtain ⟨k', s', h0', h1', hw⟩ := sector_decomp (m := m) (by omega) (Complex.arg w)
  have E : ∀ v : Fin m, (if v = k then 1 - s else 0) + (if v = succ (by omega) k then s else 0) =
      (if v = k' then 1 - s' else 0) + (if v = succ (by omega) k' then s' else 0) := by
    intro v
    have := congrFun h (some v)
    rw [ψ_some hm h0 h1.le hz, ψ_some hm h0' h1'.le hw, ← hr] at this
    exact mul_left_cancel₀ hz0 this
  have hkk : k = k' := by
    by_contra hne
    have Ek := E k
    rw [if_pos rfl, if_neg (succ_ne_self (by omega) k).symm, if_neg hne, add_zero,
      zero_add] at Ek
    by_cases hks : k = succ (by omega) k'
    · have Ek' := E k'
      rw [if_neg (Ne.symm hne), if_pos rfl, if_neg (succ_ne_self (by omega) k').symm,
        add_zero] at Ek'
      have : ¬ k' = succ (by omega) k := by
        intro h'; exact succ_succ_ne_self hm k' (by rw [← hks, ← h'])
      rw [if_neg this, zero_add] at Ek'
      linarith
    · rw [if_neg hks] at Ek; linarith
  subst hkk
  have Ek := E k
  have hn := (succ_ne_self (m := m) (by omega) k).symm
  rw [if_pos rfl, if_pos rfl, if_neg hn, if_neg hn] at Ek
  have hss : s = s' := by linarith
  subst hss
  exact Complex.ext_norm_arg hr (Complex.arg_coe_angle_eq_iff.1 (hz.trans hw.symm))

end Fan

end MathlibExt.Rado
