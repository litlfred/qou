import QOU.QBeta.QDifferenceLadder

/-!
# What the first ladder coefficients say about the recursion

The ladder `∏_{k ≥ 2} (1 + c_k ξ^k)` has the Taylor coefficients `1, 0, c₂, c₃, c₄` up to order four,
with `c₂ = -1`. Suppose that the ladder is a finite sum of `q`-exponentials with the rates `r_i`, so
that the numbers `N_k = n 1 ⋯ n k · c_k` satisfy the recursion of `QDifferenceLadder`. Over any
commutative ring:

* one rate is not enough (`depth_one_excluded`);
* two rates satisfy `r₁ r₂ = n₁ n₂` and `r₁ + r₂ = -n₃ c₃`, and then
  `n₃ n₄ c₄ = n₁ n₂ - n₃² c₃²` (`two_modes`);
* for `n k = 1 - q^k` two rates cannot both change sign under `q ↦ q⁻¹` (`two_odd_modes_excluded`);
* the coefficients are not those of a Hahn–Exton `q`-Bessel function (`qbessel_excluded`).

These statements replace, for the corrected recursion, the constraints on the recursion of the
`c_k` themselves in `QOU.BraidsAndKnots.QBetaCKRecursionKernelConstraints`.

## References
- [leitner2026] conj:q-beta-c-k-recursion-from-habiro-q-difference
-/

set_option autoImplicit false

open Finset

namespace QOU.QBeta.LadderKernelConstraints

open QOU.QBeta.QDifferenceLadder

variable {R : Type*} [CommRing R]

/-- **One rate is not enough.** If `N_k = w r^k` with `c₁ = 0` and `c₂ = -1`, then
`n₁ n₂ = 0`. -/
-- Ref: [leitner2026] prop:ladder-kernel-constraints
theorem depth_one_excluded {n c : ℕ → R} {w r : R} (h1 : c 1 = 0) (h2 : c 2 = -1)
    (hN : ∀ k, (∏ m ∈ range k, n (m + 1)) * c k = w * r ^ k) : n 1 * n 2 = 0 := by
  have e1 := hN 1
  have e2 := hN 2
  simp only [prod_range_succ, prod_range_zero, h1, h2, zero_add, one_mul, mul_zero, pow_one,
    Nat.reduceAdd] at e1 e2
  linear_combination -e2 + r * e1

/-- **Two rates.** Let the ladder be a sum of two `q`-exponentials, with `c₀ = 1`, `c₁ = 0` and
`c₂ = -1`, and let `n₁ n₂` be a unit. Then the product and the sum of the rates are `n₁ n₂` and
`-n₃ c₃`, and `c₃` determines `c₄` up to the factor `n₃ n₄`. -/
-- Ref: [leitner2026] prop:ladder-kernel-constraints
theorem two_modes {n c : ℕ → R} {w₁ w₂ r₁ r₂ : R} (hn : IsUnit (n 1 * n 2))
    (h0 : c 0 = 1) (h1 : c 1 = 0) (h2 : c 2 = -1)
    (hN : ∀ k, (∏ m ∈ range k, n (m + 1)) * c k = w₁ * r₁ ^ k + w₂ * r₂ ^ k) :
    r₁ * r₂ = n 1 * n 2 ∧ r₁ + r₂ = -(n 3 * c 3) ∧
      n 3 * n 4 * c 4 = n 1 * n 2 - n 3 ^ 2 * c 3 ^ 2 := by
  have e0 := hN 0
  have e1 := hN 1
  have e2 := hN 2
  have e3 := hN 3
  have e4 := hN 4
  simp only [prod_range_succ, prod_range_zero, h0, h1, h2, zero_add, one_mul, mul_zero, pow_zero,
    pow_one, mul_one, Nat.reduceAdd] at e0 e1 e2 e3 e4
  have hp : r₁ * r₂ = n 1 * n 2 := by
    linear_combination e2 - (r₁ + r₂) * e1 + r₁ * r₂ * e0
  have hs : r₁ + r₂ = -(n 3 * c 3) := hn.mul_left_cancel (by
    linear_combination e3 - (r₁ + r₂) * e2 + r₁ * r₂ * e1)
  refine ⟨hp, hs, hn.mul_left_cancel ?_⟩
  linear_combination e4 - (r₁ + r₂) * e3 + r₁ * r₂ * e2 + n 1 * n 2 * n 3 * c 3 * hs
    + n 1 * n 2 * hp

/-- **Two rates that change sign.** Let `n k = 1 - q^k`, and let a ring homomorphism `bar` send
`q` to `q⁻¹` and each of two rates to its negative. Then the ladder is not the sum of the two
`q`-exponentials, if `n₁ n₂` is a unit and `q³ ≠ 1`. -/
-- Ref: [leitner2026] prop:ladder-kernel-constraints
theorem two_odd_modes_excluded (bar : R →+* R) (q : Rˣ) (hq : bar q = ↑q⁻¹)
    (hn : IsUnit ((1 - (q : R) ^ 1) * (1 - (q : R) ^ 2))) (hq3 : (q : R) ^ 3 ≠ 1)
    {c : ℕ → R} {w₁ w₂ r₁ r₂ : R} (hr₁ : bar r₁ = -r₁) (hr₂ : bar r₂ = -r₂)
    (h0 : c 0 = 1) (h1 : c 1 = 0) (h2 : c 2 = -1) :
    ¬ ∀ k, (∏ m ∈ range k, (1 - (q : R) ^ (m + 1))) * c k = w₁ * r₁ ^ k + w₂ * r₂ ^ k := by
  intro hN
  have hp := (two_modes (n := fun k => 1 - (q : R) ^ k) hn h0 h1 h2 hN).1
  have hb := congrArg bar hp
  simp only [map_mul, map_sub, map_one, map_pow, hr₁, hr₂, hq] at hb
  have hi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  refine hq3 (hn.mul_left_cancel ?_)
  have h3 : (q : R) ^ 3 * ((1 - (↑q⁻¹ : R) ^ 1) * (1 - (↑q⁻¹ : R) ^ 2)) =
      (1 - (q : R) ^ 1) * (1 - (q : R) ^ 2) := by
    have h4 : (q : R) ^ 3 * ((1 - (↑q⁻¹ : R) ^ 1) * (1 - (↑q⁻¹ : R) ^ 2)) =
        ((q : R) - q * ↑q⁻¹) * ((q : R) ^ 2 - (q * ↑q⁻¹) ^ 2) := by ring
    rw [h4, hi]
    ring
  linear_combination h3 - (q : R) ^ 3 * hp + (q : R) ^ 3 * hb

/-- **The sum of the rates.** Let `bar` send `q` to `q⁻¹`, and let `s = -(1 - q³) c₃`, as for two
rates with the sum `s`. If `1 - q³` is a unit, then `s` changes its sign under `bar` exactly when
`c₃` is multiplied by `q³`. -/
-- Ref: [leitner2026] prop:ladder-kernel-constraints
theorem sum_odd_iff (bar : R →+* R) (q : Rˣ) (hq : bar q = ↑q⁻¹)
    (hn : IsUnit (1 - (q : R) ^ 3)) (c₃ : R) :
    bar (-((1 - (q : R) ^ 3) * c₃)) = -(-((1 - (q : R) ^ 3) * c₃)) ↔
      bar c₃ = (q : R) ^ 3 * c₃ := by
  have hi : (q : R) ^ 3 * (↑q⁻¹ : R) ^ 3 = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  simp only [map_neg, map_mul, map_sub, map_one, map_pow, hq]
  constructor
  · intro h
    refine hn.mul_left_cancel ?_
    linear_combination (q : R) ^ 3 * h - bar c₃ * hi
  · intro h
    rw [h]
    linear_combination c₃ * hi

/-- **The ladder is not a Hahn–Exton `q`-Bessel function.** Let `c` satisfy the recursion of the
Hahn–Exton coefficients in the variable `x ξ`, with `a = q^{ν+1}`. If `c₁ = 0`, then `c₂ = 0`. -/
-- Ref: [leitner2026] prop:ladder-kernel-constraints
theorem qbessel_excluded {q a x : R} {c : ℕ → R}
    (hD : IsUnit ((1 - q ^ 2) * (1 - a * q ^ 1)))
    (hrec : ∀ k, c (k + 1) * ((1 - q ^ (k + 1)) * (1 - a * q ^ k)) = -q ^ k * x * c k)
    (h1 : c 1 = 0) : c 2 = 0 := by
  have h := hrec 1
  rw [h1, mul_zero] at h
  exact hD.mul_left_eq_zero.mp h

/-- **What the first coefficients say about the recursion.** The four statements above for the
ladder `1, 0, -1, c₃, c₄, …` with `n k = 1 - q^k`, where `q`, `(1 - q)(1 - q²)` and the factors
in the `q`-Bessel recursion are units. -/
-- Ref: [leitner2026] prop:ladder-kernel-constraints
theorem ladder_kernel_constraints [Nontrivial R] (q : Rˣ)
    (hn : IsUnit ((1 - (q : R) ^ 1) * (1 - (q : R) ^ 2)))
    {c : ℕ → R} (h0 : c 0 = 1) (h1 : c 1 = 0) (h2 : c 2 = -1) :
    (∀ w r : R, ¬ ∀ k, (∏ m ∈ range k, (1 - (q : R) ^ (m + 1))) * c k = w * r ^ k) ∧
    (∀ w₁ w₂ r₁ r₂ : R,
      (∀ k, (∏ m ∈ range k, (1 - (q : R) ^ (m + 1))) * c k = w₁ * r₁ ^ k + w₂ * r₂ ^ k) →
      r₁ * r₂ = (1 - (q : R) ^ 1) * (1 - (q : R) ^ 2) ∧
      r₁ + r₂ = -((1 - (q : R) ^ 3) * c 3) ∧
      (1 - (q : R) ^ 3) * (1 - (q : R) ^ 4) * c 4 =
        (1 - (q : R) ^ 1) * (1 - (q : R) ^ 2) - (1 - (q : R) ^ 3) ^ 2 * c 3 ^ 2 ∧
      ∀ bar : R →+* R, bar q = ↑q⁻¹ → (q : R) ^ 3 ≠ 1 → ¬ (bar r₁ = -r₁ ∧ bar r₂ = -r₂)) ∧
    ∀ a x : R, IsUnit ((1 - (q : R) ^ 2) * (1 - a * (q : R) ^ 1)) →
      ¬ ∀ k, c (k + 1) * ((1 - (q : R) ^ (k + 1)) * (1 - a * (q : R) ^ k)) =
        -(q : R) ^ k * x * c k :=
  ⟨fun _ _ hN => hn.ne_zero (depth_one_excluded (n := fun k => 1 - (q : R) ^ k) h1 h2 hN),
    fun _ _ _ _ hN =>
      have h := two_modes (n := fun k => 1 - (q : R) ^ k) hn h0 h1 h2 hN
      ⟨h.1, h.2.1, h.2.2, fun bar hq hq3 hr =>
        two_odd_modes_excluded bar q hq hn hq3 hr.1 hr.2 h0 h1 h2 hN⟩,
    fun _ _ hD hrec => one_ne_zero (neg_eq_zero.mp (h2.symm.trans (qbessel_excluded hD hrec h1)))⟩

end QOU.QBeta.LadderKernelConstraints
