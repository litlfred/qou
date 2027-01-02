import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Existence.ThTFiveIsBigOTwo

/-!
# The relation has a zero: `tendsto_thD`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `tendsto_thD`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.IntegralMobius
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem tendsto_thD : Tendsto thD (comap Complex.im atTop) (𝓝 0) := by
  obtain ⟨x, -, h3, h4, h2⟩ := tendsto_th
  show Tendsto (fun τ => (th2 τ * th3 τ * th4 τ) ^ 8) _ _
  simpa using ((h2.mul h3).mul h4).pow 8

end

end MathlibExt.BringSchottkyZeros
