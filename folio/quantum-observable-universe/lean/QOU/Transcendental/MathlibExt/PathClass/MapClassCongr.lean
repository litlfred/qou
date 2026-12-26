import QOU.MathlibExt.PathClass.PathClassMapEq

/-!
# PathClass: `mapClass_congr`

* `mapClass_congr`

Archimedean step: T3 `mapClass_congr`
-/

open CategoryTheory unitInterval

universe u

variable {X : Type u} [TopologicalSpace X] {x y z x' y' : X}

section

variable {Y Z : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y] [TopologicalSpace Z]
  [SimplyConnectedSpace Z] (f : C(Y, X))

theorem mapClass_congr {a b a' b' : Y} (ha : a = a') (hb : b = b') :
    mapClass f a b = eqToHom (fg_congr (congrArg f ha)) ≫ mapClass f a' b' ≫
      eqToHom (fg_congr (congrArg f hb.symm)) := by
  subst ha hb; simp

end
