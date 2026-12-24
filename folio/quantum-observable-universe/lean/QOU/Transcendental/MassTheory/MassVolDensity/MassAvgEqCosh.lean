import QOU.Transcendental.MassTheory.MassVolDensity.Bracket2QEqTwoCoshLog

/-!
# `MassVolDensity`, step 3 of 13: `mass_avg_eq_cosh`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 mass_avg_eq_cosh
-/

namespace QOU.Mass

/-- Proton mass as a hyperbolic rotation `m₀·e^{−θ}` by the p-n rapidity θ. -/
noncomputable def mass_proton (m0 θ : ℝ) : ℝ := m0 * Real.exp (-θ)

/-- Neutron mass as the opposite rotation `m₀·e^{+θ}`. -/
noncomputable def mass_neutron (m0 θ : ℝ) : ℝ := m0 * Real.exp θ

/-- **Average mass is `m₀·cosh θ`** (EVEN in θ ⇒ carries every even-δ
    correction; the m_avg channel). -/
theorem mass_avg_eq_cosh (m0 θ : ℝ) :
    (mass_proton m0 θ + mass_neutron m0 θ) / 2 = m0 * Real.cosh θ := by
  unfold mass_proton mass_neutron
  rw [Real.cosh_eq]
  ring

end QOU.Mass
