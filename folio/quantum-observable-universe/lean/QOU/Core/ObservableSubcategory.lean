import Mathlib.Tactic
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory

/-!
# QOU.ObservableSubcategory

**Canonical declaration** for content block at
[`quantum-observable-universe/information-theory/observable-subcategory.ts`](quantum-observable-universe/information-theory/observable-subcategory.ts).

Formalises the manuscript **definition** of the observable subcategory
`Bun°(ℙ(V)) = { 𝒮 ∈ Bun(ℙ(V)) : Γ(𝒮, A₀) ≠ 0 }` — the full subcategory of
objects whose degree-0 algebra is non-trivial (the regime where the
Frobenius pairing is non-degenerate and degree-0 measurements are defined).
-/

namespace QOU

/-- Data for the observable subcategory `Bun°(ℙ(V))`.

    A `definition` carrier: `Obj` are the objects of the ambient bundle
    category, `A0section 𝒮` is the degree-0 section `Γ(𝒮, A₀)` (its
    non-vanishing is the observability criterion), and `isObservable` is the
    membership predicate, pinned to `A0section 𝒮 ≠ 0`. -/
structure ObservableSubcategory where
  /-- Objects of the ambient bundle category `Bun(ℙ(V))`. -/
  Obj : Type
  /-- The degree-0 section `Γ(𝒮, A₀)` (scalar proxy; observability turns on
      its non-vanishing). -/
  A0section : Obj → ℝ
  /-- Membership in the observable subcategory `Bun°`. -/
  isObservable : Obj → Prop
  /-- Defining identity: `𝒮 ∈ Bun°` iff its degree-0 section is non-zero. -/
  observable_iff : ∀ S, isObservable S ↔ A0section S ≠ 0

-- Ref: [leitner2026] quantum-observable-universe/information-theory/observable-subcategory.ts

/-- The complement `Bun ∖ Bun°` is exactly the `A₀ = 0` locus (jet horizons
    and big-bang states) — manuscript "Complement". -/
theorem ObservableSubcategory.not_observable_iff
    (C : ObservableSubcategory) (S : C.Obj) :
    ¬ C.isObservable S ↔ C.A0section S = 0 := by
  rw [C.observable_iff, not_ne_iff]

/-- **De-axiomatisation (bean `tps9`).** The observability predicate is not a
    free axiom: every degree-0 section `A₀ : C → ℝ` canonically *induces* the
    observable subcategory, with membership *defined* as its non-vanishing.
    The carrier's `observable_iff` is then `Iff.rfl`, so `Bun°` is genuinely
    "the non-vanishing locus of `Γ(−, A₀)`", not an assumed criterion. -/
def ObservableSubcategory.ofSection {C : Type} (A0 : C → ℝ) :
    ObservableSubcategory where
  Obj := C
  A0section := A0
  isObservable := fun c => A0 c ≠ 0
  observable_iff := fun _ => Iff.rfl

/-- Sanity: in a section-induced subcategory, `S` is observable iff its
    section is non-zero — by construction. -/
theorem ObservableSubcategory.ofSection_observable {C : Type} (A0 : C → ℝ) (S : C) :
    (ObservableSubcategory.ofSection A0).isObservable S ↔ A0 S ≠ 0 := Iff.rfl

/-! ### The subcategory itself

The carrier above records the criterion through a scalar. The definition of the
manuscript is stated directly here: a category of bundles, the degree-0 algebra of
sections of each object, and the full subcategory where that algebra is not zero. -/

open CategoryTheory

universe v u w

/-- `𝒮` is observable when its algebra of degree-0 sections `Γ(𝒮, A₀)` is not the
zero ring. -/
def isObservableObj {Bun : Type u} [Category.{v} Bun] (A0 : Bun → Type w)
    [∀ S, Ring (A0 S)] : ObjectProperty Bun :=
  fun S => Nontrivial (A0 S)

/-- **The observable subcategory** `Bun° = {𝒮 ∈ Bun : Γ(𝒮, A₀) ≠ 0}`, the full
subcategory of `Bun` on the observable objects (`def:observable-subcategory`). -/
abbrev Observable {Bun : Type u} [Category.{v} Bun] (A0 : Bun → Type w)
    [∀ S, Ring (A0 S)] : Type u :=
  (isObservableObj A0).FullSubcategory

/-- The unobservable objects are exactly those whose degree-0 algebra is zero: a
single element, equivalently `1 = 0`. -/
theorem not_isObservableObj_iff {Bun : Type u} [Category.{v} Bun] (A0 : Bun → Type w)
    [∀ S, Ring (A0 S)] (S : Bun) :
    ¬ isObservableObj A0 S ↔ (1 : A0 S) = 0 := by
  rw [isObservableObj, not_nontrivial_iff_subsingleton, eq_comm, subsingleton_iff_zero_eq_one]

/-- The inclusion `Bun° → Bun` is full and faithful. -/
def observableInclusion {Bun : Type u} [Category.{v} Bun] (A0 : Bun → Type w)
    [∀ S, Ring (A0 S)] : (isObservableObj A0).ι.FullyFaithful :=
  (isObservableObj A0).fullyFaithfulι

end QOU
