import QOU.Transcendental.MathlibExt.Subdivision.CombToTopMap

/-!
# Subdivision: `affineMap`

* `affineMap`: the affine simplex with given vertices.
* `affine`: tuples of points of the simplex, as affine singular simplices.
* `centre`: the centre of a tuple.
* `toSing`: a singular simplex, as a simplex of the singular simplicial set.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

/-- The affine simplex with given vertices. -/
noncomputable def affineMap (v : Fin (m + 1) → simplex.{u} n) : simplex.{u} m ⟶ simplex.{u} n :=
  ofHom ⟨fun t => comb t v, continuous_comb v⟩

/-- Tuples of points of the simplex, as affine singular simplices. -/
noncomputable def affine (n : ℕ) : SSet.indiscrete (simplex.{u} n) ⟶ toSSet.obj (simplex.{u} n) where
  app m := TypeCat.ofHom fun v =>
    (⟨affineMap v⟩ : ULift (simplex.{u} m.unop.len ⟶ simplex.{u} n))
  naturality m m' θ := by
    refine ConcreteCategory.hom_ext _ _ fun v => ?_
    refine ULift.ext (TopCat.hom_ext (ContinuousMap.ext fun t => ?_))
    exact (comb_toTopMap (l := m'.unop.len) (m := m.unop.len) θ.unop t v).symm

/-- The centre of a tuple. -/
noncomputable def centre (n m : ℕ) (v : Fin (m + 1) → simplex.{u} n) : simplex.{u} n :=
  comb (ofCoords (fun _ => ((m : ℝ) + 1)⁻¹) (fun _ => by positivity) (by simp [field])) v

/-- A singular simplex, as a simplex of the singular simplicial set. -/
abbrev toSing (f : simplex.{u} n ⟶ X) : (toSSet.obj X) _⦋n⦌ := (⟨f⟩ : ULift (simplex.{u} n ⟶ X))

end TopCat
