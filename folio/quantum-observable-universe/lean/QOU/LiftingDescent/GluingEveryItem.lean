/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.TwistedEquivalence

/-!
# Gluing of twisted deformations: every item in one theorem

`gluing_every_item`: over a cover on which the Čech complexes of the layers are contractible, every
twisted deformation is equivalent to an untwisted one that glues, untwisted deformations that are twisted
gauge equivalent are gauge equivalent, twisted gauge equivalence is an equivalence relation, and a
refinement of the cover pulls back twisted deformations and their equivalences.

-- Ref: [yekutieli2015-twisted-dq] §5, Thm 7.2 and Cor 7.5
-/

set_option autoImplicit false

universe w u

namespace QOU.LiftingDescent

open CategoryTheory Opposite TopologicalSpace CentralExtension.Cech MathlibExt.AdicDeformation

variable {X : Type u} [TopologicalSpace X] {I : Type w} {R : Type w} [CommRing R]
  {𝔞 : Ideal R} {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R} {U : I → Opens X}

/-- **Every item of the proposition on gluing twisted deformations.** Items 1 and 2 are as in
`global_gluing`. Item 3: twisted gauge equivalence is reflexive, symmetric and transitive; for a
refinement `W j ≤ U (ρ j)` the twisted deformation `G.restrict ρ hρ` has the gluing maps and gauge
elements of `G`, equivalent twisted deformations restrict to equivalent ones, and two refinement maps give
equivalent restrictions. -/
theorem gluing_every_item (K : ∀ n, Contraction (layer 𝔞 𝒪 n) U) :
    ((∀ {D : ∀ i, Deformation 𝔞 𝒪 (U i)} (G : TwistedDeformation U D),
      ∃ (H : TwistedDeformation U D) (_ : TwistedGaugeEquiv G H),
        (∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
          H.g i j k p q r = 1) ∧
        H.IsStrict ∧
        ((∀ i, HasGluing (U i) (D i).A) → HasGluing ⊤ H.glued) ∧
        ∃ e : ∀ (k : I) ⦃T : Opens X⦄ (_ : T ⟶ U k),
            H.glued.obj (op T) ≃ₐ[R] (D k).A.obj (op T),
          (∀ (k : I) ⦃T S : Opens X⦄ (f : T ⟶ S) (a : S ⟶ U k) (s : H.glued.obj (op S)),
            e k (f ≫ a) ((H.glued.map f.op).hom s) = ((D k).A.map f.op).hom (e k a s)) ∧
          ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (s : H.glued.obj (op T)),
            e i p s = H.ψ i j p q (e j q s)) ∧
    (∀ {D D' : ∀ i, Deformation 𝔞 𝒪 (U i)} {G : TwistedDeformation U D}
      {G' : TwistedDeformation U D'} (_ : TwistedGaugeEquiv G G'),
      (∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
        G.g i j k p q r = 1) →
      (∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
        G'.g i j k p q r = 1) →
      ∃ F : LocalIso U D D', ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j)
        (x : (D j).A.obj (op T)), G'.ψ i j p q (F.θ j q x) = F.θ i p (G.ψ i j p q x))) ∧
    ((∀ {D : ∀ i, Deformation 𝔞 𝒪 (U i)} (G : TwistedDeformation U D), Nonempty (TwistedGaugeEquiv G G)) ∧
      (∀ {D D' : ∀ i, Deformation 𝔞 𝒪 (U i)} (G : TwistedDeformation U D) (G' : TwistedDeformation U D'),
        Nonempty (TwistedGaugeEquiv G G') → Nonempty (TwistedGaugeEquiv G' G)) ∧
      ∀ {D D' D'' : ∀ i, Deformation 𝔞 𝒪 (U i)} (G : TwistedDeformation U D)
        (G' : TwistedDeformation U D') (G'' : TwistedDeformation U D''),
        Nonempty (TwistedGaugeEquiv G G') → Nonempty (TwistedGaugeEquiv G' G'') →
          Nonempty (TwistedGaugeEquiv G G'')) ∧
    ∀ {J : Type w} {W : J → Opens X} (ρ : J → I) (hρ : ∀ j, W j ⟶ U (ρ j)),
      (∀ {D : ∀ i, Deformation 𝔞 𝒪 (U i)} (G : TwistedDeformation U D),
        (∀ (i j k : J) ⦃T : Opens X⦄ (p : T ⟶ W i) (q : T ⟶ W j) (r : T ⟶ W k),
          (G.restrict ρ hρ).g i j k p q r = G.g (ρ i) (ρ j) (ρ k) (p ≫ hρ i) (q ≫ hρ j) (r ≫ hρ k)) ∧
        (∀ (i j : J) ⦃T : Opens X⦄ (p : T ⟶ W i) (q : T ⟶ W j) (x : (D (ρ j)).A.obj (op T)),
          (G.restrict ρ hρ).ψ i j p q x = G.ψ (ρ i) (ρ j) (p ≫ hρ i) (q ≫ hρ j) x) ∧
        ∀ (ρ' : J → I) (hρ' : ∀ j, W j ⟶ U (ρ' j)),
          Nonempty (TwistedGaugeEquiv (G.restrict ρ hρ) (G.restrict ρ' hρ'))) ∧
      ∀ {D D' : ∀ i, Deformation 𝔞 𝒪 (U i)} (G : TwistedDeformation U D) (G' : TwistedDeformation U D'),
        Nonempty (TwistedGaugeEquiv G G') →
          Nonempty (TwistedGaugeEquiv (G.restrict ρ hρ) (G'.restrict ρ hρ)) := by
  have H := global_gluing K
  refine ⟨⟨H.1, H.2⟩, ⟨fun G => ?_, fun _ _ ⟨e⟩ => ⟨e.symm⟩, fun _ _ _ ⟨e⟩ ⟨e'⟩ => ⟨e.trans e'⟩⟩,
    fun ρ hρ => ⟨fun G => ⟨fun _ _ _ _ _ _ _ => rfl, fun _ _ _ _ _ _ => rfl,
      fun ρ' hρ' => ⟨G.refineEquiv hρ ρ' hρ'⟩⟩, fun _ _ ⟨e⟩ => ⟨e.restrict ρ hρ⟩⟩⟩
  obtain ⟨_, e, -⟩ := H.1 G
  exact ⟨e.trans e.symm⟩

end QOU.LiftingDescent
