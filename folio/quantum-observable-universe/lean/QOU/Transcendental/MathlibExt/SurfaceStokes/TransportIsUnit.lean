import QOU.Transcendental.MathlibExt.SurfaceStokes.OppositeTransport
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolIsUnit

/-!
# Parallel transport takes unit values

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 IsTransport.isUnit
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open MulOpposite KZHolonomy

variable [CompleteSpace A]

theorem IsTransport.isUnit {X U : ℝ → A} (hX : ContinuousOn X I) (h : IsTransport X U) :
    ∀ t ∈ I, IsUnit (U t) := fun t ht =>
  isUnit_op.1 ((isTransport_iff.1 h).isUnit (continuous_op.comp_continuousOn hX) t ht)

end SurfaceStokes
