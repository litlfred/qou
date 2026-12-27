import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.CatOfLt

/-!
# Crossings of a disc with joined and reversed curves: `cat_of_ge`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 cat_of_ge
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

lemma cat_of_ge {t : ℝ} (h : a ≤ t) : cat a η η' t = η' (t - a) := if_neg (not_lt.2 h)

end

end MathlibExt.KhesinClosed
