import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.BOfEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.ProdSinLt

/-!
# The critical point of the phase function: `prod_lt_of_lt`

A step of `CriticalPoint.lean`.

Archimedean step: T3 prod_lt_of_lt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

/-- At a point before a critical point the first product is smaller. -/
theorem prod_lt_of_lt {θ : Fin 6 → ℝ} {x y : ℝ} (hx : Split (aOf θ x) (bOf θ x))
    (hy : Split (aOf θ y) (bOf θ y)) (hxy : x < y) :
    (∏ i, sin (aOf θ x i)) * ∏ j, sin (bOf θ y j) <
      (∏ i, sin (aOf θ y i)) * ∏ j, sin (bOf θ x j) := by
  have hj : ∀ j, bOf θ x j - π * (y - x) = bOf θ y j := fun j => by rw [bOf_eq, bOf_eq]; ring
  have hi : ∀ i, aOf θ x i + π * (y - x) = aOf θ y i := fun i => by rw [aOf, aOf]; ring
  have := prod_sin_lt hx (mul_pos pi_pos (sub_pos.2 hxy))
    (fun j => by have := hy.2.1 j; rw [← hj] at this; linarith)
  simpa only [hj, hi] using this

end QOU.HyperbolicVolume.TruncatedTetrahedron
