import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Polynomial.Eval.Defs
import QOU.Core.ExpStep
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Analysis.SpecificLimits.Basic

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

/-! ### The framework: recurrence → domain → located cut, in `ℚ` only -/

open QOU.Core.ArchimedeanStep Polynomial Finset

/-- Stage `n` of the series `Σ cₖ Xᵏ`. -/
noncomputable def seriesPoly (c : ℕ → ℚ) (n : ℕ) : ℚ[X] := ∑ k ∈ range n, C (c k) * X ^ k

/-- **Finite places.** Any coefficient sequence is an `X`-adic tower. -/
noncomputable def seriesTower (c : ℕ → ℚ) : QOU.Core.LawvereCut.AdicCut ℚ[X] where
  ideal := QOU.Core.ExpStep.xIdeal
  ideal_anti := QOU.Core.ExpStep.xIdeal_anti
  stage := seriesPoly c
  compat n := by
    rw [seriesPoly, seriesPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

theorem eval_seriesPoly (c : ℕ → ℚ) (x : ℚ) (n : ℕ) :
    (seriesPoly c n).eval x = ∑ k ∈ range n, c k * x ^ k := by
  rw [seriesPoly, eval_finset_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X]

/-- **The framework.** A coefficient sequence with `0 ≤ cₙ ≤ c₀ρⁿ` (e.g. from a recurrence,
`coeff_le_of_recurrence`), evaluated at a point of the domain `ρ|x| ≤ r < 1`, is a located
cut with rate `M rⁿ` for any `M` with `c₀ ≤ M(1 − r)`. Everything is in `ℚ`: `coev = 0`
holds with a rational certificate, and no `[Coev]` hypothesis is used. -/
noncomputable def holonomicStep (c : ℕ → ℚ) {ρ r M : ℚ} (hρ : 0 ≤ ρ) (hr0 : 0 ≤ r)
    (hr1 : r < 1) (hM : 0 < M) (hcM : c 0 ≤ M * (1 - r))
    (hc : ∀ n, 0 ≤ c n ∧ c n ≤ c 0 * ρ ^ n) (x : ℚ) (hx : x ∈ Domain ρ r) :
    AdelicStep ℚ[X] ℚ where
  tower := seriesTower c
  real := evalRingHom x
  rate n := M * r ^ n
  tail n m hnm := by
    show |(seriesPoly c m).eval x - (seriesPoly c n).eval x| ≤ M * r ^ n
    rw [eval_seriesPoly, eval_seriesPoly, ← Finset.sum_range_add_sum_Ico _ hnm,
      add_sub_cancel_left]
    have hS : (∑ k ∈ Ico n m, r ^ k) * (1 - r) = r ^ n - r ^ m := by
      have := geom_sum_Ico_mul r hnm
      linear_combination -this
    have hS0 : 0 ≤ ∑ k ∈ Ico n m, r ^ k := Finset.sum_nonneg fun k _ => by positivity
    calc |∑ k ∈ Ico n m, c k * x ^ k| ≤ ∑ k ∈ Ico n m, c 0 * r ^ k :=
          (abs_sum_le_sum_abs _ _).trans
            (Finset.sum_le_sum fun k _ => term_le_on_domain hρ hc hx k)
      _ = c 0 * ∑ k ∈ Ico n m, r ^ k := by rw [Finset.mul_sum]
      _ ≤ (M * (1 - r)) * ∑ k ∈ Ico n m, r ^ k := mul_le_mul_of_nonneg_right hcM hS0
      _ = M * (r ^ n - r ^ m) := by rw [← hS]; ring
      _ ≤ M * r ^ n := by
          have : 0 ≤ r ^ m := by positivity
          nlinarith
  rate_small ε hε := by
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hε hM) hr1
    refine ⟨n, ?_⟩
    have := (lt_div_iff₀' hM).mp hn
    linarith

/-- The realised stages of `holonomicStep` are the partial sums. -/
theorem holonomicStep_realStage (c : ℕ → ℚ) {ρ r M : ℚ} (hρ : 0 ≤ ρ) (hr0 : 0 ≤ r)
    (hr1 : r < 1) (hM : 0 < M) (hcM : c 0 ≤ M * (1 - r))
    (hc : ∀ n, 0 ≤ c n ∧ c n ≤ c 0 * ρ ^ n) (x : ℚ) (hx : x ∈ Domain ρ r) (n : ℕ) :
    (holonomicStep c hρ hr0 hr1 hM hcM hc x hx).realStage n = ∑ k ∈ range n, c k * x ^ k :=
  eval_seriesPoly c x n

end QOU.Core.RecurrenceDomain
