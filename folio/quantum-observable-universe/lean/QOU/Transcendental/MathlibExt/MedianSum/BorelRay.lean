import QOU.Transcendental.MathlibExt.MedianSum.BorelRay.RayEqPolyAdd

/-!
# The ray integral is a Borel–Laplace sum

`borelRay` is the continued Borel transform: a polynomial plus the kernel sum of the binomial
remainder over the tower `iλm`. Its Laplace integral along `arg u = θ` is the ray integral along
`arg t = π/2 + arg w - θ`.

Archimedean step: T2 lap_borelRay
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- **The Borel–Laplace sum**: the Laplace integral of `borelRay` along `arg u = θ` is the ray
integral along `arg t = β`, `θ + β = π/2 + arg w`. -/
theorem lap_borelRay {G : ℂ → ℂ} (hG : RayDecay G) {p lam : ℝ} {b : ℕ → ℂ} (hD : DualExp G p lam b)
    {ℓ : ℕ} (hp : |p| ≤ ℓ) (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) {θ β : ℝ} {w : ℂ}
    (hw0 : w ≠ 0) (h : θ + β = Real.pi / 2 + w.arg) (h1 : 0 < β) (h2 : β < Real.pi)
    (hθ : Real.sin (w.arg - β) ≠ 0)
    (hk : ContinuousOn (fun t : ℝ => kerSum b (I * lam) (rem p ℓ) (t * exp (θ * I))) (Ioi 0)) :
    IntegrableOn (lapIntg (borelRay G p lam b ℓ) θ w) (Ioi 0) ∧
      lap (borelRay G p lam b ℓ) θ w = ray G (p + 1) p β w := by
  have hl := hD.lam_pos
  have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
  have hmem := neg_factor_mem hw0 hθ
  have hwn : 0 < ‖w‖ := norm_pos_iff.2 hw0
  have hdir : exp (θ * I) / I = exp ((w.arg - β : ℝ) * I) := by
    rw [div_eq_iff I_ne_zero]
    have : (θ : ℂ) = (w.arg - β : ℝ) + Real.pi / 2 := by
      rw [← ofReal_ofNat, ← ofReal_div, ← ofReal_add]; congr 1; linarith
    rw [this, add_mul, exp_add, exp_pi_div_two_mul_I]
  have hre : 0 < (exp (θ * I) / w).re := by
    have e1 : exp (θ * I) / w = ((‖w‖⁻¹ : ℝ) : ℂ) * exp ((θ - w.arg : ℝ) * I) := by
      conv_lhs => rw [← norm_mul_exp_arg_mul_I w]
      rw [ofReal_sub, sub_mul, exp_sub, ofReal_inv]
      have := exp_ne_zero (w.arg * I)
      have h3 : (‖w‖ : ℂ) ≠ 0 := by exact_mod_cast hwn.ne'
      field_simp
    rw [e1, re_ofReal_mul, exp_ofReal_mul_I_re, show θ - w.arg = Real.pi / 2 - β by linarith,
      Real.cos_pi_div_two_sub]
    positivity
  have hfac : ∀ t : ℝ, |Real.sin (w.arg - β)| ≤ ‖1 - (t : ℂ) * exp ((w.arg - β : ℝ) * I)‖ :=
    fun t => by
      have h3 := abs_im_div_norm_le (exp ((w.arg - β : ℝ) * I)) t
      rwa [norm_exp_ofReal_mul_I, div_one, exp_ofReal_mul_I_im, mul_comm] at h3
  obtain ⟨C, hC, hrem⟩ := rem_ray hp (abs_pos.2 hθ) (Real.abs_sin_le_one _)
  have hslit : ∀ t : ℝ, 0 < t → 1 - (t : ℂ) * exp ((w.arg - β : ℝ) * I) ∈ slitPlane := fun t ht =>
      by
    right
    rw [sub_im, one_im, im_ofReal_mul, exp_ofReal_mul_I_im, zero_sub, neg_ne_zero]
    exact mul_ne_zero ht.ne' hθ
  obtain ⟨j1, j2⟩ := hasSum_lap_kerSum hD.zero hl hb hre (R := rem p ℓ) (C := C)
    (fun t ht => by
      rw [hdir]
      refine (hrem _ (hfac t)).trans (le_of_eq ?_)
      rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg ht.le])
    (fun t ht => by
      rw [hdir]
      exact ((differentiableAt_rem p ℓ (hslit t ht)).continuousAt.comp
        (f := fun t : ℝ => (t : ℂ) * exp ((w.arg - β : ℝ) * I))
        (by fun_prop)).continuousWithinAt) hk
  -- the polynomial part
  have hpoly : ∀ n ∈ Finset.range ℓ, IntegrableOn
      (lapIntg (fun u => bc p n * moment G p n / n.factorial * u ^ n) θ w) (Ioi 0) := fun n _ =>
    (lap_monomial hre _ n).1
  have hsplit : lapIntg (borelRay G p lam b ℓ) θ w = fun t => (∑ n ∈ Finset.range ℓ,
      lapIntg (fun u => bc p n * moment G p n / n.factorial * u ^ n) θ w t) +
        lapIntg (kerSum b (I * lam) (rem p ℓ)) θ w t := by
    funext t
    simp only [lapIntg, borelRay]
    rw [mul_add, add_mul, Finset.mul_sum, Finset.sum_mul]
  have hP := integrable_finset_sum _ hpoly
  refine ⟨by rw [hsplit]; exact hP.add j1, ?_⟩
  have e0 : lap (borelRay G p lam b ℓ) θ w = (∑ n ∈ Finset.range ℓ, bc p n * moment G p n * w ^ n) +
      lap (kerSum b (I * lam) (rem p ℓ)) θ w := by
    rw [lap, hsplit, integral_add hP j1, integral_finset_sum _ hpoly, mul_add, Finset.mul_sum, ←
        lap]
    congr 1
    refine Finset.sum_congr rfl fun n _ => ?_
    have h3 := (lap_monomial hre (bc p n * moment G p n / n.factorial) n).2
    rw [lap] at h3
    rw [h3]
    have : (n.factorial : ℂ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
    field_simp
  rw [e0, (ray_eq_poly_add hG p ℓ h1 h2 hmem).2]
  congr 1
  -- the remainder
  have hτ : ∀ s : ℝ, w * (exp (-(β * I)) * s) =
      ((‖w‖ * s : ℝ) : ℂ) * exp ((w.arg - β : ℝ) * I) := fun s => by
    conv_lhs => rw [← norm_mul_exp_arg_mul_I w]
    rw [ofReal_sub, sub_mul, sub_eq_add_neg, exp_add]; push_cast; ring
  have k1 := hasSum_dual hD hb h1 h2 (h := fun s : ℝ =>
      exp (-(β * I)) * rem p ℓ (w * (exp (-(β * I)) * s))) (C := C * ‖w‖ ^ ℓ)
    (by
      refine ContinuousOn.aestronglyMeasurable (fun s hs' => ?_) measurableSet_Ioi
      have hs'' : 0 < s := hs'
      refine (continuousAt_const.mul (ContinuousAt.comp (g := rem p ℓ)
        (f := fun s : ℝ => w * (exp (-(β * I)) * s)) ?_ (by fun_prop))).continuousWithinAt
      refine (differentiableAt_rem p ℓ ?_).continuousAt
      show 1 - w * (exp (-(β * I)) * s) ∈ slitPlane
      rw [hτ]
      exact hslit _ (by positivity))
    (fun s hs' => by
      rw [norm_mul, show -((β : ℂ) * I) = ((-β : ℝ) : ℂ) * I by push_cast; ring,
        norm_exp_ofReal_mul_I, one_mul, show ((-β : ℝ) : ℂ) * I = -((β : ℂ) * I) by push_cast; ring,
        hτ]
      refine (hrem _ (hfac _)).trans (le_of_eq ?_)
      rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg
        (by positivity), mul_pow]
      ring)
  have k2 : ∫ x : ℝ, G (exp (x + β * I)) * exp (((p + 1 : ℝ) : ℂ) * (x + β * I)) *
      rem p ℓ (w * exp (-(x + β * I))) = ∫ s in Ioi (0 : ℝ), G (exp (zs β s)) *
        exp ((p + 2) * zs β s) * (exp (-(β * I)) * rem p ℓ (w * (exp (-(β * I)) * s))) := by
    rw [← integral_eq_exp_neg]
    refine integral_congr_ae (.of_forall fun x => ?_)
    have h3 : zs β (Real.exp (-x)) = x + β * I := by simp [zs]
    have h4 : exp (-(β * I)) * (Real.exp (-x) : ℝ) = exp (-(x + β * I)) := by
      rw [← exp_neg_zs (Real.exp_pos _), h3]
    simp only
    rw [h3, h4]
    have h5 : exp (((p + 1 : ℝ) : ℂ) * (x + β * I)) =
        (Real.exp (-x) : ℝ) * (exp ((p + 2) * (x + β * I)) * exp (-(β * I))) := by
      rw [ofReal_exp, ← exp_add, ← exp_add]; congr 1; push_cast; ring
    rw [h5]; ring
  rw [k2]
  refine (j2.congr_fun fun m => ?_).unique k1
  rcases Nat.eq_zero_or_pos m with rfl | h0
  · simp [lapIntg, hD.zero]
  · exact (lap_term (rem p ℓ) hl h0 hw0 h (b m)).symm

end MathlibExt.MedianSum
