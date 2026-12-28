/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import Mathlib.Topology.Order.IntermediateValue

/-!
# A continuous function on an interval that is locally injective is strictly monotone

Archimedean step: T1 `strict_of_locally_injective`
-/

set_option autoImplicit false

open Set Filter Topology

namespace MathlibExt.LocallyInjective

theorem strict_of_locally_injective {f : ℝ → ℝ} (hf : ContinuousOn f (Icc 0 1))
    (h : ∀ c ∈ Ico (0 : ℝ) 1, ∃ U ∈ 𝓝 c, InjOn f (U ∩ Ico 0 1)) :
    (StrictMonoOn f (Ico 0 1) ∧ f 0 < f 1) ∨ (StrictAntiOn f (Ico 0 1) ∧ f 1 < f 0) := by
  have inj : InjOn f (Ico 0 1) := by
    have key : ∀ a ∈ Ico (0 : ℝ) 1, ∀ b ∈ Ico (0 : ℝ) 1, a < b → f a ≠ f b :=
        fun a ha b hb hab e => by
      obtain ⟨c, hc, hext⟩ := exists_isLocalExtr_Ioo hab
        (hf.mono (Icc_subset_Icc ha.1 hb.2.le)) e
      obtain ⟨U, hU, hinj⟩ := h c ⟨ha.1.trans hc.1.le, hc.2.trans hb.2⟩
      have hW : ∀ᶠ x in 𝓝 c, x ∈ U ∧ x ∈ Ioo a b :=
          (eventually_mem_set.2 hU).and (Ioo_mem_nhds hc.1 hc.2)
      have main : ∀ {p : ℝ → Prop}, (∀ᶠ x in 𝓝 c, p x) →
          ∃ δ > 0, Icc (c - δ) (c + δ) ⊆ U ∩ Ico 0 1 ∧ p (c - δ) ∧ p (c + δ) := fun {p} hp => by
        obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 (hW.and hp)
        have hm : ∀ x ∈ Icc (c - ε / 2) (c + ε / 2), dist x c < ε := fun x hx => by
          rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hx.1, hx.2]
        refine ⟨ε / 2, by linarith, fun x hx => ?_, (hball (hm _ ⟨le_rfl, by linarith⟩)).2,
          (hball (hm _ ⟨by linarith, le_rfl⟩)).2⟩
        obtain ⟨⟨h1, h2⟩, -⟩ := hball (hm x hx)
        exact ⟨h1, ha.1.trans h2.1.le, h2.2.trans hb.2⟩
      have no : ∀ δ > 0, Icc (c - δ) (c + δ) ⊆ U ∩ Ico 0 1 →
          (f (c - δ) < f c ∧ f c < f (c + δ)) ∨ (f c < f (c - δ) ∧ f (c + δ) < f c) :=
              fun δ hδ hs => by
        have hc' : c ∈ Icc (c - δ) (c + δ) := ⟨by linarith, by linarith⟩
        have h1 : c - δ ∈ Icc (c - δ) (c + δ) := ⟨le_rfl, by linarith⟩
        have h2 : c + δ ∈ Icc (c - δ) (c + δ) := ⟨by linarith, le_rfl⟩
        rcases ContinuousOn.strictMonoOn_of_injOn_Icc' (by linarith)
          (hf.mono fun x hx => ⟨(hs hx).2.1, (hs hx).2.2.le⟩) (hinj.mono hs) with hm | hm
        · exact .inl ⟨hm h1 hc' (by linarith), hm hc' h2 (by linarith)⟩
        · exact .inr ⟨hm h1 hc' (by linarith), hm hc' h2 (by linarith)⟩
      rcases hext with hmin | hmax
      · obtain ⟨δ, hδ, hs, p1, p2⟩ := main hmin
        rcases no δ hδ hs with ⟨q1, q2⟩ | ⟨q1, q2⟩
        · exact absurd p1 (not_le.2 q1)
        · exact absurd p2 (not_le.2 q2)
      · obtain ⟨δ, hδ, hs, p1, p2⟩ := main hmax
        rcases no δ hδ hs with ⟨q1, q2⟩ | ⟨q1, q2⟩
        · exact absurd p2 (not_le.2 q2)
        · exact absurd p1 (not_le.2 q1)
    intro a ha b hb e
    rcases lt_trichotomy a b with h1 | h1 | h1
    · exact absurd e (key a ha b hb h1)
    · exact h1
    · exact absurd e.symm (key b hb a ha h1)
  have dir : ∀ c ∈ Ico (0 : ℝ) 1, StrictMonoOn f (Icc 0 c) ∨ StrictAntiOn f (Icc 0 c) := fun c hc =>
    ContinuousOn.strictMonoOn_of_injOn_Icc' hc.1 (hf.mono (Icc_subset_Icc le_rfl hc.2.le))
      (inj.mono (show Icc 0 c ⊆ Ico 0 1 from fun x hx => ⟨hx.1, hx.2.trans_lt hc.2⟩))
  have half : (1 / 2 : ℝ) ∈ Ico (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  have h01 : (0 : ℝ) < 1 / 2 := by norm_num
  have lim : Tendsto f (𝓝[Ico 0 1] 1) (𝓝 (f 1)) :=
    (hf 1 (right_mem_Icc.2 zero_le_one)).mono Ico_subset_Icc_self
  haveI : (𝓝[Ico (0 : ℝ) 1] 1).NeBot := by
    rw [nhdsWithin_Ico_eq_nhdsLT zero_lt_one]; infer_instance
  have near : ∀ᶠ x in 𝓝[Ico (0 : ℝ) 1] 1, x ∈ Ico (0 : ℝ) 1 ∧ 1 / 2 < x :=
    (eventually_mem_nhdsWithin).and (nhdsWithin_le_nhds (lt_mem_nhds (by norm_num)))
  rcases dir _ half with hm | hm
  · have mono : StrictMonoOn f (Ico 0 1) := fun x hx y hy hxy => by
      rcases dir (max y (1 / 2)) ⟨le_max_of_le_left hy.1, max_lt hy.2 half.2⟩ with h1 | h1
      · exact h1 ⟨hx.1, hxy.le.trans (le_max_left _ _)⟩ ⟨hy.1, le_max_left _ _⟩ hxy
      · exact absurd (h1 ⟨le_rfl, le_max_of_le_left hy.1⟩ ⟨h01.le, le_max_right _ _⟩ h01)
          (hm ⟨le_rfl, h01.le⟩ ⟨h01.le, le_rfl⟩ h01).le.not_gt
    refine .inl ⟨mono, (mono ⟨le_rfl, zero_lt_one⟩ half h01).trans_le (ge_of_tendsto lim ?_)⟩
    filter_upwards [near] with x hx using (mono half hx.1 hx.2).le
  · have anti : StrictAntiOn f (Ico 0 1) := fun x hx y hy hxy => by
      rcases dir (max y (1 / 2)) ⟨le_max_of_le_left hy.1, max_lt hy.2 half.2⟩ with h1 | h1
      · exact absurd (h1 ⟨le_rfl, le_max_of_le_left hy.1⟩ ⟨h01.le, le_max_right _ _⟩ h01)
          (hm ⟨le_rfl, h01.le⟩ ⟨h01.le, le_rfl⟩ h01).le.not_gt
      · exact h1 ⟨hx.1, hxy.le.trans (le_max_left _ _)⟩ ⟨hy.1, le_max_left _ _⟩ hxy
    refine .inr ⟨anti, (le_of_tendsto lim ?_).trans_lt (anti ⟨le_rfl, zero_lt_one⟩ half h01)⟩
    filter_upwards [near] with x hx using (anti half hx.1 hx.2).le

/-- Two functions with increments of the same sign near every point have total increments of the
same sign. -/
theorem mul_pos_of_locally {M N : ℝ → ℝ} (hM : ContinuousOn M (Icc 0 1))
    (hN : ContinuousOn N (Icc 0 1))
    (h : ∀ c ∈ Ico (0 : ℝ) 1, ∃ U ∈ 𝓝 c, ∀ x ∈ U ∩ Ico 0 1, ∀ y ∈ U ∩ Ico 0 1, x ≠ y →
      0 < (M x - M y) * (N x - N y)) : 0 < (M 1 - M 0) * (N 1 - N 0) := by
  have hM' := strict_of_locally_injective hM fun c hc => by
    obtain ⟨U, hU, h1⟩ := h c hc
    refine ⟨U, hU, fun x hx y hy e => ?_⟩
    by_contra hne
    have := h1 x hx y hy hne
    rw [e, sub_self, zero_mul] at this
    exact lt_irrefl _ this
  have hN' := strict_of_locally_injective hN fun c hc => by
    obtain ⟨U, hU, h1⟩ := h c hc
    refine ⟨U, hU, fun x hx y hy e => ?_⟩
    by_contra hne
    have := h1 x hx y hy hne
    rw [e, sub_self, mul_zero] at this
    exact lt_irrefl _ this
  obtain ⟨x, hx, h0, hp⟩ : ∃ x ∈ Ico (0 : ℝ) 1, 0 < x ∧ 0 < (M x - M 0) * (N x - N 0) := by
    obtain ⟨U, hU, h1⟩ := h 0 ⟨le_rfl, zero_lt_one⟩
    obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 hU
    have h2 : 0 < min (ε / 2) (1 / 2) := lt_min (by linarith) (by norm_num)
    have h3 : min (ε / 2) (1 / 2) ∈ Ico (0 : ℝ) 1 :=
      ⟨h2.le, (min_le_right _ _).trans_lt (by norm_num)⟩
    refine ⟨_, h3, h2, h1 _ ⟨hb ?_, h3⟩ 0 ⟨mem_of_mem_nhds hU, le_rfl, zero_lt_one⟩ h2.ne'⟩
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos h2]
    exact (min_le_left _ _).trans_lt (by linarith)
  have z : (0 : ℝ) ∈ Ico (0 : ℝ) 1 := ⟨le_rfl, zero_lt_one⟩
  rcases hM' with ⟨a, b⟩ | ⟨a, b⟩ <;> rcases hN' with ⟨a', b'⟩ | ⟨a', b'⟩
  · exact mul_pos (sub_pos.2 b) (sub_pos.2 b')
  · exact absurd hp (mul_neg_of_pos_of_neg (sub_pos.2 (a z hx h0)) (sub_neg.2 (a' z hx h0))).not_gt
  · exact absurd hp (mul_neg_of_neg_of_pos (sub_neg.2 (a z hx h0)) (sub_pos.2 (a' z hx h0))).not_gt
  · exact mul_pos_of_neg_of_neg (sub_neg.2 b) (sub_neg.2 b')

end MathlibExt.LocallyInjective
