/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.PsiInjective

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `ψ_surj`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `ψ_surj`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

theorem ψ_surj (hm : 3 ≤ m) {x : Option (Fin m) → ℝ}
    (hx : x ∈ realization (faces m (by omega))) : ∃ z : ℂ, ‖z‖ ≤ 1 ∧ ψ m z = x := by
  have hm0 : 0 < m := by omega
  simp only [realization, Set.mem_iUnion] at hx
  obtain ⟨t, ht, hxt⟩ := hx
  obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 ht
  rw [mem_simplex_iff] at hxt
  obtain ⟨hnn, hout, hsum⟩ := hxt
  have hsk := succ_ne_self (m := m) (by omega) k
  have hother : ∀ v, v ≠ k → v ≠ succ hm0 k → x (some v) = 0 := fun v h1 h2 =>
    hout _ (by simp [face, h1, h2])
  have hsum' : x none + x (some k) + x (some (succ hm0 k)) = 1 := by
    rw [Fintype.sum_option, Finset.sum_eq_add k (succ hm0 k) hsk.symm
      (fun v _ hv => hother v hv.1 hv.2) (by simp) (by simp)] at hsum
    linarith
  have hb := hnn (some k)
  have hc := hnn (some (succ hm0 k))
  have ha := hnn none
  by_cases hρ : x (some k) + x (some (succ hm0 k)) = 0
  · have hb0 : x (some k) = 0 := by linarith
    have hc0 : x (some (succ hm0 k)) = 0 := by linarith
    refine ⟨0, by simp, funext fun o => ?_⟩
    cases o with
    | none => rw [ψ_none, norm_zero]; linarith
    | some v =>
      show ‖(0 : ℂ)‖ * _ = _
      rw [norm_zero, zero_mul]
      by_cases hvk : v = k
      · rw [hvk, hb0]
      · by_cases hvs : v = succ hm0 k
        · rw [hvs, hc0]
        · rw [hother v hvk hvs]
  · set ρ := x (some k) + x (some (succ hm0 k)) with hρdef
    have hρpos : 0 < ρ := lt_of_le_of_ne (by linarith) (Ne.symm hρ)
    set s := x (some (succ hm0 k)) / ρ with hsdef
    have hs0 : 0 ≤ s := div_nonneg hc hρpos.le
    have hs1 : s ≤ 1 := by rw [hsdef, div_le_one hρpos]; linarith
    set θ : ℝ := ((k : ℕ) + s) * α m
    set z : ℂ := (ρ : ℂ) * Complex.exp (θ * Complex.I)
    have hnorm : ‖z‖ = ρ := by
      simp only [z, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
        Real.norm_eq_abs, abs_of_pos hρpos]
    have harg : (Complex.arg z : Real.Angle) = (θ : Real.Angle) := by
      simp only [z]
      rw [Complex.arg_real_mul _ hρpos, Complex.arg_exp_mul_I, Real.Angle.coe_toIocMod]
    refine ⟨z, by rw [hnorm]; linarith, funext fun o => ?_⟩
    cases o with
    | none => rw [ψ_none, hnorm]; linarith
    | some v =>
      rw [ψ_some hm hs0 hs1 harg, hnorm]
      by_cases hvk : v = k
      · subst hvk
        rw [if_pos rfl, if_neg hsk.symm, add_zero, hsdef]
        field_simp
        ring
      · by_cases hvs : v = succ hm0 k
        · subst hvs
          rw [if_neg hvk, if_pos rfl, zero_add, hsdef]
          field_simp
        · rw [if_neg hvk, if_neg hvs, hother v hvk hvs]; ring

end Fan

end MathlibExt.Rado
