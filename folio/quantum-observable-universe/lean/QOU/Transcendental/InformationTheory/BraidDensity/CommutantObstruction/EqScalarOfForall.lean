import QOU.Transcendental.InformationTheory.BraidDensity.CommutantObstruction.ExistsEqSmulOfCommute

/-!
# eq scalar of forall

An operator that maps every vector to a multiple of itself is a scalar.

One step of `CommutantObstruction.lean`.

Archimedean step: T3 `eq_scalar_of_forall`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

section Obstruction

variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℂ W] [FiniteDimensional ℂ W]
  [CompleteSpace W]

omit [FiniteDimensional ℂ W] [CompleteSpace W] in
/-- An operator that maps every vector to a multiple of itself is a scalar. -/
theorem eq_scalar_of_forall {T : W →L[ℂ] W} (h : ∀ v, ∃ c : ℂ, T v = c • v) :
    ∃ c : ℂ, T = c • 1 := by
  by_cases hW : ∀ v : W, v = 0
  · exact ⟨0, ContinuousLinearMap.ext fun v => by rw [hW v]; simp⟩
  push_neg at hW
  obtain ⟨v, hv⟩ := hW
  obtain ⟨c, hc⟩ := h v
  refine ⟨c, ContinuousLinearMap.ext fun w => ?_⟩
  show T w = c • w
  obtain ⟨d, hd⟩ := h w
  obtain ⟨e, he⟩ := h (v + w)
  have h1 : (c - e) • v = (e - d) • w := by
    rw [map_add, hc, hd, smul_add] at he
    linear_combination (norm := module) he
  by_cases hce : c = e
  · have h2 : (e - d) • w = 0 := by rw [← h1, hce, sub_self, zero_smul]
    rcases eq_zero_or_eq_zero_of_smul_eq_zero h2 with h3 | h3
    · rw [hd, hce, sub_eq_zero.1 h3]
    · rw [h3, map_zero, smul_zero]
  · have h2 : v = ((c - e)⁻¹ * (e - d)) • w := by
      rw [mul_smul, ← h1, smul_smul, inv_mul_cancel₀ (sub_ne_zero.2 hce), one_smul]
    have hk : (c - e)⁻¹ * (e - d) ≠ 0 := fun h => hv (by rw [h2, h, zero_smul])
    rw [h2, map_smul, smul_comm] at hc
    exact smul_right_injective W hk hc

end Obstruction

end QOU.PathTower
