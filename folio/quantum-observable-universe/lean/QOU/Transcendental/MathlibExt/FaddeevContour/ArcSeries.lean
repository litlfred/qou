/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.LineLimit

/-!
# The state integral is a finite sum of products of two q-hypergeometric series, for `|b| = 1`

Moving the line to the left past all left poles leaves the sum of the residues, and the residue at the pole
`(j, m, n)` is a constant depending on `j` times a factor for `m` times a factor for `n`.

Archimedean step: T3 `stateIntegral_eq_doubleSum`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] {b z w : ℂ} {A B : ι → ℂ} {x : ℝ}

/-- The series of the steps `b⁻¹`, base `q̃ = e^{-2πi/b²}`. -/
noncomputable def dualSeries (b z : ℂ) (A B : ι → ℂ) (w : ℂ) : ℂ :=
  QHyp.hyp (fun i => expMul b⁻¹ (w + A i)) (fun i => expMul b⁻¹ (w + B i)) (expMul b⁻¹ b⁻¹)⁻¹ (expMul b⁻¹ z)

/-- The series of the steps `b`, base `q = e^{2πi b²}`. -/
noncomputable def mainSeries (b z : ℂ) (A B : ι → ℂ) (w : ℂ) : ℂ :=
  QHyp.hyp (fun i => (expMul b (w + A i))⁻¹) (fun i => (expMul b (w + B i))⁻¹) (expMul b b)
    (expMul b (z - (∑ j, B j - ∑ i, A i)))

/-- `Σ_j R_j e^{2πi z B_j} · (dual series)_j · (series)_j`. -/
noncomputable def doubleSum [DecidableEq ι] (b z : ℂ) (A B : ι → ℂ) : ℂ :=
  ∑ j, resFactor b A B j * exp (2 * Real.pi * I * z * B j) * (dualSeries b z A B (-B j) * mainSeries b z A B (-B j))

theorem steps_dual (b z : ℂ) (A B : ι → ℂ) (w : ℂ) (N : ℕ) : steps b⁻¹ z A B w N =
    QHyp.term (fun i => expMul b⁻¹ (w + A i)) (fun i => expMul b⁻¹ (w + B i)) (expMul b⁻¹ b⁻¹)⁻¹ (expMul b⁻¹ z) N := rfl

theorem steps_main (b z : ℂ) (A B : ι → ℂ) (w : ℂ) (N : ℕ) : steps b z A B w N =
    QHyp.term (fun i => (expMul b (w + A i))⁻¹) (fun i => (expMul b (w + B i))⁻¹) (expMul b b)
      (expMul b (z - (∑ j, B j - ∑ i, A i))) N := by
  have e : expMul b (z - (∑ j, B j - ∑ i, A i)) = expMul b z * ∏ i, expMul b (w + A i) / expMul b (w + B i) := by
    rw [Finset.prod_div_distrib, sub_eq_add_neg, expMul_add_right]; congr 1
    unfold expMul; rw [← exp_sum, ← exp_sum, ← exp_sub, ← Finset.sum_mul, ← Finset.sum_mul, Finset.sum_add_distrib,
      Finset.sum_add_distrib]; congr 1; ring
  rw [steps, QHyp.term, e, mul_pow, mul_assoc]
  congr 1
  have ec : (∏ i, expMul b (w + A i) / expMul b (w + B i)) ^ N =
      ∏ _s ∈ Finset.range N, ∏ i, expMul b (w + A i) / expMul b (w + B i) := by
    rw [Finset.prod_const, Finset.card_range]
  rw [ec, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun s _ => ?_
  rw [ratio, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  have h1 := expMul_ne_zero b (w + A i)
  have h2 := expMul_ne_zero b (w + B i)
  have h3 := pow_ne_zero (s + 1) (expMul_ne_zero b b)
  have e2 : ∀ c : ℂ, c ≠ 0 → 1 - c * (expMul b b)⁻¹ ^ (s + 1) =
      -(c * (expMul b b ^ (s + 1))⁻¹) * (1 - c⁻¹ * expMul b b ^ (s + 1)) := fun c hc => by
    rw [inv_pow]; field_simp; ring
  rw [e2 _ h1, e2 _ h2, mul_div_mul_comm]
  congr 1
  field_simp

omit [Fintype ι] in
theorem Generic.main_ne (hb : b ≠ 0) (hg : Generic b B) (i j : ι) (s : ℕ) :
    1 - (expMul b (-B j + B i))⁻¹ * expMul b b ^ (s + 1) ≠ 0 := by
  have h := hg.denominator_ne hb (Or.inl rfl) i j s
  have h2 := expMul_ne_zero b (-B j + B i)
  have h3 := pow_ne_zero (s + 1) (expMul_ne_zero b b)
  intro h0
  apply h
  rw [inv_pow]
  field_simp at h0 ⊢
  linear_combination -h0

omit [Fintype ι] in
theorem leftPole_injective (hg : Generic b B) : Function.Injective (leftPole b B) := by
  rintro ⟨j, m, n⟩ ⟨j', m', n'⟩ h
  obtain ⟨rfl, h1, h2⟩ := hg j j' (m' - m) (n' - n) (by simp only [leftPole] at h; push_cast; linear_combination -h)
  have : m = m' := by omega
  have : n = n' := by omega
  subst_vars; rfl

theorem exists_good_line (b : ℂ) (A B : ι → ℂ) : ∃ x, Offset b A B x ∧ OffGrid b B x := by
  have h1 : ((leftPoles b B).image re).Countable := (countable_leftPoles b B).image _
  have h2 : (range fun p : ι × ℤ => -((B p.1).re + p.2 * b.re)).Countable := countable_range _
  obtain ⟨R, hR⟩ : ∃ R : ℝ, ∀ i, R + (A i).re < (b + b⁻¹).re := by
    refine ⟨-(∑ i, |(A i).re|) + (b + b⁻¹).re - 1, fun i => ?_⟩
    have := Finset.single_le_sum (f := fun i => |(A i).re|) (fun j _ => abs_nonneg _) (Finset.mem_univ i)
    have := le_abs_self (A i).re
    simp only at *
    linarith
  obtain ⟨x, hx, hx'⟩ := ((h1.union h2).dense_compl ℝ).exists_mem_open isOpen_Iio (nonempty_Iio (a := R))
  rw [mem_compl_iff, mem_union, not_or] at hx
  refine ⟨x, ⟨fun i => by linarith [hR i, mem_Iio.1 hx'], fun w hw h => hx.1 ⟨w, hw, h⟩⟩, fun i k h => hx.2 ⟨(i, k), ?_⟩⟩
  simp only; linarith

/-- **The state integral as a sum of products of series.** -/
theorem stateIntegral_eq_doubleSum [DecidableEq ι] (h1 : ‖b‖ = 1) (hr : 0 < b.re) (hi : 0 < b.im) (hg : Generic b B)
    (hA : ∀ j, -B j ∉ rightPoles b A) (h0 : z.re < 0) (hz : (∑ j, B j - ∑ i, A i).re < z.re) (c1 : ‖expMul b z‖ < 1)
    (c2 : ‖expMul b (z - (∑ j, B j - ∑ i, A i))‖ < 1) (c3 : ‖expMul b⁻¹ z‖ < 1) :
    stateIntegral b z A B = 2 * Real.pi * I * doubleSum b z A B := by
  have hb0 := ne_zero_of_re_pos hr
  obtain ⟨x, hx, hog⟩ := exists_good_line b A B
  let t : ι × ℕ × ℕ → ℂ := fun p => resFactor b A B p.1 * exp (2 * Real.pi * I * z * B p.1) *
    (steps b⁻¹ z A B (-B p.1) p.2.1 * steps b z A B (-B p.1) p.2.2)
  have s1 : ∀ j, Summable fun m => ‖steps b⁻¹ z A B (-B j) m‖ := fun j => by
    simp only [steps_dual]
    exact QHyp.summable_norm_term (norm_expMul_inv_self hr hi) c3 fun i s => hg.denominator_ne hb0 (Or.inr rfl) i j s
  have s2 : ∀ j, Summable fun n => ‖steps b z A B (-B j) n‖ := fun j => by
    simp only [steps_main]
    exact QHyp.summable_norm_term (norm_expMul_self_lt_one hr hi) c2 fun i s => hg.main_ne hb0 i j s
  have s3 : ∀ j, Summable fun p : ℕ × ℕ => ‖t (j, p)‖ := fun j => by
    simp only [t, norm_mul (resFactor b A B j * _)]
    exact (summable_mul_of_summable_norm (s1 j) (s2 j)).norm.mul_left _
  have st : Summable t := by
    refine Summable.of_norm ((summable_prod_of_nonneg fun _ => norm_nonneg _).2 ⟨s3, ?_⟩)
    exact (hasSum_fintype _).summable
  have hval : ∑' p, t p = doubleSum b z A B := by
    rw [st.tsum_prod' fun j => (s3 j).of_norm, tsum_fintype]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [t]
    rw [tsum_mul_left, ← tsum_mul_tsum_of_summable_norm (s1 j) (s2 j)]
    simp only [steps_dual]
    simp only [steps_main]
    rfl
  -- the poles to the right of the line `Re w = x − N Re b`
  have hinj := leftPole_injective hg
  have hfin : ∀ N : ℕ, {p | x - N * b.re < (leftPole b B p).re}.Finite := fun N => by
    refine Set.Finite.of_finite_image ((finite_leftPoles_gt hr B (x - N * b.re)).subset ?_) hinj.injOn
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨mem_leftPoles.2 ⟨p, rfl⟩, hp⟩
  have hT : Tendsto (fun N => (hfin N).toFinset) atTop atTop := by
    refine tendsto_atTop_finset_of_monotone (fun N N' h p hp => ?_) fun p => ?_
    · rw [Finite.mem_toFinset, mem_setOf_eq] at hp ⊢
      have : (N : ℝ) * b.re ≤ N' * b.re := by gcongr
      linarith
    · obtain ⟨N, hN⟩ := exists_nat_gt ((x - (leftPole b B p).re) / b.re)
      rw [div_lt_iff₀ hr] at hN
      exact ⟨N, (Finite.mem_toFinset _).2 (by rw [mem_setOf_eq]; linarith)⟩
  have hoff : ∀ N : ℕ, Offset b A B (x - N * b.re) := fun N => by
    refine ⟨fun i => ?_, fun w hw h => hog.not_left h1 ⟨-N, by rw [h]; push_cast; ring⟩ hw⟩
    have := hx.1 i
    have : 0 ≤ (N : ℝ) * b.re := by positivity
    linarith
  have key : ∀ N : ℕ, stateIntegral b z A B - 2 * Real.pi * I * ∑ p ∈ (hfin N).toFinset, t p =
      SeparatedContour.lineIntegral (integrand b z A B) ((x - N * b.re : ℝ) : ℂ) I := fun N => by
    rw [stateIntegral_eq hr h0 hz (hoff N), SeparatedContour.separatedIntegral, sub_eq_iff_eq_add]
    congr 2
    have e : {p | p ∈ leftPoles b B ∧ SeparatedContour.side ((x - N * b.re : ℝ) : ℂ) I p < 0} =
        ((hfin N).toFinset.map ⟨_, hinj⟩ : Finset ℂ) := by
      ext w
      simp only [side_I, mem_setOf_eq, Finset.coe_map, Finite.coe_toFinset, Function.Embedding.coeFn_mk, mem_image,
        mem_leftPoles, sub_neg]
      constructor
      · rintro ⟨⟨p, rfl⟩, h⟩; exact ⟨p, h, rfl⟩
      · rintro ⟨p, h, rfl⟩; exact ⟨⟨p, rfl⟩, h⟩
    rw [e, finsum_mem_coe_finset, Finset.sum_map]
    exact Finset.sum_congr rfl fun p _ => residue_leftPole hr hg hA p
  have lim1 := tendsto_lineIntegral h1 hr hi hog hx h0 hz c1 c2
  have lim2 : Tendsto (fun N => stateIntegral b z A B - 2 * Real.pi * I * ∑ p ∈ (hfin N).toFinset, t p) atTop
      (𝓝 (stateIntegral b z A B - 2 * Real.pi * I * ∑' p, t p)) :=
    tendsto_const_nhds.sub ((st.hasSum.comp hT).const_mul _)
  have := tendsto_nhds_unique (lim2.congr key) lim1
  rw [← hval]
  exact sub_eq_zero.1 this

end Complex.Faddeev
