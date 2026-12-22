import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# N64 pulled back to the vacuum ring `(K, δ)` (stratum V1)

Over any commutative ring `K` with a loop value `δ` (no chiral root `q`, no field, no matrix):

* the one-step lattice kinetic symbol at dilation `n` is `s_n(δ) - 2`, where `s_n` is the
  canonical first-kind Chebyshev sequence `chebS` (`s_n(q + q⁻¹) = qⁿ + q⁻ⁿ`, so `s_n - 2 = 4 sinh²(nλ/2)`);
* the N64 mass clause `|Q| = (q - 1)²/q` is `δ - 2 = s_1(δ) - 2`;
* `chebS_sub_two_expansion`: `s_n(δ) - 2 = n² (δ - 2) + (δ - 2)² r_n(δ)` with
  `r_n = Σ_{j<n} j² u_{n-j}(δ)` an explicit integer polynomial. So the long-wavelength
  error order `(a/ξ)²` of N64 is the statement that the kinetic symbol is `n²` times the mass gap
  plus a term of order (mass gap)², over every commutative ring.
-/

namespace QOU.PreTranscription.T2ChebyshevKineticErrorOrder

open Finset T2VacuumAetherHypothesisStrata

variable {K : Type*} [CommRing K]

/-- Quotient `g_n = Σ_{j<n} (u_{j+1} + u_j)` with `s_n(δ) - 2 = (δ - 2) g_n(δ)`. -/
def errQ (δ : K) (n : ℕ) : K := ∑ j ∈ range n, (chebU δ (j + 1) + chebU δ j)

theorem errQ_zero (δ : K) : errQ δ 0 = 0 := sum_range_zero _

theorem errQ_one (δ : K) : errQ δ 1 = 1 := by simp [errQ, chebU]

/-- `g_{n+2} = δ g_{n+1} - g_n + 2`. -/
theorem errQ_add_two (δ : K) : ∀ n, errQ δ (n + 2) = δ * errQ δ (n + 1) - errQ δ n + 2
  | 0 => by simp [errQ, sum_range_succ, chebU]; ring
  | n + 1 => by
      have h := errQ_add_two δ n
      have step : ∀ m, errQ δ (m + 1) = errQ δ m + (chebU δ (m + 1) + chebU δ m) := fun m =>
        sum_range_succ _ m
      have r3 : chebU δ (n + 3) = δ * chebU δ (n + 2) - chebU δ (n + 1) := rfl
      have r2 : chebU δ (n + 2) = δ * chebU δ (n + 1) - chebU δ n := rfl
      linear_combination step (n + 2) - δ * step (n + 1) + step n + h + r3 + r2

/-- Second-order remainder `r_n = Σ_{j<n} j² u_{n-j}` with `g_n(δ) = n² + (δ - 2) r_n(δ)`. -/
def errR (δ : K) (n : ℕ) : K := ∑ j ∈ range n, (j : K) ^ 2 * chebU δ (n - j)

theorem errR_zero (δ : K) : errR δ 0 = 0 := sum_range_zero _

theorem errR_one (δ : K) : errR δ 1 = 0 := by simp [errR]

/-- `r_{n+2} = δ r_{n+1} - r_n + (n+1)²`. -/
theorem errR_add_two (δ : K) (n : ℕ) :
    errR δ (n + 2) = δ * errR δ (n + 1) - errR δ n + ((n : K) + 1) ^ 2 := by
  have h : ∑ j ∈ range n, (j : K) ^ 2 * chebU δ (n + 2 - j)
      = δ * ∑ j ∈ range n, (j : K) ^ 2 * chebU δ (n + 1 - j)
        - ∑ j ∈ range n, (j : K) ^ 2 * chebU δ (n - j) := by
    rw [mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun j hj => ?_
    have hj := (mem_range.mp hj).le
    rw [show n + 2 - j = n - j + 2 by omega, show n + 1 - j = n - j + 1 by omega, chebU]
    ring
  simp only [errR]
  rw [sum_range_succ, sum_range_succ, h, sum_range_succ,
    show n + 2 - n = 2 by omega, show n + 2 - (n + 1) = 1 by omega,
    show n + 1 - n = 1 by omega]
  simp only [chebU, Nat.cast_add, Nat.cast_one]
  ring

theorem chebS_sub_two (δ : K) : ∀ n, chebS δ n - 2 = (δ - 2) * errQ δ n
  | 0 => by simp [chebS, errQ_zero]
  | 1 => by simp [chebS, errQ_one]
  | n + 2 => by
      have h1 := chebS_sub_two δ (n + 1)
      have h0 := chebS_sub_two δ n
      rw [errQ_add_two]; simp only [chebS]
      linear_combination δ * h1 - h0

theorem errQ_expansion (δ : K) : ∀ n, errQ δ n = (n : K) ^ 2 + (δ - 2) * errR δ n
  | 0 => by simp [errQ_zero, errR_zero]
  | 1 => by simp [errQ_one, errR_one]
  | n + 2 => by
      have h1 := errQ_expansion δ (n + 1)
      have h0 := errQ_expansion δ n
      rw [errQ_add_two, errR_add_two]
      push_cast at h1 h0 ⊢
      linear_combination δ * h1 - h0

/-- At the classical point `δ = 2` the quotient is `n²`: the leading coefficient of the
kinetic symbol in the mass gap is the square of the dilation. -/
theorem errQ_at_two (n : ℕ) : errQ (2 : K) n = (n : K) ^ 2 := by
  simpa using errQ_expansion (2 : K) n

/-- **N64 error order over `(K, δ)`.** -/
theorem chebS_sub_two_expansion (δ : K) (n : ℕ) :
    chebS δ n - 2 = (n : K) ^ 2 * (δ - 2) + (δ - 2) ^ 2 * errR δ n := by
  rw [chebS_sub_two, errQ_expansion]; ring

/-- Bridge to the chiral root (stratum V2): with `q * qi = 1` and `δ = q + qi`,
`s_n(δ) = qⁿ + qiⁿ` and `q (δ - 2) = (q - 1)²`, the N64 mass clause `|Q| = (q - 1)²/q`. -/
theorem chebS_root (q qi : K) (h : q * qi = 1) : ∀ n, chebS (q + qi) n = q ^ n + qi ^ n
  | 0 => by simp [chebS]; norm_num
  | 1 => by simp [chebS]
  | n + 2 => by
      have h1 := chebS_root q qi h (n + 1)
      have h0 := chebS_root q qi h n
      simp only [chebS]
      rw [h1, h0]
      linear_combination (q ^ n + qi ^ n) * h

theorem mass_gap_root (q qi : K) (h : q * qi = 1) : q * ((q + qi) - 2) = (q - 1) ^ 2 := by
  linear_combination h

end QOU.PreTranscription.T2ChebyshevKineticErrorOrder
