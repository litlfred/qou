import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Monoidal.CoherenceLemmas

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Connections on modules, and why a twist cannot live on the algebra

Generic braided monoidal category theory over a preadditive category: no ring of scalars (until
the last section), no dagger, no choice.

Let `A` be a unital algebra object (multiplication `μ`, unit `η`) and `Ω` an object of one-forms.

* A **module connection** on a left `A`-module `E` (action `ρ : A ⊗ E ⟶ E`) relative to a
  morphism `d : A ⟶ A ⊗ Ω` is `∇ : E ⟶ E ⊗ Ω` with the one-sided Leibniz rule
  `∇(a·s) = d(a)·s + a·∇(s)` (`IsModuleConnection`). The term `d(a)·s` moves `s` past `Ω` with
  the braiding.
* `d` is a **derivation** when it is a module connection on the regular module `A` itself
  (`IsDerivation`); this is the two-sided Leibniz rule `d(ab) = d(a)·b + a·d(b)`.

Proved here:

* `unit_comp_eq_zero_of_isDerivation`: a derivation kills the unit, `η ≫ d = 0`
  (put `a = b = 1`: `d(1) = 2 d(1)`).
* `isModuleConnection_twist`: module connections are closed under a **twist** by any one-form
  `a : 𝟙 ⟶ Ω`, `∇ ↦ ∇ + (ρ_E)⁻¹ ≫ (E ◁ a)` (that is, `s ↦ ∇s + s ⊗ a`).
* `unit_tensor_twist_eq_zero_of_isDerivation`: if a derivation stays a derivation after the twist,
  then `η ⊗ a = 0`; with a counit `ε` (`η ≫ ε = 𝟙`), `twist_eq_zero_of_isDerivation` gives
  `a = 0`. So on the algebra itself the two-sided rule forbids every twist, while on a module
  every twist is allowed.
* `reeb_twist`: the Reeb term `P(∇) = ∇ ≫ (E ◁ ι) ≫ r` of a twisted connection is
  `P(∇) + (ρ_E)⁻¹ ≫ (E ◁ (a ≫ ι)) ≫ r`: the twist shifts it by right multiplication by the
  contracted form `ι(a)`.

## References

- [dubois-violette-michor1996] Dubois-Violette, Michor, *Connections on central bimodules in
  noncommutative differential geometry*.
- [connes1994] Connes, *Noncommutative Geometry*, §VI.1 (connections on finite projective
  modules).
-/

set_option autoImplicit false

namespace MathlibExt.ModuleConnection

open CategoryTheory MonoidalCategory

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C]

/-- A **unital algebra object**: multiplication and unit with the two unit laws (associativity is
not needed below). -/
structure UnitalAlgebra (C : Type u) [Category.{v} C] [MonoidalCategory C] where
  /-- The underlying object `A`. -/
  obj : C
  /-- Multiplication `μ : A ⊗ A ⟶ A`. -/
  mul : obj ⊗ obj ⟶ obj
  /-- Unit `η : 𝟙 ⟶ A`. -/
  one : 𝟙_ C ⟶ obj
  /-- Left unit law. -/
  one_mul : one ▷ obj ≫ mul = (λ_ obj).hom
  /-- Right unit law. -/
  mul_one : obj ◁ one ≫ mul = (ρ_ obj).hom

/-- A **left module** over a unital algebra object (only the unit law is needed below). -/
structure LeftModule (A : UnitalAlgebra C) where
  /-- The underlying object `E`. -/
  obj : C
  /-- The action `ρ : A ⊗ E ⟶ E`. -/
  act : A.obj ⊗ obj ⟶ obj
  /-- Unit law. -/
  one_act : A.one ▷ obj ≫ act = (λ_ obj).hom

/-- The **regular module**: `A` acting on itself by multiplication. -/
def UnitalAlgebra.regular (A : UnitalAlgebra C) : LeftModule A :=
  ⟨A.obj, A.mul, A.one_mul⟩

variable {A : UnitalAlgebra C} {Ω : C}

/-- The term `d(a)·s` of the Leibniz rule: `A ⊗ E ⟶ (A ⊗ Ω) ⊗ E ⟶ A ⊗ (E ⊗ Ω) ⟶ E ⊗ Ω`,
moving `s` past `Ω` with the braiding. -/
def leibnizD (d : A.obj ⟶ A.obj ⊗ Ω) (E : LeftModule A) : A.obj ⊗ E.obj ⟶ E.obj ⊗ Ω :=
  d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (β_ Ω E.obj).hom ≫ (α_ _ _ _).inv ≫ E.act ▷ Ω

/-- The term `a·∇(s)` of the Leibniz rule. -/
def leibnizN (E : LeftModule A) (nabla : E.obj ⟶ E.obj ⊗ Ω) : A.obj ⊗ E.obj ⟶ E.obj ⊗ Ω :=
  A.obj ◁ nabla ≫ (α_ _ _ _).inv ≫ E.act ▷ Ω

/-- **Module connection** relative to `d`: the one-sided Leibniz rule
`∇(a·s) = d(a)·s + a·∇(s)`. -/
def IsModuleConnection (d : A.obj ⟶ A.obj ⊗ Ω) (E : LeftModule A)
    (nabla : E.obj ⟶ E.obj ⊗ Ω) : Prop :=
  E.act ≫ nabla = leibnizD d E + leibnizN E nabla

/-- **Derivation**: a module connection on the regular module relative to itself, i.e. the
two-sided Leibniz rule `d(ab) = d(a)·b + a·d(b)`. -/
def IsDerivation (d : A.obj ⟶ A.obj ⊗ Ω) : Prop :=
  IsModuleConnection d A.regular d

/-- The **twist** of `∇` by a one-form `a : 𝟙 ⟶ Ω`: `s ↦ s ⊗ a`. -/
def twistOn (X : C) (a : 𝟙_ C ⟶ Ω) : X ⟶ X ⊗ Ω :=
  (ρ_ X).inv ≫ X ◁ a

/-- The twist on the underlying object of a module. -/
abbrev twist (E : LeftModule A) (a : 𝟙_ C ⟶ Ω) : E.obj ⟶ E.obj ⊗ Ω :=
  twistOn E.obj a

lemma leibnizN_add (E : LeftModule A) (n₁ n₂ : E.obj ⟶ E.obj ⊗ Ω) :
    leibnizN E (n₁ + n₂) = leibnizN E n₁ + leibnizN E n₂ := by
  simp [leibnizN, MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp]

/-- The twist term satisfies the Leibniz rule with no `d`-term: `(a·s) ⊗ ω = a·(s ⊗ ω)`. -/
lemma act_comp_twist (E : LeftModule A) (a : 𝟙_ C ⟶ Ω) :
    E.act ≫ twist E a = leibnizN E (twist E a) := by
  simp only [twist, twistOn, leibnizN, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [associator_inv_naturality_right_assoc, whisker_exchange]
  have key : A.obj ◁ (ρ_ E.obj).inv ≫ (α_ A.obj E.obj (𝟙_ C)).inv ≫ E.act ▷ 𝟙_ C
      = E.act ≫ (ρ_ E.obj).inv := by
    rw [rightUnitor_inv_naturality, ← Category.assoc]
    congr 1
    monoidal
  rw [reassoc_of% key]

/-- **Twists of module connections.** For every one-form `a : 𝟙 ⟶ Ω`, `∇ + twist a` is again a
module connection relative to the same `d`. -/
theorem isModuleConnection_twist {d : A.obj ⟶ A.obj ⊗ Ω} {E : LeftModule A}
    {nabla : E.obj ⟶ E.obj ⊗ Ω} (h : IsModuleConnection d E nabla) (a : 𝟙_ C ⟶ Ω) :
    IsModuleConnection d E (nabla + twist E a) := by
  unfold IsModuleConnection at *
  rw [Preadditive.comp_add, h, act_comp_twist, leibnizN_add, add_assoc]

/-- `(λ_𝟙)⁻¹ ≫ (η ⊗ η) ≫ μ = η`. -/
lemma unit_unit_mul (A : UnitalAlgebra C) :
    (λ_ (𝟙_ C)).inv ≫ (A.one ⊗ₘ A.one) ≫ A.mul = A.one := by
  rw [tensorHom_def', Category.assoc, A.one_mul, ← leftUnitor_inv_naturality_assoc,
    Iso.inv_hom_id, Category.comp_id]

lemma unit_unit_leibnizN (A : UnitalAlgebra C) (d : A.obj ⟶ A.obj ⊗ Ω) :
    (λ_ (𝟙_ C)).inv ≫ (A.one ⊗ₘ A.one) ≫ leibnizN A.regular d = A.one ≫ d := by
  simp only [leibnizN, UnitalAlgebra.regular]
  rw [← id_tensorHom, tensorHom_comp_tensorHom_assoc, Category.comp_id, tensorHom_def',
    Category.assoc, associator_inv_naturality_left_assoc, ← comp_whiskerRight, A.one_mul,
    ← leftUnitor_inv_naturality_assoc]
  have hX : (λ_ (A.obj ⊗ Ω)).inv ≫ (α_ (𝟙_ C) A.obj Ω).inv ≫ (λ_ A.obj).hom ▷ Ω = 𝟙 _ := by
    first | monoidal | simp
  simp only [Category.assoc, hX, Category.comp_id]

lemma unit_unit_leibnizD (A : UnitalAlgebra C) (d : A.obj ⟶ A.obj ⊗ Ω) :
    (λ_ (𝟙_ C)).inv ≫ (A.one ⊗ₘ A.one) ≫ leibnizD d A.regular = A.one ≫ d := by
  simp only [leibnizD, UnitalAlgebra.regular]
  rw [← tensorHom_id, tensorHom_comp_tensorHom_assoc, Category.comp_id, tensorHom_def,
    Category.assoc, associator_naturality_right_assoc, ← whiskerLeft_comp_assoc,
    BraidedCategory.braiding_naturality_right, whiskerLeft_comp_assoc,
    associator_inv_naturality_middle_assoc, ← comp_whiskerRight, A.mul_one,
    unitors_inv_equal, ← rightUnitor_inv_naturality_assoc]
  have hb : (β_ Ω (𝟙_ C)).hom = (ρ_ Ω).hom ≫ (λ_ Ω).inv := by
    simp
  rw [hb]
  have hX : (ρ_ (A.obj ⊗ Ω)).inv ≫ (α_ A.obj Ω (𝟙_ C)).hom ≫ A.obj ◁ ((ρ_ Ω).hom ≫ (λ_ Ω).inv)
      ≫ (α_ A.obj (𝟙_ C) Ω).inv ≫ (ρ_ A.obj).hom ▷ Ω = 𝟙 _ := by
    first | monoidal | simp
  simp only [Category.assoc, hX, Category.comp_id]

/-- **A derivation kills the unit**: `η ≫ d = 0`. -/
theorem unit_comp_eq_zero_of_isDerivation {d : A.obj ⟶ A.obj ⊗ Ω} (h : IsDerivation d) :
    A.one ≫ d = 0 := by
  have key := congrArg (fun f => (λ_ (𝟙_ C)).inv ≫ (A.one ⊗ₘ A.one) ≫ f) h
  (try simp only [Preadditive.comp_add] at key)
  rw [unit_unit_leibnizD, unit_unit_leibnizN] at key
  have lhs : (λ_ (𝟙_ C)).inv ≫ (A.one ⊗ₘ A.one) ≫ A.regular.act ≫ d = A.one ≫ d := by
    simp only [UnitalAlgebra.regular, ← Category.assoc]
    rw [Category.assoc (λ_ (𝟙_ C)).inv, unit_unit_mul]
  rw [lhs] at key
  simpa using key

/-- **The twist of a derivation is not a derivation unless it vanishes at the unit**: if `d` and
`d + twist a` are both derivations, then `η ⊗ a = 0`. -/
theorem unit_tensor_twist_eq_zero_of_isDerivation {d : A.obj ⟶ A.obj ⊗ Ω} (a : 𝟙_ C ⟶ Ω)
    (hd : IsDerivation d) (h : IsDerivation (d + twistOn A.obj a)) :
    (λ_ (𝟙_ C)).inv ≫ (A.one ⊗ₘ a) = 0 := by
  have h1 := unit_comp_eq_zero_of_isDerivation h
  rw [Preadditive.comp_add, unit_comp_eq_zero_of_isDerivation hd, zero_add] at h1
  rw [← h1]
  simp only [twistOn]
  rw [rightUnitor_inv_naturality_assoc, tensorHom_def, unitors_inv_equal]

/-- With a counit `ε` (`η ≫ ε = 𝟙`), a twist that keeps a derivation a derivation is zero. -/
theorem twist_eq_zero_of_isDerivation {d : A.obj ⟶ A.obj ⊗ Ω} (a : 𝟙_ C ⟶ Ω)
    (ε : A.obj ⟶ 𝟙_ C) (hε : A.one ≫ ε = 𝟙 _)
    (hd : IsDerivation d) (h : IsDerivation (d + twistOn A.obj a)) : a = 0 := by
  have h0 := unit_tensor_twist_eq_zero_of_isDerivation a hd h
  have : a = ((λ_ (𝟙_ C)).inv ≫ (A.one ⊗ₘ a)) ≫ ε ▷ Ω ≫ (λ_ Ω).hom := by
    rw [← tensorHom_id, Category.assoc, tensorHom_comp_tensorHom_assoc, hε, Category.comp_id,
      id_tensorHom, leftUnitor_naturality, Iso.inv_hom_id_assoc]
  rw [this, h0, Limits.zero_comp]

/-- Every derivation is a module connection on the regular module (by definition), so the
untwisted connection on `A` is the trivial case of a module connection. -/
theorem isModuleConnection_regular_of_isDerivation {d : A.obj ⟶ A.obj ⊗ Ω}
    (h : IsDerivation d) : IsModuleConnection d A.regular d := h

/-- The **Reeb term** of a module connection, for an interior product `ι : Ω ⟶ A` and a right
action `r : E ⊗ A ⟶ E`: `P(∇) = ∇ ≫ (E ◁ ι) ≫ r`. -/
def reeb {E : C} (nabla : E ⟶ E ⊗ Ω) (iota : Ω ⟶ A.obj) (r : E ⊗ A.obj ⟶ E) : E ⟶ E :=
  nabla ≫ E ◁ iota ≫ r

/-- **The twist shifts the Reeb term by the contracted form**:
`P(∇ + twist a) = P(∇) + (ρ_E)⁻¹ ≫ (E ◁ (a ≫ ι)) ≫ r`. -/
theorem reeb_twist (E : LeftModule A) (nabla : E.obj ⟶ E.obj ⊗ Ω) (a : 𝟙_ C ⟶ Ω)
    (iota : Ω ⟶ A.obj) (r : E.obj ⊗ A.obj ⟶ E.obj) :
    reeb (A := A) (nabla + twist E a) iota r
      = reeb (A := A) nabla iota r + (ρ_ E.obj).inv ≫ E.obj ◁ (a ≫ iota) ≫ r := by
  simp [reeb, twist, twistOn, Preadditive.add_comp, MonoidalCategory.whiskerLeft_comp]

section Dirac

variable (R : Type*) [CommRing R] [Linear R C]

/-- The **categorical Dirac operator on a module** `E`: `𝒟 = q⁻¹ N + (1 − q⁻¹) P(∇)`, with `N`
an endomorphism representative of `∇`. On the regular module with `r = μ` this is the operator
of `def:categorical-dirac-operator`. -/
def moduleDirac {E : C} (qinv : R) (N : E ⟶ E) (nabla : E ⟶ E ⊗ Ω) (iota : Ω ⟶ A.obj)
    (r : E ⊗ A.obj ⟶ E) : E ⟶ E :=
  qinv • N + (1 - qinv) • reeb (A := A) nabla iota r

/-- **The twisted Dirac operator**: with the same representative `N`, twisting `∇` by `a` adds
`(1 − q⁻¹)` times right multiplication by `ι(a)`. -/
theorem moduleDirac_twist (E : LeftModule A) (qinv : R) (N : E.obj ⟶ E.obj)
    (nabla : E.obj ⟶ E.obj ⊗ Ω) (a : 𝟙_ C ⟶ Ω) (iota : Ω ⟶ A.obj)
    (r : E.obj ⊗ A.obj ⟶ E.obj) :
    moduleDirac (A := A) R qinv N (nabla + twist E a) iota r
      = moduleDirac (A := A) R qinv N nabla iota r
        + (1 - qinv) • ((ρ_ E.obj).inv ≫ E.obj ◁ (a ≫ iota) ≫ r) := by
  simp only [moduleDirac, reeb_twist, smul_add, add_assoc]

/-- **Twists live on modules, not on the algebra** (`prop:module-connection-twist`): every
claim of the proposition in one statement, in the order of its items. Item 3 has two parts
(`η ⊗ a = 0` with no counit; `a = 0` with one), and item 4 has two parts (the Reeb term and the
Dirac operator). -/
theorem module_connection_twist :
    (∀ d : A.obj ⟶ A.obj ⊗ Ω, IsDerivation d → A.one ≫ d = 0) ∧
    (∀ (d : A.obj ⟶ A.obj ⊗ Ω) (E : LeftModule A) (nabla : E.obj ⟶ E.obj ⊗ Ω),
      IsModuleConnection d E nabla → ∀ a : 𝟙_ C ⟶ Ω, IsModuleConnection d E (nabla + twist E a)) ∧
    (∀ (d : A.obj ⟶ A.obj ⊗ Ω) (a : 𝟙_ C ⟶ Ω),
      IsDerivation d → IsDerivation (d + twistOn A.obj a) → (λ_ (𝟙_ C)).inv ≫ (A.one ⊗ₘ a) = 0) ∧
    (∀ (d : A.obj ⟶ A.obj ⊗ Ω) (a : 𝟙_ C ⟶ Ω) (ε : A.obj ⟶ 𝟙_ C), A.one ≫ ε = 𝟙 _ →
      IsDerivation d → IsDerivation (d + twistOn A.obj a) → a = 0) ∧
    (∀ (E : LeftModule A) (nabla : E.obj ⟶ E.obj ⊗ Ω) (a : 𝟙_ C ⟶ Ω) (iota : Ω ⟶ A.obj)
      (r : E.obj ⊗ A.obj ⟶ E.obj),
      reeb (A := A) (nabla + twist E a) iota r
        = reeb (A := A) nabla iota r + (ρ_ E.obj).inv ≫ E.obj ◁ (a ≫ iota) ≫ r) ∧
    (∀ (E : LeftModule A) (qinv : R) (N : E.obj ⟶ E.obj) (nabla : E.obj ⟶ E.obj ⊗ Ω)
      (a : 𝟙_ C ⟶ Ω) (iota : Ω ⟶ A.obj) (r : E.obj ⊗ A.obj ⟶ E.obj),
      moduleDirac (A := A) R qinv N (nabla + twist E a) iota r
        = moduleDirac (A := A) R qinv N nabla iota r
          + (1 - qinv) • ((ρ_ E.obj).inv ≫ E.obj ◁ (a ≫ iota) ≫ r)) :=
  ⟨fun _ h => unit_comp_eq_zero_of_isDerivation h,
   fun _ _ _ h a => isModuleConnection_twist h a,
   fun _ a hd h => unit_tensor_twist_eq_zero_of_isDerivation a hd h,
   fun _ a ε hε hd h => twist_eq_zero_of_isDerivation a ε hε hd h,
   fun E nabla a iota r => reeb_twist E nabla a iota r,
   fun E qinv N nabla a iota r => moduleDirac_twist R E qinv N nabla a iota r⟩

end Dirac

end MathlibExt.ModuleConnection
