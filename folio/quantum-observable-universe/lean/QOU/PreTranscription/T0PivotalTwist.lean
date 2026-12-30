import QOU.PreTranscription.T0NegativeKinkLemma

/-!
# Stage `T0`: pivotal structures are balancing twists, and the curls are read off them

Let `C` be a braided category with right duals.

* `pivotalEquivBalanced` — composing with the Drinfeld isomorphism `X ≅ Xᘁᘁ` is a bijection from
  the pivotal structures (monoidal natural isomorphisms `𝟭 ≅ ᘁᘁ`) to the balancing twists.
* `ptrRight_braiding` — for **every** pivotal structure the positive curl `ptr_V (β_{V,V})` is the
  corresponding twist `θ_V`.
* `mate_ptrRight_braiding_inv` — for every pivotal structure the dual of the negative curl is the
  inverse twist of the dual object, `(ptr_V (β_{V,V}⁻¹))ᘁ = θ_{Vᘁ}⁻¹`.
* `ptrRight_braiding_inv_iff` — so the negative curl is `θ_V⁻¹` exactly when `θ_{Vᘁ} = (θ_V)ᘁ`,
  the ribbon condition at `V`.
* `curl_is_twist` — the statements about the curls together, with Markov II.

No ground ring, no `q`, no `sorry`, no axioms beyond the standard three.

## References

* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Ch. I.
* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor categories*, AMS 2015, § 8.10.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0PivotalTwist

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt QOU.MathlibExt
open QOU.PreTranscription.T0BraidClosureMarkov QOU.PreTranscription.T0NegativeKinkLemma

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [BraidedCategory C]

section Twist

variable [PivotalCategory C]

/-- The twist of a pivotal structure: the pivotor followed by the inverse Drinfeld isomorphism. -/
noncomputable def pivotalTwist (X : C) : X ≅ X :=
  PivotalCategory.pivotorApp X ≪≫ (drinfeldIso X).symm

theorem pivotalTwist_hom_drinfeld (X : C) :
    (pivotalTwist X).hom ≫ (drinfeldIso X).hom = (PivotalCategory.pivotorApp X).hom := by
  simp [pivotalTwist]

theorem pivotalTwist_naturality {X Y : C} (f : X ⟶ Y) :
    (pivotalTwist X).hom ≫ f = f ≫ (pivotalTwist Y).hom := by
  rw [← cancel_mono (drinfeldIso Y).hom, Category.assoc, Category.assoc, drinfeldIso_naturality,
    pivotalTwist_hom_drinfeld, PivotalCategory.pivotor_naturality, ← pivotalTwist_hom_drinfeld,
    Category.assoc]

theorem pivotalTwist_tensor (X Y : C) :
    (pivotalTwist (X ⊗ Y)).hom
      = (β_ X Y).hom ≫ (β_ Y X).hom ≫ ((pivotalTwist X).hom ⊗ₘ (pivotalTwist Y).hom) := by
  have h := PivotalCategory.pivotorApp_tensor X Y
  rw [← pivotalTwist_hom_drinfeld, ← pivotalTwist_hom_drinfeld X, ← pivotalTwist_hom_drinfeld Y,
    Category.assoc, drinfeldIso_comp_tensorDoubleDualIso, pivotorTensor_hom,
    ← tensorHom_comp_tensorHom, ← Category.assoc, ← Category.assoc,
    cancel_mono ((drinfeldIso X).hom ⊗ₘ (drinfeldIso Y).hom)] at h
  rw [← h]
  have n := pivotalTwist_naturality (X := X ⊗ Y) ((β_ X Y).hom ≫ (β_ Y X).hom)
  calc (pivotalTwist (X ⊗ Y)).hom
      = (pivotalTwist (X ⊗ Y)).hom ≫ ((β_ X Y).hom ≫ (β_ Y X).hom) ≫
          (β_ Y X).inv ≫ (β_ X Y).inv := by simp
    _ = _ := by rw [← Category.assoc, n]; simp

theorem pivotalTwist_unit : (pivotalTwist (𝟙_ C)).hom = 𝟙 (𝟙_ C) := by
  have h := pivotalTwist_tensor (𝟙_ C) (𝟙_ C)
  have hβ : (β_ (𝟙_ C) (𝟙_ C)).hom ≫ (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 _ := by
    rw [braiding_tensorUnit_left]
    simp [unitors_equal]
  rw [reassoc_of% hβ] at h
  have n := pivotalTwist_naturality (λ_ (𝟙_ C)).hom
  rw [h, tensorHom_def, Category.assoc, leftUnitor_naturality] at n
  rw [unitors_equal, rightUnitor_naturality_assoc] at n
  have n' := (cancel_epi (ρ_ (𝟙_ C)).hom).1 n
  exact (cancel_epi (pivotalTwist (𝟙_ C)).hom).1 (by rw [n', Category.comp_id])

/-- **A pivotal structure on a braided category with right duals gives a balancing twist.** -/
noncomputable def balancedOfPivotal : BalancedCategory C where
  twist X := (pivotalTwist X).hom
  twist_isIso _ := inferInstance
  twist_unit := pivotalTwist_unit
  twist_naturality := pivotalTwist_naturality
  twist_tensor := pivotalTwist_tensor

end Twist

/-- **A balancing twist gives a pivotal structure**: the twist followed by the Drinfeld
isomorphism. -/
noncomputable def pivotalOfBalanced (b : BalancedCategory C) : PivotalCategory C :=
  PivotalCategory.ofPointwise
    (fun X => BalancedCategory.twistIso X ≪≫ drinfeldIso X)
    (fun {X Y} f => by
      simp only [Iso.trans_hom, BalancedCategory.twistIso_hom]
      rw [← Category.assoc, ← BalancedCategory.twist_naturality, Category.assoc,
        drinfeldIso_naturality, Category.assoc])
    (fun X Y => by
      simp only [Iso.trans_hom, BalancedCategory.twistIso_hom, Category.assoc]
      exact twist_drinfeld_monoidal_tensorDoubleDualIso X Y)

omit [BraidedCategory C] in
theorem pivotal_ext {p p' : PivotalCategory C}
    (h : ∀ X : C, p.pivotor.hom.app X = p'.pivotor.hom.app X) : p = p' := by
  cases p with | mk a ha => cases p' with | mk b hb =>
  have : a = b := by
    ext X
    exact h X
  subst this
  rfl

omit [RightRigidCategory C] in
theorem balanced_ext {b b' : BalancedCategory C}
    (h : ∀ X : C, b.twist X = b'.twist X) : b = b' := by
  cases b with | mk a _ _ _ _ => cases b' with | mk a' _ _ _ _ =>
  have : a = a' := funext h
  subst this
  rfl

/-- **Pivotal structures are balancing twists.** -/
noncomputable def pivotalEquivBalanced : PivotalCategory C ≃ BalancedCategory C where
  toFun p := @balancedOfPivotal C _ _ _ _ p
  invFun := pivotalOfBalanced
  left_inv p := pivotal_ext fun X => by
    letI := p
    exact pivotalTwist_hom_drinfeld X
  right_inv b := balanced_ext fun X => by
    letI := pivotalOfBalanced b
    refine (cancel_mono (drinfeldIso X).hom).1 ?_
    exact pivotalTwist_hom_drinfeld X

section Curl

variable [PivotalCategory C]

/-- The pivotal evaluation is the twist followed by the braided evaluation. -/
theorem pivEv_eq (V : C) :
    pivEv V = (pivotalTwist V).hom ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ := by
  unfold pivEv
  show ((PivotalCategory.pivotorApp V).hom ▷ Vᘁ) ≫ _ = _
  rw [← pivotalTwist_hom_drinfeld, comp_whiskerRight, Category.assoc, drinfeldIso,
    rightDualIso_hom_evaluation]
  rfl

omit [BraidedCategory C] in
theorem ptrRight_eq_curl (V : C) (c : V ⊗ V ⟶ V ⊗ V) : ptrRight c = curl V c (pivEv V) := rfl

omit [PivotalCategory C] in
/-- The curl of the crossing, closed with the braided pairing, is the identity. -/
theorem curl_eq_id (V : C) : curl V (β_ V V).hom ((β_ V Vᘁ).hom ≫ ε_ V Vᘁ) = 𝟙 V := by
  unfold curl
  have h1 : (β_ V V).hom ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫ V ◁ (β_ V Vᘁ).hom
      = (α_ V V Vᘁ).hom ≫ (β_ V (V ⊗ Vᘁ)).hom ≫ (α_ V Vᘁ V).hom :=
    (hexagon_forward V V Vᘁ).symm
  have h2 : V ◁ η_ V Vᘁ ≫ (β_ V (V ⊗ Vᘁ)).hom = (β_ V (𝟙_ C)).hom ≫ η_ V Vᘁ ▷ V :=
    braiding_naturality_right V (η_ V Vᘁ)
  have h3 : (ρ_ V).inv ≫ (β_ V (𝟙_ C)).hom = (λ_ V).inv := by
    rw [braiding_tensorUnit_right]; simp
  have h4 : η_ V Vᘁ ▷ V ≫ (α_ V Vᘁ V).hom ≫ V ◁ ε_ V Vᘁ = (λ_ V).hom ≫ (ρ_ V).inv :=
    ExactPairing.evaluation_coevaluation V Vᘁ
  calc (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ (β_ V V).hom ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫
        V ◁ ((β_ V Vᘁ).hom ≫ ε_ V Vᘁ) ≫ (ρ_ V).hom
      = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫
        ((β_ V V).hom ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫ V ◁ (β_ V Vᘁ).hom) ≫ V ◁ ε_ V Vᘁ ≫
          (ρ_ V).hom := by simp
    _ = 𝟙 V := by
      rw [h1]
      simp only [Category.assoc, Iso.inv_hom_id_assoc]
      rw [reassoc_of% h2, reassoc_of% h3, reassoc_of% h4]
      simp

/-- **The positive curl is the twist**, for every pivotal structure. -/
theorem ptrRight_braiding (V : C) : ptrRight (β_ V V).hom = (pivotalTwist V).hom := by
  rw [ptrRight_eq_curl, pivEv_eq,
    curl_pull V _ _ (braiding_naturality_left (pivotalTwist V).hom V).symm, curl_eq_id,
    Category.comp_id]

omit [PivotalCategory C] in
/-- Taking duals is faithful. -/
theorem mate_injective {X Y : C} {f g : X ⟶ Y} (h : fᘁ = gᘁ) : f = g := by
  have hf := drinfeldIso_naturality f
  rw [h, ← drinfeldIso_naturality g] at hf
  exact (cancel_mono (drinfeldIso Y).hom).1 hf

omit [PivotalCategory C] in
/-- Every endomorphism of the dual is the dual of an endomorphism; automorphisms come from
automorphisms. -/
theorem exists_mate (V : C) (g : Vᘁ ≅ Vᘁ) : ∃ ψ : V ≅ V, ψ.homᘁ = g.hom := by
  have m1 : (g.inv)ᘁ ≫ (g.hom)ᘁ = 𝟙 _ := by
    rw [← comp_rightAdjointMate, Iso.hom_inv_id, rightAdjointMate_id]
  have m2 : (g.hom)ᘁ ≫ (g.inv)ᘁ = 𝟙 _ := by
    rw [← comp_rightAdjointMate, Iso.inv_hom_id, rightAdjointMate_id]
  refine ⟨drinfeldIso V ≪≫ ⟨(g.hom)ᘁ, (g.inv)ᘁ, m2, m1⟩ ≪≫ (drinfeldIso V).symm, ?_⟩
  apply mate_injective
  refine (cancel_epi (drinfeldIso V).hom).1 ?_
  rw [← drinfeldIso_naturality]
  simp

/-- **The negative curl**: with `ψ` the automorphism of `V` whose dual is the twist of `Vᘁ`, the
curl of the inverse crossing is `ψ⁻¹`. -/
theorem ptrRight_braiding_inv (V : C) (ψ : V ≅ V) (hψ : ψ.homᘁ = (pivotalTwist (Vᘁ)).hom) :
    ptrRight (β_ V V).inv = ψ.inv := by
  have hc : ∀ φ : V ⟶ V, (β_ V V).inv ≫ V ◁ φ = φ ▷ V ≫ (β_ V V).inv := fun φ =>
    (braiding_inv_naturality_left φ V).symm
  have key : ((pivotalTwist V).hom ≫ ψ.hom) ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ
      = (β_ Vᘁ V).inv ≫ ε_ V Vᘁ := by
    apply (cancel_epi (β_ Vᘁ V).hom).1
    rw [Iso.hom_inv_id_assoc]
    have bal : (β_ Vᘁ V).hom ≫ (β_ V Vᘁ).hom ≫
        ((pivotalTwist (Vᘁ)).hom ⊗ₘ (pivotalTwist V).hom) ≫ ε_ V Vᘁ = ε_ V Vᘁ := by
      have h := pivotalTwist_naturality (ε_ V Vᘁ)
      rw [pivotalTwist_unit, Category.comp_id, pivotalTwist_tensor] at h
      simpa only [Category.assoc] using h
    have sl : ((pivotalTwist (Vᘁ)).hom ⊗ₘ (pivotalTwist V).hom) ≫ ε_ V Vᘁ
        = Vᘁ ◁ ((pivotalTwist V).hom ≫ ψ.hom) ≫ ε_ V Vᘁ := by
      rw [tensorHom_def, Category.assoc, ← whisker_exchange_assoc, ← hψ,
        rightAdjointMate_comp_evaluation, whiskerLeft_comp, Category.assoc]
    rw [sl] at bal
    conv_rhs => rw [← bal]
    simp only [braiding_naturality_left_assoc]
  have h1 : ((pivotalTwist V).hom ≫ ψ.hom) ≫ curl V (β_ V V).inv ((β_ V Vᘁ).hom ≫ ε_ V Vᘁ)
      = 𝟙 V := by
    rw [← curl_pull V _ _ (hc _), key, inv_curl_eq_id]
  rw [pivotalTwist_naturality ψ.hom, Category.assoc, ← curl_pull V _ _ (hc _), ← pivEv_eq,
    ← ptrRight_eq_curl] at h1
  exact (cancel_epi ψ.hom).1 (by rw [h1, Iso.hom_inv_id])

/-- **The dual of the negative curl is the inverse twist of the dual.** -/
theorem mate_ptrRight_braiding_inv (V : C) :
    (ptrRight (β_ V V).inv)ᘁ = (pivotalTwist (Vᘁ)).inv := by
  obtain ⟨ψ, hψ⟩ := exists_mate V (pivotalTwist (Vᘁ))
  rw [ptrRight_braiding_inv V ψ hψ, ← cancel_epi (pivotalTwist (Vᘁ)).hom, Iso.hom_inv_id, ← hψ,
    ← comp_rightAdjointMate, Iso.inv_hom_id, rightAdjointMate_id]

/-- **The negative curl is the inverse twist exactly when the twist is ribbon at `V`.** -/
theorem ptrRight_braiding_inv_iff (V : C) :
    ptrRight (β_ V V).inv = (pivotalTwist V).inv ↔
      (pivotalTwist (Vᘁ)).hom = (pivotalTwist V).homᘁ := by
  constructor
  · intro h
    have h2 := mate_ptrRight_braiding_inv V
    rw [h] at h2
    rw [← cancel_mono (pivotalTwist (Vᘁ)).inv, Iso.hom_inv_id, ← h2, ← comp_rightAdjointMate,
      Iso.inv_hom_id, rightAdjointMate_id]
  · intro h
    exact ptrRight_braiding_inv V (pivotalTwist V) h.symm

/-- **The curl is the twist** (items 2 to 4 of the page).  Let `C` be a braided category with right duals and
a pivotal structure, and `θ` its twist.  The positive curl is `θ_V`; the dual of the negative curl
is `θ_{Vᘁ}⁻¹`; the negative curl is `θ_V⁻¹` exactly when `θ_{Vᘁ} = (θ_V)ᘁ`; and closing a strand
stabilised by one positive crossing puts one twist on it. -/
theorem curl_is_twist :
    (∀ V : C, ptrRight (β_ V V).hom = (pivotalTwist V).hom) ∧
    (∀ V : C, (ptrRight (β_ V V).inv)ᘁ = (pivotalTwist (Vᘁ)).inv) ∧
    (∀ V : C, ptrRight (β_ V V).inv = (pivotalTwist V).inv ↔
      (pivotalTwist (Vᘁ)).hom = (pivotalTwist V).homᘁ) ∧
    (∀ {X V : C} (β : X ⊗ V ⟶ X ⊗ V),
      ptrRight (stabilise β (β_ V V).hom) = β ≫ (X ◁ (pivotalTwist V).hom)) :=
  ⟨ptrRight_braiding, mate_ptrRight_braiding_inv, ptrRight_braiding_inv_iff,
    fun β => by rw [ptrRight_stabilise, ptrRight_braiding]⟩

end Curl

end QOU.PreTranscription.T0PivotalTwist
