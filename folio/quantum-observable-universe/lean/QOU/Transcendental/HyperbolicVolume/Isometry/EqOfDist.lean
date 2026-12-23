import QOU.Transcendental.HyperbolicVolume.CyclicQuotient
import Mathlib.LinearAlgebra.Complex.Determinant

/-!
# The isometries of H³: `eq_of_dist`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `eq_of_dist`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The reflection `(z, t) ↦ (z̄, t)`. -/
noncomputable def conjH (p : H3) : H3 := ⟨conj p.z, p.t, p.pos⟩

/-- The points `(0, 1)`, `(0, 2)`, `(1, 1)` and `(i, 1)`. -/
def pO : H3 := ⟨0, 1, one_pos⟩

def pQ : H3 := ⟨0, 2, two_pos⟩

def pR : H3 := ⟨1, 1, one_pos⟩

def pI : H3 := ⟨Complex.I, 1, one_pos⟩

/-- Equal distances, without division. -/
theorem eq_of_dist {p q p' q' : H3} (h : dist p' q' = dist p q) :
    (‖p'.z - q'.z‖ ^ 2 + (p'.t - q'.t) ^ 2) * (p.t * q.t) = (‖p.z - q.z‖ ^ 2 + (p.t - q.t) ^ 2) * (p'.t * q'.t) := by
  have h1 := congrArg Real.cosh h
  rw [H3.cosh_dist, H3.cosh_dist] at h1
  have := p.pos; have := q.pos; have := p'.pos; have := q'.pos
  have h2 := add_left_cancel h1
  rw [div_eq_div_iff (by positivity) (by positivity)] at h2
  linarith

end QOU.HyperbolicVolume
