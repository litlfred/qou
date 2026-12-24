/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.ArcSeries
import QOU.Transcendental.MathlibExt.FaddeevContour.ContinuedRegular

/-!
# Off resonance

`NonResonant b z A B` says that none of `B_i − B_j` (`i ≠ j`), `A_i − B_j`, `z`, `z − (ΣB − ΣA)` lies in `ℤ b⁻¹ + ℤ b`.
Then the continued state integral and the sum of products of series are analytic along any analytic path.
Along such a path in a convex open set, the resonant points are countable as soon as one point is not resonant.

Archimedean step: T3 `analyticAt_doubleSum_path`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension stateIntegral

open QCalculus.ContiguityDescent

variable {ι : Type*} [Fintype ι]

/-- No parameter difference is a lattice point. -/
structure NonResonant (b z : ℂ) (A B : ι → ℂ) : Prop where
  generic : Generic b B
  apart : ∀ i j, ∀ k l : ℤ, A i - B j ≠ k * b⁻¹ + l * b
  arg : ∀ k l : ℤ, z ≠ k * b⁻¹ + l * b
  arg' : ∀ k l : ℤ, z - (∑ j, B j - ∑ i, A i) ≠ k * b⁻¹ + l * b

/-- The domain of convergence. -/
structure Conv (b z : ℂ) (A B : ι → ℂ) : Prop where
  re_pos : 0 < b.re
  im_pos : 0 < b.im
  dual : 0 < (z * b⁻¹).im
  main : 0 < ((z - (∑ j, B j - ∑ i, A i)) * b).im

theorem norm_expMul_lt_one {c w : ℂ} (h : 0 < (w * c).im) : ‖expMul c w‖ < 1 := by
  rw [show expMul c w = exp (2 * Real.pi * I * (w * c)) by unfold expMul; congr 1; ring, norm_exp_two_pi_I_mul,
    Real.exp_lt_one_iff]
  have := mul_pos Real.pi_pos h
  linarith

theorem NonResonant.clear {b z : ℂ} {A B : ι → ℂ} (hb : b ≠ 0) (h : NonResonant b z A B) (K : ℕ) : Clear K b z A B := by
  have hc := inv_ne_zero hb
  intro k _ N _
  refine ⟨?_, ?_, ?_⟩
  · simp only [denominator, if_true]
    intro h0
    obtain ⟨n, hn⟩ := (expMul_eq_one_iff hc).1 (sub_eq_zero.1 h0).symm
    refine h.arg k (-n) ?_
    rw [inv_inv] at hn; push_cast; linear_combination -hn
  · simp only [denominator, one_ne_zero, if_false]
    intro h0
    have e : ∀ C : ι → ℂ, (cycle b C).coeff (Fintype.card ι) = (∏ _i : ι, (-1 : ℂ)) * expMul b⁻¹ (∑ i, C i) := fun C => by
      rw [cycle, linProd_coeff_card, show expMul b⁻¹ (∑ i, C i) = ∏ i, expMul b⁻¹ (C i) by
        unfold expMul; rw [← exp_sum, Finset.sum_mul], ← Finset.prod_mul_distrib]
      exact Finset.prod_congr rfl fun i _ => by ring
    rw [e, e, sum_raise] at h0
    have hne : (∏ _i : ι, (-1 : ℂ)) ≠ 0 := Finset.prod_ne_zero_iff.2 fun _ _ => by norm_num
    have h1 : expMul b⁻¹ (-(z - k * b⁻¹)) * expMul b⁻¹ (∑ i, B i) =
        expMul b⁻¹ (∑ i, A i + Fintype.card ι * N * b⁻¹) := mul_left_cancel₀ hne (by linear_combination h0)
    have h2 : expMul b⁻¹ (-(z - k * b⁻¹) + ∑ i, B i - (∑ i, A i + Fintype.card ι * N * b⁻¹)) = 1 := by
      rw [sub_eq_add_neg, expMul_add_right, expMul_add_right, h1, ← expMul_add_right, add_neg_cancel]
      simp [expMul]
    obtain ⟨n, hn⟩ := (expMul_eq_one_iff hc).1 h2
    refine h.arg' (k - Fintype.card ι * N) (-n) ?_
    rw [inv_inv] at hn; push_cast; linear_combination -hn
  · rintro i j ⟨m, n, hp⟩
    refine h.apart i j (1 + m - N) (n + 1) ?_
    simp only [raise] at hp; push_cast; linear_combination -hp

theorem NonResonant.not_right {b z : ℂ} {A B : ι → ℂ} (h : NonResonant b z A B) (i j : ι) :
    ¬ Pole b (b + b⁻¹ - (A i - B j)) := by
  rintro ⟨m, n, hp⟩
  exact h.apart i j (1 + m) (n + 1) (by push_cast; linear_combination -hp)

section Path

variable {b z : ℂ → ℂ} {A B : ι → ℂ → ℂ} {x₀ : ℂ}

theorem analyticAt_continued_path (hb0 : 0 < (b x₀).re) (hb : AnalyticAt ℂ b x₀) (hz : AnalyticAt ℂ z x₀)
    (hA : ∀ i, AnalyticAt ℂ (A i) x₀) (hB : ∀ i, AnalyticAt ℂ (B i) x₀)
    (h : NonResonant (b x₀) (z x₀) (fun i => A i x₀) fun i => B i x₀) :
    AnalyticAt ℂ (fun x => continued (b x) (z x) (fun i => A i x) fun i => B i x) x₀ := by
  have fst : ∀ {f : ℂ → ℂ}, AnalyticAt ℂ f x₀ → AnalyticAt ℂ (fun y : ℂ × ℂ × ℂ => f y.1) (x₀, 0, 0) := fun hf =>
    AnalyticAt.comp' (f := fun y : ℂ × ℂ × ℂ => y.1) hf analyticAt_fst
  have := analyticAt_continued (b := fun y => b y.1) (z := fun y => z y.1) (A := fun i y => A i y.1) (B := fun i y => B i y.1)
    (y₀ := (x₀, 0, 0)) hb0 (fst hb) (fst hz) (fun i => fst (hA i)) (fun i => fst (hB i))
    fun K => h.clear (ne_zero_of_re_pos hb0) K
  exact AnalyticAt.comp' (g := fun y : ℂ × ℂ × ℂ => continued (b y.1) (z y.1) (fun i => A i y.1) fun i => B i y.1)
    (f := fun x : ℂ => (x, (0 : ℂ), (0 : ℂ))) this (by fun_prop)

theorem analyticAt_expMul_path {c w : ℂ → ℂ} (hc : AnalyticAt ℂ c x₀) (hw : AnalyticAt ℂ w x₀) :
    AnalyticAt ℂ (fun x => expMul (c x) (w x)) x₀ := by
  unfold expMul; exact AnalyticAt.comp (g := exp) analyticAt_cexp (hw.mul (analyticAt_const.mul hc))

theorem analyticAt_resFactor_path [DecidableEq ι] (hb0 : 0 < (b x₀).re) (hb : AnalyticAt ℂ b x₀)
    (hA : ∀ i, AnalyticAt ℂ (A i) x₀) (hB : ∀ i, AnalyticAt ℂ (B i) x₀)
    (h : NonResonant (b x₀) (z x₀) (fun i => A i x₀) fun i => B i x₀) (j : ι) :
    AnalyticAt ℂ (fun x => resFactor (b x) (fun i => A i x) (fun i => B i x) j) x₀ := by
  have hbn := ne_zero_of_re_pos hb0
  have ext : ∀ {w : ℂ → ℂ}, AnalyticAt ℂ w x₀ → ¬ Pole (b x₀) (w x₀) → AnalyticAt ℂ (fun x => extension (b x) (w x)) x₀ :=
    fun {w} hw hp => AnalyticAt.comp' (g := fun p : ℂ × ℂ => extension p.2 p.1) (f := fun x => (w x, b x))
      (analyticAt_extension' hb0 hp) (hw.prod hb)
  refine (((ext hb (not_pole_of_re_pos hb0 hb0)).mul ((analyticAt_const.mul hb).neg.inv
    (neg_ne_zero.2 (mul_ne_zero two_pi_I_ne_zero hbn)))).mul (Finset.analyticAt_fun_prod _ fun i hi =>
      ext ((hB i).sub (hB j)) (h.generic.not_pole (Finset.ne_of_mem_erase hi)))).mul
    (Finset.analyticAt_fun_prod _ fun i _ => ?_)
  exact AnalyticAt.comp' (g := fun p : ℂ × ℂ => recip p.2 p.1) (f := fun x => (A i x - B j x, b x))
    (analyticAt_recip hb0 (h.not_right i j)) (((hA i).sub (hB j)).prod hb)

/-- **Analyticity of the sum of products of series** along a path. -/
theorem analyticAt_doubleSum_path [DecidableEq ι] (hb : AnalyticAt ℂ b x₀) (hz : AnalyticAt ℂ z x₀)
    (hA : ∀ i, AnalyticAt ℂ (A i) x₀) (hB : ∀ i, AnalyticAt ℂ (B i) x₀)
    (hc : Conv (b x₀) (z x₀) (fun i => A i x₀) fun i => B i x₀)
    (h : NonResonant (b x₀) (z x₀) (fun i => A i x₀) fun i => B i x₀) :
    AnalyticAt ℂ (fun x => doubleSum (b x) (z x) (fun i => A i x) fun i => B i x) x₀ := by
  have hbn := ne_zero_of_re_pos hc.re_pos
  have hbi := hb.inv hbn
  refine Finset.analyticAt_fun_sum _ fun j _ => ?_
  refine ((analyticAt_resFactor_path hc.re_pos hb hA hB h j).mul
    (AnalyticAt.comp (g := exp) analyticAt_cexp ((analyticAt_const.mul hz).mul (hB j)))).mul (AnalyticAt.mul ?_ ?_)
  · exact QHyp.analyticAt_hyp (fun i => analyticAt_expMul_path hbi ((hB j).neg.add (hA i)))
      (fun i => analyticAt_expMul_path hbi ((hB j).neg.add (hB i))) ((analyticAt_expMul_path hbi hbi).inv (expMul_ne_zero _ _))
      (analyticAt_expMul_path hbi hz) (norm_expMul_inv_self hc.re_pos hc.im_pos) (norm_expMul_lt_one hc.dual)
      fun i s => h.generic.denominator_ne hbn (Or.inr rfl) i j s
  · exact QHyp.analyticAt_hyp (fun i => (analyticAt_expMul_path hb ((hB j).neg.add (hA i))).inv (expMul_ne_zero _ _))
      (fun i => (analyticAt_expMul_path hb ((hB j).neg.add (hB i))).inv (expMul_ne_zero _ _)) (analyticAt_expMul_path hb hb)
      (analyticAt_expMul_path hb (hz.sub ((Finset.analyticAt_fun_sum _ fun i _ => hB i).sub
        (Finset.analyticAt_fun_sum _ fun i _ => hA i)))) (norm_expMul_self_lt_one hc.re_pos hc.im_pos)
      (norm_expMul_lt_one hc.main) fun i s => h.generic.main_ne hbn i j s

/-- The zeros of a nonzero analytic function are countable. -/
theorem countable_zeros {C : Set ℂ} (hC : IsPreconnected C) {f : ℂ → ℂ} (hf : ∀ x ∈ C, AnalyticAt ℂ f x) {x₁ : ℂ}
    (h1 : x₁ ∈ C) (hne : f x₁ ≠ 0) : {x | x ∈ C ∧ f x = 0}.Countable := by
  have key : ∀ x ∈ {x | x ∈ C ∧ f x = 0}, ∃ V ∈ 𝓝 x, V ∩ {x | x ∈ C ∧ f x = 0} ⊆ {x} := by
    rintro x ⟨hx, -⟩
    rcases (hf x hx).eventually_eq_zero_or_eventually_ne_zero with h | h
    · exact absurd (AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero hf hC hx h h1) hne
    · rw [eventually_nhdsWithin_iff] at h
      refine ⟨_, h, ?_⟩
      rintro y ⟨hy, -, hy0⟩
      by_contra hyx
      exact hy hyx hy0
  choose! V hV hVs using key
  obtain ⟨t, htc, hts, hsub⟩ := (HereditarilyLindelof_LindelofSets {x | x ∈ C ∧ f x = 0}).elim_nhds_subcover V hV
  refine htc.mono fun y hy => ?_
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (hsub hy)
  rwa [hVs x (hts x hx) ⟨hyx, hy⟩]

/-- **Countably many resonant points** along a path. -/
theorem countable_resonant {C : Set ℂ} (hC : IsPreconnected C) (hb0 : ∀ x ∈ C, b x ≠ 0) (hb : ∀ x ∈ C, AnalyticAt ℂ b x)
    (hz : ∀ x ∈ C, AnalyticAt ℂ z x) (hA : ∀ x ∈ C, ∀ i, AnalyticAt ℂ (A i) x) (hB : ∀ x ∈ C, ∀ i, AnalyticAt ℂ (B i) x)
    {x₁ : ℂ} (h1 : x₁ ∈ C) (hn : NonResonant (b x₁) (z x₁) (fun i => A i x₁) fun i => B i x₁) :
    {x | x ∈ C ∧ ¬ NonResonant (b x) (z x) (fun i => A i x) fun i => B i x}.Countable := by
  have one : ∀ {f : ℂ → ℂ}, (∀ x ∈ C, AnalyticAt ℂ f x) → ∀ k l : ℤ, f x₁ ≠ k * (b x₁)⁻¹ + l * b x₁ →
      {x | x ∈ C ∧ f x - (k * (b x)⁻¹ + l * b x) = 0}.Countable := fun {f} hf k l h =>
    countable_zeros hC (fun x hx => (hf x hx).sub ((analyticAt_const.mul ((hb x hx).inv (hb0 x hx))).add
      (analyticAt_const.mul (hb x hx)))) h1 (sub_ne_zero.2 h)
  let S₁ : Set ℂ := ⋃ (i) (j) (k : ℤ) (l : ℤ) (_ : ¬ (i = j ∧ k = 0 ∧ l = 0)),
    {x | x ∈ C ∧ (B i x - B j x) - (k * (b x)⁻¹ + l * b x) = 0}
  let S₂ : Set ℂ := ⋃ (i) (j) (k : ℤ) (l : ℤ), {x | x ∈ C ∧ (A i x - B j x) - (k * (b x)⁻¹ + l * b x) = 0}
  let S₃ : Set ℂ := ⋃ (k : ℤ) (l : ℤ), {x | x ∈ C ∧ z x - (k * (b x)⁻¹ + l * b x) = 0}
  let S₄ : Set ℂ := ⋃ (k : ℤ) (l : ℤ), {x | x ∈ C ∧ (z x - (∑ j, B j x - ∑ i, A i x)) - (k * (b x)⁻¹ + l * b x) = 0}
  have c1 : S₁.Countable := countable_iUnion fun i => countable_iUnion fun j => countable_iUnion fun k => countable_iUnion fun l =>
    countable_iUnion fun h => one (fun x hx => (hB x hx i).sub (hB x hx j)) k l fun e => h (hn.generic i j k l e)
  have c2 : S₂.Countable := countable_iUnion fun i => countable_iUnion fun j => countable_iUnion fun k => countable_iUnion fun l =>
    one (fun x hx => (hA x hx i).sub (hB x hx j)) k l (hn.apart i j k l)
  have c3 : S₃.Countable := countable_iUnion fun k => countable_iUnion fun l => one hz k l (hn.arg k l)
  have c4 : S₄.Countable := countable_iUnion fun k => countable_iUnion fun l =>
    one (fun x hx => (hz x hx).sub ((Finset.analyticAt_fun_sum _ fun i _ => hB x hx i).sub
      (Finset.analyticAt_fun_sum _ fun i _ => hA x hx i))) k l (hn.arg' k l)
  refine (((c1.union c2).union c3).union c4).mono ?_
  rintro x ⟨hx, h⟩
  by_contra hc
  simp only [mem_union, not_or, S₁, S₂, S₃, S₄, mem_iUnion, not_exists, mem_setOf_eq, not_and, sub_eq_zero] at hc
  exact h ⟨fun i j k l e => by
    by_contra h'
    exact hc.1.1.1 i j k l (by tauto) hx e, fun i j k l => hc.1.1.2 i j k l hx, fun k l => hc.1.2 k l hx,
    fun k l => hc.2 k l hx⟩

end Path

end Complex.Faddeev
