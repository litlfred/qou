import Mathlib.Tactic
import QOU.Core.RingInverse

/-!
# The fibre-tower tail bound: the ordered-ring half

Ordered-ring half of `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryFibreTowerBound`
(per-theorem strangler, shard S1-nuclear). Same namespace, so every old name still resolves.

A tower `Σ_k h^{k+1} a_k` with `|a_k| ≤ C` and `0 ≤ h < 1` moves its quantity by at most
`C·h/(1−h)` at every truncation order; read backwards, reaching a target needs
`C ≥ (target − base)(1−h)/h`; and a bounded tower whose whole tail falls short of the gap never
reaches the target. Everything is over an ordered commutative ring `K`, with `1/(1−h)` read as
`Ring.inverse (1 − h)` and its existence (`IsUnit`) a hypothesis; over a field those are
automatic and the statements are the old ones. No limit is taken: the bound is uniform in `n`.
-/

namespace QOU.Hecke.BondCutSymmetryFibreTowerBound

open QOU.Core.RingInverse

section Tail

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The partial geometric sum, in the form that needs no division. -/
theorem geom_partial_eq (h : K) (n : ℕ) :
    (1 - h) * ∑ k ∈ Finset.range n, h ^ k = 1 - h ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Finset.sum_range_succ, mul_add, ih, pow_succ]
      ring

/-- Every partial geometric sum is below the full one. -/
theorem geom_partial_le {h : K} (h0 : 0 ≤ h) (h1 : h < 1) (hu : IsUnit (1 - h)) (n : ℕ) :
    ∑ k ∈ Finset.range n, h ^ k ≤ Ring.inverse (1 - h) := by
  have hpos : (0 : K) < 1 - h := by linarith
  have hinv : 0 < Ring.inverse (1 - h) := inverse_pos_of_pos hpos hu
  have hn : (0 : K) ≤ h ^ n := pow_nonneg h0 n
  have heq := geom_partial_eq h n
  have e := Ring.inverse_mul_cancel (1 - h) hu
  calc ∑ k ∈ Finset.range n, h ^ k
      = Ring.inverse (1 - h) * ((1 - h) * ∑ k ∈ Finset.range n, h ^ k) := by
        rw [← mul_assoc, e, one_mul]
    _ = Ring.inverse (1 - h) * (1 - h ^ n) := by rw [heq]
    _ ≤ Ring.inverse (1 - h) * 1 := mul_le_mul_of_nonneg_left (by linarith) hinv.le
    _ = Ring.inverse (1 - h) := mul_one _

/-- The same sum read backwards: `∑_{j<k} θ^{k−j} ≤ θ/(1−θ)`. -/
theorem sum_pow_sub_le {θ : K} (h0 : 0 ≤ θ) (h1 : θ < 1) (hu : IsUnit (1 - θ)) (k : ℕ) :
    ∑ j ∈ Finset.range k, θ ^ (k - j) ≤ θ * Ring.inverse (1 - θ) := by
  have e : ∑ j ∈ Finset.range k, θ ^ (k - j) = θ * ∑ i ∈ Finset.range k, θ ^ i := by
    rw [Finset.mul_sum, ← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun j hj => ?_
    have := Finset.mem_range.1 hj
    rw [← pow_succ']; congr 1; omega
  rw [e]
  exact mul_le_mul_of_nonneg_left (geom_partial_le h0 h1 hu k) h0

/-- **A tower with bounded coefficients moves its quantity by at most
`C·h/(1-h)`, at every truncation order.** The bound is uniform in `n`, so no truncation
choice evades it and no convergence question arises. -/
theorem tower_partial_abs_le {h C : K} (h0 : 0 ≤ h) (h1 : h < 1) (hu : IsUnit (1 - h))
    {a : ℕ → K} (ha : ∀ k, |a k| ≤ C) (n : ℕ) :
    |∑ k ∈ Finset.range n, h ^ (k + 1) * a k| ≤ C * h * Ring.inverse (1 - h) := by
  have hC : 0 ≤ C := le_trans (abs_nonneg (a 0)) (ha 0)
  calc |∑ k ∈ Finset.range n, h ^ (k + 1) * a k|
      ≤ ∑ k ∈ Finset.range n, |h ^ (k + 1) * a k| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ k ∈ Finset.range n, h ^ (k + 1) * C := by
        refine Finset.sum_le_sum ?_
        intro k _
        rw [abs_mul, abs_of_nonneg (pow_nonneg h0 (k + 1))]
        exact mul_le_mul_of_nonneg_left (ha k) (pow_nonneg h0 (k + 1))
    _ = C * h * ∑ k ∈ Finset.range n, h ^ k := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl ?_
        intro k _
        rw [pow_succ]
        ring
    _ ≤ C * h * Ring.inverse (1 - h) :=
        mul_le_mul_of_nonneg_left (geom_partial_le h0 h1 hu n) (mul_nonneg hC h0)

/-- **The bound that applies to a GEOMETRIC tower.** If the coefficients grow no faster than
`r^{-k}` — `|a k|·r^{k+1} ≤ C`, a radius-of-convergence statement — then the tail is bounded by
the same geometric expression in `h/r`: `tower_partial_abs_le` applied to `a k · r^{k+1}` at
expansion parameter `h/r`. -/
theorem tower_geometric_abs_le {h r C : K} (h0 : 0 ≤ h) (hr : 0 < r) (hru : IsUnit r)
    (hlt : h < r) (hu : IsUnit (1 - h * Ring.inverse r))
    {a : ℕ → K} (ha : ∀ k, |a k * r ^ (k + 1)| ≤ C) (n : ℕ) :
    |∑ k ∈ Finset.range n, h ^ (k + 1) * a k|
      ≤ C * (h * Ring.inverse r) * Ring.inverse (1 - h * Ring.inverse r) := by
  have e := Ring.inverse_mul_cancel r hru
  have hri : 0 < Ring.inverse r := inverse_pos_of_pos hr hru
  have hrw : ∀ k : ℕ, h ^ (k + 1) * a k
      = (h * Ring.inverse r) ^ (k + 1) * (a k * r ^ (k + 1)) := by
    intro k
    have : (h * Ring.inverse r) ^ (k + 1) * (a k * r ^ (k + 1))
        = h ^ (k + 1) * a k * (Ring.inverse r * r) ^ (k + 1) := by ring
    rw [this, e, one_pow, mul_one]
  have hsum : ∑ k ∈ Finset.range n, h ^ (k + 1) * a k
      = ∑ k ∈ Finset.range n, (h * Ring.inverse r) ^ (k + 1) * (a k * r ^ (k + 1)) :=
    Finset.sum_congr rfl fun k _ => hrw k
  have hlt1 : h * Ring.inverse r < 1 := by
    have := mul_lt_mul_of_pos_right hlt hri
    rwa [mul_comm r, e] at this
  rw [hsum]
  exact tower_partial_abs_le (mul_nonneg h0 hri.le) hlt1 hu ha n

/-- **Read backwards: the coefficient a tower would need.** If the whole tower is to carry the
quantity from `base` to `target`, its coefficient bound is at least
`(target - base)·(1-h)/h`. -/
theorem tower_coefficient_lower_bound {h C base target : K}
    (h0 : 0 < h) (h1 : h < 1) (hhu : IsUnit h) (hu : IsUnit (1 - h))
    (hreach : target - base ≤ C * h * Ring.inverse (1 - h)) :
    (target - base) * (1 - h) * Ring.inverse h ≤ C := by
  have hpos : (0 : K) < 1 - h := by linarith
  have hfac : (0 : K) ≤ (1 - h) * Ring.inverse h :=
    mul_nonneg hpos.le (inverse_pos_of_pos h0 hhu).le
  have e1 := Ring.inverse_mul_cancel h hhu
  have e2 := Ring.inverse_mul_cancel (1 - h) hu
  have hid : C * h * Ring.inverse (1 - h) * ((1 - h) * Ring.inverse h) = C := by
    linear_combination (C * h * Ring.inverse h) * e2 + C * e1
  calc (target - base) * (1 - h) * Ring.inverse h
      = (target - base) * ((1 - h) * Ring.inverse h) := by ring
    _ ≤ C * h * Ring.inverse (1 - h) * ((1 - h) * Ring.inverse h) :=
        mul_le_mul_of_nonneg_right hreach hfac
    _ = C := hid

/-- **The exclusion, assembled: a bounded tower stays strictly below the target, at every
truncation order.** Given that the whole tail `C·h/(1-h)` falls short of the gap
`target - base`, no partial resummation reaches the target — for every coefficient sequence
within the bound, every sign pattern, and every `n`. -/
theorem bounded_tower_lt_target {h C base target : K}
    (h0 : 0 ≤ h) (h1 : h < 1) (hu : IsUnit (1 - h)) {a : ℕ → K} (ha : ∀ k, |a k| ≤ C)
    (hshort : C * h * Ring.inverse (1 - h) < target - base) (n : ℕ) :
    base + ∑ k ∈ Finset.range n, h ^ (k + 1) * a k < target := by
  have hle := le_of_abs_le (tower_partial_abs_le h0 h1 hu ha n)
  linarith

end Tail

end QOU.Hecke.BondCutSymmetryFibreTowerBound
