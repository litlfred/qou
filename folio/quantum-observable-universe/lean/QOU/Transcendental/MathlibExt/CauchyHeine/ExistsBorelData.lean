import QOU.Transcendental.MathlibExt.CauchyHeine.CauchyFormula
import QOU.Transcendental.MathlibExt.CauchyHeine.CauchyEqLaplace
import QOU.Transcendental.MathlibExt.CauchyHeine.HasSumBorel
import QOU.Transcendental.MathlibExt.CauchyHeine.LocalStructure


/-!
# The Borel transform of a triple of sectorial functions, piece by piece

One step of the chain in `CauchyHeine.lean`.

The Borel transform `B` is a sum of six pieces, one for each part of the boundary of the three sectors. The
Laplace integral `∫ L(−t) e^{−δ/t} t⁻² dt` is `c₀/δ + B(δ) log δ` near `δ = 0`, up to a holomorphic function.

*Why.* The pieces come from the Cauchy–Heine formula, by expanding the kernel. For the Laplace integral insert
the formula for `L(−t)` and use `local_structure`.

Archimedean step: T3 exists_borel_data
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The Borel transform, piece by piece**, and the Laplace integral of `L(−t)`. -/
theorem exists_borel_data {r A a : ℝ} {L U D : ℂ → ℂ} (S : Sectors r A a L U D) (haA : a ≤ A) :
    ∃ (c : ℕ → ℂ) (B : ℂ → ℂ),
      (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
        ‖L (-(t : ℂ)) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
      DifferentiableOn ℂ B (Metric.ball 0 a) ∧
      (∀ ζ ∈ Metric.ball (0 : ℂ) a, HasSum (fun n : ℕ => c (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
      (∀ ζ : ℂ, B ζ = (2 * Real.pi * I : ℂ)⁻¹ * ∑ i, ∫ x in dom r i,
        wt r L U D i x * ((node r i x)⁻¹ ^ 2 * exp (ζ * (node r i x)⁻¹))) ∧
      ∀ s₀ : ℝ, 0 < s₀ → s₀ < a → ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball 0 s₀) ∧
        ∀ δ ∈ Metric.ball (0 : ℂ) s₀, 0 < δ.re →
          ∫ t in Ioc 0 (r / 2), L (-(t : ℂ)) * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
            c 0 / δ + B δ * log δ + h δ := by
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
  refine ⟨c, B, fun N => ?_, hBd, fun ζ hζ => ?_, fun ζ => rfl, fun s₀ h0 h1 => ?_⟩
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
    exact local_structure (by linarith : 0 < r / 2) h0 h1 hBd mQ hM lap

end Complex.CauchyHeine
