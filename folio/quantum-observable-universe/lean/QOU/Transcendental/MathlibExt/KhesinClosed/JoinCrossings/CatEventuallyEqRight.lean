import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.CatEventuallyEqLeft

/-!
# Crossings of a disc with joined and reversed curves: `cat_eventuallyEq_right`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 cat_eventuallyEq_right
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

lemma cat_eventuallyEq_right {t : ℝ} (h : a < t) :
    cat a η η' =ᶠ[𝓝 t] fun s => η' (s - a) := by
  filter_upwards [lt_mem_nhds h] with s hs using cat_of_ge hs.le

end

end MathlibExt.KhesinClosed
