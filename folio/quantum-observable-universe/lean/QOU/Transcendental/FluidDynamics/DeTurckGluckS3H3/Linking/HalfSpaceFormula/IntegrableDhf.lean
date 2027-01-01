import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.AeReg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.ContinuousOnDhf

/-!
# The linking integral in hyperbolic 3-space: `integrable_dhf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `integrable_dhf`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

section Curves

variable {a b : ℝ} {x y : ℝ → Fin 3 → ℝ} (hx : MathlibExt.GaussLinking.ClosedCurve a x) (hy : MathlibExt.GaussLinking.ClosedCurve b y)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, x s ≠ y t) (px : ∀ s, 0 < x s 2) (py : ∀ t, 0 < y t 2)

include hx hy hd px py

lemma integrable_dhf : Integrable (fun c : ℝ × ℝ => dhf (x c.1) (y c.2) (deriv x c.1) (deriv y c.2))
    ((volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b))) := by
  obtain ⟨B₁, h1⟩ := ae_reg hx
  obtain ⟨B₂, h2⟩ := ae_reg hy
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have q1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  refine S3.integrable_vel (K := Icc 0 a ×ˢ Icc 0 b) (isCompact_Icc.prod isCompact_Icc) ?_ (U := fun c => deriv x c.1)
    (V := fun c => deriv y c.2) ((measurable_deriv x).comp measurable_fst) ((measurable_deriv y).comp measurable_snd) (B := max B₁ B₂) ?_
    (G := fun m => dhf (x m.1.1) (y m.1.2) m.2.1 m.2.2) ?_
  · filter_upwards [q1.ae (hm a), q2.ae (hm b)] with c h3 h4 using ⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4⟩
  · filter_upwards [q1.ae h1, q2.ae h2] with c h3 h4 using ⟨h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩
  · exact continuousOn_dhf (hx.cont.comp (by fun_prop) fun m hm => hm.1.1) (hy.cont.comp (by fun_prop) fun m hm => hm.1.2) (by fun_prop)
      (fun m hm => hd _ hm.1.1 _ hm.1.2) (fun _ _ => px _) (fun _ _ => py _) (by fun_prop)

end Curves

end QOU.FluidDynamics.H3
