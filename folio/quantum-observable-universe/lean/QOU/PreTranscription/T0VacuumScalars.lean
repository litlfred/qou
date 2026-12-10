import MathlibExt.PivotalTrace

/-!
# Stage `T0`: closed diagrams commute and act on every hom-set

`unit_endomorphisms_commute_and_act`: in any monoidal category the closed diagrams
`End (𝟙_ C)` form a commutative monoid (Eckmann–Hilton, `MathlibExt.endUnit_comm`), their
composition is their tensor product, and every `X ⟶ Y` carries a unital associative action of
`End (𝟙_ C)` balanced with composition; with a braiding the left and right actions agree.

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

namespace QOU.PreTranscription.T0VacuumScalars

open CategoryTheory MonoidalCategory MathlibExt

universe v u v' u'

section Scalars

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The action of a closed diagram `s : 𝟙 ⟶ 𝟙` on a morphism `f : X ⟶ Y`: place `s` beside the
source strand (through the left unitor) and then apply `f`. -/
def scalarSMul (s : 𝟙_ C ⟶ 𝟙_ C) {X Y : C} (f : X ⟶ Y) : X ⟶ Y :=
  (λ_ X).inv ≫ (s ▷ X) ≫ (λ_ X).hom ≫ f

/-- A closed diagram slides along any strand: acting before or after `f` is the same. -/
theorem scalar_slides {X Y : C} (s : 𝟙_ C ⟶ 𝟙_ C) (f : X ⟶ Y) :
    (λ_ X).inv ≫ (s ▷ X) ≫ (λ_ X).hom ≫ f = f ≫ (λ_ Y).inv ≫ (s ▷ Y) ≫ (λ_ Y).hom := by
  rw [← leftUnitor_naturality, ← whisker_exchange_assoc, ← leftUnitor_inv_naturality_assoc]

/-- On the unit object the action is composition. -/
theorem scalarSMul_unit (s t : 𝟙_ C ⟶ 𝟙_ C) : scalarSMul s t = s ≫ t := by
  unfold scalarSMul
  rw [unitors_inv_equal, unitors_equal, ← rightUnitor_inv_naturality_assoc, Iso.inv_hom_id_assoc]

/-- Composition of closed diagrams is their tensor product, read through the unitors. -/
theorem comp_eq_tensor (s t : 𝟙_ C ⟶ 𝟙_ C) :
    s ≫ t = (λ_ (𝟙_ C)).inv ≫ (s ⊗ₘ t) ≫ (λ_ (𝟙_ C)).hom := by
  rw [tensorHom_def]
  simp only [Category.assoc]
  rw [leftUnitor_naturality, ← scalarSMul_unit]
  rfl

/-- **Closed diagrams commute and act on every hom-set.**

* `End (𝟙_ C)` is commutative (Eckmann–Hilton, `MathlibExt.endUnit_comm`);
* composition of closed diagrams is their tensor product;
* `scalarSMul` is unital and associative, and composition is compatible with it on both sides,
  so every `X ⟶ Y` is a module (an act) over the commutative monoid `End (𝟙_ C)`;
* with a braiding, acting on the left of a strand is the same as acting on its right. -/
theorem unit_endomorphisms_commute_and_act :
    (∀ s t : 𝟙_ C ⟶ 𝟙_ C, s ≫ t = t ≫ s) ∧
    (∀ s t : 𝟙_ C ⟶ 𝟙_ C, s ≫ t = (λ_ (𝟙_ C)).inv ≫ (s ⊗ₘ t) ≫ (λ_ (𝟙_ C)).hom) ∧
    (∀ {X Y : C} (f : X ⟶ Y), scalarSMul (𝟙 (𝟙_ C)) f = f) ∧
    (∀ (s t : 𝟙_ C ⟶ 𝟙_ C) {X Y : C} (f : X ⟶ Y),
      scalarSMul s (scalarSMul t f) = scalarSMul (s ≫ t) f) ∧
    (∀ (s : 𝟙_ C ⟶ 𝟙_ C) {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z),
      scalarSMul s f ≫ g = scalarSMul s (f ≫ g) ∧ f ≫ scalarSMul s g = scalarSMul s (f ≫ g)) ∧
    (∀ [BraidedCategory C] (X : C) (s : 𝟙_ C ⟶ 𝟙_ C),
      (ρ_ X).inv ≫ (X ◁ s) ≫ (ρ_ X).hom = (λ_ X).inv ≫ (s ▷ X) ≫ (λ_ X).hom) := by
  refine ⟨endUnit_comm, comp_eq_tensor, ?_, ?_, ?_, ?_⟩
  · intro X Y f
    simp [scalarSMul]
  · intro s t X Y f
    simp only [scalarSMul, Category.assoc, Iso.hom_inv_id_assoc, comp_whiskerRight]
  · intro s X Y Z f g
    refine ⟨by simp [scalarSMul], ?_⟩
    have h := scalar_slides s f
    unfold scalarSMul
    exact ((reassoc_of% h) g).symm
  · intro _ X s
    exact rightScalar_eq_leftScalar_of_braided X s

end Scalars

end QOU.PreTranscription.T0VacuumScalars
