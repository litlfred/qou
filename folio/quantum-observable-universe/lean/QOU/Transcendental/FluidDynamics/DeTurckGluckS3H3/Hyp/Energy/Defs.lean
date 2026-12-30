import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique

/-!
# The Biot–Savart field of a field without divergence has finite energy: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- The derivatives of `Y/c`. -/
noncomputable def kl' (a : Fin 3) (x : H3) : T3 := (ch x)⁻¹ • hy' a x - (hy x a / ch x ^ 2) • hy x

/-- `∂ᵥ(Y/c)`. -/
noncomputable def dkl (x : H3) (v : T3) : T3 := (ch x)⁻¹ • dhy x v - ((inner ℝ (gch x) v : ℝ) / ch x ^ 2) • hy x

end QOU.FluidDynamics.H3
