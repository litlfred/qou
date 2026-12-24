/-
The two `tsum` evaluations of the brane-tower grading, split out of
`QOU.Nuclear.TowerGeometricSum` (transcendental strangler, epic qou-dk7p).

Both are infinite-series statements (`∑'`, `tsum_geometric_of_lt_one`), so they
live behind the transcendental boundary.  Every algebraic fact about the tower
factor (`hbarQ`, the finite-sum bound, `towerSum_iterated_eq_simple_iff`, the
ceiling `towerFactor_le_simple`) stays in `QOU.Nuclear.TowerGeometricSum`.
Declaration names and the namespace are unchanged.
-/
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Nuclear.TowerGeometricSum

namespace QOU.QBeta

/-- **The identity `tower_summed` uses.**  A tower `Σ_n ℏ_q^{2n} · Δ` whose
residual is LEVEL-INDEPENDENT sums to `Δ / (1 - ℏ_q²)`.

This is where the `1/(1 - ℏ_q²)` in `qbeta_e0.tower_summed` comes from: the
`ℏ_q^{2n}` is the brane tower's structural grading, and `Δ^{(n)} = Δ` is the
hypothesis. -/
theorem towerSum_of_const {q : ℝ} (hq : 1 < q) (Δ : ℝ) :
    ∑' _n : ℕ, hbarQ q ^ (2 * _n) * Δ = Δ / (1 - hbarQ q ^ 2) := by
  have hr : hbarQ q ^ 2 < 1 := hbarQ_sq_lt_one hq
  have hr0 : (0:ℝ) ≤ hbarQ q ^ 2 := sq_nonneg _
  have habs : |hbarQ q ^ 2| < 1 := by
    rw [abs_of_nonneg hr0]; exact hr
  have hpow : ∀ n : ℕ, hbarQ q ^ (2 * n) = (hbarQ q ^ 2) ^ n := by
    intro n; rw [← pow_mul, Nat.mul_comm]
  calc ∑' _n : ℕ, hbarQ q ^ (2 * _n) * Δ
      = ∑' n : ℕ, (hbarQ q ^ 2) ^ n * Δ := by
        exact tsum_congr fun n => by rw [hpow n]
    _ = (∑' n : ℕ, (hbarQ q ^ 2) ^ n) * Δ := by
        rw [tsum_mul_right]
    _ = (1 - hbarQ q ^ 2)⁻¹ * Δ := by
        rw [tsum_geometric_of_lt_one hr0 hr]
    _ = Δ / (1 - hbarQ q ^ 2) := by
        rw [inv_mul_eq_div]

/-- **The tower of an ITERATED residual.**  With `Δ^{(n)}` the `n`-th iterate,
eigenvalue `lam ^ n`, the tower is geometric in `ℏ_q² · lam`. -/
-- `1 < q` is deliberately ABSENT: the linter flagged it unused, and it is -- the
-- geometric sum needs only `0 ≤ ℏ_q² · lam < 1`, so the theorem is STRONGER
-- without it and holds wherever the ratio is admissible, not only above the
-- substrate. Keeping an unused hypothesis would understate it.
theorem towerSum_iterated {q : ℝ} (lam : ℝ) (hlam : 0 ≤ lam)
    (h : hbarQ q ^ 2 * lam < 1) :
    ∑' n : ℕ, hbarQ q ^ (2 * n) * lam ^ n = (1 - hbarQ q ^ 2 * lam)⁻¹ := by
  have hr0 : (0:ℝ) ≤ hbarQ q ^ 2 * lam := mul_nonneg (sq_nonneg _) hlam
  have hpow : ∀ n : ℕ, hbarQ q ^ (2 * n) * lam ^ n = (hbarQ q ^ 2 * lam) ^ n := by
    intro n
    rw [mul_pow, ← pow_mul, Nat.mul_comm]
  calc ∑' n : ℕ, hbarQ q ^ (2 * n) * lam ^ n
      = ∑' n : ℕ, (hbarQ q ^ 2 * lam) ^ n := tsum_congr hpow
    _ = (1 - hbarQ q ^ 2 * lam)⁻¹ := tsum_geometric_of_lt_one hr0 h

end QOU.QBeta
