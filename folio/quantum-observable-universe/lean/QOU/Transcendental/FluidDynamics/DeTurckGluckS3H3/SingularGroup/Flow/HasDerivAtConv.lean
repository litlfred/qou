import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.FlowsZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.HasFlowDerivAt
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.HasFlowHasCompactSupport
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.HasFlowSupport

/-!
# Differentiation along left translations on a locally compact group: `hasDerivAt_conv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow`.

Archimedean step: T2 `hasDerivAt_conv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7 (the integrations by parts; the reduction to one point by translation is ours).
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G]
variable {ι : Type*} {E F H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

variable {g : ι → ℝ → G} {V : G → E} {V' : ι → G → E}

variable [IsTopologicalGroup G]

variable [T2Space G] [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G] {μ : Measure G}

/-- **Differentiation under the integral**: `k` is integrable on compact sets and `V` has compact support. -/
theorem hasDerivAt_conv [IsFiniteMeasureOnCompacts μ] (hg : Flows g) (h : HasFlow g V V') (hs : HasCompactSupport V)
    {k : G → E →L[ℝ] F} (hk : LocallyIntegrable k μ) (a : ι) :
    HasDerivAt (fun s => ∫ x, k x (V (g a s * x)) ∂μ) (∫ x, k x (V' a x) ∂μ) 0 := by
  obtain ⟨C, hC⟩ := (h.hasCompactSupport hg hs a).exists_bound_of_continuous (h.cont' a)
  set K : Set G := (fun p : ℝ × G => (g a p.1)⁻¹ * p.2) '' (Icc (-1) 1 ×ˢ tsupport V) with hK
  have hKc : IsCompact K := (isCompact_Icc.prod hs).image
    ((((hg.cont a).comp continuous_fst).inv).mul continuous_snd)
  have hmem : ∀ s ∈ Icc (-1 : ℝ) 1, ∀ x, g a s * x ∈ tsupport V → x ∈ K := fun s hs' x hx =>
    ⟨(s, g a s * x), ⟨hs', hx⟩, by simp⟩
  have hkm : AEStronglyMeasurable k μ := hk.aestronglyMeasurable
  have hB : Integrable (K.indicator fun x => ‖k x‖ * C) μ :=
    IntegrableOn.integrable_indicator ((hk.integrableOn_isCompact hKc).norm.mul_const C) hKc.isClosed.measurableSet
  have hm : ∀ {W : G → E}, Continuous W → ∀ s, AEStronglyMeasurable (fun x => k x (W (g a s * x))) μ := fun hW s =>
    isBoundedBilinearMap_apply.continuous.comp_aestronglyMeasurable
      (hkm.prodMk (hW.comp (continuous_const.mul continuous_id)).aestronglyMeasurable)
  have h0 : Integrable (fun x => k x (V (g a 0 * x))) μ := by
    obtain ⟨C', hC'⟩ := hs.exists_bound_of_continuous h.cont
    refine Integrable.mono' (g := K.indicator fun x => ‖k x‖ * C')
      (IntegrableOn.integrable_indicator ((hk.integrableOn_isCompact hKc).norm.mul_const C') hKc.isClosed.measurableSet) (hm h.cont 0)
      (Eventually.of_forall fun x => ?_)
    by_cases hx : x ∈ K
    · rw [indicator_of_mem hx]
      exact ((k x).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hC' _) (norm_nonneg _))
    · rw [indicator_of_notMem hx, image_eq_zero_of_notMem_tsupport fun hx' => hx (hmem 0 (by simp) x hx')]; simp
  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := μ) (F := fun s x => k x (V (g a s * x)))
    (F' := fun s x => k x (V' a (g a s * x))) (x₀ := (0 : ℝ)) (s := Metric.ball 0 1) (bound := K.indicator fun x => ‖k x‖ * C)
    (Metric.ball_mem_nhds 0 one_pos) (Eventually.of_forall fun s => hm h.cont s) h0 (hm (h.cont' a) 0)
    (Eventually.of_forall fun x s hs' => ?_) hB
    (Eventually.of_forall fun x s _ => (k x).hasFDerivAt.comp_hasDerivAt s (h.deriv_at hg a x s))
  · simpa only [hg.zero, one_mul] using key.2
  · rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_lt] at hs'
    by_cases hx : x ∈ K
    · rw [indicator_of_mem hx]
      exact ((k x).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hC _) (norm_nonneg _))
    · beta_reduce; rw [indicator_of_notMem hx, image_eq_zero_of_notMem_tsupport fun hx' =>
        hx (hmem s ⟨hs'.1.le, hs'.2.le⟩ x (h.support hg a hx')), map_zero, norm_zero]

end QOU.FluidDynamics.SingularGroup
