import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.CountableLevel

/-!
# The linking integrals on the 3-sphere: `ae_vel_zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `ae_vel_zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

/-- At almost every pair of parameters with `x s = -y t` the velocity `x' s` is `0`. -/
lemma ae_vel_zero {a b : ℝ} {x y : ℝ → E4} (hx : Closed4 a x) (hy : Closed4 b y) :
    ∀ᵐ c ∂volume.restrict (Ioc 0 a ×ˢ Ioc 0 b), y c.2 = -x c.1 → deriv x c.1 = 0 := by
  obtain ⟨B, hB⟩ := ae_reg_pair hx hy
  let K : Set (ℝ × ℝ) := (Icc 0 a ×ˢ Icc 0 b) ∩ (fun c => x c.1 + y c.2) ⁻¹' {0}
  have hK : IsClosed K := by
    refine ContinuousOn.preimage_isClosed_of_isClosed ?_ (isClosed_Icc.prod isClosed_Icc) isClosed_singleton
    exact (hx.cont.comp (by fun_prop) fun c hc => hc.1).add (hy.cont.comp (by fun_prop) fun c hc => hc.2)
  let S : Set (ℝ × ℝ) := K ∩ {c | HasDerivAt x (deriv x c.1) c.1 ∧ deriv x c.1 ≠ 0}
  have hS : MeasurableSet S := by
    refine hK.measurableSet.inter (MeasurableSet.inter ?_ ?_)
    · have : {c : ℝ × ℝ | HasDerivAt x (deriv x c.1) c.1} = Prod.fst ⁻¹' {s | DifferentiableAt ℝ x s} := by
        ext c; exact ⟨fun h => h.differentiableAt, fun h => h.hasDerivAt⟩
      change MeasurableSet {c : ℝ × ℝ | HasDerivAt x (deriv x c.1) c.1}
      rw [this]; exact measurable_fst (measurableSet_of_differentiableAt ℝ x)
    · exact ((measurable_deriv x).comp measurable_fst) (measurableSet_singleton 0).compl
  have h0 : (volume : Measure (ℝ × ℝ)) S = 0 := by
    rw [Measure.volume_eq_prod, Measure.prod_apply_symm hS]
    refine lintegral_eq_zero_of_ae_eq_zero (Filter.Eventually.of_forall fun t => ?_)
    refine ((countable_level x (-y t)).mono fun s hs => ?_).measure_zero volume
    exact ⟨eq_neg_of_add_eq_zero_left hs.1.2, hs.2⟩
  filter_upwards [hB, ae_restrict_of_ae (measure_eq_zero_iff_ae_notMem.1 h0)] with c h1 h2 h3
  by_contra h4
  exact h2 ⟨⟨h1.1, by change x c.1 + y c.2 = 0; rw [h3, add_neg_cancel]⟩, h1.2.1.1, h4⟩

end QOU.FluidDynamics.S3
