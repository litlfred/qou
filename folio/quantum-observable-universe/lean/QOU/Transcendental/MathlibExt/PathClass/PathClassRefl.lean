import QOU.Transcendental.MathlibExt.PathClass.PathClassTrans

/-!
# PathClass: `pathClass_refl`

* `pathClass_refl`

Archimedean step: T3 `pathClass_refl`
-/

open CategoryTheory unitInterval

universe u

variable {X : Type u} [TopologicalSpace X] {x y z x' y' : X}

theorem pathClass_refl (x : X) : pathClass (Path.refl x) = 𝟙 _ := rfl
