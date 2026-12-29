import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.ContinuousOnCat

/-!
# Crossings of a disc with joined and reversed curves: `continuousOn_rev`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 continuousOn_rev
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

lemma continuousOn_rev [TopologicalSpace Y] (h : ContinuousOn η (Icc 0 a)) :
    ContinuousOn (rev a η) (Icc 0 a) :=
  h.comp (f := fun t => a - t) (by fun_prop) fun t ht => ⟨by linarith [ht.2], by linarith [ht.1]⟩

end

end MathlibExt.KhesinClosed
