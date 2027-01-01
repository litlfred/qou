import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.ContinuousOnAng
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.IntegrableVel
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.AeReg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.ContinuousOnComb

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: `integrable_coneForm`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

Archimedean step: T2 `integrable_coneForm`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

section Deform

variable {a b : ℝ} {x y : ℝ → E4} {p : E4} {A B D : Coef}

variable (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

include hx hy h0

lemma integrable_coneForm {σ : ℝ} (hσ : σ ∈ Icc (0 : ℝ) 1) : Integrable (coneForm x y p A B D σ) (coneMeas a b) := by
  obtain ⟨B₁, h1⟩ := hx.ae_reg
  obtain ⟨B₂, h2⟩ := hy.ae_reg
  have hm1 := ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))
  have hm2 := ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := a))
  have hm3 := ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := b))
  have q1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q3 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q4 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have hK : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  refine integrable_vel (μ := coneMeas a b) hK ?_ (U := fun q => deriv x q.2.1) (V := fun q => deriv y q.2.2)
    ((measurable_deriv x).comp (by fun_prop)) ((measurable_deriv y).comp (by fun_prop)) (B := max B₁ B₂) ?_
    (G := fun m => ang (comb x y p A.f B.f D.f σ m.1.1 m.1.2.1 m.1.2.2) (comb x y p A.f₂ B.f₂ D.f₂ σ m.1.1 m.1.2.1 m.1.2.2)
      (A.f σ m.1.1 • m.2.1) ((-B.f σ m.1.1) • m.2.2)) ?_
  · filter_upwards [q1.ae hm1, q2.ae (q3.ae hm2), q2.ae (q4.ae hm3)] with q h3 h4 h5
    exact ⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4, Ioc_subset_Icc_self h5⟩
  · filter_upwards [q2.ae (q3.ae h1), q2.ae (q4.ae h2)] with q h3 h4
    exact ⟨h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩
  · have cx : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => x m.1.2.1) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
      hx.cont.comp (by fun_prop) fun m hm => hm.1.2.1
    have cy : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => y m.1.2.2) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
      hy.cont.comp (by fun_prop) fun m hm => hm.1.2.2
    refine continuousOn_ang (continuousOn_comb A.cf B.cf D.cf continuous_const (by fun_prop) cx cy)
      (continuousOn_comb A.cf₂ B.cf₂ D.cf₂ continuous_const (by fun_prop) cx cy) ?_ ?_
      fun m hm => h0 _ hσ _ hm.1.1 _ hm.1.2.1 _ hm.1.2.2
    · exact ((A.cf.comp (continuous_const.prodMk (by fun_prop : Continuous fun m : (ℝ × ℝ × ℝ) × E4 × E4 => m.1.1))).smul
        (by fun_prop)).continuousOn
    · exact ((B.cf.comp (continuous_const.prodMk (by fun_prop : Continuous fun m : (ℝ × ℝ × ℝ) × E4 × E4 => m.1.1))).neg.smul
        (by fun_prop)).continuousOn

end Deform

end QOU.FluidDynamics.S3
