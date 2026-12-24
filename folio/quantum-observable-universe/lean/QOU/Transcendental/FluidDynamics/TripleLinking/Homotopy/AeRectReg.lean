import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.AeReg
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs

/-!
# The degree integral of a map of a torus is a homotopy invariant: `ae_rect_reg`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `ae_rect_reg`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

lemma ae_rect_reg {a b : ℝ} {x : ℝ → E} {y : ℝ → E'} (hx : TorusLoop a x) (hy : TorusLoop b y) :
    ∃ B : ℝ, ∀ᵐ c ∂rectMeas a b, (HasDerivAt x (deriv x c.1) c.1 ∧ HasDerivAt y (deriv y c.2) c.2) ∧
      ‖deriv x c.1‖ ≤ B ∧ ‖deriv y c.2‖ ≤ B := by
  obtain ⟨B₁, h1⟩ := hx.ae_reg
  obtain ⟨B₂, h2⟩ := hy.ae_reg
  refine ⟨max B₁ B₂, ?_⟩
  unfold rectMeas
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae h1, Measure.quasiMeasurePreserving_snd.ae h2] with c h3 h4
  exact ⟨⟨h3.1, h4.1⟩, h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩

end QOU.TripleLinking
