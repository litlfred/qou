import QOU.Transcendental.MathlibExt.CauchyHeine.CauchyFormula
import QOU.Transcendental.MathlibExt.CauchyHeine.CauchyEqLaplace
import QOU.Transcendental.MathlibExt.CauchyHeine.HasSumBorel
import QOU.Transcendental.MathlibExt.CauchyHeine.LocalStructure

/-!
# The first singularity of a Borel transform, from sectorial functions

Three functions `L`, `U`, `D` are holomorphic on the left half and on the upper and the lower right
quarter of a punctured disc, with at most a power growth at `0`. On `±iℝ₊` the neighbouring functions
differ by `O(e^{−A/t})`, and on `ℝ₊`

`U(t) − D(t) = κ e^{−a/t} L(−t)`, with `0 < a ≤ A`.

Then `L` has an asymptotic expansion `∑ cₙ τⁿ`. Its Borel transform `B(ζ) = ∑ cₙ₊₁ ζⁿ/n!` converges
for `‖ζ‖ < a`, and near `ζ = a`

`B(ζ) = κ/(2πi) · (c₀/(a − ζ) + B(a − ζ) log (a − ζ)) + (holomorphic)`.

So `κ` is the Stokes constant of the singularity at `a`.

**Why.**
1. Cauchy's formula on the three sectors gives `L(−t)` as an integral over the outer circle and over
   the three rays, with the differences as weights (`cauchy_formula`, after `sector_cauchy`,
   `three_sectors`, `sectors_eq_bdry`). This is the method of Cauchy and Heine.
2. Expanding the Cauchy kernel gives the coefficients `cₙ` as moments of these weights
   (`norm_cauchy_sub_le`), and expanding the exponential gives `B` (`hasSum_borel`).
3. The part of `B` that comes from the circle and from `±iℝ₊` is holomorphic for `‖ζ‖ < A`. The
   other part is the Laplace integral of `L(−t)`, and `L(−t)` is itself a truncated Laplace integral
   of `B` (`cauchy_eq_laplace`). Exchanging the integrals gives the pole and the logarithm
   (`local_structure`).

-- Ref: [fantini-wheeler2024] for the Borel summability of state integrals by steepest descent.

Archimedean step: T3 exists_borel_singularity
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The first singularity of the Borel transform**, from three sectorial functions. -/
theorem exists_borel_singularity {r A a : ℝ} {κ : ℂ} {L U D : ℂ → ℂ} (S : Sectors r A a L U D)
    (haA : a ≤ A) (hκ : ∀ t ∈ Ioc 0 r, U t - D t = κ * exp (-(a / t)) * L (-(t : ℂ))) :
    ∃ (c : ℕ → ℂ) (B : ℂ → ℂ),
      (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
        ‖L (-(t : ℂ)) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
      DifferentiableOn ℂ B (Metric.ball 0 a) ∧
      (∀ ζ ∈ Metric.ball (0 : ℂ) a, HasSum (fun n : ℕ => c (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
      ∀ s₀ : ℝ, 0 < s₀ → s₀ < a → s₀ ≤ A - a →
        ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball (a : ℂ) s₀) ∧
          ∀ ζ ∈ Metric.ball (0 : ℂ) a ∩ Metric.ball (a : ℂ) s₀,
            B ζ = κ / (2 * Real.pi * I) * (c 0 / (a - ζ) + B (a - ζ) * log (a - ζ)) + h ζ := by
  have hr := S.r_pos
  have ha := S.a_pos
  set q : ℂ := (2 * Real.pi * I)⁻¹
  have hq0 : (2 * Real.pi * I : ℂ) ≠ 0 := two_pi_I_ne_zero
  have hrate : ∀ i, a ≤ rate A a i := fun i => by fin_cases i <;> simp [rate, haA]
  have hrate0 : ∀ i, 0 < rate A a i := fun i => ha.trans_le (hrate i)
  let W := fun i => wt r L U D i
  let V := fun i x => (node r i x)⁻¹
  let μ := fun i => volume.restrict (dom r i)
  have P := pieces S
  let c : ℕ → ℂ := fun n => q * ∑ i, ∫ x, W i x * V i x ^ (n + 1) ∂μ i
  let b : Fin 6 → ℂ → ℂ := fun i ζ => ∫ x, W i x * (V i x ^ 2 * exp (ζ * V i x)) ∂μ i
  let B : ℂ → ℂ := fun ζ => q * ∑ i, b i ζ
  have hb : ∀ i, DifferentiableOn ℂ (b i) (Metric.ball 0 (rate A a i)) := fun i =>
    differentiableOn_borel (P i).1 (P i).2.1 (P i).2.2.1
  have hBd : DifferentiableOn ℂ B (Metric.ball 0 a) :=
    (DifferentiableOn.fun_sum fun i _ => (hb i).mono (Metric.ball_subset_ball (hrate i))).const_mul q
  have hL : ∀ t ∈ Ioc 0 (r / 2), L (-(t : ℂ)) =
      q * ∑ i, ∫ x, W i x * (V i x / (1 + t * V i x)) ∂μ i := fun t ht => by
    rw [← cauchy_formula S ht, inv_mul_cancel_left₀ hq0]
  refine ⟨c, B, fun N => ?_, hBd, fun ζ hζ => ?_, fun s₀ h0 h1 h2 => ?_⟩
  · -- the asymptotic expansion
    have h := fun i => norm_cauchy_sub_le (P i).1 (P i).2.1 (hrate0 i)
      (by norm_num : (0 : ℝ) < 1 / 2) (P i).2.2.1 (P i).2.2.2 N
    choose C hC using h
    refine ⟨‖q‖ * ∑ i, C i, fun t ht => ?_⟩
    have e : L (-(t : ℂ)) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n =
        q * ∑ i, ((∫ x, W i x * (V i x / (1 + t * V i x)) ∂μ i) -
          ∑ n ∈ Finset.range N, (∫ x, W i x * V i x ^ (n + 1) ∂μ i) * (-(t : ℂ)) ^ n) := by
      rw [hL t ht, Finset.sum_sub_distrib, mul_sub, Finset.sum_comm]
      congr 1
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun n _ => ?_
      simp only [c]
      rw [mul_assoc, Finset.sum_mul]
    rw [e, norm_mul, mul_assoc]
    refine mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans ?_) (norm_nonneg _)
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum fun i _ => hC i t ht
  · -- the power series
    have h := fun i => hasSum_borel (P i).1 (P i).2.1 (P i).2.2.1
      ((mem_ball_zero_iff.1 hζ).trans_le (hrate i))
    have := (hasSum_sum (s := Finset.univ) fun i _ => h i).mul_left q
    convert this using 1
    funext n
    simp only [c]
    rw [mul_assoc, Finset.sum_mul]
  · -- the singularity
    have hs : ∀ t ∈ Ioc 0 (r / 2), t ∈ Ioc 0 r := fun t ht => ⟨ht.1, ht.2.trans (by linarith)⟩
    have h1' : ∀ i, s₀ < rate A a i := fun i => h1.trans_le (hrate i)
    -- `L(−t)` is a truncated Laplace integral
    let Q : ℝ → ℂ := fun t => ∑ i, ∫ x, W i x * (exp (-s₀ * V i x) * (t * V i x ^ 2 / (1 + t * V i x))) ∂μ i
    have cont : ∀ i, ContinuousOn (fun s : ℝ => b i (-(s : ℂ))) (Icc 0 s₀) := fun i =>
      (hb i).continuousOn.comp (by fun_prop) fun s hs => by
        rw [mem_ball_zero_iff, norm_neg, norm_real, Real.norm_of_nonneg hs.1]
        exact hs.2.trans_lt (h1' i)
    have lap : ∀ t ∈ Ioc 0 (r / 2), L (-(t : ℂ)) = c 0 -
        (∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * B (-(s : ℂ))) - exp (-(s₀ / t)) * (q * Q t) := by
      intro t ht
      have e := fun i => cauchy_eq_laplace (P i).1 (P i).2.1 (by norm_num : (0 : ℝ) < 1 / 2)
        (P i).2.2.1 ht.1 ((P i).2.2.2 t ht) h0.le (h1' i)
      have t0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.1.ne'
      have ii : ∀ i, IntervalIntegrable (fun s : ℝ => exp (-(s / t)) * b i (-(s : ℂ))) volume 0 s₀ :=
        fun i => ContinuousOn.intervalIntegrable (by
          rw [uIcc_of_le h0.le]
          exact (Continuous.continuousOn (by fun_prop)).mul (cont i))
      have e' : ∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * B (-(s : ℂ)) =
          q * ∑ i, ∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * b i (-(s : ℂ)) := by
        rw [← intervalIntegral.integral_finset_sum fun i _ => ii i,
          ← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_congr fun s _ => ?_
        simp only [B, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by ring
      rw [hL t ht, Finset.sum_congr rfl fun i _ => e i, Finset.sum_sub_distrib,
        Finset.sum_sub_distrib, ← Finset.mul_sum, e']
      simp only [c, Q, zero_add, pow_one]
      ring
    obtain ⟨M, hM⟩ : ∃ M : ℝ, ∀ t ∈ Ioc 0 (r / 2), ‖q * Q t‖ ≤ M := by
      let m := fun i => ∫ x, ‖W i x‖ * (‖V i x‖ ^ 2 * Real.exp (s₀ * ‖V i x‖)) ∂μ i
      refine ⟨‖q‖ * ∑ i, r * m i, fun t ht => ?_⟩
      rw [norm_mul]
      refine mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_))
        (norm_nonneg _)
      have im := integrable_moment (P i).1 (P i).2.1 (P i).2.2.1 (h1' i) 2
      rw [← integral_const_mul]
      refine norm_integral_le_of_norm_le (im.const_mul r) ?_
      filter_upwards [(P i).2.2.2 t ht] with x hx
      have n1 : ‖exp (-s₀ * V i x)‖ ≤ Real.exp (s₀ * ‖V i x‖) := by
        refine (norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
        rw [norm_mul, norm_neg, norm_real, Real.norm_of_nonneg h0.le]
      have n2 : ‖(t : ℂ) * V i x ^ 2 / (1 + t * V i x)‖ ≤ r * ‖V i x‖ ^ 2 := by
        rw [norm_div, norm_mul, norm_pow, norm_real, Real.norm_of_nonneg ht.1.le]
        have hx' : 1 / 2 ≤ ‖1 + (t : ℂ) * V i x‖ := hx
        rw [div_le_iff₀ (by linarith)]
        have h3 : t * ‖V i x‖ ^ 2 ≤ r / 2 * ‖V i x‖ ^ 2 := by gcongr; exact ht.2
        have h4 : r * ‖V i x‖ ^ 2 * (1 / 2) ≤ r * ‖V i x‖ ^ 2 * ‖1 + (t : ℂ) * V i x‖ := by gcongr
        linarith
      rw [norm_mul, norm_mul]
      calc _ ≤ ‖W i x‖ * (Real.exp (s₀ * ‖V i x‖) * (r * ‖V i x‖ ^ 2)) := by gcongr
        _ = _ := by ring
    have cL : ContinuousOn (fun t : ℝ => L (-(t : ℂ))) (Ioc 0 (r / 2)) := fun t ht =>
      ((S.diffL (-(t : ℂ)) (neg_ne_zero.2 (by exact_mod_cast ht.1.ne')) (by
        rw [norm_neg, norm_real, Real.norm_of_nonneg ht.1.le]; exact (hs t ht).2)
        (by simpa using ht.1.le)).continuousAt.comp (f := fun t : ℝ => -(t : ℂ))
          (by fun_prop)).continuousWithinAt
    have mQ : AEStronglyMeasurable (fun t => q * Q t) (volume.restrict (Ioc 0 (r / 2))) := by
      have cB : ContinuousOn (fun s : ℝ => B (-(s : ℂ))) (Ioc 0 s₀) :=
        (hBd.continuousOn.comp (by fun_prop) fun s hs => by
          rw [mem_ball_zero_iff, norm_neg, norm_real, Real.norm_of_nonneg hs.1.le]
          exact hs.2.trans_lt h1)
      have m1 : AEStronglyMeasurable (fun p : ℝ × ℝ => exp (-((p.2 : ℂ) / p.1)) * B (-(p.2 : ℂ)))
          ((volume.restrict (Ioc 0 (r / 2))).prod (volume.restrict (Ioc 0 s₀))) :=
        (Measurable.aestronglyMeasurable (by fun_prop)).mul
          (cB.aestronglyMeasurable measurableSet_Ioc).comp_snd
      have m2 := m1.integral_prod_right'
      have m3 : AEStronglyMeasurable (fun t : ℝ => exp (s₀ / t)) (volume.restrict (Ioc 0 (r / 2))) :=
        Measurable.aestronglyMeasurable (by fun_prop)
      refine (m3.mul ((aestronglyMeasurable_const (b := c 0)).sub m2 |>.sub
        (cL.aestronglyMeasurable measurableSet_Ioc))).congr
        ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => ?_))
      have e := lap t ht
      rw [intervalIntegral.integral_of_le h0.le] at e
      have e2 : exp (s₀ / t) * exp (-(s₀ / t) : ℂ) = 1 := by rw [← exp_add, add_neg_cancel, exp_zero]
      simp only [Pi.mul_apply, Pi.sub_apply]
      rw [e]
      linear_combination (q * Q t) * e2
    obtain ⟨h, hh, hh'⟩ := local_structure (by linarith : 0 < r / 2) h0 h1 hBd mQ hM lap
    -- the far part of the ray
    let far : ℂ → ℂ := fun ζ => ∫ t in Ioc (r / 2) r, W 5 t * ((t : ℂ)⁻¹ ^ 2 * exp (ζ * (t : ℂ)⁻¹))
    have w5 : ∀ t : ℝ, W 5 t = U t - D t := fun _ => rfl
    have v5 : ∀ t : ℝ, V 5 t = (t : ℂ)⁻¹ := fun _ => rfl
    have d5 : dom r 5 = Ioc 0 r := rfl
    have s5 : Ioc (r / 2) r ⊆ Ioc 0 r := Ioc_subset_Ioc_left (by linarith)
    have hfar : DifferentiableOn ℂ far (Metric.ball 0 (2 * a)) := by
      have p5 := P 5
      have m1 : AEStronglyMeasurable (W 5) (volume.restrict (Ioc (r / 2) r)) :=
        p5.1.mono_measure (Measure.restrict_mono s5 le_rfl)
      have m2 : AEStronglyMeasurable (fun t : ℝ => (t : ℂ)⁻¹) (volume.restrict (Ioc (r / 2) r)) :=
        p5.2.1.mono_measure (Measure.restrict_mono s5 le_rfl)
      refine differentiableOn_borel m1 m2 ?_
      have i := (p5.2.2.1.mono_measure (Measure.restrict_mono s5 le_rfl)).const_mul
        (Real.exp (2 * a * (2 / r)))
      refine i.mono' (m1.norm.mul (Real.continuous_exp.comp_aestronglyMeasurable
        (m2.norm.const_mul _))) ((ae_restrict_iff' measurableSet_Ioc).2
          (Eventually.of_forall fun t ht => ?_))
      have ht0 : 0 < t := by linarith [ht.1]
      have hv : ‖(t : ℂ)⁻¹‖ ≤ 2 / r := by
        rw [norm_inv, norm_real, Real.norm_of_nonneg ht0.le, inv_le_comm₀ ht0 (by positivity), inv_div]
        exact ht.1.le
      have g1 : 1 ≤ Real.exp (rate A a 5 * ‖(node r 5 t)⁻¹‖) :=
        Real.one_le_exp (mul_nonneg (hrate0 5).le (norm_nonneg _))
      rw [Real.norm_of_nonneg (by positivity)]
      calc ‖W 5 t‖ * Real.exp (2 * a * ‖(t : ℂ)⁻¹‖) ≤ ‖W 5 t‖ * Real.exp (2 * a * (2 / r)) := by gcongr
        _ = Real.exp (2 * a * (2 / r)) * (‖W 5 t‖ * 1) := by ring
        _ ≤ _ := by gcongr
    -- the regular part
    refine ⟨fun ζ => q * (∑ i : Fin 5, b i.castSucc ζ + far ζ + κ * h (a - ζ)), ?_, fun ζ hζ => ?_⟩
    · have sub : Metric.ball (a : ℂ) s₀ ⊆ Metric.ball 0 A := fun ζ hζ => by
        rw [mem_ball_zero_iff]; rw [mem_ball_iff_norm] at hζ
        have := norm_add_le (ζ - a) (a : ℂ)
        rw [sub_add_cancel, norm_real, Real.norm_of_nonneg ha.le] at this
        linarith
      have sub2 : Metric.ball (a : ℂ) s₀ ⊆ Metric.ball 0 (2 * a) := fun ζ hζ => by
        rw [mem_ball_zero_iff]; rw [mem_ball_iff_norm] at hζ
        have := norm_add_le (ζ - a) (a : ℂ)
        rw [sub_add_cancel, norm_real, Real.norm_of_nonneg ha.le] at this
        linarith
      refine DifferentiableOn.const_mul (((DifferentiableOn.fun_sum fun i _ => ?_).add
        (hfar.mono sub2)).add ((hh.comp (by fun_prop) fun ζ hζ => ?_).const_mul κ)) q
      · refine (hb i.castSucc).mono (sub.trans (le_of_eq ?_))
        fin_cases i <;> rfl
      · rw [mem_ball_zero_iff, ← norm_neg, neg_sub, ← mem_ball_iff_norm]; exact hζ
    · have re1 : 0 < ((a : ℂ) - ζ).re := by
        have := (re_le_norm ζ).trans_lt (mem_ball_zero_iff.1 hζ.1)
        simp only [sub_re, ofReal_re]; linarith
      have m1 : (a : ℂ) - ζ ∈ Metric.ball (0 : ℂ) s₀ := by
        rw [mem_ball_zero_iff, ← norm_neg, neg_sub, ← mem_ball_iff_norm]; exact hζ.2
      have g := hh' _ m1 re1
      have i5 : IntegrableOn (fun t : ℝ => W 5 t * ((t : ℂ)⁻¹ ^ 2 * exp (ζ * (t : ℂ)⁻¹))) (Ioc 0 r) := by
        have p5 := P 5
        refine (integrable_moment p5.1 p5.2.1 p5.2.2.1
          ((mem_ball_zero_iff.1 hζ.1).trans_le (hrate 5)) 2).mono' (p5.1.mul ((p5.2.1.pow 2).mul
            (continuous_exp.comp_aestronglyMeasurable (p5.2.1.const_mul ζ))))
          (Eventually.of_forall fun t => ?_)
        rw [norm_mul, norm_mul, norm_pow]
        gcongr
        · exact le_rfl
        · refine (norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
          rw [norm_mul]; exact le_rfl
      have near : ∫ t in Ioc 0 (r / 2), W 5 t * ((t : ℂ)⁻¹ ^ 2 * exp (ζ * (t : ℂ)⁻¹)) =
          κ * (c 0 / (a - ζ) + B (a - ζ) * log (a - ζ) + h (a - ζ)) := by
        rw [← g, ← integral_const_mul]
        refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
        simp only [w5]
        rw [hκ t (hs t ht), show exp (-((a - ζ) * (t : ℂ)⁻¹)) = exp (-(a / t)) * exp (ζ * (t : ℂ)⁻¹) by
          rw [← exp_add]; congr 1; ring]
        ring
      have e5 : b 5 ζ = κ * (c 0 / (a - ζ) + B (a - ζ) * log (a - ζ) + h (a - ζ)) + far ζ := by
        rw [← near]
        change ∫ t in Ioc 0 r, W 5 t * ((t : ℂ)⁻¹ ^ 2 * exp (ζ * (t : ℂ)⁻¹)) = _
        rw [← Ioc_union_Ioc_eq_Ioc (by linarith : (0 : ℝ) ≤ r / 2) (by linarith : r / 2 ≤ r)] at i5 ⊢
        exact setIntegral_union (Ioc_disjoint_Ioc_of_le le_rfl) measurableSet_Ioc
          i5.left_of_union i5.right_of_union
      have eB : B ζ = q * (∑ i : Fin 5, b i.castSucc ζ + b 5 ζ) := by
        simp only [B]; rw [Fin.sum_univ_castSucc]; rfl
      rw [eB, e5, div_eq_mul_inv κ]
      ring

end Complex.CauchyHeine
