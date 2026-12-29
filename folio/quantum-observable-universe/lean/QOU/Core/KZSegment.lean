import Mathlib.Algebra.Module.Defs

/-!
# QOU.Core.KZSegment — the straight segment `t ↦ (1 − t)•a + t•b`, over any ring

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration`**
(per-theorem transcendental strangler, `skills/local/qou-lean-rules.md` §7e). The definition and
its three endpoint lemmas keep their names and namespace (`KZHolonomy`). They were stated for
configurations `Fin (m + 1) → ℂ` and a real parameter; here they hold in any module `M` over any
ring `R`, and `ArtinGeneration` uses them at `R = ℝ`, `M = Fin (m + 1) → ℂ`. Continuity of the
segment and its staying in a ball are the archimedean statements and stay there.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace KZHolonomy

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]

/-- The straight segment from `a` to `b`. -/
def segMap (a b : M) (t : R) : M := (1 - t) • a + t • b

lemma segMap_zero (a b : M) : segMap a b (0 : R) = a := by simp [segMap]

lemma segMap_one (a b : M) : segMap a b (1 : R) = b := by simp [segMap]

lemma segMap_self (a : M) (t : R) : segMap a a t = a := by
  simp only [segMap, ← add_smul, sub_add_cancel, one_smul]

end KZHolonomy
