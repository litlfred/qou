import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvMul

/-!
# Convergence of the theta constants: `Ev.sub`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `Ev.sub`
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

theorem Ev.sub (hf : Ev f F) (hg : Ev g G) : Ev (f - g) fun z => F z - G z := fun z hz => by
  refine ((hf z hz).sub (hg z hz)).congr_fun fun n => ?_
  rw [map_sub, Int.cast_sub, sub_mul]

end

end MathlibExt.BringSchottkyZeros
