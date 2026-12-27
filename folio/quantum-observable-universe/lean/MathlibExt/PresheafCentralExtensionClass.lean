import MathlibExt.PresheafCentralExtensionObstruction

/-!
# The obstruction class of a central extension does not depend on any choice

Let `1 → 𝒜 → 𝓔 → 𝒢` be a central extension of presheaves of groups and `γ` a 1-cocycle of `𝒢`
on a family `U`, with a lift `ξ` on overlaps. The obstruction of `γ` is compared for

* two lifts on the same family (`obstruction_lift_change`, imported);
* cohomologous cocycles on two families, over a common refinement on which the isomorphism lifts
  to `𝓔` (`exists_pull_obstruction_eq`);
* two refinement maps between the same families (`exists_pull_obstruction_eq_of_refinements`).

In each case the obstructions differ by a coboundary.
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite CentralExtension

namespace MathlibExt.CentralExtensionClass

variable {C : Type u} [Category.{v} C] {I I' J : Type w'} {U : I → C} {U' : I' → C} {V : J → C}
variable {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}}

/-- Two 2-cochains are cohomologous if they differ by the coboundary of a 1-cochain. -/
def Cohomologous (c c' : TwoCochain V 𝒜) : Prop :=
  ∃ t : PresheafOfGroups.OneCochain 𝒜 V, ∀ (i j k : J) ⦃T : C⦄ (a : T ⟶ V i) (b : T ⟶ V j)
    (d : T ⟶ V k), c'.ev i j k a b d =
      c.ev i j k a b d * (t.ev i j a b * t.ev j k b d * (t.ev i k a d)⁻¹)

/-- Conjugate a 1-cochain by a section `h j` over every member of the family. -/
def conj (h : ∀ j, 𝓔.obj (op (V j))) (ξ : PresheafOfGroups.OneCochain 𝓔 V) :
    PresheafOfGroups.OneCochain 𝓔 V where
  ev j k _ a b := 𝓔.map a.op (h j) * ξ.ev j k a b * (𝓔.map b.op (h k))⁻¹
  ev_precomp j k T T' φ a b := by
    simp only [map_mul, map_inv, PresheafOfGroups.OneCochain.ev_precomp, op_comp,
      Functor.map_comp, GrpCat.comp_apply]

variable (X : PresheafCentralExtension 𝒜 𝓔 𝒢)

/-- Conjugation by sections of `𝓔` does not change the obstruction. -/
theorem obstruction_conj (γ γ' : PresheafOfGroups.OneCocycle 𝒢 V)
    (ξ : PresheafOfGroups.OneCochain 𝓔 V) (h : ∀ j, 𝓔.obj (op (V j)))
    (hξ : ∀ (i j : J) ⦃T : C⦄ (a : T ⟶ V i) (b : T ⟶ V j),
      X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b)
    (hξ' : ∀ (i j : J) ⦃T : C⦄ (a : T ⟶ V i) (b : T ⟶ V j),
      X.π.app (op T) ((conj h ξ).ev i j a b) = γ'.ev i j a b) :
    X.obstruction γ' (conj h ξ) hξ' = X.obstruction γ ξ hξ := by
  ext i j k T a b d
  apply X.injective
  have h1 := X.obstruction_spec γ' (conj h ξ) hξ' i j k a b d
  have h2 := X.obstruction_spec γ ξ hξ i j k a b d
  have hc := X.central (op T) ((X.obstruction γ ξ hξ).ev i j k a b d) (𝓔.map a.op (h i))
  simp only [conj] at h1
  have h3 : 𝓔.map a.op (h i) * ξ.ev i j a b * (𝓔.map b.op (h j))⁻¹ *
      (𝓔.map b.op (h j) * ξ.ev j k b d * (𝓔.map d.op (h k))⁻¹) =
      X.ι.app (op T) ((X.obstruction γ ξ hξ).ev i j k a b d) *
        (𝓔.map a.op (h i) * ξ.ev i k a d * (𝓔.map d.op (h k))⁻¹) := by
    calc _ = 𝓔.map a.op (h i) * (ξ.ev i j a b * ξ.ev j k b d) * (𝓔.map d.op (h k))⁻¹ := by group
      _ = 𝓔.map a.op (h i) * X.ι.app (op T) ((X.obstruction γ ξ hξ).ev i j k a b d) *
          ξ.ev i k a d * (𝓔.map d.op (h k))⁻¹ := by rw [h2]; group
      _ = _ := by rw [← hc]; group
  exact mul_right_cancel (h1.symm.trans h3)

/-- **Independence of the family, the lifts and the representative.** Let `γ` on `U` and `γ'` on
`U'` be cocycles of `𝒢` with lifts `ξ`, `ξ'` on overlaps. On a common refinement `V` let `h` be
sections of `𝓔` whose images in `𝒢` carry `γ` to `γ'`. Then the obstructions are cohomologous on
`V`. -/
theorem exists_pull_obstruction_eq (γ : PresheafOfGroups.OneCocycle 𝒢 U)
    (ξ : PresheafOfGroups.OneCochain 𝓔 U)
    (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b)
    (γ' : PresheafOfGroups.OneCocycle 𝒢 U') (ξ' : PresheafOfGroups.OneCochain 𝓔 U')
    (hξ' : ∀ (i j : I') ⦃T : C⦄ (a : T ⟶ U' i) (b : T ⟶ U' j),
      X.π.app (op T) (ξ'.ev i j a b) = γ'.ev i j a b)
    (r : J → I) (f : ∀ j, V j ⟶ U (r j)) (r' : J → I') (f' : ∀ j, V j ⟶ U' (r' j))
    (h : ∀ j, 𝓔.obj (op (V j)))
    (hh : ∀ (j k : J) ⦃T : C⦄ (a : T ⟶ V j) (b : T ⟶ V k),
      X.π.app (op T) (𝓔.map a.op (h j)) * γ.ev (r j) (r k) (a ≫ f j) (b ≫ f k) =
        γ'.ev (r' j) (r' k) (a ≫ f' j) (b ≫ f' k) * X.π.app (op T) (𝓔.map b.op (h k))) :
    Cohomologous (pullTwoCochain U r f (X.obstruction γ ξ hξ))
      (pullTwoCochain U' r' f' (X.obstruction γ' ξ' hξ')) := by
  have hc : ∀ (j k : J) ⦃T : C⦄ (a : T ⟶ V j) (b : T ⟶ V k),
      X.π.app (op T) ((conj h (pullOneCochain U r f ξ)).ev j k a b) =
        (pullOneCocycle U' r' f' γ').ev j k a b := fun j k T a b => by
    change X.π.app (op T) (𝓔.map a.op (h j) * ξ.ev (r j) (r k) (a ≫ f j) (b ≫ f k) *
      (𝓔.map b.op (h k))⁻¹) = γ'.ev (r' j) (r' k) (a ≫ f' j) (b ≫ f' k)
    rw [map_mul, map_mul, map_inv, hξ, hh, mul_inv_cancel_right]
  obtain ⟨t, ht⟩ := X.obstruction_lift_change (pullOneCocycle U' r' f' γ')
    (conj h (pullOneCochain U r f ξ)) hc (pullOneCochain U' r' f' ξ')
    (fun j k _ a b => hξ' (r' j) (r' k) (a ≫ f' j) (b ≫ f' k))
  rw [obstruction_conj X (pullOneCocycle U r f γ) _ _ h
    (fun j k _ a b => hξ (r j) (r k) (a ≫ f j) (b ≫ f k)), X.obstruction_pull,
    X.obstruction_pull] at ht
  exact ⟨t, ht⟩

/-- **Independence of the refinement map.** -/
theorem exists_pull_obstruction_eq_of_refinements (γ : PresheafOfGroups.OneCocycle 𝒢 U)
    (ξ : PresheafOfGroups.OneCochain 𝓔 U)
    (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b)
    (r r' : J → I) (f : ∀ j, V j ⟶ U (r j)) (f' : ∀ j, V j ⟶ U (r' j)) :
    Cohomologous (pullTwoCochain U r f (X.obstruction γ ξ hξ))
      (pullTwoCochain U r' f' (X.obstruction γ ξ hξ)) :=
  exists_pull_obstruction_eq X γ ξ hξ γ ξ hξ r f r' f'
    (fun j => ξ.ev (r' j) (r j) (f' j) (f j)) fun j k T a b => by
      rw [PresheafOfGroups.OneCochain.ev_precomp, PresheafOfGroups.OneCochain.ev_precomp, hξ, hξ,
        γ.ev_trans, γ.ev_trans]

/-- **`prop:quantum-characteristic-classes-unique`.** The obstruction class of a cocycle does not
depend on the lifts on overlaps, on the family, on the cocycle in its class, or on the refinement
maps. -/
theorem obstruction_class_unique :
    (∀ (γ : PresheafOfGroups.OneCocycle 𝒢 U) (ξ ξ' : PresheafOfGroups.OneCochain 𝓔 U)
      (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b)
      (hξ' : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        X.π.app (op T) (ξ'.ev i j a b) = γ.ev i j a b),
      Cohomologous (X.obstruction γ ξ hξ) (X.obstruction γ ξ' hξ')) ∧
    (∀ (γ : PresheafOfGroups.OneCocycle 𝒢 U) (ξ : PresheafOfGroups.OneCochain 𝓔 U)
      (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b)
      (r r' : J → I) (f : ∀ j, V j ⟶ U (r j)) (f' : ∀ j, V j ⟶ U (r' j)),
      Cohomologous (pullTwoCochain U r f (X.obstruction γ ξ hξ))
        (pullTwoCochain U r' f' (X.obstruction γ ξ hξ))) ∧
    ∀ (γ : PresheafOfGroups.OneCocycle 𝒢 U) (ξ : PresheafOfGroups.OneCochain 𝓔 U)
      (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b)
      (γ' : PresheafOfGroups.OneCocycle 𝒢 U') (ξ' : PresheafOfGroups.OneCochain 𝓔 U')
      (hξ' : ∀ (i j : I') ⦃T : C⦄ (a : T ⟶ U' i) (b : T ⟶ U' j),
        X.π.app (op T) (ξ'.ev i j a b) = γ'.ev i j a b)
      (r : J → I) (f : ∀ j, V j ⟶ U (r j)) (r' : J → I') (f' : ∀ j, V j ⟶ U' (r' j))
      (h : ∀ j, 𝓔.obj (op (V j))),
      (∀ (j k : J) ⦃T : C⦄ (a : T ⟶ V j) (b : T ⟶ V k),
        X.π.app (op T) (𝓔.map a.op (h j)) * γ.ev (r j) (r k) (a ≫ f j) (b ≫ f k) =
          γ'.ev (r' j) (r' k) (a ≫ f' j) (b ≫ f' k) * X.π.app (op T) (𝓔.map b.op (h k))) →
      Cohomologous (pullTwoCochain U r f (X.obstruction γ ξ hξ))
        (pullTwoCochain U' r' f' (X.obstruction γ' ξ' hξ')) :=
  ⟨fun γ ξ ξ' hξ hξ' => X.obstruction_lift_change γ ξ hξ ξ' hξ',
    exists_pull_obstruction_eq_of_refinements X, exists_pull_obstruction_eq X⟩

end MathlibExt.CentralExtensionClass
