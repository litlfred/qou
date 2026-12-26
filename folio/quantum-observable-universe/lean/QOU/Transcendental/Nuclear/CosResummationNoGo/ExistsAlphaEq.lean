import QOU.Transcendental.Nuclear.CosResummationNoGo.ContinuousOnAlpha

/-!
# `CosResummationNoGo`, step 3 of 7: `exists_alpha_eq`

Split from `QOU.Transcendental.Nuclear.CosResummationNoGo` so that each module carries one archimedean step
(per-theorem strangler, bean qou-pdix). The overview is in the root file, which holds
step 7 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 exists_alpha_eq
-/

namespace QOU.Transcendental.CosResummationNoGo

open Polynomial Real

/-- For every `n` there is `q ≥ 1` with `α(q) = π/2 + n π`. -/
theorem exists_alpha_eq (n : ℕ) : ∃ q, 1 ≤ q ∧ alpha q = π / 2 + n * π := by
  have le_alpha : ∀ {q : ℝ}, 2 ≤ q → q - 2 ≤ alpha q := by
    intro q hq
    have hq0 : 0 < q := by linarith
    have hd : 0 < q ^ 2 + 1 := by positivity
    have hz : q - q⁻¹ ≤ q ^ 3 / (q ^ 2 + 1) := by
      rw [le_div_iff₀ hd]
      have : (q - q⁻¹) * (q ^ 2 + 1) = q ^ 3 - q⁻¹ := by field_simp; ring
      rw [this]; linarith [inv_pos.2 hq0]
    have hinv : q⁻¹ ≤ 1 / 2 := by rw [inv_eq_one_div]; exact div_le_div_of_nonneg_left (by norm_num) (by norm_num) hq
    have hh : q - 1 ≤ q - q⁻¹ := by linarith
    unfold alpha
    have ha : q - 2 ≤ q ^ 3 / (q ^ 2 + 1) - 1 := by linarith
    have hb : 1 ≤ q - q⁻¹ := by linarith
    have hc : 0 ≤ q - 2 := by linarith
    nlinarith [mul_le_mul ha hb (by norm_num) (by linarith)]
  have alpha_one : alpha 1 = 0 := by norm_num [alpha]
  set y := π / 2 + n * π
  have hy : 0 ≤ y := by positivity
  set Q := y + 2
  have hQ : 1 ≤ Q := by linarith
  have hc : ContinuousOn alpha (Set.Icc 1 Q) :=
    continuousOn_alpha.mono fun x hx => lt_of_lt_of_le one_pos hx.1
  have := intermediate_value_Icc hQ hc
  have hmem : y ∈ Set.Icc (alpha 1) (alpha Q) := by
    rw [alpha_one]; exact ⟨hy, by linarith [le_alpha (show 2 ≤ Q by linarith)]⟩
  obtain ⟨q, hq, hq'⟩ := this hmem
  exact ⟨q, hq.1, hq'⟩

end QOU.Transcendental.CosResummationNoGo
