import QOU.Transcendental.MathlibExt.RealizationAttach

/-!
# RealizationHomology: `quasiIso_chains_of_homotopic`

* `quasiIso_chains_of_homotopic`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X' X : TopCat.{u}}

theorem quasiIso_chains_of_homotopic (f : X' ⟶ X) (g : X ⟶ X')
    (hfg : (f ≫ g).hom.Homotopic (𝟙 X' : X' ⟶ X').hom)
    (hgf : (g ≫ f).hom.Homotopic (𝟙 X : X ⟶ X).hom) : QuasiIso ((chains k).map f) := by
  rw [quasiIso_iff]
  intro i
  rw [quasiIsoAt_iff_isIso_homologyMap]
  exact isIso_homologyMap_of_homotopic f g hfg hgf i

end TopCat
