import QOU.Transcendental.MathlibExt.SurfaceStokes.Transport
import Mathlib.Analysis.Normed.Ring.Units

/-!
# Continuity of the pointwise inverse

Where a continuous function takes unit values, its inverse is continuous.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 continuousOn_ringInverse
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

omit [NormedAlgebra ℝ A] in
theorem continuousOn_ringInverse [CompleteSpace A] {X : Type*} [TopologicalSpace X] {f : X → A}
    {S : Set X} (hf : ContinuousOn f S) (hu : ∀ x ∈ S, IsUnit (f x)) :
    ContinuousOn (fun x => Ring.inverse (f x)) S := fun x hx => by
  obtain ⟨u, h⟩ := hu x hx
  exact ContinuousAt.comp_continuousWithinAt (h ▸ NormedRing.inverse_continuousAt u) (hf x hx)

end SurfaceStokes
