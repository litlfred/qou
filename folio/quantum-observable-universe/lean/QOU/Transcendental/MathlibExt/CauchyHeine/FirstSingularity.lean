import QOU.Transcendental.MathlibExt.CauchyHeine.CauchyFormula
import QOU.Transcendental.MathlibExt.CauchyHeine.IntegrableMoment
import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableBorel
import QOU.Transcendental.MathlibExt.CauchyHeine.Pieces

/-!
# The singularity at the end of the disc of convergence

One step of the chain in `FurtherSingularities.lean`.

Only the piece on `ℝ₊` is singular at `a`. There the weight is `κ e^{−a/t} L(−t)`, and the Laplace integral of
`L(−t)` is known near `0`.

Archimedean step: T3 first_singularity
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The singularity at `a`** of a function `B` that is given by its six pieces. -/
theorem first_singularity {r A a : ℝ} {κ c₀ : ℂ} {L U D B : ℂ → ℂ} (S : Sectors r A a L U D) (haA : a ≤ A)
    (hκ : ∀ t ∈ Ioc 0 r, U t - D t = κ * exp (-(a / t)) * L (-(t : ℂ)))
    (hB : ∀ ζ : ℂ, B ζ = (2 * Real.pi * I : ℂ)⁻¹ * ∑ i, ∫ x in dom r i,
      wt r L U D i x * ((node r i x)⁻¹ ^ 2 * exp (ζ * (node r i x)⁻¹)))
    {s₀ : ℝ} (h1 : s₀ < a) (h2 : s₀ ≤ A - a) {h : ℂ → ℂ} (hh : DifferentiableOn ℂ h (Metric.ball 0 s₀))
    (hh' : ∀ δ ∈ Metric.ball (0 : ℂ) s₀, 0 < δ.re →
      ∫ t in Ioc 0 (r / 2), L (-(t : ℂ)) * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        c₀ / δ + B δ * log δ + h δ) :
    ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball (a : ℂ) s₀) ∧
      ∀ ζ ∈ Metric.ball (0 : ℂ) a ∩ Metric.ball (a : ℂ) s₀,
        B ζ = κ / (2 * Real.pi * I) * (c₀ / (a - ζ) + B (a - ζ) * log (a - ζ)) + h ζ := by
  have hr := S.r_pos
  have ha := S.a_pos
  set q : ℂ := (2 * Real.pi * I)⁻¹
  have hrate : ∀ i, a ≤ rate A a i := fun i => by fin_cases i <;> simp [rate, haA]
  have hrate0 : ∀ i, 0 < rate A a i := fun i => ha.trans_le (hrate i)
  let W := fun i => wt r L U D i
  let V := fun i x => (node r i x)⁻¹
  let μ := fun i => volume.restrict (dom r i)
  have P := pieces S
  let b : Fin 6 → ℂ → ℂ := fun i ζ => ∫ x, W i x * (V i x ^ 2 * exp (ζ * V i x)) ∂μ i
  have hb : ∀ i, DifferentiableOn ℂ (b i) (Metric.ball 0 (rate A a i)) := fun i =>
    differentiableOn_borel (P i).1 (P i).2.1 (P i).2.2.1
  have hs : ∀ t ∈ Ioc 0 (r / 2), t ∈ Ioc 0 r := fun t ht => ⟨ht.1, ht.2.trans (by linarith)⟩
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
        κ * (c₀ / (a - ζ) + B (a - ζ) * log (a - ζ) + h (a - ζ)) := by
      rw [← g, ← integral_const_mul]
      refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
      simp only [w5]
      rw [hκ t (hs t ht), show exp (-((a - ζ) * (t : ℂ)⁻¹)) = exp (-(a / t)) * exp (ζ * (t : ℂ)⁻¹) by
        rw [← exp_add]; congr 1; ring]
      ring
    have e5 : b 5 ζ = κ * (c₀ / (a - ζ) + B (a - ζ) * log (a - ζ) + h (a - ζ)) + far ζ := by
      rw [← near]
      change ∫ t in Ioc 0 r, W 5 t * ((t : ℂ)⁻¹ ^ 2 * exp (ζ * (t : ℂ)⁻¹)) = _
      rw [← Ioc_union_Ioc_eq_Ioc (by linarith : (0 : ℝ) ≤ r / 2) (by linarith : r / 2 ≤ r)] at i5 ⊢
      exact setIntegral_union (Ioc_disjoint_Ioc_of_le le_rfl) measurableSet_Ioc
        i5.left_of_union i5.right_of_union
    have eB : B ζ = q * (∑ i : Fin 5, b i.castSucc ζ + b 5 ζ) := by
      rw [hB, Fin.sum_univ_castSucc]; rfl
    rw [eB, e5, div_eq_mul_inv κ]
    ring

end Complex.CauchyHeine
