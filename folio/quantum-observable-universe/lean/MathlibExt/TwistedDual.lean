import MathlibExt.InternalEndFrobenius

/-!
# The closed trace of a twisted dual

An automorphism `k` of `W` twists a left duality `W' ⊣ W` into another one (`twist`), and the closed
trace of `f` for the twisted duality is that of `f ≫ k` for the old one (`closedTrace_twist`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

universe v u w

namespace MathlibExt.InternalEndFrobenius

section Twist

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {W : C} (W' : C)

/-- The duality `W' ⊣ W` twisted by an automorphism of `W`. -/
@[reducible] def twist [ExactPairing W' W] (k : W ≅ W) : ExactPairing W' W where
  coevaluation' := η_ W' W ≫ W' ◁ k.inv
  evaluation' := k.hom ▷ W' ≫ ε_ W' W
  coevaluation_evaluation' := by
    calc _ = W ◁ η_ W' W ≫ (W ◁ (W' ◁ k.inv) ≫ k.hom ▷ (W' ⊗ W)) ⊗≫ ε_ W' W ▷ W := by monoidal
      _ = (W ◁ η_ W' W ≫ k.hom ▷ (W' ⊗ W)) ⊗≫ ((W ⊗ W') ◁ k.inv ≫ ε_ W' W ▷ W) := by
          rw [whisker_exchange]; monoidal
      _ = k.hom ▷ 𝟙_ C ⊗≫ (W ◁ η_ W' W ⊗≫ ε_ W' W ▷ W) ⊗≫ 𝟙_ C ◁ k.inv := by
          rw [whisker_exchange, whisker_exchange]; monoidal
      _ = 𝟙 _ ⊗≫ (k.hom ≫ k.inv) ⊗≫ 𝟙 _ := by rw [snake₁ W' W]; monoidal
      _ = _ := by rw [k.hom_inv_id]; monoidal
  evaluation_coevaluation' := by
    calc _ = η_ W' W ▷ W' ⊗≫ W' ◁ ((k.inv ≫ k.hom) ▷ W') ⊗≫ W' ◁ ε_ W' W := by monoidal
      _ = η_ W' W ▷ W' ⊗≫ W' ◁ ε_ W' W := by rw [k.inv_hom_id]; monoidal
      _ = _ := by rw [snake₂ W' W]; monoidal

/-- The closed trace of a twisted duality. -/
theorem closedTrace_twist [ExactPairing W W'] [p : ExactPairing W' W] (k : W ≅ W) (f : W ⟶ W) :
    @closedTrace C _ _ W W' _ (twist W' k) f = closedTrace W' (f ≫ k.hom) := by
  show η_ W W' ≫ f ▷ W' ≫ k.hom ▷ W' ≫ ε_ W' W = _
  rw [closedTrace, comp_whiskerRight, Category.assoc]

end Twist

end MathlibExt.InternalEndFrobenius
