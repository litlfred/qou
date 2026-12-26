import QOU.Transcendental.MathlibExt.PathGeneration

/-!
# PathClass: `pathClass`

* `pathClass`: the morphism of the fundamental groupoid given by a path.
* `pathClass_eq_iff`
* `pathClass_surjective`
-/

open CategoryTheory unitInterval

universe u

variable {X : Type u} [TopologicalSpace X] {x y z x' y' : X}

/-- The morphism of the fundamental groupoid given by a path. -/
def pathClass (γ : Path x y) : (⟨x⟩ : FundamentalGroupoid X) ⟶ ⟨y⟩ :=
  letI := Path.Homotopic.setoid x y
  (⟦γ⟧ : Path.Homotopic.Quotient x y)

theorem pathClass_eq_iff {γ γ' : Path x y} : pathClass γ = pathClass γ' ↔ γ.Homotopic γ' :=
  letI := Path.Homotopic.setoid x y
  Quotient.eq

theorem pathClass_surjective (g : (⟨x⟩ : FundamentalGroupoid X) ⟶ ⟨y⟩) :
    ∃ γ : Path x y, pathClass γ = g :=
  letI := Path.Homotopic.setoid x y
  Quotient.exists_rep g
