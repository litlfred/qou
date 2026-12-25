import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Regular.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# `QOU.Core.ExactJetRemainders` — expansions at `q = 1` with the remainder written out

Several blocks expand a rational function of `q` at `q = 1` and close with `O(hⁿ)`. Each function is
rational, so the remainder is itself a rational function, and this file states it. An identity
`f = jet + tⁿ · c` with `c` explicit says more than `O(tⁿ)`: it holds at every `q` and not only near `1`,
it bounds the error by the size of `c`, and it gives the exact order of vanishing (the filtration degree
at `q = 1 + ε`) from the value of `c` at `t = 0`.

Everything is over a commutative ring and cleared of denominators, so no order, no limit and no field is
used. `q qi` with `q * qi = 1` are a unit and its inverse, `h = q - qi`.

* `markovParameter_jet`: `z = 1/2 + ε + ε²/(2(q² + 1))` for `z = q³/(q² + 1)`, `q = 1 + ε`.
* `hbar_pow_four_jet`: `ħ⁴ = t⁴ - 4t⁵ + t⁶(10 + 20t + 15t² + 4t³)/(1 + t)⁴` for `ħ = t/(1 + t)`.
* `crossingGap_jet`: `Δ = t³ - t⁴/(2(1 + t))` for `Δ = (q - q⁻¹)t²/2`.
* `widthLength_jet`: `f_β = 4/5 - (66/25)t + 2t² N(t)/(25 (q + 1) S₁₆(q))`.
* `vertexTrace_exact`, `singletCorrection_exact`: two traces that are exact in `h²`.
* `fullTwist_eigenvalue`: `q^{2m} - 1 = h q^m [m]`, the exact form of the ribbon framing factor.
* `sixStrand_split`: `w_(3,3) - w_(5,1) = h² [5]/([2]² [3] [6])`.
* `jacobiEigenvalue_exact`: `[n]_{q⁻²}[n+1]_{q²} = q [n][n+1]`.
-/

namespace QOU.Core.ExactJetRemainders

open Finset

variable {R : Type*} [CommRing R]

/-- The Markov parameter `z = q³/(q² + 1)` at `q = 1 + e`: `z = 1/2 + e + e²/(2(q² + 1))`, cleared. -/
theorem markovParameter_jet (e z : R) (hz : z * ((1 + e) ^ 2 + 1) = (1 + e) ^ 3) :
    2 * ((1 + e) ^ 2 + 1) * z = ((1 + e) ^ 2 + 1) * (1 + 2 * e) + e ^ 2 := by
  linear_combination 2 * hz

/-- `ħ⁴` for `ħ = t/(1 + t)`, i.e. `ħ = 1 - q⁻¹` at `q = 1 + t`. -/
theorem hbar_pow_four_jet (t b : R) (hb : b * (1 + t) = t) :
    b ^ 4 * (1 + t) ^ 4 =
      (t ^ 4 - 4 * t ^ 5) * (1 + t) ^ 4 + t ^ 6 * (10 + 20 * t + 15 * t ^ 2 + 4 * t ^ 3) := by
  have : b ^ 4 * (1 + t) ^ 4 = t ^ 4 := by rw [← mul_pow, hb]
  rw [this]; ring

/-- The crossing-energy gap `Δ = (q - q⁻¹)(q - 1)²/2` at `q = 1 + t`: `Δ = t³ - t⁴/(2(1 + t))`. -/
theorem crossingGap_jet (t qi D : R) (hq : (1 + t) * qi = 1)
    (hD : 2 * D = ((1 + t) - qi) * t ^ 2) :
    2 * (1 + t) * D = 2 * (1 + t) * t ^ 3 - t ^ 4 := by
  linear_combination (1 + t) * hD - t ^ 2 * hq

/-- The width length `f_β = 4q⁶(q² + 1)²/((q + 1) S₁₆(q))` at `q = 1 + t`: the remainder after
`4/5 - (66/25) t` is `t²` times an explicit quotient of polynomials with positive coefficients. -/
theorem widthLength_jet (t q f : R) (hq : q = 1 + t)
    (hf : f * ((q + 1) * (q ^ 16 + 2 * q ^ 14 + 6 * q ^ 10 - 3 * q ^ 8 + 6 * q ^ 6 - 4 * q ^ 4
      + 4 * q ^ 2 - 2)) = 4 * q ^ 6 * (q ^ 2 + 1) ^ 2) :
    (25 * f - (20 - 66 * t)) * ((q + 1) * (q ^ 16 + 2 * q ^ 14 + 6 * q ^ 10 - 3 * q ^ 8 + 6 * q ^ 6
      - 4 * q ^ 4 + 4 * q ^ 2 - 2)) =
      2 * t ^ 2 * (33 * t ^ 16 + 584 * t ^ 15 + 4902 * t ^ 14 + 25916 * t ^ 13 + 96554 * t ^ 12
        + 268520 * t ^ 11 + 575864 * t ^ 10 + 970608 * t ^ 9 + 1299673 * t ^ 8 + 1389428 * t ^ 7
        + 1184958 * t ^ 6 + 799592 * t ^ 5 + 419156 * t ^ 4 + 165260 * t ^ 3 + 46368 * t ^ 2
        + 8532 * t + 1018) := by
  subst hq
  linear_combination 25 * hf

/-- The trace of the photon vertex, `1 - (q² + q⁻²) = 1 - (δ² - 2)`, is exactly `-1 - h²`.
Stated on the vacuum ring: `δ = [2]` and any `h` with `h² = δ² - 4`, which `δ = q + q⁻¹`,
`h = q - q⁻¹` satisfy; no chiral root is needed. -/
theorem vertexTrace_exact (δ h : R) (hh : h ^ 2 = δ ^ 2 - 4) :
    1 - (δ ^ 2 - 2) = -1 - h ^ 2 := by
  linear_combination hh

/-- The bar-even singlet correction `4[3]/(3[2]²)` is exactly `1 + h²/(3[2]²)`: with
`[3] = δ² - 1`, `4[3] = 3δ² + h²`. Stated on the vacuum ring, for `δ = [2]` and any `h` with
`h² = δ² - 4`; no chiral root is needed. -/
theorem singletCorrection_exact (δ h : R) (hh : h ^ 2 = δ ^ 2 - 4) :
    4 * (δ ^ 2 - 1) = 3 * δ ^ 2 + h ^ 2 := by
  linear_combination -hh

/-- The balanced `q`-integer `[m] = ∑_{i<m} q^{m-1-i} q^{-i}`. -/
def bal (q qi : R) (m : ℕ) : R := ∑ i ∈ range m, q ^ i * qi ^ (m - 1 - i)

/-- `h [m] = q^m - q^{-m}`. -/
theorem h_mul_bal (q qi : R) (m : ℕ) : (q - qi) * bal q qi m = q ^ m - qi ^ m := by
  rw [mul_comm]; exact (Commute.all q qi).geom_sum₂_mul m

/-- A full twist acts on a block of content `m` by `q^{2m}`, and `q^{2m} - 1 = h q^m [m]` exactly. -/
theorem fullTwist_eigenvalue (q qi : R) (hq : q * qi = 1) (m : ℕ) :
    q ^ (2 * m) - 1 = (q - qi) * (q ^ m * bal q qi m) := by
  have h1 : q ^ m * qi ^ m = 1 := by rw [← mul_pow, hq, one_pow]
  linear_combination -(q ^ m) * h_mul_bal q qi m + h1

theorem bal_two (q qi : R) : bal q qi 2 = q + qi := by
  simp [bal, sum_range_succ]; ring

theorem bal_three (q qi : R) (hq : q * qi = 1) : bal q qi 3 = (q + qi) ^ 2 - 1 := by
  simp only [bal, sum_range_succ, sum_range_zero]
  linear_combination -hq

theorem bal_four (q qi : R) (hq : q * qi = 1) :
    bal q qi 4 = (q + qi) ^ 3 - 2 * (q + qi) := by
  simp only [bal, sum_range_succ, sum_range_zero]
  linear_combination -2 * (q + qi) * hq

theorem bal_five (q qi : R) (hq : q * qi = 1) :
    bal q qi 5 = (q + qi) ^ 4 - 3 * (q + qi) ^ 2 + 1 := by
  simp only [bal, sum_range_succ, sum_range_zero]
  linear_combination (-3 * (q + qi) ^ 2 + q * qi + 1) * hq

theorem bal_six (q qi : R) (hq : q * qi = 1) :
    bal q qi 6 = (q + qi) ^ 5 - 4 * (q + qi) ^ 3 + 3 * (q + qi) := by
  simp only [bal, sum_range_succ, sum_range_zero]
  linear_combination (-4 * (q + qi) ^ 3 + 3 * (q + qi) * (q * qi + 1)) * hq

/-- `[6]² - [2]²[3]² = h² [2][3]²[4]`. -/
theorem bal_six_sq_sub (q qi : R) (hq : q * qi = 1) :
    bal q qi 6 ^ 2 - (bal q qi 2 * bal q qi 3) ^ 2 =
      (q - qi) ^ 2 * (bal q qi 2 * bal q qi 3 ^ 2 * bal q qi 4) := by
  have hh : (q - qi) ^ 2 = (q + qi) ^ 2 - 4 := by linear_combination -4 * hq
  rw [bal_two, bal_three q qi hq, bal_four q qi hq, bal_six q qi hq, hh]
  ring

/-- **The six-strand splitting.** The shapes `(3,3)` and `(5,1)` have hook products
`[4][3]²[2]²` and `[6][4][3][2]`. If `w · H² = [6]!` defines the two weights, then
`w_(3,3) - w_(5,1) = h² [5]/([2]²[3][6])`, cleared, as soon as the common factor cancels. -/
theorem sixStrand_split (q qi w33 w51 : R) (hq : q * qi = 1)
    (hreg : IsLeftRegular (bal q qi 2 ^ 2 * bal q qi 3 ^ 3 * bal q qi 4 ^ 2 * bal q qi 6))
    (h33 : w33 * (bal q qi 4 * bal q qi 3 ^ 2 * bal q qi 2 ^ 2) ^ 2 =
      bal q qi 2 * bal q qi 3 * bal q qi 4 * bal q qi 5 * bal q qi 6)
    (h51 : w51 * (bal q qi 6 * bal q qi 4 * bal q qi 3 * bal q qi 2) ^ 2 =
      bal q qi 2 * bal q qi 3 * bal q qi 4 * bal q qi 5 * bal q qi 6) :
    (w33 - w51) * (bal q qi 2 ^ 2 * bal q qi 3 * bal q qi 6) = (q - qi) ^ 2 * bal q qi 5 := by
  refine hreg ?_
  beta_reduce
  linear_combination bal q qi 6 ^ 2 * h33 - (bal q qi 2 * bal q qi 3) ^ 2 * h51
    + bal q qi 2 * bal q qi 3 * bal q qi 4 * bal q qi 5 * bal q qi 6 * bal_six_sq_sub q qi hq

/-- `q · ∑_{i<n} q^{2i} = q^n [n]`. -/
theorem mul_sum_sq_eq (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    q * ∑ i ∈ range n, (q ^ 2) ^ i = q ^ n * bal q qi n := by
  rw [bal, mul_sum, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  have hi := mem_range.1 hi
  have h1 : q ^ (n - 1 - i) * qi ^ (n - 1 - i) = 1 := by rw [← mul_pow, hq, one_pow]
  have h2 : q ^ n = q ^ (n - 1 - i) * q ^ (i + 1) := by rw [← pow_add]; congr 1; omega
  rw [h2]
  linear_combination -(q ^ (2 * i + 1)) * h1

theorem bal_comm (q qi : R) (n : ℕ) : bal q qi n = bal qi q n := by
  rw [bal, bal, ← sum_range_reflect]
  refine sum_congr rfl fun i hi => ?_
  have hi := mem_range.1 hi
  rw [mul_comm]; congr 2; omega

/-- **The little `q`-Jacobi eigenvalue in closed form**: `[n]_{q⁻²}[n+1]_{q²} = q [n][n+1]` with balanced
`q`-integers, so its expansion at `q = 1 + ε` has no remainder to estimate. -/
theorem jacobiEigenvalue_exact (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    (∑ i ∈ range n, (qi ^ 2) ^ i) * (∑ i ∈ range (n + 1), (q ^ 2) ^ i) =
      q * (bal q qi n * bal q qi (n + 1)) := by
  have h1 := mul_sum_sq_eq q qi hq (n + 1)
  have h2 := mul_sum_sq_eq qi q (by rw [mul_comm, hq]) n
  rw [← bal_comm] at h2
  have h3 : qi ^ n * q ^ n = 1 := by rw [← mul_pow, mul_comm, hq, one_pow]
  calc _ = (q * qi) * ((∑ i ∈ range n, (qi ^ 2) ^ i) * (∑ i ∈ range (n + 1), (q ^ 2) ^ i)) := by
        rw [hq, one_mul]
    _ = (qi * ∑ i ∈ range n, (qi ^ 2) ^ i) * (q * ∑ i ∈ range (n + 1), (q ^ 2) ^ i) := by ring
    _ = (qi ^ n * q ^ n) * (q * (bal q qi n * bal q qi (n + 1))) := by rw [h1, h2]; ring
    _ = _ := by rw [h3, one_mul]

/-- The first-order remainder of `L x²` is exactly `L δ²`, so the constant in the remainder bound
`|S (q + δ) - S q - δ S' q| ≤ (L/2) δ²` for a derivative with Lipschitz constant `L` is attained. -/
theorem quadratic_remainder (q d L : R) :
    L * (q + d) ^ 2 - L * q ^ 2 - d * (2 * L * q) = L * d ^ 2 := by ring

end QOU.Core.ExactJetRemainders
