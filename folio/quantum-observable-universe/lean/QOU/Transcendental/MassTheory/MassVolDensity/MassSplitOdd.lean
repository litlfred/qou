import QOU.Transcendental.MassTheory.MassVolDensity.MassAvgEven

/-!
# `MassVolDensity`, step 6 of 13: `mass_split_odd`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 mass_split_odd
-/

namespace QOU.Mass

/-- **Parity (odd): the split flips sign under p↔n (θ ↦ −θ).** Hence a δ²
    (even) correction is parity-FORBIDDEN on Δ_pn — only odd powers of θ
    (δ¹, δ³, …) may appear. This is the formal statement of the
    quadratic-δ consistency check. -/
theorem mass_split_odd (m0 θ : ℝ) :
    m0 * Real.sinh (-θ) = -(m0 * Real.sinh θ) := by
  rw [Real.sinh_neg]; ring

end QOU.Mass
