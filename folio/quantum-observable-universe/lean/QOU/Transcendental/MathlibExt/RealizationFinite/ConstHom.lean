import QOU.Transcendental.MathlibExt.RealizationFinite.Homotopic

/-!
# RealizationFinite: `_root_.TopCat.constHom`

* `_root_.TopCat.constHom`: the constant map.
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- The constant map. -/
def _root_.TopCat.constHom {X : TopCat.{u}} (Y : TopCat.{u}) (x : X) : Y ⟶ X :=
  TopCat.ofHom (ContinuousMap.const _ x)

end SSet
