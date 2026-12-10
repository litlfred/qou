import QOU.MassTheory.WStdSuperExponential

/-!
# `prop:tower-geometric-lower-bound` — vanishing below `3` and the `√2` geometric bound

`w_std(k) = (Σ_{λ ⊢ k} (f^λ)² f^{λ/(2,1)}) / k!` (`QOU.Mass.WStd.wStd`, with the genuine
standard- and skew-standard-tableau counts) vanishes for `k < 3` and satisfies
`r^k ≤ 30 · w_std(k)` for `k ≥ 3` and every `r ≥ 0` with `r² ≤ 2`; at `r = √2` this is the
block's bound `(1/30)(√2)^k ≤ w_std(k)`. The square root is not formed: `√2` enters only through
the square-root property `r² = 2`, which the hypothesis `r² ≤ 2` covers. The square bound
`k!/(81·2^k) ≤ w_std(k)²` it is drawn from is included.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tower-geometric-lower-bound.md
-/

namespace QOU.MassTheory.Backing.TowerGeometricLowerBound

open QOU.Mass.WStd

/-- **`prop:tower-geometric-lower-bound`.** -/
theorem tower_geometric_lower_bound :
    (∀ k : ℕ, k < 3 → wStd k = 0) ∧
    (∀ r : ℝ, 0 ≤ r → r ^ 2 ≤ 2 → ∀ k : ℕ, 3 ≤ k → r ^ k ≤ 30 * wStd k) ∧
    (∀ k : ℕ, 3 ≤ k → (k.factorial : ℝ) / (81 * 2 ^ k) ≤ wStd k ^ 2) :=
  ⟨wStd_eq_zero_of_lt_three, fun r hr hr2 k hk => by
    have h := wStd_geometric_from_three_of_sq_le hr hr2 k hk
    linarith,
    wStd_sq_lower⟩

end QOU.MassTheory.Backing.TowerGeometricLowerBound
