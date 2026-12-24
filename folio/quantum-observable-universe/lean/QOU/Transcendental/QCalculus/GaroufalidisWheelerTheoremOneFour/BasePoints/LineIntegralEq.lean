/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BasePoints.Leave

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lineIntegral_eq`

Base points on which the state integral and the residue series agree.

Archimedean step: T3 `lineIntegral_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- **The state integral is the residue series**, for every direction of the line. -/
theorem lineIntegral_eq [Nonempty ι] {d : ℂ} {p : StateParam ι} (h : LineRegular d p) (hb : p ∉ planeUnion planeMap planeConst) : lineIntegral d p = -(2 * Real.pi * I * residueSum p) := by
  obtain ⟨x, τ⟩ := p
  have hτ : 0 < τ.im := h.im_pos
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at hτ
  have d1 : 0 < d.im := h.d1
  have d2 : 0 < (d / τ).im := h.d2
  have t1 : 0 < (τ - 1).im := by simpa using hτ
  have t2 : 0 < ((τ - 1) / τ).im := by
    rw [sub_div, div_self hτ0, sub_im, one_im, zero_sub, ← neg_im, ← neg_div]; exact dual_im hτ
  obtain ⟨c1, c2⟩ := basePoint_card (ι := ι)
  -- directions between `d` and `τ - 1`
  have hseg : ∀ d' ∈ segment ℝ d (τ - 1), 0 < d'.im ∧ 0 < (d' / τ).im := by
    rintro _ ⟨a, b, ha, hb, hab, rfl⟩
    have key : ∀ u v : ℝ, 0 < u → 0 < v → 0 < a * u + b * v := fun u v hu hv => by
      rcases ha.eq_or_lt with h0 | h0
      · rw [← h0] at hab ⊢; rw [show b = 1 by linarith]; simpa using hv
      · have := mul_pos h0 hu; have := mul_nonneg hb hv.le; linarith
    simp only [real_smul]
    constructor
    · rw [add_im, im_ofReal_mul, im_ofReal_mul]; exact key _ _ d1 t1
    · rw [show ((a : ℂ) * d + b * (τ - 1)) / τ = a * (d / τ) + b * ((τ - 1) / τ) by ring, add_im, im_ofReal_mul, im_ofReal_mul]
      exact key _ _ d2 t2
  have hall : ∀ᶠ y : LineParam ι in 𝓝 (basePoint ι τ), ∀ d' ∈ segment ℝ d (τ - 1), LineRegular d' ((y, τ) : StateParam ι) := by
    have hc : IsCompact (segment ℝ d (τ - 1)) := by
      rw [segment_eq_image]; exact isCompact_Icc.image (by fun_prop)
    refine hc.eventually_forall_of_forall_eventually fun d' hd' => ?_
    have h1 := (basePoint_reg (ι := ι) hτ (hseg d' hd').1 (hseg d' hd').2).eventually
    have h2 : ContinuousAt (fun q : LineParam ι × ℂ => ((q.2, (q.1, τ)) : ℂ × StateParam ι)) (basePoint ι τ, d') := by fun_prop
    exact h2.eventually h1
  have hlv : ∀ x : ℝ, latLevel τ (x * (1 + τ)) = 2 * x := fun x => by rw [latLevel_real_mul, latLevel_add, latLevel_one, latLevel_tau hτ.ne']; ring
  have hcl := continuous_latLevel τ
  have c3 : ∀ᶠ y : LineParam ι in 𝓝 (basePoint ι τ), 0 < y.1.im := by
    have : ContinuousAt (fun y : LineParam ι => y.1.im) (basePoint ι τ) := by fun_prop
    refine this.eventually (lt_mem_nhds ?_)
    simp only [basePoint]; rw [im_ofReal_mul]; simpa using hτ
  have c4 : ∀ᶠ y : LineParam ι in 𝓝 (basePoint ι τ), 0 < ((y.1 + ∑ i, (y.2.1 i - y.2.2 i)) / τ).im := by
    have : ContinuousAt (fun y : LineParam ι => ((y.1 + ∑ i, (y.2.1 i - y.2.2 i)) / τ).im) (basePoint ι τ) := by fun_prop
    refine this.eventually (lt_mem_nhds ?_)
    simp only; rw [basePoint_sum, show -((1 / 16 : ℝ) * (1 + τ)) / τ = (1 / 16 : ℝ) * (-1 / τ + (-1 : ℝ)) by push_cast; field_simp; ring, im_ofReal_mul, add_im, ofReal_im, add_zero]
    have := dual_im hτ; positivity
  have c5 : ∀ᶠ y : LineParam ι in 𝓝 (basePoint ι τ), ∀ i, 0 < latLevel τ (y.2.1 i) := eventually_all.2 fun i => by
    have : ContinuousAt (fun y : LineParam ι => latLevel τ (y.2.1 i)) (basePoint ι τ) := by fun_prop
    refine this.eventually (lt_mem_nhds ?_)
    simp only [basePoint]; rw [hlv]; norm_num
  have c6 : ∀ᶠ y : LineParam ι in 𝓝 (basePoint ι τ), ∀ i, 0 < latLevel τ (y.2.2 i) ∧ latLevel τ (y.2.2 i) < 1 := eventually_all.2 fun i => by
    have : ContinuousAt (fun y : LineParam ι => latLevel τ (y.2.2 i)) (basePoint ι τ) := by fun_prop
    refine this.eventually (Ioo_mem_nhds ?_ ?_)
    · simp only [basePoint]; rw [hlv]; linarith
    · simp only [basePoint]; rw [hlv]; linarith
  have hgood : ∀ᶠ y : LineParam ι in 𝓝 (basePoint ι τ), ((y, τ) : StateParam ι) ∉ planeUnion planeMap planeConst → lineIntegral d (y, τ) = -(2 * Real.pi * I * residueSum (y, τ)) := by
    filter_upwards [hall, c3, c4, c5, c6] with y h1 h2 h3 h4 h5 hyb
    rw [← lineIntegral_eq_lattice (p := (y, τ)) (h1 _ (right_mem_segment _ _ _)) hyb h2 h3 h4 h5]
    have hS : IsPreconnected ((fun d' : ℂ => ((0, d') : ℂ × ℂ)) '' segment ℝ d (τ - 1)) :=
      (convex_segment _ _).isPreconnected.image _ (by fun_prop)
    refine stateLine_const (p := (0, d)) (q := (0, τ - 1)) (Or.inr hτ.ne') hS ?_ ⟨d, left_mem_segment _ _ _, rfl⟩ ⟨_, right_mem_segment _ _ _, rfl⟩
    rintro _ ⟨d', hd', rfl⟩
    refine ⟨?_, fun h0 => ?_⟩
    · have h6 := h1 d' hd'
      exact adm_upper hτ h6.d1 h6.d2 (fun s => h6.off s) h6.z_pos h6.w_neg
    · have := (hseg d' hd').1; simp only at h0; rw [h0] at this; simp at this
  -- a point near the base point and off the hyperplanes
  obtain ⟨v, hv⟩ := exists_dir (Finset.univ : Finset (LinForm ι)) fun f _ => linForm_ne f
  obtain ⟨t₀, ht1, ht2, ht3⟩ : ∃ t₀ : ℂ, ((basePoint ι τ + t₀ • v, τ) : StateParam ι) ∉ planeUnion planeMap planeConst ∧
      (∀ᶠ y : LineParam ι in 𝓝 (basePoint ι τ + t₀ • v), ((y, τ) : StateParam ι) ∉ planeUnion planeMap planeConst → lineIntegral d (y, τ) = -(2 * Real.pi * I * residueSum (y, τ))) ∧
      LineRegular d ((basePoint ι τ + t₀ • v, τ) : StateParam ι) := by
    have h1 := leave (p := (basePoint ι τ, τ)) hτ inferInstance (v := v) fun k _ => hv _ (Finset.mem_univ _)
    have h0 : ContinuousAt (fun t : ℂ => basePoint ι τ + t • v) 0 := by fun_prop
    have h2 := h0.tendsto
    simp only [zero_smul, add_zero] at h2
    exact (h1.and (((h2.eventually hgood.eventually_nhds).and (h2.eventually (hall.mono fun y hy => hy d (left_mem_segment _ _ _)))).filter_mono
      nhdsWithin_le_nhds)).exists
  set y := basePoint ι τ + t₀ • v
  let X : ℂ → StateParam ι := fun t => (x + t • (y - x), τ)
  have hXa : ∀ t, AnalyticAt ℂ X t := fun t => (analyticAt_const.add (analyticAt_id.smul analyticAt_const)).prod analyticAt_const
  have hX0 : X 0 = (x, τ) := by simp [X]
  have hX1 : X 1 = (y, τ) := by simp [X]
  have hC : {t | X t ∈ planeUnion planeMap planeConst}.Countable := by
    have : {t | X t ∈ planeUnion planeMap planeConst} = ⋃ k : PlaneIdx ι, {t | planeMap k (X t) = planeConst k} := by ext t; simp [planeUnion]
    rw [this]
    refine Set.countable_iUnion fun k => Set.Subsingleton.countable fun a ha b hb' => ?_
    have h1 : ∀ t, planeMap k (X t) = planeMap k (x, τ) + t * linForm (planeForm k) (y - x) := fun t => by
      simp only [X, planeMap_apply, map_add, map_smul, smul_eq_mul]; ring
    simp only [mem_setOf_eq, h1] at ha hb'
    have hne : linForm (planeForm k) (y - x) ≠ 0 := fun h0 => hb ⟨k, by rw [h0, mul_zero, add_zero] at ha; exact ha⟩
    exact mul_right_cancel₀ hne (add_left_cancel (ha.trans hb'.symm))
  have hLo : IsOpen {t | LineRegular d (X t)} := isOpen_iff_mem_nhds.2 fun t ht => (hXa t).continuousAt.eventually (LineRegular.eventually_p ht)
  have hLc : Convex ℝ {t | LineRegular d (X t)} := by
    intro a ha b hb' α β hα hβ hαβ
    have := LineRegular.comb (x := x + a • (y - x)) (y := x + b • (y - x)) ha hb' hα hβ hαβ
    simp only [mem_setOf_eq]
    convert this using 1
    simp only [X, real_smul]
    congr 1
    have h1 : (α : ℂ) + β = 1 := by exact_mod_cast hαβ
    have h2 : x = (α : ℂ) • x + (β : ℂ) • x := by rw [← add_smul, h1, one_smul]
    nth_rw 1 [h2]
    rw [smul_add, smul_add, add_smul, mul_smul, mul_smul]; abel
  have hpre := convex_diff_countable hLo hLc hC
  have hD : AnalyticOnNhd ℂ (fun t => lineIntegral d (X t) + 2 * Real.pi * I * residueSum (X t)) ({t | LineRegular d (X t)} \ {t | X t ∈ planeUnion planeMap planeConst}) := fun t ht =>
    ((lineIntegral_ana ht.1).along (hXa t) rfl).add (analyticAt_const.mul ((residueSum_ana (show X t ∈ UpperPart ι from hτ) ht.2).along (hXa t) rfl))
  have hz := hD.eqOn_zero_of_preconnected_of_eventuallyEq_zero hpre (z₀ := 1) ⟨by rw [mem_setOf_eq, hX1]; exact ht3, by rw [mem_setOf_eq, hX1]; exact ht1⟩ ?_
    (show (0:ℂ) ∈ _ from ⟨by rw [mem_setOf_eq, hX0]; exact h, by rw [mem_setOf_eq, hX0]; exact hb⟩)
  · simp only [hX0, Pi.zero_apply] at hz
    exact eq_neg_of_add_eq_zero_left hz
  · have h3 : ∀ᶠ t in 𝓝 (1:ℂ), ((x + t • (y - x), τ) : StateParam ι) ∉ planeUnion planeMap planeConst → lineIntegral d (x + t • (y - x), τ) = -(2 * Real.pi * I * residueSum (x + t • (y - x), τ)) := by
      have h4 : ContinuousAt (fun t : ℂ => x + t • (y - x)) 1 := by fun_prop
      have h5 := h4.tendsto
      simp only [one_smul, add_sub_cancel] at h5
      exact h5.eventually ht2
    have h5 : ∀ᶠ t in 𝓝 (1:ℂ), X t ∉ planeUnion planeMap planeConst := by
      have h6 := arr.loc (X 1) (show X 1 ∈ UpperPart ι from hτ)
      filter_upwards [(hXa 1).continuousAt.eventually h6] with t ht
      rintro ⟨k, hk⟩
      exact ht1 (hX1 ▸ ⟨k, ht k hk⟩)
    filter_upwards [h3, h5] with t h6 h7
    simp only [Pi.zero_apply]
    rw [show X t = (x + t • (y - x), τ) from rfl, h6 h7]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
