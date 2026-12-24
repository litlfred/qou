import QOU.Transcendental.MathlibExt.PathFibration.PathContractionAuxZero

/-!
# PathFibration: `pathContraction`

* `pathContraction`: the contraction of a family of paths to the constant path.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

variable {Y y}

/-- The contraction of a family of paths to the constant path. -/
def pathContraction {Z : Type u} [TopologicalSpace Z] (a : C(Z, pathSpace Y y)) :
    C(I × Z, pathSpace Y y) :=
  ⟨fun w => ⟨(pathContractionAux a).curry w, pathContractionAux_zero a w⟩,
    Continuous.subtype_mk (pathContractionAux a).curry.continuous _⟩

end TopCat
