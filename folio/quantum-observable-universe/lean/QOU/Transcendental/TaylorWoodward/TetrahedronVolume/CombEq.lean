/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral

A tetrahedron is the smallest set that contains the four vertices and every point between two of its points.
Its rays form the cone over the vectors of the vertices, up to the boundary, so its volume is
`2 √(-det G) ∫ exp (-∑ G i j s_i s_j)` over the positive orthant, where `G i j = cosh (dist (p i) (p j))`
(`vol_tet`).
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

/-- a set that contains every point between two of its points -/
def GeodConvex (S : Set H3) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∀ z, dist x z + dist z y = dist x y → z ∈ S

/-- the tetrahedron with the given vertices -/
def tet (p : Fin 4 → H3) : Set H3 := ⋂₀ {S | GeodConvex S ∧ ∀ a, p a ∈ S}

/-- the points whose halfRay is a combination of the vertices with coefficients in `A` -/
def coneSet (p : Fin 4 → H3) (A : Set (Fin 4 → ℝ)) : Set H3 := {q | halfRay (H3.coords q) ∈ comb (fun i => coneVec (p i)) '' A}

/-- nonnegative coefficients, not all zero -/
def closedOrthant : Set (Fin 4 → ℝ) := {s | (∀ i, 0 ≤ s i) ∧ s ≠ 0}

/-- positive coefficients -/
def openOrthant : Set (Fin 4 → ℝ) := {s | ∀ i, 0 < s i}

variable {p : Fin 4 → H3}

theorem comb_eq (s : Fin 4 → ℝ) : comb (fun i => coneVec (p i)) s = ∑ i, s i • coneVec (p i) := by
  funext j; rw [comb_apply]; simp

end

end QOU.TaylorWoodward
