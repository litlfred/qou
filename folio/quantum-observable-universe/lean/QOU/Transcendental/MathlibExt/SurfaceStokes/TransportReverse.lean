import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportIsUnit
import MathlibExt.LieValuedForms

/-!
# Transport along the reversed path

It is the inverse of the transport along the path.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 IsTransport.reverse
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

variable [CompleteSpace A]

/-- The transport along the reversed path is the inverse. -/
theorem IsTransport.reverse {X U : ℝ → A} (hX : ContinuousOn X I) (h : IsTransport X U) :
    IsTransport (fun t => -X (1 - t)) (fun t => Ring.inverse (U 1) * U (1 - t)) := by
  have hu := h.isUnit hX 1 ⟨zero_le_one, le_rfl⟩
  refine ⟨by simp [Ring.inverse_mul_cancel _ hu], fun t ht => ?_⟩
  have hm : MapsTo (fun u : ℝ => 1 - u) I I := fun u hu => ⟨by linarith [hu.2], by linarith [hu.1]⟩
  have := ((h.2 _ (hm ht)).scomp t ((hasDerivAt_id t).const_sub 1).hasDerivWithinAt hm).const_mul
    (Ring.inverse (U 1))
  simpa [Function.comp_def, mul_assoc] using this

end SurfaceStokes
