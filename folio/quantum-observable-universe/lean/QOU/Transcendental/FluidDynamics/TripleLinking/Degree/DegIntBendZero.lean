import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `degInt_bend_zero`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `degInt_bend_zero`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- For the difference of two curves the degree integral is Gauss's integral, up to the sign. -/
lemma degInt_bend_zero {a b : ℝ} {x y : ℝ → E3} (hx : TorusLoop a x) (hy : TorusLoop b y) :
    degInt a b (fun s t => bendMap (0, x s, y t)) = -gaussInt a b x y := by
  rw [degInt, gaussInt, rect_eq, ← integral_neg]
  obtain ⟨B, hr⟩ := ae_rect_reg hx hy
  refine integral_congr_ae ?_
  filter_upwards [hr] with c hc
  have e : ∀ u v : E3, bendMap (0, u, v) = u - v := fun u v => by simp [bendMap]
  simp only [e, (hc.1.1.sub_const (y c.2)).deriv, (hc.1.2.const_sub (x c.1)).deriv, solidForm, gauss, map_neg, dotProduct_neg]

end QOU.TripleLinking
