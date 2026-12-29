import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.Localization.Defs

/-!
# Derivations extend uniquely to localisations

Let `A` be a commutative `R`-algebra, `S ⊆ A` a submonoid, `B` a localisation of `A` at `S`, and
`M` a `B`-module. Every `R`-derivation `D : A → M` extends to an `R`-derivation `B → M`, and the
extension is unique. No hypothesis on the rings is needed beyond commutativity: in particular `A`
need not be a domain and `B` need not be a field.

* `Derivation.ext_of_isLocalization`: two derivations of `B` that agree on the image of `A` are
  equal. From `b · s = a` the Leibniz rule gives `s • D b = D a - b • D s`, and `s` is a unit of `B`.
* `Derivation.extendLocalization`: the extension, with
  `Derivation.extendLocalization_algebraMap`.

The construction avoids choosing fractions. A derivation `D : A → M` is the same thing as the ring
map `a ↦ (a, D a)` into the square-zero extension `B ⊕ M` (`Derivation.toTsze`). An element of the
square-zero extension is a unit exactly when its first component is, so this map sends `S` to
units and factors through `B` by the universal property of the localisation
(`Derivation.liftTsze`). The first component of the factored map is the identity of `B`
(`Derivation.fst_liftTsze`), and its second component is the extension: the multiplication rule of
the square-zero extension is the Leibniz rule.
-/

set_option autoImplicit false

open TrivSqZeroExt

namespace Derivation

variable {R A B M : Type*} [CommRing R] [CommRing A] [Algebra R A] (S : Submonoid A)
  [CommRing B] [Algebra A B] [IsLocalization S B] [Algebra R B] [IsScalarTower R A B]
  [AddCommGroup M] [Module B M] [Module A M] [IsScalarTower A B M]
  [Module R M] [IsScalarTower R B M]

omit [Algebra R A] [IsScalarTower R A B] [Module A M] [IsScalarTower A B M]
  [IsScalarTower R B M] in
include S in
/-- **Uniqueness.** Two derivations of a localisation `B` of `A` that agree on the image of `A`
are equal. -/
theorem ext_of_isLocalization {D₁ D₂ : Derivation R B M}
    (h : ∀ a : A, D₁ (algebraMap A B a) = D₂ (algebraMap A B a)) : D₁ = D₂ := by
  ext b
  obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective S b
  have hs := IsLocalization.map_units B s
  have key : ∀ D : Derivation R B M, algebraMap A B s • D (IsLocalization.mk' B a s) =
      D (algebraMap A B a) - IsLocalization.mk' B a s • D (algebraMap A B s) := by
    intro D
    rw [eq_sub_iff_add_eq, ← leibniz, mul_comm, IsLocalization.mk'_spec]
  have e := (key D₁).trans ((congrArg₂ _ (h a) (congrArg _ (h s))).trans (key D₂).symm)
  exact (hs.smul_left_cancel).1 e

section extend

/-- A module over a commutative ring, as a module over the opposite ring. -/
abbrev opModule (B M : Type*) [CommRing B] [AddCommGroup M] [Module B M] : Module Bᵐᵒᵖ M :=
  Module.compHom M ((RingHom.id B).fromOpposite fun x y => Commute.all x y)

attribute [local instance] opModule

/-- Left and right multiplication agree on a module over a commutative ring. -/
theorem isCentralScalar : IsCentralScalar B M := ⟨fun _ _ => rfl⟩

attribute [local instance] isCentralScalar

/-- A derivation `D : A → M`, as the ring map `a ↦ (a, D a)` into the square-zero extension
`B ⊕ M`. -/
def toTsze (D : Derivation R A M) : A →+* TrivSqZeroExt B M where
  toFun a := (algebraMap A B a, D a)
  map_one' := by ext <;> simp
  map_mul' a b := by
    ext
    · exact map_mul (algebraMap A B) a b
    · change D (a * b) = algebraMap A B a • D b + algebraMap A B b • D a
      rw [leibniz, algebraMap_smul, algebraMap_smul]
  map_zero' := by ext <;> simp
  map_add' a b := Prod.ext (map_add (algebraMap A B) a b) (map_add D a b)

variable {S}

/-- The ring map `B → B ⊕ M` through which `Derivation.toTsze` factors. -/
noncomputable def liftTsze (D : Derivation R A M) : B →+* TrivSqZeroExt B M :=
  IsLocalization.lift (M := S) (g := D.toTsze) fun s => isUnit_iff_isUnit_fst.2
    (IsLocalization.map_units B s)

omit [Algebra R B] [IsScalarTower R A B] [IsScalarTower R B M] in
theorem liftTsze_algebraMap (D : Derivation R A M) (a : A) :
    D.liftTsze (S := S) (algebraMap A B a) = D.toTsze a := IsLocalization.lift_eq _ _

omit [Algebra R B] [IsScalarTower R A B] [IsScalarTower R B M] in
theorem fst_liftTsze (D : Derivation R A M) (b : B) : (D.liftTsze (S := S) b).fst = b := by
  have h : (fstHom B B M).toRingHom.comp (D.liftTsze (S := S)) = RingHom.id B :=
    IsLocalization.ringHom_ext S (RingHom.ext fun a =>
      congrArg TrivSqZeroExt.fst (D.liftTsze_algebraMap (S := S) a))
  exact congrArg (fun f : B →+* B => f b) h

variable (S) in
/-- **A derivation extends to a localisation.** The second component of `Derivation.liftTsze`. -/
noncomputable def extendLocalization (D : Derivation R A M) : Derivation R B M :=
  Derivation.mk'
    { toFun := fun b => (D.liftTsze (S := S) b).snd
      map_add' := fun x y => by rw [map_add, snd_add]
      map_smul' := fun r b => by
        rw [Algebra.smul_def, map_mul, snd_mul, fst_liftTsze, RingHom.id_apply,
          IsScalarTower.algebraMap_apply R A B, liftTsze_algebraMap]
        change _ • _ + _ • D (algebraMap R A r) = _
        rw [D.map_algebraMap, smul_zero, add_zero, algebraMap_smul, ← algebraMap_smul B,
          ← IsScalarTower.algebraMap_apply, algebraMap_smul] }
    fun x y => by
      change (D.liftTsze (S := S) (x * y)).snd = x • (D.liftTsze (S := S) y).snd +
        y • (D.liftTsze (S := S) x).snd
      rw [map_mul, snd_mul, fst_liftTsze, fst_liftTsze]
      rfl

/-- The extension agrees with `D` on the image of `A`. -/
theorem extendLocalization_algebraMap (D : Derivation R A M) (a : A) :
    D.extendLocalization S (algebraMap A B a) = D a := by
  change (D.liftTsze (S := S) (algebraMap A B a)).snd = D a
  rw [liftTsze_algebraMap]; rfl

end extend

end Derivation

