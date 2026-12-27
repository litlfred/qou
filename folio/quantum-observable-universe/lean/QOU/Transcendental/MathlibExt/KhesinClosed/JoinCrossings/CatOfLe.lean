import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.CatOfGe

/-!
# Crossings of a disc with joined and reversed curves: `cat_of_le`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 cat_of_le
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

lemma cat_of_le (he : η a = η' 0) {t : ℝ} (h : t ≤ a) : cat a η η' t = η t := by
  rcases h.lt_or_eq with h | rfl
  · exact cat_of_lt h
  · rw [cat_of_ge le_rfl, sub_self, he]

end

end MathlibExt.KhesinClosed
