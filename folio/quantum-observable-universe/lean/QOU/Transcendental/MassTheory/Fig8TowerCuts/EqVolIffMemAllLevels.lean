import QOU.Transcendental.MassTheory.Fig8TowerCuts.TendstoLevelWidth

/-!
# `Fig8TowerCuts`, step 4 of 7: `eq_vol_iff_mem_all_levels`

Split from `QOU.Transcendental.MassTheory.Fig8TowerCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8TowerCuts.lean`.

Archimedean step: T3 eq_vol_iff_mem_all_levels
-/

namespace QOU.Archimedean.Fig8Motive

open Real Filter QOU.Knot.FigureEightVolume

/-- **Tower characterisation of `Vol(4₁)`.** `ρ = Vol(4₁)` iff `ρ` lies in every level cut. -/
theorem eq_vol_iff_mem_all_levels (ρ : ℝ) :
    ρ = VOL_4_1 ↔ ∀ N, 6 ≤ N → levelLo N ≤ ρ ∧ ρ ≤ levelHi N := by
  constructor
  · rintro rfl N hN; exact vol_mem_level hN
  · intro h
    have hbound : ∀ᶠ N in atTop, |ρ - VOL_4_1| ≤ levelHi N - levelLo N := by
      filter_upwards [eventually_ge_atTop 6] with N hN
      obtain ⟨h1, h2⟩ := h N hN
      obtain ⟨v1, v2⟩ := vol_mem_level hN
      rw [abs_le]; constructor <;> linarith
    have hle : |ρ - VOL_4_1| ≤ 0 := ge_of_tendsto tendsto_levelWidth hbound
    have := abs_nonneg (ρ - VOL_4_1)
    have h0 : |ρ - VOL_4_1| = 0 := le_antisymm hle this
    exact sub_eq_zero.mp (abs_eq_zero.mp h0)

end QOU.Archimedean.Fig8Motive
