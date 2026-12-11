import QOU.Transcendental.MassTheory.MassVolDensity.MassSplitEqSinh

/-!
# `MassVolDensity`, step 5 of 13: `mass_avg_even`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 mass_avg_even
-/

namespace QOU.Mass

/-- **Parity (even): m_avg is invariant under p↔n (θ ↦ −θ).** Hence a δ²
    correction is parity-allowed on the average. -/
theorem mass_avg_even (m0 θ : ℝ) :
    m0 * Real.cosh (-θ) = m0 * Real.cosh θ := by
  rw [Real.cosh_neg]

end QOU.Mass
