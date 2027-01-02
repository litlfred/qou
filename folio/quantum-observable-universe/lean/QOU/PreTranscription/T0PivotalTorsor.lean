import MathlibExt.PivotalTrace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Stage `T0`: pivotal structures form a torsor under monoidal automorphisms of the identity

`pivotal_structures_torsor`: twisting a pivotal structure by a monoidal automorphism `γ` of
`𝟭 C` gives a pivotal structure, any two pivotal structures differ by exactly one such `γ`, and
the trace changes by inserting `γ`.  The set of pivotal structures may be empty; the statements
are relative to a given one.

Stage `T0`: no ground ring, no fibre functor, no `q`, no real or complex numbers, no
`classical`, no `sorry`, no axioms.

## References

* [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. XIV.
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Ch. I.
* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015,
  §2.10–2.11, §4.7–4.8.
* [selinger2011] P. Selinger, *A survey of graphical languages for monoidal categories*, LNP 813.
* [joyal-street1991] A. Joyal, R. Street, *The geometry of tensor calculus I*, Adv. Math. 88.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0PivotalTorsor

open CategoryTheory MonoidalCategory MathlibExt

universe v u v' u'

section Torsor

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]

/-- A **monoidal automorphism of the identity functor**: a natural automorphism `γ` of `𝟭 C`
with `γ_{X ⊗ Y} = γ_X ⊗ γ_Y` (the structure maps of `𝟭 C` are identities, so this is
`NatTrans.IsMonoidal` for `𝟭 C`). -/
def IsMonoidalAutOfId (γ : 𝟭 C ≅ 𝟭 C) : Prop :=
  ∀ X Y : C, γ.hom.app (X ⊗ Y) = γ.hom.app X ⊗ₘ γ.hom.app Y

omit [RightRigidCategory C] in
/-- A monoidal automorphism of `𝟭 C` is the identity on `𝟙_ C`. -/
theorem IsMonoidalAutOfId.app_unit {γ : 𝟭 C ≅ 𝟭 C} (hγ : IsMonoidalAutOfId γ) :
    γ.hom.app (𝟙_ C) = 𝟙 (𝟙_ C) := by
  have hnat := γ.hom.naturality (λ_ (𝟙_ C)).hom
  simp only [Functor.id_obj, Functor.id_map] at hnat
  rw [hγ, tensorHom_def] at hnat
  simp only [Functor.id_obj, Category.assoc, leftUnitor_naturality] at hnat
  have h1 : γ.hom.app (𝟙_ C) ▷ 𝟙_ C = 𝟙 _ := by
    have h' : (λ_ (𝟙_ C)).hom = γ.hom.app (𝟙_ C) ▷ 𝟙_ C ≫ (λ_ (𝟙_ C)).hom := by
      rw [← cancel_mono (γ.hom.app (𝟙_ C)), hnat, Category.assoc]
    rw [← cancel_mono (λ_ (𝟙_ C)).hom, Category.id_comp]
    exact h'.symm
  have h2 := rightUnitor_naturality (γ.hom.app (𝟙_ C))
  rw [h1, Category.id_comp] at h2
  simp only [Functor.id_obj] at h2
  rw [← cancel_epi (ρ_ (𝟙_ C)).hom, ← h2, Category.comp_id]

/-- Change a pivotal structure by a monoidal automorphism of `𝟭 C`: the new pivotor is
`γ_X ≫ a_X`. -/
def twistPivotal (P : PivotalCategory C) (γ : 𝟭 C ≅ 𝟭 C) (hγ : IsMonoidalAutOfId γ) :
    PivotalCategory C where
  pivotor := γ ≪≫ P.pivotor
  pivotor_tensor X Y := by
    simp only [Iso.trans_hom, NatTrans.comp_app, Category.assoc]
    have h := P.pivotor_tensor X Y
    try simp only at h
    rw [h, hγ X Y]
    rw [tensorHom_comp_tensorHom]

/-- The difference `a'_X ≫ a_X⁻¹` of two pivotal structures, an automorphism of `𝟭 C`. -/
def pivotalDifference (P P' : PivotalCategory C) : 𝟭 C ≅ 𝟭 C :=
  P'.pivotor ≪≫ P.pivotor.symm

theorem pivotalDifference_monoidal (P P' : PivotalCategory C) :
    IsMonoidalAutOfId (pivotalDifference P P') := by
  intro X Y
  have h := P.pivotor_tensor X Y
  have h' := P'.pivotor_tensor X Y
  have hinv : P.pivotor.inv.app (X ⊗ Y)
      = (tensorDoubleDualIso X Y).hom ≫ (P.pivotor.inv.app X ⊗ₘ P.pivotor.inv.app Y) := by
    rw [← cancel_epi (P.pivotor.hom.app (X ⊗ Y)), Iso.hom_inv_id_app, ← Category.assoc, h,
      tensorHom_comp_tensorHom, Iso.hom_inv_id_app, Iso.hom_inv_id_app, id_tensorHom_id]
    rfl
  simp only [pivotalDifference, Iso.trans_hom, Iso.symm_hom, NatTrans.comp_app]
  rw [hinv, ← Category.assoc, h', tensorHom_comp_tensorHom]

/-- **Pivotal structures form a torsor under the monoidal automorphisms of `𝟭 C`.**

* twisting a pivotal structure by a monoidal automorphism `γ` of `𝟭 C` is again pivotal
  (`twistPivotal`), and such a `γ` is the identity on `𝟙_ C`;
* the difference of two pivotal structures is a monoidal automorphism of `𝟭 C`, and twisting
  by it carries the first to the second (transitivity);
* the difference between `P` and `P` twisted by `γ` is `γ` (freeness);
* the trace for the twisted structure is the old trace with `γ` inserted:
  `tr_{γ·P}(f) = tr_P(f ≫ γ_X)`; in particular `d^{γ·P}_X = tr_P(γ_X)`. -/
theorem pivotal_structures_torsor :
    (∀ (γ : 𝟭 C ≅ 𝟭 C), IsMonoidalAutOfId γ → γ.hom.app (𝟙_ C) = 𝟙 (𝟙_ C)) ∧
    (∀ P P' : PivotalCategory C, IsMonoidalAutOfId (pivotalDifference P P') ∧
      twistPivotal P (pivotalDifference P P') (pivotalDifference_monoidal P P') = P') ∧
    (∀ (P : PivotalCategory C) (γ : 𝟭 C ≅ 𝟭 C) (hγ : IsMonoidalAutOfId γ),
      pivotalDifference P (twistPivotal P γ hγ) = γ) ∧
    (∀ (P : PivotalCategory C) (γ : 𝟭 C ≅ 𝟭 C) (hγ : IsMonoidalAutOfId γ) {X : C} (f : X ⟶ X),
      @qTrRight C _ _ _ (twistPivotal P γ hγ) X f = @qTrRight C _ _ _ P X (f ≫ γ.hom.app X)) := by
  refine ⟨fun γ hγ => hγ.app_unit, fun P P' => ⟨pivotalDifference_monoidal P P', ?_⟩, ?_, ?_⟩
  · cases P'
    simp only [twistPivotal, pivotalDifference]
    congr 1
    apply Iso.ext
    ext X
    simp
  · intro P γ hγ
    ext X
    change (γ.hom.app X ≫ P.pivotor.hom.app X) ≫ P.pivotor.inv.app X = γ.hom.app X
    simp
  · intro P γ hγ X f
    change η_ X Xᘁ ≫ (f ≫ γ.hom.app X ≫ P.pivotor.hom.app X) ▷ Xᘁ ≫ ε_ Xᘁ Xᘁᘁ =
      η_ X Xᘁ ≫ ((f ≫ γ.hom.app X) ≫ P.pivotor.hom.app X) ▷ Xᘁ ≫ ε_ Xᘁ Xᘁᘁ
    simp only [Category.assoc]

end Torsor

end QOU.PreTranscription.T0PivotalTorsor
