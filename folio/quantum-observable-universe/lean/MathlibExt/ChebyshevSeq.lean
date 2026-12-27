/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Linarith.Lemmas
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-!
# The Chebyshev sequence over an ordered commutative ring

`chebU s n = U_{n-1}(s/2)`: `u₀ = 0`, `u₁ = 1`, `u_{n+2} = s u_{n+1} − u_n`. Over a strictly ordered
commutative ring, for `2 ≤ s` the sequence is nonnegative and nondecreasing (`chebU_nonneg_mono`), and
it is monotone in the parameter `s` (`chebU_mono_param`). For a unit `q > 0` with inverse `qi`,
`q + qi ≥ 2` and `q ↦ q + qi` is nondecreasing on `q ≥ 1`; no field and no division is used.
-/

set_option autoImplicit false

namespace MathlibExt.ChebyshevSeq

/-- The Chebyshev sequence `U_{n-1}(s/2)`. -/
def chebU {K : Type*} [CommRing K] (s : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | (n + 2) => s * chebU s (n + 1) - chebU s n

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- For `s ≥ 2` the Chebyshev sequence is nonnegative and nondecreasing. -/
theorem chebU_nonneg_mono {s : K} (hs : 2 ≤ s) :
    ∀ n, 0 ≤ chebU s n ∧ chebU s n ≤ chebU s (n + 1) := by
  intro n
  induction n with
  | zero => simp [chebU]
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨le_trans h0 h1, ?_⟩
    show chebU s (n + 1) ≤ s * chebU s (n + 1) - chebU s n
    have hu : 0 ≤ chebU s (n + 1) := le_trans h0 h1
    nlinarith [mul_nonneg (sub_nonneg.mpr hs) hu]

/-- For `2 ≤ s ≤ t`, `U(t) − U(s)` is nonnegative and nondecreasing in `n`. -/
theorem chebU_mono_param {s t : K} (hs : 2 ≤ s) (hst : s ≤ t) :
    ∀ n, 0 ≤ chebU t n - chebU s n ∧
      chebU t n - chebU s n ≤ chebU t (n + 1) - chebU s (n + 1) := by
  intro n
  induction n with
  | zero => simp [chebU]
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨le_trans h0 h1, ?_⟩
    show chebU t (n + 1) - chebU s (n + 1) ≤
      (t * chebU t (n + 1) - chebU t n) - (s * chebU s (n + 1) - chebU s n)
    have hu : 0 ≤ chebU s (n + 1) := (chebU_nonneg_mono hs (n + 1)).1
    have hw : 0 ≤ chebU t (n + 1) - chebU s (n + 1) := le_trans h0 h1
    have ht2 : 0 ≤ t - 2 := by linarith
    nlinarith [mul_nonneg ht2 hw, mul_nonneg (sub_nonneg.mpr hst) hu]

/-- `q + q⁻¹ ≥ 2` for a positive unit `q` with inverse `qi`. -/
theorem two_le_add_inv {q qi : K} (h : q * qi = 1) (hq : 0 < q) : 2 ≤ q + qi := by
  have hi : 0 < qi := by
    by_contra hn
    push_neg at hn
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hq.le hn]
  nlinarith [mul_nonneg (sq_nonneg (q - 1)) hi.le]

/-- `q ↦ q + q⁻¹` is nondecreasing on `q ≥ 1`. -/
theorem add_inv_mono {q qi p pi : K} (hqi : q * qi = 1) (hpi : p * pi = 1) (hq : 1 ≤ q)
    (hqp : q ≤ p) : q + qi ≤ p + pi := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  have hp0 : 0 < p := lt_of_lt_of_le hq0 hqp
  have hqi0 : 0 < qi := by
    by_contra hn; push_neg at hn; nlinarith [mul_nonpos_of_nonneg_of_nonpos hq0.le hn]
  have hpi0 : 0 < pi := by
    by_contra hn; push_neg at hn; nlinarith [mul_nonpos_of_nonneg_of_nonpos hp0.le hn]
  -- (p − q)(1 − qi pi) ≥ 0 and qi − pi = (p − q) qi pi
  have hd : qi - pi = (p - q) * (qi * pi) := by linear_combination pi * hqi - qi * hpi
  have hle : qi * pi ≤ 1 := by nlinarith [mul_le_mul_of_nonneg_left hqp hqi0.le]
  nlinarith [mul_nonneg (sub_nonneg.mpr hqp) (sub_nonneg.mpr hle)]

/-- `q − q⁻¹ ≠ 0` for `q > 1`. -/
theorem sub_inv_ne_zero {q qi : K} (h : q * qi = 1) (hq : 1 < q) : q - qi ≠ 0 := by
  intro h0
  have : qi = q := by linarith
  subst this
  nlinarith

end MathlibExt.ChebyshevSeq
