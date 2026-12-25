import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Monoidal.Preadditive

/-!
# QOU.AlgebraicSubstrate.CategoricalReebDerivation

The categorical Reeb derivation on a Frobenius–Hopf substrate,
encoding observer drift via the contact structure.

LaTeX label: `def:categorical-reeb-derivation`

This file is verified standalone.  `ReebAlgebraData` below is a
file-local three-field carrier — object, multiplication, unit — inlined
so the derivation block elaborates without an inter-sibling import.  It
is **not** the Frobenius–Hopf substrate, which is the eight-field
`FrobeniusHopfAether` of `frobenius-hopf-substrate.lean`
(`def:frobenius-hopf-aether`) and carries eleven laws this one does
not, the two antipode axioms among them.

"Keep the two in sync" is what this note used to say, and it is
withdrawn: they are different structures with different obligations, so
there is nothing to synchronise.  What the old wording produced was a
*fully qualified* name collision — this carrier, the canonical
structure, and a third in `substrate-self-duality.lean` all declared
`QOU.AlgebraicSubstrate.FrobeniusHopfAether` — latent only because
nothing imports two of them.  Bean `qou-hmhw`.
-/

set_option autoImplicit false


open CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate

universe u v

/-- **Reeb algebra data**: the object, multiplication and unit that the
    Reeb derivation below consumes, and nothing else.

    This is a file-local minimal carrier, **not** a Frobenius–Hopf
    substrate.  It was named `FrobeniusHopfAether` until 2026-09-15,
    which collided — at the *fully qualified* name
    `QOU.AlgebraicSubstrate.FrobeniusHopfAether` — with the canonical
    eight-field structure in `frobenius-hopf-substrate.lean` and with a
    third three-field carrier in `substrate-self-duality.lean`.  Nothing
    imported two of the three, so the collision was latent rather than a
    build error; renamed per bean `qou-hmhw`.

    What it is NOT, and the difference is load-bearing: it carries no
    comultiplication, no counit, no antipode, no Frobenius form and no
    laws.  In particular the antipode axioms added to the canonical
    structure on 2026-09-14 (bean `qou-c64q`) do not apply here, so a
    reader must not transport results about that structure to this one.

    Ref: [kock2004] https://doi.org/10.1017/CBO9780511615443 -/
structure ReebAlgebraData (C : Type u) [Category.{v} C]
    [MonoidalCategory C] where
  /-- The underlying object `A` in `C`. -/
  obj : C
  /-- Multiplication `μ : A ⊗ A → A`. -/
  mul : (obj ⊗ obj) ⟶ obj
  /-- Unit `η : 𝟙 → A`. -/
  unit : (𝟙_ C) ⟶ obj

/-- **CategoricalReebDerivation**: a Reeb step `φ_u : A → A` on the
    algebra data, an algebra automorphism that preserves a contact form `θ`.

    Owner ruling 2026-12-03 (issue #10991, option B). The earlier form
    asked for an untwisted Leibniz derivation `ξ_q` with `ξ_q^Ω_q = id`,
    which forces `1 = 0`
    (`QOU.Core.ReebFlowPeriodicity.periodic_derivation_forces_one_eq_zero`).
    The derivation is now the difference `φ_u - 𝟙`
    (`CategoricalReebDerivation.xi`, preadditive case), which satisfies
    the twisted Leibniz rule (`xi_twisted_leibniz`).

    Owner ruling 2026-12-03 (later the same day, card "General step, no
    periodicity"): the step is general. Periodicity is no longer a field;
    it belongs to the charge circle (`def:reeb-charge-circle`,
    `QOU.Core.ReebStepReadings.chargeStep`), where the unit has finite
    order. The thermal step (`def:reeb-thermal-circle`) is an instance with
    a unit of infinite order, which `thermalStep_not_periodic` shows cannot
    be periodic on a charged sector.

    Fields, matching `def:categorical-reeb-derivation`:
    * `step_mul`, `step_unit`, `isUnit_step`: `φ_u` is a monoid automorphism of `A`;
    * `step_contact`: `θ ∘ φ_u = θ`.

    LaTeX: `\label{def:categorical-reeb-derivation}` -/
structure CategoricalReebDerivation (C : Type u) [Category.{v} C]
    [MonoidalCategory C] extends ReebAlgebraData C where
  /-- The Reeb step `φ_u : A → A`, an element of the endomorphism monoid
      `End obj`, so that its iterates are powers. -/
  step : End obj
  /-- The contact form `θ : A → 𝟙`. -/
  contact : obj ⟶ (𝟙_ C)
  /-- Multiplicativity: `φ_u ∘ μ = μ ∘ (φ_u ⊗ φ_u)`. -/
  step_mul : (step.asHom ⊗ₘ step.asHom) ≫ mul = mul ≫ step.asHom
  /-- Unitality: `φ_u ∘ η = η`. -/
  step_unit : unit ≫ step.asHom = unit
  /-- Invertibility: `φ_u` is a unit of `End obj`, so it is an automorphism. -/
  isUnit_step : IsUnit (step : End obj)
  /-- Normalization: the step preserves the contact form, `θ ∘ φ_u = θ`. -/
  step_contact : step.asHom ≫ contact = contact

namespace CategoricalReebDerivation

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Preadditive

variable [Preadditive C]

private theorem sub_tensorHom [MonoidalPreadditive C] {W X Y Z : C} (f g : W ⟶ X) (h : Y ⟶ Z) :
    (f - g) ⊗ₘ h = f ⊗ₘ h - g ⊗ₘ h := by
  rw [eq_sub_iff_add_eq, ← MonoidalPreadditive.add_tensor, sub_add_cancel]

private theorem tensorHom_sub [MonoidalPreadditive C] {W X Y Z : C} (f : W ⟶ X) (g h : Y ⟶ Z) :
    f ⊗ₘ (g - h) = f ⊗ₘ g - f ⊗ₘ h := by
  rw [eq_sub_iff_add_eq, ← MonoidalPreadditive.tensor_add, sub_add_cancel]

/-- The Reeb step as a morphism `φ_u : A ⟶ A`. -/
def phi (R : CategoricalReebDerivation C) : R.obj ⟶ R.obj := R.step.asHom

/-- The categorical Reeb derivation `ξ_u = φ_u - id_A`. -/
def xi (R : CategoricalReebDerivation C) : R.obj ⟶ R.obj := R.phi - 𝟙 R.obj

/-- `ξ_u` kills the unit: `ξ_u ∘ η = 0`. -/
theorem unit_xi (R : CategoricalReebDerivation C) : R.unit ≫ R.xi = 0 := by
  have h : R.unit ≫ R.phi = R.unit := R.step_unit
  rw [xi, Preadditive.comp_sub, h, Category.comp_id, sub_self]

/-- `ξ_u` annihilates the contact form: `θ ∘ ξ_u = 0`. -/
theorem xi_contact (R : CategoricalReebDerivation C) : R.xi ≫ R.contact = 0 := by
  have h : R.phi ≫ R.contact = R.contact := R.step_contact
  rw [xi, Preadditive.sub_comp, h, Category.id_comp, sub_self]

/-- **Twisted Leibniz rule**:
    `ξ_u ∘ μ = μ ∘ (ξ_u ⊗ φ_u) + μ ∘ (id ⊗ ξ_u)`. -/
theorem xi_twisted_leibniz [MonoidalPreadditive C] (R : CategoricalReebDerivation C) :
    R.mul ≫ R.xi =
      (R.xi ⊗ₘ R.phi) ≫ R.mul + (𝟙 R.obj ⊗ₘ R.xi) ≫ R.mul := by
  have h : (R.phi ⊗ₘ R.phi) ≫ R.mul = R.mul ≫ R.phi := R.step_mul
  rw [xi, sub_tensorHom, tensorHom_sub, Preadditive.sub_comp, Preadditive.sub_comp,
    Preadditive.comp_sub, h]
  simp only [id_tensorHom_id, Category.id_comp, Category.comp_id]
  abel

end Preadditive

end CategoricalReebDerivation

end QOU.AlgebraicSubstrate
