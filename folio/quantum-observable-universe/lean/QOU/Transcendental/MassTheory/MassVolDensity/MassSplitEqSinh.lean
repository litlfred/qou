import QOU.Transcendental.MassTheory.MassVolDensity.MassAvgEqCosh

/-!
# `MassVolDensity`, step 4 of 13: `mass_split_eq_sinh`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 mass_split_eq_sinh
-/

namespace QOU.Mass

/-- **Half the mass split is `m₀·sinh θ`** (ODD in θ ⇒ carries every odd-δ
    correction; the antisymmetric Δ_pn channel). -/
theorem mass_split_eq_sinh (m0 θ : ℝ) :
    (mass_neutron m0 θ - mass_proton m0 θ) / 2 = m0 * Real.sinh θ := by
  unfold mass_proton mass_neutron
  rw [Real.sinh_eq]
  ring

end QOU.Mass
