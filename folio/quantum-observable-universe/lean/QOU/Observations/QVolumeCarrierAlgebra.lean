import Mathlib.Algebra.GeomSum

/-!
# The q-volume denominator identity

`1 − xⁿ = (1 − x) · Σ_{k<n} xᵏ` in any ring, used by `QOU.Observations.QVolumeCarrier` at
`x = q⁻¹`, where the q-volume's denominator factors through `ℏ_q = 1 − q⁻¹`.
-/

namespace QOU.Observations.QVolumeCarrier

/-- **`1 − xⁿ = (1 − x) · Σ_{k<n} xᵏ`** in any ring. At `x = q⁻¹` the q-volume's denominator
factors through `ℏ_q = 1 − q⁻¹`. -/
theorem one_sub_pow_eq {R : Type*} [Ring R] (x : R) (n : ℕ) :
    1 - x ^ n = (1 - x) * ∑ k ∈ Finset.range n, x ^ k :=
  (mul_neg_geom_sum x n).symm

end QOU.Observations.QVolumeCarrier
