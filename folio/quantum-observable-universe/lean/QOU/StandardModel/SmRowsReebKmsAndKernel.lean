/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.NonUnitalSubring.Basic
import Mathlib.Algebra.Ring.Subring.Basic
import QOU.StandardModel.TransferChannelAndQuantumPressureCalculus

/-!
# SM-36 Rows 35 and 36: the KMS scaling flow and the centre-kernel `Z[ker ρ]`

Ring-first (`[CommRing R]`, no fractions), no measured values.

* **Row 35, `D[1,-; ħ_q]` (Reeb KMS dissipation).** For a unit `u : Rˣ`, `kmsTwist u` is the
  `R`-algebra endomorphism of `R[T;T⁻¹]` with `T ↦ u • T` (monomials `T n ↦ u^n • T n`).
  It is an action of the unit group (`kmsTwist_mul`, `kmsTwist_one`) and its first-order part is
  the Euler derivation `q ∂_q`: for `u = 1 + x` with `x² = 0`,
  `kmsTwist u f = f + C x * euler f` (`kmsTwist_first_order`).
* **Row 36, `Z[ker ρ]`.** For a ring hom `ρ : A →+* B`, `centreKernel ρ` is the non-unital
  subring of central elements killed by `ρ`; for commutative `A` it is `ker ρ`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SmRowsReebKmsAndKernel

open LaurentPolynomial
open QOU.StandardModel.TransferChannelCalculus

section KmsTwist

variable {R : Type*} [CommRing R]

/-- The multiplicative character `n ↦ u^n • T n` into `R[T;T⁻¹]`. -/
noncomputable def kmsChar (u : Rˣ) : Multiplicative ℤ →* R[T;T⁻¹] where
  toFun m := C (((u ^ (Multiplicative.toAdd m) : Rˣ)) : R) * T (Multiplicative.toAdd m)
  map_one' := by simp
  map_mul' a b := by
    simp only [toAdd_mul, zpow_add, Units.val_mul, map_mul, T_add]
    ring

/-- **KMS twist** `T ↦ u • T` as an `R`-algebra endomorphism of `R[T;T⁻¹]`. -/
noncomputable def kmsTwist (u : Rˣ) : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹] :=
  AddMonoidAlgebra.lift R ℤ R[T;T⁻¹] (kmsChar u)

/-- On monomials: `T n ↦ u^n • T n`. -/
theorem kmsTwist_T (u : Rˣ) (n : ℤ) :
    kmsTwist u (T n) = C (((u ^ n : Rˣ)) : R) * T n := by
  have : (T n : R[T;T⁻¹]) = AddMonoidAlgebra.single n (1 : R) := rfl
  rw [this, kmsTwist, AddMonoidAlgebra.lift_single]
  simp [kmsChar]

/-- Constants are fixed. -/
theorem kmsTwist_C (u : Rˣ) (a : R) : kmsTwist u (C a) = C a :=
  (AlgHom.commutes (kmsTwist u) a)

/-- The twist by `1` is the identity. -/
theorem kmsTwist_one (f : R[T;T⁻¹]) : kmsTwist (1 : Rˣ) f = f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, hp, hq]
  | C_mul_T n a =>
    rw [map_mul, kmsTwist_C, kmsTwist_T]
    simp

/-- Composition law: `twist u ∘ twist u' = twist (u * u')`. -/
theorem kmsTwist_mul (u u' : Rˣ) (f : R[T;T⁻¹]) :
    kmsTwist u (kmsTwist u' f) = kmsTwist (u * u') f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => simp only [map_add, hp, hq]
  | C_mul_T n a =>
    simp only [map_mul, kmsTwist_C, kmsTwist_T, mul_zpow, Units.val_mul]
    ring

/-- Coefficient rule of the first-order expansion: `(1 + x)^n = 1 + n x` when `x² = 0`. -/
theorem unit_zpow_first_order (u : Rˣ) (x : R) (hu : (u : R) = 1 + x) (hx : x * x = 0)
    (n : ℤ) : ((u ^ n : Rˣ) : R) = 1 + (n : R) * x := by
  have hinv : ((u⁻¹ : Rˣ) : R) = 1 - x := by
    have h : (u : R) * (1 - x) = 1 := by rw [hu]; linear_combination -hx
    exact (Units.inv_eq_of_mul_eq_one_right h)
  induction n using Int.induction_on with
  | zero => simp
  | succ k ih =>
    rw [zpow_add_one, Units.val_mul, ih, hu]
    push_cast
    linear_combination ((k : R)) * hx
  | pred k ih =>
    rw [zpow_sub_one, Units.val_mul, ih, hinv]
    push_cast
    linear_combination ((k : R)) * hx

/-- **Infinitesimal relation.** For `u = 1 + x` with `x² = 0`, the KMS twist is the identity plus
`x` times the Euler derivation `q ∂_q`: `kmsTwist u f = f + C x * euler f`. -/
theorem kmsTwist_first_order (u : Rˣ) (x : R) (hu : (u : R) = 1 + x) (hx : x * x = 0)
    (f : R[T;T⁻¹]) : kmsTwist u f = f + C x * euler R f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, hp, hq, map_add, mul_add]; ring
  | C_mul_T n a =>
    rw [map_mul, kmsTwist_C, kmsTwist_T, unit_zpow_first_order u x hu hx n, euler_C_mul_T,
      smul_eq_C_mul]
    simp only [map_add, map_one, map_mul]
    ring

/-- Monomial form: `kmsTwist u (T n) = T n + C x * euler (T n)` (`euler (T n) = n • T n`). -/
theorem kmsTwist_T_first_order (u : Rˣ) (x : R) (hu : (u : R) = 1 + x) (hx : x * x = 0)
    (n : ℤ) : kmsTwist u (T n) = T n + C x * euler R (T n) :=
  kmsTwist_first_order u x hu hx (T n)

/-- The chiral Reeb defect `ħ_q = 1 - T⁻¹` is moved at first order by exactly `x T⁻¹`. -/
theorem kmsTwist_hbar_first_order (u : Rˣ) (x : R) (hu : (u : R) = 1 + x) (hx : x * x = 0) :
    kmsTwist u (hbarL R) = hbarL R + C x * T (-1) := by
  rw [kmsTwist_first_order u x hu hx, euler_quantum_pressure_identities.2.2.2.2.1]

end KmsTwist

section CentreKernel

variable {A B : Type*} [Ring A] [Ring B]

/-- **Row 36 `Z[ker ρ]`**: central elements of `A` killed by `ρ` (a non-unital subring, as the
kernel does not contain `1` unless `B` is trivial). -/
def centreKernel (ρ : A →+* B) : NonUnitalSubring A where
  carrier := {a | a ∈ Subring.center A ∧ ρ a = 0}
  zero_mem' := ⟨Subring.zero_mem _, map_zero ρ⟩
  add_mem' := fun ha hb => ⟨Subring.add_mem _ ha.1 hb.1, by rw [map_add, ha.2, hb.2, add_zero]⟩
  neg_mem' := fun ha => ⟨Subring.neg_mem _ ha.1, by rw [map_neg, ha.2, neg_zero]⟩
  mul_mem' := fun ha hb => ⟨Subring.mul_mem _ ha.1 hb.1, by rw [map_mul, ha.2, zero_mul]⟩

theorem mem_centreKernel (ρ : A →+* B) (a : A) :
    a ∈ centreKernel ρ ↔ a ∈ Subring.center A ∧ ρ a = 0 := Iff.rfl

theorem centreKernel_mul_mem (ρ : A →+* B) {a b : A} (ha : a ∈ centreKernel ρ)
    (hb : b ∈ centreKernel ρ) : a * b ∈ centreKernel ρ := mul_mem ha hb

theorem centreKernel_add_mem (ρ : A →+* B) {a b : A} (ha : a ∈ centreKernel ρ)
    (hb : b ∈ centreKernel ρ) : a + b ∈ centreKernel ρ := add_mem ha hb

/-- Absorption: multiplying a centre-kernel element by any element of `A` stays in the kernel. -/
theorem map_mul_centreKernel (ρ : A →+* B) {a : A} (ha : a ∈ centreKernel ρ) (c : A) :
    ρ (c * a) = 0 := by rw [map_mul, ha.2, mul_zero]

/-- For commutative `A`, `Z[ker ρ] = ker ρ`. -/
theorem mem_centreKernel_iff_ker {A B : Type*} [CommRing A] [Ring B] (ρ : A →+* B) (a : A) :
    a ∈ centreKernel ρ ↔ a ∈ RingHom.ker ρ := by
  rw [mem_centreKernel, RingHom.mem_ker]
  exact ⟨fun h => h.2, fun h => ⟨Subring.mem_center_iff.mpr (fun g => mul_comm g a), h⟩⟩

theorem centreKernel_carrier_eq_ker {A B : Type*} [CommRing A] [Ring B] (ρ : A →+* B) :
    (centreKernel ρ : Set A) = (RingHom.ker ρ : Set A) :=
  Set.ext (mem_centreKernel_iff_ker ρ)

end CentreKernel

end QOU.StandardModel.SmRowsReebKmsAndKernel
