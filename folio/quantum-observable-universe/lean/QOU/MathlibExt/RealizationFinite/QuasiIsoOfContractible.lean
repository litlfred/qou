import QOU.Transcendental.MathlibExt.RealizationFinite.ConstHom

/-!
# RealizationFinite: `_root_.TopCat.quasiIso_of_contractible`

* `_root_.TopCat.quasiIso_of_contractible`: a map between contractible spaces is a
  quasi-isomorphism on singular chains.
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- A map between contractible spaces is a quasi-isomorphism on singular chains. -/
theorem _root_.TopCat.quasiIso_of_contractible {X Y : TopCat.{u}} [ContractibleSpace X]
    [ContractibleSpace Y] (f : X ⟶ Y) : QuasiIso ((TopCat.chains k).map f) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact TopCat.quasiIso_chains_of_homotopic f (TopCat.constHom _ x)
    (ContractibleSpace.homotopic _ _) (ContractibleSpace.homotopic _ _)

end SSet
