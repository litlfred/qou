import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle.MonoPrime

/-!
# `FlatCocycle`, step 2 of 6: `radialTransport_comp`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FlatCocycle.lean`.

Archimedean step: T1 radialTransport_comp
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace KZHolonomy
open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]

/-- **Local cocycle identity.**  On a convex open set `B` on which `ω` is flat, radial transport
from `y` to `z` composed after radial transport from `x` to `y` is radial transport from `x` to
`z`, for `x, y, z ∈ B`. -/
theorem radialTransport_comp {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A} {B : Set E}
    (hB : IsOpen B) (hconv : Convex ℝ B) (hfl : IsFlatOn ω ω' B) {x y z : E}
    (hx : x ∈ B) (hy : y ∈ B) (hz : z ∈ B) :
    radialTransport ω y z * radialTransport ω x y = radialTransport ω x z := by
  set γ : ℝ → E := fun t => y + t • (z - y)
  have hγD : ∀ t ∈ Icc (0:ℝ) 1, γ t ∈ B := fun t ht =>
    seg_mem_of_starConvex (hconv.starConvex hy) hz ht
  have hγd : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt γ (z - y) (Icc 0 1) t := fun t _ => by
    have := ((hasDerivAt_id t).smul_const (z - y)).const_add y
    simpa [γ] using this.hasDerivWithinAt
  have hXc : ContinuousOn (radialX ω y z) (Icc 0 1) := continuousOn_radialX fun t ht =>
    (hfl.hasFDerivAt _ (hγD t ht)).continuousAt
  obtain ⟨U, hU⟩ := exists_isFundSol hXc
  have h := flat_transport_eq hB (hconv.starConvex hx) hfl hγD hγd continuousOn_const
    (γ' := fun _ => z - y) hU
  rw [radialTransport_eq hXc hU]
  simpa [γ] using h

end KZHolonomy
