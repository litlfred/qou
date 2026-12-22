import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Algebra of the Bethe-log tail bound

Two ring-level facts behind the proved tail bound for the 1S Bethe-log series
`ln k₀(1S) = 2 + 4 ln 2 + Σ_k (2/k − I_k)` (findings doc, "A proved tail bound for the 1S series").

* `bethe_tail_division`: the exact polynomial division of Lemma 1. Clearing the denominator
  `(k+1) w + k − 1`, the numerator `k (1+w)((k+1) w² − k + 1) − 2 w (1 − w)` is that denominator
  times `k w² + 2 w − k`, so the difference of the two integrands is a polynomial.
* `geom_cut_identity` and `geom_cut_bracket`: the geometric cut of Lemma 2, division-free.
  `1 = (1 − x) Σ_{j<L} x^j + x^L`, and for `0 ≤ ρ ≤ 1`, `0 ≤ s ≤ 1` the cut-off part obeys
  `0 ≤ (ρ s)^L` and `(ρ s)^L (1 − ρ) ≤ ρ^L s^L (1 − ρ s)`, i.e. the remainder
  `(ρ s)^L / (1 − ρ s)` lies between `0` and `ρ^L s^L / (1 − ρ)`.
* `tk_integrand`, `cut_gen`, `denom_cut`: the pointwise identities that the integral lemmas in
  `QOU.Transcendental.Observations.BetheLogTail` integrate (any ordered field, or any field).
-/

namespace QOU.Core.BetheLogTail

/-- Lemma 1, exact division (any commutative ring). -/
theorem bethe_tail_division {R : Type*} [CommRing R] (k w : R) :
    k * (1 + w) * ((k + 1) * w ^ 2 - k + 1) - 2 * w * (1 - w)
      = (k * w ^ 2 + 2 * w - k) * ((k + 1) * w + k - 1) := by
  ring

/-- Lemma 2, the geometric cut (any commutative ring). -/
theorem geom_cut_identity {R : Type*} [CommRing R] (x : R) (L : ℕ) :
    (1 - x) * (∑ j ∈ Finset.range L, x ^ j) + x ^ L = 1 := by
  have h := mul_neg_geom_sum x L
  linear_combination h

/-- Lemma 2, the remainder bracket, division-free (any ordered commutative ring). -/
theorem geom_cut_bracket {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (ρ s : R) (L : ℕ) (hρ0 : 0 ≤ ρ) (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    0 ≤ (ρ * s) ^ L ∧ (ρ * s) ^ L * (1 - ρ) ≤ ρ ^ L * s ^ L * (1 - ρ * s) := by
  refine ⟨pow_nonneg (mul_nonneg hρ0 hs0) L, ?_⟩
  rw [mul_pow]
  have hp : 0 ≤ ρ ^ L * s ^ L := mul_nonneg (pow_nonneg hρ0 L) (pow_nonneg hs0 L)
  have h : 1 - ρ ≤ 1 - ρ * s := by nlinarith
  exact mul_le_mul_of_nonneg_left h hp

/-- Pointwise form of Lemma 1. -/
theorem tk_integrand {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] (n : ℕ) {w : F} (hw : 0 ≤ w) :
    ((n : F) + 2) * (w ^ (2 * n + 1) * (1 + w) ^ 3 * (w ^ 2 - ((n : F) + 1) / ((n : F) + 3))
        / (w + ((n : F) + 1) / ((n : F) + 3)))
      = 2 * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) / (((n : F) + 1) + ((n : F) + 3) * w))
        + (((n : F) + 2) * w ^ (2 * n + 5) + (2 * (n : F) + 6) * w ^ (2 * n + 4)
            + 4 * w ^ (2 * n + 3) + (-2 * (n : F) - 2) * w ^ (2 * n + 2)
            - ((n : F) + 2) * w ^ (2 * n + 1)) := by
  have hn : (0:F) ≤ n := Nat.cast_nonneg n
  have h3 : (n : F) + 3 ≠ 0 := by positivity
  have hd : ((n : F) + 1) + ((n : F) + 3) * w ≠ 0 := by positivity
  have hd' : w + ((n : F) + 1) / ((n : F) + 3) ≠ 0 := by
    have : 0 < ((n : F) + 1) / ((n : F) + 3) := div_pos (by positivity) (by positivity)
    exact ne_of_gt (by linarith)
  have key : w + ((n : F) + 1) / ((n : F) + 3) = (((n : F) + 1) + ((n : F) + 3) * w) / ((n : F) + 3) := by
    field_simp; ring
  rw [key]
  field_simp
  ring

/-- Geometric cut over any field: if `D = K (1 − ρ s)` with `D, K ≠ 0`, then
`s / D = (1/K) Σ_{j<L} ρ^j s^{j+1} + (ρ s)^L s / D`. -/
theorem cut_gen {F : Type*} [Field F] (ρ s D K : F) (L : ℕ) (hD : D ≠ 0) (hK : K ≠ 0)
    (hDK : D = K * (1 - ρ * s)) :
    s / D = (1 / K) * (∑ j ∈ Finset.range L, ρ ^ j * s ^ (j + 1)) + (ρ * s) ^ L * s / D := by
  have h1 : 1 - ρ * s ≠ 0 := by
    intro h; apply hD; rw [hDK, h, mul_zero]
  have hsum : ∑ j ∈ Finset.range L, ρ ^ j * s ^ (j + 1)
      = s * ∑ j ∈ Finset.range L, (ρ * s) ^ j := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; rw [mul_pow]; ring
  have hg := mul_neg_geom_sum (ρ * s) L
  rw [hsum, hDK]
  generalize ρ * s = x at hg h1 ⊢
  generalize (∑ i ∈ Finset.range L, x ^ i) = S at hg ⊢
  field_simp
  linear_combination (-s) * hg

/-- The denominator of `tk_exact` in cut form: with `k = n + 2` and `ρ = (k+1)/(2k)`,
`(k−1) + (k+1) w = 2k (1 − ρ (1 − w))`. -/
theorem denom_cut {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] (n : ℕ) (w : F) :
    ((n : F) + 1) + ((n : F) + 3) * w
      = (2 * ((n : F) + 2)) * (1 - (((n : F) + 3) / (2 * ((n : F) + 2))) * (1 - w)) := by
  have hk : (2 * ((n : F) + 2)) ≠ 0 := by positivity
  field_simp; ring

end QOU.Core.BetheLogTail
