import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# QOU.Core.RecurrenceDomain — domains of convergence from coefficient recurrences

A domain of convergence is algebraic data. For a series `Σ cₙ xⁿ` whose coefficients satisfy
a first-order recurrence `q(n) c(n+1) = p(n) c(n)` with polynomial `p, q`, the domain is
read off from the recurrence:

* **The rate `ρ`.** If `p(n) ≤ ρ q(n)` for every `n` (a polynomial inequality, checked once),
  then `0 ≤ cₙ ≤ c₀ ρⁿ` (`coeff_le_of_recurrence`). For `θ₃²`, `p = 4(2n+1)²`,
  `q = (n+1)²`, `ρ = 16`; for `Li₂`, `p = (n+1)²`, `q = (n+2)²`, `ρ = 1`.
* **The domain.** On the semialgebraic set `{x ∈ ℚ : ρ|x| ≤ r}` with `r < 1`, every term is
  at most `c₀ rⁿ` (`term_le_on_domain`): a geometric tail, hence a located cut with explicit
  rate. The domain is cut out by one polynomial inequality with rational coefficients.
* **Why `ρ` is the singularity.** `ρ` is the ratio of the leading coefficients of `p` and
  `q`, and `1/ρ` is the root of the leading coefficient of the differential equation:
  for `θ₃²`, the Picard–Fuchs leading coefficient `X − 16X²` vanishes at `1/16`
  (`theta_singularity`). So the disc of convergence is "up to the nearest root of a
  polynomial", and the excluded set is that polynomial's zero set.

For the Dirichlet-type filtrations (`Γ⁻¹`, `ζ`) the same shape holds in `s`: level `k` is the
half-plane `Re s > −k` (resp. `1−k`), and the excluded set is the zero set of the step
polynomial `(s)ₖ` (resp. `1 − 2^{1−s}` at `s = 1`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.RecurrenceDomain

/-- **A recurrence bounds its coefficients.** If `q n · c(n+1) = p n · c n` with `q > 0`,
`p ≥ 0`, `c 0 ≥ 0` and `p n ≤ ρ · q n`, then `0 ≤ c n ≤ c 0 · ρⁿ`. -/
theorem coeff_le_of_recurrence {c p q : ℕ → ℚ} {ρ : ℚ} (hc0 : 0 ≤ c 0)
    (hq : ∀ n, 0 < q n) (hp : ∀ n, 0 ≤ p n) (hrec : ∀ n, q n * c (n + 1) = p n * c n)
    (hρ : ∀ n, p n ≤ ρ * q n) : ∀ n, 0 ≤ c n ∧ c n ≤ c 0 * ρ ^ n := by
  intro n
  induction n with
  | zero => exact ⟨hc0, by simp⟩
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    have hρ0 : 0 ≤ ρ := by
      have := hρ n
      by_contra h
      push_neg at h
      have : ρ * q n < 0 := mul_neg_of_neg_of_pos h (hq n)
      linarith [hp n]
    have hnn : 0 ≤ q n * c (n + 1) := by rw [hrec]; exact mul_nonneg (hp n) h0
    refine ⟨(mul_nonneg_iff_of_pos_left (hq n)).mp hnn, ?_⟩
    · have hle : q n * c (n + 1) ≤ q n * (c 0 * ρ ^ (n + 1)) := by
        rw [hrec]
        calc p n * c n ≤ (ρ * q n) * c n := mul_le_mul_of_nonneg_right (hρ n) h0
          _ ≤ (ρ * q n) * (c 0 * ρ ^ n) :=
              mul_le_mul_of_nonneg_left h1 (mul_nonneg hρ0 (hq n).le)
          _ = q n * (c 0 * ρ ^ (n + 1)) := by ring
      exact le_of_mul_le_mul_left hle (hq n)

/-- The domain `{x : ρ|x| ≤ r}`: one polynomial inequality over `ℚ`. -/
def Domain (ρ r : ℚ) : Set ℚ := {x | ρ * |x| ≤ r}

/-- **On the domain, the terms are geometric.** -/
theorem term_le_on_domain {c : ℕ → ℚ} {ρ r : ℚ} (hρ : 0 ≤ ρ)
    (hc : ∀ n, 0 ≤ c n ∧ c n ≤ c 0 * ρ ^ n) {x : ℚ} (hx : x ∈ Domain ρ r) (n : ℕ) :
    |c n * x ^ n| ≤ c 0 * r ^ n := by
  rw [abs_mul, abs_of_nonneg (hc n).1, abs_pow]
  calc c n * |x| ^ n ≤ (c 0 * ρ ^ n) * |x| ^ n :=
        mul_le_mul_of_nonneg_right (hc n).2 (by positivity)
    _ = c 0 * (ρ * |x|) ^ n := by ring
    _ ≤ c 0 * r ^ n :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hx n) (hc 0).1

/-- **`θ₃²`:** `4(2n+1)² ≤ 16 (n+1)²`, so `ρ = 16`; and `1/ρ` is the root of the
Picard–Fuchs leading coefficient `X − 16X²`. -/
theorem theta_singularity :
    (∀ n : ℕ, 4 * (2 * (n : ℚ) + 1) ^ 2 ≤ 16 * ((n : ℚ) + 1) ^ 2) ∧
      ((1 : ℚ) / 16 - 16 * (1 / 16) ^ 2 = 0) := by
  refine ⟨fun n => by nlinarith [(Nat.cast_nonneg n : (0 : ℚ) ≤ n)], by norm_num⟩

/-- **`Li₂`:** `(n+1)² ≤ 1 · (n+2)²`, so `ρ = 1`; the singular point is `x = 1`. -/
theorem dilog_rate : ∀ n : ℕ, ((n : ℚ) + 1) ^ 2 ≤ 1 * ((n : ℚ) + 2) ^ 2 := fun n => by
  nlinarith [(Nat.cast_nonneg n : (0 : ℚ) ≤ n)]

end QOU.Core.RecurrenceDomain
