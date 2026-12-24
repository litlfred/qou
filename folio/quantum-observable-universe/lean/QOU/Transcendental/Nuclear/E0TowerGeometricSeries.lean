import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Nuclear.E0TowerCandidateDefinitions

/-!
# E0TowerCandidateDefinitions: the archimedean step

The algebra of the `E₀` tower candidates lives in `QOU.Nuclear.E0TowerCandidateDefinitions`
(and `QOU.Nuclear.E0TowerLegendre`), stated over a commutative ring with the formal identity
`(1 - X)^{k+1} · Σₙ C(n+k, k) Xⁿ = 1` (`symTower_formal`). This file keeps the one statement
that needs the real place: the series converges at a real `0 ≤ x < 1` to `(1 - x)^{-(k+1)}`.
At `k = 0` it gives every geometric tower used there (the jet levels `Σ β^{2n}`, the Reeb and
horizontal towers, the quartic `Σ ℏ_q^{4n}`); at `k = j` times `s^j` it gives the two-label
level `labelLevelClosed`; at `k = r - 1` the rank-`r` tangent-algebra tower.

Archimedean step: T2 e0Tower_choose_geometric
-/

set_option autoImplicit false

namespace QOU.QBeta.E0TowerCandidates

/-- **`Σₙ C(n+k, k) xⁿ = 1/(1 - x)^{k+1}` for real `0 ≤ x < 1`.** -/
theorem e0Tower_choose_geometric (k : ℕ) {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) :
    ∑' n : ℕ, ((n + k).choose k : ℝ) * x ^ n = 1 / (1 - x) ^ (k + 1) := by
  have hn : ‖x‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg hx0]; exact hx1
  exact tsum_choose_mul_geometric_of_norm_lt_one k hn

end QOU.QBeta.E0TowerCandidates
