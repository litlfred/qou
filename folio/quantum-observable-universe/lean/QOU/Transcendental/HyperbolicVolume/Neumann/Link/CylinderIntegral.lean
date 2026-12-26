import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# An integral in cylindrical coordinates

`cutoff` is a smooth function that is `0` for `s ≤ 1` and `1` for `s ≥ 2`. The integral of `2 cutoff'(ρ²) a(x, θ)` over `ℝ³`, in cylindrical
coordinates `x, ρ, θ`, is the integral of `a` over `x` and `θ`.

Archimedean step: T3 integral_cylinder
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function

/-- A smooth function that is `0` for `s ≤ 1` and `1` for `s ≥ 2`. -/
noncomputable def cutoff (s : ℝ) : ℝ := Real.smoothTransition (s - 1)

theorem contDiff_cutoff : ContDiff ℝ 2 cutoff := (Real.smoothTransition.contDiff (n := 2)).comp (contDiff_id.sub contDiff_const)

theorem cutoff_of_le {s : ℝ} (h : s ≤ 1) : cutoff s = 0 := Real.smoothTransition.zero_of_nonpos (by linarith)

theorem cutoff_of_ge {s : ℝ} (h : 2 ≤ s) : cutoff s = 1 := Real.smoothTransition.one_of_one_le (by linarith)

theorem deriv_cutoff_nonneg (s : ℝ) : 0 ≤ deriv cutoff s :=
  (Real.smoothTransition.monotone.comp fun _ _ h => sub_le_sub_right h 1).deriv_nonneg

theorem continuous_deriv_cutoff : Continuous (deriv cutoff) := contDiff_cutoff.continuous_deriv (by norm_num)

theorem deriv_cutoff_eq_zero {s : ℝ} (h : s < 1 ∨ 2 < s) : deriv cutoff s = 0 := by
  rcases h with h | h
  · have : cutoff =ᶠ[𝓝 s] fun _ => 0 := by filter_upwards [Iio_mem_nhds h] with t ht using cutoff_of_le (le_of_lt ht)
    rw [this.deriv_eq, deriv_const]
  · have : cutoff =ᶠ[𝓝 s] fun _ => 1 := by filter_upwards [Ioi_mem_nhds h] with t ht using cutoff_of_ge (le_of_lt ht)
    rw [this.deriv_eq, deriv_const]

/-- The angle around the first axis. -/
noncomputable def axisArg (y : Fin 3 → ℝ) : ℝ := Complex.arg ⟨y 1, y 2⟩

/-- **The integral in cylindrical coordinates.** -/
theorem integral_cylinder {a : ℝ → ℝ → ℂ} (ha : Continuous (uncurry a)) {M : ℝ} (ha0 : ∀ x θ, M < |x| → a x θ = 0) :
    ∫ y : Fin 3 → ℝ, ((2 * deriv cutoff (axisSq y) : ℝ) : ℂ) * a (y 0) (axisArg y) = ∫ x, ∫ θ in Ioo (-Real.pi) Real.pi, a x θ := by
  let e : (Fin 3 → ℝ) ≃ᵐ ℝ × ℝ × ℝ :=
    (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0).trans ((MeasurableEquiv.refl ℝ).prodCongr MeasurableEquiv.finTwoArrow)
  have he : MeasurePreserving e := (volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) 0).trans
    ((MeasurePreserving.id volume).prod (volume_preserving_finTwoArrow ℝ))
  have he0 : ∀ y, e y = (y 0, y 1, y 2) := fun y => rfl
  let G : ℝ × ℝ × ℝ → ℂ := fun z => ((2 * deriv cutoff (z.2.1 ^ 2 + z.2.2 ^ 2) : ℝ) : ℂ) * a z.1 (Complex.arg ⟨z.2.1, z.2.2⟩)
  have h1 : ∫ y : Fin 3 → ℝ, ((2 * deriv cutoff (axisSq y) : ℝ) : ℂ) * a (y 0) (axisArg y) = ∫ z, G z :=
    he.integral_comp e.measurableEmbedding G
  obtain ⟨B, hB⟩ : ∃ B, ∀ x θ, θ ∈ Icc (-Real.pi) Real.pi → ‖a x θ‖ ≤ B := by
    obtain ⟨B, hB⟩ := (isCompact_Icc (a := -M) (b := M) |>.prod (isCompact_Icc (a := -Real.pi) (b := Real.pi))).exists_bound_of_continuousOn
      ha.continuousOn
    refine ⟨max B 0, fun x θ hθ => ?_⟩
    by_cases hx : |x| ≤ M
    · exact (hB (x, θ) ⟨abs_le.1 hx, hθ⟩).trans (le_max_left _ _)
    · rw [ha0 x θ (not_le.1 hx), norm_zero]; exact le_max_right _ _
  obtain ⟨A, hA⟩ : ∃ A, ∀ s, |deriv cutoff s| ≤ A := by
    obtain ⟨A, hA⟩ := (isCompact_Icc (a := (1 : ℝ)) (b := 2)).exists_bound_of_continuousOn continuous_deriv_cutoff.continuousOn
    refine ⟨max A 0, fun s => ?_⟩
    by_cases hs : s ∈ Icc (1 : ℝ) 2
    · exact (hA s hs).trans (le_max_left _ _)
    · rw [deriv_cutoff_eq_zero (by by_contra hc; push_neg at hc; exact hs hc), abs_zero]; exact le_max_right _ _
  have hA0 : 0 ≤ A := (abs_nonneg _).trans (hA 0)
  have hm : Measurable G := by
    refine (Complex.measurable_ofReal.comp ((continuous_deriv_cutoff.comp (by fun_prop : Continuous fun z : ℝ × ℝ × ℝ =>
      z.2.1 ^ 2 + z.2.2 ^ 2)).measurable.const_mul 2)).mul (ha.measurable.comp (measurable_fst.prodMk (Complex.measurable_arg.comp ?_)))
    exact (Complex.measurableEquivRealProd.symm.measurable).comp measurable_snd
  have hi : Integrable G := by
    let S : Set (ℝ × ℝ × ℝ) := Icc (-M) M ×ˢ Icc (-2) 2 ×ˢ Icc (-2) 2
    have hS : IsCompact S := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
    refine (integrableOn_iff_integrable_of_support_subset (s := S) fun z hz => ?_).1
      (Measure.integrableOn_of_bounded (M := 2 * A * B) hS.measure_lt_top.ne hm.aestronglyMeasurable (Eventually.of_forall fun z => ?_))
    · have h2 : a z.1 _ ≠ 0 := right_ne_zero_of_mul hz
      have h3 : deriv cutoff (z.2.1 ^ 2 + z.2.2 ^ 2) ≠ 0 := fun h => hz (by simp [G, h])
      have h4 : z.2.1 ^ 2 + z.2.2 ^ 2 ≤ 2 := not_lt.1 fun h => h3 (deriv_cutoff_eq_zero (.inr h))
      refine ⟨abs_le.1 (not_lt.1 fun h => h2 (ha0 _ _ h)), abs_le.1 (abs_le_of_sq_le_sq (by nlinarith [sq_nonneg z.2.2]) (by norm_num)),
        abs_le.1 (abs_le_of_sq_le_sq (by nlinarith [sq_nonneg z.2.1]) (by norm_num))⟩
    · show ‖((2 * deriv cutoff (z.2.1 ^ 2 + z.2.2 ^ 2) : ℝ) : ℂ) * a z.1 _‖ ≤ _
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_two]
      have h5 := hB z.1 (Complex.arg ⟨z.2.1, z.2.2⟩) ⟨(Complex.neg_pi_lt_arg _).le, Complex.arg_le_pi _⟩
      have h6 := hA (z.2.1 ^ 2 + z.2.2 ^ 2)
      gcongr
  have h7 : ∫ r in Ioi (0 : ℝ), 2 * r * deriv cutoff (r ^ 2) = 1 := by
    have h8 : ∀ r : ℝ, HasDerivAt (fun r => cutoff (r ^ 2)) (2 * r * deriv cutoff (r ^ 2)) r := fun r => by
      have := ((contDiff_cutoff.differentiable (by norm_num) (r ^ 2)).hasDerivAt.comp r (hasDerivAt_pow 2 r))
      refine this.congr_deriv ?_
      simp; ring
    have h9 : Tendsto (fun r : ℝ => cutoff (r ^ 2)) atTop (𝓝 1) := tendsto_const_nhds.congr' (by
      filter_upwards [eventually_ge_atTop 2] with r hr using (cutoff_of_ge (by nlinarith)).symm)
    have := integral_Ioi_of_hasDerivAt_of_nonneg' (a := 0) (fun r _ => h8 r)
      (fun r hr => mul_nonneg (mul_nonneg two_pos.le (le_of_lt hr)) (deriv_cutoff_nonneg _)) h9
    rw [this, cutoff_of_le (by norm_num), sub_zero]
  rw [h1, show (volume : Measure (ℝ × ℝ × ℝ)) = volume.prod volume from rfl, integral_prod _ hi]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  show ∫ w : ℝ × ℝ, G (x, w) = _
  rw [← integral_comp_polarCoord_symm, show polarCoord.target = Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi from rfl]
  have h10 : ∀ p ∈ Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi, p.1 • G (x, polarCoord.symm p) =
      ((2 * p.1 * deriv cutoff (p.1 ^ 2) : ℝ) : ℂ) * a x p.2 := fun p hp => by
    have h11 : Complex.arg ⟨p.1 * Real.cos p.2, p.1 * Real.sin p.2⟩ = p.2 := by
      have := Complex.arg_mul_cos_add_sin_mul_I hp.1 (Ioo_subset_Ioc_self hp.2)
      convert this using 2
      apply Complex.ext <;> simp [← Complex.ofReal_cos, ← Complex.ofReal_sin]
    have h12 : (p.1 * Real.cos p.2) ^ 2 + (p.1 * Real.sin p.2) ^ 2 = p.1 ^ 2 := by
      linear_combination p.1 ^ 2 * Real.cos_sq_add_sin_sq p.2
    show p.1 • (((2 * deriv cutoff ((p.1 * Real.cos p.2) ^ 2 + (p.1 * Real.sin p.2) ^ 2) : ℝ) : ℂ) *
      a x (Complex.arg ⟨p.1 * Real.cos p.2, p.1 * Real.sin p.2⟩)) = _
    rw [h11, h12, Complex.real_smul]; push_cast; ring
  rw [setIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioo) h10, Measure.volume_eq_prod,
    setIntegral_prod_mul (fun r : ℝ => ((2 * r * deriv cutoff (r ^ 2) : ℝ) : ℂ)) (fun θ => a x θ)]
  rw [show ∫ r in Ioi (0 : ℝ), ((2 * r * deriv cutoff (r ^ 2) : ℝ) : ℂ) = 1 from (integral_ofReal (𝕜 := ℂ)).trans ((congrArg _ h7).trans Complex.ofReal_one),
    one_mul]

end QOU.HyperbolicVolume.Neumann
