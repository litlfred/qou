import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.AeRectIoo
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `degInt_congr`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `degInt_congr`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma degInt_congr {a b : ℝ} {G G' : ℝ → ℝ → E3} (h : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, G s t = G' s t) :
    degInt a b G = degInt a b G' := by
  rw [degInt, degInt, rect_eq]
  refine integral_congr_ae ?_
  filter_upwards [ae_rect_Ioo a b] with c hc
  have hs := Ioo_subset_Icc_self hc.1
  have ht := Ioo_subset_Icc_self hc.2
  have e1 : (fun s => G s c.2) =ᶠ[nhds c.1] fun s => G' s c.2 := by
    filter_upwards [Ioo_mem_nhds hc.1.1 hc.1.2] with s h1 using h s (Ioo_subset_Icc_self h1) _ ht
  have e2 : G c.1 =ᶠ[nhds c.2] G' c.1 := by
    filter_upwards [Ioo_mem_nhds hc.2.1 hc.2.2] with t h1 using h _ hs t (Ioo_subset_Icc_self h1)
  simp only [h _ hs _ ht, e1.deriv_eq, e2.deriv_eq]

end QOU.TripleLinking
