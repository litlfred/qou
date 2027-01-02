import QOU.Nuclear.IsospinWeightMultiplicity
import QOU.Core.RingInverse
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Nuclear.IsospinCountLogShape — `[CommRing R]` & ordered-field secant shape of the weight count

Route F of the nucleus A ≥ 5 portfolio (`docs/audits/2026-11-29-nucleus-routes-formalised.md`),
lifted out of `ℝ` (`0` `ℝ` imports):

1. `scale_eq_cleared`: over **any** `[CommRing R]`, `2 M = 3 A` and `2 s = NZ` give
   `6 A s² = M · NZ²`.
2. `scale_eq`: over any commutative ring with `2`, `3`, `A` units, `s² / M = NZ² / (6 A)`.
3. `log_like_weight_bounds`: over any strict linearly ordered field `K`, **every** multiplicative-to-
   additive functional `L : K → K` obeying the fundamental secant inequalities
   `1 − r⁻¹ ≤ L r ≤ r − 1` (`r > 0`) satisfies
   `−s²/(M − s + 1) ≤ L(C(2M, M−s)) − L(C(2M, M)) ≤ −s²/(M + s)` for `s ≤ M`, `0 < M`.

(The `Real.log` specialisation `log_step`, `log_weight_bounds`, `FlavourCountEnergy`, and
`flavourEnergy_bounds` lives in `QOU.Transcendental.Nuclear.IsospinCountLogShapeReal`.)
-/

namespace QOU.Nuclear.IsospinCountLogShape

open QOU.Nuclear.IsospinWeightMultiplicity

/-- **Denominator-free `[CommRing R]` isospin scale**: `2 M = 3 A` and `2 s = NZ` imply
`6 A s² = M · NZ²` with no division. -/
theorem scale_eq_cleared {R : Type*} [CommRing R] (A M s NZ : R)
    (hM : 2 * M = 3 * A) (hs : 2 * s = NZ) :
    6 * A * s ^ 2 = M * NZ ^ 2 := by
  linear_combination -2 * s ^ 2 * hM + M * (2 * s + NZ) * hs

/-- With `2M = 3A` and `2s = NZ` over any commutative ring in which `2`, `3` and `A` are units,
`s²/M = NZ²/(6A)` (division as `Ring.inverse`). -/
theorem scale_eq {K : Type*} [CommRing K] (A M s NZ : K)
    (hM : 2 * M = 3 * A) (hs : 2 * s = NZ) (hA : IsUnit A) (h2 : IsUnit (2 : K))
    (h3 : IsUnit (3 : K)) :
    s ^ 2 * Ring.inverse M = NZ ^ 2 * Ring.inverse (6 * A) := by
  have hMu : IsUnit M := by
    have h : M = Ring.inverse 2 * (3 * A) := by
      rw [← hM, ← mul_assoc, Ring.inverse_mul_cancel _ h2, one_mul]
    rw [h]; exact h2.ringInverse.mul (h3.mul hA)
  have h6A : IsUnit (6 * A) := by
    rw [show (6 : K) * A = 2 * (3 * A) by ring]; exact h2.mul (h3.mul hA)
  have eM := Ring.mul_inverse_cancel _ hMu
  have e6 := Ring.mul_inverse_cancel _ h6A
  have hc := scale_eq_cleared A M s NZ hM hs
  linear_combination (Ring.inverse M * Ring.inverse (6 * A)) * hc +
    (-(s ^ 2 * Ring.inverse M)) * e6 + (NZ ^ 2 * Ring.inverse (6 * A)) * eM

/-- Cast of `IsospinWeightMultiplicity.weight_step` into any `[CommRing R]`. -/
theorem weight_step_cast {R : Type*} [CommRing R] (M s : ℕ) (hs : s < M) :
    ((2 * M).choose (M - (s + 1)) : R) * ((M : R) + s + 1) =
      ((2 * M).choose (M - s) : R) * ((M : R) - s) := by
  have h := congrArg (Nat.cast (R := R)) (weight_step M s hs)
  push_cast [Nat.cast_sub hs.le] at h
  linear_combination h

private lemma ringInverse_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e := Ring.mul_inverse_cancel x hu
  by_contra h
  push Not at h
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx.le h
  linarith

private lemma ringInverse_anti {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a ≤ b) (hua : IsUnit a) (hub : IsUnit b) :
    Ring.inverse b ≤ Ring.inverse a := by
  have hb : 0 < b := lt_of_lt_of_le ha hab
  have hia := ringInverse_pos ha hua
  have hib := ringInverse_pos hb hub
  have h1 : a * Ring.inverse b ≤ b * Ring.inverse b := mul_le_mul_of_nonneg_right hab hib.le
  rw [Ring.mul_inverse_cancel b hub] at h1
  have h2 := mul_le_mul_of_nonneg_left h1 hia.le
  rw [← mul_assoc, Ring.inverse_mul_cancel a hua, one_mul, mul_one] at h2
  exact h2

/-- One step for any multiplicative-to-additive functional `L : K → K` over a strict ordered
commutative ring where `M + s + 1` is a unit. -/
theorem log_like_step {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (L : K → K) (hL_mul : ∀ a b : K, 0 < a → 0 < b → L (a * b) = L a + L b)
    (M s : ℕ) (hs : s < M) (hup : IsUnit ((M : K) + s + 1)) :
    L ((2 * M).choose (M - (s + 1))) =
      L ((2 * M).choose (M - s)) + L (((M : K) - s) * Ring.inverse ((M : K) + s + 1)) := by
  have hR := weight_step_cast (R := K) M s hs
  have hpos : (0 : K) < M + s + 1 := by positivity
  have hinv_pos : 0 < Ring.inverse ((M : K) + s + 1) := ringInverse_pos hpos hup
  have hc : (0 : K) < (2 * M).choose (M - s) := by
    exact_mod_cast Nat.choose_pos (by omega)
  have hMs : (0 : K) < (M : K) - s := by
    have : (s : K) < M := by exact_mod_cast hs
    linarith
  have hmul : ((2 * M).choose (M - (s + 1)) : K) =
      (2 * M).choose (M - s) * (((M : K) - s) * Ring.inverse ((M : K) + s + 1)) := by
    have hmul' := congrArg (· * Ring.inverse ((M : K) + s + 1)) hR
    rw [mul_assoc, Ring.mul_inverse_cancel _ hup, mul_one, mul_assoc] at hmul'
    exact hmul'
  rw [hmul, hL_mul _ _ hc (mul_pos hMs hinv_pos)]

/-- **Ordered-ring two-sided weight bound (`0` `Real.log`):** for any `L : K → K` over a strict
linearly ordered commutative ring `K` (in which positive natural casts are units) that converts
positive products to sums and obeys `1 − Ring.inverse r ≤ L r ≤ r − 1` for unit `r > 0`,
`−s²·(M − s + 1)⁻¹ ≤ L(C(2M, M−s)) − L(C(2M, M)) ≤ −s²·(M + s)⁻¹`. -/
theorem log_like_weight_bounds {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (hNatU : ∀ n : ℕ, 0 < n → IsUnit (n : K))
    (L : K → K) (hL_mul : ∀ a b : K, 0 < a → 0 < b → L (a * b) = L a + L b)
    (hL_sec : ∀ r : K, 0 < r → IsUnit r → 1 - Ring.inverse r ≤ L r ∧ L r ≤ r - 1)
    (M s : ℕ) (hs : s ≤ M) (hM : 0 < M) :
    -((s : K) ^ 2 * Ring.inverse ((M : K) - s + 1)) ≤
        L ((2 * M).choose (M - s)) - L ((2 * M).choose M) ∧
      L ((2 * M).choose (M - s)) - L ((2 * M).choose M) ≤
        -((s : K) ^ 2 * Ring.inverse ((M : K) + s)) := by
  have hU_sub : ∀ k : ℕ, k < M → IsUnit ((M : K) - k) := by
    intro k hk
    have : ((M - k : ℕ) : K) = (M : K) - k := Nat.cast_sub hk.le
    rw [← this]; exact hNatU (M - k) (by omega)
  have hU_add : ∀ k : ℕ, 0 < M + k → IsUnit ((M : K) + k) := by
    intro k hk
    have : ((M + k : ℕ) : K) = (M : K) + k := Nat.cast_add M k
    rw [← this]; exact hNatU (M + k) hk
  have hU_add1 : ∀ k : ℕ, IsUnit ((M : K) + k + 1) := by
    intro k
    have : ((M + k + 1 : ℕ) : K) = (M : K) + k + 1 := by push_cast; ring
    rw [← this]; exact hNatU (M + k + 1) (by omega)
  have hU_sub1 : ∀ k : ℕ, k ≤ M → IsUnit ((M : K) - k + 1) := by
    intro k hk
    have : ((M - k + 1 : ℕ) : K) = (M : K) - k + 1 := by rw [Nat.cast_add, Nat.cast_sub hk, Nat.cast_one]
    rw [← this]; exact hNatU (M - k + 1) (by omega)
  induction s with
  | zero => simp
  | succ s ih =>
    have hs' : s < M := by omega
    obtain ⟨ihl, ihu⟩ := ih hs'.le
    have hu_p : IsUnit ((M : K) + s + 1) := hU_add1 s
    have hu_Ms : IsUnit ((M : K) - s) := hU_sub s hs'
    have hu_p0 : IsUnit ((M : K) + s) := hU_add s (by omega)
    have hu_Ms1 : IsUnit ((M : K) - s + 1) := hU_sub1 s hs'.le
    rw [log_like_step L hL_mul M s hs' hu_p]
    have hMs : (0 : K) < (M : K) - s := by
      have : (s : K) < M := by exact_mod_cast hs'
      linarith
    have hp : (0 : K) < (M : K) + s + 1 := by positivity
    have hp0 : (0 : K) < (M : K) + s := by positivity
    set r := ((M : K) - s) * Ring.inverse ((M : K) + s + 1) with hr
    have hru : IsUnit r := hu_Ms.mul hu_p.ringInverse
    have hrpos : 0 < r := mul_pos hMs (ringInverse_pos hp hu_p)
    obtain ⟨hsec_lo, hsec_hi⟩ := hL_sec r hrpos hru
    have hup : L r ≤ -((2 * (s : K) + 1) * Ring.inverse ((M : K) + s + 1)) := by
      have e : r - 1 = -((2 * (s : K) + 1) * Ring.inverse ((M : K) + s + 1)) := by
        rw [hr]
        linear_combination Ring.mul_inverse_cancel _ hu_p
      linarith
    have hlo : -((2 * (s : K) + 1) * Ring.inverse ((M : K) - s)) ≤ L r := by
      have hrinv : Ring.inverse r = ((M : K) + s + 1) * Ring.inverse ((M : K) - s) := by
        rw [hr]
        refine QOU.Core.RingInverse.inverse_eq_of_mul_eq_one ?_
        have e1 := Ring.mul_inverse_cancel _ hu_p
        have e2 := Ring.mul_inverse_cancel _ hu_Ms
        linear_combination ((M : K) - s) * Ring.inverse ((M : K) - s) * e1 + e2
      have e : 1 - Ring.inverse r = -((2 * (s : K) + 1) * Ring.inverse ((M : K) - s)) := by
        rw [hrinv]
        linear_combination (-1 : K) * Ring.mul_inverse_cancel _ hu_Ms
      linarith
    push_cast
    constructor
    · have h1 : (s : K) ^ 2 * Ring.inverse ((M : K) - s + 1) ≤ (s : K) ^ 2 * Ring.inverse ((M : K) - s) :=
        mul_le_mul_of_nonneg_left (ringInverse_anti hMs (by linarith) hu_Ms hu_Ms1) (sq_nonneg _)
      have e : ((s : K) + 1) ^ 2 * Ring.inverse ((M : K) - ((s : K) + 1) + 1) =
          (s : K) ^ 2 * Ring.inverse ((M : K) - s) + (2 * s + 1) * Ring.inverse ((M : K) - s) := by
        rw [show (M : K) - ((s : K) + 1) + 1 = (M : K) - s by ring]; ring
      rw [e]; linarith
    · have h1 : (s : K) ^ 2 * Ring.inverse ((M : K) + s + 1) ≤ (s : K) ^ 2 * Ring.inverse ((M : K) + s) :=
        mul_le_mul_of_nonneg_left (ringInverse_anti hp0 (by linarith) hu_p0 hu_p) (sq_nonneg _)
      have e : ((s : K) + 1) ^ 2 * Ring.inverse ((M : K) + ((s : K) + 1)) =
          (s : K) ^ 2 * Ring.inverse ((M : K) + s + 1) + (2 * s + 1) * Ring.inverse ((M : K) + s + 1) := by
        rw [show (M : K) + ((s : K) + 1) = (M : K) + s + 1 by ring]; ring
      rw [e]; linarith

end QOU.Nuclear.IsospinCountLogShape
