import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Main.BiotSavartH3
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main

/-!
# DeTurck–Gluck, Theorem 2: assembly: `biotSavartIntegrals`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Main`.

Archimedean step: T3 `biotSavartIntegrals`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory

namespace QOU.FluidDynamics.DeTurckGluck

/-- **DeTurck–Gluck, Theorem 2.**

Cited result: 0406276v1#theorem:2, with two corrections on `H³`: the field `BS(V)` has finite energy if `div V = 0`, not for all `V`
(`H3.exists_infinite_energy`), and it is determined by its properties if `div V = 0`, not for all `V`
(`H3.exists_other_operator`). -/
theorem biotSavartIntegrals : BiotSavartIntegrals := ⟨biotSavartS3, biotSavartH3⟩

end QOU.FluidDynamics.DeTurckGluck
