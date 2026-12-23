import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The volume of a ball in hyperbolic 3-space

The Riemannian volume of `(|dz|² + dt²)/t²` on the upper half-space is Lebesgue measure divided
by `t³` (`H3.vol`). `vol_ball`: a ball of radius `R` has volume `2π (sinh R cosh R - R)`.

**Proof.** In the coordinates the ball about `(z₀, t₀)` is a union of discs, of area
`π (2 t t₀ cosh R - t² - t₀²)` at the height `t ∈ (t₀ e^{-R}, t₀ e^R)`. Divide by `t³` and integrate.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.H3

noncomputable instance : MeasurableSpace H3 := borel H3
instance : BorelSpace H3 := ⟨rfl⟩

/-- Lebesgue measure with the density `1/t³`. -/
noncomputable def coordVol : Measure (ℂ × ℝ) :=
  (volume.prod volume).withDensity fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)

/-- **The hyperbolic volume.** -/
noncomputable def vol : Measure H3 := coordVol.comap coords

lemma measurableEmbedding_coords : MeasurableEmbedding coords :=
  isOpenEmbedding_coords.measurableEmbedding

lemma antideriv {t₀ C t : ℝ} (ht : t ≠ 0) :
    HasDerivAt (fun t => Real.pi * (-(2 * t₀ * C) * t⁻¹ - Real.log t + t₀ ^ 2 / 2 * (t ^ 2)⁻¹))
      (Real.pi * (2 * t * t₀ * C - t ^ 2 - t₀ ^ 2) * (t ^ 3)⁻¹) t := by
  have h1 := (hasDerivAt_inv ht).const_mul (-(2 * t₀ * C))
  have h2 := Real.hasDerivAt_log ht
  have h3 := ((hasDerivAt_pow 2 t).inv (pow_ne_zero 2 ht)).const_mul (t₀ ^ 2 / 2)
  convert ((h1.sub h2).add h3).const_mul Real.pi using 1
  field_simp
  ring

theorem vol_ball (p : H3) {R : ℝ} (hR : 0 < R) :
    vol (Metric.ball p R)
      = ENNReal.ofReal (2 * Real.pi * (Real.sinh R * Real.cosh R - R)) := by
  have hp := p.pos
  set C := Real.cosh R
  set S : Set (ℂ × ℝ) := {x | 0 < x.2 ∧ ‖x.1 - p.z‖ ^ 2 < 2 * x.2 * p.t * C - x.2 ^ 2 - p.t ^ 2}
  have hS : coords '' Metric.ball p R = S := by
    ext x
    constructor
    · rintro ⟨q, hq, rfl⟩; exact ⟨q.pos, (mem_ball_iff p q hR).1 hq⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨x.1, x.2, h1⟩, (mem_ball_iff p _ hR).2 h2, rfl⟩
  have hSm : MeasurableSet S := by
    have o1 : IsOpen {x : ℂ × ℝ | 0 < x.2} := isOpen_lt continuous_const continuous_snd
    have o2 : IsOpen {x : ℂ × ℝ |
        ‖x.1 - p.z‖ ^ 2 < 2 * x.2 * p.t * C - x.2 ^ 2 - p.t ^ 2} :=
      isOpen_lt (by fun_prop) (by fun_prop)
    exact (o1.inter o2).measurableSet
  rw [vol, measurableEmbedding_coords.comap_apply, hS, coordVol, withDensity_apply _ hSm,
    ← lintegral_indicator hSm]
  have hdens : Measurable fun x : ℂ × ℝ => ENNReal.ofReal ((x.2 ^ 3)⁻¹) := by fun_prop
  rw [lintegral_prod_symm _ (hdens.indicator hSm).aemeasurable]
  -- the slices
  set a := p.t * Real.exp (-R)
  set b := p.t * Real.exp R
  have ha : 0 < a := by positivity
  have hab : a < b := mul_lt_mul_of_pos_left (Real.exp_lt_exp.2 (by linarith)) hp
  have hC : 2 * C = Real.exp R + Real.exp (-R) := by simp only [C]; rw [Real.cosh_eq]; ring
  have hee : Real.exp R * Real.exp (-R) = 1 := by rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  have hfac : ∀ t, 2 * t * p.t * C - t ^ 2 - p.t ^ 2 = (t - a) * (b - t) := by
    intro t
    have : (t - a) * (b - t) = t * p.t * (Real.exp R + Real.exp (-R)) - t ^ 2
        - p.t ^ 2 * (Real.exp R * Real.exp (-R)) := by simp only [a, b]; ring
    rw [this, hee, ← hC]; ring
  let g : ℝ → ℝ := fun t => Real.pi * (2 * t * p.t * C - t ^ 2 - p.t ^ 2) * (t ^ 3)⁻¹
  have hslice : ∀ t : ℝ, ∫⁻ z : ℂ, S.indicator (fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)) (z, t)
      = (Ioo a b).indicator (fun t => ENNReal.ofReal (g t)) t := by
    intro t
    by_cases ht : t ∈ Ioo a b
    · have ht0 : 0 < t := ha.trans ht.1
      have hpos : 0 < 2 * t * p.t * C - t ^ 2 - p.t ^ 2 := by
        rw [hfac]; exact mul_pos (sub_pos.2 ht.1) (sub_pos.2 ht.2)
      have e : ∀ z : ℂ, S.indicator (fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)) (z, t)
          = (Metric.ball p.z (√(2 * t * p.t * C - t ^ 2 - p.t ^ 2))).indicator
            (fun _ => ENNReal.ofReal ((t ^ 3)⁻¹)) z := by
        intro z
        have : (z, t) ∈ S ↔ z ∈ Metric.ball p.z (√(2 * t * p.t * C - t ^ 2 - p.t ^ 2)) := by
          rw [Metric.mem_ball, Complex.dist_eq, Real.lt_sqrt (norm_nonneg _)]
          exact ⟨fun h => h.2, fun h => ⟨ht0, h⟩⟩
        by_cases hz : (z, t) ∈ S
        · rw [Set.indicator_of_mem hz, Set.indicator_of_mem (this.1 hz)]
        · rw [Set.indicator_of_notMem hz, Set.indicator_of_notMem fun h => hz (this.2 h)]
      simp only [e]
      rw [lintegral_indicator_const Metric.isOpen_ball.measurableSet, Complex.volume_ball,
        Set.indicator_of_mem ht, ← ENNReal.ofReal_pow (Real.sqrt_nonneg _), Real.sq_sqrt hpos.le,
        ← ENNReal.ofReal_coe_nnreal, ← ENNReal.ofReal_mul hpos.le,
        ← ENNReal.ofReal_mul (by positivity)]
      congr 1
      simp only [g, NNReal.coe_real_pi]; ring
    · rw [Set.indicator_of_notMem ht]
      have e : ∀ z : ℂ, S.indicator (fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)) (z, t) = 0 := by
        intro z
        refine Set.indicator_of_notMem (fun h => ht ?_) _
        have h1 : 0 < (t - a) * (b - t) := by
          rw [← hfac]; exact lt_of_le_of_lt (sq_nonneg _) h.2
        rcases mul_pos_iff.1 h1 with h2 | h2
        · exact ⟨by linarith [h2.1], by linarith [h2.2]⟩
        · linarith [h2.1, h2.2]
      simp only [e, lintegral_zero]
  simp only [hslice]
  rw [lintegral_indicator measurableSet_Ioo]
  have hcont : ContinuousOn g (Icc a b) := by
    have : ∀ t ∈ Icc a b, t ^ 3 ≠ 0 := fun t ht => pow_ne_zero 3 (ha.trans_le ht.1).ne'
    exact ContinuousOn.mul (by fun_prop) (ContinuousOn.inv₀ (by fun_prop) this)
  have hint : IntegrableOn g (Ioo a b) :=
    (hcont.integrableOn_compact isCompact_Icc).mono_set Ioo_subset_Icc_self
  rw [← ofReal_integral_eq_lintegral_ofReal hint ((ae_restrict_iff' measurableSet_Ioo).2
    (Filter.Eventually.of_forall fun t ht => ?_))]
  swap
  · have ht0 : 0 < t := ha.trans ht.1
    have hpos : 0 < 2 * t * p.t * C - t ^ 2 - p.t ^ 2 := by
      rw [hfac]; exact mul_pos (sub_pos.2 ht.1) (sub_pos.2 ht.2)
    simp only [g, Pi.zero_apply]
    positivity
  congr 1
  rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hab.le,
    intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t =>
      Real.pi * (-(2 * p.t * C) * t⁻¹ - Real.log t + p.t ^ 2 / 2 * (t ^ 2)⁻¹))
      (fun t ht => antideriv ?_)
      (by rw [← uIcc_of_le hab.le] at hcont; exact hcont.intervalIntegrable)]
  swap
  · rw [uIcc_of_le hab.le] at ht; exact (ha.trans_le ht.1).ne'
  -- the values at the ends
  have l1 : Real.log a = Real.log p.t - R := by
    simp only [a]; rw [Real.log_mul hp.ne' (Real.exp_pos _).ne', Real.log_exp]; ring
  have l2 : Real.log b = Real.log p.t + R := by
    simp only [b]; rw [Real.log_mul hp.ne' (Real.exp_pos _).ne', Real.log_exp]
  have i1 : a⁻¹ = p.t⁻¹ * Real.exp R := by
    simp only [a]; rw [mul_inv, ← Real.exp_neg, neg_neg]
  have i2 : b⁻¹ = p.t⁻¹ * Real.exp (-R) := by
    simp only [b]; rw [mul_inv, ← Real.exp_neg]
  have hpp : p.t * p.t⁻¹ = 1 := mul_inv_cancel₀ hp.ne'
  rw [l1, l2, ← inv_pow, ← inv_pow, i1, i2, Real.sinh_eq]
  have hC' : C = (Real.exp R + Real.exp (-R)) / 2 := by linarith
  rw [hC']
  linear_combination (Real.pi * (Real.exp R + Real.exp (-R)) * (Real.exp R - Real.exp (-R))
    + Real.pi / 2 * (p.t * p.t⁻¹ + 1) * (Real.exp (-R) ^ 2 - Real.exp R ^ 2)) * hpp

end QOU.FluidDynamics.H3
