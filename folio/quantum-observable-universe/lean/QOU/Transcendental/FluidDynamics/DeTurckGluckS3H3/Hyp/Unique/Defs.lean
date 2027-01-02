import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The derivative of `gch` along the frame vectors. -/
noncomputable def gchD (b : Fin 3) (x : H3) : T3 := ch x • bas b - gch x b • e + gch x 2 • bas b

end QOU.FluidDynamics.H3

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {W : H3 → T3}

/-- The stress tensor applied to `∇c`. -/
noncomputable def stress (W : H3 → T3) (x : H3) : T3 := (inner ℝ (W x) (gch x) : ℝ) • W x - ((inner ℝ (W x) (W x) : ℝ) / 2) • gch x

/-- Its derivatives, where `w` and `n` are those of `W` and `∇c`. -/
noncomputable def stress' (W : H3 → T3) (x : H3) (w n : T3) : T3 :=
  (inner ℝ (W x) n + inner ℝ w (gch x) : ℝ) • W x + (inner ℝ (W x) (gch x) : ℝ) • w - (inner ℝ (W x) w : ℝ) • gch x
    - ((inner ℝ (W x) (W x) : ℝ) / 2) • n

/-- The cutoffs of large balls. -/
noncomputable def cv (n : ℕ) (c : ℝ) : ℝ := smoothTransition (2 - c / (n + 1))

noncomputable def cv' (n : ℕ) (c : ℝ) : ℝ := -(deriv smoothTransition (2 - c / (n + 1)) / (n + 1))

end QOU.FluidDynamics.H3
