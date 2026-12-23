import QOU.Transcendental.MathlibExt.SmallChains.SdIterAffine

/-!
# SmallChains: `exists_boundary_simplex`

* `exists_boundary_simplex`
* `smallι`: the inclusion of the small chains.
* `smallRange`: the small chains, as a submodule.
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

theorem exists_boundary_simplex (n m : ℕ) (z : ((chains.{u} k).obj (simplex n)).X (m + 1))
    (hz : ((chains k).obj (simplex n)).d (m + 1) m z = 0) :
    ∃ w, ((chains k).obj (simplex n)).d (m + 2) (m + 1) w = z := by
  have := contractibleSpace_simplex.{u} n
  exact (ChainComplex.isZero_homology_succ_iff _ m).mp (isZero_homology_of_contractible m) z hz

variable (k) in
/-- The inclusion of the small chains. -/
noncomputable abbrev smallι (𝒰 : Set (Set X)) :
    (SSet.chains k).obj (small 𝒰).toSSet ⟶ (chains k).obj X := (SSet.chains k).map (small 𝒰).ι

/-- The small chains, as a submodule. -/
noncomputable def smallRange (𝒰 : Set (Set X)) (n : ℕ) : Submodule k (((chains k).obj X).X n) :=
  LinearMap.range ((smallι k 𝒰).f n).hom

end TopCat
