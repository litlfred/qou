import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.CrossesAtCat

/-!
# Crossings of a disc with joined and reversed curves: `det3_neg`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 det3_neg
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M E3} {G : ℂ → M} {a a' : ℝ}
  {η η' : ℝ → E3} {X X' : Finset (ℂ × ℝ)}

lemma det3_neg (p q v : E3) : det3 p q (-v) = -det3 p q v := by
  simp only [det3_expand, Pi.neg_apply]; ring

end

end MathlibExt.KhesinClosed
