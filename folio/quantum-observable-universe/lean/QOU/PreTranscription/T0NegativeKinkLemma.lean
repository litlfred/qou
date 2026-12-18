import QOU.PreTranscription.T0KinkLemma
import QOU.PreTranscription.T0CurlIsTwist

/-!
# Stage `T0`: the negative kink lemma under `pivotalOfRibbon`

`T0KinkLemma.ptrRight_braiding_eq_twist` proves `ptr_V (β_{V,V}) = θ_V` in any balanced right rigid
category.  This file proves the other half: in a **ribbon** category (`θ_{Vᘁ} = (θ_V)ᘁ`) the
negative curl is the inverse twist,

  `ptr_V (β_{V,V}⁻¹) = θ_V⁻¹`   (`ptrRight_braiding_inv_eq_inv_twist`).

The ribbon axiom is needed: in a balanced category it is what lets the twist slide through the
evaluation (`RibbonPairing`).

**Proof outline.**

1. `curl_pull`: a curl `ρ⁻¹ ≫ V ◁ η ≫ α⁻¹ ≫ c ▷ Vᘁ ≫ α ≫ V ◁ (φ ▷ Vᘁ ≫ s) ≫ ρ` equals
   `φ ≫ (the same curl with s)` whenever `c ≫ V ◁ φ = φ ▷ V ≫ c`.  This is the naturality argument
   of the positive lemma, for a general crossing `c`.
2. `swap_eval_twist_sq`: `θ ▷ Vᘁ ≫ θ ▷ Vᘁ ≫ β_{V,Vᘁ} ≫ ε = β_{Vᘁ,V}⁻¹ ≫ ε`.  Balancing on
   `Vᘁ ⊗ V`, naturality of `θ` at `ε`, and the ribbon slide.
3. `inv_curl_eq_id`: the curl of `β⁻¹` closed with `β_{Vᘁ,V}⁻¹ ≫ ε` is the identity, by the inverse
   hexagon and one snake identity (the mirror of `key` in the positive lemma).
4. Then `ptr(β⁻¹) = θ ≫ curl(β⁻¹, β ≫ ε) = θ ≫ θ⁻¹ ≫ θ⁻¹ ≫ curl(β⁻¹, β⁻¹ ≫ ε) = θ⁻¹`.

Scope (a); no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only.

-- Ref: [kassel1995] Kassel, Quantum Groups, GTM 155, Springer 1995, Ch. XIV.3
-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. I.1
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0NegativeKinkLemma

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt QOU.MathlibExt
open QOU.PreTranscription.T0BraidClosureMarkov

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C]

/-- The curl of a crossing `c` on `V ⊗ V`, closed on the right with a pairing `s : V ⊗ Vᘁ ⟶ 𝟙`. -/
noncomputable def curl (V : C) (c : V ⊗ V ⟶ V ⊗ V) (s : V ⊗ Vᘁ ⟶ 𝟙_ C) : V ⟶ V :=
  (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ c ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫ V ◁ s ≫ (ρ_ V).hom

omit [BraidedCategory C] in
/-- **Pulling an endomorphism out of the closing pairing.**  If `φ` passes through the crossing
`c` from the right strand to the left one, then an endomorphism `φ` in front of the closing pairing
comes out of the curl in front. -/
theorem curl_pull (V : C) (c : V ⊗ V ⟶ V ⊗ V) (φ : V ⟶ V) (hc : c ≫ V ◁ φ = φ ▷ V ≫ c)
    (s : V ⊗ Vᘁ ⟶ 𝟙_ C) :
    curl V c (φ ▷ Vᘁ ≫ s) = φ ≫ curl V c s := by
  unfold curl
  have n1 : (α_ V V Vᘁ).hom ≫ V ◁ (φ ▷ Vᘁ) = (V ◁ φ) ▷ Vᘁ ≫ (α_ V V Vᘁ).hom :=
    (associator_naturality_middle V φ Vᘁ).symm
  have n3 : (α_ V V Vᘁ).inv ≫ (φ ▷ V) ▷ Vᘁ = φ ▷ (V ⊗ Vᘁ) ≫ (α_ V V Vᘁ).inv :=
    (associator_inv_naturality_left φ V Vᘁ).symm
  have n4 : V ◁ η_ V Vᘁ ≫ φ ▷ (V ⊗ Vᘁ) = φ ▷ 𝟙_ C ≫ V ◁ η_ V Vᘁ :=
    whisker_exchange φ (η_ V Vᘁ)
  have n5 : (ρ_ V).inv ≫ φ ▷ 𝟙_ C = φ ≫ (ρ_ V).inv := (rightUnitor_inv_naturality φ).symm
  calc (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ c ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫
        V ◁ (φ ▷ Vᘁ ≫ s) ≫ (ρ_ V).hom
      = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ c ▷ Vᘁ ≫
        ((α_ V V Vᘁ).hom ≫ V ◁ (φ ▷ Vᘁ)) ≫ V ◁ s ≫ (ρ_ V).hom := by simp
    _ = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ (c ≫ V ◁ φ) ▷ Vᘁ ≫
        (α_ V V Vᘁ).hom ≫ V ◁ s ≫ (ρ_ V).hom := by
      rw [n1]; simp
    _ = (ρ_ V).inv ≫ (V ◁ η_ V Vᘁ ≫ φ ▷ (V ⊗ Vᘁ)) ≫ (α_ V V Vᘁ).inv ≫ c ▷ Vᘁ ≫
        (α_ V V Vᘁ).hom ≫ V ◁ s ≫ (ρ_ V).hom := by
      rw [hc, comp_whiskerRight]
      simp only [Category.assoc]
      rw [← Category.assoc (α_ V V Vᘁ).inv, n3]
      simp
    _ = φ ≫ (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ c ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫
        V ◁ s ≫ (ρ_ V).hom := by
      rw [n4]
      simp only [Category.assoc]
      rw [reassoc_of% n5]

/-- **The curl of the inverse crossing, closed with the inverse-braided pairing, is the
identity.**  Mirror of `key` in `T0KinkLemma`, using the inverse hexagon. -/
theorem inv_curl_eq_id (V : C) :
    curl V (β_ V V).inv ((β_ Vᘁ V).inv ≫ ε_ V Vᘁ) = 𝟙 V := by
  unfold curl
  have h1 : (β_ V V).inv ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫ V ◁ (β_ Vᘁ V).inv
      = (α_ V V Vᘁ).hom ≫ (β_ (V ⊗ Vᘁ) V).inv ≫ (α_ V Vᘁ V).hom :=
    (hexagon_reverse_inv V Vᘁ V).symm
  have h2 : V ◁ η_ V Vᘁ ≫ (β_ (V ⊗ Vᘁ) V).inv = (β_ (𝟙_ C) V).inv ≫ η_ V Vᘁ ▷ V :=
    braiding_inv_naturality_right V (η_ V Vᘁ)
  have h3 : (ρ_ V).inv ≫ (β_ (𝟙_ C) V).inv = (λ_ V).inv := by
    rw [braiding_inv_tensorUnit_left]; simp
  have h4 : η_ V Vᘁ ▷ V ≫ (α_ V Vᘁ V).hom ≫ V ◁ ε_ V Vᘁ = (λ_ V).hom ≫ (ρ_ V).inv :=
    ExactPairing.evaluation_coevaluation V Vᘁ
  calc (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ (β_ V V).inv ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫
        V ◁ ((β_ Vᘁ V).inv ≫ ε_ V Vᘁ) ≫ (ρ_ V).hom
      = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫
        ((β_ V V).inv ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫ V ◁ (β_ Vᘁ V).inv) ≫ V ◁ ε_ V Vᘁ ≫
          (ρ_ V).hom := by simp
    _ = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫
        ((α_ V V Vᘁ).hom ≫ (β_ (V ⊗ Vᘁ) V).inv ≫ (α_ V Vᘁ V).hom) ≫ V ◁ ε_ V Vᘁ ≫
          (ρ_ V).hom := by rw [h1]
    _ = 𝟙 V := by
      simp only [Category.assoc, Iso.inv_hom_id_assoc]
      rw [reassoc_of% h2, reassoc_of% h3, reassoc_of% h4]
      simp

section Ribbon

variable [RibbonCategory C]

open BalancedCategory

/-- **The ribbon slide**: the twist of `Vᘁ` and the twist of `V` agree on the evaluation. -/
theorem ribbon_slide (V : C) :
    twist Vᘁ ▷ V ≫ ε_ V Vᘁ = Vᘁ ◁ twist V ≫ ε_ V Vᘁ := by
  rw [RibbonCategory.twist_dual]
  exact rightAdjointMate_comp_evaluation (twist V)

/-- **Two twists turn the braided pairing into the inverse-braided pairing.**
`θ ▷ Vᘁ ≫ θ ▷ Vᘁ ≫ β_{V,Vᘁ} ≫ ε = β_{Vᘁ,V}⁻¹ ≫ ε`, from balancing on `Vᘁ ⊗ V`, naturality of the
twist at `ε`, and the ribbon slide. -/
theorem swap_eval_twist_sq (V : C) :
    twist V ▷ Vᘁ ≫ twist V ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ = (β_ Vᘁ V).inv ≫ ε_ V Vᘁ := by
  apply (cancel_epi (β_ Vᘁ V).hom).1
  rw [Iso.hom_inv_id_assoc]
  have bal : (β_ Vᘁ V).hom ≫ (β_ V Vᘁ).hom ≫ (twist Vᘁ ⊗ₘ twist V) ≫ ε_ V Vᘁ = ε_ V Vᘁ := by
    have h := twist_naturality (ε_ V Vᘁ)
    rw [twist_unit, Category.comp_id, twist_tensor] at h
    simpa only [Category.assoc] using h
  have sl : (twist Vᘁ ⊗ₘ twist V) ≫ ε_ V Vᘁ = Vᘁ ◁ twist V ≫ Vᘁ ◁ twist V ≫ ε_ V Vᘁ := by
    rw [tensorHom_def, Category.assoc, ← whisker_exchange_assoc, ribbon_slide]
  rw [sl] at bal
  conv_rhs => rw [← bal]
  simp only [braiding_naturality_left_assoc]

/-- **The negative kink lemma.**  In a ribbon category, under `pivotalOfRibbon`, the partial
trace of the inverse crossing is the inverse twist: `ptr_V (β_{V,V}⁻¹) = θ_V⁻¹`. -/
theorem ptrRight_braiding_inv_eq_inv_twist (V : C) :
    ptrRight (β_ V V).inv = inv (twist V) := by
  -- the transported evaluation is `θ ▷ Vᘁ ≫ β_{V,Vᘁ} ≫ ε`
  have hpiv : pivEv V = twist V ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ := by
    unfold pivEv
    show ((twist V ≫ (drinfeldIso V).hom) ▷ Vᘁ) ≫ _ = _
    rw [comp_whiskerRight, Category.assoc, drinfeldIso, rightDualIso_hom_evaluation]
    rfl
  have hptr : ptrRight (β_ V V).inv = curl V (β_ V V).inv (pivEv V) := by
    unfold ptrRight curl; rfl
  have hc : ∀ φ : V ⟶ V, (β_ V V).inv ≫ V ◁ φ = φ ▷ V ≫ (β_ V V).inv := fun φ =>
    (braiding_inv_naturality_left φ V).symm
  have hθ : ((inv (twist V)) ▷ Vᘁ ≫ (inv (twist V)) ▷ Vᘁ ≫ (β_ Vᘁ V).inv ≫ ε_ V Vᘁ)
      = (β_ V Vᘁ).hom ≫ ε_ V Vᘁ := by
    rw [← swap_eval_twist_sq]
    simp only [← comp_whiskerRight_assoc, IsIso.inv_hom_id_assoc, IsIso.inv_hom_id,
      id_whiskerRight, Category.id_comp]
  rw [hptr, hpiv, curl_pull V _ _ (hc _), ← hθ, curl_pull V _ _ (hc _),
    curl_pull V _ _ (hc _), inv_curl_eq_id]
  simp

/-- **Markov II with the framing, negative crossing.**  The partial trace of a braid stabilised by
`β_{V,V}⁻¹` is the braid followed by `θ_V⁻¹` on its last strand. -/
theorem ptrRight_stabilise_inv_twist {X V : C} (β : X ⊗ V ⟶ X ⊗ V) :
    ptrRight (stabilise β (β_ V V).inv) = β ≫ (X ◁ inv (twist V)) := by
  rw [ptrRight_stabilise, ptrRight_braiding_inv_eq_inv_twist]

/-- The balancing twist of a ribbon category as a `T0FullTwist.Twist`. -/
noncomputable def ribbonTwist : T0FullTwist.Twist C where
  θ := twistNatIso
  balance X Y := by
    simp only [twistNatIso_hom_app, twist_tensor]
    simp

/-- **The Conditional class `CurlIsTwist` holds in every ribbon category**, for the ribbon pivotal
structure `pivotalOfRibbon` and the balancing twist: both kink lemmas. -/
instance curlIsTwist_ribbon : T0CurlIsTwist.CurlIsTwist (ribbonTwist (C := C)) where
  curl_pos V := T0KinkLemma.ptrRight_braiding_eq_twist V
  curl_neg V := by
    rw [ptrRight_braiding_inv_eq_inv_twist]
    rfl

end Ribbon

end QOU.PreTranscription.T0NegativeKinkLemma

#print axioms QOU.PreTranscription.T0NegativeKinkLemma.ptrRight_braiding_inv_eq_inv_twist
#print axioms QOU.PreTranscription.T0NegativeKinkLemma.curlIsTwist_ribbon
