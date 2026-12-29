import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.RingTheory.Int.Basic
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import MathlibExt.BlochSuslinAndGoncharovB3

/-!
# The universal admissible unit

Let `S = ℤ[x, 1/x, 1/(1 - x)]`. A homomorphism from `S` to a commutative ring `R` is the same as a unit `u` of
`R` for which `1 - u` is a unit.

* `UniversalUnit.Ring`: the ring `S`, in any universe.
* `UniversalUnit.toRing`: the homomorphism `S → R`, `x ↦ u`.
* `UniversalUnit.exists_eq`: every unit of `S` is `c xⁱ (1 - x)ʲ` with `c² = 1`.
-/

open Polynomial MathlibExt.BlochSuslinAndGoncharovB3

universe u

namespace UniversalUnit

noncomputable section

/-- The polynomial `x (1 - x)`. -/
def elt : ℤ[X] := X * (1 - X)

theorem prime_sub : Prime (1 - X : ℤ[X]) := by
  have h := ((Associated.refl (X - C (1 : ℤ))).neg_right).prime (prime_X_sub_C 1)
  rwa [neg_sub, C_1] at h

theorem elt_ne_zero : elt ≠ 0 := mul_ne_zero prime_X.ne_zero prime_sub.ne_zero

theorem powers_le : Submonoid.powers elt ≤ nonZeroDivisors ℤ[X] :=
  powers_le_nonZeroDivisors_of_noZeroDivisors elt_ne_zero

/-- The ring `ℤ[x, 1/x, 1/(1 - x)]`. -/
abbrev Base : Type := Localization.Away elt

instance : IsDomain Base := IsLocalization.isDomain_localization powers_le

theorem algebraMap_injective : Function.Injective (algebraMap ℤ[X] Base) := IsLocalization.injective _ powers_le

theorem isUnit_elt : IsUnit (algebraMap ℤ[X] Base elt) := IsLocalization.Away.algebraMap_isUnit _

/-- The unit `x`. -/
def x : Baseˣ := (isUnit_of_mul_isUnit_left (y := algebraMap ℤ[X] Base (1 - X)) (by
  rw [← map_mul]; exact isUnit_elt)).unit

/-- The unit `1 - x`. -/
def y : Baseˣ := (isUnit_of_mul_isUnit_right (x := algebraMap ℤ[X] Base X) (by
  rw [← map_mul]; exact isUnit_elt)).unit

theorem val_x : (x : Base) = algebraMap ℤ[X] Base X := rfl

theorem val_y : (y : Base) = algebraMap ℤ[X] Base (1 - X) := rfl

theorem exists_of_dvd {p : ℤ[X]} {n : ℕ} (h : p ∣ elt ^ n) : ∃ (c : ℤ[X]) (i j : ℕ), c ^ 2 = 1 ∧ p = c * X ^ i * (1 - X) ^ j := by
  rw [elt, mul_pow] at h
  let _ := UniqueFactorizationMonoid.toGCDMonoid ℤ[X]
  obtain ⟨a, b, ha, hb, rfl⟩ := exists_dvd_and_dvd_of_dvd_mul h
  obtain ⟨i, -, c, hc⟩ := (dvd_prime_pow prime_X n).1 ha
  obtain ⟨j, -, d, hd⟩ := (dvd_prime_pow prime_sub n).1 hb
  have key (c : ℤ[X]ˣ) : (c : ℤ[X]) ^ 2 = 1 := by
    obtain ⟨r, hr, h⟩ := Polynomial.isUnit_iff.1 c.isUnit
    rw [← h, ← C_pow, show r ^ 2 = 1 by rcases Int.isUnit_iff.1 hr with rfl | rfl <;> rfl, C_1]
  have hc' : ((c⁻¹ : ℤ[X]ˣ) : ℤ[X]) * X ^ i = a := by rw [← hc, mul_comm a, Units.inv_mul_cancel_left]
  have hd' : ((d⁻¹ : ℤ[X]ˣ) : ℤ[X]) * (1 - X) ^ j = b := by rw [← hd, mul_comm b, Units.inv_mul_cancel_left]
  refine ⟨(c⁻¹ * d⁻¹ : ℤ[X]ˣ), i, j, key _, ?_⟩
  rw [← hc', ← hd', Units.val_mul]
  ring

theorem exists_eq_of_injective {B : Type*} [CommRing B] (f : ℤ[X] →+* B) (hf : Function.Injective f) (x y : Bˣ)
    (hx : (x : B) = f X) (hy : (y : B) = f (1 - X))
    (surj : ∀ a : B, ∃ (p : ℤ[X]) (n : ℕ), a * f (elt ^ n) = f p) (a : Bˣ) :
    ∃ (c : Bˣ) (i j : ℤ), c ^ 2 = 1 ∧ a = c * x ^ i * y ^ j := by
  have hxy (n : ℕ) : f (elt ^ n) = ((x * y) ^ n : Bˣ) := by
    rw [map_pow, elt, map_mul, ← hx, ← hy]; rfl
  obtain ⟨p, n, hp⟩ := surj a
  obtain ⟨q, m, hq⟩ := surj (a⁻¹ : Bˣ)
  have h : p * q = elt ^ (n + m) := hf (by
    rw [map_mul, ← hp, ← hq, hxy, hxy, hxy, ← Units.val_mul, ← Units.val_mul, ← Units.val_mul, pow_add,
      mul_mul_mul_comm, mul_inv_cancel, one_mul])
  obtain ⟨c, i, j, hc, rfl⟩ := exists_of_dvd (Dvd.intro q h)
  have hc₂ : f c * f c = 1 := by rw [← map_mul, ← pow_two, hc, map_one]
  refine ⟨⟨f c, f c, hc₂, hc₂⟩, (i : ℤ) - n, (j : ℤ) - n, Units.ext ((pow_two _).trans hc₂), ?_⟩
  have e : a * (x * y) ^ n = ⟨f c, f c, hc₂, hc₂⟩ * x ^ i * y ^ j := Units.ext (by
    rw [Units.val_mul, ← hxy, hp, map_mul, map_mul, map_pow, map_pow, ← hx, ← hy]
    rfl)
  rw [eq_mul_inv_of_mul_eq e, zpow_sub, zpow_sub, zpow_natCast, zpow_natCast, zpow_natCast, zpow_natCast, mul_pow,
    mul_inv]
  simp only [mul_assoc, mul_left_comm]

/-- **The units of `ℤ[x, 1/x, 1/(1 - x)]`.** -/
theorem exists_eq_base (a : Baseˣ) : ∃ (c : Baseˣ) (i j : ℤ), c ^ 2 = 1 ∧ a = c * x ^ i * y ^ j :=
  exists_eq_of_injective (algebraMap ℤ[X] Base) algebraMap_injective x y rfl rfl (fun a => by
    obtain ⟨⟨p, ⟨_, n, rfl⟩⟩, h⟩ := IsLocalization.surj (Submonoid.powers elt) a
    exact ⟨p, n, h⟩) a

/-- The ring `ℤ[x, 1/x, 1/(1 - x)]` in the universe `u`. -/
abbrev Ring : Type u := ULift.{u} Base

/-- The units in the universe `u`. -/
def up : Baseˣ ≃* Ring.{u}ˣ := Units.mapEquiv ULift.ringEquiv.symm.toMulEquiv

/-- **The universal admissible unit.** -/
def univ : AdmissibleUnit Ring.{u} where
  u := up x
  oneSub := up y
  val_oneSub := ULift.ext _ _ (by
    change algebraMap ℤ[X] Base (1 - X) = 1 - algebraMap ℤ[X] Base X
    rw [map_sub, map_one])

/-- **The units of the universal ring.** -/
theorem exists_eq (a : Ring.{u}ˣ) : ∃ (c : Ring.{u}ˣ) (i j : ℤ), c ^ 2 = 1 ∧ a = c * univ.u ^ i * univ.oneSub ^ j := by
  obtain ⟨c, i, j, hc, h⟩ := exists_eq_base (up.symm a)
  refine ⟨up c, i, j, by rw [← map_pow, hc, map_one], ?_⟩
  rw [← up.apply_symm_apply a, h, map_mul, map_mul, map_zpow, map_zpow]
  rfl

variable {R : Type u} [CommRing R] (a : AdmissibleUnit R)

theorem isUnit_aeval : IsUnit ((aeval (R := ℤ) (a.u : R)).toRingHom elt) := by
  change IsUnit (aeval (a.u : R) (X * (1 - X) : ℤ[X]))
  rw [map_mul, map_sub, map_one, aeval_X, ← a.val_oneSub]
  exact a.u.isUnit.mul a.oneSub.isUnit

/-- The homomorphism to `R` given by an admissible unit. -/
def toRing : Ring.{u} →+* R :=
  (IsLocalization.Away.lift elt (S := Base) (g := (aeval (R := ℤ) (a.u : R)).toRingHom) (isUnit_aeval a)).comp (ULift.ringEquiv : Ring.{u} ≃+* Base).toRingHom

theorem toRing_u : Units.map (toRing a).toMonoidHom univ.u = a.u := Units.ext (by
  change IsLocalization.Away.lift elt (isUnit_aeval a) (algebraMap ℤ[X] Base X) = _
  exact (IsLocalization.Away.lift_eq elt (isUnit_aeval a) X).trans (aeval_X _))

theorem toRing_oneSub : Units.map (toRing a).toMonoidHom univ.oneSub = a.oneSub := Units.ext (by
  have h := congrArg (toRing a) (univ.{u}).val_oneSub
  rw [map_sub, map_one] at h
  refine h.trans ?_
  rw [a.val_oneSub]
  exact congrArg (fun v : Rˣ => 1 - (v : R)) (toRing_u a))

/-! ### Decidable equality -/

instance decidableEqPolynomial : DecidableEq ℤ[X] := fun p q =>
  decidable_of_iff (∀ i ∈ p.support ∪ q.support, p.coeff i = q.coeff i) ⟨fun h => Polynomial.ext fun i => by
    by_cases hi : i ∈ p.support ∪ q.support
    · exact h i hi
    · rw [Finset.mem_union, not_or, notMem_support_iff, notMem_support_iff] at hi
      rw [hi.1, hi.2], fun h _ _ => by rw [h]⟩

instance decidableEqBase : DecidableEq Base := fun a b =>
  decidable_of_iff ((IsLocalization.sec (Submonoid.powers elt) a).1 * (IsLocalization.sec (Submonoid.powers elt) b).2 =
    (IsLocalization.sec (Submonoid.powers elt) b).1 * (IsLocalization.sec (Submonoid.powers elt) a).2) (by
    rw [← algebraMap_injective.eq_iff, map_mul, map_mul, ← IsLocalization.sec_spec, ← IsLocalization.sec_spec,
      mul_right_comm]
    have ha := (IsLocalization.map_units Base (IsLocalization.sec (Submonoid.powers elt) a).2).ne_zero
    have hb := (IsLocalization.map_units Base (IsLocalization.sec (Submonoid.powers elt) b).2).ne_zero
    rw [mul_left_inj' ha, mul_left_inj' hb])

instance : DecidableEq Ring.{u} := inferInstanceAs (DecidableEq (ULift Base))

end

end UniversalUnit
