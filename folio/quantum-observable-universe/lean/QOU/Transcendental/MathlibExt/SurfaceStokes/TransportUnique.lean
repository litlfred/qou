import QOU.Transcendental.MathlibExt.SurfaceStokes.OppositeTransport
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.LinearEqOnOfHasDerivWithinAt

/-!
# Parallel transport is unique

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 IsTransport.eqOn
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open MulOpposite KZHolonomy

theorem IsTransport.eqOn {X U V : ℝ → A} (hX : ContinuousOn X I) (hU : IsTransport X U)
    (hV : IsTransport X V) : EqOn U V I := fun t ht => op_injective <|
  linear_eqOn_of_hasDerivWithinAt (continuous_op.comp_continuousOn hX) (isTransport_iff.1 hU).2
    (isTransport_iff.1 hV).2 (by simp [hU.1, hV.1]) ht

end SurfaceStokes
