import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# N64 pulled back to the vacuum ring `(K, δ)` (stratum V1)

Over any commutative ring `K` with a loop value `δ` (no chiral root `q`, no field, no matrix):

* the one-step lattice kinetic symbol at dilation `n` is `s_n(δ) - 2`, where `s_n` is the
  first-kind Chebyshev sequence (`s_n(q + q⁻¹) = qⁿ + q⁻ⁿ`, so `s_n - 2 = 4 sinh²(nλ/2)`);
* the N64 mass clause `|Q| = (q - 1)²/q` is `δ - 2 = s_1(δ) - 2`;
* `chebS_sub_two_expansion`: `s_n(δ) - 2 = n² (δ - 2) + (δ - 2)² r_n(δ)` with `r_n` an explicit
  integer recursion. So the long-wavelength error order `(a/ξ)²` of N64 is the statement that
  the kinetic symbol is `n²` times the mass gap plus a term of order (mass gap)², over every
  commutative ring.
-/

namespace QOU.PreTranscription.T2ChebyshevKineticErrorOrder

variable {K : Type*} [CommRing K]

/-- First-kind Chebyshev / power-sum sequence: `s_0 = 2`, `s_1 = δ`, `s_{n+2} = δ s_{n+1} - s_n`. -/
def chebS (δ : K) : ℕ → K
  | 0 => 2
  | 1 => δ
  | n + 2 => δ * chebS δ (n + 1) - chebS δ n

/-- Quotient `g_n` with `s_n(δ) - 2 = (δ - 2) g_n(δ)`. -/
def errQ (δ : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * errQ δ (n + 1) - errQ δ n + 2

/-- Second-order remainder `r_n` with `g_n(δ) = n² + (δ - 2) r_n(δ)`. -/
def errR (δ : K) : ℕ → K
  | 0 => 0
  | 1 => 0
  | n + 2 => δ * errR δ (n + 1) - errR δ n + ((n : K) + 1) ^ 2

theorem chebS_sub_two (δ : K) : ∀ n, chebS δ n - 2 = (δ - 2) * errQ δ n
  | 0 => by simp [chebS, errQ]
  | 1 => by simp [chebS, errQ]
  | n + 2 => by
      have h1 := chebS_sub_two δ (n + 1)
      have h0 := chebS_sub_two δ n
      simp only [chebS, errQ]
      linear_combination δ * h1 - h0

theorem errQ_expansion (δ : K) : ∀ n, errQ δ n = (n : K) ^ 2 + (δ - 2) * errR δ n
  | 0 => by simp [errQ, errR]
  | 1 => by simp [errQ, errR]
  | n + 2 => by
      have h1 := errQ_expansion δ (n + 1)
      have h0 := errQ_expansion δ n
      simp only [errQ, errR]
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
