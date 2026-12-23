import QOU.Transcendental.MathlibExt.PathClass.PathClassCongr

/-!
# PathClass: `pathClass_map_eq`

* `pathClass_map_eq`: two paths in the image of a simply connected space with the same ends
  upstairs.
* `mapClass`: the class of the image of a path between two points of a simply connected space.
* `mapClass_eq`
* `mapClass_comp`
* `mapClass_self`
-/

open CategoryTheory unitInterval

universe u

variable {X : Type u} [TopologicalSpace X] {x y z x' y' : X}

/-- Two paths in the image of a simply connected space with the same ends upstairs. -/
theorem pathClass_map_eq {Y : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y]
    (f : C(Y, X)) {a b : Y} (γ γ' : Path a b) :
    pathClass (γ.map f.continuous) = pathClass (γ'.map f.continuous) :=
  pathClass_eq_iff.mpr (Path.homotopic_of_map f γ γ')

/-- The class of the image of a path between two points of a simply connected space. -/
noncomputable def mapClass {Y : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y] (f : C(Y, X))
    (a b : Y) : (⟨f a⟩ : FundamentalGroupoid X) ⟶ ⟨f b⟩ :=
  pathClass ((PathConnectedSpace.somePath a b).map f.continuous)

section

variable {Y Z : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y] [TopologicalSpace Z]
  [SimplyConnectedSpace Z] (f : C(Y, X))

theorem mapClass_eq {a b : Y} (γ : Path a b) : pathClass (γ.map f.continuous) = mapClass f a b :=
  pathClass_map_eq f _ _

theorem mapClass_comp (a b c : Y) : mapClass f a b ≫ mapClass f b c = mapClass f a c := by
  rw [mapClass, mapClass, ← pathClass_trans, ← Path.map_trans, mapClass_eq]

theorem mapClass_self (a : Y) : mapClass f a a = 𝟙 _ := by
  rw [← mapClass_eq f (Path.refl a), ← pathClass_refl]; rfl

end
