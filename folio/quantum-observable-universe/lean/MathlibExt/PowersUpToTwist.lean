/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Data.Int.GCD

/-!
# Powers up to twisted conjugation, in a commutative group with a degree

Let `U` be a commutative group with an endomorphism `σ`. The group acts on itself by
`g · u = σ g * u * g⁻¹`. We ask which `u` are equivalent to an `n`-th power.

Suppose that every element is uniquely `t ^ k * d`, with `k` an integer and `d` in a subgroup `D`
of divisible elements, and that `σ` keeps `D` and moves `t` by an element of `D`
(`TwistDegree`). The integer `k` is the degree. Then `u` is equivalent to an `n`-th power exactly
when `n` divides its degree (`TwistDegree.isPowerUpToTwist_iff`), and one of these subsets
contains another exactly when the exponents divide each other (`TwistDegree.forall_imp_iff`).

This is the algebra behind line bundles on an elliptic curve: `U` is the group of holomorphic
functions without zeros on `ℂ ∖ {0}`, `σ` is the shift by `q`, and the orbits are the line bundles
on `ℂˣ / q ^ ℤ`.
-/

namespace MathlibExt.PowersUpToTwist

variable {U : Type*} [CommGroup U]

/-- The element `u` is equivalent to an `n`-th power under `g · u = σ g * u * g⁻¹`. -/
def IsPowerUpToTwist (σ : U →* U) (n : ℕ) (u : U) : Prop :=
  ∃ b g : U, σ g * u * g⁻¹ = b ^ n

/-- Every element is `t ^ k * d` with a unique integer `k` and with `d` in a divisible subgroup
`D`; the endomorphism `σ` keeps `D` and moves `t` by an element of `D`. -/
structure TwistDegree (σ : U →* U) (t : U) (D : Subgroup U) : Prop where
  exists_eq : ∀ u, ∃ (k : ℤ) (d : U), d ∈ D ∧ u = t ^ k * d
  eq_zero : ∀ k : ℤ, t ^ k ∈ D → k = 0
  exists_pow : ∀ n : ℕ, n ≠ 0 → ∀ d ∈ D, ∃ e ∈ D, e ^ n = d
  map_mem : ∀ d ∈ D, σ d ∈ D
  map_div_mem : σ t * t⁻¹ ∈ D

namespace TwistDegree

variable {σ : U →* U} {t : U} {D : Subgroup U}

theorem twist_mem (h : TwistDegree σ t D) (g : U) : σ g * g⁻¹ ∈ D := by
  obtain ⟨k, d, hd, rfl⟩ := h.exists_eq g
  have e : σ (t ^ k * d) * (t ^ k * d)⁻¹ = (σ t * t⁻¹) ^ k * (σ d * d⁻¹) := by
    rw [map_mul, map_zpow, mul_inv, mul_zpow, inv_zpow, mul_mul_mul_comm]
  rw [e]
  exact D.mul_mem (D.zpow_mem h.map_div_mem k) (D.mul_mem (h.map_mem d hd) (D.inv_mem hd))

/-- **Equivalence to an `n`-th power is divisibility of the degree.** -/
theorem isPowerUpToTwist_iff (h : TwistDegree σ t D) {n : ℕ} (hn : n ≠ 0) (k : ℤ) {d : U}
    (hd : d ∈ D) : IsPowerUpToTwist σ n (t ^ k * d) ↔ (n : ℤ) ∣ k := by
  constructor
  · rintro ⟨b, g, e⟩
    obtain ⟨j, c, hc, rfl⟩ := h.exists_eq b
    refine ⟨j, sub_eq_zero.mp (h.eq_zero _ ?_)⟩
    have e1 : t ^ (k - n * j) = c ^ n * (σ g * g⁻¹)⁻¹ * d⁻¹ := by
      have e2 : t ^ k * d * (σ g * g⁻¹) = t ^ (n * j : ℤ) * c ^ n := by
        rw [mul_comm (n : ℤ), zpow_mul, zpow_natCast, ← mul_pow, ← e]
        ac_rfl
      have e3 : t ^ k = t ^ (n * j : ℤ) * c ^ n * (σ g * g⁻¹)⁻¹ * d⁻¹ := by
        rw [← e2, mul_inv_cancel_right, mul_inv_cancel_right]
      rw [zpow_sub, mul_inv_eq_iff_eq_mul, e3]
      ac_rfl
    rw [e1]
    exact D.mul_mem (D.mul_mem (D.pow_mem hc n) (D.inv_mem (h.twist_mem g))) (D.inv_mem hd)
  · rintro ⟨j, rfl⟩
    obtain ⟨c, -, rfl⟩ := h.exists_pow n hn d hd
    refine ⟨t ^ j * c, 1, ?_⟩
    rw [map_one, one_mul, inv_one, mul_one, mul_pow, mul_comm (n : ℤ), zpow_mul, zpow_natCast]

/-- **The subsets are ordered by divisibility.** -/
theorem forall_imp_iff (h : TwistDegree σ t D) {m n : ℕ} (hm : m ≠ 0) (hn : n ≠ 0) :
    (∀ u, IsPowerUpToTwist σ n u → IsPowerUpToTwist σ m u) ↔ m ∣ n := by
  constructor
  · intro H
    have h1 := H (t ^ (n : ℤ) * 1) ((h.isPowerUpToTwist_iff hn _ D.one_mem).mpr dvd_rfl)
    exact Int.natCast_dvd_natCast.mp ((h.isPowerUpToTwist_iff hm _ D.one_mem).mp h1)
  · intro hmn u hu
    obtain ⟨k, d, hd, rfl⟩ := h.exists_eq u
    exact (h.isPowerUpToTwist_iff hm k hd).mpr
      ((Int.natCast_dvd_natCast.mpr hmn).trans ((h.isPowerUpToTwist_iff hn k hd).mp hu))

/-- The degree is unique, and it decides which elements are equivalent to an `n`-th power. -/
theorem degree_and_levels (h : TwistDegree σ t D) :
    (∀ u, ∃! k : ℤ, ∃ d ∈ D, u = t ^ k * d) ∧
    (∀ n : ℕ, n ≠ 0 → ∀ (k : ℤ), ∀ d ∈ D, IsPowerUpToTwist σ n (t ^ k * d) ↔ (n : ℤ) ∣ k) ∧
    ∀ m n : ℕ, m ≠ 0 → n ≠ 0 →
      ((∀ u, IsPowerUpToTwist σ n u → IsPowerUpToTwist σ m u) ↔ m ∣ n) := by
  refine ⟨fun u => ?_, fun n hn k d hd => h.isPowerUpToTwist_iff hn k hd,
    fun m n hm hn => h.forall_imp_iff hm hn⟩
  obtain ⟨k, d, hd, rfl⟩ := h.exists_eq u
  refine ⟨k, ⟨d, hd, rfl⟩, fun j ⟨c, hc, e⟩ => sub_eq_zero.mp (h.eq_zero _ ?_)⟩
  have e1 : t ^ (j - k) = d * c⁻¹ := by
    rw [zpow_sub, eq_mul_inv_iff_mul_eq, mul_right_comm, ← e, mul_right_comm, mul_inv_cancel, one_mul]
  rw [e1]
  exact D.mul_mem hd (D.inv_mem hc)

end TwistDegree

end MathlibExt.PowersUpToTwist
