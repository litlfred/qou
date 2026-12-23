import QOU.Transcendental.MathlibExt.PathClass.MapClassCongr

/-!
# PathClass: `mapClass_map`

* `mapClass_map`
* `mapClass_const`: the class of a path on which the map is constant.
* `simplyConnectedSpace_of_section`: if every path is compatible with a choice of paths from a
  base point, the space is simply connected.
-/

open CategoryTheory unitInterval

universe u

variable {X : Type u} [TopologicalSpace X] {x y z x' y' : X}

section

variable {Y Z : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y] [TopologicalSpace Z]
  [SimplyConnectedSpace Z] (f : C(Y, X))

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
