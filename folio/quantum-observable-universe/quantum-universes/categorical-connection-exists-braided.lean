import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Limits.Shapes.Kernels

/-!
# QOU.CategoricalConnection.UniversalCalculus — the universal first-order calculus

`prop:categorical-connection-exists-braided`: for a monoid (algebra) object `A` of a
preadditive monoidal category `C` (tensor product additive in each variable) in which the
multiplication `μ : A ⊗ A ⟶ A` has a kernel, put

* `Ω¹_u(A) = ker μ`, with inclusion `ι : Ω¹_u(A) ⟶ A ⊗ A`;
* `d : A ⟶ Ω¹_u(A)` the corestriction of `1 ⊗ id − id ⊗ 1`
  (`= λ⁻¹ ≫ (η ▷ A) − ρ⁻¹ ≫ (A ◁ η)`), which factors through the kernel by unitality.

Then `Ω¹_u(A)` is an `A`-bimodule object (`omegaBimod`, the actions are the outer
multiplications of `A ⊗ A` corestricted to the kernel), `d` satisfies the Leibniz rule
`μ ≫ d = (A ◁ d) ≫ act_L + (d ▷ A) ≫ act_R`, and `(Ω¹_u(A), d)` is universal: every
morphism `δ : A ⟶ M` into a bimodule object `M` that satisfies the Leibniz rule factors as
`δ = d ≫ φ` for exactly one bimodule morphism `φ` (`exists_universal`). Moreover `d = 0`
iff `Ω¹_u(A)` is a zero object (`d_eq_zero_iff`), because `(A ◁ d) ≫ act_L` is a retraction
of `ι` (`ι_retraction`, the map `a ⊗ b ↦ a ⊗ b − ab ⊗ 1`).

No braiding, no abelian structure and no exactness of `⊗` is used: only additivity of `⊗`
on morphisms and the existence of `ker μ`. Every abelian monoidal category with additive `⊗`
satisfies these hypotheses.

A **first-order calculus** (`FirstOrderCalculus`) is a bimodule object `M` with a derivation
`δ : A ⟶ M` whose forms `a·δb` span `M`, a categorical form of the `Ω¹(A)` that
`def:higher-forms` leaves unspecified. Every one is an epimorphic image of `Ω¹_u(A)` (a quotient
when `C` is abelian): exactly one bimodule morphism carries `d` to `δ`, and it is an epimorphism
(`FirstOrderCalculus.quotient_of_universal`). `(Ω¹_u(A), d)` is itself one
(`universalFirstOrder`).

`derivation_affine` is the affine statement of `prop:categorical-connection-unique` in the
same generality: any two derivations `A ⟶ M` into a bimodule object differ by exactly one
derivation.

LaTeX: `\label{prop:categorical-connection-exists-braided}`

## References

- [beggs-majid2020] Quantum Riemannian Geometry, §1.1 (universal first-order calculus)
-/

open CategoryTheory MonoidalCategory Limits MonObj

namespace QOU.CategoricalConnection.UniversalCalculus

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
  [MonoidalPreadditive C] (A : Mon C)

/-- The Leibniz rule for a morphism `δ : A ⟶ M` into a bimodule object:
`μ ≫ δ = (A ◁ δ) ≫ act_L + (δ ▷ A) ≫ act_R`, i.e. `δ(ab) = a δ(b) + δ(a) b`. -/
def IsDerivation (M : Bimod A A) (δ : A.X ⟶ M.X) : Prop :=
  μ[A.X] ≫ δ = (A.X ◁ δ) ≫ M.actLeft + (δ ▷ A.X) ≫ M.actRight

/-- `1 ⊗ a − a ⊗ 1`, as a morphism `A ⟶ A ⊗ A`. -/
noncomputable def dTilde : A.X ⟶ A.X ⊗ A.X :=
  (λ_ A.X).inv ≫ (η[A.X] ▷ A.X) - (ρ_ A.X).inv ≫ (A.X ◁ η[A.X])

lemma whiskerLeft_sub' {X Y Z : C} (f g : Y ⟶ Z) : X ◁ (f - g) = X ◁ f - X ◁ g := by
  rw [eq_sub_iff_add_eq, ← MonoidalPreadditive.whiskerLeft_add, sub_add_cancel]

lemma sub_whiskerRight' {X Y Z : C} (f g : Y ⟶ Z) : (f - g) ▷ X = f ▷ X - g ▷ X := by
  rw [eq_sub_iff_add_eq, ← MonoidalPreadditive.add_whiskerRight, sub_add_cancel]

omit [MonoidalPreadditive C] in
lemma dTilde_mul : dTilde A ≫ μ[A.X] = 0 := by
  simp [dTilde]

/-! The four terms of `A ◁ dTilde` and `dTilde ▷ A` followed by the outer multiplications:
`a ⊗ b ↦ a ⊗ b`, `ab ⊗ 1`, `1 ⊗ ab`, `a ⊗ b`. -/

omit [Preadditive C] [MonoidalPreadditive C] in
lemma term_one_left :
    A.X ◁ ((λ_ A.X).inv ≫ η[A.X] ▷ A.X) ≫ (α_ A.X A.X A.X).inv ≫ μ[A.X] ▷ A.X = 𝟙 _ := by
  rw [whiskerLeft_comp_assoc, associator_inv_naturality_middle_assoc, ← comp_whiskerRight,
    MonObj.mul_one]
  monoidal

omit [Preadditive C] [MonoidalPreadditive C] in
lemma term_right_one :
    A.X ◁ ((ρ_ A.X).inv ≫ A.X ◁ η[A.X]) ≫ (α_ A.X A.X A.X).inv ≫ μ[A.X] ▷ A.X
      = μ[A.X] ≫ (ρ_ A.X).inv ≫ A.X ◁ η[A.X] := by
  rw [whiskerLeft_comp_assoc, associator_inv_naturality_right_assoc, whisker_exchange]
  monoidal

omit [Preadditive C] [MonoidalPreadditive C] in
lemma term_left_one :
    ((λ_ A.X).inv ≫ η[A.X] ▷ A.X) ▷ A.X ≫ (α_ A.X A.X A.X).hom ≫ A.X ◁ μ[A.X]
      = μ[A.X] ≫ (λ_ A.X).inv ≫ η[A.X] ▷ A.X := by
  rw [comp_whiskerRight_assoc, associator_naturality_left_assoc, ← whisker_exchange]
  monoidal

omit [Preadditive C] [MonoidalPreadditive C] in
lemma term_one_right :
    ((ρ_ A.X).inv ≫ A.X ◁ η[A.X]) ▷ A.X ≫ (α_ A.X A.X A.X).hom ≫ A.X ◁ μ[A.X] = 𝟙 _ := by
  rw [comp_whiskerRight_assoc, associator_naturality_middle_assoc, ← whiskerLeft_comp,
    MonObj.one_mul]
  monoidal

variable [HasKernel μ[A.X]]

/-- The object of universal one-forms `Ω¹_u(A) = ker μ`. -/
noncomputable abbrev Omega : C := kernel μ[A.X]

/-- The inclusion `Ω¹_u(A) ⟶ A ⊗ A`. -/
noncomputable abbrev ι : Omega A ⟶ A.X ⊗ A.X := kernel.ι μ[A.X]

/-- The universal differential `d : A ⟶ Ω¹_u(A)`. -/
noncomputable def d : A.X ⟶ Omega A := kernel.lift μ[A.X] (dTilde A) (dTilde_mul A)

omit [MonoidalPreadditive C] in
@[reassoc (attr := simp)]
lemma d_ι : d A ≫ ι A = dTilde A := kernel.lift_ι _ _ _

/-- Left action on `Ω¹_u(A)`: `a · (x ⊗ y) = ax ⊗ y`. -/
noncomputable def actL : A.X ⊗ Omega A ⟶ Omega A :=
  kernel.lift μ[A.X] ((A.X ◁ ι A) ≫ (α_ A.X A.X A.X).inv ≫ (μ[A.X] ▷ A.X)) (by
    simp only [Category.assoc, MonObj.mul_assoc, Iso.inv_hom_id_assoc]
    rw [← whiskerLeft_comp_assoc, kernel.condition, MonoidalPreadditive.whiskerLeft_zero,
      Limits.zero_comp])

/-- Right action on `Ω¹_u(A)`: `(x ⊗ y) · b = x ⊗ yb`. -/
noncomputable def actR : Omega A ⊗ A.X ⟶ Omega A :=
  kernel.lift μ[A.X] ((ι A ▷ A.X) ≫ (α_ A.X A.X A.X).hom ≫ (A.X ◁ μ[A.X])) (by
    simp only [Category.assoc, MonObj.mul_assoc_flip, Iso.hom_inv_id_assoc]
    rw [← comp_whiskerRight_assoc, kernel.condition, MonoidalPreadditive.zero_whiskerRight,
      Limits.zero_comp])

@[reassoc (attr := simp)]
lemma actL_ι : actL A ≫ ι A = (A.X ◁ ι A) ≫ (α_ A.X A.X A.X).inv ≫ (μ[A.X] ▷ A.X) :=
  kernel.lift_ι _ _ _

@[reassoc (attr := simp)]
lemma actR_ι : actR A ≫ ι A = (ι A ▷ A.X) ≫ (α_ A.X A.X A.X).hom ≫ (A.X ◁ μ[A.X]) :=
  kernel.lift_ι _ _ _

/-- `Ω¹_u(A) = ker μ` is an `A`-bimodule object. -/
noncomputable def omegaBimod : Bimod A A where
  X := Omega A
  actLeft := actL A
  one_actLeft := by
    rw [← cancel_mono (ι A)]
    simp only [Category.assoc, actL_ι]
    rw [← whisker_exchange_assoc]
    simp only [id_whiskerLeft, Category.assoc]
    rw [associator_inv_naturality_left_assoc, ← comp_whiskerRight, MonObj.one_mul]
    simp
  left_assoc := by
    rw [← cancel_mono (ι A)]
    simp only [Category.assoc, actL_ι]
    rw [← whisker_exchange_assoc, associator_inv_naturality_left_assoc,
      ← comp_whiskerRight, MonObj.mul_assoc]
    simp only [← whiskerLeft_comp_assoc, actL_ι]
    monoidal
  actRight := actR A
  actRight_one := by
    rw [← cancel_mono (ι A)]
    simp only [Category.assoc, actR_ι]
    rw [whisker_exchange_assoc, associator_naturality_right_assoc, ← whiskerLeft_comp,
      MonObj.mul_one]
    monoidal
  right_assoc := by
    rw [← cancel_mono (ι A)]
    simp only [Category.assoc, actR_ι]
    rw [whisker_exchange_assoc, associator_naturality_right_assoc, ← whiskerLeft_comp,
      MonObj.mul_assoc_flip]
    simp only [← comp_whiskerRight_assoc, actR_ι]
    monoidal
  middle_assoc := by
    rw [← cancel_mono (ι A)]
    simp only [Category.assoc, actR_ι, actL_ι]
    simp only [← comp_whiskerRight_assoc, actL_ι, ← whiskerLeft_comp_assoc, actR_ι]
    simp only [comp_whiskerRight, Category.assoc]
    rw [associator_naturality_left_assoc, ← whisker_exchange]
    monoidal

@[simp] lemma omegaBimod_X : (omegaBimod A).X = Omega A := rfl
@[simp] lemma omegaBimod_actLeft : (omegaBimod A).actLeft = actL A := rfl
@[simp] lemma omegaBimod_actRight : (omegaBimod A).actRight = actR A := rfl

/-- **Leibniz rule for `d`**: `d(ab) = a·db + da·b` in `Ω¹_u(A)`. -/
theorem isDerivation_d : IsDerivation A (omegaBimod A) (d A) := by
  rw [IsDerivation, ← cancel_mono (ι A)]
  simp only [Category.assoc, Preadditive.add_comp, omegaBimod_actLeft, omegaBimod_actRight,
    actL_ι, actR_ι, d_ι]
  rw [← whiskerLeft_comp_assoc, ← comp_whiskerRight_assoc, d_ι]
  simp only [dTilde, whiskerLeft_sub', sub_whiskerRight',
    Preadditive.sub_comp, Preadditive.comp_sub]
  rw [term_one_left, term_right_one, term_left_one, term_one_right]
  abel

/-- `a ⊗ b ↦ a·db` restricted to `Ω¹_u(A)` is the identity: `(A ◁ d) ≫ act_L` is a retraction
of `ι`, since on `A ⊗ A` it is `a ⊗ b ↦ a ⊗ b − ab ⊗ 1` and `ab = 0` on `ker μ`. -/
theorem ι_retraction : ι A ≫ (A.X ◁ d A) ≫ actL A = 𝟙 (Omega A) := by
  rw [← cancel_mono (ι A)]
  simp only [Category.assoc, actL_ι, Category.id_comp]
  rw [← whiskerLeft_comp_assoc, d_ι]
  simp only [dTilde, whiskerLeft_sub', Preadditive.sub_comp]
  rw [term_one_left, term_right_one, Preadditive.comp_sub, kernel.condition_assoc,
    Limits.zero_comp, sub_zero, Category.comp_id]

omit [MonoidalPreadditive C] [HasKernel μ[A.X]] in
/-- A derivation kills the unit: `δ(1) = 0`, from `δ(1·1) = δ(1) + δ(1)`. -/
theorem unit_comp_eq_zero (M : Bimod A A) (δ : A.X ⟶ M.X) (hδ : IsDerivation A M δ) :
    η[A.X] ≫ δ = 0 := by
  have h := (λ_ (𝟙_ C)).inv ≫= (η[A.X] ▷ 𝟙_ C) ≫= (A.X ◁ η[A.X]) ≫= hδ
  have e1 : (λ_ (𝟙_ C)).inv ≫ η[A.X] ▷ 𝟙_ C ≫ A.X ◁ η[A.X] ≫ μ[A.X] ≫ δ = η[A.X] ≫ δ := by
    rw [← whisker_exchange_assoc, MonObj.one_mul_assoc]
    monoidal
  have e2 : (λ_ (𝟙_ C)).inv ≫ η[A.X] ▷ 𝟙_ C ≫ A.X ◁ η[A.X] ≫ A.X ◁ δ ≫ M.actLeft
      = η[A.X] ≫ δ := by
    rw [← whiskerLeft_comp_assoc, ← whisker_exchange_assoc, M.one_actLeft]
    monoidal
  have e3 : (λ_ (𝟙_ C)).inv ≫ η[A.X] ▷ 𝟙_ C ≫ A.X ◁ η[A.X] ≫ δ ▷ A.X ≫ M.actRight
      = η[A.X] ≫ δ := by
    rw [whisker_exchange_assoc, M.actRight_one]
    monoidal
  simp only [Preadditive.comp_add, e1, e2, e3] at h
  simpa using h

/-- The factorisation of a derivation `δ` through `d`: `ι ≫ (A ◁ δ) ≫ act_L`,
i.e. `Σ xᵢ ⊗ yᵢ ↦ Σ xᵢ δ(yᵢ)`. -/
noncomputable def lift (M : Bimod A A) (δ : A.X ⟶ M.X) (hδ : IsDerivation A M δ) :
    omegaBimod A ⟶ M where
  hom := ι A ≫ (A.X ◁ δ) ≫ M.actLeft
  left_act_hom := by
    simp only [omegaBimod_actLeft, omegaBimod_X, actL_ι_assoc]
    rw [← whisker_exchange_assoc, M.left_assoc]
    simp only [whiskerLeft_comp, Category.assoc]
    monoidal
  right_act_hom := by
    simp only [omegaBimod_actRight, omegaBimod_X, actR_ι_assoc]
    rw [← whiskerLeft_comp_assoc, hδ, MonoidalPreadditive.whiskerLeft_add,
      Preadditive.add_comp, Preadditive.comp_add, Preadditive.comp_add]
    have h1 : ι A ▷ A.X ≫ (α_ A.X A.X A.X).hom ≫ A.X ◁ (A.X ◁ δ ≫ M.actLeft) ≫ M.actLeft
        = (ι A ≫ μ[A.X]) ▷ A.X ≫ A.X ◁ δ ≫ M.actLeft := by
      simp only [comp_whiskerRight, Category.assoc]
      rw [← whisker_exchange_assoc, M.left_assoc]
      simp only [whiskerLeft_comp, Category.assoc]
      monoidal
    have h2 : ι A ▷ A.X ≫ (α_ A.X A.X A.X).hom ≫ A.X ◁ (δ ▷ A.X ≫ M.actRight) ≫ M.actLeft
        = (ι A ≫ A.X ◁ δ ≫ M.actLeft) ▷ A.X ≫ M.actRight := by
      simp only [comp_whiskerRight, Category.assoc, M.middle_assoc]
      simp only [whiskerLeft_comp, Category.assoc]
      monoidal
    rw [h1, h2, kernel.condition, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp,
      zero_add]

@[simp] lemma lift_hom (M : Bimod A A) (δ : A.X ⟶ M.X) (hδ : IsDerivation A M δ) :
    (lift A M δ hδ).hom = ι A ≫ (A.X ◁ δ) ≫ M.actLeft := rfl

/-- **Universality of `(Ω¹_u(A), d)`**: every derivation `δ : A ⟶ M` into a bimodule object
factors as `d ≫ φ` for exactly one bimodule morphism `φ : Ω¹_u(A) ⟶ M`. -/
theorem exists_universal (M : Bimod A A) (δ : A.X ⟶ M.X) (hδ : IsDerivation A M δ) :
    ∃! φ : omegaBimod A ⟶ M, d A ≫ φ.hom = δ := by
  refine ⟨lift A M δ hδ, ?_, fun ψ hψ => ?_⟩
  · simp only [lift_hom, d_ι_assoc, dTilde, Preadditive.sub_comp, Category.assoc]
    rw [← whiskerLeft_comp_assoc, unit_comp_eq_zero A M δ hδ,
      MonoidalPreadditive.whiskerLeft_zero, Limits.zero_comp, Limits.comp_zero, sub_zero,
      ← whisker_exchange_assoc, M.one_actLeft]
    monoidal
  · ext
    have hl := ψ.left_act_hom
    simp only [omegaBimod_actLeft, omegaBimod_X] at hl
    have e : ψ.hom = (ι A ≫ (A.X ◁ d A) ≫ actL A) ≫ ψ.hom := by
      rw [ι_retraction]; exact (Category.id_comp _).symm
    rw [lift_hom, e]
    simp only [Category.assoc, hl]
    rw [← whiskerLeft_comp_assoc, hψ]

/-- `d = 0` exactly when `Ω¹_u(A)` is a zero object. -/
theorem d_eq_zero_iff : d A = 0 ↔ IsZero (Omega A) := by
  constructor
  · intro h
    rw [IsZero.iff_id_eq_zero, ← ι_retraction A, h, MonoidalPreadditive.whiskerLeft_zero,
      Limits.zero_comp, Limits.comp_zero]
  · intro h
    exact h.eq_of_tgt _ _

/-- **`prop:categorical-connection-exists-braided`.** For a monoid object `A` of a preadditive
monoidal category whose multiplication has a kernel, the universal differential
`d : A ⟶ Ω¹_u(A) = ker μ` satisfies the Leibniz rule into the bimodule object `Ω¹_u(A)`, every
Leibniz morphism into a bimodule object factors uniquely through `d` by a bimodule morphism,
and `d ≠ 0` whenever `Ω¹_u(A)` is not a zero object. -/
theorem universal_calculus :
    IsDerivation A (omegaBimod A) (d A) ∧
    (∀ (M : Bimod A A) (δ : A.X ⟶ M.X), IsDerivation A M δ →
        ∃! φ : omegaBimod A ⟶ M, d A ≫ φ.hom = δ) ∧
    (¬ IsZero (Omega A) → d A ≠ 0) :=
  ⟨isDerivation_d A, exists_universal A, fun h hd => h ((d_eq_zero_iff A).1 hd)⟩

/-! ## First-order calculi as quotients of the universal one

A **first-order differential calculus** on `A` (Woronowicz; Beggs–Majid §1.1) is a bimodule
object `M` with a derivation `δ : A ⟶ M` whose forms `a·δb` span `M`: the span map
`a ⊗ b ↦ a·δb`, `(A ◁ δ) ≫ act_L : A ⊗ A ⟶ M`, is an epimorphism. This is a categorical
form of the bimodule `Ω¹(A)` of `def:higher-forms`, which fixes no particular calculus. (The
curvature of `def:categorical-connection` is formalised separately, in
`QOU.LeibnizConnection.curvature`, for free `A`-valued forms `A ⊗ Ω¹`; the two are not yet
connected.) `FirstOrderCalculus.quotient_of_universal` shows that exactly one bimodule morphism
`Ω¹_u(A) ⟶ M` carries `d` to `δ`, and that it is an epimorphism (a quotient map when `C` is
abelian). `universalFirstOrder` shows `(Ω¹_u(A), d)` is one. -/

/-- The span map `a ⊗ b ↦ a·δb` of a morphism `δ : A ⟶ M` into a bimodule object. -/
def spanMap (M : Bimod A A) (δ : A.X ⟶ M.X) : A.X ⊗ A.X ⟶ M.X := (A.X ◁ δ) ≫ M.actLeft

/-- A **first-order differential calculus** on `A`: a bimodule object `M` with a derivation
`δ : A ⟶ M` such that the forms `a·δb` span `M`. -/
structure FirstOrderCalculus where
  /-- The bimodule object of one-forms `Ω¹(A)`. -/
  M : Bimod A A
  /-- The differential `δ : A ⟶ Ω¹(A)`. -/
  δ : A.X ⟶ M.X
  /-- The Leibniz rule. -/
  isDerivation : IsDerivation A M δ
  /-- One-forms are spanned by `a·δb`. -/
  span_epi : Epi (spanMap A M δ)

/-- The comparison morphism carries `d` to `δ`. -/
lemma d_lift (M : Bimod A A) (δ : A.X ⟶ M.X) (hδ : IsDerivation A M δ) :
    d A ≫ (lift A M δ hδ).hom = δ := by
  obtain ⟨φ, hφ, hu⟩ := exists_universal A M δ hδ
  have : lift A M δ hδ = φ := by
    apply hu
    simp only [lift_hom, d_ι_assoc, dTilde, Preadditive.sub_comp, Category.assoc]
    rw [← whiskerLeft_comp_assoc, unit_comp_eq_zero A M δ hδ,
      MonoidalPreadditive.whiskerLeft_zero, Limits.zero_comp, Limits.comp_zero, sub_zero,
      ← whisker_exchange_assoc, M.one_actLeft]
    monoidal
  rw [this, hφ]

/-- The span map of `d` followed by the comparison morphism is the span map of `δ`. -/
lemma spanMap_lift (M : Bimod A A) (δ : A.X ⟶ M.X) (hδ : IsDerivation A M δ) :
    spanMap A (omegaBimod A) (d A) ≫ (lift A M δ hδ).hom = spanMap A M δ := by
  have hl := (lift A M δ hδ).left_act_hom
  simp only [omegaBimod_actLeft, omegaBimod_X] at hl
  simp only [spanMap, omegaBimod_actLeft, omegaBimod_X, Category.assoc, hl]
  rw [← whiskerLeft_comp_assoc, d_lift]

/-- The comparison morphism `Ω¹_u(A) ⟶ Ω¹(A)` of a first-order calculus is an
epimorphism. -/
theorem FirstOrderCalculus.lift_epi (Θ : FirstOrderCalculus A) :
    Epi (lift A Θ.M Θ.δ Θ.isDerivation).hom := by
  have := Θ.span_epi
  rw [← spanMap_lift A Θ.M Θ.δ Θ.isDerivation] at this
  exact epi_of_epi (spanMap A (omegaBimod A) (d A)) _

/-- **Every first-order calculus is an epimorphic image of the universal one**: exactly one
bimodule morphism `Ω¹_u(A) ⟶ Ω¹(A)` carries `d` to `δ`, and it is an epimorphism. -/
theorem FirstOrderCalculus.quotient_of_universal (Θ : FirstOrderCalculus A) :
    (∃! φ : omegaBimod A ⟶ Θ.M, d A ≫ φ.hom = Θ.δ) ∧
      ∀ φ : omegaBimod A ⟶ Θ.M, d A ≫ φ.hom = Θ.δ → Epi φ.hom :=
  ⟨exists_universal A Θ.M Θ.δ Θ.isDerivation, fun _ hφ =>
    (exists_universal A Θ.M Θ.δ Θ.isDerivation).unique (d_lift A _ _ _) hφ ▸ Θ.lift_epi⟩

/-- **The universal calculus is a first-order calculus**: its span map is split by `ι`. -/
noncomputable def universalFirstOrder : FirstOrderCalculus A where
  M := omegaBimod A
  δ := d A
  isDerivation := isDerivation_d A
  span_epi := by
    have : IsSplitEpi (spanMap A (omegaBimod A) (d A)) :=
      ⟨⟨ι A, by simpa [spanMap] using ι_retraction A⟩⟩
    infer_instance

omit [HasKernel μ[A.X]] in
/-- **Affine structure** (`prop:categorical-connection-unique`, in this generality): any two
derivations `δ₁, δ₂ : A ⟶ M` into a bimodule object differ by exactly one derivation. -/
theorem derivation_affine (M : Bimod A A) (δ₁ δ₂ : A.X ⟶ M.X)
    (h₁ : IsDerivation A M δ₁) (h₂ : IsDerivation A M δ₂) :
    ∃! ω : A.X ⟶ M.X, IsDerivation A M ω ∧ δ₂ = δ₁ + ω := by
  refine ⟨δ₂ - δ₁, ⟨?_, by abel⟩, fun ω hω => by rw [hω.2]; abel⟩
  rw [IsDerivation] at *
  simp only [Preadditive.comp_sub, whiskerLeft_sub',
    sub_whiskerRight', Preadditive.sub_comp, h₁, h₂]
  abel

end QOU.CategoricalConnection.UniversalCalculus
