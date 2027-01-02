import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination

/-!
# The full twisted Dirac operator: the quadratic and linear terms in a twist, and a stationary value

With the same representative `N`, a twist by a one-form `a` changes the categorical Dirac operator by
`ħ • R`, where `R` is right multiplication by `ι(a)` (`prop:module-connection-twist`, item 4).

* `trace_sq_twist`: for any additive, `S`-homogeneous, cyclic trace `t : A → S`,
  `t((𝒟 + ħ R)²) = t(𝒟²) + 2ħ t(𝒟 R) + ħ² t(R²)`. The twist gives a term linear in `a` and a term
  quadratic in `a` with no derivative (weight `ħ²`, a contact or mass-like term).
* `stationary_no_weight`: over a commutative ring, with `h` and `B` units, at
  `s = −(J_A + J_B) (h B)⁻¹` the quantity `h² B s² + 2 h (J_A + J_B) s` equals `−(J_A + J_B)² B⁻¹`, and
  the derivative `2 h² B s + 2 h (J_A + J_B)` vanishes. The overall weight `h` drops out. This is a
  statement about numbers; it is not an exchange between charges (see the coupling note, §4).
Restated over a commutative ring with units (base-ring and pre-transcription ratchets). No `sorry`.
-/

namespace QOU.BraidsAndKnots.TwistedDiracExchange

/-- The traced square of the twisted operator. -/
theorem trace_sq_twist {S A : Type*} [CommRing S] [Ring A] [Algebra S A] (t : A → S)
    (hadd : ∀ x y : A, t (x + y) = t x + t y) (hsmul : ∀ (c : S) (x : A), t (c • x) = c * t x)
    (ht : ∀ x y : A, t (x * y) = t (y * x)) (D R : A) (h : S) :
    t ((D + h • R) * (D + h • R)) = t (D * D) + 2 * h * t (D * R) + h ^ 2 * t (R * R) := by
  have e : (D + h • R) * (D + h • R) = D * D + h • (D * R) + h • (R * D) + (h * h) • (R * R) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, smul_add]
    abel
  rw [e, hadd, hadd, hadd, hsmul, hsmul, hsmul, ht R D]
  ring

/-- The stationary value: the overall weight `h` drops out. -/
theorem stationary_no_weight {S : Type*} [CommRing S] (h B : Sˣ) (JA JB : S) :
    let s := -(JA + JB) * (((h * B)⁻¹ : Sˣ) : S)
    ((h : S) ^ 2 * B * s ^ 2 + 2 * h * (JA + JB) * s = -(JA + JB) ^ 2 * ((B⁻¹ : Sˣ) : S)) ∧
      (2 * (h : S) ^ 2 * B * s + 2 * h * (JA + JB) = 0) := by
  intro s
  have hh : (h : S) * ((h⁻¹ : Sˣ) : S) = 1 := h.mul_inv
  have hb : (B : S) * ((B⁻¹ : Sˣ) : S) = 1 := B.mul_inv
  have hinv : (((h * B)⁻¹ : Sˣ) : S) = ((h⁻¹ : Sˣ) : S) * ((B⁻¹ : Sˣ) : S) := by
    rw [mul_inv_rev, Units.val_mul, mul_comm]
  simp only [s, hinv]
  set x : S := (h : S)
  set y : S := ((h⁻¹ : Sˣ) : S)
  set b : S := (B : S)
  set c : S := ((B⁻¹ : Sˣ) : S)
  set J : S := JA + JB
  constructor
  · linear_combination (b * c ^ 2 * J ^ 2 * (x * y + 1) - 2 * J ^ 2 * c) * hh + (J ^ 2 * c) * hb
  · linear_combination (-2 * x * J * (b * c)) * hh + (-2 * x * J) * hb

end QOU.BraidsAndKnots.TwistedDiracExchange
