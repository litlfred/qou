import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvSub

/-!
# Convergence of the theta constants: `Ev.add`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `Ev.add`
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

theorem Ev.add (hf : Ev f F) (hg : Ev g G) : Ev (f + g) fun z => F z + G z := fun z hz => by
  refine ((hf z hz).add (hg z hz)).congr_fun fun n => ?_
  rw [map_add, Int.cast_add, add_mul]

end

end MathlibExt.BringSchottkyZeros
