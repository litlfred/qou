import QOU.Core.CategoricalFoundations
import Mathlib.CategoryTheory.Monoidal.Preadditive

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The aether axioms do not fix the sign of the Frobenius form

Does positivity of the ambient category (Wenzl: `Rep U_q(sl₂)` is a unitary
tensor category for real `q > 0`) force the reflected Frobenius pairing
`⟨θ φ, φ⟩ = λ(θφ · φ)` of every Frobenius–Hopf aether to be positive?
**It does not.** `prop:haploid-aether-q-system` is the positive statement that
survives: a haploid aether is equivalent, as an algebra, to a Q-system. It does
not say that the aether's own form is the positive one.

If `λ` is the Frobenius form of an aether, then so is `-λ`: the form enters the
axioms only through non-degeneracy, where the sign is absorbed by the
coevaluation, and through `λ ∘ S = λ`, which is linear. The two aethers live on
the same object of the same category, with the same algebra, coalgebra and
antipode, and their pairings are opposite. So no property of the category, and
none of the algebra, can make both positive.

* `negForm`: the aether with form `-λ`.
* `reflected_negForm`: its reflected pairing is the negative of the original.
* `reflected_eq_zero_of_nonneg_both`: if both pairings are `≥ 0` on a state, both
  vanish there.
* `unitAether`: the tensor unit is an aether in every braided monoidal category,
  so the statement is not empty.
* `categoryPositivity_not_imp_aetherPositivity`: for every braided preadditive
  monoidal category and every true property `W` of it, `W` does not imply that
  all aethers have a positive pairing.

What survives is the statement about one aether with a chosen form: positivity
is then an extra axiom on `λ` (for instance, that `A` is a Q-system,
`Δ = μ†`), not a consequence of the category being unitary.
-/

open scoped CategoryTheory CategoryTheory.MonoidalCategory
open CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU.FrobeniusHopfData

universe u v

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The reflected pairing `⟨θ φ, φ⟩ = λ(θφ · φ)` of a state `φ : 𝟙 ⟶ A`, a scalar
in `End 𝟙`. The reflection `θ` is any map on states; it need not be linear, so
antilinear reflections are included. -/
def reflected (F : QOU.FrobeniusHopfData C)
    (θ : ((𝟙_ C) ⟶ F.obj) → ((𝟙_ C) ⟶ F.obj)) (φ : (𝟙_ C) ⟶ F.obj) :
    (𝟙_ C) ⟶ (𝟙_ C) :=
  (λ_ (𝟙_ C)).inv ≫ (θ φ ⊗ₘ φ) ≫ F.mul ≫ F.frobeniusForm

section Preadditive

variable [Preadditive C] [MonoidalPreadditive C]

omit [BraidedCategory C] in
/-- Whiskering on the left preserves negation. -/
theorem whiskerLeft_neg' (X : C) {Y Z : C} (f : Y ⟶ Z) : X ◁ (-f) = -(X ◁ f) :=
  (tensorLeft X).map_neg

omit [BraidedCategory C] in
/-- Whiskering on the right preserves negation. -/
theorem neg_whiskerRight' (X : C) {Y Z : C} (f : Y ⟶ Z) : (-f) ▷ X = -(f ▷ X) :=
  (tensorRight X).map_neg

/-- **Negating the Frobenius form gives another aether** on the same object, with
the same algebra, coalgebra and antipode. -/
def negForm (F : QOU.FrobeniusHopfData C) : QOU.FrobeniusHopfData C :=
  { F with
    frobeniusForm := -F.frobeniusForm
    coevaluation := -F.coevaluation
    pairing_snake_left := by
      simpa only [whiskerLeft_neg', neg_whiskerRight', Preadditive.comp_neg,
        Preadditive.neg_comp, neg_neg] using F.pairing_snake_left
    pairing_snake_right := by
      simpa only [whiskerLeft_neg', neg_whiskerRight', Preadditive.comp_neg,
        Preadditive.neg_comp, neg_neg] using F.pairing_snake_right
    antipode_frobeniusForm := by simp [F.antipode_frobeniusForm] }

/-- The reflected pairing of `F.negForm` is the negative of that of `F`. -/
theorem reflected_negForm (F : QOU.FrobeniusHopfData C)
    (θ : ((𝟙_ C) ⟶ F.obj) → ((𝟙_ C) ⟶ F.obj)) (φ : (𝟙_ C) ⟶ F.obj) :
    F.negForm.reflected θ φ = -F.reflected θ φ := by
  simp [reflected, negForm]

/-- If the pairings of `F` and of `F.negForm` are both non-negative on a state, for
any order on the scalars compatible with addition, then the pairing vanishes
there. -/
theorem reflected_eq_zero_of_nonneg_both [PartialOrder ((𝟙_ C) ⟶ (𝟙_ C))]
    [IsOrderedAddMonoid ((𝟙_ C) ⟶ (𝟙_ C))] (F : QOU.FrobeniusHopfData C)
    (θ : ((𝟙_ C) ⟶ F.obj) → ((𝟙_ C) ⟶ F.obj)) (φ : (𝟙_ C) ⟶ F.obj)
    (h : 0 ≤ F.reflected θ φ) (h' : 0 ≤ F.negForm.reflected θ φ) :
    F.reflected θ φ = 0 :=
  le_antisymm (by rw [reflected_negForm] at h'; exact neg_nonneg.mp h') h

end Preadditive

/-- **The tensor unit is an aether** in every braided monoidal category, with all
structure maps the identity up to unitors. -/
def unitAether (C : Type u) [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] :
    QOU.FrobeniusHopfData C where
  obj := 𝟙_ C
  mul := (λ_ (𝟙_ C)).hom
  unit := 𝟙 _
  comul := (λ_ (𝟙_ C)).inv
  counit := 𝟙 _
  antipode := 𝟙 _
  frobeniusForm := 𝟙 _
  coevaluation := (λ_ (𝟙_ C)).inv
  pairing_snake_left := by monoidal
  pairing_snake_right := by monoidal
  frobenius_relation := by monoidal
  one_mul := by monoidal
  mul_one := by monoidal
  mul_assoc := by monoidal
  counit_comul := by monoidal
  comul_counit := by monoidal
  comul_assoc := by monoidal
  antipode_anti_mul := by simp [unitors_equal, unitors_inv_equal]
  antipode_anti_comul := by simp [unitors_inv_equal]
  antipode_unit := by simp
  antipode_counit := by simp
  antipode_frobeniusForm := by simp

/-- The pairing of the unit state of `unitAether` is `1`. -/
theorem reflected_unitAether :
    (unitAether C).reflected id (𝟙 (𝟙_ C)) = 𝟙 (𝟙_ C) := by
  simp [reflected, unitAether]

/-- **Positivity of the category does not imply positivity of the aether.** Let
`W` be any true statement, for example Wenzl's theorem that the category is
unitary, and let `Pos` be any notion of positive scalar for which `-1` is not
positive. Then `W` does not imply that every aether in the category has a positive
reflected pairing: `(unitAether C).negForm` has pairing `-1` on the unit state. -/
theorem categoryPositivity_not_imp_aetherPositivity [Preadditive C] [MonoidalPreadditive C]
    (W : Prop) (hW : W) (Pos : ((𝟙_ C) ⟶ (𝟙_ C)) → Prop) (hneg : ¬ Pos (-𝟙 (𝟙_ C))) :
    ¬ (W → ∀ (F : QOU.FrobeniusHopfData C) (φ : (𝟙_ C) ⟶ F.obj), Pos (F.reflected id φ)) := by
  intro h
  refine hneg ?_
  have := h hW (unitAether C).negForm (𝟙 (𝟙_ C))
  rwa [reflected_negForm, reflected_unitAether] at this

end QOU.FrobeniusHopfData
