import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.HasDerivAtUnitV
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.SolidScale

/-!
# The degrees of the characteristic map of a three-component link: `degInt_unitV`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `degInt_unitV`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The degree integral does not change when the map is normalised. -/
lemma degInt_unitV {a b : ℝ} {G : ℝ → ℝ → E3} (h : ∀ᵐ c ∂rectMeas a b, G c.1 c.2 ≠ 0 ∧
    DifferentiableAt ℝ (fun s => G s c.2) c.1 ∧ DifferentiableAt ℝ (G c.1) c.2) :
    degInt a b (fun s t => unitV (G s t)) = degInt a b G := by
  rw [degInt, degInt, rect_eq]
  refine integral_congr_ae ?_
  filter_upwards [h] with c hc
  obtain ⟨h0, h1, h2⟩ := hc
  obtain ⟨c₁, e1⟩ := hasDerivAt_unitV h1.hasDerivAt h0
  obtain ⟨c₂, e2⟩ := hasDerivAt_unitV h2.hasDerivAt h0
  simp only [e1.deriv, e2.deriv]
  exact solid_scale (inv_pos.2 (lt_of_le_of_ne (nrm_nonneg _) (nrm_ne h0).symm)) _ _ _ _ _

end QOU.TripleLinking
