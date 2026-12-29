import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Limits.Shapes.Kernels
import MathlibExt.UnitScalars
import QOU.Core.LeibnizConnectionCurvature
import QOU.Core.AntipodeDetermined

set_option backward.isDefEq.respectTransparency false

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
`connections_affine_space` is the whole of that proposition when `C` is braided: the derivations are
a submodule over `End 𝟙`, and the connections a nonempty affine space over it.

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
  unfold IsDerivation
  rw [← cancel_mono (ι A)]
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
`QOU.LeibnizConnection.curvature`, for free `A`-valued forms `A ⊗ Ω¹`; the section *Free
one-forms* below shows these are a first-order calculus when they are spanned by `a·∇b`.) `FirstOrderCalculus.quotient_of_universal` shows that exactly one bimodule morphism
`Ω¹_u(A) ⟶ M` carries `d` to `δ`, and that it is an epimorphism (a quotient map when `C` is
abelian). `universalFirstOrder` shows `(Ω¹_u(A), d)` is one. -/

omit [MonoidalPreadditive C] [HasKernel μ[A.X]] in
/-- The span map `a ⊗ b ↦ a·δb` of a morphism `δ : A ⟶ M` into a bimodule object. -/
def spanMap (M : Bimod A A) (δ : A.X ⟶ M.X) : A.X ⊗ A.X ⟶ M.X := (A.X ◁ δ) ≫ M.actLeft

omit [MonoidalPreadditive C] [HasKernel μ[A.X]] in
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

/-! ## Free one-forms and first-order calculi

`def:categorical-connection` is formalised (`QOU.LeibnizConnection`) with free `A`-valued forms
`A ⊗ Ω¹` and a Leibniz rule whose term `d(a)·b` moves `b` past the form with the braiding.
This section connects that model to `FirstOrderCalculus`:

* `freeBimod`: `A ⊗ Ω` is an `A`-bimodule object, `x·(a ⊗ ω)·b = xab ⊗ ω` (the right action
  through the braiding). This uses associativity of `A` and the hexagon.
* `isDerivation_free_iff`: the braided Leibniz rule of `MathlibExt.ModuleConnection` is exactly
  the bimodule Leibniz rule into `freeBimod`.
* `FirstOrderCalculus.ofFree`: a derivation `d : A ⟶ A ⊗ Ω` whose forms `a·db` span `A ⊗ Ω`
  is a first-order calculus, so `quotient_of_universal` applies to it.
* `LeibnizConnection.toFirstOrderCalculus`: the same for a Leibniz connection on a
  Frobenius–Hopf object, given the spanning hypothesis (no instance supplies it yet).

Scope: free forms capture only calculi with a basis of constant forms that braided-commute
with `A` (`(1 ⊗ ω)·b = b·(1 ⊗ ω)` through the braiding). Classical de Rham forms on a
parallelizable space are of this kind (`A = k[x]`, `d p = p′ ⊗ dx`); the universal calculus
`ker μ` is not, for `A ≠ 𝟙`, and neither are bicovariant calculi in `Vect`. Curvature is not
yet defined for a general `FirstOrderCalculus`. -/

section FreeForms

variable [BraidedCategory C] (Ω : C)

/-- Left action on free one-forms: `x · (a ⊗ ω) = xa ⊗ ω`. -/
def freeActL : A.X ⊗ (A.X ⊗ Ω) ⟶ A.X ⊗ Ω := (α_ _ _ _).inv ≫ μ[A.X] ▷ Ω
/-- Right action on free one-forms: `(a ⊗ ω) · b = ab ⊗ ω`, moving `b` past `ω` with the
braiding. -/
def freeActR : (A.X ⊗ Ω) ⊗ A.X ⟶ A.X ⊗ Ω :=
  (α_ _ _ _).hom ≫ A.X ◁ (β_ Ω A.X).hom ≫ (α_ _ _ _).inv ≫ μ[A.X] ▷ Ω

/-- **Free one-forms** `A ⊗ Ω` as an `A`-bimodule object, with the right action fixed by
the braiding. -/
def freeBimod : Bimod A A where
  X := A.X ⊗ Ω
  actLeft := freeActL A Ω
  one_actLeft := by
    simp only [freeActL]
    calc _ = (α_ _ _ _).inv ≫ (η[A.X] ▷ A.X ≫ μ[A.X]) ▷ Ω := by monoidal
      _ = _ := by rw [MonObj.one_mul]; monoidal
  left_assoc := by
    simp only [freeActL]
    calc _ = (α_ _ _ _).inv ≫ (μ[A.X] ▷ A.X ≫ μ[A.X]) ▷ Ω := by monoidal
      _ = (α_ _ _ _).inv ≫ ((α_ _ _ _).hom ≫ A.X ◁ μ[A.X] ≫ μ[A.X]) ▷ Ω := by
        rw [MonObj.mul_assoc]
      _ = _ := by monoidal
  actRight := freeActR A Ω
  actRight_one := by
    simp only [freeActR]
    calc _ = (α_ _ _ _).hom ≫ A.X ◁ (Ω ◁ η[A.X] ≫ (β_ Ω A.X).hom) ≫ (α_ _ _ _).inv ≫
          μ[A.X] ▷ Ω := by monoidal
      _ = (α_ _ _ _).hom ≫ A.X ◁ ((β_ Ω (𝟙_ C)).hom ≫ η[A.X] ▷ Ω) ≫ (α_ _ _ _).inv ≫
          μ[A.X] ▷ Ω := by rw [BraidedCategory.braiding_naturality_right]
      _ = (α_ _ _ _).hom ≫ A.X ◁ (β_ Ω (𝟙_ C)).hom ≫ (α_ _ _ _).inv ≫
          (A.X ◁ η[A.X] ≫ μ[A.X]) ▷ Ω := by monoidal
      _ = _ := by rw [MonObj.mul_one, braiding_tensorUnit_right]; monoidal
  right_assoc := by
    simp only [freeActR]
    have nf : (α_ _ _ _).hom ≫ A.X ◁ ((β_ Ω (A.X ⊗ A.X)).hom) ≫ (α_ _ _ _).inv ≫
        ((α_ _ _ _).inv ≫ μ[A.X] ▷ A.X ≫ μ[A.X]) ▷ Ω =
        (α_ _ _ _).inv ≫ ((α_ _ _ _).hom ≫ A.X ◁ (β_ Ω A.X).hom ≫ (α_ _ _ _).inv) ▷ A.X ⊗≫
          ((A.X ⊗ A.X) ◁ (β_ Ω A.X).hom ≫ μ[A.X] ▷ (A.X ⊗ Ω)) ⊗≫ μ[A.X] ▷ Ω := by
      rw [BraidedCategory.braiding_tensor_right_hom]; monoidal
    calc _ = (α_ _ _ _).hom ≫ A.X ◁ (Ω ◁ μ[A.X] ≫ (β_ Ω A.X).hom) ≫ (α_ _ _ _).inv ≫
          μ[A.X] ▷ Ω := by monoidal
      _ = (α_ _ _ _).hom ≫ A.X ◁ ((β_ Ω (A.X ⊗ A.X)).hom ≫ μ[A.X] ▷ Ω) ≫ (α_ _ _ _).inv ≫
          μ[A.X] ▷ Ω := by rw [BraidedCategory.braiding_naturality_right]
      _ = (α_ _ _ _).hom ≫ A.X ◁ ((β_ Ω (A.X ⊗ A.X)).hom) ≫ (α_ _ _ _).inv ≫
          (A.X ◁ μ[A.X] ≫ μ[A.X]) ▷ Ω := by monoidal
      _ = (α_ _ _ _).hom ≫ A.X ◁ ((β_ Ω (A.X ⊗ A.X)).hom) ≫ (α_ _ _ _).inv ≫
          ((α_ _ _ _).inv ≫ μ[A.X] ▷ A.X ≫ μ[A.X]) ▷ Ω := by rw [MonObj.mul_assoc_flip]
      _ = _ := by
        rw [nf, whisker_exchange]
        monoidal
  middle_assoc := by
    simp only [freeActL, freeActR]
    calc _ = ((α_ _ _ _).inv ▷ A.X ≫ (α_ _ _ _).hom) ⊗≫
          (μ[A.X] ▷ (Ω ⊗ A.X) ≫ A.X ◁ (β_ Ω A.X).hom) ⊗≫ μ[A.X] ▷ Ω := by monoidal
      _ = ((α_ _ _ _).inv ▷ A.X ≫ (α_ _ _ _).hom) ⊗≫
          ((A.X ⊗ A.X) ◁ (β_ Ω A.X).hom ≫ μ[A.X] ▷ (A.X ⊗ Ω)) ⊗≫ μ[A.X] ▷ Ω := by
        rw [whisker_exchange]
      _ = ((α_ _ _ _).inv ▷ A.X ≫ (α_ _ _ _).hom) ⊗≫ (A.X ⊗ A.X) ◁ (β_ Ω A.X).hom ⊗≫
          (μ[A.X] ▷ A.X ≫ μ[A.X]) ▷ Ω := by monoidal
      _ = ((α_ _ _ _).inv ▷ A.X ≫ (α_ _ _ _).hom) ⊗≫ (A.X ⊗ A.X) ◁ (β_ Ω A.X).hom ⊗≫
          ((α_ _ _ _).hom ≫ A.X ◁ μ[A.X] ≫ μ[A.X]) ▷ Ω := by rw [MonObj.mul_assoc]
      _ = _ := by monoidal

omit [Preadditive C] [MonoidalPreadditive C] [HasKernel μ[A.X]] in
@[simp] lemma freeBimod_X : (freeBimod A Ω).X = A.X ⊗ Ω := rfl
omit [Preadditive C] [MonoidalPreadditive C] [HasKernel μ[A.X]] in
@[simp] lemma freeBimod_actLeft : (freeBimod A Ω).actLeft = freeActL A Ω := rfl
omit [Preadditive C] [MonoidalPreadditive C] [HasKernel μ[A.X]] in
@[simp] lemma freeBimod_actRight : (freeBimod A Ω).actRight = freeActR A Ω := rfl

/-- The unital algebra of `MathlibExt.ModuleConnection` underlying a monoid object. -/
def toUnitalAlgebra : MathlibExt.ModuleConnection.UnitalAlgebra C :=
  ⟨A.X, μ[A.X], η[A.X], MonObj.one_mul _, MonObj.mul_one _⟩

omit [MonoidalPreadditive C] [HasKernel μ[A.X]] in
/-- **The braided Leibniz rule is the bimodule Leibniz rule into free one-forms.** This is an
identification by unfolding: the braided term `d(a)·b` is `(d ▷ A) ≫ freeActR`. -/
theorem isDerivation_free_iff (d : A.X ⟶ A.X ⊗ Ω) :
    MathlibExt.ModuleConnection.IsDerivation (A := toUnitalAlgebra A) d ↔
      IsDerivation A (freeBimod A Ω) d := by
  unfold MathlibExt.ModuleConnection.IsDerivation MathlibExt.ModuleConnection.IsModuleConnection
    MathlibExt.ModuleConnection.leibnizD MathlibExt.ModuleConnection.leibnizN IsDerivation
  simp only [freeBimod_actLeft, freeBimod_actRight, freeActL, freeActR,
    MathlibExt.ModuleConnection.UnitalAlgebra.regular, toUnitalAlgebra]
  rw [add_comm]

/-- A derivation into free one-forms whose forms `a·db` span them is a **first-order
calculus**. -/
def FirstOrderCalculus.ofFree (d : A.X ⟶ A.X ⊗ Ω)
    (hd : MathlibExt.ModuleConnection.IsDerivation (A := toUnitalAlgebra A) d)
    (hspan : Epi (spanMap A (freeBimod A Ω) d)) : FirstOrderCalculus A where
  M := freeBimod A Ω
  δ := d
  isDerivation := (isDerivation_free_iff A Ω d).1 hd
  span_epi := hspan

end FreeForms

/-- The monoid object underlying a Frobenius–Hopf object. -/
def _root_.QOU.FrobeniusHopfData.toMon [BraidedCategory C] (fh : QOU.FrobeniusHopfData C) :
    Mon C :=
  @Mon.mk C _ _ fh.obj fh.toMonObj

omit [Preadditive C] [MonoidalPreadditive C] in
/-- The two unital algebras attached to a Frobenius–Hopf object agree. -/
lemma toUnitalAlgebra_toMon [BraidedCategory C] (fh : QOU.FrobeniusHopfData C) :
    toUnitalAlgebra fh.toMon = QOU.CategoricalConnection.toUnitalAlgebra fh := rfl

/-- **A Leibniz connection whose forms `a·∇b` span `A ⊗ Ω¹` is a first-order calculus.** Its
`Ω¹(A)` is then the free bimodule `A ⊗ Ω¹`, an epimorphic image of the universal calculus
`ker μ` (`FirstOrderCalculus.quotient_of_universal`). -/
def _root_.QOU.LeibnizConnection.toFirstOrderCalculus [BraidedCategory C]
    {fh : QOU.FrobeniusHopfData C} (D : QOU.LeibnizConnection fh)
    (hspan : Epi (spanMap fh.toMon (freeBimod fh.toMon D.Omega1) D.nabla)) :
    FirstOrderCalculus fh.toMon :=
  FirstOrderCalculus.ofFree fh.toMon D.Omega1 D.nabla D.isDerivation hspan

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

omit [HasKernel μ[A.X]] in
/-- **The space of categorical connections** (`prop:categorical-connection-unique`). Let `C` be
braided and `R = End 𝟙`, acting on morphisms by `MathlibExt.UnitScalars.act`. For every
bimodule object `M` the morphisms `A ⟶ M` that satisfy the Leibniz rule form an `R`-submodule `D`
of the module of all morphisms. Any two of them differ by exactly one element of `D`, and adding an
element of `D` to one of them gives another, so they are an affine space over `D`; it is not
empty, since the zero morphism satisfies the rule. For `M = A ⊗ Ω` the rule is the braided
Leibniz rule of categorical connections. -/
theorem connections_affine_space [BraidedCategory C] :
    (∀ M : Bimod A A,
      letI := MathlibExt.UnitScalars.homModule A.X M.X
      ∃ D : Submodule (End (𝟙_ C)) (A.X ⟶ M.X),
        (∀ (r : End (𝟙_ C)) (f : A.X ⟶ M.X), r • f = MathlibExt.UnitScalars.act r A.X ≫ f) ∧
        (∀ ω : A.X ⟶ M.X, ω ∈ D ↔ IsDerivation A M ω) ∧
        (∀ δ₁ δ₂ : A.X ⟶ M.X, IsDerivation A M δ₁ → IsDerivation A M δ₂ →
          ∃! ω : A.X ⟶ M.X, ω ∈ D ∧ δ₂ = δ₁ + ω) ∧
        (∀ δ ω : A.X ⟶ M.X, IsDerivation A M δ → ω ∈ D → IsDerivation A M (δ + ω)) ∧
        IsDerivation A M 0) ∧
    ∀ (Ω : C) (d : A.X ⟶ A.X ⊗ Ω),
      MathlibExt.ModuleConnection.IsDerivation (A := toUnitalAlgebra A) d ↔
        IsDerivation A (freeBimod A Ω) d := by
  refine ⟨fun M => ?_, fun Ω d => isDerivation_free_iff A Ω d⟩
  letI := MathlibExt.UnitScalars.homModule A.X M.X
  have hadd : ∀ {f g : A.X ⟶ M.X}, IsDerivation A M f → IsDerivation A M g →
      IsDerivation A M (f + g) := fun {f g} hf hg => by
    rw [IsDerivation] at *
    simp only [Preadditive.comp_add, MonoidalPreadditive.whiskerLeft_add,
      MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, hf, hg]
    abel
  have hzero : IsDerivation A M 0 := by simp [IsDerivation]
  have hsmul : ∀ (r : End (𝟙_ C)) {f : A.X ⟶ M.X}, IsDerivation A M f →
      IsDerivation A M (MathlibExt.UnitScalars.act r A.X ≫ f) := fun r {f} hf => by
    rw [IsDerivation] at *
    rw [← Category.assoc, ← MathlibExt.UnitScalars.act_naturality, Category.assoc, hf,
      Preadditive.comp_add]
    congr 1
    · rw [MathlibExt.UnitScalars.act_tensor_right, MonoidalCategory.whiskerLeft_comp,
        Category.assoc]
    · rw [MathlibExt.UnitScalars.act_tensor_left, comp_whiskerRight, Category.assoc]
  refine ⟨{ carrier := {ω | IsDerivation A M ω}, add_mem' := hadd, zero_mem' := hzero,
            smul_mem' := fun r f hf => hsmul r hf },
    fun _ _ => rfl, fun _ => Iff.rfl, fun δ₁ δ₂ h₁ h₂ => derivation_affine A M δ₁ δ₂ h₁ h₂,
    fun δ ω hδ hω => hadd hδ hω, hzero⟩

/-- **Every item of `prop:categorical-connection-exists-braided`.** For a monoid object `A` of a preadditive
monoidal category whose multiplication `μ` has a kernel `ι : Ω ⟶ A ⊗ A`, and `d : A ⟶ Ω` the corestriction of
`1 ⊗ id - id ⊗ 1`:
1. `Ω` is a bimodule object, with the actions `a (x ⊗ y) = ax ⊗ y` and `(x ⊗ y) b = x ⊗ yb`;
2. `d` satisfies the Leibniz rule;
3. every morphism from `A` to a bimodule object that satisfies the Leibniz rule factors through `d` by exactly
   one bimodule morphism;
4. `d = 0` only when `Ω = 0`. So `A` has a connection, `d`, which is not zero when `Ω` is not. -/
theorem universal_calculus_every_item :
    (ι A ≫ μ[A.X] = 0 ∧
      d A ≫ ι A = (λ_ A.X).inv ≫ (η[A.X] ▷ A.X) - (ρ_ A.X).inv ≫ (A.X ◁ η[A.X])) ∧
    ∃ (Ω : Bimod A A) (e : Ω.X = Omega A),
      (Ω.actLeft ≫ eqToHom e ≫ ι A =
        (A.X ◁ (eqToHom e ≫ ι A)) ≫ (α_ A.X A.X A.X).inv ≫ (μ[A.X] ▷ A.X) ∧
       Ω.actRight ≫ eqToHom e ≫ ι A =
        ((eqToHom e ≫ ι A) ▷ A.X) ≫ (α_ A.X A.X A.X).hom ≫ (A.X ◁ μ[A.X])) ∧
      IsDerivation A Ω (d A ≫ eqToHom e.symm) ∧
      (∀ (M : Bimod A A) (δ : A.X ⟶ M.X), IsDerivation A M δ →
        ∃! φ : Ω ⟶ M, (d A ≫ eqToHom e.symm) ≫ φ.hom = δ) ∧
      (d A = 0 ↔ IsZero (Omega A)) := by
  refine ⟨⟨kernel.condition _, d_ι A⟩, omegaBimod A, rfl, ⟨?_, ?_⟩, ?_, fun M δ h => ?_, d_eq_zero_iff A⟩
  · simpa using actL_ι A
  · simpa using actR_ι A
  · simpa using isDerivation_d A
  · simpa using exists_universal A M δ h

end QOU.CategoricalConnection.UniversalCalculus
