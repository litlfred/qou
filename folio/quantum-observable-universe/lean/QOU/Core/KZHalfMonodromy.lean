/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Units.Lemmas
import Mathlib.RingTheory.Ideal.Nonunits
import Mathlib.Tactic.LinearCombination

/-!
# The order-three Möbius map `ρ(v) = 1 − 1/v`: the ring-level part

**Algebraic part, moved out of `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` and
`QOU.Transcendental.BraidsAndKnots.KZHexagon`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its old name and namespace;
the transcendental modules import this one and keep the derivatives, the pull-back of KZ
solutions, the logarithm and the half-plane geometry.

Restated from `ℂ` to a commutative ring `R`, with `1/v` written `Ring.inverse v` (equal to `v⁻¹`
over a field, `Ring.inverse_eq_inv'`) and `v ≠ 0` written `IsUnit v`:

* `rho`: `ρ(v) = 1 − Ring.inverse v`.
* `rho_ne_zero`, `rho_ne_one`: `ρ(v) ≠ 0` for `v ≠ 1`, `ρ(v) ≠ 1` for `v` a unit (nontrivial `R`).
* `one_sub_rho_rho`, `rho_eq`, `rho_rho_eq`, `rho_rho_rho`, `one_sub_rho`: `1 − ρ²(z) = −z/(1 − z)`,
  `ρ(z) = (z − 1)/z`, `ρ²(z) = 1/(1 − z)`, `ρ³ = id` and `1 − ρ(z) = 1/z`, for `z`, `1 − z` units.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.KZ.KZHalfMonodromy

variable {R : Type*} [CommRing R]

/-- The order-three Möbius map `ρ(v) = 1 − 1/v`, permuting `0 → ∞ → 1 → 0`. -/
noncomputable def rho (v : R) : R := 1 - Ring.inverse v

theorem rho_ne_zero [Nontrivial R] {v : R} (hv1 : v ≠ 1) : rho v ≠ 0 := by
  intro h
  have hi : Ring.inverse v = 1 := by simp only [rho] at h; linear_combination -h
  by_cases hu : IsUnit v
  · apply hv1
    have := Ring.mul_inverse_cancel v hu
    rw [hi, mul_one] at this
    exact this
  · rw [Ring.inverse_non_unit v hu] at hi
    exact zero_ne_one hi

theorem rho_ne_one [Nontrivial R] (v : R) (hv : IsUnit v) : rho v ≠ 1 := by
  intro h
  have hi : Ring.inverse v = 0 := by simp only [rho] at h; linear_combination -h
  have := Ring.mul_inverse_cancel v hv
  rw [hi, mul_zero] at this
  exact zero_ne_one this

theorem ring_inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

theorem one_sub_rho_rho {z : R} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) :
    1 - rho (rho z) = -z * Ring.inverse (1 - z) := by
  have e0 : z * Ring.inverse z = 1 := Ring.mul_inverse_cancel z hz0
  have e1 : (1 - z) * Ring.inverse (1 - z) = 1 := Ring.mul_inverse_cancel _ hz1
  have hr : rho z = -(1 - z) * Ring.inverse z := by
    simp only [rho]; linear_combination -e0
  have hinv : Ring.inverse (rho z) = -z * Ring.inverse (1 - z) := by
    apply ring_inverse_eq_of_mul_eq_one
    rw [hr]; linear_combination ((1 - z) * Ring.inverse (1 - z)) * e0 + e1
  show 1 - (1 - Ring.inverse (rho z)) = _
  rw [hinv]; ring

end QOU.KZ.KZHalfMonodromy

namespace QOU.KZ.KZHexagon

open QOU.KZ.KZHalfMonodromy

variable {R : Type*} [CommRing R]

theorem rho_eq {z : R} (hz : IsUnit z) : rho z = (z - 1) * Ring.inverse z := by
  have e0 : z * Ring.inverse z = 1 := Ring.mul_inverse_cancel z hz
  simp only [rho]; linear_combination -e0

theorem one_sub_rho {z : R} : 1 - rho z = Ring.inverse z := by simp [rho]

theorem rho_rho_eq {z : R} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) :
    rho (rho z) = Ring.inverse (1 - z) := by
  have h := one_sub_rho_rho hz0 hz1
  have e1 : (1 - z) * Ring.inverse (1 - z) = 1 := Ring.mul_inverse_cancel _ hz1
  linear_combination -h - e1

theorem rho_rho_rho {z : R} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) :
    rho (rho (rho z)) = z := by
  have e1 : Ring.inverse (1 - z) * (1 - z) = 1 := Ring.inverse_mul_cancel _ hz1
  rw [rho_rho_eq hz0 hz1, rho, ring_inverse_eq_of_mul_eq_one e1]
  ring

end QOU.KZ.KZHexagon
