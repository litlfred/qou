import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.Algebra.Lie.OfAssociative

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 1 of 16: `orbit_coe`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.orbit_coe`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

/-- The orbit map of a vector, extended by zero to the algebra. -/
noncomputable def orbit (v : H) : A → H := extend ((↑) : Aˣ → A) (fun g => π g v) 0

omit [NormedAlgebra ℝ A] [CompleteSpace A] in
theorem orbit_coe (v : H) (g : Aˣ) : orbit π v g = π g v :=
  Units.val_injective.extend_apply _ _ g

end MathlibExt.SmoothVectors
