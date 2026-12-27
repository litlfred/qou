import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential.ContinuousCdens

/-!
# The flat angle has the weak derivative of a potential: `cdens_mem`

One step towards `Fubini's`; see `FlatPotential.lean`.

Archimedean step: T2 cdens_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma cdens_mem (z : Circle) : 0 ≤ cdens z ∧ cdens z ≤ 4 := by
  obtain ⟨θ, rfl⟩ := exp_surj z
  rw [cdens_exp]; exact flatDens_mem θ

end

end MathlibExt.KhesinClosed
