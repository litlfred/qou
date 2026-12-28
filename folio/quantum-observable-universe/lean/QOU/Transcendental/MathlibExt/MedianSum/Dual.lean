import QOU.Transcendental.MathlibExt.MedianSum.Dual.ReRate

/-!
# Ray integrals of a function with a second expansion at `0`

`G(t) t^{p+2} = Σ b_m e^{-iλm/t}`: this is what a modular form gives near a cusp. In the coordinate
`s = 1/t` the ray integral is the integral of an exponential series. An integral against a function
which vanishes to order `n` at `s = 0` can be taken term by term if `Σ |b_m| m^{-n-1}` converges.

Archimedean step: T2 hasSum_dual
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- **Integration term by term**, against a function which vanishes to order `n` at `s = 0`. -/
theorem hasSum_dual {G : ℂ → ℂ} {p lam : ℝ} {b : ℕ → ℂ} (hD : DualExp G p lam b) {n : ℕ}
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (n + 1)) {β : ℝ} (hβ0 : 0 < β)
    (hβ1 : β < Real.pi) {h : ℝ → ℂ} (hm : AEStronglyMeasurable h (volume.restrict (Ioi 0))) {C : ℝ}
    (hC : ∀ s : ℝ, 0 < s → ‖h s‖ ≤ C * s ^ n) :
    HasSum (fun m : ℕ => b m * ∫ s in Ioi (0 : ℝ), exp (-(I * lam * m * exp (-(β * I)) * s)) * h s)
      (∫ s in Ioi (0 : ℝ), G (exp (zs β s)) * exp ((p + 2) * zs β s) * h s) := by
  have hl := hD.lam_pos
  have hβ := Real.sin_pos_of_pos_of_lt_pi hβ0 hβ1
  set F : ℕ → ℝ → ℂ := fun m s =>
    b m * (exp (-(I * lam * m * exp (-(β * I)) * s)) * h s) with hF
  have hbd : ∀ m : ℕ, ∀ s ∈ Ioi (0 : ℝ), ‖F m s‖ ≤
      ‖b m‖ * C * (Real.exp (-(lam * m * Real.sin β * s)) * s ^ n) := fun m s hs => by
    rw [hF]
    simp only
    rw [norm_mul, norm_mul, norm_exp, neg_re, re_mul_ofReal, re_rate]
    calc _ ≤ ‖b m‖ * (Real.exp (-(lam * m * Real.sin β * s)) * (C * s ^ n)) := by
          gcongr; exact hC s hs
      _ = _ := by ring
  have hmeas : ∀ m, AEStronglyMeasurable (F m) (volume.restrict (Ioi 0)) := fun m =>
    ((by fun_prop : Continuous fun s : ℝ =>
      exp (-(I * lam * m * exp (-(β * I)) * s))).aestronglyMeasurable.mul hm).const_mul _
  have hpos : ∀ m : ℕ, 0 < m → 0 < lam * m * Real.sin β := fun m hm => by positivity
  have hint : ∀ m, IntegrableOn (F m) (Ioi 0) := fun m => by
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp [hF, hD.zero]
    · exact ((integrable_pow_mul_exp (hpos m h0) n).const_mul _).mono' (hmeas m)
        ((ae_restrict_mem measurableSet_Ioi).mono fun s hs => hbd m s hs)
  have hsum : Summable fun m => ∫ s in Ioi (0 : ℝ), ‖F m s‖ := by
    refine Summable.of_nonneg_of_le (fun m => integral_nonneg fun s => norm_nonneg _) (fun m => ?_)
      (hb.mul_left (C * n.factorial / (lam * Real.sin β) ^ (n + 1)))
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp [hF, hD.zero]
    · refine (setIntegral_mono_on (hint m).norm ((integrable_pow_mul_exp (hpos m h0) n).const_mul _)
        measurableSet_Ioi (hbd m)).trans (le_of_eq ?_)
      rw [integral_const_mul, integral_pow_mul_exp_real (hpos m h0)]
      have : (m : ℝ) ≠ 0 := by positivity
      field_simp
      ring
  have h1 := hasSum_integral_of_summable_integral_norm hint hsum
  have h2 : ∫ s in Ioi (0 : ℝ), ∑' m, F m s =
      ∫ s in Ioi (0 : ℝ), G (exp (zs β s)) * exp ((p + 2) * zs β s) * h s := by
    refine setIntegral_congr_fun measurableSet_Ioi fun s hs => ?_
    have h3 := (hD.hasSum (zs β s) (by rwa [im_zs]) (by rwa [im_zs])).mul_right (h s)
    rw [exp_neg_zs hs] at h3
    simp only [mul_assoc] at h3 ⊢
    simpa only [hF, mul_assoc] using h3.tsum_eq
  rw [h2] at h1
  refine h1.congr_fun fun m => ?_
  rw [hF]
  exact (integral_const_mul _ _).symm

end MathlibExt.MedianSum
