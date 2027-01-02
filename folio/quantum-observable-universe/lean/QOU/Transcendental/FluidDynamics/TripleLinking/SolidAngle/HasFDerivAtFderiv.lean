import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `hasFDerivAt_fderiv`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `hasFDerivAt_fderiv`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

section Pull

variable {Φ : L → E3} (hΦ : ContDiff ℝ 2 Φ)

include hΦ

lemma hasFDerivAt_fderiv (P : L) : HasFDerivAt (fderiv ℝ Φ) (fderiv ℝ (fderiv ℝ Φ) P) P :=
  ((hΦ.fderiv_right (m := 1) le_rfl).differentiable one_ne_zero P).hasFDerivAt

end Pull

end QOU.TripleLinking
