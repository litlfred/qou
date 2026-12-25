/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.GroupTheory.Perm.Support
import Mathlib.GroupTheory.Perm.Sign
import QOU.EightfoldWay.MesonQuotientGenusReading

/-!
# Why the meson swap is a transposition, and why the uniform scale is at the substrate `q`

Follow-up to `MesonQuotientGenusReading`, which carries two open choices as named hypotheses:
`MesonSwapIsTransposition` and `MesonEmScaleReading` (`atUnit`).

## 1. The swap

`StrandCountFromBring` already carries the corpus hypothesis that strand relabellings are
Bring's symmetries: `S₅ = Perm (Fin 5)` acting on the five coordinates of `ℙ⁴`. Under it, the
`q ↔ q̄` exchange of a meson is the relabelling that exchanges the two strands of the pair and
fixes the other three. Such a permutation is a swap, so it lies in the transposition class.

* `exchange_isSwap`: for strands `i ≠ j`, `Equiv.swap i j` is a swap (`IsSwap`).
* `involution_support_two_isSwap`: any relabelling that moves exactly two strands is a swap
  (Mathlib `card_support_eq_two`). No choice is left once "moves exactly the pair" is fixed.
* `exchange_sign`: the swap is odd (`sign = −1`). So "the swap is a transposition" is the same
  as "charge conjugation reverses the sign character".
* `two_pair_exchange_support_four`, `two_pair_exchange_even`: exchanging two disjoint pairs
  (two `q q̄` pairs) moves four strands and is even, which is the double-transposition class:
  genus 2 and `N = 5` (`MesonQuotientGenusReading.quotient_index_values`).
* `table_sign_separates`: on the class table, `chiSign` is `−1` on the transposition class and
  `+1` on the double-transposition class, so sign alone separates the two order-2 classes.

So `MesonSwapIsTransposition` reduces to the existing strand hypothesis plus "a meson is one
pair". The genus-1, `N = 3` reading of the meson is then derived **relative to** that
hypothesis, which is still a hypothesis.

## 2. The scale

The α_EM Form B fixed point (`IsUnifiedBringFixedPointP`) uses the Habiro norm
`habiroNormP p q = [2]_q/(8p)` at the **substrate** `q`. It factors as `[2]_q · μ₁(Bring)`, where
`μ₁ = 1/(p·b₁)` is the Betti-route measure (`habiro_eq_twoQ_mul_betti`). Restricting the same
norm to the genus-1 quotient gives `[2]_q · μ₁(T²) = [2]_q/(2p)`.

* `uniform_scale_eq_inv_p_iff`: the uniform torus scale equals the shipped `1/p` iff
  `[2]_q = 2`.
* `twoQ_eq_two_iff`: `[2]_q = 2` iff `(q − 1)² = 0`. In a domain this means `q = 1`
  (`twoQ_eq_two_iff_domain`).

So the shipped `α/π` is the `q → 1` value of the uniform reading. The `q = 1` reading would
evaluate the fundamental quantum dimension classically on the meson loop while the α_EM loop
keeps it quantum. Uniformity selects the substrate-`q` reading. This is a structural argument;
no comparison with data is made here, and nothing is wired. Changing production needs Carl's
own tap.

Base ring: `CommRing` with unit hypotheses (§7c), plus `IsDomain` for the last lemma. No `ℝ`,
no `π`, no measured value.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MesonSwapAndScaleUniformity

open Equiv
open QOU.EightfoldWay.MesonQuotientGenusReading
open QOU.Archimedean (firstBettiP)

/-! ## 1. The meson exchange is a transposition -/

/-- Exchanging the two strands `i ≠ j` of a pair is a swap. -/
theorem exchange_isSwap (i j : Fin 5) (h : i ≠ j) : (swap i j).IsSwap := ⟨i, j, h, rfl⟩

/-- A relabelling of the five strands that moves exactly two of them is a swap. -/
theorem involution_support_two_isSwap (σ : Perm (Fin 5)) (h : σ.support.card = 2) :
    σ.IsSwap := Perm.card_support_eq_two.mp h

/-- The pair exchange moves exactly two strands. -/
theorem exchange_support_two (i j : Fin 5) (h : i ≠ j) : (swap i j).support.card = 2 := by
  rw [Perm.support_swap h]; exact Finset.card_pair h

/-- The pair exchange is odd. -/
theorem exchange_sign (i j : Fin 5) (h : i ≠ j) : Perm.sign (swap i j) = -1 :=
  Perm.sign_swap h

/-- Exchanging two disjoint pairs, `(01)(23)`, moves four strands. -/
theorem two_pair_exchange_support_four :
    (swap (0 : Fin 5) 1 * swap 2 3).support.card = 4 := by decide

/-- Exchanging two disjoint pairs is even. -/
theorem two_pair_exchange_even : Perm.sign (swap (0 : Fin 5) 1 * swap 2 3) = 1 := by
  rw [Perm.sign_mul, Perm.sign_swap (by decide), Perm.sign_swap (by decide)]; rfl

/-- On the `S₅` class table, the sign character is `−1` on the transposition class (index 1)
and `+1` on the double-transposition class (index 2). -/
theorem table_sign_separates :
    QOU.Brings.S5Char.chiSign 1 = -1 ∧ QOU.Brings.S5Char.chiSign 2 = 1 := by decide

/-- The class distribution `kTransposition` puts its non-identity element in class 1 and
`kDoubleTransposition` in class 2. -/
theorem candidate_classes :
    kTransposition 1 = 1 ∧ kTransposition 2 = 0 ∧
    kDoubleTransposition 1 = 0 ∧ kDoubleTransposition 2 = 1 := by decide

/-! ## 2. The uniform scale -/

variable {R : Type*} [CommRing R]

/-- The Habiro norm on a genus-`g` surface is `[2]_q` times the Betti-route measure. -/
theorem habiro_eq_twoQ_mul_betti (p : R) (q : Rˣ) (g : R) :
    quotientHabiroNorm p q g = twoQ q * Ring.inverse (p * firstBettiP g) := rfl

/-- `q · ([2]_q − 2) = (q − 1)²`. -/
theorem q_mul_twoQ_sub_two (q : Rˣ) : (q : R) * (twoQ q - 2) = ((q : R) - 1) ^ 2 := by
  unfold twoQ
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  linear_combination h

/-- `[2]_q = 2` iff `(q − 1)² = 0`. -/
theorem twoQ_eq_two_iff (q : Rˣ) : twoQ q = 2 ↔ ((q : R) - 1) ^ 2 = 0 := by
  rw [← q_mul_twoQ_sub_two]
  constructor
  · intro h; rw [h, sub_self, mul_zero]
  · intro h
    have h' : ((q⁻¹ : Rˣ) : R) * ((q : R) * (twoQ q - 2)) = 0 := by rw [h, mul_zero]
    rw [← mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_mul] at h'
    exact sub_eq_zero.mp h'

/-- In a domain, `[2]_q = 2` iff `q = 1`. -/
theorem twoQ_eq_two_iff_domain [IsDomain R] (q : Rˣ) : twoQ q = 2 ↔ (q : R) = 1 := by
  rw [twoQ_eq_two_iff, pow_eq_zero_iff two_ne_zero, sub_eq_zero]

/-- **Uniformity.** The torus restriction of the α_EM Habiro norm equals the shipped `1/p`
iff `[2]_q = 2`. -/
theorem uniform_scale_eq_inv_p_iff (p : R) (q : Rˣ) (hp : IsUnit p) (h2 : IsUnit (2 : R)) :
    quotientHabiroNorm p q 1 = Ring.inverse p ↔ twoQ q = 2 := by
  rw [quotientHabiroNorm_one_factor p q hp h2]
  constructor
  · intro h
    have h1 : twoQ q * Ring.inverse 2 * Ring.inverse p * p * 2 = Ring.inverse p * p * 2 := by
      rw [h]
    rw [mul_assoc (twoQ q * Ring.inverse 2), Ring.inverse_mul_cancel _ hp, mul_one] at h1
    rwa [one_mul, mul_assoc, Ring.inverse_mul_cancel _ h2, mul_one] at h1
  · intro h
    rw [h, Ring.mul_inverse_cancel _ h2, one_mul]

end QOU.EightfoldWay.MesonSwapAndScaleUniformity
