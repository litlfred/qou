import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvTheta

/-!
# Convergence of the theta constants: `Ev.unique`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `Ev.unique`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem Ev.unique {F G : ℂ → ℂ} (hF : Ev f F) (hG : Ev f G) {z : ℂ} (hz : ‖z‖ < 1) : F z = G z :=
  (hF z hz).unique (hG z hz)

end

end MathlibExt.BringSchottkyZeros
