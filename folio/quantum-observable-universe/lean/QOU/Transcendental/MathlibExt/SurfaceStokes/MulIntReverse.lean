import QOU.Transcendental.MathlibExt.SurfaceStokes.MulInt
import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportReverse

/-!
# The multiplicative integral along the reversed path

It is the inverse of the multiplicative integral along the path.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 mulInt_reverse
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

variable [CompleteSpace A]

/-- Reversing the path inverts the multiplicative integral. -/
theorem mulInt_reverse [NormOneClass A] {X Y U : ℝ → A} (hX : ContinuousOn X I)
    (h : IsTransport X U) (e : EqOn Y (fun t => -X (1 - t)) I) :
    mulInt Y = Ring.inverse (U 1) := by
  have hm : MapsTo (fun u : ℝ => 1 - u) I I := fun u hu => ⟨by linarith [hu.2], by linarith [hu.1]⟩
  rw [mulInt_eq (hX.comp (by fun_prop) hm).neg (h.reverse hX) e]
  simp [h.1]

end SurfaceStokes
