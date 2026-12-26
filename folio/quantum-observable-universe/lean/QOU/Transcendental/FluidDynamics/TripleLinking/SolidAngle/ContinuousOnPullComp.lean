import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.ContinuousOnPull
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `continuousOn_pull_comp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `continuousOn_pull_comp`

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

lemma continuousOn_pull_comp {Q : Type*} [TopologicalSpace Q] {S : Set Q} {P u v : Q → L} (hP : ContinuousOn P S) (hu : ContinuousOn u S)
    (hv : ContinuousOn v S) (h0 : ∀ q ∈ S, Φ (P q) ≠ 0) : ContinuousOn (fun q => pull Φ (P q) (u q) (v q)) S :=
  (continuousOn_pull hΦ).comp (f := fun q => (P q, u q, v q)) (hP.prodMk (hu.prodMk hv)) h0

end Pull

end QOU.TripleLinking
