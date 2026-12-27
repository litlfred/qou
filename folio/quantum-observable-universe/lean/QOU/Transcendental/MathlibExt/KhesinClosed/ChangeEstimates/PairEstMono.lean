import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment

/-!
# Estimates under a change of charts: `PairEst.mono`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 PairEst.mono
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

section compact

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
  [NormedSpace ℝ W]

/-- The Taylor estimates for a pair of points. -/
def PairEst (f : V → W) (C : ℝ) (x y : V) : Prop :=
  ‖f x - f y‖ ≤ C * ‖x - y‖ ∧ ‖fderiv ℝ f x‖ ≤ C ∧
    ‖fderiv ℝ f x - fderiv ℝ f y‖ ≤ C * ‖x - y‖ ∧
      ‖f x - f y - fderiv ℝ f x (x - y)‖ ≤ C * ‖x - y‖ ^ 2

lemma PairEst.mono {f : V → W} {C D : ℝ} {x y : V} (h : PairEst f C x y) (hCD : C ≤ D) :
    PairEst f D x y :=
  ⟨h.1.trans (by gcongr), h.2.1.trans hCD, h.2.2.1.trans (by gcongr), h.2.2.2.trans (by gcongr)⟩

end compact

end MathlibExt.KhesinClosed
