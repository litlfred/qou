import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination

/-!
# The three channels differ by growth class, and only the massless one is quadratic

Adding a bond multiplies the Markov trace by `b < 1`, so the framework's native
falloff is discrete exponential `b^{d(i,j)}` in graph distance `d(i,j)`. That
puts the three nuclear channels on one axis — the per-step attenuation `b` (or
its additive rate `L = -log b`):

| channel | mediator | `b` / rate `μ` | pair sum over `n` sites |
|---|---|---|---|
| weak | W/Z, ~80 GeV | `b < 1` (`μ ~ 407 fm⁻¹`) | `O(n)` |
| strong | π, ~140 MeV | `b < 1` (`μ ~ 0.707 fm⁻¹`) | `O(n)` |
| EM | photon, **massless** | `b = 1` (`μ = 0`) | `Θ(n²)` |

`massless_pair_sum` and `no_linear_bound_on_pairs` express the growth-class
dichotomy over any linearly ordered field `K`: at unit bond factor `b = 1` every
pair contributes `1` and the sum is `n(n-1)/2`, which no constant multiple of
`n` bounds.

## Two convergence criteria on shell graphs

The per-site sum over shells `S_k` at graph distance `k` is `Σ_k |S_k| · b^k`:
* **Tree-like (worst case for bounded degree `d`):** `|S_k| ≤ d(d-1)^{k-1}`, so
  the partial sums are uniformly bounded whenever `(d-1)·b < 1`
  (`geometric_partial_sum_le`, `tree_threshold_mul_iff`, `tree_threshold_iff`).
* **Polynomial shell growth in ℝ³:** `|S_k| ~ c k²`, converging for every `0 ≤ b < 1`.

## Rate-sum constraint

Given `b_pp · b_nn = 1 / t²` (`t = [2]_q`), any additive logarithmic rate map `L`
on positive elements satisfies `-L(b_pp) + -L(b_nn) = 2 · L(t)` (`rate_sum_pinned`).
The archimedean `Real.exp` / `Real.log` instantiations live in
`QOU/Transcendental/HeckeTemperleyLieb/ChannelRangeGrowthClassReal.lean`.

-- Ref: [leitner2026] folio/quantum-observable-universe
-/

namespace QOU.Hecke.ChannelRangeGrowthClass

open Finset

/-- A geometric shell sum over any linearly ordered field is bounded independently
of how many shells are taken whenever `0 ≤ x < 1`. -/
theorem geometric_partial_sum_le {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {c x : K} (hc : 0 ≤ c) (hx0 : 0 ≤ x) (hx1 : x < 1) (N : ℕ) :
    ∑ k ∈ Finset.range N, c * x ^ k ≤ c / (1 - x) := by
  have hpos : (0 : K) < 1 - x := sub_pos.mpr hx1
  have hgeom : ∑ k ∈ Finset.range N, x ^ k ≤ 1 / (1 - x) := by
    rw [le_div_iff₀ hpos]
    have hgs := geom_sum_mul x N
    have hpow : (0 : K) ≤ x ^ N := pow_nonneg hx0 N
    linarith
  calc ∑ k ∈ Finset.range N, c * x ^ k
      = c * ∑ k ∈ Finset.range N, x ^ k := by rw [Finset.mul_sum]
    _ ≤ c * (1 / (1 - x)) := mul_le_mul_of_nonneg_left hgeom hc
    _ = c / (1 - x) := by ring

/-- Multiplicative form of the tree threshold: for `1 < d` and `0 < b`,
`(d - 1) * b < 1 ↔ d - 1 < b⁻¹`. -/
theorem tree_threshold_mul_iff {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {d b : K} (_hd : 1 < d) (hb : 0 < b) :
    (d - 1) * b < 1 ↔ d - 1 < b⁻¹ := by
  rw [← one_div, lt_div_iff₀ hb]

/-- Additive logarithmic form of the tree criterion over any ordered commutative ring equipped
with an order-reflecting additive logarithm `L : K → K` on `(0, ∞)`. -/
theorem tree_threshold_iff {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (L : K → K) (b : K) {d μ : K} (hd : 1 < d) (hb : 0 < b)
    (hL_mul : ∀ x y : K, 0 < x → 0 < y → L (x * y) = L x + L y)
    (hL_neg_iff : ∀ x : K, 0 < x → (L x < 0 ↔ x < 1))
    (hb_rate : L b = -μ) :
    (d - 1) * b < 1 ↔ L (d - 1) < μ := by
  have hd1 : 0 < d - 1 := sub_pos.mpr hd
  have hpos : 0 < (d - 1) * b := mul_pos hd1 hb
  rw [← hL_neg_iff ((d - 1) * b) hpos, hL_mul (d - 1) b hd1 hb, hb_rate]
  constructor <;> intro h <;> linarith

/-- At unit bond attenuation `b = 1` (zero decay), every pair at distance `k`
contributes with weight `1^k = 1`, giving `n(n - 1)/2`. -/
theorem massless_pair_sum {K : Type*} [Field K] (n k : ℕ) :
    (n * (n - 1) : K) / 2 * (1 : K) ^ k = (n * (n - 1) : K) / 2 := by
  simp

/-- Quadratic pair growth exceeds every linear bound over any linearly ordered field. -/
theorem no_linear_bound_on_pairs {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (C : K) :
    ∃ n : K, 2 < n ∧ C * n < n * (n - 1) / 2 := by
  refine ⟨max 3 (2 * C + 2), ?_, ?_⟩
  · have h3 : (3 : K) ≤ max 3 (2 * C + 2) := le_max_left _ _
    linarith
  · have h3 : (3 : K) ≤ max 3 (2 * C + 2) := le_max_left _ _
    have hC : 2 * C + 2 ≤ max 3 (2 * C + 2) := le_max_right _ _
    have hpos : (0 : K) < max 3 (2 * C + 2) := by linarith
    rw [lt_div_iff₀ (by norm_num : (0 : K) < 2)]
    nlinarith

/-- Multiplicative pinning of the inverse p-p and n-n bond weights:
`b_pp · b_nn = 1 / t²` implies `b_pp⁻¹ · b_nn⁻¹ = t²`. -/
theorem inv_bond_product_pinned {K : Type*} [Field K] {bpp bnn t : K}
    (hpp : bpp ≠ 0) (hnn : bnn ≠ 0) (ht : t ≠ 0) (h : bpp * bnn = 1 / t ^ 2) :
    bpp⁻¹ * bnn⁻¹ = t ^ 2 := by
  have hpp' := mul_inv_cancel₀ hpp
  have hnn' := mul_inv_cancel₀ hnn
  have ht' := mul_inv_cancel₀ (pow_ne_zero 2 ht)
  rw [one_div] at h
  linear_combination (-(bpp⁻¹ * bnn⁻¹)) * ht' - (bpp⁻¹ * bnn⁻¹ * t ^ 2) * h
    + (t ^ 2 * bpp⁻¹ * bpp) * hnn' + t ^ 2 * hpp'

/-- Additive rate-sum pinning over any ordered field and additive logarithm `L : K → R`
on `(0, ∞)`: if `b_pp · b_nn = 1 / t²`, then `-L(b_pp) + -L(b_nn) = 2 · L(t)`. -/
theorem rate_sum_pinned {K R : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [Ring R] (L : K → R)
    (hL1 : L 1 = 0)
    (hL_mul : ∀ x y : K, 0 < x → 0 < y → L (x * y) = L x + L y)
    {bpp bnn t : K} (hpp : 0 < bpp) (hnn : 0 < bnn) (ht : 0 < t)
    (h : bpp * bnn = 1 / t ^ 2) :
    -L bpp + -L bnn = 2 * L t := by
  have ht2 : 0 < t ^ 2 := pow_pos ht 2
  have hprod_pos : 0 < bpp * bnn := mul_pos hpp hnn
  have h1 : (bpp * bnn) * t ^ 2 = 1 := by
    rw [h, one_div, inv_mul_cancel₀ (ne_of_gt ht2)]
  have hsum1 : L (bpp * bnn) + L (t ^ 2) = 0 := by
    rw [← hL_mul (bpp * bnn) (t ^ 2) hprod_pos ht2, h1, hL1]
  have hsum_b : L (bpp * bnn) = L bpp + L bnn := hL_mul bpp bnn hpp hnn
  have hsum_t : L (t ^ 2) = L t + L t := by
    rw [sq]
    exact hL_mul t t ht ht
  rw [hsum_b, hsum_t] at hsum1
  have htwo : (2 : R) * L t = L t + L t := two_mul (L t)
  rw [htwo]
  calc -L bpp + -L bnn = -(L bpp + L bnn) := by abel
    _ = L t + L t := by rw [eq_neg_of_add_eq_zero_left hsum1, neg_neg]

end QOU.Hecke.ChannelRangeGrowthClass
