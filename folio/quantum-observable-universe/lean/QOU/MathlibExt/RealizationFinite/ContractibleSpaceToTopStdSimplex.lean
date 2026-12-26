import QOU.Transcendental.MathlibExt.RealizationHomology

/-!
# RealizationFinite: `toTopStdSimplex`

* `toTopStdSimplex`: the realization of the standard simplex is the simplex.
* `contractibleSpace_toTop_stdSimplex`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- The realization of the standard simplex is the simplex. -/
noncomputable def toTopStdSimplex (m : ℕ) : toTop.{u}.obj Δ[m] ≅ TopCat.simplex.{u} m :=
  toTopSimplex.app ⦋m⦌

theorem contractibleSpace_toTop_stdSimplex (m : ℕ) : ContractibleSpace (toTop.{u}.obj Δ[m]) :=
  have := TopCat.contractibleSpace_simplex.{u} m
  (TopCat.homeoOfIso (toTopStdSimplex.{u} m)).contractibleSpace

end SSet
