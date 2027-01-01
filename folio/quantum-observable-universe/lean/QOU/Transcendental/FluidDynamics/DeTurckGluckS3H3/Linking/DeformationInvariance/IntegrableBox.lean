import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: `integrable_box`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

Archimedean step: T2 `integrable_box`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

variable {x y p A B D} (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

include hx hy in
lemma integrable_box {G : Par → ℝ} (hG : ContinuousOn G (box a b ×ˢ univ)) : Integrable (fun q => G (par x y q)) (boxMeas a b) := by
  obtain ⟨B₁, h1⟩ := hx.ae_reg
  obtain ⟨B₂, h2⟩ := hy.ae_reg
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have q1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1)) (ν := coneMeas a b)
  have q2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1)) (ν := coneMeas a b)
  have q3 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q4 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q5 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q6 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  haveI : IsFiniteMeasure (boxMeas a b) := by unfold boxMeas; infer_instance
  have hK : IsCompact (box a b) := isCompact_Icc.prod (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc))
  refine integrable_vel (μ := boxMeas a b) hK ?_ (U := fun q => deriv x q.2.2.1) (V := fun q => deriv y q.2.2.2)
    ((measurable_deriv x).comp (by fun_prop)) ((measurable_deriv y).comp (by fun_prop)) (B := max B₁ B₂) ?_ hG
  · filter_upwards [q1.ae (hm 1), q2.ae (q3.ae (hm 1)), q2.ae (q4.ae (q5.ae (hm a))), q2.ae (q4.ae (q6.ae (hm b)))] with q h3 h4 h5 h6
    exact ⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4, Ioc_subset_Icc_self h5, Ioc_subset_Icc_self h6⟩
  · filter_upwards [q2.ae (q4.ae (q5.ae h1)), q2.ae (q4.ae (q6.ae h2))] with q h3 h4
    exact ⟨h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩

end QOU.FluidDynamics.S3
