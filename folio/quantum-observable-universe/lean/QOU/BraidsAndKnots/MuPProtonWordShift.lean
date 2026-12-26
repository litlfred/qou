/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic

/-!
# μ–p residual: what the proton word itself can do to the `6`

Beans `qou-6gf9`, `qou-2002`. Audit: `docs/audits/2026-12-26-mu-p-proton-word-shift.md`.
Companion to `MuPPositiveDressingNoGo.lean` and `MuPWickPairedLift.lean`.

Write `x = h²` with `h = q − q⁻¹`. The Borromean word has zero linking numbers, so its trace `τ`,
divided by the trace of three unlinked strands, starts at order `x²`:
`[N]² τ = [N]² − x² ([N]² − 1)` (`N26BorromeanMilnorTrialityBridge`). Reading `m` of the six
units on this word replaces `6` by `S = 6 − m + m τ`, which has no linear term for a structural
reason. This file bounds the size of that shift from below, and does the same for every
integral lift of `6`.

* `proton_word_shift_ge`: `4 (6 − S) ≥ 3 m x²` for every rank with `[N]² ≥ 4`.
* `proton_word_shift_lt`: the shift is strictly downward.
* `integral_lift_move_ge`: a lift `6 + xᵏ (c + x r)` with an integer `c ≠ 0` and `|r| (1 − x) ≤ H`
  moves the `6` by at least `xᵏ (1 − x − H x) / (1 − x)`, stated without division.
* `scaling_symmetry_forces_sign`: if the coefficients `c₁, c₂` are fixed by `x ↦ ζ x`,
  `c₂ ≠ 0` and `ζ ≠ 1`, then `ζ = −1` and `c₁ = 0`.

Everything holds over an ordered commutative ring or a domain. No measured value is used.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MuPProtonWordShift

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The shift made by the proton word is at least `3 m x² / 4`.** Here `n` is `[N]²`, `t` is the
trace of the Borromean word over that of the unlink, and `S = 6 − m + m t`. -/
theorem proton_word_shift_ge {n x t m S : R} (hn : 4 ≤ n) (hm : 0 ≤ m)
    (ht : n * t = n - x ^ 2 * (n - 1)) (hS : S = 6 - m + m * t) :
    3 * (m * x ^ 2) ≤ 4 * (6 - S) := by
  have hn0 : 0 < n := lt_of_lt_of_le (by norm_num) hn
  have key : n * (4 * (6 - S) - 3 * (m * x ^ 2)) = (n - 4) * (m * x ^ 2) := by
    rw [hS]
    linear_combination (-4 * m) * ht
  have h0 : 0 ≤ n * (4 * (6 - S) - 3 * (m * x ^ 2)) := by
    rw [key]
    exact mul_nonneg (sub_nonneg.2 hn) (mul_nonneg hm (sq_nonneg x))
  exact sub_nonneg.1 (nonneg_of_mul_nonneg_right h0 hn0)

/-- The shift is strictly downward when `m > 0` and `x ≠ 0`. -/
theorem proton_word_shift_lt {n x t m S : R} (hn : 4 ≤ n) (hm : 0 < m) (hx : x ≠ 0)
    (ht : n * t = n - x ^ 2 * (n - 1)) (hS : S = 6 - m + m * t) : S < 6 := by
  have h := proton_word_shift_ge hn hm.le ht hS
  have hx2 : 0 < x ^ 2 := lt_of_le_of_ne (sq_nonneg x) (Ne.symm (pow_ne_zero 2 hx))
  have hp : 0 < m * x ^ 2 := mul_pos hm hx2
  linarith

/-- **An integral lift of `6` cannot move it by a small amount at low order.** If the first
nonzero term of `S − 6` is `c xᵏ` with `c` an integer, and the rest is `xᵏ⁺¹ r` with
`|r| (1 − x) ≤ H` (true when the later coefficients are at most `H` in size), then
`|S − 6| (1 − x) ≥ xᵏ (1 − x − H x)`. -/
theorem integral_lift_move_ge {x r H S : R} {c : ℤ} (k : ℕ) (hc : c ≠ 0) (hx0 : 0 ≤ x)
    (hx1 : x ≤ 1) (hr : |r| * (1 - x) ≤ H) (hS : S = 6 + x ^ k * (c + x * r)) :
    x ^ k * (1 - x - H * x) ≤ |S - 6| * (1 - x) := by
  have hc1 : (1 : R) ≤ |(c : R)| := by exact_mod_cast Int.one_le_abs hc
  have hxk : 0 ≤ x ^ k := pow_nonneg hx0 k
  have h1x : 0 ≤ 1 - x := sub_nonneg.2 hx1
  have habs : |S - 6| = x ^ k * |(c : R) + x * r| := by
    rw [hS, add_sub_cancel_left, abs_mul, abs_of_nonneg hxk]
  have htri : 1 - x * |r| ≤ |(c : R) + x * r| := by
    have h := abs_sub_abs_le_abs_sub (c : R) (-(x * r))
    rw [abs_neg, abs_mul, abs_of_nonneg hx0, sub_neg_eq_add] at h
    linarith
  rw [habs, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hxk
  have h2 := mul_le_mul_of_nonneg_right htri h1x
  have h3 := mul_le_mul_of_nonneg_left hr hx0
  linarith [h2, h3, show (1 - x * |r|) * (1 - x) = 1 - x - x * (|r| * (1 - x)) by ring,
    mul_comm x H]

end Ordered

/-- **The only rescaling symmetry that removes the linear term and keeps the quadratic one is the
sign flip.** -/
theorem scaling_symmetry_forces_sign {R : Type*} [CommRing R] [IsDomain R] {ζ c₁ c₂ : R}
    (h1 : c₁ * ζ = c₁) (h2 : c₂ * ζ ^ 2 = c₂) (hc : c₂ ≠ 0) (hζ : ζ ≠ 1) :
    ζ = -1 ∧ c₁ = 0 := by
  have hz : (ζ - 1) * (ζ + 1) = 0 := by
    refine (mul_eq_zero.1 (?_ : c₂ * ((ζ - 1) * (ζ + 1)) = 0)).resolve_left hc
    linear_combination h2
  refine ⟨eq_neg_of_add_eq_zero_left ((mul_eq_zero.1 hz).resolve_left (sub_ne_zero.2 hζ)), ?_⟩
  exact (mul_eq_zero.1 (show c₁ * (ζ - 1) = 0 by linear_combination h1)).resolve_right
    (sub_ne_zero.2 hζ)

/-- The hypotheses of `proton_word_shift_ge` are met: `[N]² = 4`, `x = 2`, `m = 1`, over `ℤ`. -/
example : (4 : ℤ) * (-2) = 4 - 2 ^ 2 * (4 - 1) := by norm_num

end QOU.BraidKnot.MuPProtonWordShift
