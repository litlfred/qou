import QOU.MassTheory.PairOddBound

/-!
# Every odd bonded pair fails on `x ≥ 2/3` — Radical-Free `[CommRing R]` Proof

`0` `ℝ`/`ℂ` imports, `0` `Real.sqrt`, `0 sorry`!

In `QOU.Mass.PairOddFails`, the radical-free 2-step difference `e_n := t(2n + 2) - t(2n)` is
strictly negative and antitone for **every `x > 0`**, so `t(2n) ≤ t(0) + n • e_0 ≤ t(0) = χ₁(x)`.
Whenever `2 ≤ 3 * x` in **any strict ordered commutative ring `R`**, `χ₁(x) < 0` directly, so
**every** odd bonded pair `(3,3,2n+1)` fails confinement (`all_odd_fail_ordRing`) for **all**
`x ≥ 2/3` (with no upper bound `x ≤ 3/4` and no square roots!).

Restated with `2 · 3⁻¹` (`Ring.inverse`, `3` a unit) and `q : Kˣ` over any strict ordered
commutative ring `K` (equivalent over a field): `all_odd_fail`, `pair42_all_odd_fail_ordField`,
and `pair42_all_odd_fail_algebraic_window` (for any algebraic root `s19 ≥ 0`, `s19² = 19`).
The `Real.sqrt 19` / `Real.sqrt 3` wrapper lives behind
`QOU/Transcendental/MassTheory/PairOddWindowReal.lean`.
-/

namespace QOU.Mass.PairOddWindow

open QOU.Mass.PairOddFails QOU.Mass.PairCharsTL6 QOU.Mass.BondCubicTL6

/-- The degree-11 polynomial `pNu` from the discriminant of the `ν`-mode, over `[CommRing R]`. -/
def pNu {R : Type*} [CommRing R] (x : R) : R :=
  x ^ 11 + 8 * x ^ 10 + 10 * x ^ 9 - 70 * x ^ 8 - 254 * x ^ 7 - 260 * x ^ 6 + 68 * x ^ 5 +
    192 * x ^ 4 - 112 * x ^ 3 - 188 * x ^ 2 + 32 * x + 64

/-- Over any strict ordered commutative ring `R`, `2 ≤ 3 * x` implies `χ₁(x) < 0`. -/
theorem chi42_1_neg_ordRing {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (h1 : 2 ≤ 3 * x) : chi42_1 x < 0 := by
  have hx : 0 < x := by linarith
  have hx2 : 0 < x ^ 2 := sq_pos_of_pos hx
  have hx3 : 0 < x ^ 3 := pow_pos hx 3
  have hx4 : 0 < x ^ 4 := pow_pos hx 4
  have h3 : 3 * chi42_1 x < 0 := by
    simp only [chi42_1]
    linarith
  nlinarith

/-- `2 · 3⁻¹ ≤ x` (with `3` a unit) gives `2 ≤ 3 * x` in a strict ordered commutative ring. -/
theorem two_le_three_mul_of_inverse {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (h3 : IsUnit (3 : K)) {x : K} (h1 : 2 * Ring.inverse 3 ≤ x) :
    2 ≤ 3 * x := by
  have e : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel _ h3
  nlinarith

/-- Over any strict ordered commutative ring `K` with `3` a unit, `2 · 3⁻¹ ≤ x` implies
`χ₁(x) < 0` (over a field: `2 / 3 ≤ x`). -/
theorem chi42_1_neg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (h3 : IsUnit (3 : K)) {x : K} (h1 : 2 * Ring.inverse 3 ≤ x) : chi42_1 x < 0 :=
  chi42_1_neg_ordRing (two_le_three_mul_of_inverse h3 h1)

/-- **Every odd pair fails for `2 ≤ 3 * x` over any strict ordered commutative ring `R`
(`0` division, `0` square roots, `0` upper bound on `x`):** -/
theorem all_odd_fail_ordRing {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (h1 : 2 ≤ 3 * x) {t : ℕ → R} (ht : BondRec x t)
    (h1t : t 0 = chi42_1 x) (h2t : t 1 = chi42_2 x) (h3t : t 2 = chi42_3 x)
    {k : ℕ} (he : Even k) : t k < 0 := by
  have hx : 0 < x := by linarith
  have he0 : evenStep t 0 < 0 := by
    unfold evenStep; rw [h3t, h1t]; exact pair42_evenStep_zero_neg hx
  have he1 : evenStep t 1 ≤ evenStep t 0 :=
    (pair42_evenStep_one_lt_zero hx ht h1t h2t h3t).le
  obtain ⟨n, rfl⟩ := he
  have h2n : n + n = 2 * n := (two_mul n).symm
  rw [h2n]
  have hlin := even_le_add_nsmul hx ht he0.le he1 n
  have hn_nonpos : n • evenStep t 0 ≤ 0 := nsmul_nonpos he0.le n
  have h0neg : t 0 < 0 := h1t ▸ chi42_1_neg_ordRing h1
  linarith

/-- Every odd pair fails on `[2 · 3⁻¹, 3 · 4⁻¹]` over any strict ordered commutative ring `K`
with `3` a unit (over a field: `[2/3, 3/4]`). -/
theorem all_odd_fail {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (h3 : IsUnit (3 : K)) {x : K} (h1 : 2 * Ring.inverse 3 ≤ x) (_h2 : x ≤ 3 * Ring.inverse 4)
    {t : ℕ → K} (ht : BondRec x t)
    (h1t : t 0 = chi42_1 x) (h2t : t 1 = chi42_2 x) (h3t : t 2 = chi42_3 x)
    {k : ℕ} (he : Even k) : t k < 0 :=
  all_odd_fail_ordRing (two_le_three_mul_of_inverse h3 h1) ht h1t h2t h3t he

/-- Over any strict ordered commutative ring `K`, for a unit `q` with `1 < q` and
`2 ≤ 3 (q - q⁻¹)²`, every odd pair `m = k + 1` (`Even k`) has `tr(P · B^{k+1}) < 0` on `(4,2)`. -/
theorem pair42_all_odd_fail_ordRing {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (q : Kˣ) (hlo : 2 ≤ 3 * ((q : K) - ↑q⁻¹) ^ 2) {k : ℕ} (he : Even k) :
    Matrix.trace (pairPrefix (q : K) ↑q⁻¹ * bondS6D2 (q : K) ↑q⁻¹ ^ (k + 1)) < 0 := by
  have hqq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hc : QOU.Mass.BondRecurrence.BondCubic (((q : K) - ↑q⁻¹) ^ 2)
      (bondS6D2 (q : K) ↑q⁻¹) :=
    bondS6D2_cubic (q : K) ↑q⁻¹ hqq
  have ht := bondRec_of_cubic hc (Matrix.traceLinearMap (Fin 9) K K) (pairPrefix (q : K) ↑q⁻¹)
  have h := all_odd_fail_ordRing (x := ((q : K) - ↑q⁻¹) ^ 2) hlo ht
    (by simpa only [Matrix.traceLinearMap_apply, zero_add] using
      pair42_trace_one (q : K) ↑q⁻¹ hqq)
    (by simpa only [Matrix.traceLinearMap_apply] using pair42_trace_two (q : K) ↑q⁻¹ hqq)
    (by simpa only [Matrix.traceLinearMap_apply] using pair42_trace_three (q : K) ↑q⁻¹ hqq) he
  simpa only [Matrix.traceLinearMap_apply] using h

/-- Over any strict ordered commutative ring `K` with `3` a unit, for a unit `q` with
`2 · 3⁻¹ ≤ (q - q⁻¹)²` (over a field: `2/3 ≤ (q - q⁻¹)²`), every odd pair `m = k + 1`
(`Even k`) has `tr(P · B^{k+1}) < 0` on `(4,2)`. -/
theorem pair42_all_odd_fail_ordField {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (h3 : IsUnit (3 : K)) (q : Kˣ)
    (hlo : 2 * Ring.inverse 3 ≤ ((q : K) - ↑q⁻¹) ^ 2) {k : ℕ} (he : Even k) :
    Matrix.trace (pairPrefix (q : K) ↑q⁻¹ * bondS6D2 (q : K) ↑q⁻¹ ^ (k + 1)) < 0 :=
  pair42_all_odd_fail_ordRing q (two_le_three_mul_of_inverse h3 hlo) he

/-- Algebraic pair-edge window version (`s19 ≥ 0`, `s19² = 19` implies `2/3 < (s19 - 3)/2`),
over any strict ordered commutative ring with `2` a unit. -/
theorem pair42_all_odd_fail_algebraic_window {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (h2 : IsUnit (2 : K)) (q : Kˣ) (s19 : K) (hs0 : 0 ≤ s19)
    (hs19 : s19 ^ 2 = 19) (hlo : (s19 - 3) * Ring.inverse 2 ≤ ((q : K) - ↑q⁻¹) ^ 2)
    {k : ℕ} (he : Even k) :
    Matrix.trace (pairPrefix (q : K) ↑q⁻¹ * bondS6D2 (q : K) ↑q⁻¹ ^ (k + 1)) < 0 := by
  have hs_bound : (87 : K) ≤ 20 * s19 := by
    by_contra hlt
    push_neg at hlt
    nlinarith [sq_nonneg s19]
  have e : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have hi : (0 : K) < Ring.inverse 2 := by
    by_contra h; push_neg at h; nlinarith
  refine pair42_all_odd_fail_ordRing q ?_ he
  nlinarith [mul_le_mul_of_nonneg_left hlo (by norm_num : (0 : K) ≤ 6)]

end QOU.Mass.PairOddWindow
