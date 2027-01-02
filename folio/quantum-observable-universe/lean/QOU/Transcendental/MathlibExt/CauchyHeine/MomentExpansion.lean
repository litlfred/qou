import QOU.Transcendental.MathlibExt.CauchyHeine.IntegrableMoment

/-!
# The Cauchy transform and its asymptotic expansion

One step of the chain in `CauchyHeine.lean`.

With `v = 1/p`, the Cauchy transform `∫ w/(p + t)` is `∫ w v/(1 + t v)`. If `‖1 + t v‖ ≥ c > 0` for
`0 < t ≤ r`, it is `∑_{n<N} (−t)ⁿ ∫ w vⁿ⁺¹` up to a constant times `tᴺ`.

*Why.* Sum the geometric series: the remainder is `(−t)ᴺ ∫ w vᴺ⁺¹/(1 + t v)`.

Archimedean step: T2 norm_cauchy_sub_le
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory

/-- **The asymptotic expansion of a Cauchy transform.** -/
theorem norm_cauchy_sub_le {X : Type*} [MeasurableSpace X] {μ : Measure X} {w v : X → ℂ} {A c r : ℝ}
    (hw : AEStronglyMeasurable w μ) (hv : AEStronglyMeasurable v μ) (hA : 0 < A) (hc : 0 < c)
    (h : Integrable (fun x => ‖w x‖ * Real.exp (A * ‖v x‖)) μ)
    (hs : ∀ t ∈ Set.Ioc (0 : ℝ) r, ∀ᵐ x ∂μ, c ≤ ‖1 + t * v x‖) (N : ℕ) :
    ∃ C : ℝ, ∀ t ∈ Set.Ioc (0 : ℝ) r, ‖(∫ x, w x * (v x / (1 + t * v x)) ∂μ) -
      ∑ n ∈ Finset.range N, (∫ x, w x * v x ^ (n + 1) ∂μ) * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N := by
  have hm : ∀ n : ℕ, Integrable (fun x => ‖w x‖ * ‖v x‖ ^ n) μ := fun n => by
    simpa using integrable_moment hw hv h hA n
  have hi : ∀ n : ℕ, Integrable (fun x => w x * v x ^ n) μ := fun n =>
    (hm n).mono' (hw.mul (hv.pow n)) (Filter.Eventually.of_forall fun x => by simp [norm_pow])
  refine ⟨c⁻¹ * ∫ x, ‖w x‖ * ‖v x‖ ^ (N + 1) ∂μ, fun t ht => ?_⟩
  have hb : ∀ᵐ x ∂μ, ‖w x * (v x ^ (N + 1) / (1 + t * v x))‖ ≤ c⁻¹ * (‖w x‖ * ‖v x‖ ^ (N + 1)) := by
    filter_upwards [hs t ht] with x hx
    rw [norm_mul, norm_div, norm_pow, div_eq_mul_inv]
    have : ‖1 + t * v x‖⁻¹ ≤ c⁻¹ := inv_anti₀ hc hx
    calc _ ≤ ‖w x‖ * (‖v x‖ ^ (N + 1) * c⁻¹) := by gcongr
      _ = _ := by ring
  have hd : AEStronglyMeasurable (fun x => 1 + (t : ℂ) * v x) μ :=
    aestronglyMeasurable_const.add (hv.const_mul _)
  have hr : Integrable (fun x => w x * (v x ^ (N + 1) / (1 + t * v x))) μ :=
    ((hm (N + 1)).const_mul c⁻¹).mono' (hw.mul ((hv.pow (N + 1)).aemeasurable.div hd.aemeasurable).aestronglyMeasurable) hb
  have e : (fun x => w x * (v x / (1 + t * v x))) =ᵐ[μ] fun x =>
      (∑ n ∈ Finset.range N, w x * v x ^ (n + 1) * (-(t : ℂ)) ^ n) +
        (-(t : ℂ)) ^ N * (w x * (v x ^ (N + 1) / (1 + t * v x))) := by
    filter_upwards [hs t ht] with x hx
    have h0 : 1 + (t : ℂ) * v x ≠ 0 := norm_pos_iff.1 (hc.trans_le hx)
    have g : (∑ n ∈ Finset.range N, (-(t * v x)) ^ n) * (1 + t * v x) = 1 - (-(t * v x)) ^ N := by
      have := geom_sum_mul_neg (-(t * v x)) N
      rwa [sub_neg_eq_add] at this
    have g' : v x / (1 + t * v x) = (∑ n ∈ Finset.range N, v x ^ (n + 1) * (-(t : ℂ)) ^ n) +
        (-(t : ℂ)) ^ N * (v x ^ (N + 1) / (1 + t * v x)) := by
      have : (∑ n ∈ Finset.range N, v x ^ (n + 1) * (-(t : ℂ)) ^ n) =
          v x * ∑ n ∈ Finset.range N, (-(t * v x)) ^ n := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun n _ => ?_
        rw [show -((t : ℂ) * v x) = v x * -(t : ℂ) by ring, mul_pow]; ring
      rw [this, div_eq_iff h0, add_mul, mul_assoc, g, mul_assoc, div_mul_cancel₀ _ h0,
        show -((t : ℂ) * v x) = v x * -(t : ℂ) by ring, mul_pow]
      ring
    rw [g', mul_add, Finset.mul_sum]
    congr 1
    · exact Finset.sum_congr rfl fun n _ => by ring
    · ring
  rw [integral_congr_ae e, integral_add (integrable_finset_sum _ fun n _ => (hi (n + 1)).mul_const _)
    (hr.const_mul _), integral_finset_sum _ fun n _ => (hi (n + 1)).mul_const _, integral_const_mul]
  simp only [integral_mul_const, add_sub_cancel_left]
  rw [norm_mul, norm_pow, norm_neg, norm_real, Real.norm_of_nonneg ht.1.le, mul_comm]
  refine mul_le_mul_of_nonneg_right ?_ (pow_nonneg ht.1.le _)
  rw [← integral_const_mul]
  exact norm_integral_le_of_norm_le ((hm (N + 1)).const_mul c⁻¹) hb

end Complex.CauchyHeine
