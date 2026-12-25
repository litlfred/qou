/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineAnalytic.LineIntegralAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `convex_diff_countable`

The state integral is analytic in all parameters.

Archimedean step: T3 `convex_diff_countable`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι]

/-- a convex open set of the plane stays connected after removing a countable set -/
theorem convex_diff_countable {U C : Set ℂ} (hU : IsOpen U) (hc : Convex ℝ U) (hC : C.Countable) : IsPreconnected (U \ C) := by
  refine isPreconnected_of_forall_pair fun a ha b hb => ?_
  rcases eq_or_ne a b with rfl | hab
  · exact ⟨{a}, by simpa using ha, rfl, rfl, isPreconnected_singleton⟩
  have hba : b - a ≠ 0 := sub_ne_zero.2 hab.symm
  let m : ℝ → ℂ := fun t => a + (1 / 2 + t * I) * (b - a)
  have hm : ∀ᶠ t : ℝ in 𝓝 0, m t ∈ U := by
    have hcm : ContinuousAt m 0 := by fun_prop
    refine hcm.eventually (hU.mem_nhds ?_)
    have := hc ha.1 hb.1 (by norm_num : (0:ℝ) ≤ 1 / 2) (by norm_num : (0:ℝ) ≤ 1 / 2) (by norm_num)
    convert this using 1; simp [m]; ring
  let f : ℂ → ℝ := fun c => ((c - a) / (b - a)).im / (2 * ((c - a) / (b - a)).re)
  let g : ℂ → ℝ := fun c => ((c - b) / (a - b)).im / (2 * ((c - b) / (a - b)).re)
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 hm
  obtain ⟨t, ht1, ht2⟩ : ∃ t : ℝ, t ∈ Ioo (-ε) ε ∧ t ∉ f '' C ∪ (fun c => -g c) '' C := by
    by_contra hcon
    push_neg at hcon
    have h1 : (Ioo (-ε) ε).Countable := ((hC.image f).union (hC.image _)).mono hcon
    exact (Cardinal.Real.Ioo_countable_iff.1 h1).not_gt (by linarith)
  have hmU : m t ∈ U := hball (by rw [Real.dist_eq, sub_zero]; exact abs_lt.2 ht1)
  have hab' : a - b ≠ 0 := sub_ne_zero.2 hab
  refine ⟨segment ℝ a (m t) ∪ segment ℝ (m t) b, ?_, Or.inl (left_mem_segment _ _ _), Or.inr (right_mem_segment _ _ _), ?_⟩
  · rintro x hx
    refine ⟨?_, fun hxC => ?_⟩
    · rcases hx with hx | hx
      · exact hc.segment_subset ha.1 hmU hx
      · exact hc.segment_subset hmU hb.1 hx
    · rcases hx with hx | hx
      · rw [segment_eq_image'] at hx
        obtain ⟨s, -, rfl⟩ := hx
        simp only at hxC
        have e1 : (a + s • (m t - a) - a) / (b - a) = s * (1 / 2 + t * I) := by simp only [m, real_smul]; field_simp; ring
        have hs : s ≠ 0 := by rintro rfl; simp at hxC; exact ha.2 hxC
        refine ht2 (Or.inl ⟨_, hxC, ?_⟩)
        simp only [f, e1]
        rw [im_ofReal_mul, re_ofReal_mul]; simp; field_simp
      · rw [segment_symm, segment_eq_image'] at hx
        obtain ⟨s, -, rfl⟩ := hx
        simp only at hxC
        have e1 : (b + s • (m t - b) - b) / (a - b) = s * (1 / 2 + (-t : ℝ) * I) := by
          simp only [m, real_smul]; push_cast; field_simp; ring
        have hs : s ≠ 0 := by rintro rfl; simp at hxC; exact hb.2 hxC
        refine ht2 (Or.inr ⟨_, hxC, ?_⟩)
        simp only [g, e1]
        rw [im_ofReal_mul, re_ofReal_mul]; simp; field_simp
  · exact (convex_segment _ _).isPreconnected.union (m t) (right_mem_segment _ _ _) (left_mem_segment _ _ _) (convex_segment _ _).isPreconnected

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
