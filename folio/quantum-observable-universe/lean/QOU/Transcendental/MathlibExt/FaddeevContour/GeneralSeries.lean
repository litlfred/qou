/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.NonResonant
import QOU.Transcendental.MathlibExt.ConvexDiffCountable

/-!
# The continued state integral is the sum of products of series, wherever the series converge

-- Ref: [garoufalidis-wheeler-modular] §3.3.

*Why.* For `|b| = 1` move `z` and all `A_i` along a line until the integral itself converges; the identity there
extends back by analytic continuation. Then rotate: `b e^{ix}` has absolute value `1` on a horizontal line of `x`, and the
conditions of convergence depend only on `Re x`.

Archimedean step: T3 `continued_eq_doubleSum`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension stateIntegral

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem im_mul_pos_of_large {u v c : ℂ} (h : 0 < (v * c).im) : ∀ᶠ t : ℝ in atTop, 0 < ((u + t * v) * c).im := by
  have : ∀ t : ℝ, ((u + t * v) * c).im = (u * c).im + t * (v * c).im := fun t => by
    rw [add_mul, add_im, mul_assoc, im_ofReal_mul]
  simp only [this]
  exact (tendsto_atTop_add_const_left _ _ (tendsto_id.atTop_mul_const h)).eventually_gt_atTop 0

/-- **On the arc `|b| = 1`.** -/
theorem continued_eq_doubleSum_arc [Nonempty ι] {b z : ℂ} {A B : ι → ℂ} (h1 : ‖b‖ = 1) (hc : Conv b z A B)
    (hn : NonResonant b z A B) : continued b z A B = 2 * Real.pi * I * doubleSum b z A B := by
  obtain ⟨hr, hi⟩ := inv_re_of_norm h1
  have hb0 := ne_zero_of_re_pos hc.re_pos
  have hcard : (Fintype.card ι : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  obtain ⟨Y, hY⟩ := exists_gt (b.im / b.re)
  rw [div_lt_iff₀ hc.re_pos] at hY
  -- the direction of the path
  let v : ℂ := -1 + Y * I
  let a : ℂ := 2 / Fintype.card ι
  let zz : ℂ → ℂ := fun x => z + x * v
  let AA : ι → ℂ → ℂ := fun i x => A i + x * a
  have hD : ∀ x, zz x - (∑ j, B j - ∑ i, AA i x) = z - (∑ j, B j - ∑ i, A i) + x * (1 + Y * I) := fun x => by
    simp only [zz, AA, v, a, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    field_simp; ring
  have v1 : 0 < (v * b⁻¹).im := by simp [v, hr, hi]; linarith [hc.im_pos]
  have v2 : 0 < (v * b).im := by simp [v]; linarith
  have v3 : 0 < ((1 + Y * I) * b).im := by simp; nlinarith [hc.im_pos, hc.re_pos]
  let C : Set ℂ := {x | 0 < (zz x * b⁻¹).im ∧ 0 < ((z - (∑ j, B j - ∑ i, A i) + x * (1 + Y * I)) * b).im}
  have half : ∀ p u c : ℂ, Convex ℝ {x : ℂ | 0 < ((p + x * u) * c).im} ∧ IsOpen {x : ℂ | 0 < ((p + x * u) * c).im} := by
    intro p u c
    refine ⟨fun x hx y hy s t hs ht hst => ?_, isOpen_lt continuous_const (by fun_prop)⟩
    simp only [mem_setOf_eq] at hx hy ⊢
    have e : ((p + (s • x + t • y) * u) * c) = s * ((p + x * u) * c) + t * ((p + y * u) * c) := by
      have : (s : ℂ) + t = 1 := by exact_mod_cast hst
      simp only [real_smul]; linear_combination (-p * c) * this
    rw [e, add_im, im_ofReal_mul, im_ofReal_mul]
    rcases hs.eq_or_lt with rfl | hs'
    · have : t = 1 := by linarith
      subst this; simpa using hy
    · have := mul_pos hs' hx; have := mul_nonneg ht hy.le; linarith
  have hCc : Convex ℝ C := (half z v b⁻¹).1.inter (half _ _ _).1
  have hCo : IsOpen C := (half z v b⁻¹).2.inter (half _ _ _).2
  have hconv : ∀ x ∈ C, Conv b (zz x) (fun i => AA i x) B := fun x hx => ⟨hc.re_pos, hc.im_pos, hx.1, by rw [hD]; exact hx.2⟩
  have h0C : (0 : ℂ) ∈ C := by simp only [C, zz, mem_setOf_eq, zero_mul, add_zero]; exact ⟨hc.dual, hc.main⟩
  have e0 : (fun i => AA i 0) = A := by funext i; simp [AA]
  have z0 : zz 0 = z := by simp [zz]
  have hn0 : NonResonant b (zz 0) (fun i => AA i 0) B := by rwa [e0, z0]
  have az : ∀ x, AnalyticAt ℂ zz x := fun x => by simp only [zz]; fun_prop
  have aA : ∀ x i, AnalyticAt ℂ (AA i) x := fun x i => by simp only [AA]; fun_prop
  have hE := countable_resonant (b := fun _ => b) (z := zz) (A := AA) (B := fun i _ => B i) hCc.isPreconnected
    (fun _ _ => hb0) (fun _ _ => analyticAt_const) (fun x _ => az x) (fun x _ i => aA x i) (fun _ _ _ => analyticAt_const) h0C hn0
  set E := {x | x ∈ C ∧ ¬ NonResonant b (zz x) (fun i => AA i x) B}
  have nE : ∀ x ∈ C, x ∉ E → NonResonant b (zz x) (fun i => AA i x) B := fun x hx h => by
    by_contra h'; exact h ⟨hx, h'⟩
  let U : Set ℂ := {x | (zz x).re < 0} ∩ {x | Fintype.card ι * b⁻¹.re < (zz x - (∑ j, B j - ∑ i, AA i x)).re} ∩ {x | 0 < (zz x * b).im}
  have czz : Continuous zz := by simp only [zz]; fun_prop
  have cAA : Continuous fun x => ∑ i, AA i x := by simp only [AA]; fun_prop
  have hU : IsOpen U := ((isOpen_lt (by fun_prop) continuous_const).inter (isOpen_lt (by fun_prop) (by fun_prop))).inter
    (isOpen_lt continuous_const (by fun_prop))
  have hUC : (U ∩ C).Nonempty := by
    have l1 : ∀ᶠ t : ℝ in atTop, (zz t).re < 0 := by
      filter_upwards [eventually_gt_atTop z.re] with t ht
      simp [zz, v]; linarith
    have l2 : ∀ᶠ t : ℝ in atTop, Fintype.card ι * b⁻¹.re < (zz t - (∑ j, B j - ∑ i, AA i t)).re := by
      filter_upwards [eventually_gt_atTop (Fintype.card ι * b⁻¹.re - (z - (∑ j, B j - ∑ i, A i)).re)] with t ht
      rw [hD]
      have : ((t : ℂ) * (1 + Y * I)).re = t := by simp
      rw [add_re, this]; linarith
    obtain ⟨t, h1, h2, h3, h4, h5⟩ := (l1.and (l2.and ((im_mul_pos_of_large (u := z) v2).and
      ((im_mul_pos_of_large (u := z) v1).and (im_mul_pos_of_large (u := z - (∑ j, B j - ∑ i, A i)) v3))))).exists
    exact ⟨t, ⟨⟨h1, h2⟩, h3⟩, h4, h5⟩
  have main := eqOn_convex_diff_countable_of_isOpen hCc hCo hE (U := U)
    (f := fun x => continued b (zz x) (fun i => AA i x) B) (g := fun x => 2 * Real.pi * I * doubleSum b (zz x) (fun i => AA i x) B)
    (fun x hx h => analyticAt_continued_path (b := fun _ => b) (B := fun i _ => B i) hc.re_pos analyticAt_const (az x) (aA x)
      (fun _ => analyticAt_const) (nE x hx h))
    (fun x hx h => analyticAt_const.mul (analyticAt_doubleSum_path (b := fun _ => b) (B := fun i _ => B i) analyticAt_const (az x)
      (aA x) (fun _ => analyticAt_const) (hconv x hx) (nE x hx h)))
    hU hUC (fun x hxU hx h => by
      have hn := nE x hx h
      have hcv := hconv x hx
      have hpos : 0 ≤ Fintype.card ι * b⁻¹.re := by have := inv_re_pos hc.re_pos; positivity
      have h2 : (∑ j, B j - ∑ i, AA i x).re < (zz x).re := by
        have := hpos.trans_lt hxU.1.2
        rw [sub_re] at this; linarith
      beta_reduce
      rw [continued_of_mem hxU.1.1 hxU.1.2]
      exact stateIntegral_eq_doubleSum h1 hc.re_pos hc.im_pos hn.generic (fun j => by
        rintro ⟨i, hi⟩; exact hn.not_right i j (by rwa [neg_add_eq_sub] at hi)) hxU.1.1 h2 (norm_expMul_lt_one hxU.2)
        (norm_expMul_lt_one hcv.main) (norm_expMul_lt_one hcv.dual)) 0 h0C (fun h => h.2 hn0)
  simpa only [e0, z0] using main

omit [DecidableEq ι] in
theorem Conv.ofReal_mul {b z : ℂ} {A B : ι → ℂ} (h : Conv b z A B) {ρ : ℝ} (hρ : 0 < ρ) : Conv (ρ * b) z A B := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [re_ofReal_mul]; exact mul_pos hρ h.re_pos
  · rw [im_ofReal_mul]; exact mul_pos hρ h.im_pos
  · rw [mul_inv, ← ofReal_inv, mul_left_comm, im_ofReal_mul]; exact mul_pos (inv_pos.2 hρ) h.dual
  · rw [mul_left_comm, im_ofReal_mul]; exact mul_pos hρ h.main

/-- **The state integral is the sum of products of series** wherever these converge, off resonance. -/
theorem continued_eq_doubleSum [Nonempty ι] {b z : ℂ} {A B : ι → ℂ} (hc : Conv b z A B) (hn : NonResonant b z A B) :
    continued b z A B = 2 * Real.pi * I * doubleSum b z A B := by
  have hb0 := ne_zero_of_re_pos hc.re_pos
  let β : ℂ → ℂ := fun x => b * exp (I * x)
  have β0 : β 0 = b := by simp [β]
  have aβ : ∀ x, AnalyticAt ℂ β x := fun x => by simp only [β]; fun_prop
  have cβ : Continuous fun θ : ℝ => β θ := by simp only [β]; fun_prop
  have hne : ∀ x, β x ≠ 0 := fun x => mul_ne_zero hb0 (exp_ne_zero _)
  -- the conditions hold for small real `x`
  have hev : ∀ᶠ θ : ℝ in 𝓝 0, Conv (β θ) z A B := by
    have pos : ∀ {f : ℝ → ℂ}, Continuous f → 0 < (f 0).im → ∀ᶠ θ in 𝓝 0, 0 < (f θ).im := fun hf h =>
      (continuous_im.comp hf).continuousAt.eventually (lt_mem_nhds h)
    have r0 : β ((0 : ℝ) : ℂ) = b := by rw [ofReal_zero, β0]
    filter_upwards [(continuous_re.comp cβ).continuousAt.eventually (lt_mem_nhds (show 0 < (β ((0 : ℝ) : ℂ)).re by
        rw [r0]; exact hc.re_pos)), pos cβ (by rw [r0]; exact hc.im_pos),
      pos (continuous_const.mul (cβ.inv₀ fun _ => hne _)) (by rw [r0]; exact hc.dual),
      pos (continuous_const.mul cβ) (by rw [r0]; exact hc.main)] with θ h1 h2 h3 h4
    exact ⟨h1, h2, h3, h4⟩
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.1 hev
  let C : Set ℂ := {x | -δ < x.re} ∩ {x | x.re < δ}
  have hCc : Convex ℝ C := (convex_halfSpace_re_gt _).inter (convex_halfSpace_re_lt _)
  have hCo : IsOpen C := (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  have hconv : ∀ x ∈ C, Conv (β x) z A B := fun x hx => by
    have h1 := hball (y := x.re) (by rw [Real.dist_eq, sub_zero, abs_lt]; exact hx)
    have e : β x = (Real.exp (-x.im) : ℝ) * β x.re := by
      simp only [β]
      rw [mul_left_comm, ofReal_exp, ← exp_add]
      congr 2
      apply Complex.ext <;> simp
    rw [e]; exact h1.ofReal_mul (Real.exp_pos _)
  have h0C : (0 : ℂ) ∈ C := by simp [C, hδ]
  have hE := countable_resonant (b := β) (z := fun _ => z) (A := fun i _ => A i) (B := fun i _ => B i) hCc.isPreconnected
    (fun x _ => hne x) (fun x _ => aβ x) (fun _ _ => analyticAt_const) (fun _ _ _ => analyticAt_const)
    (fun _ _ _ => analyticAt_const) h0C (by rwa [β0])
  set E := {x | x ∈ C ∧ ¬ NonResonant (β x) z A B}
  have nE : ∀ x ∈ C, x ∉ E → NonResonant (β x) z A B := fun x hx h => by
    by_contra h'; exact h ⟨hx, h'⟩
  -- the line on which `|β| = 1`
  let y : ℝ := Real.log ‖b‖
  have hbpos := norm_pos_iff.2 hb0
  have hline : ∀ θ : ℝ, ‖β (θ + y * I)‖ = 1 := fun θ => by
    simp only [β]
    rw [norm_mul, norm_exp]
    have : (I * (θ + y * I) : ℂ).re = -y := by simp
    rw [this, Real.exp_neg, Real.exp_log hbpos, mul_inv_cancel₀ hbpos.ne']
  have hEr : {θ : ℝ | (θ + y * I : ℂ) ∈ E}.Countable :=
    hE.preimage (f := fun θ : ℝ => (θ + y * I : ℂ)) fun a b h => by simpa using h
  have hmem : ∀ θ : ℝ, θ ∈ Ioo (-δ) δ → (θ + y * I : ℂ) ∈ C := fun θ hθ => by simpa [C] using hθ
  obtain ⟨θ₀, h1, h2⟩ := (hEr.dense_compl ℝ).inter_open_nonempty (Ioo (-δ) δ) isOpen_Ioo ⟨0, by simp [hδ]⟩
  have hfreq : ∃ᶠ x in 𝓝[≠] (θ₀ + y * I : ℂ), continued (β x) z A B = 2 * Real.pi * I * doubleSum (β x) z A B := by
    have ht : Tendsto (fun θ : ℝ => (θ + y * I : ℂ)) (𝓝[≠] θ₀) (𝓝[≠] (θ₀ + y * I)) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have : Continuous fun θ : ℝ => (θ + y * I : ℂ) := by fun_prop
        exact (this.tendsto θ₀).mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with θ hθ h
        exact hθ (by simpa using h)
    refine ht.frequently ?_
    rw [frequently_iff]
    intro s hs
    obtain ⟨V, hVo, hθV, hVs⟩ := mem_nhdsWithin.1 hs
    obtain ⟨θ, k1, k2⟩ := ((hEr.union (countable_singleton θ₀)).dense_compl ℝ).inter_open_nonempty (V ∩ Ioo (-δ) δ)
      (hVo.inter isOpen_Ioo) ⟨θ₀, hθV, h1⟩
    rw [mem_compl_iff, mem_union, not_or] at k2
    have hC := hmem θ k1.2
    exact ⟨θ, hVs ⟨k1.1, k2.2⟩, continued_eq_doubleSum_arc (hline θ) (hconv _ hC) (nE _ hC k2.1)⟩
  have main := eqOn_convex_diff_countable hCc hCo hE (f := fun x => continued (β x) z A B)
    (g := fun x => 2 * Real.pi * I * doubleSum (β x) z A B)
    (fun x hx h => analyticAt_continued_path (z := fun _ => z) (A := fun i _ => A i) (B := fun i _ => B i) (hconv x hx).re_pos
      (aβ x) analyticAt_const (fun _ => analyticAt_const) (fun _ => analyticAt_const) (nE x hx h))
    (fun x hx h => analyticAt_const.mul (analyticAt_doubleSum_path (z := fun _ => z) (A := fun i _ => A i) (B := fun i _ => B i)
      (aβ x) analyticAt_const (fun _ => analyticAt_const) (fun _ => analyticAt_const) (hconv x hx) (nE x hx h)))
    (hmem θ₀ h1) h2 hfreq 0 h0C fun h => h.2 (by rwa [β0])
  simpa only [β0] using main

end Complex.Faddeev
