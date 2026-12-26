import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull

/-!
# Moving curves off curves

For almost every vector `v`, the motion `x ↦ x + b x • v` carries the points of countably many given curves with `b x ≠ 0` off countably many
other curves.

Archimedean step: T3 exists_general_position
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Topology

/-- The vectors `v` that do not move the first curve off the second one have volume zero. -/
theorem volume_bad_vectors {b : (Fin 3 → ℝ) → ℝ} (hb : ContDiff ℝ 1 b) {c d : ℝ → Fin 3 → ℝ} (hc : ContDiff ℝ 1 c) (hd : ContDiff ℝ 1 d) :
    volume {v | ∃ x y, b (c x) ≠ 0 ∧ c x + b (c x) • v = d y} = 0 := by
  let f : ℝ × ℝ → Fin 3 → ℝ := fun z => (b (c z.1))⁻¹ • (d z.2 - c z.1)
  let s : Set (ℝ × ℝ) := {z | b (c z.1) ≠ 0}
  have hsub : {v | ∃ x y, b (c x) ≠ 0 ∧ c x + b (c x) • v = d y} ⊆ f '' s := by
    rintro v ⟨x, y, h0, e⟩
    refine ⟨(x, y), h0, ?_⟩
    show (b (c x))⁻¹ • (d y - c x) = v
    rw [← e, add_sub_cancel_left, inv_smul_smul₀ h0]
  have hf : ∀ z ∈ s, ContDiffAt ℝ 1 f z := fun z hz => by
    have h1 : ContDiff ℝ 1 fun z : ℝ × ℝ => c z.1 := hc.comp contDiff_fst
    exact ((hb.comp h1).contDiffAt.inv hz).smul ((hd.comp contDiff_snd).sub h1).contDiffAt
  have hdim : dimH (f '' s) < (3 : NNReal) := by
    refine lt_of_le_of_lt (dimH_image_le_of_locally_lipschitzOn fun z hz => ?_) ((dimH_mono (subset_univ s)).trans_lt ?_)
    · obtain ⟨K, t, ht, hK⟩ := (hf z hz).exists_lipschitzOnWith
      exact ⟨K, t, mem_nhdsWithin_of_mem_nhds ht, hK⟩
    · rw [Real.dimH_univ_eq_finrank]; simp; norm_num
  refine measure_mono_null hsub ?_
  have := measure_zero_of_dimH_lt (μ := volume) (d := 3) ?_ hdim
  · exact this
  · have e := hausdorffMeasure_pi_real (ι := Fin 3)
    rw [Fintype.card_fin] at e
    rw [← e]
    exact_mod_cast Measure.AbsolutelyContinuous.rfl

/-- **A small vector that moves the curves `c i` off the curves `d k`.** -/
theorem exists_general_position {b : (Fin 3 → ℝ) → ℝ} (hb : ContDiff ℝ 1 b) {ι κ : Type*} [Countable ι] [Countable κ] {c : ι → ℝ → Fin 3 → ℝ}
    {d : κ → ℝ → Fin 3 → ℝ} (hc : ∀ i, ContDiff ℝ 1 (c i)) (hd : ∀ k, ContDiff ℝ 1 (d k)) {ε : ℝ} (hε : 0 < ε) :
    ∃ v : Fin 3 → ℝ, ‖v‖ < ε ∧ ∀ i k x y, b (c i x) ≠ 0 → c i x + b (c i x) • v ≠ d k y := by
  have h0 : volume (⋃ (i) (k), {v | ∃ x y, b (c i x) ≠ 0 ∧ c i x + b (c i x) • v = d k y}) = 0 :=
    measure_iUnion_null fun i => measure_iUnion_null fun k => volume_bad_vectors hb (hc i) (hd k)
  have h1 : ¬ ball (0 : Fin 3 → ℝ) ε ⊆ ⋃ (i) (k), {v | ∃ x y, b (c i x) ≠ 0 ∧ c i x + b (c i x) • v = d k y} := fun h =>
    (measure_ball_pos volume (0 : Fin 3 → ℝ) hε).ne' (measure_mono_null h h0)
  obtain ⟨v, hv, hn⟩ := not_subset.1 h1
  refine ⟨v, by simpa using hv, fun i k x y hx e => hn ?_⟩
  simp only [mem_iUnion]
  exact ⟨i, k, x, y, hx, e⟩

end QOU.HyperbolicVolume.Neumann
