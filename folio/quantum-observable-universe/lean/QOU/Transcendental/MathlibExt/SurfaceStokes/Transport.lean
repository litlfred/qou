import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# Parallel transport on the unit interval

`U` transports `X` when `U' = U X` and `U 0 = 1`, in a normed algebra.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 IsTransport.continuousOn
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

/-- `U` is the parallel transport of `X` on `[0, 1]`: `U' = U X`, `U 0 = 1`. -/
def IsTransport (X U : ℝ → A) : Prop :=
  U 0 = 1 ∧ ∀ t ∈ I, HasDerivWithinAt U (U t * X t) I t

theorem IsTransport.continuousOn {X U : ℝ → A} (h : IsTransport X U) : ContinuousOn U I :=
  fun t ht => (h.2 t ht).continuousWithinAt

end SurfaceStokes
