import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.Analysis.Complex.Basic

/-!
# A direction that avoids countably many curves of directions

Archimedean step: T1 exists_avoid_directions
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set Module

/-- **A generic vector is not annihilated** by any of the linear forms on countably many curves of forms. The forms are differentiable up to
their signs. -/
theorem exists_avoid_directions {ι : Type*} [Countable ι] {r : ι → ℝ → Fin 2 → ℂ} (h0 : ∀ i x, r i x ≠ 0)
    (hr : ∀ i x, ∃ ρ : ℝ → Fin 2 → ℂ, (∀ᶠ y in 𝓝 x, ∀ k, ContDiffAt ℝ 1 (fun y => ρ y k) y) ∧ ∀ᶠ y in 𝓝 x, r i y = ρ y ∨ r i y = -ρ y) :
    ∃ a b : ℂ, a * star a + b * star b = 1 ∧ ∀ i x, r i x 0 * a + r i x 1 * b ≠ 0 := by
  -- the bad vectors near a point of a curve
  have h1 : ∀ i x, ∃ ε : ℝ, 0 < ε ∧ ∃ B : Set (ℂ × ℂ), dimH B ≤ 3 ∧ ∀ y ∈ Metric.ball x ε, ∀ l : ℂ, (l * -r i y 1, l * r i y 0) ∈ B := fun i x => by
    obtain ⟨ρ, a1, a2⟩ := hr i x
    obtain ⟨ε, hε, h2⟩ := Metric.eventually_nhds_iff_ball.1 (a1.and a2)
    let f : ℝ × ℂ → ℂ × ℂ := fun z => (z.2 * -ρ z.1 1, z.2 * ρ z.1 0)
    have hf : ContDiffOn ℝ 1 f (Metric.ball x ε ×ˢ univ) := fun z hz => by
      have h3 : ∀ k, ContDiffAt ℝ 1 (fun z : ℝ × ℂ => ρ z.1 k) z := fun k =>
        ContDiffAt.comp (g := fun y => ρ y k) z ((h2 z.1 hz.1).1 k) contDiffAt_fst
      exact ((contDiffAt_snd.mul (h3 1).neg).prodMk (contDiffAt_snd.mul (h3 0))).contDiffWithinAt
    refine ⟨ε, hε, f '' (Metric.ball x ε ×ˢ univ), ?_, fun y hy l => ?_⟩
    · refine (hf.dimH_image_le ((convex_ball x ε).prod convex_univ) Subset.rfl).trans ((dimH_mono (subset_univ _)).trans ?_)
      rw [Real.dimH_univ_eq_finrank, finrank_prod, Complex.finrank_real_complex, finrank_self]; norm_num
    · rcases (h2 y hy).2 with e | e
      · exact ⟨(y, l), ⟨hy, mem_univ _⟩, by simp only [f, e]⟩
      · exact ⟨(y, -l), ⟨hy, mem_univ _⟩, by simp only [f, e, Pi.neg_apply, neg_mul, mul_neg, neg_neg]⟩
  choose ε hε B hB hBm using h1
  have h2 : ∀ i, ∃ t : Set ℝ, t.Countable ∧ ⋃ x ∈ t, Metric.ball x (ε i x) = univ := fun i =>
    TopologicalSpace.countable_cover_nhds fun x => Metric.ball_mem_nhds x (hε i x)
  choose t ht1 ht2 using h2
  have h3 : dimH (⋃ i, ⋃ x ∈ t i, B i x) ≤ 3 := by
    rw [dimH_iUnion]
    refine iSup_le fun i => ?_
    rw [dimH_bUnion (ht1 i)]
    exact iSup₂_le fun x _ => hB i x
  have h4 : Dense (⋃ i, ⋃ x ∈ t i, B i x)ᶜ := dense_compl_of_dimH_lt_finrank (h3.trans_lt (by
    rw [finrank_prod, Complex.finrank_real_complex]; norm_num))
  obtain ⟨⟨a, b⟩, h5, h6⟩ := h4.exists_mem_open (isOpen_compl_singleton (x := (0 : ℂ × ℂ))) ⟨(1, 0), by simp⟩
  have h7 : 0 < ‖a‖ ^ 2 + ‖b‖ ^ 2 := by
    rcases eq_or_ne a 0 with rfl | ha
    · have hb : b ≠ 0 := fun hb => h6 (by simp [hb])
      have := norm_pos_iff.2 hb; positivity
    · have := norm_pos_iff.2 ha; positivity
  let N := √(‖a‖ ^ 2 + ‖b‖ ^ 2)
  have hN : 0 < N := Real.sqrt_pos.2 h7
  have hN' : (N : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hN.ne'
  refine ⟨a / N, b / N, ?_, fun i x hx => ?_⟩
  · have e1 : (N : ℂ) ^ 2 = a * star a + b * star b := by
      rw [Complex.star_def, Complex.mul_conj', Complex.mul_conj']
      exact_mod_cast Real.sq_sqrt h7.le
    have e2 : star (N : ℂ) = N := Complex.conj_ofReal N
    rw [star_div₀, star_div₀, e2]
    field_simp
    rw [← e1]
  · have hx' : r i x 0 * a + r i x 1 * b = 0 := by
      have := congrArg (· * (N : ℂ)) hx
      simp only [zero_mul] at this
      rw [← this]; field_simp
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 ((ht2 i).symm ▸ mem_univ x : x ∈ ⋃ x ∈ t i, Metric.ball x (ε i x))
    refine h5 (mem_iUnion.2 ⟨i, mem_iUnion₂.2 ⟨z, hz, ?_⟩⟩)
    by_cases h8 : r i x 0 = 0
    · have h9 : r i x 1 ≠ 0 := fun h9 => h0 i x (by funext k; fin_cases k <;> [exact h8; exact h9])
      have hb : b = 0 := by rw [h8, zero_mul, zero_add] at hx'; exact (mul_eq_zero.1 hx').resolve_left h9
      have := hBm i z x hxz (-(a / r i x 1))
      rw [h8, mul_zero, neg_mul_neg, div_mul_cancel₀ _ h9] at this
      rwa [hb]
    · have := hBm i z x hxz (b / r i x 0)
      rw [div_mul_cancel₀ _ h8] at this
      rwa [show a = b / r i x 0 * -r i x 1 by field_simp; linear_combination hx']

end QOU.HyperbolicVolume.Neumann
