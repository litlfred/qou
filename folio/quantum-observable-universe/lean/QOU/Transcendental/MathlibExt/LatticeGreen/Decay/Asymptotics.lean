import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-!
# Decay of the lattice Green function

The Green function is the time integral of the heat kernel (`green_eq`). In dimension `d ≥ 3` it
decays like `|x|^(2-d)`, with the exact constant (`Frame.tendsto_green`).
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- `∫ s^(-d/2) exp (-b / s) ds`, with `s^(-d/2)` written as `√(1/s)^d`. -/
theorem integral_sqrt_inv {d : ℕ} (hd : 3 ≤ d) {b : ℝ} (hb : 0 < b) :
    IntegrableOn (fun s : ℝ => √(s⁻¹) ^ d * exp (-(b / s))) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), √(s⁻¹) ^ d * exp (-(b / s)) =
        (1 / b) ^ ((d : ℝ) / 2 - 1) * Gamma ((d : ℝ) / 2 - 1) := by
  have hd' : (3 : ℝ) ≤ d := by exact_mod_cast hd
  set g : ℝ → ℝ := fun v => v ^ ((d : ℝ) / 2 - 1 - 1) * exp (-(b * v))
  have e : EqOn (fun s : ℝ => (|(-1 : ℝ)| * s ^ ((-1 : ℝ) - 1)) • g (s ^ (-1 : ℝ)))
      (fun s : ℝ => √(s⁻¹) ^ d * exp (-(b / s))) (Ioi 0) := by
    intro s hs
    have hs' : 0 < s := hs
    simp only [g, smul_eq_mul, abs_neg, abs_one, one_mul]
    rw [← mul_assoc]
    congr 1
    · rw [← rpow_mul hs'.le, ← rpow_add hs', sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul
        (inv_nonneg.2 hs'.le), inv_rpow hs'.le, ← rpow_neg hs'.le]
      congr 1; ring
    · rw [rpow_neg_one, div_eq_mul_inv]
  have hg : IntegrableOn g (Ioi 0) := by
    have := integrableOn_rpow_mul_exp_neg_mul_rpow (p := 1) (s := (d : ℝ) / 2 - 1 - 1)
      (by linarith) one_pos hb
    simpa [g] using this
  constructor
  · exact ((integrableOn_Ioi_comp_rpow_iff g (by norm_num : (-1 : ℝ) ≠ 0)).2 hg).congr_fun e
      measurableSet_Ioi
  · rw [← setIntegral_congr_fun measurableSet_Ioi e, integral_comp_rpow_Ioi g (by norm_num)]
    exact integral_rpow_mul_exp_neg_mul_Ioi (by linarith) hb

namespace Walk

variable (W : Walk ℝ ι)

/-- **The Green function** `(2π)^(-d) ∫ cos (x · θ) / ψ(θ) dθ`. -/
noncomputable def green (x : ι → ℤ) : ℝ :=
  ((2 * π) ^ Fintype.card ι)⁻¹ * ∫ θ in zone ι, cos (dot x θ) / W.symb θ

theorem continuous_heat (x : ι → ℤ) : Continuous fun t => W.heat t x := by
  unfold heat
  refine continuous_const.mul (continuous_parametric_integral_of_continuous
    (f := fun t θ => exp (-(t * W.symb θ)) * cos (dot x θ)) ?_ isCompact_zone)
  simp only [Function.uncurry_def]; fun_prop

theorem abs_heat_le_zero {t : ℝ} (x : ι → ℤ) : |W.heat t x| ≤ W.heat t 0 := by
  rw [heat, heat, abs_mul, abs_of_pos (by positivity)]
  refine mul_le_mul_of_nonneg_left (abs_integral_le_integral_abs.trans ?_) (by positivity)
  refine setIntegral_mono_on ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) measurableSet_zone fun θ _ => ?_
  rw [abs_mul, abs_of_pos (exp_pos _)]
  refine mul_le_mul_of_nonneg_left ?_ (exp_pos _).le
  simpa [dot] using abs_cos_le_one _

/-- In dimension at least three the heat kernel is integrable in time. -/
theorem integrableOn_heat [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    IntegrableOn (fun t => W.heat t x) (Ioi 0) := by
  have hd' : (3 : ℝ) ≤ Fintype.card ι := by exact_mod_cast hd
  obtain ⟨C, hC, h⟩ := W.heat_zero_le
  have h1 : IntegrableOn (fun t => W.heat t x) (Ioc 0 1) :=
    ((W.continuous_heat x).continuousOn.integrableOn_compact isCompact_Icc).mono_set
      Ioc_subset_Icc_self
  have h2 : IntegrableOn (fun t => W.heat t x) (Ioi 1) := by
    refine Integrable.mono' ((integrableOn_Ioi_rpow_of_lt
      (a := -((Fintype.card ι : ℝ) / 2)) (by linarith) one_pos).const_mul C)
      (W.continuous_heat x).aestronglyMeasurable
      ((ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun t ht => ?_))
    have ht0 : 0 < t := one_pos.trans ht
    refine (W.abs_heat_le_zero x).trans ((h t ht0).trans (le_of_eq ?_))
    rw [sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul (inv_nonneg.2 ht0.le), inv_rpow ht0.le,
      ← rpow_neg ht0.le]
    congr 2; ring
  rw [← Ioc_union_Ioi_eq_Ioi (zero_le_one (α := ℝ))]
  exact h1.union h2

theorem integral_exp_symb (c : ℝ) : ∫ t in Ioi (0 : ℝ), exp (-(t * c)) = c⁻¹ ∨ c < 0 := by
  rcases lt_trichotomy c 0 with h | rfl | h
  · exact Or.inr h
  · left; simp [measureReal_def]
  · left
    have := integral_rpow_mul_exp_neg_mul_Ioi one_pos h
    simpa [mul_comm] using this

/-- The integrand is integrable over time and the zone together. -/
theorem integrable_uncurry [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    Integrable (Function.uncurry fun (t : ℝ) (θ : ι → ℝ) =>
      exp (-(t * W.symb θ)) * cos (dot x θ))
      ((volume.restrict (Ioi 0)).prod (volume.restrict (zone ι))) := by
  have hc : Continuous fun p : ℝ × (ι → ℝ) => exp (-(p.1 * W.symb p.2)) * cos (dot x p.2) := by
    fun_prop
  refine (integrable_prod_iff hc.aestronglyMeasurable).2
    ⟨ae_of_all _ fun t => (Continuous.continuousOn
    (by simp only; fun_prop)).integrableOn_compact isCompact_zone, ?_⟩
  refine Integrable.mono' ((W.integrableOn_heat hd 0).const_mul ((2 * π) ^ Fintype.card ι))
    (Continuous.aestronglyMeasurable ?_) (ae_of_all _ fun t => ?_)
  · refine continuous_parametric_integral_of_continuous
      (f := fun t θ => ‖exp (-(t * W.symb θ)) * cos (dot x θ)‖) ?_ isCompact_zone
    simp only [Function.uncurry_def]; fun_prop
  · rw [norm_of_nonneg (integral_nonneg fun _ => norm_nonneg _), heat, ← mul_assoc,
      mul_inv_cancel₀ (by positivity), one_mul]
    refine setIntegral_mono_on ((Continuous.continuousOn
      (by simp only; fun_prop)).integrableOn_compact
      isCompact_zone) ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) measurableSet_zone fun θ _ => ?_
    simp only
    rw [norm_mul, norm_eq_abs, abs_of_pos (exp_pos _)]
    refine mul_le_mul_of_nonneg_left ?_ (exp_pos _).le
    simpa [dot] using abs_cos_le_one _

theorem integral_exp_mul_cos (x : ι → ℤ) (θ : ι → ℝ) :
    ∫ t in Ioi (0 : ℝ), exp (-(t * W.symb θ)) * cos (dot x θ) = cos (dot x θ) / W.symb θ := by
  rw [integral_mul_const, (integral_exp_symb (W.symb θ)).resolve_right
    (not_lt.2 (W.symb_nonneg θ)), div_eq_inv_mul]

/-- **The Green function is the time integral of the heat kernel.** -/
theorem green_eq [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    W.green x = ∫ t in Ioi (0 : ℝ), W.heat t x := by
  simp only [heat, green]
  rw [integral_const_mul]
  congr 1
  rw [integral_integral_swap (W.integrable_uncurry hd x)]
  exact integral_congr_ae (ae_of_all _ fun θ => (W.integral_exp_mul_cos x θ).symm)

variable {W} (F : W.Frame)

namespace Frame

/-- The rescaled Gaussian. -/
noncomputable def gauss (s : ℝ) : ℝ := ((2 * π) ^ Fintype.card ι)⁻¹ *
  (|LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|⁻¹ *
    (√(2 * π / s) ^ Fintype.card ι * exp (-(1 / (2 * s)))))

theorem rad_pow_mul_heat (x : ι → ℤ) (hx : 0 < F.rad x) (s : ℝ) :
    F.rad x ^ Fintype.card ι * W.heat (s * F.rad x ^ 2) x = ((2 * π) ^ Fintype.card ι)⁻¹ *
      ∫ u, W.resc s (F.rad x) u * cos (pair ((F.rad x)⁻¹ • castVec x) u) := by
  have h := Measure.integral_comp_inv_smul (volume : Measure (ι → ℝ))
    (fun θ => (zone ι).indicator (fun θ => exp (-(s * F.rad x ^ 2 * W.symb θ))) θ *
      cos (dot x θ)) (F.rad x)
  rw [Module.finrank_fintype_fun_eq_card, abs_of_pos (by positivity), smul_eq_mul] at h
  rw [heat, mul_left_comm]
  congr 1
  have e : ∫ θ in zone ι, exp (-(s * F.rad x ^ 2 * W.symb θ)) * cos (dot x θ) =
      ∫ θ, (zone ι).indicator (fun θ => exp (-(s * F.rad x ^ 2 * W.symb θ))) θ *
        cos (dot x θ) := by
    rw [← integral_indicator measurableSet_zone]
    refine integral_congr_ae (ae_of_all _ fun θ => ?_)
    simp only [indicator]; split_ifs <;> simp
  rw [e, ← h]
  refine integral_congr_ae (ae_of_all _ fun u => ?_)
  simp only [resc, dot_eq_pair, pair_smul_left, pair_smul_right]

theorem integrable_resc [DecidableEq ι] (W : Walk ℝ ι) {s r : ℝ} (hs : 0 < s) (hr : 0 < r) :
    Integrable (W.resc s r) := by
  obtain ⟨c, hc, h⟩ := W.symb_lower
  obtain ⟨hi, -⟩ := integral_gauss (ι := ι) (mul_pos hs hc)
  refine hi.mono' (((Measurable.indicator (Continuous.measurable (by fun_prop))
    measurableSet_zone).comp (measurable_const_smul _)).aestronglyMeasurable)
    (ae_of_all _ fun u => W.abs_resc_le hs h r hr u)

/-- **Local limit theorem**, uniform in the direction of `x`. -/
theorem abs_sub_gauss_le [DecidableEq ι] {s : ℝ} (hs : 0 < s) (x : ι → ℤ) (hx : 0 < F.rad x) :
    |F.rad x ^ Fintype.card ι * W.heat (s * F.rad x ^ 2) x - F.gauss s| ≤
      ((2 * π) ^ Fintype.card ι)⁻¹ *
        ∫ u, |W.resc s (F.rad x) u - exp (-(s / 2 * W.quad u))| := by
  have h1 : sq (F.B ((F.rad x)⁻¹ • castVec x)) = 1 := by
    rw [map_smul, sq_smul, ← rad_sq, ← mul_pow, inv_mul_cancel₀ hx.ne', one_pow]
  have h2 := F.integral_quad_cos hs ((F.rad x)⁻¹ • castVec x)
  rw [h1] at h2
  have hq : Integrable fun u => exp (-(s / 2 * W.quad u)) := W.integrable_quad hs
  have hr := integrable_resc W hs hx
  have hcos {f : (ι → ℝ) → ℝ} (hf : Integrable f) :
      Integrable fun u => f u * cos (pair ((F.rad x)⁻¹ • castVec x) u) :=
    hf.mono (hf.aestronglyMeasurable.mul (Continuous.aestronglyMeasurable
      (f := fun u => cos (pair ((F.rad x)⁻¹ • castVec x) u)) (by fun_prop)))
      (ae_of_all _ fun u => by
        rw [Pi.mul_apply, norm_mul]
        exact mul_le_of_le_one_right (norm_nonneg _) (abs_cos_le_one _))
  rw [rad_pow_mul_heat F x hx, gauss, ← h2, ← mul_sub, abs_mul, abs_of_pos (by positivity),
    ← integral_sub (hcos hr) (hcos hq)]
  refine mul_le_mul_of_nonneg_left (abs_integral_le_integral_abs.trans ?_) (by positivity)
  refine integral_mono ((hcos hr).sub (hcos hq)).norm (hr.sub hq).norm fun u => ?_
  beta_reduce
  rw [← sub_mul, abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _)

theorem tendsto_rad [DecidableEq ι] : Tendsto F.rad cofinite atTop := by
  refine tendsto_atTop.2 fun R => ?_
  rw [eventually_cofinite]
  simp only [not_le]
  obtain ⟨C, hC⟩ := F.B.symm.toLinearMap.toContinuousLinearMap.isBoundedLinearMap.bound
  obtain ⟨N, hN⟩ := exists_nat_ge (C * R)
  refine (Finite.pi' fun _ : ι => finite_Icc (-(N : ℤ)) N).subset fun x hx => ?_
  have hx' : F.rad x < R := hx
  have h1 : ‖F.B (castVec x)‖ ≤ F.rad x := by
    refine (pi_norm_le_iff_of_nonneg (F.rad_nonneg x)).2 fun i => abs_le_sqrt ?_
    exact Finset.single_le_sum (f := fun i => F.B (castVec x) i ^ 2)
      (fun _ _ => sq_nonneg _) (Finset.mem_univ i)
  have h2 := hC.2 (F.B (castVec x))
  have h3 : ‖(castVec x : ι → ℝ)‖ ≤ N := by
    have e : F.B.symm.toLinearMap.toContinuousLinearMap (F.B (castVec x)) = castVec x :=
      F.B.symm_apply_apply _
    rw [e] at h2
    exact (h2.trans (mul_le_mul_of_nonneg_left (h1.trans hx'.le) hC.1.le)).trans hN
  have h4 (i : ι) : |x i| ≤ N := by
    have := (norm_le_pi_norm (castVec x) i).trans h3
    simp only [castVec, norm_eq_abs] at this
    exact_mod_cast this
  exact fun i => abs_le.1 (h4 i)

/-- The contribution of short times is negligible. -/
theorem tendsto_short [DecidableEq ι] :
    Tendsto (fun x => F.rad x ^ (Fintype.card ι - 2) * ∫ t in Ioc 0 (F.rad x), W.heat t x)
      cofinite (𝓝 0) := by
  obtain ⟨ε, hε, h⟩ := F.exists_bound
  have hlim : Tendsto (fun r : ℝ => r ^ (Fintype.card ι - 2) * (r * exp (-(ε * r)))) atTop
      (𝓝 0) := by
    have h1 := ((tendsto_pow_mul_exp_neg_atTop_nhds_zero (Fintype.card ι - 2 + 1)).comp
      (tendsto_id.const_mul_atTop hε)).const_mul ((ε ^ (Fintype.card ι - 2 + 1))⁻¹)
    rw [mul_zero] at h1
    refine h1.congr fun r => ?_
    simp only [Function.comp, id]
    rw [mul_pow, ← mul_assoc, ← mul_assoc, inv_mul_cancel₀ (by positivity), one_mul]; ring
  refine squeeze_zero_norm' ?_ (hlim.comp F.tendsto_rad)
  filter_upwards [F.tendsto_rad.eventually_gt_atTop 0] with x hx
  rw [norm_mul, norm_of_nonneg (by positivity : 0 ≤ F.rad x ^ (Fintype.card ι - 2))]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  have h2 := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Ioc 0 (F.rad x))
    (f := fun t => W.heat t x) (C := exp (-(ε * F.rad x))) measure_Ioc_lt_top fun t ht => by
      refine (h t ht.1 x hx).trans ?_
      rw [max_eq_right ht.2, show ε * F.rad x ^ 2 / F.rad x = ε * F.rad x by field_simp]
      exact mul_le_of_le_one_right (exp_pos _).le (W.heat_zero_le_one ht.1.le)
  refine h2.trans (le_of_eq ?_)
  rw [measureReal_def, Real.volume_Ioc, sub_zero, ENNReal.toReal_ofReal hx.le, mul_comm]

/-- The contribution of long times tends to the integral of the Gaussian. -/
theorem tendsto_long [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) :
    Tendsto (fun x => ∫ s in Ioi (0 : ℝ), (Ioi (F.rad x)⁻¹).indicator
        (fun s => F.rad x ^ Fintype.card ι * W.heat (s * F.rad x ^ 2) x) s)
      cofinite (𝓝 (∫ s in Ioi (0 : ℝ), F.gauss s)) := by
  refine Tendsto.mono_left ?_ F.tendsto_rad.le_comap
  have hrad : Tendsto F.rad (comap F.rad atTop) atTop := tendsto_comap
  obtain ⟨ε, hε, h⟩ := F.exists_bound
  obtain ⟨C, hC, h0⟩ := W.heat_zero_le
  refine tendsto_integral_filter_of_dominated_convergence
    (fun s => C * (√(s⁻¹) ^ Fintype.card ι * exp (-(ε / s))))
    (Eventually.of_forall fun x => ?_) ?_ ((integral_sqrt_inv hd hε).1.const_mul C) ?_
  · exact (Measurable.indicator (Continuous.measurable (continuous_const.mul
      ((W.continuous_heat x).comp (by fun_prop)))) measurableSet_Ioi).aestronglyMeasurable
  · filter_upwards [hrad.eventually_gt_atTop 0] with x hx
    refine (ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun s hs => ?_)
    have hs0 : 0 < s := hs
    rw [indicator]
    split_ifs with hsx
    · have ht : 0 < s * F.rad x ^ 2 := by positivity
      have h1 : F.rad x ≤ s * F.rad x ^ 2 := by
        have := mul_le_mul_of_nonneg_right (le_of_lt hsx) (sq_nonneg (F.rad x))
        rwa [show (F.rad x)⁻¹ * F.rad x ^ 2 = F.rad x by field_simp] at this
      have h2 := h _ ht x hx
      rw [max_eq_left h1, show ε * F.rad x ^ 2 / (s * F.rad x ^ 2) = ε / s by field_simp] at h2
      have h3 := h0 _ ht
      have e : F.rad x * √((s * F.rad x ^ 2)⁻¹) = √(s⁻¹) := by
        rw [mul_inv, sqrt_mul (inv_nonneg.2 hs0.le), sqrt_inv (F.rad x ^ 2), sqrt_sq hx.le]
        field_simp
      rw [norm_mul, norm_of_nonneg (by positivity : 0 ≤ F.rad x ^ Fintype.card ι), norm_eq_abs]
      calc _ ≤ F.rad x ^ Fintype.card ι * (exp (-(ε / s)) *
            (C * √((s * F.rad x ^ 2)⁻¹) ^ Fintype.card ι)) :=
            mul_le_mul_of_nonneg_left (h2.trans (mul_le_mul_of_nonneg_left h3 (exp_pos _).le))
              (by positivity)
        _ = C * ((F.rad x * √((s * F.rad x ^ 2)⁻¹)) ^ Fintype.card ι * exp (-(ε / s))) := by
            rw [mul_pow]; ring
        _ = _ := by rw [e]
    · rw [norm_zero]; positivity
  · refine (ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun s hs => ?_)
    have hs0 : 0 < s := hs
    have h1 := ((W.tendsto_resc hs0).comp hrad).const_mul
      ((2 * π) ^ Fintype.card ι)⁻¹
    rw [mul_zero] at h1
    have h2 : Tendsto (fun x => F.rad x ^ Fintype.card ι * W.heat (s * F.rad x ^ 2) x)
        (comap F.rad atTop)
        (𝓝 (F.gauss s)) := by
      rw [tendsto_iff_norm_sub_tendsto_zero]
      refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ h1
      filter_upwards [hrad.eventually_gt_atTop 0] with x hx
      exact F.abs_sub_gauss_le hs0 x hx
    refine h2.congr' ?_
    filter_upwards [hrad.eventually_gt_atTop s⁻¹] with x hx
    rw [indicator_of_mem]
    exact inv_lt_of_inv_lt₀ hs0 hx

theorem integral_gauss_eq (hd : 3 ≤ Fintype.card ι) : ∫ s in Ioi (0 : ℝ), F.gauss s =
    Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * π ^ ((Fintype.card ι : ℝ) / 2) *
      |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|) := by
  have hdet : 0 < |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))| :=
    abs_pos.2 F.A.isUnit_det'.ne_zero
  have e (s : ℝ) : F.gauss s = ((2 * π) ^ Fintype.card ι)⁻¹ *
      (|LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|⁻¹ * √(2 * π) ^ Fintype.card ι) *
      (√(s⁻¹) ^ Fintype.card ι * exp (-(1 / 2 / s))) := by
    rw [gauss, div_eq_mul_inv (2 * π) s, sqrt_mul (by positivity), mul_pow, div_div]; ring
  simp only [e]
  rw [integral_const_mul, (integral_sqrt_inv hd (by norm_num : (0 : ℝ) < 1 / 2)).2]
  have e1 : √(2 * π) ^ Fintype.card ι * √(2 * π) ^ Fintype.card ι =
      (2 * π) ^ Fintype.card ι := by
    rw [← mul_pow, mul_self_sqrt (by positivity)]
  have e2 : √(2 * π) ^ Fintype.card ι =
      (2 : ℝ) ^ ((Fintype.card ι : ℝ) / 2) * π ^ ((Fintype.card ι : ℝ) / 2) := by
    rw [sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul (by positivity),
      mul_rpow (by norm_num) pi_pos.le]
    congr 2 <;> ring
  have e3 : (1 / (1 / 2) : ℝ) ^ ((Fintype.card ι : ℝ) / 2 - 1) =
      (2 : ℝ) ^ ((Fintype.card ι : ℝ) / 2) / 2 := by
    rw [one_div_one_div, rpow_sub_one (by norm_num)]
  have h2 : (0 : ℝ) < 2 ^ ((Fintype.card ι : ℝ) / 2) := by positivity
  have hp : 0 < π ^ ((Fintype.card ι : ℝ) / 2) := by positivity
  rw [← e1, e3, e2]
  field_simp

/-- **Decay of the lattice Green function.** In dimension `d ≥ 3`, with `|x|` the length in the
inverse of the quadratic form of the walk,
`|x|^(d-2) G(x) → Γ(d/2 - 1) / (2 π^(d/2) |det A|)`. -/
theorem tendsto_green [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) :
    Tendsto (fun x => F.rad x ^ (Fintype.card ι - 2) * W.green x) cofinite
      (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * π ^ ((Fintype.card ι : ℝ) / 2) *
        |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|))) := by
  rw [← F.integral_gauss_eq hd, ← zero_add (∫ s in Ioi (0 : ℝ), F.gauss s)]
  refine (F.tendsto_short.add (F.tendsto_long hd)).congr' ?_
  filter_upwards [F.tendsto_rad.eventually_gt_atTop 0] with x hx
  have hi := W.integrableOn_heat hd x
  have hsp := setIntegral_union (Ioc_disjoint_Ioi_same (a := 0) (b := F.rad x))
    measurableSet_Ioi (hi.mono_set Ioc_subset_Ioi_self) (hi.mono_set (Ioi_subset_Ioi hx.le))
  rw [Ioc_union_Ioi_eq_Ioi hx.le] at hsp
  rw [W.green_eq hd, hsp, mul_add]
  congr 1
  rw [setIntegral_indicator measurableSet_Ioi, Ioi_inter_Ioi, max_eq_right (by positivity),
    integral_const_mul, integral_comp_mul_right_Ioi (fun t => W.heat t x) _ (by positivity),
    show (F.rad x)⁻¹ * F.rad x ^ 2 = F.rad x by field_simp, smul_eq_mul, ← mul_assoc]
  congr 1
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (show 2 ≤ Fintype.card ι by omega)
  rw [hk, Nat.add_sub_cancel_left, pow_add]
  field_simp

end Frame

end Walk

end LatticeWalk.Decay
