import QOU.Transcendental.MathlibExt.Subdivision.ChainsMapToSing

set_option backward.isDefEq.respectTransparency false

/-!
# Subdivision: `chains_map_gen`

* `chainsFree`: singular chains of degree `n` are free on the topological simplex.
* `chains_map_gen`

Archimedean step: T3 `chains_map_gen`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

variable (k) in
/-- Singular chains of degree `n` are free on the topological simplex. -/
noncomputable def chainsFree (n : ℕ) :
    AcyclicModels.FreeOn (AcyclicModels.deg (chains k) n) (simplex.{u} n) where
  gen := SSet.single (K := toSSet.obj _) (toSing (𝟙 _))
  basis X := (SSet.chainsBasis (toSSet.obj X) n).reindex Equiv.ulift
  basis_apply X f := by
    refine (Module.Basis.reindex_apply _ _ _).trans ((SSet.chainsBasis_apply (k := k) _).trans ?_)
    refine Eq.trans ?_ (chains_map_toSing (k := k) (𝟙 _) f).symm
    rw [Category.id_comp]
    rfl

theorem chains_map_gen (f : simplex.{u} n ⟶ X) :
    ((chains k).map f).f n (chainsFree k n).gen = SSet.single (K := toSSet.obj X) (toSing f) :=
  (chains_map_toSing (𝟙 _) f).trans (by rw [Category.id_comp])

end TopCat
