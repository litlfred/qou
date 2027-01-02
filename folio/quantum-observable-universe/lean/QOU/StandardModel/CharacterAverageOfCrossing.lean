/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.N69N28N47ActiveNTableClosureBridge
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Group
import Mathlib.Tactic.Module

set_option autoImplicit false

/-!
# The average of a crossing according to characters

Everything is over a commutative ring `R`. Write `h = q - q⁻¹`. The *mixed letter* `m` is given by
`2 m = 2 σ - h = σ + σ⁻¹`; no statement divides by `2`.

* An average `X ↦ ∑ xᵢ X yᵢ` by elements that commute with `σ` fixes `σ`.
* An average that keeps a trace never sends `σ` to the mixed letter, unless `h τ(1) = 0`.
* A reduction over a label sends `σ ⊗ b` to a multiple of `σ`, and no multiple of `σ` is the mixed
  letter, unless `h = 0`.
* On three strands the tracial average of a crossing is `h / 2` on the two-dimensional block, and
  the average of the mixed letter is `0` there.
* Crossings `σ^{±1}` with the sign read from an order of the labels satisfy the braid relation.
-/

namespace QOU.StandardModel.CharacterAverageOfCrossing

open QOU.StandardModel.N69N28N47ActiveNTableClosureBridge Finset

section General

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι]

/-- An average by elements that commute with `s` fixes `s`. -/
theorem average_eq_self {s : A} {x y : ι → A} (hx : ∀ i, x i * s = s * x i)
    (h1 : ∑ i, x i * y i = 1) : ∑ i, x i * s * y i = s := by
  simp only [hx, mul_assoc, ← mul_sum, h1, mul_one]

omit [Algebra R A] in
/-- If also `∑ yᵢ xᵢ = 1`, the average keeps every trace. -/
theorem trace_average (τ : A → R) (hadd : ∀ a b, τ (a + b) = τ a + τ b)
    (hτ : ∀ a b, τ (a * b) = τ (b * a)) {x y : ι → A} (h1 : ∑ i, y i * x i = 1) (X : A) :
    τ (∑ i, x i * X * y i) = τ X := by
  let t : A →+ R := AddMonoidHom.mk' τ hadd
  have e : ∀ i, t (x i * X * y i) = t (X * (y i * x i)) := fun i => by
    change τ _ = τ _
    rw [mul_assoc, hτ, mul_assoc]
  change t _ = t _
  rw [map_sum, sum_congr rfl fun i _ => e i, ← map_sum, ← mul_sum, h1, mul_one]

/-- **No map that keeps the trace sends `s` to the mixed letter**, unless `h τ(1) = 0`. Here `E` is
the image of `s`, and `2 E = 2 s - h`. -/
theorem mixed_not_trace_preserving (τ : A → R) (hadd : ∀ a b, τ (a + b) = τ a + τ b)
    (hsmul : ∀ (r : R) a, τ (r • a) = r * τ a) {s E : A} {h : R} (hE : τ E = τ s)
    (hm : (2 : R) • E + h • (1 : A) = (2 : R) • s) : h * τ 1 = 0 := by
  have := congrArg τ hm
  rw [hadd, hsmul, hsmul, hsmul, hE] at this
  exact left_eq_add.1 (by rw [add_comm] at this; rw [add_comm]; exact this.symm)

/-- **A multiple of `s` is the mixed letter only if `h = 0`**, when `1` and `s` are independent.
The multiple `k` is the value of a functional on the crossing of the labels. -/
theorem mixed_not_multiple {s : A} (hi : ∀ a b : R, a • s + b • (1 : A) = 0 → a = 0 ∧ b = 0)
    {h k : R} (hm : (2 * k) • s = (2 : R) • s - h • (1 : A)) : h = 0 ∧ 2 * k = 2 := by
  obtain ⟨h1, h2⟩ := hi (2 * k - 2) h (by rw [sub_smul, hm]; module)
  exact ⟨h2, sub_eq_zero.1 h1⟩

/-- **Twice the mixed letter squares to a number**: `(s + s⁻¹)² = h² + 4`. For `h = q - q⁻¹` this is
`(q + q⁻¹)²`. -/
theorem mixed_sq {s : A} {h : R} (hs : s * s = h • s + 1) :
    ((2 : R) • s - h • (1 : A)) * ((2 : R) • s - h • (1 : A)) = (h ^ 2 + 4) • (1 : A) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hs]
  module

end General

section ThreeStrands

variable {R : Type*} [CommRing R]

/-- **The tracial average of a crossing on three strands**, times `2 [3]`: `h [3]` plus a part that
lives on the two one-dimensional characters. So on the two-dimensional block it is `h / 2`. -/
theorem crossing_average (q qi : R) (hq : q * qi = 1) :
    h3ClearedEZ q qi h3S =
      h3Add (h3Smul ((q - qi) * qThree q qi) h3One)
        (h3Sub (h3Smul (qi ^ 3) (h3Symm q)) (h3Smul (q ^ 3) (h3Alt qi))) ∧
    h3ClearedEZ q qi h3T = h3ClearedEZ q qi h3S := by
  constructor <;> ext <;>
    simp only [h3ClearedEZ, h3Add, h3Sub, h3Smul, h3One, h3S, h3T, h3Symm, h3Alt, qThree] <;>
    grind

/-- **The average of twice the mixed letter** has no part on the two-dimensional block. -/
theorem mixed_average (q qi : R) (hq : q * qi = 1) :
    h3ClearedEZ q qi (h3Sub (h3Smul 2 h3S) (h3Smul (q - qi) h3One)) =
      h3Smul 2 (h3Sub (h3Smul (qi ^ 3) (h3Symm q)) (h3Smul (q ^ 3) (h3Alt qi))) := by
  ext <;>
    simp only [h3ClearedEZ, h3Sub, h3Smul, h3One, h3S, h3Symm, h3Alt, qThree] <;>
    grind

end ThreeStrands

section OrderedLabels

variable {G : Type*} [Group G]

/-- `s` or its inverse. -/
def signed (s : G) (e : Bool) : G := if e then s else s⁻¹

/-- The braid relation with signs. It is excluded that the outer two signs agree and the middle one
differs. -/
theorem signed_braid {s t : G} (hb : s * t * s = t * s * t) (a b c : Bool)
    (hc : a = c → b = a) :
    signed s a * signed t b * signed s c = signed t c * signed s b * signed t a := by
  have h1 : s * t * s⁻¹ = t⁻¹ * s * t := by
    rw [mul_inv_eq_iff_eq_mul, mul_assoc, mul_assoc, eq_inv_mul_iff_mul_eq, ← mul_assoc,
      ← mul_assoc, hb]
  have h2 : t * s * t⁻¹ = s⁻¹ * t * s := by
    rw [mul_inv_eq_iff_eq_mul, mul_assoc, mul_assoc, eq_inv_mul_iff_mul_eq, ← mul_assoc,
      ← mul_assoc, hb]
  have h3 := congrArg (·⁻¹) hb
  have h4 := congrArg (·⁻¹) h1
  have h5 := congrArg (·⁻¹) h2
  simp only [mul_inv_rev, inv_inv, ← mul_assoc] at h3 h4 h5
  cases a <;> cases b <;> cases c <;> simp_all [signed]

/-- **Labels with a total order.** Cross by `s` when the label on the left is not larger than the
one on the right, and by `s⁻¹` otherwise. The braid relation holds for all three labels. Equal
labels always cross by `s`. -/
theorem ordered_braid {L : Type*} [LinearOrder L] {s t : G} (hb : s * t * s = t * s * t)
    (i j k : L) :
    signed s (decide (i ≤ j)) * signed t (decide (i ≤ k)) * signed s (decide (j ≤ k)) =
      signed t (decide (j ≤ k)) * signed s (decide (i ≤ k)) * signed t (decide (i ≤ j)) := by
  refine signed_braid hb _ _ _ fun h => ?_
  rw [decide_eq_decide] at h ⊢
  constructor
  · intro hik
    exact (le_total i j).elim id fun hji => h.2 (hji.trans hik)
  · intro hij
    exact hij.trans (h.1 hij)

end OrderedLabels

end QOU.StandardModel.CharacterAverageOfCrossing
