import Mathlib.Tactic

/-!
# QOU.Nuclear.ClosedShellOscillatorIdentity — closed shells give `A^{−2/3}`, never `A^{−1/3}`

Route D of the nucleus A ≥ 5 portfolio (`docs/audits/2026-11-29-nucleus-routes-formalised.md`).
The braid-derived shell capacities are `(N+1)(N+2)` (`derived_nuclear_magic_eq_canonical`). Fill
shells `N = 0, …, n` of one species. Exact algebra, no energy map:

* `shell_count`: `3·Σ_{N≤n} (N+1)(N+2) = (n+1)(n+2)(n+3)`;
* `shell_index_sum`: `4·Σ_{N≤n} N(N+1)(N+2) = n(n+1)(n+2)(n+3)`;
* `mean_index_add`: so the mean shell index satisfies `⟨N⟩ + 3/2 = (3/4)·x` with `x := n + 2`;
* `cubic_closed`: and `x³ − x = 3A` with `A` the closed-shell occupancy.

Inverting the cubic: for any real `x > 0` and `y > 0` with `x³ − x = y³` (`y = (3A)^{1/3}`),

* `ratio_bounds`: `1 < x/y` and `3y²·(x/y − 1) ≤ 1` — the relative correction is at most
  `(1/3)·y^{−2} = (1/3)(3A)^{−2/3}`;
* `ratio_lower`: `3y²(x/y − 1)·(1 + 1/(3y²))² ≥ 1`, so the coefficient of `(3A)^{−2/3}` is exactly `1/3`.

**Consequence.** Any per-nucleon shell energy of the form `κ·(⟨N⟩ + 3/2)·A^{−1/3}` (a linear
shell energy with a size law `ħω ∝ A^{−1/3}`; both are modelling choices, not proved here) equals
`(3/4)κ·3^{1/3}·(x/y)`, so it is a constant times `1 + θ·(1/3)(3A)^{−2/3}` with `θ ∈ (0, 1]` and
`θ → 1`: the first correction is `A^{−2/3}`. There is no `A^{−1/3}` (surface-law) term at closed
shells.
-/

namespace QOU.Nuclear.ClosedShellOscillatorIdentity

open Finset

/-- **Closed-shell occupancy**: `3·Σ_{N=0}^{n} (N+1)(N+2) = (n+1)(n+2)(n+3)`. -/
theorem shell_count (n : ℕ) :
    3 * ∑ N ∈ range (n + 1), (N + 1) * (N + 2) = (n + 1) * (n + 2) * (n + 3) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    ring

/-- **Shell-index sum**: `4·Σ_{N=0}^{n} N(N+1)(N+2) = n(n+1)(n+2)(n+3)`. -/
theorem shell_index_sum (n : ℕ) :
    4 * ∑ N ∈ range (n + 1), N * (N + 1) * (N + 2) = n * (n + 1) * (n + 2) * (n + 3) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    ring

/-- **Mean shell index**: `⟨N⟩ = 3n/4`, hence `⟨N⟩ + 3/2 = (3/4)(n + 2)`. -/
theorem mean_index_add (n : ℕ) :
    ((∑ N ∈ range (n + 1), N * (N + 1) * (N + 2) : ℕ) : ℚ)
        / ((∑ N ∈ range (n + 1), (N + 1) * (N + 2) : ℕ) : ℚ) + 3 / 2
      = (3 / 4) * ((n : ℚ) + 2) := by
  have h1 := shell_count n
  have h2 := shell_index_sum n
  have h1' : ((∑ N ∈ range (n + 1), (N + 1) * (N + 2) : ℕ) : ℚ)
      = ((n : ℚ) + 1) * (n + 2) * (n + 3) / 3 := by
    have := congrArg (fun m : ℕ => (m : ℚ)) h1
    push_cast at this ⊢
    linarith
  have h2' : ((∑ N ∈ range (n + 1), N * (N + 1) * (N + 2) : ℕ) : ℚ)
      = (n : ℚ) * (n + 1) * (n + 2) * (n + 3) / 4 := by
    have := congrArg (fun m : ℕ => (m : ℚ)) h2
    push_cast at this ⊢
    linarith
  rw [h1', h2']
  have hP : ((n : ℚ) + 1) * (n + 2) * (n + 3) / 3 ≠ 0 := by positivity
  rw [show (n : ℚ) * (n + 1) * (n + 2) * (n + 3) / 4 =
      (3 * n / 4) * (((n : ℚ) + 1) * (n + 2) * (n + 3) / 3) by ring,
    mul_div_assoc, div_self hP, mul_one]
  ring

/-- **The closed-shell cubic**: with `x = n + 2` and `A = Σ_{N≤n}(N+1)(N+2)`, `x³ − x = 3A`. -/
theorem cubic_closed (n : ℕ) :
    ((n : ℚ) + 2) ^ 3 - ((n : ℚ) + 2) = 3 * ((∑ N ∈ range (n + 1), (N + 1) * (N + 2) : ℕ) : ℚ) := by
  have := congrArg (fun m : ℕ => (m : ℚ)) (shell_count n)
  push_cast at this ⊢
  rw [this]
  ring

/-- Non-vacuity: the closed shells hold `2, 8, 20, 40, 70` nucleons of one species. -/
example : (List.range 5).map (fun n => ∑ N ∈ range (n + 1), (N + 1) * (N + 2)) = [2, 8, 20, 40, 70] := by
  decide

section Inversion

variable {x y : ℝ}

/-- `x − y = x / (x² + xy + y²)` on the cubic `x³ − x = y³`. -/
theorem sub_eq (hx : 0 < x) (hy : 0 < y) (h : x ^ 3 - x = y ^ 3) :
    x - y = x / (x ^ 2 + x * y + y ^ 2) := by
  have hpos : 0 < x ^ 2 + x * y + y ^ 2 := by positivity
  rw [eq_div_iff hpos.ne']
  nlinarith [h]

/-- `y < x` on the cubic. -/
theorem lt_of_cubic (hx : 0 < x) (hy : 0 < y) (h : x ^ 3 - x = y ^ 3) : y < x := by
  have := sub_eq hx hy h
  have : 0 < x - y := by rw [this]; positivity
  linarith

/-- **Upper bound on the correction**: `1 < x/y` and `3y²·(x/y − 1) ≤ 1`. -/
theorem ratio_bounds (hx : 0 < x) (hy : 0 < y) (h : x ^ 3 - x = y ^ 3) :
    1 < x / y ∧ 3 * y ^ 2 * (x / y - 1) ≤ 1 := by
  have hyx := lt_of_cubic hx hy h
  refine ⟨(one_lt_div hy).mpr hyx, ?_⟩
  have hs := sub_eq hx hy h
  have hrw : 3 * y ^ 2 * (x / y - 1) = 3 * y * (x - y) := by
    linear_combination (3 * x * y) * mul_inv_cancel₀ hy.ne'
  rw [hrw, hs]
  have hpos : 0 < x ^ 2 + x * y + y ^ 2 := by positivity
  rw [mul_div_assoc', div_le_one hpos]
  nlinarith [mul_pos hx hy, hyx]

/-- **Lower bound: the coefficient is exactly `1/3`.**
`3y²·(x/y − 1)·(1 + 1/(3y²))² ≥ 1`. Together with `ratio_bounds`,
`3y²(x/y − 1) ∈ [(1 + 1/(3y²))^{−2}, 1]`, which tends to `1` as `y → ∞`. -/
theorem ratio_lower (hx : 0 < x) (hy : 0 < y) (h : x ^ 3 - x = y ^ 3) :
    1 ≤ 3 * y ^ 2 * (x / y - 1) * (1 + 1 / (3 * y ^ 2)) ^ 2 := by
  have hyx := lt_of_cubic hx hy h
  have hs := sub_eq hx hy h
  -- x ≤ y + 1/(3y) from the upper bound
  have hub := (ratio_bounds hx hy h).2
  have hrw : 3 * y ^ 2 * (x / y - 1) = 3 * y * (x - y) := by
    linear_combination (3 * x * y) * mul_inv_cancel₀ hy.ne'
  rw [hrw] at hub ⊢
  have hxle : x ≤ y * (1 + 1 / (3 * y ^ 2)) := by
    have : x - y ≤ 1 / (3 * y) := by
      rw [le_div_iff₀ (by positivity)]
      linarith
    have e : y * (1 + 1 / (3 * y ^ 2)) = y + 1 / (3 * y) := by
      linear_combination ((3 : ℝ)⁻¹ * y⁻¹) * mul_inv_cancel₀ hy.ne'
    rw [e]
    linarith
  -- 3y(x − y) = 3xy/(x² + xy + y²) ≥ y²/x² ≥ (1 + 1/(3y²))^{-2}
  set c := 1 + 1 / (3 * y ^ 2) with hc
  have hc1 : 1 ≤ c := by
    have : 0 < 1 / (3 * y ^ 2) := by positivity
    linarith
  have hpos : 0 < x ^ 2 + x * y + y ^ 2 := by positivity
  have key : 3 * y * (x - y) * x ^ 2 ≥ y ^ 2 := by
    rw [hs]
    rw [ge_iff_le, mul_div_assoc', div_mul_eq_mul_div, le_div_iff₀ hpos]
    nlinarith [mul_pos hx hy, hyx, sq_nonneg (x - y), mul_pos (mul_pos hx hy) hy]
  have hx2 : x ^ 2 ≤ y ^ 2 * c ^ 2 := by
    have := pow_le_pow_left₀ hx.le hxle 2
    calc x ^ 2 ≤ (y * c) ^ 2 := this
      _ = y ^ 2 * c ^ 2 := by ring
  have hnn : 0 ≤ 3 * y * (x - y) := by nlinarith
  have : y ^ 2 ≤ 3 * y * (x - y) * (y ^ 2 * c ^ 2) :=
    key.le.trans (mul_le_mul_of_nonneg_left hx2 hnn)
  have hy2 : 0 < y ^ 2 := by positivity
  nlinarith

end Inversion

end QOU.Nuclear.ClosedShellOscillatorIdentity
