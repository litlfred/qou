import QOU.MassTheory.WStdSuperExponential

/-!
# `prop:tower-geometric-lower-bound` — vanishing below `3` and the `√2` geometric bound

`w_std(k) = (Σ_{λ ⊢ k} (f^λ)² f^{λ/(2,1)}) / k!` (`QOU.Mass.WStd.wStd`, with the genuine
standard- and skew-standard-tableau counts) vanishes for `k < 3` and satisfies
`(1/30) (√2)^k ≤ w_std(k)` for `k ≥ 3`; the square bound `k!/(81·2^k) ≤ w_std(k)²` it is drawn
from is included.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tower-geometric-lower-bound.md
-/

namespace QOU.MassTheory.Backing.TowerGeometricLowerBound

open QOU.Mass.WStd

/-- **`prop:tower-geometric-lower-bound`.** -/
theorem tower_geometric_lower_bound :
    (∀ k : ℕ, k < 3 → wStd k = 0) ∧
    (∀ k : ℕ, 3 ≤ k → (1 / 30 : ℝ) * Real.sqrt 2 ^ k ≤ wStd k) ∧
    (∀ k : ℕ, 3 ≤ k → (k.factorial : ℝ) / (81 * 2 ^ k) ≤ wStd k ^ 2) :=
  ⟨wStd_eq_zero_of_lt_three, fun k hk =>
    wStd_geometric_from_three_of_sq_le (Real.sqrt_nonneg 2)
      (by rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]) k hk,
    wStd_sq_lower⟩

end QOU.MassTheory.Backing.TowerGeometricLowerBound
