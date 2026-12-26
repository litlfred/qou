import QOU.Transcendental.MathlibExt.ConeSimplyConnected.LoopNull

/-!
# ConeSimplyConnected: `edge_null`

* `edge_null`: an edge that comes from a simplicial set `K` over `X`, with equal ends and constant
  in `V`, is null-homotopic in the double mapping cylinder.

Archimedean step: T3 `edge_null`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} {b : FundamentalGroupoid (doubleCylinder f g)} (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')

variable (f g) in
/-- An edge that comes from a simplicial set `K` over `X`, with equal ends and constant in `V`, is
null-homotopic in the double mapping cylinder. -/
theorem edge_null {K L : SSet.{u}} (k : SSet.toTop.obj K ⟶ X) (l : SSet.toTop.obj L ⟶ Y)
    (φ : K ⟶ L) (e : k ≫ f = SSet.toTop.map φ ≫ l) (z : K _⦋1⦌)
    (hz : k (SSet.pointOf z (vertices 1 1)) = k (SSet.pointOf z (vertices 1 0)))
    (hg : ∀ t, g (k (SSet.pointOf z t)) = g (k (SSet.pointOf z (vertices 1 0)))) :
    ∃ h, mapClass (SSet.along (l ≫ incl f g).hom (φ.app _ z)) (vertices 1 0) (vertices 1 1) =
      eqToHom h := by
  let ε := PathConnectedSpace.somePath (vertices.{u} 1 0) (vertices 1 1)
  let δ : C(I, X) := (k.hom.comp (SSet.charMap z).hom).comp ε
  have d (t) : δ t = k (SSet.pointOf z (ε t)) := rfl
  obtain ⟨h, H⟩ := loop_null f g δ (by rw [d, d, ε.source, ε.target, hz])
    (fun t => by rw [d, d, hg, ε.source])
  have main := mapClass_map (SSet.along (l ≫ incl f g).hom (φ.app _ z))
    (((incl f g).hom.comp f.hom).comp δ) ε (fun t => by
      refine congrArg (incl f g) ((ConcreteCategory.congr_hom e (SSet.pointOf z (ε t))).trans ?_)
      exact congrArg l (SSet.toTop_map_pointOf φ z (ε t))) 0 1
  rw [H] at main
  have m₁ := SSet.eq_eqToHom main.symm
  refine ⟨_, SSet.eq_eqToHom ((mapClass_congr (SSet.along (l ≫ incl f g).hom (φ.app _ z))
    ε.source ε.target).symm.trans m₁)⟩

end TopCat.doubleCylinder
