/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.LineAnalytic
import QOU.Transcendental.MathlibExt.SeparatedContour.ResidueSum

/-!
# The state integral is analytic in all its parameters

This includes `b² > 0` rational, where infinitely many pairs of left poles collide.

Archimedean step: T3 `analyticAt_stateIntegral`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι]

/-- **The state integral is analytic** wherever it converges and the two families of poles are disjoint. -/
theorem analyticAt_stateIntegral {b z : ℂ × ℂ × ℂ → ℂ} {A B : ι → ℂ × ℂ × ℂ → ℂ} {y₀ : ℂ × ℂ × ℂ}
    (hb0 : 0 < (b y₀).re) (hb : AnalyticAt ℂ b y₀) (hz : AnalyticAt ℂ z y₀) (hA : ∀ i, AnalyticAt ℂ (A i) y₀)
    (hB : ∀ i, AnalyticAt ℂ (B i) y₀) (h0 : (z y₀).re < 0) (h1 : (∑ j, B j y₀ - ∑ i, A i y₀).re < (z y₀).re)
    (hd : ∀ w ∈ leftPoles (b y₀) (fun i => B i y₀), w ∉ rightPoles (b y₀) fun i => A i y₀) :
    AnalyticAt ℂ (fun y => stateIntegral (b y) (z y) (fun i => A i y) (fun i => B i y)) y₀ := by
  classical
  have hbn := ne_zero_of_re_pos hb0
  obtain ⟨x, -, hx⟩ := exists_offset (b y₀) (fun i => A i y₀) (fun i => B i y₀) 0
  have hre : ∀ {f : ℂ × ℂ × ℂ → ℂ}, AnalyticAt ℂ f y₀ → ContinuousAt (fun y => (f y).re) y₀ := fun h =>
    continuous_re.continuousAt.comp h.continuousAt
  have hpole : ∀ p, AnalyticAt ℂ (fun y => leftPole (b y) (fun i => B i y) p) y₀ := fun p => by
    unfold leftPole
    exact ((hB p.1).add ((analyticAt_const.mul (hb.inv hbn)).add (analyticAt_const.mul hb))).neg
  -- finitely many indices matter
  obtain ⟨K, hK⟩ := cone_bound hb0 (-x + ∑ i, |(B i y₀).re| + 1)
  set W₀ : Finset (ι × ℕ × ℕ) := Finset.univ ×ˢ Finset.range K ×ˢ Finset.range K
  have hBn : ∀ᶠ y in 𝓝 y₀, ∀ i, (B i y₀).re - 1 < (B i y).re :=
    eventually_all.2 fun i => (hre (hB i)).eventually (lt_mem_nhds (by linarith))
  have hW₀ : ∀ᶠ y in 𝓝 y₀, 0 < (b y).re ∧ ∀ p, x ≤ (leftPole (b y) (fun i => B i y) p).re → p ∈ W₀ := by
    filter_upwards [hb.continuousAt.eventually hK, hBn] with y hK hBn
    refine ⟨hK.1, fun p hp => ?_⟩
    have h1 := Finset.single_le_sum (f := fun i => |(B i y₀).re|) (fun j _ => abs_nonneg _) (Finset.mem_univ p.1)
    have h2 := neg_abs_le (B p.1 y₀).re
    have h3 := hBn p.1
    simp only [leftPole, neg_re, add_re (B p.1 y), re_cone] at hp h1
    obtain ⟨u, v⟩ := hK.2 p.2.1 p.2.2 (by linarith)
    simp [W₀, u, v]
  have hne : ∀ p, (leftPole (b y₀) (fun i => B i y₀) p).re ≠ x := fun p => hx.2 _ (mem_leftPoles.2 ⟨p, rfl⟩)
  set W := W₀.filter fun p => x < (leftPole (b y₀) (fun i => B i y₀) p).re with hW
  have hside : ∀ᶠ y in 𝓝 y₀, ∀ p ∈ W₀, ((leftPole (b y) (fun i => B i y) p).re ≠ x) ∧
      (x < (leftPole (b y) (fun i => B i y) p).re ↔ p ∈ W) := by
    refine (Finset.eventually_all _).2 fun p hp => ?_
    rcases lt_or_gt_of_ne (hne p) with h | h
    · filter_upwards [(hre (hpole p)).eventually (gt_mem_nhds h)] with y hy
      refine ⟨hy.ne, fun h' => absurd h' (not_lt.2 hy.le), fun h' => absurd (Finset.mem_filter.1 h').2 (not_lt.2 h.le)⟩
    · filter_upwards [(hre (hpole p)).eventually (lt_mem_nhds h)] with y hy
      exact ⟨hy.ne', fun _ => Finset.mem_filter.2 ⟨hp, h⟩, fun _ => hy⟩
  have hoff : ∀ᶠ y in 𝓝 y₀, 0 < (b y).re ∧ Offset (b y) (fun i => A i y) (fun i => B i y) x := by
    have hr : ∀ᶠ y in 𝓝 y₀, ∀ i, x + (A i y).re < (b y + (b y)⁻¹).re := eventually_all.2 fun i =>
      ContinuousAt.eventually_lt (continuousAt_const.add (hre (hA i))) (hre (hb.add (hb.inv hbn))) (hx.1 i)
    filter_upwards [hW₀, hside, hr] with y h1 h2 h3
    refine ⟨h1.1, h3, fun w hw h => ?_⟩
    obtain ⟨p, rfl⟩ := mem_leftPoles.1 hw
    exact (h2 p (h1.2 p h.ge)).1 h
  -- the state integral near `y₀`
  have hz0 : ∀ᶠ y in 𝓝 y₀, (z y).re < 0 := (hre hz).eventually (gt_mem_nhds h0)
  have hdz : ∀ᶠ y in 𝓝 y₀, (∑ j, B j y - ∑ i, A i y).re < (z y).re :=
    ContinuousAt.eventually_lt (hre ((Finset.analyticAt_fun_sum _ fun j _ => hB j).sub
      (Finset.analyticAt_fun_sum _ fun j _ => hA j))) (hre hz) h1
  have heq : ∀ᶠ y in 𝓝 y₀, stateIntegral (b y) (z y) (fun i => A i y) (fun i => B i y) =
      SeparatedContour.lineIntegral (integrand (b y) (z y) (fun i => A i y) (fun i => B i y)) x I +
      2 * Real.pi * I * ∑ u ∈ W.image fun p => leftPole (b y) (fun i => B i y) p,
        SeparatedContour.residue (integrand (b y) (z y) (fun i => A i y) (fun i => B i y)) u := by
    filter_upwards [hoff, hz0, hdz, hW₀, hside] with y h1 h2 h3 h4 h5
    rw [stateIntegral_eq h1.1 h2 h3 h1.2, SeparatedContour.separatedIntegral]
    congr 2
    refine finsum_mem_eq_sum_of_inter_support_eq _ (congrArg (· ∩ _) ?_)
    ext u
    simp only [side_I, mem_setOf_eq, Finset.coe_image, mem_image, Finset.mem_coe, sub_neg]
    constructor
    · rintro ⟨hu, hxu⟩
      obtain ⟨p, rfl⟩ := mem_leftPoles.1 hu
      exact ⟨p, (h5 p (h4.2 p hxu.le)).2.1 hxu, rfl⟩
    · rintro ⟨p, hp, rfl⟩
      exact ⟨mem_leftPoles.2 ⟨p, rfl⟩, (h5 p (Finset.mem_filter.1 hp).1).2.2 hp⟩
  refine AnalyticAt.congr ?_ (heq.mono fun _ h => h.symm)
  refine (analyticAt_lineIntegral hb0 hb hz hA hB h0 h1 hoff).add (analyticAt_const.mul ?_)
  refine SeparatedContour.analyticAt_sum_residue W (fun p _ => (hpole p).continuousAt) (fun p hp => ?_)
    (hoff.mono fun y h i _ => meromorphicAt_integrand h.1 _)
  set u₀ := leftPole (b y₀) (fun i => B i y₀) p
  have hu₀ : u₀ ∉ rightPoles (b y₀) fun i => A i y₀ := hd _ (mem_leftPoles.2 ⟨p, rfl⟩)
  have hr : ∀ᶠ q : (ℂ × ℂ × ℂ) × ℂ in 𝓝 (y₀, u₀), q.2 ∉ rightPoles (b q.1) fun i => A i q.1 := by
    have : ∀ᶠ q : (ℂ × ℂ × ℂ) × ℂ in 𝓝 (y₀, u₀), ∀ i, ¬ Pole (b q.1) (b q.1 + (b q.1)⁻¹ - (q.2 + A i q.1)) := by
      refine eventually_all.2 fun i => ?_
      have hbc : ContinuousAt (fun q : (ℂ × ℂ × ℂ) × ℂ => b q.1) (y₀, u₀) :=
        ContinuousAt.comp (g := b) (f := Prod.fst) hb.continuousAt continuousAt_fst
      have hAc : ContinuousAt (fun q : (ℂ × ℂ × ℂ) × ℂ => A i q.1) (y₀, u₀) :=
        ContinuousAt.comp (g := A i) (f := Prod.fst) (hA i).continuousAt continuousAt_fst
      have hc : ContinuousAt (fun q : (ℂ × ℂ × ℂ) × ℂ => (b q.1 + (b q.1)⁻¹ - (q.2 + A i q.1), b q.1)) (y₀, u₀) :=
        ((hbc.add (hbc.inv₀ hbn)).sub (continuousAt_snd.add hAc)).prodMk hbc
      exact hc.eventually (eventually_not_pole hb0 fun h => hu₀ ⟨i, h⟩)
    exact this.mono fun q hq ⟨i, h⟩ => hq i h
  -- a left pole near `u₀` has its index in `W`
  have hl : ∀ᶠ q : (ℂ × ℂ × ℂ) × ℂ in 𝓝 (y₀, u₀), x < q.2.re :=
    (continuous_re.comp continuous_snd).continuousAt.eventually (lt_mem_nhds (Finset.mem_filter.1 hp).2)
  have e1 : ∀ {P : ℂ × ℂ × ℂ → Prop}, (∀ᶠ y in 𝓝 y₀, P y) → ∀ᶠ q : (ℂ × ℂ × ℂ) × ℂ in 𝓝 (y₀, u₀), P q.1 := fun h =>
    (continuousAt_fst (p := (y₀, u₀))).eventually h
  filter_upwards [hr, hl, e1 hW₀, e1 hside, e1 hb.eventually_analyticAt, e1 hz.eventually_analyticAt,
    e1 (eventually_all.2 fun i => (hA i).eventually_analyticAt), e1 (eventually_all.2 fun i => (hB i).eventually_analyticAt)]
    with q h1 h2 h3 h4 h5 h6 h7 h8 hq
  refine analyticAt_integrand (b := fun p : (ℂ × ℂ × ℂ) × ℂ => b p.1) (z := fun p => z p.1) (A := fun i p => A i p.1)
      (B := fun i p => B i p.1) (w := fun p => p.2) (y₀ := q) h3.1 (h5.comp_of_eq analyticAt_fst rfl)
      (h6.comp_of_eq analyticAt_fst rfl) analyticAt_snd (fun i => (h7 i).comp_of_eq analyticAt_fst rfl)
      (fun i => (h8 i).comp_of_eq analyticAt_fst rfl) (fun h => ?_) h1
  obtain ⟨p', hp'⟩ := mem_leftPoles.1 h
  refine hq p' ?_ hp'.symm
  have h2' : x < (leftPole (b q.1) (fun i => B i q.1) p').re := hp' ▸ h2
  exact (h4 p' (h3.2 p' h2'.le)).2.1 h2'

end Complex.Faddeev
