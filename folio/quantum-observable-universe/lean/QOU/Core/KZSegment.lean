import Mathlib.LinearAlgebra.Complex.Module

/-!
# QOU.Core.KZSegment — the straight segment between two configurations

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration`**
(per-theorem transcendental strangler, `skills/local/qou-lean-rules.md` §7e). The definition
`segMap a b t = (1 − t)•a + t•b` of the segment between two configurations `a b : Fin (m + 1) → ℂ`
and its three endpoint lemmas keep their names, namespace (`KZHolonomy`) and statements. They are
finite: they use only the real scalar action on `ℂ`. Continuity of the segment and its staying in
a ball are the archimedean statements and stay in `ArtinGeneration`.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace KZHolonomy

variable {m : ℕ}

/-- The straight segment from `a` to `b`. -/
noncomputable def segMap (a b : Fin (m + 1) → ℂ) (t : ℝ) : Fin (m + 1) → ℂ := (1 - t) • a + t • b

lemma segMap_zero (a b : Fin (m + 1) → ℂ) : segMap a b 0 = a := by simp [segMap]

lemma segMap_one (a b : Fin (m + 1) → ℂ) : segMap a b 1 = b := by simp [segMap]

lemma segMap_self (a : Fin (m + 1) → ℂ) (t : ℝ) : segMap a a t = a := by
  simp only [segMap, ← add_smul, sub_add_cancel, one_smul]

end KZHolonomy
