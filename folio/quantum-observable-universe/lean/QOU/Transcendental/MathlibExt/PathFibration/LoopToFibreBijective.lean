import QOU.Transcendental.MathlibExt.PathFibration.ExistsPathLift

set_option backward.isDefEq.respectTransparency false

/-!
# PathFibration: `loopToFibre_bijective`

* `hornLifting_endpoint`: **The path fibration is a Kan fibration.**
* `loopSpace`: the space of the loops at `y`.
* `constLoop`: the constant loop.
* `loopIncl`: a loop is a path that starts at `y`.
* `pathVertex`: the base point of the singular simplicial set of the path space.
* `loopToFibre`: the singular simplicial set of the loop space, mapped to the fibre of the path
  fibration.
* `loopToFibre_bijective`

Archimedean step: T3 `loopToFibre_bijective`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

variable {Y y}

/-- **The path fibration is a Kan fibration.** -/
instance hornLifting_endpoint : HornLifting (toSSet.map (endpoint Y y)) := by
  have key {n : ℕ} (k : Fin (n + 2)) (w : (toSSet.obj Y) _⦋n + 1⦌)
      (Z : Fin (n + 2) → (toSSet.obj (pathSpace Y y)) _⦋n⦌)
      (z : (toSSet.obj (pathSpace Y y)) _⦋n + 1⦌)
      (hz : ∀ i, i ≠ k → (toSSet.obj (pathSpace Y y)).δ i z = Z i)
      (hw : ∀ i, i ≠ k → (toSSet.obj Y).δ i w = (toSSet.map (endpoint Y y)).app _ (Z i)) :
      ∃ z' : (toSSet.obj (pathSpace Y y)) _⦋n + 1⦌, (toSSet.map (endpoint Y y)).app _ z' = w ∧
        ∀ i, i ≠ k → (toSSet.obj (pathSpace Y y)).δ i z' = Z i := by
    obtain ⟨L, hL, hL'⟩ := exists_path_lift k (ofSing w).hom (ofSing z).hom fun i hi t => by
      have h₁ := congrArg (fun s => ofSing s t) (hw i hi)
      have h₂ := congrArg (fun s => ofSing s t) (hz i hi)
      exact (congrArg (endpoint Y y) h₂).trans h₁.symm
    exact ⟨mkSing L, sing_ext hL, fun i hi => sing_ext fun t =>
      (hL' i hi t).trans (congrArg (fun s => ofSing s t) (hz i hi))⟩
  constructor
  · intro k hk v w hw
    obtain ⟨z, hz⟩ := HornFilling.fill_zero (X := toSSet.obj (pathSpace Y y)) ⟨k, hk⟩ v
    obtain ⟨z', h₁, h₂⟩ := key ⟨k, hk⟩ w (fun _ => v) z hz fun i hi =>
      (face_eq i.2 w).symm.trans (hw i i.2 fun h => hi (Fin.ext h))
    exact ⟨z', h₁, fun i hi hik => (face_eq hi z').trans (h₂ _ fun h => hik (congrArg Fin.val h))⟩
  · intro n k hk v hv w hw
    obtain ⟨z, hz⟩ := HornFilling.fill_face hk v hv
    obtain ⟨z', h₁, h₂⟩ := key ⟨k, hk⟩ w (fun i => v i) z
      (fun i hi => (face_eq i.2 z).symm.trans (hz i i.2 fun h => hi (Fin.ext h))) fun i hi =>
      (face_eq i.2 w).symm.trans (hw i i.2 fun h => hi (Fin.ext h))
    exact ⟨z', h₁, fun i hi hik => (face_eq hi z').trans (h₂ _ fun h => hik (congrArg Fin.val h))⟩

/-! ### The loop space as the fibre -/

variable (Y y) in
/-- The space of the loops at `y`. -/
abbrev loopSpace : TopCat.{u} := of (Path y y)

/-- The constant loop. -/
abbrev constLoop : loopSpace Y y := Path.refl y

variable (Y y) in
/-- A loop is a path that starts at `y`. -/
def loopIncl : loopSpace Y y ⟶ pathSpace Y y :=
  ofHom ⟨fun γ => ⟨γ.toContinuousMap, γ.source⟩, Continuous.subtype_mk continuous_induced_dom _⟩

/-- The base point of the singular simplicial set of the path space. -/
noncomputable abbrev pathVertex : (toSSet.obj (pathSpace Y y)) _⦋0⦌ := singVertex (constPath Y y)

variable (Y y) in
/-- The singular simplicial set of the loop space, mapped to the fibre of the path fibration. -/
noncomputable def loopToFibre : toSSet.obj (loopSpace Y y) ⟶
    (fibre (toSSet.map (endpoint Y y)) ((toSSet.map (endpoint Y y)).app _ pathVertex) : SSet.{u}) where
  app m := ↾fun s => ⟨(toSSet.map (loopIncl Y y)).app m s, ULift.ext (TopCat.hom_ext
    (ContinuousMap.ext fun t => (show Path y y from ConcreteCategory.hom s.down t).target))⟩
  naturality _ _ _ := rfl

theorem loopToFibre_bijective (m : ℕ) : Function.Bijective ((loopToFibre Y y).app (op ⦋m⦌)) := by
  constructor
  · intro s s' h
    refine sing_ext fun t => Path.ext (funext fun r => ?_)
    have := congrArg (fun a => (show pathSpace Y y from ofSing a.1 t).1 r) h
    exact this
  · rintro ⟨z, hz⟩
    have e (t : simplex.{u} m) : (ofSing z t).1 1 = y :=
      congrArg (fun a : (toSSet.obj Y) _⦋m⦌ => ofSing a t) hz
    refine ⟨mkSing ⟨fun t => ⟨(ofSing z t).1, (ofSing z t).2, e t⟩, ?_⟩, rfl⟩
    exact continuous_induced_rng.mpr (continuous_subtype_val.comp (ofSing z).hom.continuous)

end TopCat
