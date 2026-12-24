import QOU.Transcendental.MathlibExt.SurfaceStokes.OppositeTransport
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ExistsIsFundSol

/-!
# Parallel transport exists

For every continuous coefficient, on the whole of `[0, 1]`.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 exists_isTransport
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open MulOpposite KZHolonomy

variable [CompleteSpace A]

theorem exists_isTransport {X : ℝ → A} (hX : ContinuousOn X I) : ∃ U, IsTransport X U := by
  obtain ⟨U, hU⟩ := exists_isFundSol (continuous_op.comp_continuousOn hX)
  exact ⟨fun t => unop (U t), isTransport_iff.2 hU⟩

end SurfaceStokes
