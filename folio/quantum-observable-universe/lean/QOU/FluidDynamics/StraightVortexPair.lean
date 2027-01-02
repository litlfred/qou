/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic.Ring

/-!
# An anti-parallel pair of straight vortices

`induced_antiparallel`: each vortex of the pair gives the other the same velocity, for every
profile of the induced velocity.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.StraightVortexPair

variable {K : Type*} [CommRing K]

/-- Velocity induced at `x` by a straight vortex through `y` of circulation `Γ`, with any
profile `f` of the squared distance (`f r = 1 / (2 π r)` for a line vortex). -/
def induced (Γ : K) (f : K → K) (x y : K × K) : K × K :=
  (-(Γ * f ((x.1 - y.1) ^ 2 + (x.2 - y.2) ^ 2) * (x.2 - y.2)),
    Γ * f ((x.1 - y.1) ^ 2 + (x.2 - y.2) ^ 2) * (x.1 - y.1))

/-- **An anti-parallel pair moves as a whole**: each vortex gives the other the same
velocity. -/
theorem induced_antiparallel (Γ : K) (f : K → K) (x y : K × K) :
    induced (-Γ) f x y = induced Γ f y x := by
  have e : (y.1 - x.1) ^ 2 + (y.2 - x.2) ^ 2 = (x.1 - y.1) ^ 2 + (x.2 - y.2) ^ 2 := by ring
  simp only [induced, e, Prod.mk.injEq]
  constructor <;> ring

end QOU.FluidDynamics.StraightVortexPair
