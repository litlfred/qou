import QOU.Transcendental.MathlibExt.RealizationNormalForm

/-!
# IndiscreteSeparation: `continuous_iff`

* `continuous_iff`: a function on the realization is continuous if and only if it is so on each
  simplex.

Archimedean step: T3 `continuous_iff`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

/-- A function on the realization is continuous if and only if it is so on each simplex. -/
theorem continuous_iff {Z : Type*} [TopologicalSpace Z] (f : toTop.obj K → Z) :
    Continuous f ↔ ∀ n (x : K _⦋n⦌), Continuous fun t => f (pointOf x t) := by
  constructor
  · exact fun h n x => h.comp (charMap x).hom.continuous
  · exact fun h => continuous_def.mpr fun U hU =>
      (isOpen_iff _).mpr fun n x => hU.preimage (h n x)

end SSet
