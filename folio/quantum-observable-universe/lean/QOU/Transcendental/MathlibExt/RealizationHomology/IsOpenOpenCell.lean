import QOU.Transcendental.MathlibExt.RealizationHomology.RelIsoOfIso

/-!
# RealizationHomology: `isOpen_openCell`

* `openCell`: the open cell.
* `isOpen_openCell`

Archimedean step: T3 `isOpen_openCell`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

open TopCat

variable {k : Type u} [Ring k] {F' K' F K : SSet.{u}} {m : ℕ}

namespace IsAttach

variable {f' : F' ⟶ K'} {y' : K' _⦋m⦌} {f : F ⟶ K} {y : K _⦋m⦌} (h' : IsAttach f' y')
  (h : IsAttach f y) (p : F' ⟶ F) (q : K' ⟶ K) (w : f' ≫ q = p ≫ f) (hq : q.app _ y' = y)

/-- The open cell. -/
abbrev openCell (f : F ⟶ K) : Set (toTop.obj K) := (Set.range (toTop.map f))ᶜ

include h in
theorem isOpen_openCell : IsOpen (openCell f) :=
  have := h.mono
  (isClosedEmbedding_toTop_map f).isClosed_range.isOpen_compl

end IsAttach

end SSet
