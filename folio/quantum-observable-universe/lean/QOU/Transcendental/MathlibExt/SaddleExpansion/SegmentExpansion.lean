import QOU.Transcendental.MathlibExt.WatsonLemma
import QOU.Transcendental.MathlibExt.SaddleExpansion.Moment
import QOU.Transcendental.MathlibExt.SaddleExpansion.TaylorBound

/-!
# The expansion of a Gaussian integral over a real segment

Bean qou-vlow. `WatsonLemma.norm_integral_dilate_sub_le` for the kernel `exp (-x²)` on the line and an
amplitude cut off to a segment around `0`.

Archimedean step: T3 exists_norm_segment_sub_le
-/

set_option autoImplicit false

namespace GaussianSaddle

open Filter Topology MeasureTheory Set Complex

/-- The segment integral of `exp (-t² x²) g x` has the expansion of Watson's lemma. -/
theorem exists_norm_segment_sub_le {α β G : ℝ} (hα : α < 0) (hβ : 0 < β) {g : ℝ → ℂ} {p : ℕ → ℂ}
    (m : ℕ) (hg : ContinuousOn g (Icc α β)) (hG : ∀ x ∈ Icc α β, ‖g x‖ ≤ G)
    (hT : (fun x : ℝ => g x - ∑ j ∈ Finset.range m, (x : ℂ) ^ j * p j) =O[𝓝 0] fun x => ‖x‖ ^ m) :
    ∃ C, 0 ≤ C ∧ ∀ t : ℝ, 0 < t →
      ‖(∫ x in α..β, cexp (-(t : ℂ) ^ 2 * x ^ 2) * g x)
          - ∑ j ∈ Finset.range m, (t ^ (1 + j))⁻¹ • ((moment j : ℂ) * p j)‖
        ≤ C * (t ^ (1 + m))⁻¹ := by
  have hG0 : 0 ≤ G := (norm_nonneg _).trans (hG 0 ⟨hα.le, hβ.le⟩)
  set h : ℝ → ℂ := (Ioc α β).indicator g with hh
  have hGh : ∀ x, ‖h x‖ ≤ G := by
    intro x
    by_cases hx : x ∈ Ioc α β
    · rw [hh, indicator_of_mem hx]; exact hG x (Ioc_subset_Icc_self hx)
    · rw [hh, indicator_of_notMem hx, norm_zero]; exact hG0
  have hTh : (fun x : ℝ => h x - ∑ j ∈ Finset.range m, (x : ℂ) ^ j * p j)
      =O[𝓝 0] fun x => ‖x‖ ^ m := by
    refine hT.congr' ?_ EventuallyEq.rfl
    filter_upwards [Ioo_mem_nhds hα hβ] with x hx
    rw [hh, indicator_of_mem (Ioo_subset_Ioc_self hx)]
  obtain ⟨K, hK, hb⟩ := exists_forall_norm_sub_le hGh hTh
  have hk : Continuous fun x : ℝ => Real.exp (-x ^ 2) := by fun_prop
  have hint : ∀ j, Integrable fun x : ℝ => Real.exp (-x ^ 2) • ((x : ℂ) ^ j * p j) := by
    intro j
    refine ((integrable_pow_mul_exp j).ofReal (𝕜 := ℂ)).mul_const (p j) |>.congr ?_
    exact Eventually.of_forall fun x => by simp; ring
  have habs : Integrable fun x : ℝ => ‖x‖ ^ m * |Real.exp (-x ^ 2)| := by
    refine (integrable_pow_mul_exp m).norm.congr (Eventually.of_forall fun x => ?_)
    simp [norm_mul]
  refine ⟨K * ∫ x : ℝ, ‖x‖ ^ m * |Real.exp (-x ^ 2)|,
    mul_nonneg hK (integral_nonneg fun x => by positivity), fun t ht => ?_⟩
  have key := WatsonLemma.norm_integral_dilate_sub_le (V := ℝ) (E := ℂ) volume
    (k := fun x => Real.exp (-x ^ 2)) (h := h) (p := fun j x => (x : ℂ) ^ j * p j) (m := m) (K := K)
    ((aestronglyMeasurable_indicator_iff measurableSet_Ioc).2
      ((hg.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc))
    (fun j _ t _ x => by simp [mul_pow, mul_assoc]) (fun j _ => by fun_prop) (fun j _ => hint j)
    hk.aestronglyMeasurable habs hb ht
  have e1 : ∫ x : ℝ, Real.exp (-(t • x) ^ 2) • h x
      = ∫ x in α..β, cexp (-(t : ℂ) ^ 2 * x ^ 2) * g x := by
    rw [intervalIntegral.integral_of_le (hα.trans hβ).le, ← integral_indicator measurableSet_Ioc]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    by_cases hx : x ∈ Ioc α β
    · simp only [hh, indicator_of_mem hx, real_smul, smul_eq_mul]
      push_cast; congr 2; ring
    · simp only [hh, indicator_of_notMem hx, smul_zero]
  have e2 : ∀ j, ∫ x : ℝ, Real.exp (-x ^ 2) • ((x : ℂ) ^ j * p j) = (moment j : ℂ) * p j := by
    intro j
    rw [moment, ← integral_complex_ofReal, ← integral_mul_const]
    exact integral_congr_ae (Eventually.of_forall fun x => by simp; ring)
  simp only [Module.finrank_self, e2] at key
  rw [e1] at key
  exact key.trans_eq (by ring)

end GaussianSaddle
