import QOU.Transcendental.MathlibExt.SurfaceStokes.Transport
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# Derivative of the pointwise inverse

The derivative of `f⁻¹` is `-f⁻¹ f' f⁻¹`, in any complete normed algebra.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 hasDerivWithinAt_ringInverse
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

/-- Derivative of the pointwise inverse. -/
theorem hasDerivWithinAt_ringInverse [CompleteSpace A] {f : ℝ → A} {f' : A} {S : Set ℝ} {x : ℝ}
    (hf : HasDerivWithinAt f f' S x) (hu : IsUnit (f x)) :
    HasDerivWithinAt (fun y => Ring.inverse (f y))
      (-(Ring.inverse (f x) * f' * Ring.inverse (f x))) S x := by
  obtain ⟨u, hu⟩ := hu
  have h := (hu ▸ hasFDerivAt_ringInverse (𝕜 := ℝ) u : HasFDerivAt Ring.inverse
    (-ContinuousLinearMap.mulLeftRight ℝ A ↑u⁻¹ ↑u⁻¹) (f x)).comp_hasDerivWithinAt x hf
  rw [← hu, Ring.inverse_unit]
  simpa [Function.comp_def] using h

end SurfaceStokes
