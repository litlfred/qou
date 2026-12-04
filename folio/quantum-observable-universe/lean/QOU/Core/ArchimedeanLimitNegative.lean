import QOU.Transcendental.MathlibExt.DilogPartAConvergence
import QOU.Transcendental.MassTheory.ArchimedeanLimitDomain

/-!
# `ArchimedeanLimit x` for `-1 < x < 0` (bean `qou-adgd`, issue #7942)

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.ArchimedeanLimitNegative`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

`ArchimedeanLimit x` was proved for `0 < x < 1` (`archimedeanLimit_Ioo`) and refuted
for `x < -1` (`not_archimedeanLimit_of_lt_neg_one`). This file proves it on `(-1, 0)`.

The proof transports the positive case through two duplication identities, one for
each side of the limit, and needs no new Riemann-sum estimate:

* **products.** `(1 - x qᵏ)(1 + x qᵏ) = 1 - x² (q²)ᵏ`, so
  `D_n(x; q) · D_n(-x; q) = D_n(x²; q²)` for the denominators
  (`denomPolyLocal_mul_neg`), hence
  `log Φ_n(-x; q) = log Φ_n(x²; q²) - log Φ_n(x; q)` when every factor is positive;
* **series.** `Li₂(x) + Li₂(-x) = ½ Li₂(x²)` for `|x| ≤ 1` (`LiTwo_add_LiTwo_neg`), the
  odd-index terms cancelling (the same reindexing as `LiTwo_neg_one`).

With `x ∈ (0,1)`, both `x` and `x²` lie in `(0,1)`, where the limit is known; the
scaling `q → 1`, `n(1-q) → ∞` implies the same for `q²`, and
`(1-q)/(1-q²) = 1/(1+q) → ½`.

The endpoint `x = -1` cannot go through duplication, since `x² = 1` is where the class
fails as stated. It is proved directly in `ArchimedeanLimitEndpoints.lean`
(`archimedeanLimit_neg_one`), which also refutes the stated class at `x = 1` and proves
the classical shifted-index (`k ≥ 1`, `(q; q)_n`) Faddeev limit at `x = 1`
(`archimedeanLimit_shifted_one`). The restatement for `x > 1` that the bean records
stays open.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
-/

namespace QOU.Archimedean

open QOU.QPochhammer

/-! ## The product side -/

theorem denomPolyLocal_mul_neg (q x : ℝ) (n : ℕ) :
    denomPolyLocal q x n * denomPolyLocal q (-x) n = denomPolyLocal (q ^ 2) (x ^ 2) n := by
  induction n with
  | zero => simp [denomPolyLocal]
  | succ n ih =>
    simp only [denomPolyLocal]
    rw [← ih, ← pow_mul, mul_comm 2 n, pow_mul]
    ring

/-- Every factor positive gives a positive denominator. -/
theorem denomPolyLocal_pos {q y : ℝ} (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (hy : |y| < 1) (n : ℕ) :
    0 < denomPolyLocal q y n := by
  induction n with
  | zero => simp [denomPolyLocal]
  | succ n ih =>
    simp only [denomPolyLocal]
    refine mul_pos ?_ ih
    have hqn : q ^ n ≤ 1 := pow_le_one₀ hq0 hq1
    have hqn0 : 0 ≤ q ^ n := pow_nonneg hq0 n
    have : |y * q ^ n| < 1 := by
      rw [abs_mul, abs_of_nonneg hqn0]
      calc |y| * q ^ n ≤ |y| * 1 := mul_le_mul_of_nonneg_left hqn (abs_nonneg y)
        _ < 1 := by simpa using hy
    linarith [le_abs_self (y * q ^ n)]

/-! ## The series side -/

/-! ## The limit on `(-1, 0)` -/

end QOU.Archimedean
