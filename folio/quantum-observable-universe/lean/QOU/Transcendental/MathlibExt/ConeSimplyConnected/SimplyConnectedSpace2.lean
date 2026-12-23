import QOU.Transcendental.MathlibExt.ConeSimplyConnected.EdgeNull

/-!
# ConeSimplyConnected: `simplyConnectedSpace`

* `simplyConnectedSpace`: if the points of `Y` can be joined to a base point of the mapping cone
  compatibly with the paths of `Y`, and `X` is path connected, then the mapping cone is simply
  connected.

Archimedean step: T3 `simplyConnectedSpace`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.mappingCone

variable {X Y : TopCat.{u}} {f : X ⟶ Y}

open doubleCylinder

/-- If the points of `Y` can be joined to a base point of the mapping cone compatibly with the paths of
`Y`, and `X` is path connected, then the mapping cone is simply connected. -/
theorem simplyConnectedSpace [PathConnectedSpace X] {b : FundamentalGroupoid (mappingCone f)}
    (W : ∀ y : Y, b ⟶ ⟨incl f y⟩) (hW : ∀ (y y' : Y) (γ : Path y y'),
      W y ≫ pathClass (γ.map (incl f).hom.continuous) = W y') :
    SimplyConnectedSpace (mappingCone f) := by
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  have sub (v v' : (⊤_ TopCat.{u} : TopCat.{u})) : v = v' :=
    (homeoOfIso terminalIsoPUnit).injective rfl
  let e (v v') : (⟨inr f (terminal.from X) v⟩ : FundamentalGroupoid (mappingCone f)) = ⟨inr f _ v'⟩ :=
    fg_congr (congrArg _ (sub v v'))
  refine doubleCylinder.simplyConnectedSpace W hW
    (fun v => endSection W x₀ ≫ eqToHom (e _ v)) (fun v v' γ => ?_) fun x => ?_
  · obtain rfl := sub v v'
    have h : γ.map (inr f (terminal.from X)).hom.continuous = Path.refl _ :=
      Path.ext (funext fun t => congrArg (inr f (terminal.from X)) (sub _ _))
    exact (congrArg (_ ≫ ·) ((congrArg pathClass h).trans (pathClass_refl _))).trans
      (Category.comp_id _)
  · exact (endSection_eq W hW (PathConnectedSpace.somePath x₀ x) (sub _ _) fun _ => sub _ _).symm

end TopCat.mappingCone
