import QOU.MathlibExt.RealizationAttach.IsQuotientMapTotal

/-!
# RealizationAttach: `isOpen_punctured`

* `punctured`: the complement of the centre of the attached simplex.
* `isOpen_punctured`

Archimedean step: T3 `isOpen_punctured`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

/-- The complement of the centre of the attached simplex. -/
abbrev punctured (y : K _⦋m⦌) : Set (toTop.obj K) := {p | p ≠ pointOf y (bary m)}

omit h in
theorem isOpen_punctured (y : K _⦋m⦌) : IsOpen (punctured y) :=
  (isClosed_singleton (pointOf y (bary m))).isOpen_compl

end IsAttach

end SSet
