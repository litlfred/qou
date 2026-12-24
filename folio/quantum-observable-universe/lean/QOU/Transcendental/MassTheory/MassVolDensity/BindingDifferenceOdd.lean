import QOU.Transcendental.MassTheory.MassVolDensity.BindingMirrorAverageEqCosh

/-!
# `MassVolDensity`, step 9 of 13: `binding_difference_odd`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 binding_difference_odd
-/

namespace QOU.Mass

/-- **Binding parity (odd):** the mirror difference flips sign under the
    mirror flip `θ_B ↦ −θ_B`. Hence — exactly as for the p-n mass split — a
    δ² (even) correction is parity-FORBIDDEN on ΔB and allowed only on the
    (M_λ-gated) average. The quadratic-δ consistency check, for binding. -/
theorem binding_difference_odd (B0 θB : ℝ) :
    B0 * Real.sinh (-θB) = -(B0 * Real.sinh θB) := by
  rw [Real.sinh_neg]; ring

end QOU.Mass
