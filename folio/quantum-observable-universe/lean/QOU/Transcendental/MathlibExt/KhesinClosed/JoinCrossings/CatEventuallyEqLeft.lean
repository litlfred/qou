import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.DifferentiableAtShift
import MathlibExt.CurvePieces.Joined

/-!
# Crossings of a disc with joined and reversed curves: `cat_eventuallyEq_left`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 cat_eventuallyEq_left
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

lemma cat_eventuallyEq_left {t : ℝ} (h : t < a) : cat a η η' =ᶠ[𝓝 t] η := by
  filter_upwards [gt_mem_nhds h] with s hs using cat_of_lt hs

end

end MathlibExt.KhesinClosed
