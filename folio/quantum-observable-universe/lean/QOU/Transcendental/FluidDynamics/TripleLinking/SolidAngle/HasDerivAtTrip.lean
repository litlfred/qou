import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `hasDerivAt_trip`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `hasDerivAt_trip`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

lemma hasDerivAt_trip {A B C : ℝ → E3} {A' B' C' : E3} {s : ℝ} (hA : HasDerivAt A A' s) (hB : HasDerivAt B B' s)
    (hC : HasDerivAt C C' s) : HasDerivAt (fun s => A s ⬝ᵥ (B s ⨯₃ C s))
      (A' ⬝ᵥ (B s ⨯₃ C s) + (A s ⬝ᵥ (B' ⨯₃ C s) + A s ⬝ᵥ (B s ⨯₃ C'))) s := by
  have a := hasDerivAt_pi.1 hA
  have b := hasDerivAt_pi.1 hB
  have c := hasDerivAt_pi.1 hC
  have h := (((a 0).mul (((b 1).mul (c 2)).sub ((b 2).mul (c 1)))).add ((a 1).mul (((b 2).mul (c 0)).sub ((b 0).mul (c 2))))).add
    ((a 2).mul (((b 0).mul (c 1)).sub ((b 1).mul (c 0))))
  refine (h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun r => ?_)).congr_deriv ?_
  · simp [dotProduct, crossProduct, Fin.sum_univ_three]
  · simp [dotProduct, crossProduct, Fin.sum_univ_three]; ring

end QOU.TripleLinking
