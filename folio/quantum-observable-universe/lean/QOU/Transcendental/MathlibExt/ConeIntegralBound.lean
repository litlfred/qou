import QOU.Transcendental.MathlibExt.ConeIntegralBound.LintegralCompRayLe

/-!
# The mean of the cone operators is bounded for the integral norm

Let `K` be a compact convex subset of a real normed space of finite dimension `d`, with a
translation-invariant measure `μ`, and let `η` be a form that is continuous on `K`.  Then the
integral over the points `x ∈ K` and the vertices `p ∈ K` of the norm of the cone of `η` with vertex
`p` at `x` is at most `2ᵈ diam(K) μ(K)` times the integral of `‖η‖` over `K`.  For a single vertex
`p` there is no such bound.

* `Poincare.lintegral_comp_ray_le`: the change of variables.
* `Poincare.lintegral_cone_le`: the bound.

Archimedean step: T3 `Poincare.lintegral_cone_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ENNReal

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {μ : Measure E} [μ.IsAddHaarMeasure]

variable [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- **The mean of the cone operators is bounded for the integral norm.** -/
theorem lintegral_cone_le {K : Set E} (hK : IsCompact K) (hKc : Convex ℝ K)
    {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F} (hη : ContinuousOn η K) {R : ℝ}
    (hR : ∀ x ∈ K, ∀ p ∈ K, ‖x - p‖ ≤ R) :
    ∫⁻ x in K, ∫⁻ p in K, ‖cone p η x‖ₑ ∂μ ∂μ ≤
      ENNReal.ofReal R * (μ K * (2 ^ Module.finrank ℝ E * ∫⁻ y in K, ‖η y‖ₑ ∂μ)) := by
  let g : E → ℝ≥0∞ := K.indicator fun y => ‖η y‖ₑ
  have hg : Measurable g := by
    have he : g = Function.extend ((↑) : K → E) (fun y => ‖η y‖ₑ) 0 := by
      funext y
      by_cases hy : y ∈ K
      · exact (indicator_of_mem hy _).trans
          (Subtype.val_injective.extend_apply (fun y : K => ‖η y‖ₑ) 0 ⟨y, hy⟩).symm
      · refine (indicator_of_notMem hy _).trans (Function.extend_apply' (fun y : K => ‖η y‖ₑ) (0 : E → ℝ≥0∞) y ?_).symm
        rintro ⟨z, rfl⟩
        exact hy z.2
    rw [he]
    exact (MeasurableEmbedding.subtype_coe hK.measurableSet).measurable_extend
      (continuousOn_iff_continuous_restrict.1 hη).enorm.measurable measurable_const
  have hgK : ∫⁻ y, g y ∂μ = ∫⁻ y in K, ‖η y‖ₑ ∂μ := lintegral_indicator hK.measurableSet _
  have : IsFiniteMeasure (μ.restrict K) := ⟨by simpa using hK.measure_lt_top⟩
  have hm : Measurable fun z : (E × E) × ℝ => g (ray z.1.2 (z.1.1, z.2)) :=
    hg.comp (Continuous.measurable (by unfold ray; fun_prop))
  have h₁ {x p : E} (hx : x ∈ K) (hp : p ∈ K) : ‖cone p η x‖ₑ ≤
      ENNReal.ofReal R * ∫⁻ t in Ioc (0 : ℝ) 1, g (ray p (x, t)) := by
    unfold cone
    rw [intervalIntegral.integral_of_le zero_le_one, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine (enorm_integral_le_lintegral_enorm _).trans
      (setLIntegral_mono' measurableSet_Ioc fun t ht => ?_)
    have hr : ray p (x, t) ∈ K := ray_mem (hKc.starConvex hp) hx ⟨ht.1.le, ht.2⟩
    rw [show g (ray p (x, t)) = ‖η (ray p (x, t))‖ₑ from indicator_of_mem hr _]
    rw [← ofReal_norm_eq_enorm, ← ofReal_norm_eq_enorm, ← ENNReal.ofReal_mul
      ((norm_nonneg _).trans (hR x hx p hp))]
    refine ENNReal.ofReal_le_ofReal ?_
    have h₂ : ‖(η (ray p (x, t))).curryLeft (x - p)‖ ≤ ‖η (ray p (x, t))‖ * ‖x - p‖ := by
      rw [← ContinuousAlternatingMap.norm_curryLeft (η (ray p (x, t)))]
      exact (η (ray p (x, t))).curryLeft.le_opNorm _
    refine (norm_smul_le (t ^ n) ((η (ray p (x, t))).curryLeft (x - p))).trans ?_
    rw [Real.norm_of_nonneg (pow_nonneg ht.1.le n)]
    refine (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ ht.1.le ht.2)).trans (h₂.trans ?_)
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_right (hR x hx p hp) (norm_nonneg _)
  calc _ ≤ ∫⁻ x in K, ∫⁻ p in K, ENNReal.ofReal R * (∫⁻ t in Ioc (0 : ℝ) 1, g (ray p (x, t))) ∂μ ∂μ :=
        setLIntegral_mono' hK.measurableSet fun x hx => setLIntegral_mono' hK.measurableSet
          fun p hp => h₁ hx hp
    _ = ENNReal.ofReal R * ∫⁻ x in K, ∫⁻ p in K, (∫⁻ t in Ioc (0 : ℝ) 1, g (ray p (x, t))) ∂μ ∂μ := by
        rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        exact lintegral_congr fun x => lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
    _ ≤ _ := by
        refine mul_le_mul_left' ?_ _
        have h₃ : ∫⁻ x in K, ∫⁻ p in K, (∫⁻ t in Ioc (0 : ℝ) 1, g (ray p (x, t))) ∂μ ∂μ =
            ∫⁻ t in Ioc (0 : ℝ) 1, ∫⁻ x in K, ∫⁻ p in K, g (ray p (x, t)) ∂μ ∂μ := by
          have h₄ (x : E) : ∫⁻ p in K, (∫⁻ t in Ioc (0 : ℝ) 1, g (ray p (x, t))) ∂μ =
              ∫⁻ t in Ioc (0 : ℝ) 1, ∫⁻ p in K, g (ray p (x, t)) ∂μ :=
            lintegral_lintegral_swap (hm.comp
              ((measurable_const.prodMk measurable_fst).prodMk measurable_snd)).aemeasurable
          simp only [h₄]
          refine lintegral_lintegral_swap (Measurable.aemeasurable ?_)
          exact Measurable.lintegral_prod_right' (f := fun w : (E × ℝ) × E => g (ray w.2 (w.1.1, w.1.2)))
            (hm.comp ((measurable_fst.fst.prodMk measurable_snd).prodMk measurable_fst.snd))
        rw [h₃, ← hgK]
        refine (lintegral_mono fun t =>
          lintegral_comp_ray_le (μ := μ) hg K t hK.measure_lt_top.ne).trans_eq ?_
        rw [lintegral_const, Measure.restrict_apply_univ, Real.volume_Ioc, sub_zero,
          ENNReal.ofReal_one, mul_one]

end MathlibExt.Poincare
