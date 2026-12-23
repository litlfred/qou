import QOU.Transcendental.MathlibExt.PathGeneration

/-!
# Classes of paths as morphisms of the fundamental groupoid

`pathClass γ` is the morphism of the fundamental groupoid given by a path. Paths whose ends are equal
but not by definition are compared with `eqToHom` (`pathClass_congr`).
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

theorem pathClass_trans (γ : Path x y) (γ' : Path y z) :
    pathClass (γ.trans γ') = pathClass γ ≫ pathClass γ' := rfl

theorem pathClass_refl (x : X) : pathClass (Path.refl x) = 𝟙 _ := rfl

omit [TopologicalSpace X] in
theorem fg_congr (h : x = y) : (⟨x⟩ : FundamentalGroupoid X) = ⟨y⟩ := congrArg _ h

/-- Paths with the same values have the same class. -/
theorem pathClass_congr {γ : Path x y} {γ' : Path x' y'} (h : ∀ t, γ t = γ' t) (hx : x = x')
    (hy : y = y') :
    pathClass γ = eqToHom (fg_congr hx) ≫ pathClass γ' ≫ eqToHom (fg_congr hy.symm) := by
  subst hx hy
  obtain rfl : γ = γ' := Path.ext (funext h)
  simp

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

theorem mapClass_congr {a b a' b' : Y} (ha : a = a') (hb : b = b') :
    mapClass f a b = eqToHom (fg_congr (congrArg f ha)) ≫ mapClass f a' b' ≫
      eqToHom (fg_congr (congrArg f hb.symm)) := by
  subst ha hb; simp

theorem mapClass_map (g : C(Z, X)) (h : C(Z, Y)) (e : ∀ z, g z = f (h z)) (a b : Z) :
    mapClass g a b = eqToHom (fg_congr (e a)) ≫ mapClass f (h a) (h b) ≫
      eqToHom (fg_congr (e b).symm) := by
  rw [mapClass, ← mapClass_eq f ((PathConnectedSpace.somePath a b).map h.continuous)]
  exact pathClass_congr (fun t => e _) (e a) (e b)

end

/-- The class of a path on which the map is constant. -/
theorem mapClass_const {Y : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y] (f : C(Y, X))
    {a b : Y} (γ : Path a b) (h : ∀ t, f (γ t) = f a) :
    mapClass f a b = eqToHom (fg_congr (by rw [← h 1, γ.target])) := by
  rw [← mapClass_eq f γ]
  have hb : f b = f a := by rw [← h 1, γ.target]
  rw [pathClass_congr (γ' := Path.refl (f a)) h rfl hb, pathClass_refl]
  simp

/-- If every path is compatible with a choice of paths from a base point, the space is simply
connected. -/
theorem simplyConnectedSpace_of_section (b : X)
    (w : ∀ x : X, (⟨b⟩ : FundamentalGroupoid X) ⟶ ⟨x⟩)
    (h : ∀ (x y : X) (γ : Path x y), w x ≫ pathClass γ = w y) : SimplyConnectedSpace X := by
  rw [simply_connected_iff_paths_homotopic']
  have j (x : X) : Joined b x := ⟨(pathClass_surjective (w x)).choose⟩
  refine ⟨{ nonempty := ⟨b⟩, joined := fun x y => (j x).symm.trans (j y) }, fun {x y} γ γ' => ?_⟩
  rw [← pathClass_eq_iff, ← cancel_epi (w x), h, h]
