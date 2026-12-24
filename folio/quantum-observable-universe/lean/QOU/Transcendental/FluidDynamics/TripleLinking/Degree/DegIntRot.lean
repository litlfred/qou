import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.SolidRot

/-!
# The degrees of the characteristic map of a three-component link: `degInt_rot`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `degInt_rot`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma degInt_rot (p : S3) {a b : ℝ} {G : ℝ → ℝ → E3} (h : ∀ᵐ c ∂rectMeas a b,
    DifferentiableAt ℝ (fun s => G s c.2) c.1 ∧ DifferentiableAt ℝ (G c.1) c.2) :
    degInt a b (fun s t => rotL p (G s t)) = -degInt a b G := by
  rw [degInt, degInt, rect_eq, ← integral_neg]
  refine integral_congr_ae ?_
  filter_upwards [h] with c hc
  have e1 := (rotL p).hasFDerivAt.comp_hasDerivAt c.1 hc.1.hasDerivAt
  have e2 := (rotL p).hasFDerivAt.comp_hasDerivAt c.2 hc.2.hasDerivAt
  have e1' : deriv (fun s => rotL p (G s c.2)) c.1 = _ := e1.deriv
  have e2' : deriv (fun t => rotL p (G c.1 t)) c.2 = _ := e2.deriv
  simp only [e1', e2', solid_rot]

end QOU.TripleLinking
