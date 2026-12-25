import QOU.Transcendental.MathlibExt.SurfaceStokes.Transport
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ClmExists

/-!
# Transport in the opposite algebra

`U' = U X` in `A` is `U' = X U` in `Aᵐᵒᵖ`, the equation of `KZHolonomy.IsFundSol`.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 isTransport_iff
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open MulOpposite KZHolonomy

theorem isTransport_iff {X U : ℝ → A} :
    IsTransport X U ↔ IsFundSol (fun t => op (X t)) (fun t => op (U t)) := by
  refine and_congr (by rw [← op_one, op_inj]) (forall₂_congr fun t _ => ?_)
  rw [← op_mul]
  exact ⟨fun h => (opContinuousLinearEquiv ℝ : A ≃L[ℝ] Aᵐᵒᵖ).hasFDerivAt.comp_hasDerivWithinAt t h,
    fun h => (opContinuousLinearEquiv ℝ : A ≃L[ℝ] Aᵐᵒᵖ).symm.hasFDerivAt.comp_hasDerivWithinAt t h⟩

end SurfaceStokes
