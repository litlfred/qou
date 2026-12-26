import QOU.MathlibExt.PathClass.PathClassEqIff

/-!
# PathClass: `pathClass_trans`

* `pathClass_trans`

Archimedean step: T3 `pathClass_trans`
-/

open CategoryTheory unitInterval

universe u

variable {X : Type u} [TopologicalSpace X] {x y z x' y' : X}

theorem pathClass_trans (γ : Path x y) (γ' : Path y z) :
    pathClass (γ.trans γ') = pathClass γ ≫ pathClass γ' := rfl
