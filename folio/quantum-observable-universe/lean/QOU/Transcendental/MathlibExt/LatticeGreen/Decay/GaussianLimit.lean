import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol

/-!
# The Gaussian limit of the heat kernel

In coordinates in which the quadratic form of the walk is a sum of squares (`Walk.Frame`), the heat
kernel obeys an exponential bound in both regimes of time (`Frame.exists_bound`), and its rescaled
integrand tends to a Gaussian in `L¹` (`tendsto_resc`).
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- The real pairing. -/
def pair (x θ : ι → ℝ) : ℝ := ∑ i, x i * θ i

/-- A lattice vector as a real vector. -/
def toReal (x : ι → ℤ) : ι → ℝ := fun i => x i

theorem dot_eq_pair (x : ι → ℤ) (θ : ι → ℝ) : dot x θ = pair (toReal x) θ := rfl

@[fun_prop] theorem continuous_pair (x : ι → ℝ) : Continuous (pair x) := by unfold pair; fun_prop

theorem pair_smul_left (c : ℝ) (x θ : ι → ℝ) : pair (c • x) θ = c * pair x θ := by
  simp [pair, Finset.mul_sum, mul_assoc]

theorem pair_smul_right (c : ℝ) (x θ : ι → ℝ) : pair x (c • θ) = c * pair x θ := by
  simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem pair_self (x : ι → ℝ) : pair x x = sq x := by simp [pair, sq, pow_two]

theorem sq_smul (c : ℝ) (x : ι → ℝ) : sq (c • x) = c ^ 2 * sq x := by
  simp [sq, mul_pow, Finset.mul_sum]

theorem abs_pair_le (x θ : ι → ℝ) : |pair x θ| ≤ √(sq x) * √(sq θ) := by
  rw [← sqrt_mul (sq_nonneg' x), ← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt (Finset.sum_mul_sq_le_sq_mul_sq _ _ _)

/-- The Fourier transform of a standard Gaussian. -/
theorem integral_gauss_cos {s : ℝ} (hs : 0 < s) (c : ι → ℝ) :
    ∫ v : ι → ℝ, exp (-(s / 2 * sq v)) * cos (pair c v) =
      √(2 * π / s) ^ Fintype.card ι * exp (-(sq c / (2 * s))) := by
  have hb : 0 < ((s / 2 : ℝ) : ℂ).re := by rw [Complex.ofReal_re]; positivity
  have h := congrArg Complex.re (GaussianFourier.integral_cexp_neg_mul_sum_add hb
    fun i => (c i : ℂ) * Complex.I)
  have hi := GaussianFourier.integrable_cexp_neg_mul_sum_add hb fun i => (c i : ℂ) * Complex.I
  refine Eq.trans ?_ (((integral_re hi).trans h).trans ?_)
  · refine integral_congr_ae (ae_of_all _ fun v => ?_)
    beta_reduce
    have e : -((s / 2 : ℝ) : ℂ) * ∑ i, (v i : ℂ) ^ 2 + ∑ i, (c i : ℂ) * Complex.I * v i =
        ((-(s / 2 * sq v) : ℝ) : ℂ) + (pair c v : ℝ) * Complex.I := by
      simp only [sq, pair]; push_cast
      rw [Finset.sum_mul]
      congr 1
      · ring
      · exact Finset.sum_congr rfl fun _ _ => by ring
    rw [e, RCLike.re_eq_complex_re, Complex.exp_re]
    simp
  · have e1 : ((π : ℂ) / ((s / 2 : ℝ) : ℂ)) ^ (Fintype.card ι / 2 : ℂ) =
        ((√(2 * π / s) ^ Fintype.card ι : ℝ) : ℂ) := by
      rw [show (π : ℂ) / ((s / 2 : ℝ) : ℂ) = ((2 * π / s : ℝ) : ℂ) by push_cast; field_simp,
        show (Fintype.card ι / 2 : ℂ) = ((Fintype.card ι / 2 : ℝ) : ℂ) by push_cast; rfl,
        ← Complex.ofReal_cpow (by positivity), sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul
        (by positivity)]
      congr 2; ring
    have e2 : (∑ i, ((c i : ℂ) * Complex.I) ^ 2) / (4 * ((s / 2 : ℝ) : ℂ)) =
        ((-(sq c / (2 * s)) : ℝ) : ℂ) := by
      simp only [mul_pow, Complex.I_sq, sq]
      push_cast
      rw [← Finset.sum_mul]
      field_simp; ring
    rw [e1, e2, ← Complex.ofReal_exp, ← Complex.ofReal_mul, Complex.ofReal_re]

/-- Linear change of variables. -/
theorem integral_comp_linearEquiv [DecidableEq ι] (A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) (F : (ι → ℝ) → ℝ) :
    ∫ u, F (A u) = |LinearMap.det (A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|⁻¹ * ∫ v, F v := by
  have hd : LinearMap.det (A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) ≠ 0 := A.isUnit_det'.ne_zero
  have h := Measure.map_linearMap_addHaar_eq_smul_addHaar (volume : Measure (ι → ℝ)) hd
  have h2 := integral_map_equiv (μ := volume)
    A.toContinuousLinearEquiv.toHomeomorph.toMeasurableEquiv F
  refine h2.symm.trans ?_
  change ∫ v, F v ∂(Measure.map (A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) volume) = _
  rw [h, integral_smul_measure, ENNReal.toReal_ofReal (abs_nonneg _), abs_inv, smul_eq_mul]

namespace Walk

variable (W : Walk ι)

/-- Coordinates in which the quadratic form of the walk is the sum of squares: `quad θ = |A θ|²`,
with the dual map `B` on positions. -/
structure Frame where
  /-- the map on angles -/
  A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)
  /-- the dual map on positions -/
  B : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)
  quad_eq : ∀ θ, W.quad θ = sq (A θ)
  pair_eq : ∀ x θ, pair (B x) (A θ) = pair x θ

variable {W} (F : W.Frame)

namespace Frame

/-- The length of a lattice vector in the inverse of the quadratic form. -/
noncomputable def rad (x : ι → ℤ) : ℝ := √(sq (F.B (toReal x)))

theorem rad_nonneg (x : ι → ℤ) : 0 ≤ F.rad x := sqrt_nonneg _

theorem rad_sq (x : ι → ℤ) : F.rad x ^ 2 = sq (F.B (toReal x)) := Real.sq_sqrt (sq_nonneg' _)

/-- The Fourier transform of the Gaussian of the walk. -/
theorem integral_quad_cos [DecidableEq ι] {s : ℝ} (hs : 0 < s) (e : ι → ℝ) :
    ∫ u : ι → ℝ, exp (-(s / 2 * W.quad u)) * cos (pair e u) =
      |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|⁻¹ *
        (√(2 * π / s) ^ Fintype.card ι * exp (-(sq (F.B e) / (2 * s)))) := by
  rw [← integral_gauss_cos hs, ← integral_comp_linearEquiv F.A]
  simp only [F.quad_eq, F.pair_eq]

/-- The exponential bound with a tilt of size `a` in the direction of `x`. -/
theorem abs_heat_le [DecidableEq ι] {t a M : ℝ} (ht : 0 ≤ t) (ha : 0 ≤ a) (x : ι → ℤ)
    (hM : ∀ y ∈ W.w.support, F.rad y ≤ M) (h1 : a * F.rad x * M ≤ 1) (h2 : a * t ≤ 1 / 2) :
    |W.heat t x| ≤ exp (-(a * F.rad x ^ 2 / 2)) * W.heat t 0 := by
  obtain ⟨l, hl⟩ : ∃ l, l = a • F.A.symm (F.B (toReal x)) := ⟨_, rfl⟩
  have e1 (y : ι → ℤ) : dot y l = a * pair (F.B (toReal y)) (F.B (toReal x)) := by
    rw [dot_eq_pair, hl, pair_smul_right, ← F.pair_eq, F.A.apply_symm_apply]
  have e2 : W.quad l = a ^ 2 * F.rad x ^ 2 := by
    rw [hl, quad_smul, F.quad_eq, F.A.apply_symm_apply, rad_sq]
  refine (W.abs_heat_le ht x l fun y hy => ?_).trans
    (mul_le_mul_of_nonneg_right (exp_le_exp.2 ?_) (W.heat_zero_nonneg t))
  · rw [e1, abs_mul, abs_of_nonneg ha]
    calc a * |pair (F.B (toReal y)) (F.B (toReal x))| ≤ a * (F.rad y * F.rad x) :=
          mul_le_mul_of_nonneg_left (abs_pair_le _ _) ha
      _ ≤ a * (M * F.rad x) := by
          have := mul_le_mul_of_nonneg_right (hM y hy) (F.rad_nonneg x)
          exact mul_le_mul_of_nonneg_left this ha
      _ ≤ 1 := by linarith
  · rw [e1, e2, pair_self, ← rad_sq]
    have := mul_le_mul_of_nonneg_right h2 (mul_nonneg ha (sq_nonneg (F.rad x)))
    nlinarith

/-- **The two regimes of the exponential bound.** -/
theorem exists_bound [DecidableEq ι] : ∃ ε > 0, ∀ t > 0, ∀ x, 0 < F.rad x →
    |W.heat t x| ≤ exp (-(ε * F.rad x ^ 2 / max t (F.rad x))) * W.heat t 0 := by
  have hS : 0 ≤ ∑ y ∈ W.w.support, F.rad y := Finset.sum_nonneg fun y _ => F.rad_nonneg y
  obtain ⟨M, hM0, hM⟩ : ∃ M > 0, ∀ y ∈ W.w.support, F.rad y ≤ M :=
    ⟨1 + ∑ y ∈ W.w.support, F.rad y, by linarith, fun y hy =>
      (Finset.single_le_sum (fun z _ => F.rad_nonneg z) hy).trans (by linarith)⟩
  obtain ⟨ε, hε, hε1, hε2⟩ : ∃ ε > 0, ε ≤ 1 / 2 ∧ ε * M ≤ 1 := by
    refine ⟨min (1 / 2) (1 / M), lt_min (by norm_num) (one_div_pos.2 hM0), min_le_left _ _, ?_⟩
    exact (mul_le_mul_of_nonneg_right (min_le_right _ _) hM0.le).trans
      (one_div_mul_cancel hM0.ne').le
  refine ⟨ε / 2, half_pos hε, fun t ht x hx => ?_⟩
  have hm : 0 < max t (F.rad x) := lt_max_of_lt_left ht
  have h1 : ε / max t (F.rad x) * F.rad x ≤ ε := by
    rw [div_mul_eq_mul_div, div_le_iff₀ hm]
    exact mul_le_mul_of_nonneg_left (le_max_right _ _) hε.le
  have h2 : ε / max t (F.rad x) * t ≤ ε := by
    rw [div_mul_eq_mul_div, div_le_iff₀ hm]
    exact mul_le_mul_of_nonneg_left (le_max_left _ _) hε.le
  have h := F.abs_heat_le ht.le (a := ε / max t (F.rad x)) (div_pos hε hm).le x hM
    ((mul_le_mul_of_nonneg_right h1 hM0.le).trans hε2) (h2.trans hε1)
  have e : ε / max t (F.rad x) * F.rad x ^ 2 / 2 = ε / 2 * F.rad x ^ 2 / max t (F.rad x) := by ring
  rwa [e] at h

end Frame

/-! ### The Gaussian limit -/

theorem tendsto_one_sub_cos (a : ℝ) :
    Tendsto (fun r : ℝ => r ^ 2 * (1 - cos (r⁻¹ * a))) atTop (𝓝 (a ^ 2 / 2)) := by
  have h : ∀ᶠ r : ℝ in atTop, |r ^ 2 * (1 - cos (r⁻¹ * a)) - a ^ 2 / 2| ≤
      a ^ 4 * (5 / 96) * (r⁻¹) ^ 2 := by
    filter_upwards [eventually_ge_atTop (max 1 |a|)] with r hr
    have h1 : 1 ≤ r := (le_max_left _ _).trans hr
    have h0 : 0 < r := by linarith
    have h2 : |r⁻¹ * a| ≤ 1 := by
      rw [abs_mul, abs_of_pos (inv_pos.2 h0), inv_mul_le_iff₀ h0, mul_one]
      exact (le_max_right _ _).trans hr
    have h3 := cos_bound h2
    have e : r ^ 2 * (1 - cos (r⁻¹ * a)) - a ^ 2 / 2 =
        -(r ^ 2 * (cos (r⁻¹ * a) - (1 - (r⁻¹ * a) ^ 2 / 2))) := by
      field_simp; ring
    rw [e, abs_neg, abs_mul, abs_of_pos (by positivity : 0 < r ^ 2)]
    refine (mul_le_mul_of_nonneg_left h3 (by positivity)).trans (le_of_eq ?_)
    rw [← abs_pow, abs_of_nonneg (by positivity)]
    field_simp
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) h ?_
  simpa using ((tendsto_inv_atTop_zero (𝕜 := ℝ)).pow 2).const_mul (a ^ 4 * (5 / 96))

theorem tendsto_symb (u : ι → ℝ) :
    Tendsto (fun r : ℝ => r ^ 2 * W.symb (r⁻¹ • u)) atTop (𝓝 (W.quad u / 2)) := by
  simp only [symb, quad, Finset.mul_sum, Finset.sum_div, dot_smul]
  refine tendsto_finset_sum _ fun y _ => ?_
  have := (tendsto_one_sub_cos (dot y u)).const_mul (W.w y)
  refine (this.congr fun r => by ring).trans (le_of_eq (by congr 1; ring))

/-- The rescaled integrand. -/
noncomputable def resc (W : Walk ι) (s r : ℝ) (u : ι → ℝ) : ℝ :=
  (zone ι).indicator (fun θ => exp (-(s * r ^ 2 * W.symb θ))) (r⁻¹ • u)

theorem abs_resc_le (W : Walk ι) {s c : ℝ} (hs : 0 < s)
    (h : ∀ θ ∈ zone ι, c * sq θ ≤ W.symb θ) (r : ℝ) (hr : 0 < r) (u : ι → ℝ) :
    |W.resc s r u| ≤ exp (-(s * c * sq u)) := by
  rw [resc, Set.indicator]
  split_ifs with hz
  · rw [abs_of_pos (exp_pos _), exp_le_exp, neg_le_neg_iff]
    have := mul_le_mul_of_nonneg_left (h _ hz) (by positivity : 0 ≤ s * r ^ 2)
    rw [sq_smul] at this
    refine le_trans (le_of_eq ?_) this
    field_simp
  · simpa using (exp_pos _).le

theorem integrable_quad [DecidableEq ι] (W : Walk ι) {s : ℝ} (hs : 0 < s) :
    Integrable fun u => exp (-(s / 2 * W.quad u)) := by
  obtain ⟨c, hc, h⟩ := W.quad_lower
  have hD : (0 : ℝ) < Fintype.card ι + 1 := by positivity
  refine (integral_gauss (ι := ι) (b := s / 2 * (c / (Fintype.card ι + 1)))
    (by positivity)).1.mono' (Continuous.aestronglyMeasurable (by fun_prop))
    (ae_of_all _ fun u => ?_)
  rw [norm_eq_abs, abs_of_pos (exp_pos _), exp_le_exp, neg_le_neg_iff, mul_assoc]
  refine mul_le_mul_of_nonneg_left (le_trans ?_ (h u)) (by positivity)
  rw [div_mul_eq_mul_div, div_le_iff₀ hD, mul_assoc]
  refine mul_le_mul_of_nonneg_left ((sq_le u).trans ?_) hc.le
  nlinarith [sq_nonneg ‖u‖]

/-- **The rescaled integrand tends to the Gaussian in `L¹`.** -/
theorem tendsto_resc [DecidableEq ι] (W : Walk ι) {s : ℝ} (hs : 0 < s) :
    Tendsto (fun r : ℝ => ∫ u, |W.resc s r u - exp (-(s / 2 * W.quad u))|) atTop (𝓝 0) := by
  obtain ⟨c, hc, h⟩ := W.symb_lower
  obtain ⟨hi, -⟩ := integral_gauss (ι := ι) (mul_pos hs hc)
  -- the limit integrand obeys the same bound
  have hb := W.abs_resc_le hs h
  have hlim (u : ι → ℝ) : Tendsto (fun r : ℝ => W.resc s r u) atTop
      (𝓝 (exp (-(s / 2 * W.quad u)))) := by
    have h1 : Tendsto (fun r : ℝ => exp (-(s * (r ^ 2 * W.symb (r⁻¹ • u))))) atTop
        (𝓝 (exp (-(s * (W.quad u / 2))))) :=
      (continuous_exp.tendsto _).comp ((W.tendsto_symb u).const_mul s).neg
    rw [show s / 2 * W.quad u = s * (W.quad u / 2) by ring]
    refine h1.congr' ?_
    filter_upwards [eventually_ge_atTop (max 1 ‖u‖)] with r hr
    have hr1 : 1 ≤ r := (le_max_left _ _).trans hr
    have hr0 : 0 < r := by linarith
    have hz : r⁻¹ • u ∈ zone ι := fun i _ => by
      have h2 : |r⁻¹ * u i| ≤ 1 := by
        rw [abs_mul, abs_of_pos (inv_pos.2 hr0), inv_mul_le_iff₀ hr0, mul_one]
        exact (norm_le_pi_norm u i).trans ((le_max_right _ _).trans hr)
      have h3 := abs_le.1 h2
      have h4 := one_le_pi_div_two
      exact ⟨by simp only [Pi.smul_apply, smul_eq_mul]; linarith [h3.1],
        by simp only [Pi.smul_apply, smul_eq_mul]; linarith [h3.2]⟩
    rw [resc, Set.indicator_of_mem hz]; congr 2; ring
  have hb' (u : ι → ℝ) : exp (-(s / 2 * W.quad u)) ≤ exp (-(s * c * sq u)) :=
    le_of_tendsto (hlim u) ((eventually_gt_atTop 0).mono fun r hr =>
      (le_abs_self _).trans (hb r hr u))
  have hm (r : ℝ) : Measurable (W.resc s r) :=
    (Measurable.indicator (by fun_prop) measurableSet_zone).comp (measurable_const_smul _)
  have := tendsto_integral_filter_of_dominated_convergence (μ := volume) (l := atTop)
    (F := fun r u => |W.resc s r u - exp (-(s / 2 * W.quad u))|) (f := fun _ => (0 : ℝ))
    (fun u => 2 * exp (-(s * c * sq u)))
    (Eventually.of_forall fun r => 
      (((hm r).sub (Continuous.measurable (by fun_prop))).norm).aestronglyMeasurable)
    ((eventually_gt_atTop 0).mono fun r hr => ae_of_all _ fun u => by
      rw [norm_eq_abs, abs_abs]
      refine (abs_sub _ _).trans ?_
      rw [abs_of_pos (exp_pos (-(s / 2 * W.quad u)))]
      linarith [hb r hr u, hb' u])
    (hi.const_mul 2)
    (ae_of_all _ fun u => by
      have := ((hlim u).sub_const (exp (-(s / 2 * W.quad u)))).abs
      simpa using this)
  simpa using this

end Walk

end LatticeWalk.Decay
