import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.ContinuousOnDpull
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `continuousOn_dpull_comp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `continuousOn_dpull_comp`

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

lemma continuousOn_dpull_comp {Q : Type*} [TopologicalSpace Q] {S : Set Q} {P u v w : Q → L} (hP : ContinuousOn P S) (hu : ContinuousOn u S)
    (hv : ContinuousOn v S) (hw : ContinuousOn w S) (h0 : ∀ q ∈ S, Φ (P q) ≠ 0) :
    ContinuousOn (fun q => dpull Φ (P q) (u q) (v q) (w q)) S :=
  (continuousOn_dpull hΦ).comp (f := fun q => (P q, u q, v q, w q)) (hP.prodMk (hu.prodMk (hv.prodMk hw))) h0

end Pull

end QOU.TripleLinking
