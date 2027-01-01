import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.AesmPhase

/-!
# The flux of a curl against the flat angle is a line integral: `gfield_smul`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 gfield_smul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

lemma gfield_smul (x v : R3) (c : ℝ) : gfield η x (c • v) = c * gfield η x v := by
  rw [gfield, gfield, ← integral_const_mul]
  congr 1; funext t
  exact gauss_smul_left _ _ _ _ _

end

end MathlibExt.KhesinClosed
