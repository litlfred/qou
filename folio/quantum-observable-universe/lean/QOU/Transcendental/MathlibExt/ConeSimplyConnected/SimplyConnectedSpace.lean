import QOU.Transcendental.MathlibExt.ConeSimplyConnected.PathInduction

/-!
# ConeSimplyConnected: `simplyConnectedSpace`

* `simplyConnectedSpace`: **The double mapping cylinder is simply connected**, if the points of
  `Y` and of `V` can be joined to a base point, compatibly with the paths of `Y`, the paths of `V`
  and the cylinder.

Archimedean step: T3 `simplyConnectedSpace`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} {b : FundamentalGroupoid (doubleCylinder f g)} (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')

include W hW in
/-- **The double mapping cylinder is simply connected**, if the points of `Y` and of `V` can be joined
to a base point, compatibly with the paths of `Y`, the paths of `V` and the cylinder. -/
theorem simplyConnectedSpace (W' : ∀ v : V, b ⟶ ⟨inr f g v⟩)
    (hW' : ∀ (v v' : V) (γ : Path v v'), W' v ≫ pathClass (γ.map (inr f g).hom.continuous) = W' v')
    (hX : ∀ x, endSection W x = W' (g x)) : SimplyConnectedSpace (doubleCylinder f g) := by
  let S := Σ z : doubleCylinder f g, (b ⟶ (⟨z⟩ : FundamentalGroupoid (doubleCylinder f g)))
  have ext {z z' : doubleCylinder f g} (a : b ⟶ ⟨z⟩) (a' : b ⟶ ⟨z'⟩) (h : z = z')
      (e : a ≫ eqToHom (fg_congr h) = a') : (⟨z, a⟩ : S) = ⟨z', a'⟩ := by
    subst h; simp at e; rw [e]
  let G : doubleCylinder f g → S := descFun f g (fun z => ⟨cyl f g z, cylSection W z⟩)
    (fun y => ⟨incl f g y, W y⟩) (fun v => ⟨inr f g v, W' v⟩)
    (fun x => ext _ _ (cyl_zero_apply f g x) (by rw [cylSection_zero]; simp))
    (fun x => ext _ _ (cyl_one_apply f g x) (hX x))
  have hp (p) : (G p).1 = p := by
    rcases exists_point f g p with ⟨z, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
    · exact congrArg Sigma.fst (descFun_cyl f g ..)
    · exact congrArg Sigma.fst (descFun_incl f g ..)
    · exact congrArg Sigma.fst (descFun_inr f g ..)
  let w (p) : b ⟶ ⟨p⟩ := (G p).2 ≫ eqToHom (fg_congr (hp p))
  have hw {p} (a : b ⟶ ⟨p⟩) (e : G p = ⟨p, a⟩) : w p = a := by
    have h : ∀ (s : S) (_ : s = ⟨p, a⟩) (h : s.1 = p), s.2 ≫ eqToHom (fg_congr h) = a := by
      rintro _ rfl h; simp
    exact h _ e (hp p)
  refine simplyConnectedSpace_of_section b.as w fun p q γ => path_induction f g
    (P := fun p q γ => w p ≫ pathClass γ = w q) ⟨?_, ?_⟩ ?_ ?_ ?_ p q γ
  · intro x y γ γ' h e
    rw [← e, pathClass_eq_iff.mpr h.symm]
  · intro x y z γ γ' e e'
    rw [pathClass_trans, ← Category.assoc, e, e']
  · intro y y' γ
    rw [hw (W y) (descFun_incl f g ..), hw (W y') (descFun_incl f g ..)]
    exact hW y y' γ
  · intro z z' δ
    rw [hw _ (descFun_cyl f g ..), hw _ (descFun_cyl f g ..)]
    exact cylSection_comp W hW δ
  · intro v v' γ
    rw [hw (W' v) (descFun_inr f g ..), hw (W' v') (descFun_inr f g ..)]
    exact hW' v v' γ

end TopCat.doubleCylinder
