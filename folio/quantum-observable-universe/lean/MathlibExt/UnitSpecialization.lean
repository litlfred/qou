import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.RingTheory.Localization.FractionRing

/-!
# An identity in a unit `q` need only be checked over a field

Let `A = ℤ[T, T⁻¹]`. A unit `u` of a commutative ring `R` is the same as a ring homomorphism
`A → R` with `T ↦ u`, and `A` is a domain, so it embeds in its field of fractions. Hence an
identity between two expressions built from a unit `q`, its inverse and integers holds over
**every** commutative ring as soon as it holds for `q = T` over the field `Frac A`: read it in
`Frac A`, pull it back to `A` by injectivity, and push it forward to `R`.

This turns a proof that clears denominators in a field into a statement over a commutative ring
without redoing the computation. What has to be supplied is naturality: both sides must commute
with ring homomorphisms on units. For the inverse this is `map_ringInverse_of_isUnit`.

* `LaurentAtUnit.atUnit u : ℤ[T;T⁻¹] →+* R` — evaluation at the unit `u`;
* `LaurentAtUnit.isUnit_T` — the generic `q` is a unit;
* `LaurentAtUnit.atUnit_eq_of_field` — equality in `Frac ℤ[T;T⁻¹]` gives equality at every unit;
* `map_ringInverse_of_isUnit` — a ring homomorphism commutes with `Ring.inverse` on units.
-/

namespace LaurentAtUnit

open LaurentPolynomial

variable {R : Type*} [CommRing R]

/-- A monoid homomorphism commutes with `Ring.inverse` on units. -/
theorem _root_.map_ringInverse_of_isUnit {A B F : Type*} [MonoidWithZero A] [MonoidWithZero B]
    [FunLike F A B] [MonoidHomClass F A B] (f : F) {a : A} (ha : IsUnit a) :
    f (Ring.inverse a) = Ring.inverse (f a) := by
  obtain ⟨u, rfl⟩ := ha
  rw [Ring.inverse_unit, ← MonoidHom.coe_coe f, ← Units.coe_map, ← Units.coe_map,
    Ring.inverse_unit, map_inv]

/-- Evaluation `T ↦ u` at a unit `u`. -/
noncomputable def atUnit (u : Rˣ) : ℤ[T;T⁻¹] →+* R :=
  LaurentPolynomial.eval₂ (Int.castRingHom R) u

theorem atUnit_T (u : Rˣ) : atUnit u (T 1) = (u : R) := by
  simp [atUnit]

/-- The generic `q`, namely `T`, is a unit. -/
theorem isUnit_T_one : IsUnit (T 1 : ℤ[T;T⁻¹]) := isUnit_T 1

/-- The field in which identities are checked. -/
abbrev GenericField : Type := FractionRing ℤ[T;T⁻¹]

/-- The generic `q` in the field. -/
noncomputable def genericQ : GenericField := algebraMap ℤ[T;T⁻¹] GenericField (T 1)

theorem genericQ_ne_zero : genericQ ≠ 0 :=
  (isUnit_T_one.map (algebraMap ℤ[T;T⁻¹] GenericField)).ne_zero

/-- Two Laurent polynomials that agree in the field agree at every unit of every ring. -/
theorem atUnit_eq_of_field {x y : ℤ[T;T⁻¹]}
    (h : algebraMap ℤ[T;T⁻¹] GenericField x = algebraMap ℤ[T;T⁻¹] GenericField y) (u : Rˣ) :
    atUnit u x = atUnit u y :=
  congrArg _ (IsFractionRing.injective ℤ[T;T⁻¹] GenericField h)

end LaurentAtUnit
