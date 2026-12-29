import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Comon_
import Mathlib.Tactic.CategoryTheory.Coherence
import MathlibExt.PivotalDuality

/-!
# The Frobenius algebra `W ⊗ W'` of an object with a two-sided dual

Let `W` have the right dual `W'` (cup `η : 𝟙 ⟶ W ⊗ W'`, cap `ε : W' ⊗ W ⟶ 𝟙`), and let `W'` have the
right dual `W` (cup `η' : 𝟙 ⟶ W' ⊗ W`, cap `ε' : W ⊗ W' ⟶ 𝟙`), in any monoidal category. Then
`A = W ⊗ W'` is the inner endomorphism algebra of `W`, with unit `η` and product `W ◁ ε ▷ W'`, and
a coalgebra with counit `ε'` and coproduct `W ◁ η' ▷ W'`.

* `monObj`, `comonObj`, `frobenius_left`, `frobenius_right`: `A` is a Frobenius algebra;
* `name`, `nameEquiv`, `name_mul`: `End W ≃ (𝟙 ⟶ A)`, `f ↦ η ≫ f ▷ W'`, carries composition to
  the product of `A`;
* `closedTrace f = η ≫ f ▷ W' ≫ ε'` and `name_counit`: the counit reads the trace of `f` off its name;
* `form`, `formEquiv`: every morphism `A ⟶ 𝟙` is `g ▷ W' ≫ ε'` for one endomorphism `g` of `W`;
* `integrand_form`: contracting the first leg of the coproduct with the form of `g` gives
  `g ▷ W'`, which is the identity for the counit;
* `isPerfect_form_iff`: the pairing `(x, y) ↦ (form g)(xy)` is perfect if and only if `g` is an
  isomorphism.

-- Ref: [mueger2003] M. Müger, From subfactors to categories and topology I, J. Pure Appl.
--   Algebra 180 (2003) 81-157, https://arxiv.org/abs/math/0111204, Lemma 3.4
-- Ref: [kock2004] J. Kock, Frobenius algebras and 2D topological quantum field theories, CUP 2004
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace MathlibExt.InternalEndFrobenius

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]
variable (W W' : C) [ExactPairing W W'] [ExactPairing W' W]

omit [ExactPairing W' W] in
/-- The first snake, in the form in which `monoidal` can use it. -/
theorem snake₁ : W' ◁ η_ W W' ⊗≫ ε_ W W' ▷ W' = ⊗𝟙.hom := by
  rw [ExactPairing.coevaluation_evaluation'']

omit [ExactPairing W' W] in
theorem snake₂ : η_ W W' ▷ W ⊗≫ W ◁ ε_ W W' = ⊗𝟙.hom := by
  rw [ExactPairing.evaluation_coevaluation'']

omit [ExactPairing W' W] in
/-- The product of `W ⊗ W'`: cap the two inner strands. -/
def mul : (W ⊗ W') ⊗ (W ⊗ W') ⟶ W ⊗ W' := 𝟙 _ ⊗≫ W ◁ ε_ W W' ▷ W' ⊗≫ 𝟙 _

omit [ExactPairing W W'] in
/-- The coproduct of `W ⊗ W'`: insert a cup between the two strands. -/
def comul : W ⊗ W' ⟶ (W ⊗ W') ⊗ (W ⊗ W') := 𝟙 _ ⊗≫ W ◁ η_ W' W ▷ W' ⊗≫ 𝟙 _

omit [ExactPairing W' W] in
/-- `W ⊗ W'` is an algebra with unit the cup. -/
@[reducible] def monObj : MonObj (W ⊗ W') where
  one := η_ W W'
  mul := mul W W'
  one_mul := by
    unfold mul
    calc _ = 𝟙 _ ⊗≫ (η_ W W' ▷ W ⊗≫ W ◁ ε_ W W') ▷ W' ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [snake₂]; monoidal
  mul_one := by
    unfold mul
    calc _ = 𝟙 _ ⊗≫ W ◁ (W' ◁ η_ W W' ⊗≫ ε_ W W' ▷ W') ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [snake₁]; monoidal
  mul_assoc := by
    unfold mul
    calc _ = 𝟙 _ ⊗≫ W ◁ (ε_ W W' ▷ (W' ⊗ W) ≫ 𝟙_ C ◁ ε_ W W') ▷ W' ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [← whisker_exchange]; monoidal

omit [ExactPairing W W'] in
/-- `W ⊗ W'` is a coalgebra with counit the cap. -/
@[reducible] def comonObj : ComonObj (W ⊗ W') where
  counit := ε_ W' W
  comul := comul W W'
  counit_comul := by
    unfold comul
    calc _ = 𝟙 _ ⊗≫ (W ◁ η_ W' W ⊗≫ ε_ W' W ▷ W) ▷ W' ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [snake₁ W' W]; monoidal
  comul_counit := by
    unfold comul
    calc _ = 𝟙 _ ⊗≫ W ◁ (η_ W' W ▷ W' ⊗≫ W' ◁ ε_ W' W) ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [snake₂ W' W]; monoidal
  comul_assoc := by
    unfold comul
    calc _ = 𝟙 _ ⊗≫ W ◁ (η_ W' W ▷ 𝟙_ C ≫ (W' ⊗ W) ◁ η_ W' W) ▷ W' ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [← whisker_exchange]; monoidal

/-- **Frobenius relation**, right form. -/
theorem frobenius_right :
    mul W W' ≫ comul W W' = comul W W' ▷ (W ⊗ W') ≫ (α_ _ _ _).hom ≫ (W ⊗ W') ◁ mul W W' := by
  unfold mul comul
  calc _ = 𝟙 _ ⊗≫ W ◁ (𝟙_ C ◁ ε_ W W' ≫ η_ W' W ▷ 𝟙_ C) ▷ W' ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

/-- **Frobenius relation**, left form. -/
theorem frobenius_left :
    mul W W' ≫ comul W W' = (W ⊗ W') ◁ comul W W' ≫ (α_ _ _ _).inv ≫ mul W W' ▷ (W ⊗ W') := by
  unfold mul comul
  calc _ = 𝟙 _ ⊗≫ W ◁ (ε_ W W' ▷ 𝟙_ C ≫ 𝟙_ C ◁ η_ W' W) ▷ W' ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [← whisker_exchange]; monoidal

/-! ### Names and the trace -/

variable {W}

omit [ExactPairing W' W] in
/-- The name of an endomorphism `f`: the point `η ≫ f ▷ W'` of `W ⊗ W'`. -/
def name (f : W ⟶ W) : 𝟙_ C ⟶ W ⊗ W' := η_ W W' ≫ f ▷ W'

omit [ExactPairing W' W] in
/-- The endomorphism with a given name. -/
def unname (x : 𝟙_ C ⟶ W ⊗ W') : W ⟶ W := 𝟙 _ ⊗≫ x ▷ W ⊗≫ W ◁ ε_ W W' ⊗≫ 𝟙 _

omit [ExactPairing W' W] in
/-- **Endomorphisms of `W` are the points of `W ⊗ W'`.** -/
def nameEquiv : (W ⟶ W) ≃ (𝟙_ C ⟶ W ⊗ W') where
  toFun := name W'
  invFun := unname W'
  left_inv f := by
    unfold name unname
    calc _ = 𝟙 _ ⊗≫ η_ W W' ▷ W ⊗≫ (f ▷ (W' ⊗ W) ≫ W ◁ ε_ W W') ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ (η_ W W' ▷ W ⊗≫ W ◁ ε_ W W') ⊗≫ f ⊗≫ 𝟙 _ := by
        rw [← whisker_exchange]; monoidal
      _ = f := by rw [snake₂]; monoidal
  right_inv x := by
    unfold name unname
    calc _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ η_ W W' ≫ x ▷ (W ⊗ W')) ⊗≫ W ◁ ε_ W W' ▷ W' ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ x ⊗≫ W ◁ (W' ◁ η_ W W' ⊗≫ ε_ W W' ▷ W') ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
      _ = x := by rw [snake₁]; monoidal

omit [ExactPairing W' W] in
/-- The product of two names is the name of the composite. -/
theorem name_mul (f g : W ⟶ W) :
    (λ_ (𝟙_ C)).inv ≫ (name W' f ⊗ₘ name W' g) ≫ mul W W' = name W' (g ≫ f) := by
  unfold name mul
  rw [tensorHom_def']
  calc _ = 𝟙 _ ⊗≫ η_ W W' ⊗≫ g ▷ W' ⊗≫ η_ W W' ▷ W ▷ W' ⊗≫ (f ▷ (W' ⊗ W) ≫ W ◁ ε_ W W') ▷ W'
        ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ η_ W W' ⊗≫ g ▷ W' ⊗≫ (η_ W W' ▷ W ⊗≫ W ◁ ε_ W W') ▷ W' ⊗≫ f ▷ W'
        ⊗≫ 𝟙 _ := by rw [← whisker_exchange]; monoidal
    _ = _ := by rw [snake₂]; monoidal

/-- The trace of `f`: close the strand with the cup `η` and the cap `ε'`. -/
def closedTrace (f : W ⟶ W) : 𝟙_ C ⟶ 𝟙_ C := η_ W W' ≫ f ▷ W' ≫ ε_ W' W

theorem name_counit (f : W ⟶ W) : name W' f ≫ ε_ W' W = closedTrace W' f := by
  simp [name, closedTrace]

/-! ### Forms -/

omit [ExactPairing W W'] in
/-- The form on `W ⊗ W'` given by an endomorphism of `W`. -/
def form (g : W ⟶ W) : W ⊗ W' ⟶ 𝟙_ C := g ▷ W' ≫ ε_ W' W

omit [ExactPairing W W'] in
/-- **Every morphism `W ⊗ W' ⟶ 𝟙` is the form of exactly one endomorphism.** -/
def formEquiv : (W ⟶ W) ≃ (W ⊗ W' ⟶ 𝟙_ C) where
  toFun := form W'
  invFun l := 𝟙 _ ⊗≫ W ◁ η_ W' W ⊗≫ l ▷ W ⊗≫ 𝟙 _
  left_inv g := by
    unfold form
    calc _ = 𝟙 _ ⊗≫ (W ◁ η_ W' W ≫ g ▷ (W' ⊗ W)) ⊗≫ ε_ W' W ▷ W ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ g ⊗≫ (W ◁ η_ W' W ⊗≫ ε_ W' W ▷ W) ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
      _ = g := by rw [snake₁ W' W]; monoidal
  right_inv l := by
    unfold form
    calc _ = 𝟙 _ ⊗≫ W ◁ η_ W' W ▷ W' ⊗≫ (l ▷ (W ⊗ W') ≫ 𝟙_ C ◁ ε_ W' W) ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ W ◁ (η_ W' W ▷ W' ⊗≫ W' ◁ ε_ W' W) ⊗≫ l := by
        rw [← whisker_exchange]; monoidal
      _ = l := by rw [snake₂ W' W]; monoidal

omit [ExactPairing W W'] in
theorem form_id : form W' (𝟙 W) = ε_ W' W := by simp [form]

theorem name_form (f g : W ⟶ W) : name W' f ≫ form W' g = closedTrace W' (f ≫ g) := by
  simp [name, form, closedTrace]

omit [ExactPairing W W'] in
/-- **The integrand of a form.** Contracting the first leg of the coproduct with the form of `g` is
`g ▷ W'`; for the counit it is the identity. -/
theorem integrand_form (g : W ⟶ W) :
    comul W W' ≫ form W' g ▷ (W ⊗ W') ≫ (λ_ _).hom = g ▷ W' := by
  unfold comul form
  calc _ = 𝟙 _ ⊗≫ (W ◁ η_ W' W ≫ g ▷ (W' ⊗ W)) ▷ W' ⊗≫ ε_ W' W ▷ W ▷ W' ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ g ▷ W' ⊗≫ (W ◁ η_ W' W ⊗≫ ε_ W' W ▷ W) ▷ W' ⊗≫ 𝟙 _ := by
      rw [whisker_exchange]; monoidal
    _ = _ := by rw [snake₁ W' W]; monoidal

/-- **The mass of a cycle.** For the canonical form, `x ≫ (ε' ⊗ id) Δ ≫ ε'` of the name of `f` is the
trace of `f`. -/
theorem mass_name (f : W ⟶ W) :
    name W' f ≫ (comul W W' ≫ ε_ W' W ▷ (W ⊗ W') ≫ (λ_ _).hom) ≫ ε_ W' W = closedTrace W' f := by
  rw [← form_id, integrand_form, id_whiskerRight, Category.id_comp, name_form, Category.comp_id]

/-! ### Which forms are perfect -/

/-- The pairing `(x, y) ↦ (form g)(xy)` of an automorphism `g`, with its copairing. -/
@[reducible] def formPairing (g : W ≅ W) : ExactPairing (W ⊗ W') (W ⊗ W') where
  evaluation' := mul W W' ≫ form W' g.hom
  coevaluation' := η_ W W' ⊗≫ W ◁ (η_ W' W ≫ W' ◁ g.inv) ▷ W' ⊗≫ 𝟙 _
  coevaluation_evaluation' := by
    unfold mul form
    calc _ = 𝟙 _ ⊗≫ W ◁ (W' ◁ η_ W W' ⊗≫ (W' ⊗ W) ◁ (η_ W' W ≫ W' ◁ g.inv) ▷ W' ≫
          ε_ W W' ▷ ((W' ⊗ W) ⊗ W')) ⊗≫ g.hom ▷ (W' ⊗ W ⊗ W') ⊗≫ ε_ W' W ▷ (W ⊗ W') ⊗≫ 𝟙 _ := by
          monoidal
      _ = 𝟙 _ ⊗≫ W ◁ (W' ◁ η_ W W' ⊗≫ ε_ W W' ▷ W') ⊗≫ W ◁ η_ W' W ▷ W' ⊗≫
          (W ◁ (W' ◁ g.inv) ≫ g.hom ▷ (W' ⊗ W)) ▷ W' ⊗≫ ε_ W' W ▷ (W ⊗ W') ⊗≫ 𝟙 _ := by
          rw [whisker_exchange]; monoidal
      _ = 𝟙 _ ⊗≫ (W ◁ η_ W' W ≫ g.hom ▷ (W' ⊗ W)) ▷ W' ⊗≫
          ((W ⊗ W') ◁ g.inv ≫ ε_ W' W ▷ W) ▷ W' ⊗≫ 𝟙 _ := by
          rw [snake₁, whisker_exchange]; monoidal
      _ = 𝟙 _ ⊗≫ g.hom ▷ W' ⊗≫ (W ◁ η_ W' W ⊗≫ ε_ W' W ▷ W) ▷ W' ⊗≫ g.inv ▷ W' ⊗≫ 𝟙 _ := by
          rw [whisker_exchange, whisker_exchange]; monoidal
      _ = _ := by
          rw [snake₁ W' W]
          calc _ = 𝟙 _ ⊗≫ (g.hom ≫ g.inv) ▷ W' ⊗≫ 𝟙 _ := by monoidal
            _ = _ := by rw [g.hom_inv_id]; monoidal
  evaluation_coevaluation' := by
    unfold mul form
    calc _ = 𝟙 _ ⊗≫ η_ W W' ▷ (W ⊗ W') ⊗≫ W ◁ η_ W' W ▷ (W' ⊗ W ⊗ W') ⊗≫
          (W ⊗ W') ◁ (g.inv ▷ (W' ⊗ W) ≫ W ◁ ε_ W W') ▷ W' ⊗≫ (W ⊗ W') ◁ (g.hom ▷ W' ≫ ε_ W' W)
          ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ η_ W W' ▷ (W ⊗ W') ⊗≫ W ◁ (η_ W' W ▷ (W' ⊗ W) ≫ (W' ⊗ W) ◁ ε_ W W') ▷ W' ⊗≫
          (W ⊗ W') ◁ ((g.inv ≫ g.hom) ▷ W' ≫ ε_ W' W) ⊗≫ 𝟙 _ := by
          rw [← whisker_exchange]; monoidal
      _ = 𝟙 _ ⊗≫ (η_ W W' ▷ W ⊗≫ W ◁ ε_ W W') ▷ W' ⊗≫
          W ◁ (η_ W' W ▷ W' ⊗≫ W' ◁ ε_ W' W) ⊗≫ 𝟙 _ := by
          rw [g.inv_hom_id, ← whisker_exchange]; monoidal
      _ = _ := by rw [snake₂, snake₂ W' W]; monoidal

/-- **The perfect forms are those of the automorphisms**: the pairing `(x, y) ↦ (form g)(xy)` is the
evaluation of a self-duality of `W ⊗ W'` if and only if `g` is an isomorphism. -/
theorem isPerfect_form_iff (g : W ⟶ W) :
    (∃ p : ExactPairing (W ⊗ W') (W ⊗ W'), p.evaluation' = mul W W' ≫ form W' g) ↔ IsIso g := by
  refine ⟨fun ⟨p, hp⟩ => ?_, fun h => ⟨formPairing W' (asIso g), rfl⟩⟩
  let p₀ := formPairing W' (Iso.refl W)
  let e := rightDualIso p p₀
  have he : e.hom = g ▷ W' := by
    letI := p₀
    refine whiskerRight_evaluation_injective (X := W ⊗ W') (Y := W ⊗ W') (Y' := W ⊗ W') ?_
    refine (rightDualIso_hom_evaluation p p₀).trans (hp.trans ?_)
    show _ = g ▷ W' ▷ (W ⊗ W') ≫ mul W W' ≫ form W' (𝟙 W)
    unfold mul form
    calc _ = 𝟙 _ ⊗≫ (W ◁ (ε_ W W' ▷ W') ≫ g ▷ (𝟙_ C ⊗ W')) ⊗≫ ε_ W' W := by monoidal
      _ = _ := by rw [whisker_exchange]; monoidal
  have h1 : (nameEquiv W').symm (η_ W W' ≫ e.inv) ≫ g = 𝟙 W := by
    apply (nameEquiv W').injective
    show η_ W W' ≫ (_ ≫ g) ▷ W' = η_ W W' ≫ 𝟙 W ▷ W'
    have := (nameEquiv W').apply_symm_apply (η_ W W' ≫ e.inv)
    change η_ W W' ≫ _ ▷ W' = _ at this
    rw [comp_whiskerRight, reassoc_of% this, ← he, e.inv_hom_id, id_whiskerRight]
  have h2 : g ≫ (formEquiv W').symm (e.inv ≫ ε_ W' W) = 𝟙 W := by
    apply (formEquiv W').injective
    show (g ≫ _) ▷ W' ≫ ε_ W' W = 𝟙 W ▷ W' ≫ ε_ W' W
    have := (formEquiv W').apply_symm_apply (e.inv ≫ ε_ W' W)
    change _ ▷ W' ≫ ε_ W' W = _ at this
    rw [comp_whiskerRight, Category.assoc, this, ← he, e.hom_inv_id_assoc, id_whiskerRight,
      Category.id_comp]
  have h3 : (nameEquiv W').symm (η_ W W' ≫ e.inv) = (formEquiv W').symm (e.inv ≫ ε_ W' W) := by
    rw [← Category.comp_id ((nameEquiv W').symm _), ← h2, reassoc_of% h1]
  exact ⟨_, h2, h3 ▸ h1⟩

/-! ### Adding strands -/

section Tensor

variable {U : C} (U' : C) [ExactPairing U U'] [ExactPairing U' U]

/-- Close `U` with the form `k`, then `W` with the form `l`. -/
def nest (l : W ⊗ W' ⟶ 𝟙_ C) (k : U ⊗ U' ⟶ 𝟙_ C) : (W ⊗ U) ⊗ (U' ⊗ W') ⟶ 𝟙_ C :=
  𝟙 _ ⊗≫ W ◁ k ▷ W' ⊗≫ l

/-- The duality `U' ⊗ W' ⊣ W ⊗ U`, with the caps nested. -/
@[reducible] noncomputable def tensorDual : ExactPairing (U' ⊗ W') (W ⊗ U) :=
  tensorExactPairing U' U W' W

omit [ExactPairing W W'] [ExactPairing U U'] in
/-- Closing two tensor factors one after the other is closing their product:
the form of `g` nested with the form of `h` is the form of `g ⊗ h`. -/
theorem nest_form (g : W ⟶ W) (h : U ⟶ U) :
    nest W' U' (form W' g) (form U' h) =
      @form C _ _ (W ⊗ U) (U' ⊗ W') (tensorDual W' U') (g ⊗ₘ h) := by
  show nest W' U' (form W' g) (form U' h) =
    (g ⊗ₘ h) ▷ (U' ⊗ W') ≫ (𝟙 _ ⊗≫ W ◁ ε_ U' U ▷ W' ⊗≫ ε_ W' W)
  unfold nest form
  rw [tensorHom_def']
  calc _ = 𝟙 _ ⊗≫ W ◁ h ▷ U' ▷ W' ⊗≫ (W ◁ (ε_ U' U ▷ W') ≫ g ▷ (𝟙_ C ⊗ W')) ⊗≫ ε_ W' W := by
        monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

end Tensor

end MathlibExt.InternalEndFrobenius
