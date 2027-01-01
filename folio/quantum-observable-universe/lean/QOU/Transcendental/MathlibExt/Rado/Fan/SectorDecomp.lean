/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.ContinuousWt

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `sector_decomp`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `sector_decomp`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

/-- Every angle lies `k + s` sectors round for some sector `k` and `0 ≤ s < 1`. -/
theorem sector_decomp (hm : 0 < m) (θ : ℝ) :
    ∃ k : Fin m, ∃ s : ℝ, 0 ≤ s ∧ s < 1 ∧
      (θ : Real.Angle) = ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  set a := toIcoMod Real.two_pi_pos 0 θ
  have ha := toIcoMod_mem_Ico Real.two_pi_pos 0 θ
  rw [zero_add] at ha
  set t := a / α m
  have ht0 : 0 ≤ t := div_nonneg ha.1 (α_pos hm).le
  have htm : t < m := by
    rw [div_lt_iff₀ (α_pos hm)]; unfold α; rw [mul_div_cancel₀ _ hm'.ne']; exact ha.2
  have hfl : ⌊t⌋₊ < m := by
    rw [Nat.floor_lt ht0]; exact htm
  refine ⟨⟨⌊t⌋₊, hfl⟩, t - ⌊t⌋₊, by linarith [Nat.floor_le ht0], by
    linarith [Nat.lt_floor_add_one t], ?_⟩
  simp only
  rw [add_sub_cancel, div_mul_cancel₀ _ (α_pos hm).ne']
  exact (Real.Angle.coe_toIcoMod θ 0).symm

end Fan

end MathlibExt.Rado
