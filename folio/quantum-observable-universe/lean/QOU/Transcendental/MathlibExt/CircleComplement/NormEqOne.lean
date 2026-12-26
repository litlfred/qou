import QOU.Transcendental.MathlibExt.CircleComplement.IsCoveringMap

/-!
# The complement of a great circle in S³: `norm_eq_one`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.CircleComplement`.

Archimedean step: T3 `norm_eq_one`
-/

set_option autoImplicit false

open Real Topology

namespace MathlibExt.CircleComplement

/-- The great circle `w = 0` in the unit sphere of `ℂ²`. -/
def greatCircle : Set (Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1) := {x | (x : WithLp 2 (ℂ × ℂ)).snd = 0}

theorem norm_eq_one (x : Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1) :
    ‖(x : WithLp 2 (ℂ × ℂ)).fst‖ ^ 2 + ‖(x : WithLp 2 (ℂ × ℂ)).snd‖ ^ 2 = 1 := by
  rw [← WithLp.prod_norm_sq_eq_of_L2, mem_sphere_zero_iff_norm.mp x.2, one_pow]

/-- **The complement of a great circle in `S³`** is homeomorphic to `S¹ × ℂ`, by `(z, w) ↦ (w/|w|, z/|w|)`. -/
noncomputable def complHomeo : Circle × ℂ ≃ₜ (greatCircleᶜ : Set (Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1)) where
  toFun x := ⟨⟨WithLp.toLp 2 (((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • x.2, ((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • (x.1 : ℂ)), by
      have h0 : 0 < 1 + ‖x.2‖ ^ 2 := by positivity
      rw [mem_sphere_zero_iff_norm, ← pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero,
        WithLp.prod_norm_sq_eq_of_L2]
      change ‖((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • x.2‖ ^ 2 + ‖((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • (x.1 : ℂ)‖ ^ 2 = 1
      rw [norm_smul, norm_smul, Circle.norm_coe, mul_pow, mul_pow, norm_inv, Real.norm_of_nonneg (Real.sqrt_nonneg _),
        inv_pow, Real.sq_sqrt h0.le]
      field_simp; ring⟩, by
      change ((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • (x.1 : ℂ) ≠ 0
      exact smul_ne_zero (inv_ne_zero (Real.sqrt_pos.2 (by positivity)).ne') (Circle.coe_ne_zero _)⟩
  invFun x := (⟨((‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ : ℝ) • (x.1.1 : WithLp 2 (ℂ × ℂ)).snd), by
      rw [Submonoid.unitSphere, ← SetLike.mem_coe]
      exact mem_sphere_zero_iff_norm.mpr (by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 x.2)])⟩,
    (‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ : ℝ) • (x.1.1 : WithLp 2 (ℂ × ℂ)).fst)
  left_inv x := by
    have h0 : 0 < √(1 + ‖x.2‖ ^ 2) := Real.sqrt_pos.2 (by positivity)
    have h1 : ‖((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • (x.1 : ℂ)‖ = (√(1 + ‖x.2‖ ^ 2))⁻¹ := by
      rw [norm_smul, Circle.norm_coe, mul_one, Real.norm_of_nonneg (inv_nonneg.2 h0.le)]
    refine Prod.ext (Circle.ext ?_) ?_
    · change (‖((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • (x.1 : ℂ)‖⁻¹ : ℝ) • ((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • (x.1 : ℂ) = x.1
      rw [h1, inv_inv, smul_smul, mul_inv_cancel₀ h0.ne', one_smul]
    · change (‖((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • (x.1 : ℂ)‖⁻¹ : ℝ) • ((√(1 + ‖x.2‖ ^ 2))⁻¹ : ℝ) • x.2 = x.2
      rw [h1, inv_inv, smul_smul, mul_inv_cancel₀ h0.ne', one_smul]
  right_inv x := by
    have hw : 0 < ‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖ := norm_pos_iff.2 x.2
    have h1 : √(1 + ‖(‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ : ℝ) • (x.1.1 : WithLp 2 (ℂ × ℂ)).fst‖ ^ 2) =
        ‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ := by
      rw [norm_smul, norm_inv, norm_norm, mul_pow, Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity)]
      have := norm_eq_one x.1
      field_simp
      linarith
    refine Subtype.ext (Subtype.ext (WithLp.ofLp_injective 2 (Prod.ext ?_ ?_)))
    · change ((√(1 + ‖(‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ : ℝ) • (x.1.1 : WithLp 2 (ℂ × ℂ)).fst‖ ^ 2))⁻¹ : ℝ) •
        (‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ : ℝ) • (x.1.1 : WithLp 2 (ℂ × ℂ)).fst = (x.1.1 : WithLp 2 (ℂ × ℂ)).fst
      rw [h1, inv_inv, smul_smul, mul_inv_cancel₀ hw.ne', one_smul]
    · change ((√(1 + ‖(‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ : ℝ) • (x.1.1 : WithLp 2 (ℂ × ℂ)).fst‖ ^ 2))⁻¹ : ℝ) •
        (‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ : ℝ) • (x.1.1 : WithLp 2 (ℂ × ℂ)).snd = (x.1.1 : WithLp 2 (ℂ × ℂ)).snd
      rw [h1, inv_inv, smul_smul, mul_inv_cancel₀ hw.ne', one_smul]
  continuous_toFun := by
    have h0 : ∀ x : Circle × ℂ, √(1 + ‖x.2‖ ^ 2) ≠ 0 := fun x => (Real.sqrt_pos.2 (by positivity)).ne'
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    refine (WithLp.prod_continuous_toLp 2 ℂ ℂ).comp ?_
    have h1 : Continuous fun x : Circle × ℂ => (√(1 + ‖x.2‖ ^ 2))⁻¹ := Continuous.inv₀ (by fun_prop) h0
    exact (h1.smul continuous_snd).prodMk (h1.smul (continuous_subtype_val.comp continuous_fst))
  continuous_invFun := by
    have h2 : Continuous fun x : (greatCircleᶜ : Set (Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1)) =>
        (x.1.1 : WithLp 2 (ℂ × ℂ)).ofLp :=
      (WithLp.prod_continuous_ofLp 2 ℂ ℂ).comp (continuous_subtype_val.comp continuous_subtype_val)
    have h3 : Continuous fun x : (greatCircleᶜ : Set (Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1)) =>
        ‖(x.1.1 : WithLp 2 (ℂ × ℂ)).snd‖⁻¹ :=
      Continuous.inv₀ (continuous_norm.comp (continuous_snd.comp h2)) fun x => norm_ne_zero_iff.2 x.2
    exact (Continuous.subtype_mk (h3.smul (continuous_snd.comp h2)) _).prodMk (h3.smul (continuous_fst.comp h2))

end MathlibExt.CircleComplement
