import Mathlib.Analysis.Calculus.LineDeriv.Basic

/-!
# Definitions for `QOU.Transcendental.FluidDynamics.HydrodynamicScaling`

Partial derivatives, the momentum residual of the Navier-Stokes equation, and the dilated fields.
-/

namespace QOU.FluidDynamics.HydrodynamicScaling

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The `i`-th partial derivative. -/
noncomputable def pd (i : ι) (f : (ι → ℝ) → ℝ) (x : ι → ℝ) : ℝ := lineDeriv ℝ f x (Pi.single i 1)

/-- The momentum residual `∂ₜvᵢ - ν Δvᵢ + ∂ᵢP + vʲ∂ⱼvᵢ` at `(t, x)`. It vanishes for a solution. -/
noncomputable def nsResidual (ν : ℝ) (v : ℝ → (ι → ℝ) → ι → ℝ) (P : ℝ → (ι → ℝ) → ℝ)
    (t : ℝ) (x : ι → ℝ) (i : ι) : ℝ :=
  deriv (fun s => v s x i) t - ν * ∑ j, pd j (pd j fun y => v t y i) x + pd i (P t) x
    + ∑ j, v t x j * pd j (fun y => v t y i) x

/-- The dilated velocity `ε v(ε² t, ε x)`. -/
noncomputable def dilV (ε : ℝ) (v : ℝ → (ι → ℝ) → ι → ℝ) : ℝ → (ι → ℝ) → ι → ℝ :=
  fun t x i => ε * v (ε ^ 2 * t) (ε • x) i

/-- The dilated pressure `ε² P(ε² t, ε x)`. -/
noncomputable def dilP (ε : ℝ) (P : ℝ → (ι → ℝ) → ℝ) : ℝ → (ι → ℝ) → ℝ :=
  fun t x => ε ^ 2 * P (ε ^ 2 * t) (ε • x)

end QOU.FluidDynamics.HydrodynamicScaling
