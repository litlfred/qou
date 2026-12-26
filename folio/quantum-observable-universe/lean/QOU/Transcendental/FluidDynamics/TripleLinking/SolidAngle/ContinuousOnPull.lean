import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `continuousOn_pull`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `continuousOn_pull`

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

lemma continuousOn_pull : ContinuousOn (fun q : L × L × L => pull Φ q.1 q.2.1 q.2.2) {q | Φ q.1 ≠ 0} := by
  have c1 : Continuous (fderiv ℝ Φ) := hΦ.continuous_fderiv two_ne_zero
  have k1 : ContinuousOn (fun q : L × L × L => bsK (Φ q.1)) {q | Φ q.1 ≠ 0} :=
    continuousOn_bsK.comp (hΦ.continuous.comp continuous_fst).continuousOn fun q hq => hq
  exact continuous_dot_cross.comp_continuousOn (k1.prodMk (((c1.comp continuous_fst).clm_apply (by fun_prop)).continuousOn.prodMk
    ((c1.comp continuous_fst).clm_apply (by fun_prop)).continuousOn))

end Pull

end QOU.TripleLinking
