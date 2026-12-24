import QOU.Transcendental.MathlibExt.ConeSimplyConnected.SimplyConnectedSpaceOfFibers

/-!
# ConeSimplyConnected: `loop_null`

* `loop_null`: a loop of `X` on which `g` is constant is null-homotopic in the double mapping
  cylinder.

Archimedean step: T3 `loop_null`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} {b : FundamentalGroupoid (doubleCylinder f g)} (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')

variable (f g) in
/-- A loop of `X` on which `g` is constant is null-homotopic in the double mapping cylinder. -/
theorem loop_null (δ : C(I, X)) (hδ : δ 1 = δ 0) (hg : ∀ t, g (δ t) = g (δ 0)) :
    ∃ h, mapClass (((incl f g).hom.comp f.hom).comp δ) 0 1 = eqToHom h := by
  let G : C(I × I, doubleCylinder f g) := ⟨fun w => cyl f g (δ w.2, w.1),
    (cyl f g).hom.continuous.comp ((δ.continuous.comp continuous_snd).prodMk continuous_fst)⟩
  have col (u : I) (hu : δ u = δ 0) (s t : I) : mapClass G (s, u) (t, u) =
      eqToHom (fg_congr (by change cyl f g _ = column f g (δ 0) s; rw [hu]; rfl)) ≫
        mapClass (column f g (δ 0)) s t ≫
        eqToHom (fg_congr (by change column f g (δ 0) t = cyl f g _; rw [hu]; rfl)) :=
    (SSet.eq_conj (mapClass_map G (column f g (δ 0)) ⟨fun s => (s, u), by fun_prop⟩
      (fun s => congrArg (fun q => cyl f g (q, s)) hu.symm) s t).symm)
  obtain ⟨h, e⟩ : ∃ h, mapClass G (1, 0) (1, 1) = eqToHom h :=
    ⟨_, mapClass_const G ((Path.refl 1).prod (seg 0 1)) fun t =>
      (cyl_one_apply f g _).trans ((congrArg (inr f g) (hg _)).trans (cyl_one_apply f g (δ 0)).symm)⟩
  have near : ∃ h, mapClass G (0, 0) (0, 1) = eqToHom h := by
    rw [← mapClass_comp G (0, 0) (1, 0) (0, 1), ← mapClass_comp G (1, 0) (1, 1) (0, 1), e,
      col 0 rfl 0 1, col 1 hδ 1 0]
    have := mapClass_comp (column f g (δ 0)) 0 1 0
    rw [mapClass_self] at this
    exact ⟨fg_congr (by change cyl f g (δ 0, 0) = cyl f g (δ 1, 0); rw [hδ]),
      by simp [reassoc_of% this]⟩
  obtain ⟨h', e'⟩ := near
  refine ⟨?_, (mapClass_map G (((incl f g).hom.comp f.hom).comp δ) ⟨fun t => (0, t), by fun_prop⟩
    (fun t => (cyl_zero_apply f g (δ t)).symm) 0 1).trans ?_⟩
  · exact fg_congr (congrArg (fun x => incl f g (f x)) hδ.symm)
  · change _ ≫ mapClass G (0, 0) (0, 1) ≫ _ = _
    rw [e']; simp

end TopCat.doubleCylinder
