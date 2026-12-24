import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `ae_rect_Ioo`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `ae_rect_Ioo`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma ae_rect_Ioo (a b : ℝ) : ∀ᵐ c ∂rectMeas a b, c.1 ∈ Ioo 0 a ∧ c.2 ∈ Ioo 0 b := by
  have h : ∀ r : ℝ, ∀ᵐ s ∂volume.restrict (Ioc 0 r), s ∈ Ioo 0 r := fun r => by
    rw [← Measure.restrict_congr_set (Ioo_ae_eq_Ioc (μ := volume) (a := (0 : ℝ)) (b := r))]
    exact ae_restrict_mem measurableSet_Ioo
  unfold rectMeas
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae (h a), Measure.quasiMeasurePreserving_snd.ae (h b)] with c h1 h2 using ⟨h1, h2⟩

end QOU.TripleLinking
